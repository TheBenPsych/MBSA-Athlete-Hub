# Design Sheet 16: Look upgrades

**Purpose:** Make the Dugout Dark look feel more polished and rewarding to use.

**Mockup with picks:** [`mockups/16-look-upgrades.html`](mockups/16-look-upgrades.html) (preview: https://claude.ai/artifact/4vHMqbYrM2pMZTnBKsYeLy)

Ben picked all seven on 2026-12-16. They ship in three releases.

## Release 0.15.0
1. **Personal-best celebration.** When saved results beat an athlete's earlier best (test entry or test day), a gold card pops up over the app: "NEW PB", the number in big scoreboard digits, the athlete and test, with gold and teal sparks. It goes away after about 3 seconds or with a tap. Several PBs at once show up to 4 and "and N more". No motion when the device asks for less motion.
2. **Goal lines.** Progress tab, Athlete view: **Set a goal** / **Change goal** opens a box for the target (with **Remove goal**). The chart draws a dashed gold line labelled "Goal 85.0", and a Goal tile shows "2.6 mph to go" or "reached!". The athlete page shows "Goal 85.0" under that test. Body measurements have no goals. Database version 8 adds a synced `goals` table; nothing existing changes.
3. **Scoreboard numbers and motion.** Stat numbers use Barlow Condensed ExtraBold (built into the app, SIL Open Font License), 38 px. Screens fade forward when opened, main tabs fade and lift in, and stat numbers rise in when they appear. All motion is off when the device's "remove animations" setting is on.
5. **Green / yellow / red rank.** Under each result on the athlete page: a colored dot, an arrow and words, for example "Top 20% · High school", "Middle · High school", "Lower third · High school". Thirds of the age group at MBSA by best result. Only with 5 or more athletes in the group who have the test (same rule as the player card). Never color alone.

## Release 0.16.0
4. **Athlete photos** on the athlete list, profile and player card; gold initials when there is none.
6. **Light mode** switch in Settings.

## Release 0.17.0
7. **MBSA logo** in place of the "MB" badge, once Ben sends the file.
