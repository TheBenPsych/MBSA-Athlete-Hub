/// Pure logic for the built-in updater: reading GitHub Releases and comparing
/// versions. No network or platform code here, so it is easy to test.
library;

/// The GitHub repository the app checks for new releases.
const kUpdateRepo = 'TheBenPsych/MBSA-Athlete-Hub';

/// Public page with every release (used when the app cannot install itself).
const kReleasesPageUrl = 'https://github.com/$kUpdateRepo/releases/latest';

/// GitHub's public "latest release" address. The request carries no athlete
/// data and no account, only the app name as the User-Agent.
const kLatestReleaseApiUrl =
    'https://api.github.com/repos/$kUpdateRepo/releases/latest';

/// Downloads are only accepted from this repository's own release files.
const kAllowedDownloadPrefix =
    'https://github.com/$kUpdateRepo/releases/download/';

/// Which kind of download the current device needs.
enum UpdateTarget { windowsInstaller, androidApk }

/// One downloadable file attached to a release.
class ReleaseAsset {
  const ReleaseAsset({
    required this.name,
    required this.url,
    required this.size,
    this.sha256,
  });

  final String name;
  final String url;
  final int size;

  /// Lower-case hex SHA-256 from GitHub, when GitHub provides one.
  final String? sha256;
}

/// A published release, as read from GitHub.
class ReleaseInfo {
  const ReleaseInfo({
    required this.version,
    required this.notes,
    required this.pageUrl,
    required this.assets,
  });

  /// For example "0.3.0" (no leading "v").
  final String version;

  /// The "What's new" text (Markdown) from the release.
  final String notes;
  final String pageUrl;
  final List<ReleaseAsset> assets;

  /// Reads GitHub's JSON for one release. Returns null if it is not usable.
  static ReleaseInfo? fromGitHubJson(Map<String, dynamic> json) {
    if (json['draft'] == true || json['prerelease'] == true) return null;
    final tag = json['tag_name'];
    if (tag is! String) return null;
    final version = tag.startsWith('v') ? tag.substring(1) : tag;
    if (parseVersion(version) == null) return null;
    final assets = <ReleaseAsset>[];
    final rawAssets = json['assets'];
    if (rawAssets is List) {
      for (final a in rawAssets) {
        if (a is! Map) continue;
        final name = a['name'];
        final url = a['browser_download_url'];
        if (name is! String || url is! String) continue;
        final digest = a['digest'];
        String? sha;
        if (digest is String && digest.startsWith('sha256:')) {
          sha = digest.substring(7).toLowerCase();
        }
        final size = a['size'];
        assets.add(
          ReleaseAsset(
            name: name,
            url: url,
            size: size is int ? size : 0,
            sha256: sha,
          ),
        );
      }
    }
    final notes = json['body'];
    final page = json['html_url'];
    return ReleaseInfo(
      version: version,
      notes: notes is String ? cleanNotes(notes) : '',
      pageUrl: page is String ? page : kReleasesPageUrl,
      assets: assets,
    );
  }

  /// The file this device needs, or null if the release has none.
  ReleaseAsset? assetFor(UpdateTarget target) {
    for (final a in assets) {
      if (!a.url.startsWith(kAllowedDownloadPrefix)) continue;
      final n = a.name.toLowerCase();
      switch (target) {
        case UpdateTarget.windowsInstaller:
          if (n.contains('setup') && n.endsWith('.exe')) return a;
        case UpdateTarget.androidApk:
          if (n.endsWith('.apk')) return a;
      }
    }
    return null;
  }
}

/// Keeps only the "What's new" part of the release notes (drops the
/// "Which file do I download?" help, which the app does not need).
String cleanNotes(String body) {
  final lines = body.replaceAll('\r\n', '\n').split('\n');
  final out = <String>[];
  for (final line in lines) {
    final t = line.trim();
    if (t.startsWith('## ')) {
      if (t.toLowerCase().startsWith("## what's new")) continue;
      if (t.toLowerCase().startsWith('## which file')) break;
    }
    out.add(line);
  }
  return out.join('\n').trim();
}

/// "0.2.0", "v0.2.0" or "0.2.0+2" → [0, 2, 0]. Null if not a version.
List<int>? parseVersion(String raw) {
  var v = raw.trim();
  if (v.startsWith('v')) v = v.substring(1);
  v = v.split('+').first.split('-').first;
  final parts = v.split('.');
  if (parts.isEmpty || parts.length > 4) return null;
  final nums = <int>[];
  for (final p in parts) {
    final n = int.tryParse(p);
    if (n == null || n < 0) return null;
    nums.add(n);
  }
  while (nums.length < 3) {
    nums.add(0);
  }
  return nums;
}

/// True when [candidate] is a newer version than [current].
bool isNewerVersion(String candidate, String current) {
  final a = parseVersion(candidate);
  final b = parseVersion(current);
  if (a == null || b == null) return false;
  final len = a.length > b.length ? a.length : b.length;
  for (var i = 0; i < len; i++) {
    final x = i < a.length ? a[i] : 0;
    final y = i < b.length ? b[i] : 0;
    if (x != y) return x > y;
  }
  return false;
}
