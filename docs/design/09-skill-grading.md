# Design Sheet 09: Skill grading and player development

**Purpose:** Grade a player's baseball or softball skills and turn the weakest ones into a simple 4-week program, then grade again to see progress.

**Mockup:** [`mockups/09-skill-grading.html`](mockups/09-skill-grading.html) (preview: https://claude.ai/artifact/UHLkddnzNmo3kQKdQC2SFy)

## Where
- Athlete profile: **Skill grades** card with a **Grade** button, the skills being worked on, and past gradings (date, overall, change). Tap one to open it.

## Grading page
- Date, then the scale as two buttons: **1 to 5** / **20 to 80**. A line under it says which one the athlete's age suggests (15 and older: 20 to 80). A small key lists what the numbers mean.
- One card per area (Hitting, Throwing, Fielding, Pitching, Catching, Baserunning) with an on/off switch to skip it. Pitching and Catching start off unless the athlete plays P or C.
- Each skill: name, what to look for, last time's grade, and a row of 48 px number buttons (1-5, or 20-80 in steps of 5). The picked number turns gold and its meaning shows underneath. Tap again to clear.
- Softball athletes see Slapping and Windmill mechanics instead of the overhand pitching mechanics.
- Big **Save and build program** button.

## Results page
- Overall grade and change since last time. If the last grading used the other scale, a note says it was converted for the comparison only.
- **Development program** card: Focus (orange badges), Strengths to keep (green), then Weeks 1-2 "Build the skill" and Weeks 3-4 "Game speed" with each drill's name and how-to.
- One card per area: each skill with its grade (gold), a bar, its meaning, and an up/down change.
- PDF button: printable program with check boxes for each session, plus all grades.

**Status:** Built in v0.8.0.
