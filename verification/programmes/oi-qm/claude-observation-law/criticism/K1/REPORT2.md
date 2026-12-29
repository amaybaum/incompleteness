# REPORT2 K1 (critic of I2)
FIRST2.md was hashed (FIRST2.sha) before returns2/ was opened. Own programs: my/f.py (E2, E3), my/g.c (E4-E6, written separately: one class on a zigzag, in-place update). "Checked" = run or proved by me; "memory" = literature, not looked up.

1. **OK** E1 (PROOFS 1). Superposition proof correct. My objection in FIRST2 (threshold reading) concerns only an outside description; I2 says so itself ("they have to be dynamics"), rightly.
   This also weakens the threshold example in finding 16 of my REPORT.md: it is valid for coarse descriptions, not for an apparatus made of the additive law. The contradiction with I5's own key-subtraction example stays.
2. **OK, narrow** E2 (PROOFS 2). Same proof found independently; 20000 random cases, 0 violations, largest ratio 0.95. Hidden: the target set must be fixed and sit at a named place. For "somewhere in a large world" u is near 1 and the bound is empty; D counts all order on the backward cone, which grows with time.
   "Dynamics never helps formation" holds for the uniform start only. Known in substance (memory: data processing, binary relative entropy).
3. **OK** E3 theorem (PROOFS 3) is correct and tight, for any bijection. It is the best general statement of this return: it adds up over resets.
   **OVERCLAIM** in the REPORT's Answer: "Such service costs one bit of order each and must end in a finite world" omits the condition that carries it (the source never comes back). It stands only in the table column and PROOFS. Counterexample without it (checked, 4 sources): copy into one blank cell, check, un-copy with the same source, repeat: any number of checked records at D = 1.
   In a closed finite world sources do come back. Correct: "service from sources that never return costs ..., and ends".
4. **OK** E4 service theorem (PROOFS 5). The induction is sound: after 12 steps the next carrier is 4 to 6 sites from the new left end and `rest` covers the waiting. My runs: spacing 14, random even gaps 14-22, and spacing 4: 180 streams of up to 60 random carriers, both bodies, both alignments, 0 errors; spacing 2 fails 60 of 60.
   **GAP, wording:** REPORT table "carriers >= 14 apart" must read "even spacing, same sublattice class, all from the same side, blank otherwise". A carrier of the other class passes without ever meeting the body, so it is never recorded.
5. **OK** Lean. Swap354.lean compiles, axioms: propext only. `one_pass` = the 8 cases (4 bodies x 2 values) in a 40-cell window for 12 steps; `rest` = 2-step stability. Nearest edge is 13 cells away, so the window equals the infinite line. "Unlimited" and the infinite line are NOT in Lean; REPORT says so ("one pass", assumption 6).
6. **OK** E5: my program gives exactly 487 formed and 351 formed-and-serving, with the same split by delay (95, 216, 34, 6).
   **OVERCLAIM, small:** "It forms from 8.6 % of all random 6-cell clouds": formation is 11.9 %; 8.6 % is formation AND service. "Cloud" = six neighbouring values of ONE class over two time slices; the other class is ignored. Body list limited to 12 shapes by the cap of 40: 9 more clouds end in longer pairs/strings that serve equally (496).
   Of the 351 only 95 have delay one; in the other 256 the train also runs through debris carriers that hold values.
7. **FALSE, small** PROOFS 8 / REPORT "266 clouds without a detected body also give a delayed answer": an artefact of the output buffer (`m<40` in `stream`, s5.c). With the same cap I get 266; with a buffer of 400 I get 322. The 354 row should read 322; the other rows of that column (560, 576, 241, 154, 16) used the same buffer and need a rerun. The correction strengthens I2's own counterexample.
8. **OVERCLAIM** E6 / "dies quickly in disorder", "0.3 % disorder already stops long service in 94 %". The numbers are reproduced (0 of 1000 at 1 %; 52 of 1000 at 0.3 %, I2 has 60). But the test asks for an exact match with the *sent* list over about 640 ticks, so a stray carrier that the body faithfully stores and releases also counts as failure.
   It is a lifetime, not a threshold: at 0.1 % 386 of 1000 pass. Body still seen near its place at t=72 / 200 / 640 (no signals sent): 0.3 %: 782 / 508 / 142; 1 %: 468 / 195 / 97, where unprepared runs already show 0 / 24 / 73. So at 1 % the body is really gone by 640 ticks, not at once.
   Correct: "at filling 1 % no body served through 640 ticks; the lifetime is a few hundred ticks at 0.3 %".
9. **OVERCLAIM, small** "loss rate about 0.2-0.5 rho^2 per slot": from I2's own output law 354 gives 0.27, 0.21, 0.16 at rho = 0.05, 0.1, 0.2. The upper value belongs to law 366. The coefficient is not constant, so rho^2 is a rough guide only.
10. **OVERCLAIM** PROOFS 4 "Which small laws can have resting matter and clean carriers ... q=4 is the first case." True for a *single* resting cell and single-cell carriers. I5 found 48 three-valued laws with a recurrent bounded pattern and an exact glider. Title and last sentence need "single-cell".
11. **OK** Parity results (PROOFS 6): x mod 2 follows the released q=2 rule, hence a record can never decide whether or where a carrier goes; odd defects never heal; at most half of all clouds end clean. Proof checked. This is a structural limit on law 354, stated fairly.
12. **OK, wording** Law search: 411, 66, 92, 18 match the output files. The search is a selection from 4096 laws; I2 says so. "Copy in a stream: 0" depends on words of at most 3 carriers and 40 bodies.
13. **OVERCLAIM (definition)** "recorder ... keep obtaining new information". The value is moved, not copied: nothing is held beside its source. By I5's strict meaning it is no record; it is a delay line of one place. I2 concedes this near the end ("one-step shift register"); it belongs in the Answer.
14. **E7** fair, with two changes: "only under a changed law" is shown for the released rule (E1), not for the rounded d=3 rule (one d=1, q=4 rounded rule was tested); "only in blank surroundings" is a finite test, not a theorem. "Not an observer" is right.
15. **KNOWN (memory)** Two-particle memories written by passing signals in one-dimensional reversible automata are of the kind studied as soliton / particle collision computing (e.g. box-ball systems, Steiglitz; conservative-logic delay elements, Fredkin-Toffoli). E3 is a Landauer/Bennett-type account; un-copying is Bennett's reversible erasure. I2 cites none.

## Comparison with I5's silent-value law
They agree on the main point and are close relatives. I5's law g and I2's law 354 have identical tables except one entry: G(2,3) = 3 in g, 1 in 354. Against the released table g changes three entries of the pair table (0,2), (1,2), (2,3); 354 changes the first two.
Both need the silent value 2; both leave a lone 2 at rest; neither contradicts the radiation theorem (D), whose condition fails exactly there.
They differ in what a passing carrier does (checked):
| | lone 2 | "22" / "2.2" |
|---|---|---|
| g | survives, flips the sign of each carrier (a fixed mark that is read) | passes values unchanged, delay 0: nothing stored |
| 354 | not a stable reader: after the first carrier it emits a long stream of 2s | stores the value, returns the old one, delay 1 |
So g reads but was never written; 354 writes and reads, but only by exchange. I5's sentences "pulse collisions did not create a 2: it must be supplied" and "record ... written by waves" are limits of g, not of silent-value laws. g is sign-symmetric; that fits I2's finding that no sign-symmetric law of the family both forms and serves.
I5's next test ("a compact object that survives waves AND is written by them") is answered yes in d=1 by 354; I5 asked it for d>=2, where it is open.
Tension: I5 counts a record only beside its source; I2 serves without that. The two reports must use one word for "copied and checkable" and another for "moved".

## Strongest result, counterexample, next test
- Strongest: the service theorem for law 354 (one body, blank line, same-class carriers with even spacing >= 14, any number). As a general law: the summed budget of PROOFS 3.
- Strongest counterexample to its *meaning*: the same delayed release comes from one receding carrier without any body, and from at least 322 body-free clouds. To its *robustness*: two carriers 2 sites apart, or 0.3 % filling, end it.
- Most decisive test: one closed ring, law 354, no hand-made source: random start with a stated share of filled cells, no preparation of body or carriers. Measure per bit of D how many exchanges bodies really perform and how long they last, against the same count for body-free runs. If bodies do no better, the "recorder" is only the blank line itself.
  Second: a body in a law where parity is not additive that decides whether a carrier leaves.

## Not checked
Laws 362, 366, 355, 994 (except table reading), two-receiver test, damage test (375), correlated starts, ring reading, uniform-density count, the law searches (only the sums), copy search, all statements about the papers. Of the programs I read s5.c, gap.py, gen354.py, l4.h, exp1.c, uni.c, body.c; the rest only in part or not. Used 51.5 of 160 processor seconds in total (12.2 in this part).

## Summary
1. The core of I2 survives. Service theorem for law 354: proof sound, Lean states one pass as claimed, 180 long random streams without error in my own program.
2. The counts 487 and 351 are reproduced exactly by an independent program, including the split by delay.
3. E2 inequality and E3 theorem are correct; E3 (cost summed over resets) is the best general statement.
4. E3 needs "the source never returns". Without it one blank cell gives any number of checked records (copy, check, un-copy). The REPORT's Answer omits this.
5. FALSE, small: "266 clouds without a body" is a buffer limit of 40 outputs; the count is 322. Other rows of that column need a rerun.
6. OVERCLAIM: "forms from 8.6 %": formation 11.9 %, formation and service 8.6 %.
7. OVERCLAIM: 1 % disorder "stops" the body: it is a lifetime (a few hundred ticks at 0.3 %), and the test also fails when a stray carrier is stored correctly. At 0.1 % 39 % pass.
8. Wording: carriers must have even spacing, the same class and the same side; others pass unseen.
9. "First case q=4" holds only for single-cell matter; I5 has three-valued examples with wider patterns.
10. Nothing is copied: the body is a one-place delay line. By I5's strict meaning it is not a record beside its source. Use two words: copied, moved.
11. I5's law g and law 354 agree and differ in one entry, G(2,3). g reads a fixed mark and cannot be written; 354 exchanges values. Silent value 2 is the common ingredient.
12. I5's open question "written by waves" is answered yes in d=1, open for d >= 2.
13. Strongest counterexample: one receding carrier does the same without any body.
14. Deciding test: closed ring, random sparse start, nothing prepared; exchanges per bit of order with bodies against without.
15. "Not an observer" is right; "only under a changed law" is shown against the released rule, not against the d=3 rounded rule.
16. Correction to my first report: the threshold example in finding 16 applies to outside descriptions only.
