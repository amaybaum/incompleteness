# QM-ACCREC diagnostic: the failure mechanism at the ready placements, plan (draft rev 0)

**Standing.**
- Plan only. Nothing in it runs until the owner approves it. D1 and D3 are computations, and each needs its own owner approval (§A.50 item 5 for the freeze, and the owner's instruction that any new computation is approved separately). D2 is paper work that starts only from D1's approved and replayed output.
- No premise is adopted, no manuscript, Lean, census or registry file changes, and nothing is committed, pushed or posted by this draft.
- Authorization for drafting: owner `amaybaum`, #914 comment 7310538625, 2026-12-01 (the time is to be quoted from the comment when the record lands, §A.42 item 7), quoted: "For #914, prepare a bounded diagnostic investigation into why the ready placements failed to form persistent records. Focus on the failure mechanism and physically motivated alternatives rather than an extensive parameter search. Preserve the accepted scope of the negative result." The same instruction allows independently justified provisional hypotheses under §A.29, asks for minimal verification and procedural complexity, and requires every new computation to be presented for separate approval. Writer: Claude.
- Inputs, all in `verification/programmes/oi-qm/reconstruction/accrec-914-20261201/` on branch `research/accrec-914-20261201` at `cdc695d6beca2faee616882b11175b42446bf336`:
  - `QM-ACCREC-PLAN.md`, frozen at `6149ddd155260ecd5bd43c91a400319854969c14` (base `main` at `29e3f44b`), with `QM-ACCREC-AUDIT.md` and `QM-ACCREC-REVIEW.md`;
  - `QM-ACCREC-RESULT.md` and `accrec_partb.py` / `accrec_partb_output.json` (execution at `37f20899`, Part B VOID on K1);
  - `QM-ACCREC-AM1.md` and `QM-ACCREC-AM1-REVIEW.md` (amendment AM1, checked ACCEPT WITH NITS);
  - `QM-ACCREC-AM1-RESULT.md` and `accrec_partb_am1.py` / `accrec_partb_am1_output.json` (replay under AM1, NEGATIVE-SCOPED over green controls).
- Hashes the plan relies on (SHA-256): `accrec_partb.py` `87c9569f1c37831c52b20fa600f9d2e36c2a738ca01278d6de13f4a6342ee8ab`, its output `e9b00645a0514fad1eb729f79a979dbba7d24d58f6214f92b0370ec7d8eeae46`; `accrec_partb_am1.py` `abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf`, its output `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39`.

**Goal link (§A.47).** Serves the O-ACC row of #914 (High, provisional) and the O-REC row of the #914 dependency matrix, both of which block O-INS (High, owner-ranked). The work decides, without an expected outcome: (1) which mechanism, stated in terms of the rule, prevented a persistent record at the two READY placements of the AM1 replay; (2) whether that mechanism is shown, for a stated class, to exclude a held record under the frozen criteria; (3) optionally, whether one pre-fixed, physically motivated nearby register holds a record under the same criteria. It decides nothing about readiness sourcing, an executing read, repetition or quantum structure.

## 1. The diagnostic question

**Question.** In Q = R_{2^16} at c = 2^15, with UNIV-2's W2 background and signal (AM1 D-1, D-2), the arriving signal at the two READY placements (δ = 2, k = 1 and k = 2) produced CARRIER-RETAINED with the DESTRUCTIVE flag: R2 failed in the window [t₀+73, t₀+97], Departure failed, and the wire kept a residue. What sequence of rule events (threshold firings, in the sense of S-THR) produces this, and what does it leave in the block, in W and on the line?

**Outcomes, fixed now (§5):**
- **DESTRUCTIVE-CLASS.** A complete paper proof, from the D1 mechanism and the rule, that for a stated class of junctions containing both READY placements no placement in the class can meet the frozen WRITE-HOLD clauses.
- **NEARBY-HOLDS.** The pre-fixed alternative of D3, run over green controls under the frozen labels and decision rule, gives WRITE-HOLD at a placement fixed in this plan.
- **INCONCLUSIVE.** Neither, with D2's mechanism label reported for each READY placement and the step that blocks a class statement named.

**Two facts read from the existing records, used in framing (not new results).**
- *F6 (DESTRUCTIVE flag).* In `accrec_partb_am1.py` the flag is set when the b = 1 block's current slice differs from the block's own reference orbit at some tick. At a READY placement the b = 0 block equals that reference orbit at every tick (the readiness precondition). So any block-site difference between the two with-block runs, including the one that R2 requires, sets the flag. In the implementation WRITE-HOLD implies DESTRUCTIVE, and the plan's STATE-CHANGE label is unreachable. The flag records that the block was written at some tick; it does not record that the block left every quiescent orbit. Whether the block was rewritten into another quiescent state or driven into continued firing is therefore not known, and D1 measures it.
- *F1–F5* of `QM-ACCREC-AM1-RESULT.md` §5 stand as recorded. D1 supplies the unrecorded diagnostics listed in F5 and closes the coverage gap in F4 for the two scored runs, as observations only.

## 2. Part D1: re-observation of the two READY runs (computation; owner approval required)

**What it is.** A single new script, `accrec_diag_d1.py` (Python 3, standard library, exact integers, deterministic), that observes the existing runs and changes nothing in them.

**Procedure, in order; each step must succeed before the next.**
1. **C-HASH.** Compute SHA-256 of `accrec_partb.py` and `accrec_partb_am1.py` and compare with the Standing hashes.
2. **C-REPLAY.** Run each verdict script unchanged, as its own process, with its recorded command (`python3 -I accrec_partb.py OUT` and `python3 -I accrec_partb_am1.py OUT`), writing to a fresh path. Compare each output's SHA-256 with the recorded output hash.
3. **Load.** Load `accrec_partb_am1.py` by file path as a module, without calling `main`. All trajectories below are generated with its own functions (`initial`, `run`, `stepQ`, `block_sites`, `reference`, `score`) and constants; D1 defines no rule, datum or clause of its own.
4. **Regenerate.** For (δ, k) ∈ {(2, 1), (2, 2)}: with-block runs b = 0 and b = 1, and the free runs b = 0 and b = 1, through t₀ + 97, exactly as `main` does.
5. **C-ID.** Recompute, by the module's `score` and by the two inline expressions of `main` (DESTRUCTIVE and the line residue, copied verbatim into D1 and identified by line), every placement field recorded in the replayed AM1 output: `label`, `contact_ticks`, `t_f`, `t_c`, `t_w`, `R`, `R1`, `R2`, `Departure`, `DS`, `R4`, `DESTRUCTIVE`, `line_residue_after_t_c`. Each must equal the replayed value. This shows that the observed trajectories are the scored ones.
6. **Observe** (below), then write `accrec_diag_d1_output.json` (schema `qm-accrec-diag-d1/1`, keys sorted, no timestamps).
7. **Replay of D1.** Run D1 twice in separate directories; the two outputs must be byte-identical. The hash is recorded in the D1 result note.

**Observations, per READY placement and per tick t ∈ [0, 97] (t counted from t₀).** All are functions of the regenerated trajectories; none feeds back into a run or a label.
- **O1, differences near W.** Every site, on or off the line, at which the with-block runs b = 0 and b = 1 differ in either slice, with both runs' values (offsets from c), its class (block / W∖block / line / other off-line), its lattice distance to W and to the block, and whether it lies in the scorer's D(t). Full per-site lists for sites within lattice distance ≤ 4 of the block; beyond that, per-tick counts and extents (minimum and maximum of each coordinate, maximum distance from the block and from the line).
- **O2, block state.** Each block site's (previous, current) pair in the b = 1 run; whether it equals the reference orbit state, another state of the isolated period-4 orbit (a ternary pair under (a, b) → (b, −a)), or neither; and whether the site fired at that tick.
- **O3, firing log.** For each of the four runs, within the read region |x₁| ≤ 103, every site with |s| ≥ 2 at tick t (s the neighbour sum of offsets, so G(s) ≠ 0), with s and the nonzero neighbours that produce it. Full lists within distance ≤ 4 of the block and on the line for |x| ≤ 6; counts elsewhere. The first firing that differs between the with-block runs is marked: site, tick, s in each run, and the two same-sign neighbours that S-THR requires.
- **O4, wire residue.** Line sites where the with-block b = 1 run differs from the free b = 1 run (both slices), and line sites where it differs from the with-block b = 0 run, with values; extent per tick; whether the free-run defect pattern appears translated on the line beyond the junction (the signal continuing), and its offset in sites and ticks relative to the free run.
- **O5, W-differences for R1 and R2.** The W-sites at which the with-block runs differ in the current slice at each window tick, with the block sites among them; the list of window ticks at which R2's block-site clause fails; and the parity class of each differing (site, tick) (see C-PAR).
- **O6, window and size.** Maximum |y| and the Lemma 2.1 window (P4) on the with-block b = 1 runs; the number of differing sites per tick.

**Controls of D1 (known answers from the records or the rule; any failure voids D1, and no observation is reported as a finding).**

| ID | Object | Known answer and source |
| --- | --- | --- |
| C-HASH | Script hashes | The two Standing hashes |
| C-REPLAY | Recorded outputs | `e9b00645…` and `2212c7d9…`, byte for byte |
| C-ID | Placement fields | The values in the replayed AM1 output |
| C-PAR | Component confinement | Every (site i, tick τ) at which the with-block runs differ has parity(i) + τ even, parity being the coordinate sum mod 2 and τ the tick the value belongs to (the current slice of state t is tick t, its previous slice tick t − 1). Source: UNIV-2 §4 "A1 (components)" [W, EC] on `main`, re-proved in D2 (S-PAR). The probe flips (x = −11, previous slice) and (x = −10, current slice), both in the even class. An off-by-one in slice bookkeeping fails this check |
| C-FIRE | Firing log, read region \|x₁\| ≤ 103 | Empty in the with-block b = 0 runs at both READY placements (readiness: every off-line site stays at c, and every W2 line site has neighbour sum 0); non-empty in the free b = 1 run and confined to the line (K1 PASS: off-line sites stay at c, and a moving defect requires firings, since a run without firings is period 4) |

**Why D1 cannot change a previous verdict.** (i) It reads the verdict scripts and edits neither; C-HASH checks that. (ii) Their outputs are regenerated unchanged; C-REPLAY checks that. (iii) It writes one new file, under a new name, and no label, clause or headline is computed from its observations. (iv) The frozen labels and decision rule are not reapplied to anything D1 records. The verdicts of `37f20899` (Part B VOID, Part A as recorded) and of the AM1 replay (NEGATIVE-SCOPED) stand whatever D1 shows.

**Scope limits.** D1 does not extend the horizon, change N_SEG, rescore, or run any placement or datum other than the two READY placements. The six NOT-READY placements are not re-observed; their first deviations are already recorded.

## 3. Part D2: paper analysis of the mechanism (paper; after D1)

D2 is written from the D1 output and the rule. Its statements and its classification rule are fixed now.

**D2-a. S-PAR (component confinement and R2) [P-here, from UNIV-2 §4 A1].**
- *Statement, one direction.* In any rule of the form x_{t+1}(i) = F(x_t(j) for j ∼ i, x_{t−1}(i)) on ℤ³, two runs whose data at (−1, 0) agree on the odd class {(i, τ): parity(i) + τ odd} agree on that class at every tick. Hence, for the AM1 probe, a site i can differ between the with-block runs only at ticks t with parity(i) + t even.
- *Proof.* (i, t+1) depends only on (j, t), j ∼ i, and on (i, t−1). Neighbours have opposite parity, so all three lie in the class of (i, t+1). Induction on t. ∎
- *Consequences to be stated in D2.* (1) R2's every-tick block-site clause needs block sites of both parities to differ, on alternate ticks. A register whose sites all have one parity cannot meet R2 under a current-slice read, whatever the rule of this form. (2) For the frozen block at δ = 2, (0, 2, 0) can differ only at even ticks and (1, 2, 0) only at odd ticks, so R2 requires both block sites to carry a difference. (3) At a site that fires in neither run, the difference obeys Δ(t+1) = −Δ(t−1), so on its own class it is either nonzero at every tick or zero at every tick. With (1)–(2), a block quiescent in both runs through the window meets R2 iff each block site carries a nonzero difference. This sharpens F3.

**D2-b. S-THR geometry corollary [P-here, from S-THR and Lemma 2.2].** While the line stays ternary, an off-line site whose nonzero neighbours are one line site, or one other site with |y| ≤ 1, is never written. So in the frozen geometry a write reaches a block site only through a site with two nonzero neighbours: at δ = 2, a junction site (0, 1, 0) or (1, 1, 0), each neighbouring one line site and one block site, or a block site neighbouring the other block site and a written junction site. D2 states which of these channels D1's firing log shows in use.

**D2-c. Mechanism label per READY placement (first match; fixed now).** "Off-line" excludes ℓ; "the junction" is W ∪ block; ticks are those of the AM1 runs through the horizon.
1. **M-RAD (junction radiation, as in UNIV-2's AW-UNIV-3).** Some off-line site outside W ∪ block differs between the with-block runs at some tick.
2. **M-TRAP (standing junction disturbance).** Not M-RAD, and some site of W ∪ block fires in either with-block run at some window tick.
3. **M-QW (quiescent rewrite).** Not M-RAD or M-TRAP, and some block site differs at some window tick. D2 then reports, by D2-a, which block sites carry a difference and why R2 fails.
4. **M-ERASE.** Not M-RAD or M-TRAP, and the block agrees between the with-block runs at every window tick.

Reported with it, not as a label: the first differing firing (site, tick, s in each run, the two same-sign neighbours), whether that is the AW-UNIV-3 pattern (an off-line site whose two nonzero neighbours carry equal values in the b = 1 run and opposite or zero values in the b = 0 run), the wire-residue class (**L-PASS**: the defect continues beyond the junction, possibly delayed; **L-STUCK**: the residue stays within |x| ≤ 6; **L-BOTH**), and the reading of F1, F2 and F6 from the D1 data (whether contact through the cap comes from off-line differences, from the line residue or from both; at which window ticks R2 fails, and on which parity).

**D2-d. Class statement (attempted only on M-RAD or M-TRAP at both placements).** D2 attempts a paper proof that a stated class of junctions containing both READY placements admits no placement meeting the frozen WRITE-HOLD clauses. The class is stated before the proof is attempted and must be strictly larger than the two observed placements; a statement about those two placements alone is a restatement of the AM1 result and does not count. A proof that needs an enumeration is reported as GAP with the enumeration named. No enumeration is run in this plan; a proposed one would need its own owner approval.

**D2 review.** One independent non-author review of D1's output and D2 together, before either is used.

## 4. Part D3 (optional): one pre-fixed alternative register (computation; separate owner approval)

**Disclosure.** The alternative below was chosen after the AM1 replay's NEGATIVE-SCOPED outcome and its readiness table were known, and before D1 has run. It is fixed in this plan and is not changed in response to D1 or D2. If the owner approves D3 only after seeing D1, the design is still this one. One alternative is proposed; others considered are listed with the reason they are not run.

**D3-AP: the anti-phase register.** The frozen two-site block at the same sites, (0, δ, 0) and (1, δ, 0), with state 0 replaced by the negative of the AM1 wire's state at x = 0, 1 at t₀: site (0, δ, 0) previous 0, current +1; site (1, δ, 0) previous −1, current 0, as offsets from c. State k is its k-th iterate under (a, b) → (b, −a), as in the frozen plan.

**Physical motivation, independent of D1.**
- *S-THR.* At amplitude 1 a write is a coincidence of two same-sign units. At δ = 2 and k = 0, each junction site (x, 1, 0), x ∈ {0, 1}, neighbours the line value w(x, t) and the register value −w(x, t), so its neighbour sum is 0 at every tick of the undisturbed evolution. Where the arriving defect negates w(x, t), the sum becomes −2w(x, t): the junction fires exactly where, and only where, the wire departs from its background. The register is a coincidence detector for the carrier.
- *UNIV-1 memory.* A finite W2 segment is UNIV-1's verified memory form (E6: it "stores one trit per site with period 4"), and the negated second wire is UNIV-1 S2's orientation. The register is a two-site piece of a negated W2 segment.
- *S-PAR.* The register has one site of each parity, so R2 is not excluded by D2-a(1).

**Provisional hypothesis H-RDY-AP (§A.29, introduce then challenge).** The anti-phase register is a designed pattern (the NSC-3/NSC-5 exception, as H-RDY is), posited, not adopted, with pin cost at least its 4 site-slices (64 bits at 16 bits per site-slice, UNIV-1 Node 4), on top of H-BG and the pre-laid wire. Sourcing is open (O-RDY, #866). Challenge path: satisfiability (the readiness precondition, decided by the run); necessity (not tested); eliminability (a sourced ready law from O-RDY would replace it). Any positive carries `RR-AVAILABLE[H-RDY-AP, H-BG]` and cannot be promoted to SOURCED.

**Hand expectation (disclosed; not a control).** At δ = 2: k = 0 READY by the cancellation above; k = 1 and k = 3 READY (the quadrature sums at the junction sites stay in {−1, 1}); k = 2 NOT-READY (the in-phase register doubles the line value at the junction sites, |s| = 2 at the first nonzero tick). δ = 1 is not predicted. The readiness that counts is the run's.

**Method.** One wrapper script, `accrec_diag_d3.py`, that loads the unchanged `accrec_partb_am1.py` by path, sets its constant `BLOCK0` to ((0, 1), (−1, 0)), and calls its `main` with a new output path. Nothing else is overridden. Consequently the frozen placement grid (δ ∈ {1, 2} × k ∈ {0, …, 3}, all reported), the controls K1, K2 (now on the anti-phase block, known answer by the same substitution: each register site's neighbour sum is the other site's value, |s| ≤ 1), C-PASS, C-TRANS and C-NULL, the readiness precondition, the scorer, the labels, the stop rule and the decision rule are those of the AM1 replay, applied to D3-AP's data. D1's observer is then applied to every READY placement of D3-AP, with D1's controls (C-ID against D3's own output, C-PAR, C-FIRE).

**D3-specific control.**
- **C-OVR.** The same wrapper with `BLOCK0` left at its frozen value reproduces `2212c7d9…` byte for byte. This shows the wrapper adds nothing but the override.

**Decision rule for D3 (first match; fixed now).**
1. **VOID** if any of K1, K2, C-PASS, C-TRANS, C-NULL, C-OVR, or D1's controls on D3 fails.
2. **NEARBY-HOLDS** if at least one placement is WRITE-HOLD under the frozen labels, and the pressure test below passes at it. ROBUST or FRAGILE as the frozen plan defines them. Text: "Under H-R, H-BG and H-RDY-AP (a designed anti-phase register; pin cost at least 64 bits), UNIV-2's W2 signal arriving from distance 8 writes into the register a difference that meets DELIVER-1's (R) and the frozen R1, R2 (block site, every window tick) and Departure, at placements [list]. This holds at RR-AVAILABLE[H-RDY-AP, H-BG] and cannot be promoted to SOURCED. It does not alter the NEGATIVE-SCOPED result for the frozen block."
3. **NOT-READY-ALL**, **NEGATIVE-SCOPED** or **INCONCLUSIVE** as in the frozen decision rule, with the frozen texts naming D3-AP's data.

**Pressure test for any D3 WRITE-HOLD (§A.31; fixed now).** (a) Both register sites carry the difference on their own parity class (D2-a). (b) The register and W are quiescent in both runs through the window (D1's firing log), or the firing is reported. (c) No off-line difference outside W ∪ block at any tick (no radiation), or it is reported with its extent. (d) The line residue's class (L-PASS / L-STUCK). (e) MS3 and the provenance of c, as in the frozen plan. (f) The pin cost of H-RDY-AP against PREP-REGRESS-1's budget. A WRITE-HOLD that fails (b) or (c) is reported as WRITE-HOLD with the failure stated, and the D3 headline reads NEARBY-HOLDS only if (a)–(d) hold.

**Considered and not run.**
- *A single register site.* Excluded on paper by D2-a(1): it cannot meet R2 under a current-slice read.
- *UNIV-1's isolated memory at δ ≥ 3, or a register whose sites each have at most one nonzero neighbour.* Never written at amplitude 1 while the line stays ternary (D2-b), so the expected outcome is NO-WRITE; nothing would be learned that D2-b does not already state.
- *Other phases, distances, signal positions, lengths or amplitudes.* Not run: that would be a parameter search.

## 5. Headline of the diagnostic (first match; fixed now)

1. **VOID** if D1's controls fail. Nothing is reported as a finding.
2. **DESTRUCTIVE-CLASS** if D2-d gives a complete proof, accepted by the D2 review, for a class stated before the attempt. Text: "For [class], under H-R, H-BG and readiness as posited, no placement admits a record meeting the frozen WRITE-HOLD clauses; the mechanism is [M-label, with the firing chain]. This is a statement about the stated class only; it is not an obstruction for R_q or for nonlinear rules."
3. **NEARBY-HOLDS** if D3 was approved, ran, and returned NEARBY-HOLDS. If the class of item 2 is also proved, both texts print, and the class necessarily excludes D3-AP.
4. **INCONCLUSIVE** otherwise. Text: "The failure mechanism at the READY placements is [M-label per placement, first firing, residue class]; no class statement is proved [step named]; [D3 not run / D3 headline]."

**Failure classes.** VOID is a failure of the method. A NEGATIVE-SCOPED D3 is a failure of the tested alternative, recorded with the same care as a positive (§A.29); it is not a no-go. An unproved class statement is open, not refuted.

**Productivity (§A.31).** The diagnostic is a gem iff it gives DESTRUCTIVE-CLASS for a class beyond the two observed placements, or NEARBY-HOLDS. A mechanism label alone, and S-PAR (which follows from UNIV-2's A1), are ELABORATING. Otherwise the result is a recorded non-gem.

## 6. Boundaries

- **The accepted negative result is unchanged.** The AM1 replay's NEGATIVE-SCOPED headline, its text ("No ready listed placement gives a persistent record in Q at c. This is a negative for the listed data only; it is not an obstruction for R_q or for nonlinear rules."), its scope and its labels stand. The execution at `37f20899` (Part B VOID; K1 FAIL preserved) and Part A's verdicts stand. No frozen label, clause, window, cap or decision rule is reapplied, reinterpreted or replaced; F1–F6 remain findings about the frozen scoring, not corrections to it.
- **No reopening of the frozen unit.** D1 observes; D2 explains; D3 is a separate data table under the frozen criteria and is reported separately. Nothing here amends the frozen plan or AM1.
- **#1032 (O-RET).** Codex is the coordination owner for "physical record write/retention/readout". Under the owner's OQ-4 ruling for the frozen unit, this work runs under #914, coordinated with #1032. A D3 positive would still meet neither #1032 requirement 2 (two independently available carrier preparations) nor requirement 3 (a full joint prior with its physical source), and it would remain conditional on countercontrol (c), which is H-BG. Nothing here reopens NRR-1, O5, the classical-retention lead or cross-read coherence. A note to #1032 is a planning output for the owner, not made by this work.
- **O-ACC and O-REC are unchanged.** No outcome here moves either. A change would need a later result that warrants it and the owner's planning maintenance.
- **Other threads.** No rule selection, energy, universality, turn, gate or confinement work (#1049, #873, #1220, #1556, UNIV-1, UNIV-2, DELIVER-1); their data and definitions are fixed inputs. AW-UNIV-3 is compared with, not tested in general.
- **Non-goals.** Readiness sourcing; an executing read; settings; repetition and re-arming; quantum structure; adopting R_q, H-BG, H-RDY or H-RDY-AP as framework premises (§A.50 item 6); manuscript, Lean, registry or census changes.

## 7. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
| --- | --- |
| Earlier verdicts unchanged | C-HASH, C-REPLAY; no label computed from D1 data |
| The observed runs are the scored runs | C-ID |
| The observer's slice bookkeeping is correct | C-PAR (known answer from the rule) |
| The firing log can be empty and non-empty correctly | C-FIRE |
| D1 output is deterministic | Two runs, byte-identical |
| D3 changes only the register | C-OVR |
| D3 design not chosen from D1 | Fixed in this plan; disclosure in §4 |
| No parameter search | One alternative; frozen grid reused, all placements reported |
| Off-`main` content is not a premise | §9 table |

## 8. Cost (for owner approval)

| Part | Computation | Size | Time and resources |
| --- | --- | --- | --- |
| D1 | Two replays of the existing scripts (the frozen-data execution and the AM1 replay); regeneration of 4 runs at each of 2 placements (with-block b = 0, b = 1; free b = 0, b = 1) over 98 ticks, using the existing exact evaluator; per-tick observation; D1 run twice | About 20 runs of 98 ticks on a sparse ℤ³ region around a 401-site wire, as in the existing scripts; output JSON expected well under 5 MB (full lists only within distance 4 of the block) | Each existing script runs in a few seconds. Total expected under 5 minutes of local CPU, Python standard library, no network, no CI, no new workflow |
| D2 | Paper | About 6 pages | Author time; one independent review of D1 + D2 |
| D3 (optional) | One wrapper run of the AM1 script with one constant changed (19 runs plus the toys, as in the AM1 replay), C-OVR (one more AM1-equivalent run), D1's observer on each READY placement; run twice | As D1 | Under 5 minutes of local CPU; one independent result review |

New files on landing (the location is the owner's decision; proposed: a `diag/` subdirectory of the unit directory): this plan; `accrec_diag_d1.py` and its output; the D1/D2 result note; and, if approved, `accrec_diag_d3.py`, its outputs and note. Each computational claim names its command and expected output hash (§A.42 item 1). No checker, gate or workflow is added.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| Branch `research/accrec-914-20261201` at `cdc695d6` (frozen plan, AM1, results, both scripts and outputs) | Every D1 premise: the scripts, their hashes and outputs | **Support off `main`: a gap.** These records must be on `main` no later than this work's records land |
| #914 c.7310538625 (this authorization); c.7309075191, c.7309633700, c.7310007950 (rulings for the frozen unit and AM1) | Authorization; boundaries | Provenance (owner records), to be quoted with author and time on landing |
| UNIV-2 §4 A1 and AW-UNIV-3; UNIV-1 Lemmas 2.1, 2.2, E3, E6, Node 4 | S-PAR, D2-b, D3 motivation, pin cost | Support on `main` (`univ-1-20261119`, `univ-2-20261120`); S-PAR is re-proved here |

## 10. Owner questions

- **OQ-D1.** Approve D1 as specified (§2, §8)?
- **OQ-D3.** Approve D3-AP now, after D1 and D2, or not at all? Its design is fixed in either case.
- **OQ-L.** Location of the diagnostic records, and whether the frozen unit's records land on `main` first (§9).
- **OQ-H.** Accept H-RDY-AP as a named provisional hypothesis for D3 only (§A.29)?
