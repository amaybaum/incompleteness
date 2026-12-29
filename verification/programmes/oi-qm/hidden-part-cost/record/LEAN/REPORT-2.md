# LEAN, N12 card 2: a limit from "no signal"
**All four items are proved.** `LimitFromSignals.lean`, output `LimitFromSignals.out`: rc 0, no `sorry`, no `native_decide`, standard axioms only. 10.3 s for this card. Expectations first (`SHEET-2.md`, `.sha`): all held.
**Correction to OPP/REPORT.md section 2:** its quantum number "0.10" is wrong. (2.83 - 2)/4 = 0.207, as on your card. Its formula and the 0.5 for S = 4 are right.
## Statement (LEAN)
Only chances of visible results occur: no hidden digits, no determinism, no lattice.
- *Normal test:* chances q(A, B | a, b), value S. *Reader:* the right side gets both answers from one pair, chances p(A, B0, B1 | a). *No signal:* the chances of (B0, B1) don't depend on a.
- *Error e_b:* the largest distance, over both a, between what (A, copy B_b) shows and what the normal test shows. Distance = half the sum of the differences of the chances. This needs no "true answer" existing beside the copy. If one does exist, the distance is at most the chance that the two differ (`dist_le_differ`).
1. `limit_from_no_signal`: **e0 + e1 >= (|S| - 2)/4**. `errors_together`: the four errors (each a, each b) add up to at least (|S| - 2)/2. `never_both`: above 2 nobody reads both answers without error.
2. Controls. `control_reached`: for EVERY S from 2 to 4 a reader without signals reaches the bound exactly: answer 0 right, answer 1 equal to it but turned round with chance (S-2)/4. `control_ends`: S = 4: one right, the other a pure guess; S = 2: both without error. `control_signal`: with S = 4 and a reader who is told the left setting, both answers come out right. So "no signal" can't be dropped.
3. `quantum_value`: at S = 2 root 2 the errors add up to at least (root 2 - 1)/2, more than 0.2.
4. `no_perfect_copy`: if the right half could be turned into two halves that each answer like the original, whatever the other is asked, then |S| <= 2.
## Where it belongs
Not new in substance. Masanes, Acin, Gisin, quant-ph/0508016: no signals and a Bell violation imply no perfect copying. That both answers together mean S <= 2 is Fine's argument. (Both cited from the card and from OPP, not looked up.) I don't know whether the bound with errors is in print in this form.
## By hand, not covered
- "No signal" is a premise, also for the act of reading both answers. It isn't derived from any law.
- The left side's settings are chosen freely, and p is the same kind of pair as in the normal test.
- The controls are lists of chances, not worlds with a law. The bound is for one pair and two settings per side.
- It limits reading two answers of a pair with S > 2. It says nothing about records that aren't halves of such pairs, nothing about S = 2, and nothing special about the quantum value.
Nothing here says that OI or quantum mechanics is derived or refuted.
