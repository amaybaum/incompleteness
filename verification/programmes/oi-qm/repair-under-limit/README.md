# Repairing a protected record under a limit on extraction

WIP / UNVERIFIED. Research draft, not for merging. The plan is in [`PLAN.md`](PLAN.md). Issue: #2104. Related: #2105, #2106.

**State after stage 1 (first reports, not yet criticised).** Builder and opponent worked without seeing each other's results or the coordinator's sealed note ([`NOTE.md`](NOTE.md), checksum published before the start).

- **Repair and limit can be joined**, for prepared blocks of five cells and one fault per cycle. The builder gives two laws; the opponent found one of them from the other side.
- **It can't be done if insiders may know everything except the record**, when repair works through facts and cells carry no labels (opponent, paper proof).
- So there's a price: either the bond between the cells of a block is written into the law, or the supplies carry digits that nobody knows. If insiders know L digits' worth about the supplies, the bound rises from n to n + L (paper proof).
- The sealed note was partly right. Its no-go for known supplies and the idea of the law hold. It left out that the token digits must be unknown as well; the Lean work and the opponent both show that this is needed.

**State after stage 2 (not yet criticised).**

- **One law of motion runs by itself**: seven contact rules on a plane lattice; places and speeds alone decide the meetings. All contents, all 40 shifts and all 32 ticks of a period: 933,120 runs, 0 wrong late answers. A second program, written from the text only: 192,000 runs, 0 wrong; run back exactly. Shifts closer together than about 60 ticks break it.
- **The limit in Lean**, for the law's contacts without places and flights: for every plan, a guess of the message is right in at most a fraction q^-n of the fitting starts, when all token digits are unknown.
- **Either-or** (paper): a law that repairs through facts and keeps the limit needs block identity in the law or ignorance about its supplies.
- **By hand:** the rule table, the roles, a prepared timetable, endless streams of unknown digits.
