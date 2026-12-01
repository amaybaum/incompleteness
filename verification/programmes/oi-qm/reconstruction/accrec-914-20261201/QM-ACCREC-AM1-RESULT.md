# QM-ACCREC Part B under AM1: result of the replay

**Standing.** This is an author record of the Part B replay. It reads the replay output only; nothing was rerun to write it. An independent result review is outstanding (plan §9).

The record covers:
- the plan frozen at `6149ddd155260ecd5bd43c91a400319854969c14`;
- amendment AM1, checked ACCEPT WITH NITS with nits applied (`QM-ACCREC-AM1-REVIEW.md`, at `8cd56490cf8e4a797d1a62ac53df75f0794e18be`).

The original execution at `37f20899c9c4b5fa9341e3032439c5dfd2cb07a7` is unchanged. Its Part B verdict was VOID (K1 failed on the frozen signal data). The Part A verdicts recorded there stand, because Part A is independent of Part B's data (AM1 §1).

No manuscript, premise or planning status changes.

**Owner records** (quoted from the #914 comments, with author and time):
- #914 c.7309633700 (`amaybaum`, 2026-12-01T11:25:54Z), confirming in the owner's words "Confirmed, proceed as suggested." The #914 items:
  > - Limit the VOID verdict to Part B, provided Part A is mathematically independent of the failed calibration.
  > - Preserve the original failed control and its documented outcome.
  > - Authorize drafting a minimal amendment to the incompatible frozen Part B data. Preserve the scientific question, controls and verdict criteria.
  > - Obtain targeted independent confirmation of the amendment before replaying Part B.
- #914 c.7310007950 (`amaybaum`, 2026-12-01T11:42:03Z), owner decision in the owner's words. The #914 items:
  > - Approve AM1 and the Part B replay, subject to targeted independent confirmation that the amendment corrects the calibration defect without changing the scientific question or verdict criteria.
  > - Preserve the original VOID result and failed control.
  > - Retain Part A's independent results.

  The same comment says: "Minimize additional verification and procedural complexity."

## 1. Generated verdict

The headline is **NEGATIVE-SCOPED**, from rule 4 of the plan's decision rule (§6). Verdict text, verbatim from the output:

> No ready listed placement gives a persistent record in Q at c. This is a negative for the listed data only; it is not an obstruction for R_q or for nonlinear rules.

**Answer to §1, generated from the verdicts:**
- **S-AFF:** "No affine rule has a tick at which correlation on W and register attribution hold together."
- **S-COPY:** "Copy-form bijections with measure-class-preserving fibres, R_q included, hold no exact current-slice record at two consecutive ticks under a prior equivalent to product Haar; this rests on O-P2G, which has model review only."
- **Part B:** the NEGATIVE-SCOPED text above.

**Failure classification (plan §6):** a failure of the tested mechanism at the listed data. It is recorded with the same care as a positive, and it is not a no-go.

**Productivity (§A.31):** no RECORD, and no proved obstruction beyond S-AFF. The result is a recorded non-gem.

## 2. Controls and calibration

All controls returned their known answers, so the verdict is printed over green controls.

| ID | Result |
| --- | --- |
| K1 | **PASS.** The free b = 1 defect stays on ℓ with ≤ 3 sites. It translates by +2 sites per 6 ticks through t₀ + 97, stays within \|y\| ≤ 1, and has 3 sites at the horizon. AM1's correction of the calibration defect is confirmed |
| K2 | PASS |
| C-PASS | PASS: WRITE-HOLD, with t_f = t₀+2, t_c = t₀+4 and t_w = t₀+5; R4 = 1 |
| C-TRANS | PASS: WRITE-TRANSIENT, with R2 the only clause that fails |
| C-NULL | PASS: NO-WRITE |

The other checks recorded in the output:
- The free run b = 0 equals the analytic N(t).
- P1, P2 and P3 hold.
- P4 holds on every run it covers (see §5, F4).

## 3. Placements

### 3.1 Readiness (b = 0 runs)

| δ | k | Readiness | First deviation |
| --- | --- | --- | --- |
| 1 | 0 | NOT-READY | t₀+2 at (−1,1,0); the preceding neighbour sum is +2 |
| 1 | 1 | NOT-READY | t₀+1 at block site (0,1,0); sum −2 |
| 1 | 2 | NOT-READY | t₀+2 at block site (1,1,0); sum −2 |
| 1 | 3 | NOT-READY | t₀+1 at (2,1,0); sum +2 |
| 2 | 0 | NOT-READY | t₀+2 at the intermediate site (1,1,0); sum −2 |
| 2 | **1** | **READY** | none through t₀+97 |
| 2 | **2** | **READY** | none through t₀+97 |
| 2 | 3 | NOT-READY | t₀+1 at the intermediate site (0,1,0); sum −2 |

Every placement is decided within 4 ticks. The table equals AM1's disclosed prediction exactly. That prediction was readiness_AM1(δ, k) = readiness_frozen(δ, k − 1), which gives δ = 2, k ∈ {1, 2}.

### 3.2 Scored placements (both READY phases at δ = 2)

| Clause | δ = 2, k = 1 | δ = 2, k = 2 |
| --- | --- | --- |
| Contact ticks | t₀+25, then t₀+27 through the cap t₀+72 (none at t₀+26) | the same |
| t_f; t_c; window | t₀+25; t₀+72 (= the cap); [t₀+73, t₀+97] | the same |
| (R): no difference in the block before t_f | held | held |
| R1: W differs at some window tick | held | held |
| R2 with a block site, at every window tick | **failed** (the output does not record the tick) | **failed** (the same) |
| Departure | **failed**: some site of D(t) is within distance < 3 of W inside the window | **failed** |
| DS | held (automatic in Part B) | held |
| R4 | 0 | 0 |
| Label | **CARRIER-RETAINED**: D(t₀+72) is within distance < 3 of W, and Departure fails | **CARRIER-RETAINED** |
| Flag | **DESTRUCTIVE**: in the b = 1 run the block's current slice differs from its reference orbit at some tick. At a READY placement any block-site difference sets this flag, so it does not separate a destroyed block from a rewritten one | **DESTRUCTIVE** |
| Wire residue after t_c | yes: the with-block b = 1 wire differs from the free b = 1 wire | yes |

The six NOT-READY placements are not scored. ROBUST and FRAGILE do not apply.

The two scored placements have identical clause and contact records. This is an observation from the output; no symmetry argument for it is offered.

## 4. H-RDY (OQ-2)

- **Satisfiability: confirmed.** Two of the eight listed placements meet the readiness precondition under AM1's background (δ = 2, k = 1 and 2). This matches the symmetry prediction. Every failure is an S-THR coincidence (a neighbour sum of ±2) within two ticks.
- **The write is not held.** At both READY placements the arriving carrier changes the block (DESTRUCTIVE: the block differs from its reference orbit at some tick), and the junction stays disturbed through the cap. Whether the block was destroyed or rewritten into another state is not recorded. So at these data the pin H-RDY prepares a block that the signal changes but that does not meet R2 in the window.
- **Necessity, justification and elimination: still open.** This run does not test a write without the pin. It derives nothing about the pin's source (O-RDY, #866). The pin cost is unchanged: at least the block's 4 site-slices, 64 bits, plus H-BG and the wire.

## 5. §A.31 scrutiny: could the negative be an artifact of the frozen scoring?

These are findings only. Nothing is repaired, and the verdict stands as generated.

- **F1. The contact and Departure clauses count every difference near W, of any origin.**
  - D(t) is every site outside W ∪ block at which the two with-block runs differ. Contact and Departure test the distance from D(t) to W.
  - The output reports a persistent wire residue after t_c. For δ = 2 the junction line sites (0,0,0) and (1,0,0) are at distance 1 from W's sites (0,1,0) and (1,1,0).
  - So a persistent change of the wire at the junction alone keeps "contact" open through the cap and forces CARRIER-RETAINED. It does so whether the carrier is trapped, scattered into a standing disturbance, or is the junction's own response to a changed block.
  - The scoring does not separate these cases. The plan intended this: it excludes passive wakes and residues carried by the line, under plan §10 (e) and nit N2. But the label "carrier retained" names one mechanism the data do not single out.
  - The output does not record D(t)'s sites, so the mechanism is not identified here.
- **F2. The label does not depend on CARRIER-RETAINED alone.**
  - R2 fails in the window [t₀+73, t₀+97] at both placements.
  - Under the plan's first-match order, WRITE-HOLD is unavailable even if Departure is set aside, and so is WRITE-TRANSIENT, which needs Departure.
  - The window's position is forced by the cap. R2 was measured only after t₀+72, so a difference that holds at every tick of some earlier stretch would not count. The plan's window is anchored to the end of contact by design.
- **F3. R2's every-tick clause and the current-slice read.**
  - In any orbit state, the block's two sites have the current slice zero on alternate ticks together, because the two sites move in phase.
  - So two block states that differ by negation (k against k + 2) agree on the block's current slice every other tick. A held difference of that form fails R2's block-site clause by construction under D1 (current-slice reads only).
  - The DESTRUCTIVE flag does not decide whether the block was rewritten to the negated state, so whether this case is the one observed is open; the approved diagnostic (D1/D2) addresses it. It is a structural feature of the frozen R2, read only through the current slice, and it bears on any future positive at this block. It is consistent with S-COPY's two-tick obstruction, which holds only under product-Haar priors and so does not apply here.
- **F4. Procedural check P4 does not cover the two scored runs.**
  - The script computes P4 (Lemma 2.1's window) before the b = 1 with-block runs, and the output's `P4_lemma21_window_all_runs` covers the free runs, K2 and the readiness runs only.
  - Q is evaluated directly and exactly, so the labels do not depend on Lemma 2.1. Only the RZ reading of those two runs is unchecked, and the plan classes P4 as a procedural check that cannot fail scientifically.
  - The maximum |y| of the scored runs is not recorded either.
- **F5. Which diagnostics are unrecorded.**
  - The output does not record:
    - the tick of R2's failure;
    - the sites of D(t);
    - the block's state after contact in the b = 1 run;
    - the residue's extent.
  - Deciding whether F1's conflation changes the reading would need these diagnostics, which means a new run. That needs an owner decision, and it may not change the frozen labels.
- **Assessment.** The negative is not a computational artifact. The controls are green, replay matches byte for byte, and both READY placements are scored with every clause evaluated. It is a negative *for the frozen criteria*, and F1–F3 show that those criteria are strict in three specific ways: any difference near W counts as contact, the window is anchored to the cap, and R2 requires a difference at every tick in the current slice. The data do not show a held record in the block: R2 fails, independently of F1. The result is not an obstruction to writing under other criteria, data, readouts or rules.

## 6. What is and is not established

**Established, for the listed data only.** The data are Q = R_{2^16} at c = 2^15, UNIV-2's W2 background and signal from distance 8 (UNIV-2's window convention), and the two-site block at the 8 listed placements.
- Readiness is exact at the 8 placements.
- At the two READY placements the arriving signal yields CARRIER-RETAINED and DESTRUCTIVE: no WRITE-HOLD, R2 fails in the window, and the wire keeps a residue.
- Hence NEGATIVE-SCOPED over green controls.

**Not established:**
- any statement about R_q in general, about other backgrounds, blocks, offsets, signals, readouts or rules, or about nonlinear rules;
- that no carrier can write into a held block in Q;
- which mechanism keeps contact open (F1);
- the necessity or sourcing of readiness;
- anything native (D2);
- anything on #1032's requirements 2 and 3, or on countercontrol (c);
- any quantum structure.

**O-ACC and O-REC are unchanged.** No outcome of this unit moves either to passed (plan §6). Correctness bands are unchanged.

## 7. Reproduction (§A.42 item 1)

- Script: `accrec_partb_am1.py` at `8cd56490cf8e4a797d1a62ac53df75f0794e18be`, SHA-256 `abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf`. It uses Python 3 and the standard library only, with exact integers.
- Command, run in the script's directory: `python3 -I accrec_partb_am1.py accrec_partb_am1_output.json`
- Expected output: `accrec_partb_am1_output.json` (schema `qm-accrec-partb-am1/1`), SHA-256 `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39`. It was run twice in separate directories, with exit status 0 both times and byte-identical outputs.
- Runs executed:
  - the free runs b = 0 and b = 1;
  - the K2 block;
  - the 8 with-block b = 0 runs;
  - the with-block b = 1 runs at δ = 2, k = 1 and 2;
  - the toys.

  No run was left unexecuted. The six NOT-READY placements need no b = 1 run.
