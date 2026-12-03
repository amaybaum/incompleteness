# Independent plan acceptance

[PLAN.md](PLAN.md) is accepted at commit `4ad5cd532d5d3fa7f56b9be10e125e3013725284`, file SHA-256 `7c78fdf94fab67ada110ff18f7229326fd9679088a9ca6c4212805fa99a695b1`. The acceptance was given by an independent non-author reviewer who took no part in drafting the plan.

**Review rounds**
1. **`184fb51f` — REVISE, findings 1–13.** The main findings:
   - the levels had no order;
   - the controls could not fail or were vacuous;
   - dependent sets could be empty;
   - one disclosure pre-assigned a level;
   - whole criterion families were missing from the inventory;
   - the inclusion rule and timing were not fixed.
2. **`4c32aef9` — REVISE, findings A1–A9.** By this round the owner had refocused the audit on a first question, Q-A, recorded at #914 comments 7368590789, 7368650338 and 7368655666. The main findings:
   - Q-A did not say which dynamics it covered;
   - there was no adequacy threshold, and the plan required a common carrier;
   - composition was not decidable;
   - the controls tested only set arithmetic;
   - K− depended on a corpus verdict;
   - membership of the dependent sets was not fixed;
   - the census was not feasible.
3. **`f2298da4` — REVISE, findings R1–R4.** These were small text fixes:
   - pin the rule instance;
   - split Q-A adequacy into its (C2-structural) part and its observer-record part;
   - mark verdicts that rest only on the writer's reading of open targets;
   - add a control in which a G-test retains an excess component.
4. **`4ad5cd53` — ACCEPT,** after a targeted check.

**Conditions of acceptance**
1. Stage 1 (Q-A) runs first and Stage 2 follows. Both are paper-only. Adding any computation is a change of scope, and it stops the audit.
2. The outputs are proposals. No criterion and no sourcing status changes within the audit. Physical measurement sourcing remains NOT PASSED.
3. Any change to a criterion, to the sourcing status, or to the holds on #1735 and #1736 is a separate owner decision. The authority is #914 comments 7368335270 and 7368510135.
4. The plan does not land on `main` until every gap listed in §9 is closed.
5. The census runs at the accepted head. A failed control voids every Stage 2 verdict. The result receives one independent non-author review, which also checks any new composition proof.

The owner's checklist was applied in every round: test sensitivity, discriminability, non-predetermination and satisfiability of validity conditions. Under #914 comment 7368335270 the audit runs without further owner approval while its scope stays as accepted. The review is evidence of review, not mathematical verification.
