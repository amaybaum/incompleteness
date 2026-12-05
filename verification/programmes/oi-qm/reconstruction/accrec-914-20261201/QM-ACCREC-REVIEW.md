# Independent review: O-ACC / O-REC successor audit and plan (draft rev 0)

**Reviewer standing.** Independent non-author review of `QM-ACCREC-AUDIT.md` and `QM-ACCREC-PLAN.md` (drafts). I did not write them. I worked read-only against `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`, the reference copies, and GitHub REST GET reads of #914, #1032, #914 c.6566997020 and c.6563413141, plus the PR and Issue states. I ran no computation. The only working is hand algebra on the stated update RZ, used to check H-RDY and the window definitions; it is shown in the findings so it can be checked.

**Verdict: REJECT (revise and re-review).** The design direction is sound and worth running. It isolates one block (a write from a carrier into a held block) that no unit has tested as a record in Q. It names readiness as a hypothesis instead of stopping at the producer. It fixes the rule before results, and it scopes Part A correctly by direction. But as written, the decision rule cannot return its positive outcome (B1). The budget forces UNDETERMINED (B2). The ready pattern is not the one UNIV-1 verified, and at half the phases it is not quiescent (B3). No control can fail on the persistence clause alone (B4). Two definitions differ from existing owner rulings and records (B5). The #1032 boundary is understated (B6), and one generated verdict sentence is stronger than its proof (B7). Each of these can be fixed in a revision, and none requires changing the question.

***

## 1. Spot-checks of cited claims and anchors

| # | Claim (audit/plan) | Checked against | Result |
|---|---|---|---|
| 1 | R_q text, "way out (i)" | `papers/SM.md:294` | Matches |
| 2 | E1 `F(u,v)=(v,Av−u)`; R_q's floor is not mod-q linearity | `papers/SM.md:296, 298` | Matches |
| 3 | A5 is a named conditional assumption; nonlinear updates admissible | `papers/Substratum.md:100` | Matches |
| 4 | C2-structural: reversibility supplies retention, not accessibility; C4 met by a response table | `papers/Main.md:76, 80` | Matches |
| 5 | Range-1 causal cone | `papers/Main.md:370` | Matches; the infinite-`V` clause covers ℤ³ |
| 6 | Lemma 2.1 (one direction, `c = 2^15`); `G(s)=0` iff `|s|≤1`; Lemma 2.2; memory orbit; Node 3 quote; W2 speed 1/3 | `univ-1-20261119/RESULT.md` §3–§4 | Matches. Also re-derived: `⌊(6c+Σy+1)/3⌋ = 2c+G(Σy)` because `3∣6c` |
| 7 | UNIV-2: 2 720 quiescent junctions, all radiate; no obstruction | `univ-2-20261120/RESULT.md` §0 | Matches |
| 8 | A5-FEAS RF void (history-TV non-decreasing; C4 clause credits 1 bit); R_q TV ≈ 0.18 | `substratum/.../a5-feas-1049-20261130/CHECKPOINT-S5.md:75–122` | Matches, but the TV value is at `q = 4`, `t ≤ 6` (F4); the audit drops that scope (N5) |
| 9 | MR-1 R1–R5, Lemma R, §3.4 availability; stage-1 GAP provisional | MR-1 `preregistration.md:157–200`, `README.md:35` | Matches |
| 10 | O-ACC #1357: ACCEPT WITH CHANGES, ELABORATING, UNSOURCED / NOT PASSED | `o-acc-native-record-20261117/O-ACC.md:3–6, 373` | Matches |
| 11 | O-ACC2 #1653: NO-SOURCED-RECORD, A3 undecided, "not a record written, held or read"; merged 2026-11-30 | `o-acc2-914-20261130/REPORT.md:30–111`; PR state | Matches |
| 12 | O-P2G D1–D5 and the D4 pressure test | `o-p2g-914-20261130/REPORT.md` §2–§5 | Matches. D2 needs the fibre condition and `μ ~ λ⊗λ` (see B7) |
| 13 | AOP-INTERFACE-2: INCONCLUSIVE; IM-REC "reject if retention is assumed"; C-a(sharp) | `aop-interface-2-914-20261130/REPORT.md:43–49`, `PLAN.md:170–175` | Matches |
| 14 | BRIDGE-2: GAP, PROVISIONAL-ON-INPUTS; L5 quote; open question 3 | `bridge2-1211-20261130/CK-4.md:31–43, 224` | Matches |
| 15 | F-1: "I13", "untailored prior" undefined on `main` | `git grep` over the whole tree | Correct for `main`. The only hit is the quote at `o-ret-routes-20261103/SOURCES.md:53`. Off `main`, #914 c.6563413141 uses "I13's R2 and R3" and makes O-REC depend on O-RET for R2 (relevant to B6) |
| 16 | F-2: planning block omits O-ACC2 and has no O-REC row | #914 body (live) | Correct |
| 17 | Owner disposition quotes D-07(a), K-8, K-16 | #914 c.6566997020 | Quotes are accurate. The audit omits D-07(a)'s next sentence: "The physical first-tick obligation is O-RET." (B6) |
| 18 | COMP-2 `0cb7eab1` and STRING-2 `0f882924` off `main`; COMP-2 has C4 ABSENT and the MS3 flag | `git merge-base`; `0cb7eab1:.../comp2-1220-20261130/REPORT.md:29–40` | Correct. COMP-2 also records the amplitude-1 threshold/AND mechanism that A3 restates (N4) |
| 19 | A5-PHYS §5.4: background chosen knowing UNIV-1's outcome; MS3 flag | `a5-phys-1049-20261130/REPORT.md:201, 259–263` | Partly correct. MS3 is the mirror flag on R_q's wave form (inherited from the linear rule by construction), not on the background choice. A5-PHYS says the member "does not count" under D3 (N1) |
| 20 | Unit and PR states (#1357, #1432, #1444, #1650, #1653, #1681, #1682, #1691 closed and merged; #1220, #1556, #1694 open) | REST | Matches |

Prior-unit characterisations (O-ACC, O-ACC2, O-P2G, A5-FEAS, UNIV-1/2, COMP-2, STRING-2) are accurate in substance. One gap in the characterisation is material: DELIVER-1 and PREP-REGRESS-1 (B5, N5).

## 2. Findings

### Blocking

**B1. As written, the window makes WRITE-HOLD unreachable, and the pass control C5 then fails (VOID).**
The plan sets `t_w` as "the first tick at which the signal support is at lattice distance ≥ 3 from W". Part B places the signal "at e₁-distance ≥ 6 upstream", so the signal support is already at distance ≥ 3 from W at `t₀`. For δ = 1, the nearest W site is `(−1,1,0)`, at distance ≥ 6. So `t_w = t₀`, before any contact. R2 asks for a branch difference on W at every tick of `[t_w, t_w+T_h]`. The branches agree at `t₀`, so R2 fails at every placement and at best WRITE-TRANSIENT results. The same holds for C5: `lane(−3) = b` gives `t_w = t₀`, while `r = b` only from `t₀+4`, so C5 does not PASS and the unit is VOID by rule.
*Fix:* define `t_w` as the first tick after the last tick at which the signal support is within distance < 3 of W, and fix the toys' geometry (the lattice distance between lane and cell) so the definition applies to C5 and C6.

**B2. The budget forces UNDETERMINED, and one datum is still free.**
- *Ticks.* UNIV-2 K0 gives a W2 defect of at most 3 sites moving at speed 1/3. With support starting at `x ≤ −6`, its trailing edge must reach `x ≥ 4` (δ = 1: distance to `(2,1,0)`) or `x ≥ 3` (δ = 2). That is 11–12 sites or more, so `t_w − t₀ ≳ 33–36` ticks before any delay caused by the block. Adding `T_h = 24` gives `t_w + T_h ≳ 57–60`, against a cap of "more than 60 ticks". A delayed signal or a larger offset exceeds the cap.
- *Sites.* The W2 background is nonzero at every line site on alternating slices (UNIV-1 §3, W2 row). In an evaluation ball of radius ≳ 60, more than 40 sites are nonzero at every tick, so the "more than 40 nonzero sites" clause fires at `t₀`.
- *Free datum.* "≥ 6" leaves the offset free, and the offset sets the signal's arrival phase relative to the block's phase. "Untailored" requires a fixed value.

*Fix:* count deviations from the b = 0 reference run, not nonzero sites. Fix the offset exactly (for example 8, UNIV-2's input distance). Set the tick cap from the fixed geometry with a stated margin.

**B3. H-RDY is not "as UNIV-1 §3 specifies", and at half the phases the ready pattern is not ready.**
UNIV-1 verified the memory block only as isolated, with its neighbours at `c`. A block at δ ∈ {1, 2} from a W2 line is a junction: an off-line site with two nonzero neighbours. UNIV-1 says the missing block "sits exactly where Lemma 2.2 stops applying". In its S2 search of bridges next to parallel W2 wires, 308 of 324 bridges disturbed the wires.

A reviewer hand check with RZ illustrates the problem. Read the W2 background as current values `−1,0,1,0` at site 0 and `0,1,0,−1` at site 1 over four ticks, and the block "(−1,1)/(0,0)" as previous slice (−1, 1) and current slice (0, 0), so its two sites are in antiphase. Then:
- at δ = 2, the intermediate sites `(0,1,0)` and `(1,1,0)` reach `|s| = 2` (so `G ≠ 0`) for two of the four block phases;
- at δ = 1, the block sites themselves reach `|s| = 2` for two of the four phases.

In both cases this happens with no signal present. The exact phases depend on the alignment convention, which the plan does not fix. Wherever `|s| ≥ 2` occurs, the b = 0 branch leaves the line sector on its own. The "write" would then be a difference between two disturbed evolutions, and ROBUST ("two of four phases") would test mostly unready placements.

*Fix:*
- Restate H-RDY as a designed junction pattern (the NSC-3/NSC-5 exception) that UNIV-1 did not verify.
- Fix the phase convention relative to the wire background at `t₀`.
- Add a per-placement readiness precondition: the b = 0 branch keeps the block in its period-4 orbit and W at its reference through the window. A placement that fails it is labelled NOT-READY and is not scored.
- Restate ROBUST over READY phases.

**B4. No control can fail on persistence alone, and none calibrates the hand evaluation.**
A5-FEAS's defect was an untested persistence clause, and this plan's controls repeat that pattern:
- C6 is meant to show that "R2 fails". Under the window, though, the bit leaves W at `t₀+5`, before any admissible `t_w`, so C6 scores NO-WRITE: R1 fails, not R2. No control has R1 ∧ DS at a tick ≥ `t_w` with R2 failing (WRITE-TRANSIENT).
- C1 checks A1's identity at one step. It reproduces the claimed formula (Code Review Rules, "Exactness and controls"), and one step cannot show "fails DS" (see B7 on the wording).
- C3 compares two identical inputs, so it cannot fail.
- C4 holds by definition: with no register, the free run is the run.
- C7–C9 check that the rules were applied; they are not scientific controls.
- Nothing checks that the hand evaluation reproduces a known evolution (§A.21).

*Fix:*
- Give C6 a drift that removes the bit from W after `t_w`, so it scores WRITE-TRANSIENT.
- Add a calibration control: the b = 1 free run must reproduce UNIV-1 E2 / UNIV-2 K0 (≤ 3-site defect, speed 1/3, line at `N(t)` behind it) through the window.
- Label C3, C4 and C7–C9 as procedural, or drop them (§A.41).

**B5. Two definitions depart from existing owner rulings and records.**
- *(a) "Native."* D2 counts an effect as native when "every initial condition it needs [is] named, with its status". Owner D-07(a) requires "a derived physical readout/retention mechanism". The approved O-ACC unit's NATIVE outcome requires a physically sourced producer (c.6941836991 items 1 and 4). K-16 caps positives under a selected prior at `RR-AVAILABLE[H-sel]`. D2 should require sourced initial conditions for "native". The Part B positive should carry the owner's label `RR-AVAILABLE[H-RDY, H-BG]` instead of the new term "native-conditional", and the POSITIVE text and the D3 claim "a native retained tick at each tick of the window" should change with it.
- *(b) Record formation already has a definition on `main`.* DELIVER-1 (`deliver-1-20261119/RESULT.md:140–147`) defines record formation (R): "the log block … carries no information about `c_k` at any time before the first use". UNIV-1 Node 3's sentence, on which this plan is built, uses that definition (DT⁺(R)). DELIVER-1 also finds that "held records meeting (R) on pre-placed carriers are attainable from tuned patterns", which NSC-3/NSC-5 exclude, and lists `q = 2^16` as open (`:335–345`). The audit omits DELIVER-1 and PREP-REGRESS-1. The plan's R1, DS and pressure test (a) re-create (R) under new names.

*Fix:* reconcile D4 with DELIVER-1 (R) and NSC-1..7, and state what a Q positive adds beyond DELIVER-1's tuned-pattern attainability for U₂. That statement bears on the productivity test (§A.31).

**B6. The #1032 boundary is understated; owner decision needed before freeze.**
- D-07(a) assigns "the physical first-tick obligation" to O-RET.
- The matrix makes O-REC depend on O-RET for R2 (c.6563413141).
- #1032's coordination owner holds "physical record write/retention/readout".
- #1032's Aim ("smallest physically sourced retention mechanism") states acceptance criteria 1–5 and required countercontrols (a)–(f).

Part B is a candidate retention mechanism in exactly that sense. It meets some of #1032's requirements and not others:
- Requirement 2 needs "at least two independently available incoming carrier preparations". The plan has signal versus no signal.
- Countercontrol (c), "conditioned quiet background imported through the prior", is H-BG itself.
- Requirement 3 needs the full joint prior stated with its physical source. H-RDY's pin cost (UNIV-1 Node 4) is not carried.

The audit describes #1032 only through its completed screens ("do not reopen NRR-1, O5 …").

*Fix:* map Part B against #1032's criteria and countercontrols, or put to the owner (expanded OQ-4) whether Part B runs under #914 or #1032.

**B7. A generated verdict sentence is stronger than its proof (Claim/evidence boundary).**
- *A2's bracket.* "No copy-form rule holds an exact record under a product-Haar law" is printed when A2 is VERIFIED. O-P2G D1–D2 need a prior equivalent to product Haar and fibres that preserve its measure class. Those hold for R_q, but not for every copy-form rule on infinite carriers. D1 is also about two-tick current-slice recovery of a function, not D4's record. The D3 reconciliation ("NRT fails for every copy-form bijection") has the same over-reach.
- *O-P2G's status.* O-P2G is preserved with model review only, and independent verification is outstanding (O-ACC2 standing; §A.46 item 7). A2's verdict must carry that status.
- *A1's wording.* "DS fails for every W and every affine rule" overstates what the identity gives, which is that R1 ∧ DS cannot hold together. The same wording recurs in C1 and in "Part B comparison".

*Fix:*
- Narrow A2's bracket to "copy-form bijections with measure-class-preserving fibres, under a prior equivalent to product Haar, R_q included; one direction".
- Append O-P2G's verification status to A2's verdict.
- Rewrite A1, C1 and "Part B comparison" as "R1 and DS cannot both hold".

### Nits

- **N1. MS3 and the motivation for R_q and the background.**
  - A5-PHYS §5.4 is cited as independent motivation, but A5-PHYS's own mirror pass says that, under MS3, R_q's wave lift "does not count" (D3).
  - MS3 concerns the inherited wave form. The fact that the background was chosen knowing UNIV-1's outcome is a separate provenance caveat.
  - The honest motivation for H-BG is narrower: `c = q/2` is the only background on record about which R_q has a wave-like lift; about 0 the vacuum is explosive.
  - Carry MS3 and the background caveat into the POSITIVE text, not only into pressure test (e).
- **N2. DS does not discriminate in Part B.** By Lemma 2.2, with W excluding ℓ, DS holds automatically in the free run. So register attribution rests on where the difference sits. A carrier trapped or reflected on ℓ next to W would yield WRITE-HOLD without a write into a distinct sub-state; MR-1 §3.5 treats absorption separately. Require the persistent difference to be on block sites for "writes a record into a ready block", and report the ℓ-state of the with-block run.
- **N3. The §7 consequences are internal.** "Falsifies H-R ∧ H-BG" (from A3) is a corollary of the model and could fail only through an error. The Lemma R item is resource bookkeeping. Label them internal consequences, not externally checkable ones.
- **N4. A3's provenance and hypothesis.** A3's mechanism ("two coincident units … give AND, and a lone unit is not transmitted") is COMP-2 Stage 2 (`0cb7eab1`, off `main`). Cite it as provenance. A3 also needs the wire site's `|y| ≤ 1`, which should be stated.
- **N5. Audit hygiene.**
  - The A5-FEAS TV is at `q = 4`, `t ≤ 6`.
  - The A5-FEAS and A5-PHYS paths are under `verification/programmes/substratum/…`, not `oi-qm/reconstruction/`.
  - The legend lacks [W], [S] and [P]; "[P-here there]" is a typo.
  - "Correction to the brief" refers to a document the reader cannot see.
  - Cite UNIV-1 S2 (bridges next to wires) as the nearest searched configurations.
  - Cite PREP-REGRESS-1 and UNIV-1 Node 4 for the cost of H-RDY's pin.
- **N6. Identifier collision.** The plan's statements A1–A3 collide with the posit A1 (OPEN/UNADOPTED) and with O-ACC2's laws A1–A3, which the audit cites in the same table. Rename them, for example S-AFF, S-COPY and S-THR.
- **N7. O-REC's tier.** The Goal link gives O-REC as "High (provisional)", but O-REC has no planning row (F-2). Say it is a matrix row only.
- **N8. Quoting owner rulings.** K-8, D-07(a) and K-16 are used as premises of definitions, so quote them with author and time (§A.42 item 7). The audit should also note that c.6941836991 is a relay ("not an owner-voice GitHub comment", by its own text).
- **N9. MR-1 R2 is narrowed.** MR-1 R2 quantifies over "every policy in Acc that does not act on the record's support". D4's R2 uses free evolution only. State the narrowing.
- **N10. Introduce, then challenge.** OQ-2 should name the rulings H-RDY departs from: c.6941836991 item 4's hard stop (specific to that unit) and #1032's source-first scope. It should also state the challenge path for H-RDY (necessity and eliminability; §A.29).
- **N11. R4 is underspecified.** "Disjoint sub-regions of W" has no fixed partition. Fix it, for example as single sites.

## 3. Item-by-item answers to the review brief

1. **Audit accuracy.** Twenty spot-checks; substantively accurate, and F-1 and F-2 are correct. Gaps: DELIVER-1 / PREP-REGRESS-1 (B5), D-07(a)'s O-RET sentence (B6), the MS3 attribution (N1), and scope and paths (N5). Every negative claim I searched held for `main`: F-1; "no unit has tested the write [in Q] as a record" (DELIVER-1 covers U₂ only); and "UNIV-2 did not test a write".
2. **Definitions.**
   - D1 matches K-8 and Main Lemma 1.
   - D3 matches O-P2G's two-tick form; see B7 for its reconciliation clause.
   - D2 departs from D-07(a), K-16 and the earlier unit's NATIVE outcome (B5a).
   - D4/DS is a reasonable configuration-level reading of "distinct sub-state", put to the owner as OQ-1, but it should reconcile with DELIVER-1 (R) (B5b). In Part B it is automatically satisfied (N2).
3. **H-RDY, R_q and the background.**
   - R_q's motivation from SM:294 is independent of records.
   - A5-PHYS's support is discounted by its own MS3 pass (N1).
   - H-BG's motivation is constructibility, plus the only background with a wave lift.
   - H-RDY is misdescribed and partly not ready (B3).
   - The conditions reach the POSITIVE text except MS3 (N1) and the pin cost (B6, N5).
4. **Decision rule.** Fixed in advance and admits all four outcomes on paper. In practice B1 and B2 make POSITIVE unreachable and UNDETERMINED near-certain, and B4 leaves persistence without a failing control.
5. **Part A.** Each statement is stated in one direction (§A.34), and none claims an equivalence. A1's algebra is correct (`φ^t(z) = M^t z + β_t`). A2's instance check is correct for R_q (fibres `x ↦ R(y) − x` are affine and Haar-preserving). A3 is correct (`y(t+1) = G(s) − y(t−1)`; a difference needs `G(s₀) ≠ G(s₁)`, hence some `|s| ≥ 2`). The wording issues are B7 and N4.
   **Flag for the owner (not decided here):** Part B is a deterministic finite evolution of about 16–32 runs of about 60–80 ticks in a 3D ball. Whether that counts as an "experiment" or computation under c.7307357374 ("No … experiments are authorized at this stage") is for the owner. The earlier O-ACC authorization barred "simulation". Separately, done by hand it has no deterministic replay (§A.42 item 1). The Exactness rule prefers an exact check when one is available, as UNIV-1 and UNIV-2 used. A reviewer could confirm it only by recomputing. OQ-3 should therefore be the primary question: hand evaluation, or a small exact check with replay under a later owner decision. It should not be only a fallback for UNDETERMINED.
6. **Proportionality and duplication.**
   - Size is moderate. Trimming the procedural controls helps (B4).
   - The Approximate LIFT, #1694, #1049, #873 and #866 boundaries are clean.
   - The #1032 boundary is the main issue (B6).
   - Part B is adjacent to UNIV-1 S2 and COMP-2's gate (N4, N5) but asks a different question, whether a difference is held.
7. **Register.** Neutral throughout, with no §A.32/§A.33 phrases. The defects are identifier collision (N6), one process-voice line (N5) and a coined status term (B5a).

***

# Re-review of rev 1 (targeted)

**Scope.** Rev 1 of `QM-ACCREC-PLAN.md` (with the §14 disposition table) and `QM-ACCREC-AUDIT.md`, checked only against the earlier findings B1–B7 and N1–N11, for new defects, and for how OQ-2, OQ-3 and OQ-4 are put. The limits were the same as before: read-only, no computation, and hand checks of stated claims only. The additional sources were UNIV-1 `checks/univ_checks.py` (the E3 block definition), PREP-REGRESS-1 §2 (NSC-2) and DELIVER-1 §2.

**Verdict: ACCEPT WITH NITS.** Every blocking finding is resolved in substance:
- The positive outcome is reachable.
- One control fails on persistence alone.
- The calibration controls can fail.
- The readiness precondition is well defined.

The revision introduces no blocking defect. The nits below should be applied before the owner's freeze decision. RN1 and RN2 change the fixed data and a disclosure, so they matter most.

## 1. Disposition of B1–B7

| Finding | Resolved? | Check |
|---|---|---|
| B1 window | Yes | `t_w = t_c + 1`, with `t_c` the last contact tick. I recomputed C-PASS by hand: toy distance `|k|+1`, contact at `t₀+2…t₀+4`, `t_w = t₀+5`, `r = b` from `t₀+4`, so WRITE-HOLD. In Part B a WRITE-HOLD is reachable at a ready placement: by `y(t+1) = G(s) − y(t−1)`, a block that differs between branches but keeps `|s| ≤ 1` at its wire neighbours leaves ℓ unchanged. So Departure can hold while a block site differs |
| B2 budget | Yes | Deviations are now counted from the b = 0 run. The offset is fixed at 8. The cap `t₀+72` is consistent with UNIV-2 K0: the trailing edge goes from about −10 to +4, 14 sites at speed 1/3, about 42 ticks. The horizon `t₀+97` equals cap + 1 + 24 |
| B3 H-RDY / readiness | Yes, with RN1 and RN2 | Restated as a designed junction pattern, with a fixed phase convention, a NOT-READY label, ROBUST over READY phases, and NOT-READY-ALL in the headline. The precondition is decidable: the b = 0 run carries no probe, and its joint state is period 4 if the reference holds for 4 ticks (state this) |
| B4 controls | Yes | C-TRANS, recomputed by hand: `(r,u) ↦ (u, r ⊕ lane(0))` gives `u = b` at `t₀+4`, then `r = b, 0, b, …` from `t₀+5`. (R), R1, Departure and DS hold, and R2 fails at `t₀+6`, so the result is WRITE-TRANSIENT on R2 alone. Both toys are bijective (for a fixed lane bit, a permutation of `{0,1}²` that fixes the rest). K1 can fail: hand evaluation must reproduce UNIV-2 K0 / UNIV-1 E2, which are [EC] on `main`, over 97 ticks, and E2's translation argument covers all times. K2 calibrates the evaluator by substitution. C-NULL gives NO-WRITE. The procedural checks P1–P4 are correctly labelled and not counted as controls |
| B5 definitions | Yes | D2 now requires sourced initial conditions and quotes D-07(a) and K-16. Positives carry `RR-AVAILABLE[H-RDY, H-BG]`. DELIVER-1's (R) and NSC-1..7 are reused by name. The NSC-2 attribution to PREP-REGRESS-1 §2 is checked: "regress endpoint … independently justified initial distribution" |
| B6 #1032 | Yes | D-07(a)'s O-RET sentence is quoted. §10 maps requirements 1–5 and countercontrols (a)–(f) correctly: requirements 2 and 3 are not met, and (c) is H-BG. OQ-4 is a decision before freeze. Audit §4 is updated |
| B7 verdict text | Yes | S-COPY is narrowed to measure-class-preserving fibres under a prior equivalent to product Haar, in one direction, with O-P2G's model-review-only status. S-AFF and its bracket read "R1 and DS cannot both hold". Algebra rechecked: R1 needs a W-difference at some window tick, and S-AFF puts the same difference into the free run at that tick |

All of N1–N11 are applied as §14 states. I checked: the MS3 attribution and its "does not count"; the block-site requirement and the ℓ-residue report; the internal-consequence label with the missing external consequence stated as open; S-THR's provenance and its `|y| ≤ 1` hypothesis; the audit's paths, legend and q = 4 scope; the renaming; the O-REC tier; rulings quoted with author and time; the R2 narrowing; the challenge path; and R4.

## 2. Re-review findings (all nits)

**RN1. The block is not UNIV-1's object, so "copied verbatim" cannot hold for it.**
- UNIV-1's "(−1,1)/(0,0)" is a *staggered line*. In E3 (`univ_checks.py:362–376`) it is a ring of 24 sites with previous-slice values `−1, +1, …` on odd sites, so the nonzero sites are two apart, and current slice 0.
- The plan's block has two *adjacent* sites with previous slice (−1, +1) and current slice (0, 0). That is a different configuration.
- It is a valid period-4 memory by the RZ property: each site has `|s| ≤ 1`, and no off-line site neighbours both. K2 checks this by substitution.
- *Fix:* state the block explicitly by its two sites and both slices. Cite its orbit as derived from `G(s) = 0` for `|s| ≤ 1` (K2), not from UNIV-1 E3. Drop "UNIV-1's two-site memory block" from H-RDY and the data table. The wire remains correctly copied from UNIV-1.

**RN2. The readiness disclosure repeats an incomplete hand check (mine).**
My rev-0 statement ("two of four phases at each δ") missed the diagonal junction sites `(−1,δ,0)` and `(2,δ,0)`. Under rev 1's fixed conventions (wire current slice −1 at site 0, previous slice −1 at site 1, as in `line_W2`; block state k = k-th iterate of previous slice (−1, 1) and current slice (0, 0)), my hand check gives:
- **δ = 1: all four phases are NOT-READY.** For k = 0 and 1, a block site reaches `|s| = 2`. For k = 2, `(−1,1,0)` sees wire(−1) = `0,−1,0,1` plus block₀ = `0,−1,0,1`, so `s = −2`. For k = 3, `(2,1,0)` sees wire(2) = `1,0,−1,0` plus block₁ = `1,0,−1,0`, so `s = 2`.
- **δ = 2: k = 0 and 1 READY; k = 2 and 3 NOT-READY.** The failures are at the intermediate sites `(0,1,0)` and `(1,1,0)`.

So Part B would probably score two placements, and ROBUST would need both of them.

The plan should correct its disclosure to this. This is not a request to change the placements. They were fixed without knowledge of any write outcome; readiness is independent of the probe. Any change after this information would have to be declared as a choice made knowing readiness. The owner should see this under OQ-3 and OQ-2.

**RN3. Wording that the decision rule depends on.**
- "D(t) lies within lattice distance < 3 of W" should read "some site of D(t) is at distance < 3 from W".
- CARRIER-RETAINED's "no `t_c` within the cap" is always false once contact occurs. It should read "some site of D(t₀+72) is within distance < 3 of W, or Departure fails in the window".
- C-TRANS should state that block = {r, u}. Otherwise u ∈ D(t) keeps contact open and the control scores CARRIER-RETAINED.
- The readiness precondition should be marked as Part B only, since the toys have no period-4 orbit.

**RN4. (R) and DS are automatic in Part B.** DS's automatic status is disclosed. (R) is also automatic in Part B: by the causal shield, nothing within W can differ before some site of D comes within distance 1. Say so. The discriminating clauses in Part B are R1, R2 with a block site, and Departure.

**RN5. Two overstatements.**
- *"Untuned placements"* (plan §1 and productivity test). In DELIVER-1's and NSC-3's sense the ready pattern is tuned (designed). Say "placements fixed before evaluation".
- *"Held records meeting (R) are attainable only from tuned patterns, and only in U₂"* (plan §1; audit §2 pattern item 4). DELIVER-1 studied U₂ only and lists `q = 2^16` as open. It does not show "only in U₂", so this is a negative claim beyond its source (§A.19). Say "DELIVER-1 finds them attainable in U₂ from tuned patterns on pre-placed carriers; q = 2^16 is open".

**RN6. Owner questions: complete and neutral, with these additions.**
- **OQ-3.** The options are fairly put, but their costs are listed asymmetrically.
  - Give each option what it would yield. Option (iii), Part A alone, gives S-AFF (ELABORATING), an instance check of S-COPY and the disclosed S-THR, so probably a recorded non-gem.
  - Option (i) is about 19 runs × about 97 ticks by hand, with error risk.
  - Option (ii) is a small script. That is new verification machinery, which c.7307357374 excludes at this stage, so it needs its own authorization.
  - Add RN2's readiness expectation: probably two placements are scored.
- **OQ-4.** Add that #1032's relevant row is "blocked: native physical source" under a source-first scope, with Codex as coordination owner. Routing there would place Part B behind that blocker unless the owner lifts it for this unit.
- **OQ-2.** The question is neutral and names the rulings it departs from. In the challenge path, "necessity (does any READY placement exist?)" tests whether H-RDY can be satisfied, not whether it is necessary. Necessity would ask whether a write is possible without a pinned ready block. Rename the item or split it.

No register defects were found in rev 1.
