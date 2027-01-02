# Critic: check of out/ASSESSMENT.md (read 09:08 UTC; no computing on the meter)
Numbers not named below were compared with the reports and agree. Order: must change, should change, minor.

## Must change
1. **Line 54**: "but none was seen to leave a hot start."
   Contradicted by B2/follow. census2.c splits every twelfth HOT run into pieces (source 3 = `pieces(3,1)`) and tests them alone: 3 of 8 (m1.txt) and 20 of 59 (m2.txt) mover types were FIRST found that way.
   Only my own test (100 dense 3x3x3 starts, |u|<=3, diag only) gave none.
   -> "They arise by themselves from small cold starts, and some also come out of small starts that turn hot. In 100 dense hot starts the critic saw none."
2. **Line 110**: "the rule has no exactly conserved local energy, as SM section 4.2 proves for q >= 5."
   I couldn't confirm the citation. In the checkout incompleteness (820519cf0) SM section 4.2 is "Factorization into Dirac operators"; it speaks of chaos from rounding and I found no such proof or q >= 5 there.
   That checkout may not be the version meant; I looked at no other version. -> name the exact version, theorem, rule and class of energies, or write: "we know of no exactly conserved local energy for this rule".
   Next sentence: "With such an energy, bounded from below, a small disturbance couldn't heat the empty state without end" is false as a rule. Bounded below isn't enough: the empty state must be the strict minimum, with energy growing
   with the size of the disturbance (as for E of the linear rule). -> "With a conserved local energy that is zero only in the empty state and positive elsewhere, ..."
   "That is exactly what question A asks for" -> "Question A asks for such an energy in a different, particle-like model."
3. **Line 12**: "**Heat removes the binding force.** In a warm background, lumps move on average exactly as under the linear rule ... The linear rule holds nothing together." **Too strong for the evidence.**
   What the test (MAIN/lin2) shows: one lump shape (width s=3), two strengths, one noise (w=1), 30 ticks, the MEAN over 96/288 seeds equals the linear field: D = 0.0006(8) and -0.012(13), both controls passed.
   What it doesn't show: (a) a mean says nothing about single runs. A body that survives but wanders or loses its phase, or survives in a few per cent of runs, also averages away; (b) 30 ticks are about three crossing
   times of the lump, the body definition needs ten; (c) no known bound body was put in; the cold control only shows that rounding matters in the cold, not that it binds there; (d) w=1 makes the remainders mod 3
   exactly uniform at the start, the most favourable noise. Weaker or sparse noise wasn't tested; (e) the sheet itself says it was made after seeing B1 and B2, and its first run was void.
   -> "**In a warm background we found no average binding force.** One lump shape, at two strengths, followed the linear rule on average for 30 ticks. This speaks against bodies held by an average force, but doesn't exclude bodies in single runs."
   Line 108 likewise: "on average the force is gone" -> "no average force was measured". "the state is stable in kind": the warm state heats steadily for ever -> "the warm state keeps its character while it heats".
   Line 122: "speaks against large bound bodies in any warm state, however long one searches" -> "is an argument against large bound bodies in a warm state like the one tested; it isn't a proof".
4. **Lines 81-84, table.** Strength 30: "1.005" warm against "1.04" cold looks like no difference, but the cold lump deviates massively. The projection hides it.
   -> show the squared deviation from the linear result, relative: strength 30: warm 0.0006 +- 0.0008, cold 1.97; strength 3: warm -0.012 +- 0.013, cold 8.1. Projection as an extra at most.
5. **Line 109**: "**So the rounded rule has no condition in which useful waves and robust matter exist together.**" A universal negative from bounded searches, and partly wrong: in the cold, strong short axis waves live long
   (B1a: amplitude 64, wavelength 16: 126 periods; B1b: amplitude 256, wavelength 64: about 200). What is missing is robust matter, everywhere.
   -> "We found no condition in which robust matter exists, so useful waves and robust matter weren't shown together. Fragile movers exist only in cold surroundings. There, axis waves live long only if strong and short,
   and the perfect diagonal waves don't act on matter."
6. **Line 53**: "They work for every tested q from 5 upwards if the background value is at least 2 and at most q-3." "They" reads as all movers. Tested: five small movers with |u|<=2 (q up to 12, new ones up to 9). The fastest
   reaches 3 with both signs, so c=2 leaves no room for it (not run). -> "The five smallest ones checked work for ...; a mover with larger values needs more room."
7. **Line 136**: "If it says yes, the pushed-body test becomes possible for the first time." Not yet: A also lists missing balanced tables for linked groups of four or more. -> "If yes, the next missing piece is the same count for
   four and more linked particles; only then can a body be pushed."

## Section 6, use of the frozen rules
8. Honest in the main: it says that another reading is possible and why. Three repairs:
   - **Line 120**: "the table in the plan says *deprioritize*". Add which text governs: the later owner-refined rule asks for "sufficiently strong" evidence, and defines it as B1 no gain in both programs, cold AND warm, and B2 at M0/M1
     after exhaustive small searches. By the letter of B1.md's axis-wave definition the first half IS met. -> add: "By the letter, B1's half is met; the choice hangs on how B2 is graded."
     The third reason (diagonal waves) is therefore a point about scope, not about the frozen reading. The first two carry the weight. Mark it so.
   - **Line 117**: "Not clearly" -> "Not in our reading; by the letter it can be argued (see below)".
   - **Lines 15, 136**: "lower its priority for matter" isn't one of the three frozen verdicts. Say "Verdict: retain. In addition, as my own advice, ...", so that the owner sees which part is rule and which is advice.

## Should change
9. **Line 9**: "The investigator and I had predicted none." B2's SHEET-2 did. In PLAN-FROZEN.md the coordinator predicted only the standing survivor and no gain with scale. -> "The investigator had predicted none", unless a dated record exists.
10. **Line 75**: "**A few per cent are clean collisions.**" Only in some pairs: diag on flipping cell, cube, ring, diag, strength 4: 2-6 %; the shift of a resting cell 42 of 5,954 (0.7 %); h0_1 against diag or diag against h0_1, and the three-cell mover on cube, ring or itself: none.
    "a resting cell" is the unbound flipping cell; it ends 4 cells back towards where the mover came from. Add: "The target usually takes no recoil: the rule keeps no momentum."
11. **Line 65**: "Movers 3 cells wide along an axis | 14 to 16 %". The three-cell mover (12 %) is also 3 wide and moves along an axis. -> "The two period-5 axis movers".
12. **Line 69**: say why the score is level: the number of deadly changes grows with size (45 of 128 up to 385), the tested box grows too. One phase per mover was tested; differences of 10 points mean little.
13. **Line 71**, definition: add "and, if it was moving, at least half of its speed".
14. **Line 11**: "Only larger numbers help". Also more wavelengths side by side (life grows with volume / wavelength^3). -> "At fixed shape and direction, only larger numbers help."
15. **Line 28**: the four L=128 lives of the second program weren't checked by reversal (budget). Without them s = -0.24 [-0.54, 0.06], same reading. One clause.
16. **Line 31**: name the reach: noise 1, 2, 3, 10, wavelengths 16-64, short scatter measure, not lives.
17. **Line 32**: "averaging over more cells then exactly cancels the longer period" -> "... cancels the longer period and the weaker restoring force" (L^3 against L times L^2). "exactly" holds for the estimate.
18. **Line 36**: add "away from the ends of the alphabet" to "any other field evolves as if the wave weren't there".
19. **Line 40**: "For fixed q, long enough waves always lose": measured for q=32-128, otherwise an estimate. Say so. **Line 42**: the growth as wavelength squared follows from the formula; only one pair of runs (35 -> 125 periods) shows it.
20. **Lines 96-103 (A)**: say that it is a two-dimensional square lattice, while B1 and B2 are three-dimensional. "keeps energy ... exactly": add "for three particles alone in an empty plane".
    "has nowhere to come from in the reversed process" -> "can't be run backwards". "With fixed neighbours, no such step exists unless ..." -> "in general".
    **Line 103**: "The literature gap is therefore narrowed, not closed." The gap was a LOCAL model; this one isn't. -> "The literature gap stays open; the count shows where the difficulty sits."
21. **Line 107**: "A broken body is such a lump." B2 marks this as its reading, not tested. -> "A broken body is probably such a lump."
22. **Section 7**, add: "The wider census (23 movers, the fastest one, 6-65 %) and the ignition shares were not recomputed by the critic; the heat test was only read. My critic's extra searches had no sheet hashed in advance."

## Minor
23. Line 10, "every tested body": name the number, three by B2 (diag, one axis mover, strength 3), two of them again by the critic.
24. Line 55: "about 240,000 starts and 80,000 pairs": part of it (90,000 and 30,000) is estimated from running time, the counts were lost. Say "about, partly estimated".
25. Line 93: "no body survives" -> "no tested body survives".
26. Line 149: write the check start as done only after the push.
27. Line 152: I can't confirm the order of freezing from the files I read.
Processor time by the ledger at 09:09: B1a 270.3, B1b 247.3, B2 304.9, A 7.9, critic 87.3, coordinator 22.7, sum 940.4 s. (CR's file reading at this step ran outside the meter.)

## Bottom line
"Retain" is supported. The main risk is section 3's heat argument carrying more than it can: it is one lump, 30 ticks and an average.
