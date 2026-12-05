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

## Result review

An independent non-author reviewer reviewed the combined result (RESULT.md) against the accepted plan. The reviewer:

- read the cited owner comments through the API and confirmed every owner quotation verbatim;
- re-derived the Stage 1 composition;
- confirmed each direction of the finite-horizon equivalence against its kernel witness;
- spot-checked SC-02, SC-03, SC-05, SC-08, SC-09 and SC-24 to SC-28 against their sites.

| Round | Result commit | RESULT.md SHA-256 | Verdict |
|---|---|---|---|
| 1 | `d92669e0` | `eadd857de4f953468bd161c0d513437db390387152e3559a9106a2349562fdb0` | revise (12 wording fixes) |
| 2 | `57cc739e` | `0d71009a49f26e4ae8ab2d2af193b5a739782b9f0047b8a3aaaba7c036d22939` | accept |

Round 1's fixes:

- witnesses for both directions of the (C2-structural) statement;
- a corrected Main citation;
- SC-08 reclassified as traced in part;
- a ninth orphan;
- completed lists;
- the split (A) level difference stated (R-o against R-f);
- quotations of the off-main rows used;
- removal of references to an unrecorded review;
- a corrected section reference;
- the K− and SC-09 readings recorded;
- one label corrected.

No verdict was reversed. Round 2's three optional points are applied in the accepting commit.

The accepted result is RESULT.md with SHA-256 `e1906cbf7fdb8c30bb0e040603d00af6a7fa08b1245bc27ee6aecaff2f3c6167`. Of the 25 criteria with dependent claims:

- one verdict is decided by a traced claim;
- two are traced in part;
- 22 rest on reading only.

The classification is therefore not established as a whole. The proposals in Part III are for owner decision, and none is adopted. Physical measurement sourcing remains NOT PASSED.
