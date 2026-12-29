# BUILD, card 3: S = 2.5 inside the moving world
**1. Yes, the moving world reaches S = 2.5** (ALL CASES: every coin value, all four settings, up to 512 per setting). S is above 2 with simple contacts and decisions made by cells inside the world.

| Law | Agreements 00, 01, 10, 11 | S | Each side blind to the other setting |
|---|---|---|---|
| with reversal | 1, 1/2, 1/2, -1/2 | **2.5** | yes, for all its notes together |
| CONTROL additive (all carries dropped) | 1, 1/2, 1/2, 0 | 2 | yes |

- **How.** The world makes two pairs and parts them. Only the arriving trains differ between settings. A note takes the first result; a carrier cell copies it and arms a turner. Note and carrier are untouched afterwards.
- **One new kind was needed, the bouncer.** It exchanges velocity with a half when they meet. That is one-to-one (PROVED: a chain of exchanges, each its own inverse, fixed by places and order). Without it B1's plan can't run in one pass: the result of asking *both* halves never gets ahead of a half that has already passed (PROVED for two streams passing once, with this plan and these kinds). Bouncers are there in all settings.
- **By hand:** starting places, the plan itself (from ALT), armed state of the turners at the start. B1's answer is the second note, reversed if yy was "+"; the program combines the two notes of the *same* side at reading, not a cell.
- **What it doesn't show.** The quantum link rules stay written in. The gain over 2 comes from the carry in the phases (control). Influence along links is still instant.

**2. CRIT's signal is confirmed.** Turn, far side turns, turn back with the *same* turner: own digit is 0 in 16 of 16 cases. Without the far turn 8 of 16; with a fresh turner 8 of 16 either way (ALL CASES).
**Corrected claims (they replace those in REPORT.md and REPORT-2.md):**
- A turner may be used **once only**, also for undoing. A second use undoes the first only if nothing linked to the cell was changed in between, elsewhere included.
- "No signals" holds for plans with a fresh turner for every turn, blank start, even independent coins, and deciding cells never turned or changed later. It does **not** hold for arbitrary plans; the permanent copy is a condition on plans, not something the law enforces.
- The law without the sign term alone isn't the ordinary law. The ordinary law drops every carry in the phases.
- S = 2 in REPORT.md holds for one simple question per setting; with decisions by results it is 2.5.
*Forecasts (hashed before):* right. Not checked by a second participant.
