# QM-ACCREC diagnostic D3: the anti-phase register, result

**Standing.**
- Author record of D3 as specified in `QM-ACCREC-DIAG-PLAN.md` rev 1, §4. The design, the controls and the decision rule were fixed before D1 ran.
- Owner decision: #914 comment 7311649715, `amaybaum`, 2026-12-01, quoted: "Execute D3 after independent acceptance of D1/D2. Retain H-RDY-AP as provisional." The original writer reports acceptance before execution. The retained D1/D2 review (`QM-ACCREC-DIAG-RESULT-REVIEW.md`) is ACCEPT WITH NITS. It first appears in the same published commit as the D3 outputs, so the order is author-attested.
- H-RDY-AP is a named provisional hypothesis. It is posited, not adopted, and nothing here changes that.
- The independent non-author [result review](QM-ACCREC-D3-REVIEW.md) returned ACCEPT WITH NITS at `b54a3198adbdc36e9022232662ef67054b456916`. It checked the retained evidence and applied the D3 rule to those data. The following report incorporates its corrections.
- Unchanged by D3:
  - the frozen unit's verdicts: the AM1 replay NEGATIVE-SCOPED, the `37f20899` Part B VOID and Part A;
  - O-ACC and O-REC;
  - every premise.
- The pre-D1 plan retains the register design. The original writer reports recording the detailed hand prediction in `QM-ACCREC-DIAG-RESULT.md` §6 before execution. That report has SHA-256 `affda1fe26951ce1e2f5885fcd15749a8be54d9d4cdac44886212c43a39f1fb8` and was first published with the D3 outputs. The digest binds the prediction text. The reported pre-run ordering is author-attested.

## 1. Generated verdict

D3's own decision rule wrote this verdict into the sidecar `accrec_diag_d3_verdict.json`. The raw module output's `headline` field is not D3's verdict.

**Headline: NEGATIVE-SCOPED.** Text, verbatim:
> "No ready listed placement of the anti-phase register D3-AP (under H-RDY-AP, provisional) gives a persistent record in Q at c. This is a negative for the listed data only; it is not an obstruction for R_q or for nonlinear rules."

**Diagnostic headline (plan §5, first match): INCONCLUSIVE.** DESTRUCTIVE-CLASS is not proved, because D2-d's GAP G2 stands. NEARBY-HOLDS is not reached. The D2 mechanism text stands, with the D3 headline now NEGATIVE-SCOPED.

**Productivity (§A.31): a recorded non-gem.** A NEGATIVE-SCOPED D3 is a failure of the tested alternative. It is recorded with the same care as a positive and is not a no-go.

## 2. Controls (all green)

| Control | Known answer | Result |
| --- | --- | --- |
| C-HASH | `accrec_partb_am1.py` `abf1b000…` | PASS |
| C-OVR | The wrapper with `BLOCK0` left frozen reproduces `2212c7d9…` | PASS, `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39` |
| K1, K2, C-PASS, C-TRANS, C-NULL | As frozen. K2 runs on the anti-phase block, with its known answer by substitution | PASS, all five |
| Null-class countercontrol (D2-a(4)) | Every READY placement in the probe-free class (odd k at δ = 2, even k at δ = 1) shows no W-difference at any tick and is NO-WRITE | PASS at δ = 2, k = 1, 3 and δ = 1, k = 0, 2: no W-difference at any tick, all NO-WRITE |
| D1's controls on D3 (C-ID, C-PAR, C-FIRE) | As in D1, at every READY placement, against D3's own raw output | PASS at all five READY placements |

The only override is `BLOCK0`, from ((−1, 0), (1, 0)) to ((0, 1), (−1, 0)). It is recorded in the sidecar.

## 3. Placements

| δ | k | Readiness | Class | Label (frozen scorer) | D2-e block status |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | READY | null | NO-WRITE | UNWRITTEN |
| 1 | 1 | NOT-READY: (2,1,0) at t₀+1, s = +2 | — | — | — |
| 1 | 2 | READY | null | NO-WRITE | UNWRITTEN |
| 1 | 3 | NOT-READY: block site (0,1,0) at t₀+1, s = −2 | — | — | — |
| 2 | **0** | **READY** | informative | **CARRIER-RETAINED** (R1 true, R2 false, Departure false; DESTRUCTIVE true) | **DISRUPTED** |
| 2 | 1 | READY | null | NO-WRITE | UNWRITTEN |
| 2 | 2 | NOT-READY: (0,1,0) at t₀+1, s = −2 | — | — | — |
| 2 | 3 | READY | null | NO-WRITE | UNWRITTEN |

**Readiness against the disclosed expectations.**
- δ = 2: k = 0, 1 and 3 READY and k = 2 NOT-READY, as the plan's hand expectation stated.
- δ = 1: k = 0 and 2 READY, as the reviewer's hand check suggested. Both are in the null class. The informative phases at δ = 1, k = 1 and 3, are NOT-READY.
- The plan ruled out ROBUST in advance at δ = 2. The observed readiness failures at the two informative δ = 1 phases exclude ROBUST on the full tested grid. Its sole informative READY placement is δ = 2, k = 0.

**The informative placement δ = 2, k = 0** (sidecar observations):
- **Block status: DISRUPTED.**
  - Block sites fire in the b = 1 run at 20 window ticks.
  - At 16 site–tick pairs in the window, at least one of the two slices has a block value outside {−1, 0, 1}.
  - The b = 0 run never fires.
- So the register is **destroyed, not rewritten into another quiescent state**.
- Both register sites do differ in the window. Read through F6, the DESTRUCTIVE tag here corresponds to real disruption.
- **Mechanism label (D2-c): M-SPILL.**
  - Spill outside W ∪ block begins at t₀+34 and reaches at least distance 2 at t₀+39. The maximum extent over the horizon is 47.
  - Max |y| = 4, and P4 holds.
  - The line residue is undetermined by the fixed classes: at the horizon it spreads over x ∈ [−11, 47].

## 4. Comparison with the recorded prediction

The hand prediction in the retained D1/D2 report compared with the D3 trace (b = 1, junction sites (0,1,0) and (1,1,0)). The publication sequence and timing evidence are stated above.

| Step | Predicted | Observed | Agreement |
| --- | --- | --- | --- |
| (0,1,0) fires; y at t₀+31 | t₀+30, s = −2; y = −1 | t₀+30, s = −2; y = −1 | yes |
| (1,1,0) fires; y at t₀+32 | t₀+31, s = −2; y = −1 | t₀+31, s = −2; y = −1 | yes |
| (0,1,0)'s second kick at t₀+32 | cancelled (s = +1, G = 0); y = +1 at t₀+33 | cancelled (s = 0, G = 0); y = +1 at t₀+33 | cancellation agrees. The observed neighbor sum is 0 |
| (1,1,0) second kick; \|y\| = 2 | t₀+33, s = +2; y = +2 at t₀+34 | t₀+33, s = +2; y = +2 at t₀+34 | yes |
| Spill at (1,1,±1) | t₀+35 | t₀+35 (author inspection) | reported agreement |
| First spill outside W ∪ block | t₀+35 (implied) | **t₀+34**, at (−1,1,0) | no; see below |
| Outcome | DISRUPTED / M-SPILL; NEGATIVE-SCOPED unless a δ = 1 phase holds | DISRUPTED / M-SPILL; NEGATIVE-SCOPED (no informative δ = 1 phase is READY) | yes |

**First spill.**
- At t₀+33, (−1,1,0) sees (0,1,0) = +1 and the line site (−1,0,0) = +1, so s = +2. That is a plain S-THR coincidence of two ternary units.
- It therefore differs at t₀+34, at distance 1 from W, one tick before the predicted resonant spill.
- The sidecar retains the first spill tick. The site and input sum here are observations from the original author's read-only inspection of the same trajectory, outside the retained extraction.
- It changes neither the label nor the outcome.

**What D3 settles for D2-d's G1 at this member.**
- The second junction site does fire before (0,1,0)'s second kick, and it cancels that kick, as the reviewer predicted.
- It then reaches |y| = 2 itself, by the resonance lemma with g = −1.
- So for the anti-phase register, making both junction sites coincidence detectors does not prevent the resonance; it moves it to the other site, one tick later.
- This bears out the AW-ACCREC-RES marker for D3-AP. It does not close G1 for the class, and G2 stays open.

## 5. Pressure test

Not applicable: no placement is WRITE-HOLD.

## 6. What is and is not established

**Established for D3-AP's listed data, over green controls:**
- the readiness table of §3;
- NO-WRITE at all four null-class READY placements, as S-PAR requires;
- CARRIER-RETAINED and DISRUPTED / M-SPILL at δ = 2, k = 0, through the resonance at (1,1,0);
- hence D3's NEGATIVE-SCOPED headline;
- the firing and cancellation outcomes in the retained trace agree with the hand prediction. The comparison shows the neighbor-sum difference and earlier first spill recorded in §4.

**Not established:**
- any class statement, since G2 stays open;
- any statement about registers, signals, backgrounds or rules other than those listed;
- whether a design that excludes repeated coincidence at every junction site exists;
- readiness sourcing; anything native; #1032's requirements 2–3 or countercontrol (c); quantum structure.

**Scope.** D3-AP's negative is for its listed data only. Any further alternative would be chosen after D1, D2 and D3, would need disclosure, and would need separate owner approval (plan §4). H-RDY-AP stays provisional.

## 7. Disclosures

- **Interpretations in the sidecar rule** (not reached by this run):
  - A WRITE-HOLD that fails the pressure test generates INCONCLUSIVE. The plan does not name a headline for that case.
  - Pressure item (d) counts as holding only when the line class is decided.
- **Junction sites** for the trace are the sites of W ∖ block adjacent to the line. They are an observation only. At δ = 1 they are (−1,1,0) and (2,1,0).
- **The UNIT_DIR scripts** were taken from `main` at `2bfc5671` (landed by #1697), blob-identical to `cdc695d6`. The run left no bytecode in UNIT_DIR.

## 8. Reproduction (§A.42 item 1)

- Script: `accrec_diag_d3.py`, SHA-256 `d46239950cf5685febdc094652e5a6bfeb74d22349732995329a8e3644ec5e91`. Python 3 standard library only. It runs in about 10 seconds.
- Command, run in the script's directory, with UNIT_DIR holding `accrec_partb.py` and `accrec_partb_am1.py` from `verification/programmes/oi-qm/reconstruction/accrec-914-20261201/` on `main` at `2bfc5671`, and OUT_DIR the output directory: `python3 -I accrec_diag_d3.py UNIT_DIR OUT_DIR`
- Expected outputs:
  - `accrec_diag_d3_verdict.json` (schema `qm-accrec-diag-d3/1`), SHA-256 `9ee5c64bd357841e7a2008d40e4d4718fba78c6a0d63b0f5a952603107483341`;
  - `accrec_diag_d3_raw.json` (the module's output under the override), SHA-256 `fe23603c3bb43e9d631e0d5c1a25568612245066b7943c4dcfbe770c77bbfb2b`.
- Exit status 0. Run twice in separate directories; both files were byte-identical across the runs.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| Unit scripts and AM1 output on `main` at `2bfc5671` (#1697) | Every D3 premise | Support on `main` |
| `QM-ACCREC-DIAG-PLAN.md` rev 1, `QM-ACCREC-DIAG-RESULT.md` (SHA-256 `affda1fe…`), `QM-ACCREC-DIAG-RESULT-REVIEW.md` | D3's design, the prediction text and the D1/D2 verdict | **Support off `main`: a gap** until they land, no later than this record. The reported pre-run order remains author-attested. |
| #914 c.7311649715 (`amaybaum`, 2026-12-01) | Authorization of D3 | Provenance (owner record), quoted |
