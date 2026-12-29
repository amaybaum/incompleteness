# AUDIT-A, card 2: criticism of the other audit (N10/OPP/REPORT.md)
**Its clashes stand, with four corrections. New: the repair "inside OI" costs the limit.** Nearest-neighbour rules that keep the pairing are all linear. With range two there are nonlinear ones, but their three-cell contact opens a record completely. 17.3 s used for this card; sheet hashed first; programs both.py, both2.py, find.py.
## 1. Quotes and level of the three "real" clashes
All quoted lines I checked say what is claimed (Substratum 48, 100; Main 76, 80, 82, 700, 708; GR 48, 590, 766).
| Clash | It is with | Correction |
|---|---|---|
| 1 linear law | an **assumption** (A5), as said | "Worthless" holds only if all digits fed in are known, as in Linear.lean ("known to them") |
| 2 stirring against frozen horizon | a **reading** (horizon as realization) | right; not an axiom, and C2-structural allows fast dynamics |
| 3 same digits protected and memory | **not C4's wording** but M1-T: observed memory lies in the accessible part (Substratum 122) | its table row says "condition C4", its own text says "not a clash with C4's wording". Use the text |
- **Unknown digits fed in (ring 16, q=3, fed opposite the window; CALCULATED):** next digit right 1.00 with none, .99 at one per 50 ticks, .93 at one per 10, .34 at one per tick (chance .33). So foreign contacts delay the attack only if frequent. If they come from cells inside a wholly linear world, the attack returns with more digits. Attackers alone at the store win after 18 readings.
- **Its section 3, line by line: right.** Three states and a clock suffice (before the two histories part, one state means "still both"). One of the two laws differs from even by at least d/2, and the total difference is at least p0*d/2, also if the ideal chance of that history differs. But p0 is tiny for long histories, so it excludes only memory effects with *likely* histories. And only for the store's digits: record cells may show memory freely (my first report).
- **Its section 4: right** for the visible part as a whole, one-to-one steps, uniform and independent hidden part. "No cooling" is too short: one part of the outside may be cooled at another's cost. It doesn't say the harder point: if the uniform measure covers *everything*, there is no clean stock at all. It needs the conditional reading "given the present outside".
## 2. Do pairing AND protection fit under one law x_next = F(neighbours) - before?
- **Exact pairing for all differences of states forces F to be affine (PROVED):** from dv1.(f(v2)-f(v0)) = dv2.(f(v1)-f(v0)) with dv2 one step, f is affine.
- **Weaker, "mutual":** a step in cell j changes f_i exactly as a step in cell i changes f_j. Then f comes from one function S. Without self-term S has only products of cells that are mutual neighbours. Ring (5 or more) and cubic lattice have no triangles, so S is quadratic and **the rule linear (PROVED; ALL RULES on a ring: q=2, 4 of 16 mutual; q=3, 9 of 19,683; none nonlinear).**
- **With range two there is one:** S contains x_(i-1) x_i x_(i+1), so f_i = v_(i-1)+v_(i+1) + v_(i-2)v_(i-1) + v_(i-1)v_(i+1) + v_(i+1)v_(i+2). Mutual, mirror symmetric, no self-term, and a state-dependent graph in OI's sense (link i to i+2 is open when the cell between is 1). CONTROL: OI's own example isn't mutual.
- *As a store* it is mediocre: strongest parity among 13 readings .25 at N=18, read every tick (linear law 1.00; OI's example .02 at N=16). With products of four .06. Read every 5 ticks .11, best variant .02. Long life: GUESS at most.
- ***The limit falls (PROVED by example, q=2).*** Record (x,p), helpers 1 and 2 = (0,p1), (0,p2). (a) gate: x2 = x, record p + p2. (b) turn 1: (p1,0). (c) three-cell contact S = x1 x2 x0: helper 1 gets x*x = x; helper 2's p becomes p2 + p1 x; the record's p + p2 + p1 x. (d) turn and show all three: facts p2 + p1 x, x, p + p2 + p1 x. First and third give **p**, the second gives **x**. Both digits, always; 0 clean digits beyond the two helpers.
  - Random search: 24 of 95,578 plans with that contact beat 1/2. CONTROL two-cell gates only: 0 of 31,097. (My first test of 6,000 plans found none; its control failed too, so it was void.)
- **So under one law for all cells there is a dilemma:** linear keeps the limit but gives no store; mutual and nonlinear gives a store but its contact opens records, *if observers can do it on records and helpers*. KICK escapes because only **facts** choose gates. OI has no cells without partner digits. **Missing sentence: "a coupling may depend only on digits that are already facts, or that no record can touch."**
- Not shown: that a lattice running such a law lets observers steer this plan; other rules (not second order, link variables, larger range) aren't covered.
- This corrects my first report: for P1a "links symmetric and from one function" isn't enough.
## 3. Joint table
| | Joint verdict | Agreed? |
|---|---|---|
| P1 | pairing follows for the linear rule; "one of two" doesn't: visible sites show both digits | pairing yes; second half only mine |
| P2 | cut follows from the definition of the observer; one single place for new facts is extra | yes; unread digits outside the store only mine |
| P3 | clashes with the horizon as slow bath; fits fast hidden dynamics | yes |
| P4 | follows as default; constraints at the horizon disturb independence | yes |
| P5 | rule fixed; clock must be part of the state: extra | nearly: "apparent" there, "extra" here |
| P6 | for a stated time only | yes |
| P7 | clashes with the wave law and two-way horizon; allowed by C1 | yes |
| P8, P11 | exact law follows; kind and rate of noise extra | yes |
| P9 | not implied | **no:** "no clash" there; I ask what counts as outside (10^183 positions, Main 218) and what lies *behind* the boundary |
| P10, P12 | stock extra; endless supply clashes with uniform measure and finite world; common tick follows | yes |
| P13 | decisions need a nonlinear rule; plan independent of the key is OI's measurement independence | complementary |
| C1-C4 | compatible if hidden part splits: one returns, one protects | yes |
