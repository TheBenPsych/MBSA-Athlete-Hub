import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/clients/clients.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/export/csv_export.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:sqlite3/sqlite3.dart';

import 'batch2_test.dart' show dropVersion6;

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

FollowUp fu(DateTime due, {DateTime? done, int athleteId = 1}) => FollowUp(
  id: 1,
  athleteId: athleteId,
  dueOn: due,
  reason: 'Call',
  doneOn: done,
  syncId: 'x',
  changedAt: 0,
  deleted: false,
);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('status not set follows Archive', () async {
    final db = memoryDb();
    addTearDown(db.close);
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    var a = (await db.watchAthlete(id).first)!;
    expect(clientStatusOf(a), 'current');
    await db.setArchived(id, true);
    a = (await db.watchAthlete(id).first)!;
    expect(clientStatusOf(a), 'former');
    await db.setClientStatus(id, 'paused');
    a = (await db.watchAthlete(id).first)!;
    expect(clientStatusOf(a), 'paused');
    expect(a.archived, isTrue, reason: 'Archive is kept as it was');
  });

  test('follow-ups sort into overdue, today, this week and later', () {
    final today = DateTime(2026, 12, 8, 15);
    expect(
      followUpWhen(fu(DateTime(2026, 12, 7)), today),
      FollowUpWhen.overdue,
    );
    expect(followUpWhen(fu(DateTime(2026, 12, 8)), today), FollowUpWhen.today);
    expect(
      followUpWhen(fu(DateTime(2026, 12, 15)), today),
      FollowUpWhen.thisWeek,
    );
    expect(followUpWhen(fu(DateTime(2026, 12, 16)), today), FollowUpWhen.later);
    expect(
      followUpWhen(
        fu(DateTime(2026, 12, 1), done: DateTime(2026, 12, 2)),
        today,
      ),
      FollowUpWhen.done,
    );
    expect(
      dueFollowUps([
        fu(DateTime(2026, 12, 1)),
        fu(DateTime(2026, 12, 8)),
        fu(DateTime(2026, 12, 9)),
      ], today),
      hasLength(2),
    );
    expect(dueText(DateTime(2026, 12, 5), today), '3 days late');
    expect(dueText(DateTime(2026, 12, 9), today), 'Tomorrow');
  });

  test(
    'client CSV lists status, contacts, next follow-up, last contact',
    () async {
      final db = memoryDb();
      addTearDown(db.close);
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.setClientStatus(id, 'lead');
      await db.addContact(
        ClientContactsCompanion.insert(
          athleteId: id,
          name: 'Maria Lopez',
          phone: const Value('555-0100'),
        ),
      );
      await db.addFollowUp(
        FollowUpsCompanion.insert(
          athleteId: id,
          dueOn: DateTime(2026, 12, 20),
          reason: 'Offer winter package',
        ),
      );
      await db.addFollowUp(
        FollowUpsCompanion.insert(
          athleteId: id,
          dueOn: DateTime(2026, 12, 12),
          reason: 'Send schedule',
        ),
      );
      await db.addContactLog(
        ContactLogsCompanion.insert(
          athleteId: id,
          loggedOn: DateTime(2026, 12, 3),
          summary: 'Asked about lessons',
        ),
      );
      final csv = clientsCsv(
        await db.allAthletes(),
        await db.allContacts(),
        await db.allFollowUps(),
        await db.allContactLogs(),
      );
      final row = csv.split('\r\n')[1];
      expect(row, contains('Lead'));
      expect(row, contains('Maria Lopez (Parent) 555-0100'));
      expect(row, contains('2026-12-12,Send schedule'));
      expect(row, endsWith('2026-12-03'));
    },
  );

  test(
    'upgrading from version 5 keeps athletes and adds client tables',
    () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v5.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.setArchived(id, true);
      await db.close();
      final raw = sqlite3.open(file.path);
      dropVersion6(raw);
      raw.execute('PRAGMA user_version = 5;');
      raw.close();

      db = AppDatabase(NativeDatabase(file));
      final a = (await db.allAthletes()).single;
      expect(a.archived, isTrue);
      expect(a.clientStatus, isNull);
      expect(clientStatusOf(a), 'former');
      await db.addFollowUp(
        FollowUpsCompanion.insert(
          athleteId: a.id,
          dueOn: DateTime(2026, 12, 9),
          reason: 'Check in',
        ),
      );
      expect(await db.allFollowUps(), hasLength(1));
      await db.close();
      await dir.delete(recursive: true);
    },
  );

  test('client records sync between devices', () async {
    final pc = memoryDb();
    final phone = memoryDb();
    addTearDown(pc.close);
    addTearDown(phone.close);
    final id = await pc.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    await pc.setClientStatus(id, 'paused');
    await pc.addContact(
      ClientContactsCompanion.insert(athleteId: id, name: 'Maria'),
    );
    final f = await pc.addFollowUp(
      FollowUpsCompanion.insert(
        athleteId: id,
        dueOn: DateTime(2026, 12, 9),
        reason: 'Call',
      ),
    );
    await pc.addContactLog(
      ContactLogsCompanion.insert(
        athleteId: id,
        loggedOn: DateTime(2026, 12, 8),
        summary: 'Talked',
      ),
    );
    await mergeSnapshot(phone, await exportSnapshot(pc));
    final a = (await phone.allAthletes()).single;
    expect(a.clientStatus, 'paused');
    expect((await phone.allContacts()).single.name, 'Maria');
    expect((await phone.allContactLogs()).single.summary, 'Talked');

    // Done on the PC shows as done on the phone.
    await Future<void>.delayed(const Duration(milliseconds: 2));
    await pc.setFollowUpDone(f, true);
    await mergeSnapshot(phone, await exportSnapshot(pc));
    expect((await phone.allFollowUps()).single.doneOn, isNotNull);
  });

  testWidgets('add a follow-up and see it on the follow-ups list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = memoryDb();

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();

    await tester.tap(find.text('Athletes'));
    await settle();
    await tester.tap(find.text('Ava Lopez'));
    await settle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('add-follow-up')),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const Key('client-status-lead')));
    await settle();
    await tester.tap(find.byKey(const Key('add-follow-up')));
    await settle();
    await tester.enterText(
      find.byKey(const Key('follow-up-reason')),
      'Call about winter',
    );
    await tester.tap(find.text('Tomorrow'));
    await tester.tap(find.byKey(const Key('follow-up-save')));
    await settle();
    expect(find.text('Call about winter'), findsOneWidget);
    final a = (await tester.runAsync(db.allAthletes))!.single;
    expect(a.clientStatus, 'lead');

    await tester.pageBack();
    await settle();
    expect(find.text('Lead'), findsOneWidget);
    await tester.tap(find.byKey(const Key('open-follow-ups')));
    await settle();
    expect(find.text('Ava Lopez: Call about winter'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
