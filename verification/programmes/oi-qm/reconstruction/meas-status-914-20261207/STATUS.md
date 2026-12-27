# MEAS-STATUS (#914, #1147, #1794): measurement-existence assessments under the single-measurement criterion

This is a mutable status record (§A.46 item 4). It restates, under the owner's direction quoted in section 1, the assessments of the MEAS-EXIST items and the established capabilities and limitations of MEAS-REC, MEAS-MOVE and SPAN-K. It cites those records and does not edit them: every original verdict stands as recorded there. It changes no status on `main`, no posit-ledger entry, no paper, no book chapter and no Issue.

- **Base.** Branch `research/meas-status-914-20261207`, cut from the MEAS-MOVE head `b461ae4ecd5242e01c06a76f8568ee234d6af6fc`, whose history contains the MEAS-EXIST head `cd3a28e02748eb059ada3b5fdce31a8524d6843e` and the MEAS-REC head `26ca2ee162ead60560a3444b73a9bce95c42a651`. The SPAN-K record is not in this tree (section 7).
- **Goal link (§A.47).** #914, through #1147 and #1794: records which measurement-existence results and retention bounds hold under the single-measurement criterion, and which #1147 prerequisites require the apparatus to prepare itself. It decides no status.
- **Review.** One independent non-author review returned ACCEPT WITH FIXES; its fixes are applied in this head.

## 1. Owner direction

`amaybaum`, 2026-12-07, given in the coordinating session and recorded verbatim at #914 comment 7479733543 (comment time 2026-12-07T10:53:31Z). The parts this record applies, quoted verbatim:

> | MEAS-REC D3 — single use | One successful measurement is sufficient. Neither recurrence nor permanent non-recurrence is required. |
> | MEAS-EXIST item statuses | Update the assessments under the new measurement criterion, preserving the original results. |
> | MEAS-MOVE and SPAN-K | Record the established capabilities and limitations, without closing the broader obligations. |

> "There is no need to distinguish between an apparatus that works once ever and one that works once per recurrence cycle. Both qualify as measuring apparatus."

> "The requirement is that it performs at least one genuine measurement. Whether it subsequently repeats that measurement is irrelevant to existence."

> "For #1794 — Observer foundations, record the positive measurement-existence results and the new retention bounds as scoped mathematical achievements."

> "For #1147 — Native ready-state preparation, retain the general obligation as open. Measurement existence does not establish every required preparation capability. However, reconsider any prerequisite that demands apparatus self-preparation unnecessarily."

> "I reviewed the posted MEAS-REC, MEAS-MOVE, SPAN-K, REV-RED and FINCAP-2 results. These are my scientific recommendations, not independent re-proofs. Scientific status changes on `main`, premise amendments, executions and merges retain their existing approval requirements."

Earlier owner records fix the criterion's other parts. Each was given in the coordinating session and recorded on #914; the parts used are quoted verbatim.

- #914 comment 7464995693 (`amaybaum`, 2026-12-06T21:09:38Z), answer "Admit with copy condition (Recommended)", whose option text reads: "A blank holder supplied by the arranged configuration counts as a prepared recording mechanism; condition (i) is replaced by a copy condition (the rest of the configuration still determines the recorded value). Items 6 and 12 are rechecked under it; no status changes without your decision."
- #914 comment 7465023033 (`amaybaum`, 2026-12-06T21:11:30Z): "Copying should be sufficient for measurement, but not necessary. Destructive measurements are also legitimate measurements." and "A plain wire should be excluded by requiring an identifiable record that persists until an accessible readback, rather than by requiring the original information to survive at the target." and "Keep the existing copy-based results intact, but distinguish them from the broader measurement-existence question."
- #914 comment 7465392532 (`amaybaum`, 2026-12-06T21:36:19Z): "My decision is that is sufficient, provided the record is physically accessible during that interval." and "Furthermore, retention in the same microscopic holder should be treated as a sufficient criterion for this bounded investigation, not a universal requirement. Real physical memory can move information between different components while preserving the record." and "The retention decision above is conceptual guidance; any amendment to the registered MEAS-REC plan still requires the applicable approval."

## 2. Reading of the criterion

A genuine measurement is read as one instance of MEAS-REC's (M1)-(M3) (`Measures` in `lean/MeasRec.lean`): acquisition by interaction with neither the holder nor the complement of the target determining f at time 0 (M1), retention by the same holder over [s, s + w] (M2(w)), and a nonconstant f (M3). The verdict window is the MEAS-REC plan's w = 1; w = 0 is reported where it changes an assessment. One instance at one record time suffices. Neither R2's second opportunity (MEAS-EXIST section 2) nor reuse is required, and neither a recurrence nor its absence is required.

Consequences for the cited records, without changing them:

- MEAS-REC D3 (the plate control's "single use") is resolved by the direction: neither reading is required. No verdict of MEAS-REC reads it (MEAS-REC section 8, D3), so every verdict stands. The plate's checked outcomes, `control_plate` (Measures at s = 1, w = 3) and `control_plate_recurs`, are consistent with the criterion either way. The MEAS-REC plan's control text is not amended here.
- MEAS-EXIST's conditions (b) (Q-CON condition (i)) and (b') (ready plus copy) are stricter sufficient conditions. Their verdicts are kept as recorded; a failure of (b) or (b') is not a failure of existence under this criterion when (M1)-(M3) hold.
- Whether a record held at w = 0 only counts is not decided by this record. It affects one line (`copy_cur`, item 2).

## 3. MEAS-EXIST items under the criterion

Original verdicts: MEAS-EXIST `RESULT.md` section 1 (condition (b)) and section 11 (condition (b')). Criterion evidence: MEAS-REC `RESULT.md` section 6, generated by `comp/meas_rec.py` into `comp/meas_rec.out` over "controls: all pass". X is exhaustive exact finite computation at the stated sizes; K is a kernel-checked proof.

| # | Item | Original verdict (kept) | Assessment under the criterion | Supporting line | Layer |
| --- | --- | --- | --- | --- | --- |
| 1 | Q-CON witnesses: L = 6, P = 2; L = 8, P = 4 (case B); L = 4, P = 4 (case C); q = 3, 5 | passes existence, one record; the L = 6, P = 2 holders would fail (b) under R2; passes (b') | existence shown for all six; the R2 caveat does not apply | "passes M1-M3 (all six)", spans 1 and 1, 7 and 15, 3 and 7 | X; identification with Q-CON's cases rests on the Q-CON record (section 7) |
| 2 | SM §4.1.2 half-turn | fails (b) and (b') as a transfer | existence shown at L = 4, 6, 8, q = 3, 5; in general (K) for even L and odd q, conditional as a substratum statement on posits (viii), (x), (xiii) and (xvi); the half-turn identity fails at L = 4, q = 2 (`countercontrol_half_turn_q2`) | "half-turn transfer ... passes M1-M3", span 1; `T4_pairs`, `T4_cur`, `T4_prev`; `countercontrol_half_turn_q2` | X, K |
| 2 | window | fails (b) and (b') | existence shown | "window (fwd), at s = qL/2 ... passes M1-M3", spans 2, 2, 4 | X |
| 2 | `memory_reuse`, first record | fails (b) as a transfer; fails (b') on readiness | existence shown (L = 6, 8) | "`memory_reuse`, first and reuse records ... passes M1-M3", span 1 | X |
| 2 | `memory_reuse`, reuse record | passes existence | existence shown (L = 6, 8) | as above | X |
| 2 | `copy_cur` | fails (b) as a transfer; fails (b') on readiness | at its stated s = qL/2 + 1: fails M2(1), passes at w = 0 (span 0); from s - 1 it is held over [qL/2, qL/2 + 1] (MEAS-REC D2); existence depends on the w = 0 reading or on the record time | "`copy_cur` at its stated s = qL/2 + 1 ... fails M2", span 0; w = 0 diagnostic | X |
| 2 | torus statements | not checked | not assessed | none | none |
| 3 | L1 "without importing an external observer or controller" | stays, read as (a) | unchanged | none needed | plan |
| 4 | CP-PREP-1: Fredkin-Toffoli candidate | fails (a) as recorded | unchanged: (a) is not a recurrence condition | MEAS-EXIST E5 | record reading |
| 4, 5, 25 | E2 arrangements (F part of 4; NATIVE-PREP-SRC-1; #866 row "Native preparation/request source"), η and β_c, L = 9-11 | fail (b) and (b'); X_1 fails (b') on copy alone | not shown: fails M1, because the declared holder determines f at time 0; the failure is not a recurrence condition | "fails M1 (the declared holder determines f at time 0)" | X |
| 6, 12 | E3 arrangements (NATIVE-INT-SRC-2; gate 1), η and β_c, c = 0, 1, L = 9-11 | fail (b); under (b') β_c (c = 0, 1) and η (c = 0) pass, η (c = 1) fails on R2 persistence alone | existence shown for all four (β_c and η, c = 0 and c = 1); η with c = 1 failed only the second opportunity, which the criterion does not require | "passes M1-M3", spans 2 (η, c = 0), 1 (η, c = 1), 8 and 3 (β_c, L = 9), at least 10 (β_c, L = 10, 11) | X |
| 7 | common incoming law for both requests | stays | unchanged | none needed | plan |
| 8, 9 | O-RDY N-8 origin rule and decision 7 (F parts), the 10 E1 configurations within the readiness budget | pass existence; typicality not tested | existence shown; typicality not tested; item 9's bar on inferring readiness from a record that requires it stays | "passes M1-M3; typicality not tested" | X; W1 is a writer reading |
| 10, 13, 14, 17, 20 | decisions 4 and 5; gates 2 and 3; E independently justified; SC-08 A1 source gaps; PREP-REGRESS-1 i17, readiness budget, `no_copy_unready`, i3 | stay | unchanged | none needed | plan |
| 11 | D-07(a), K-16 tailoring bar; H-sel ceiling | first two stay; ceiling undecided | unchanged | none | not tested |
| 15 | SC-04 | recorded design fails (b): a common second request cannot be read from the same four coordinates | existence of one measurement shown for the first record under MEAS-REC reading W2 (the E3 η arrangement); the recorded reuse failure stands as a result about repeatability, which the criterion does not require | "first record, the E3 η arrangement ... passes M1-M3; the recorded reuse failure is outside M1-M3", spans 1, 2 | X; W2 is a writer reading |
| 15 | SC-05, SC-06, SC-18, SC-19, SC-20b, SC-24 | undecided | undecided; each needs a construction unit | none | none |
| 16 | native-producer-capture-marker | recorded preparation family fails (b): the rounding constraints exclude the exact line target for all six preparations | not reassessed under (M1)-(M3); the recorded failure (the preparation family cannot reach the exact line target) stands as recorded | MEAS-EXIST E5 | record reading |
| 16 | the other eleven records of item 16 | undecided | undecided | none | none |
| 18, 19, 24 | #1059 (c) physical factory; #868 preparer; SC-03 (d), (e) | undecided | undecided; each needs a construction unit | none | none |
| 21 | "Physical measurement sourcing NOT PASSED" (#866) | for the owner | for the owner; items 6 and 12 above bear on it | none | none |
| 23 | HMT / NC-C | out of scope | out of scope | none | none |

Not reassessed: the 100 census directories and eight Issues of MEAS-EXIST section 4, and the FORM group.

## 4. Scoped results for #1794

The K statements below are in three modules: MEAS-REC's `lean/MeasRec.lean` (section 4.1 rows 1-4, section 4.2 rows 1-2, section 4.4 row 5), MEAS-MOVE's `lean/MeasMove.lean` (section 4.1 rows 5-6, section 4.4 rows 1-4) and SPAN-K's `lean/SpanK.lean` (section 4.2 rows 3-7, section 4.3). The exception is `countercontrol_half_turn_q2`, which is in `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`) on `main`. Each has `#print axioms` output (for `holds_mod`, that of the controls that use it) a subset of `[propext, Classical.choice, Quot.sound]` and no `sorry`, `admit` or `native_decide` (MEAS-REC section 3; MEAS-MOVE section 2; SPAN-K section 9). "Free" means every state of the stated coordinates is unconstrained at time 0. The updates are additive (second-order `leap F` unless stated), and a statement about the substratum carries the posits it names.

### 4.1 Measurement existence (proved)

| Result | Scope and hypotheses | Names | Layer |
| --- | --- | --- | --- |
| Characterization of (M1)-(M3) | additive φ on V × (A × E), target A free, holder in r + VH, environment in e₀ + EH: (M1)-(M3) with window w hold exactly when f is nonconstant and constant on the cosets of the join of the record kernels over [s, s + w]; some f qualifies exactly when that join is proper | `T1_measures_iff`, `T1_exists_iff` (each direction by `.mp`, `.mpr`) | K |
| Copying is sufficient, not necessary | a clock-triggered copy measures; the plate measures without a copy; a retained copy meets M1 only when M1's time-0 clauses hold | `T2_copy_sufficient_not_necessary` | K |
| Free measurements are destructive | surjective φ, holder, target and environment all free | `T3_destructive` | K |
| Native half-turn measures | `leap (waveHom 1 L q 1)`, L even, q odd, every site free; pairs at s = qL/2 with w = 0, current and previous slots with w = 1; as a substratum measurement conditional on posits (viii), (x), (xiii) and (xvi) of the posit ledger of `papers/Main.md`; the half-turn identity fails at L = 4, q = 2 | `T4_pairs`, `T4_cur`, `T4_prev`, `countercontrol_half_turn_q2` | K |
| Moving records reduce to fixed-holder retention | D0 gives M2 for the joint holder; an orbit of a commuting symmetry is same-holder retention under the relabelled dynamics, both directions | `MM1_joint`, `MM2_relabel` | K |
| Bounded holding region on the native ring | for any additive second-order update on finitely many sites, every state free, the least region holding a site's pair is the propagator support, unique; on the ring (even L, odd q > 1) its size is min(2τ + 1, 2(qL/2 − τ) + 1, L), and for L/2 ≤ τ ≤ qL/2 − L/2 only the whole ring holds the pair; as a statement about the substratum, conditional on posits (viii), (x), (xiii) and (xvi) | `region_holds_iff`, `least_region`, `MM6_ring`, `MM6_whole_ring` | K |

### 4.2 Retention bounds (proved)

| Result | Scope and hypotheses | Names | Layer |
| --- | --- | --- | --- |
| Single site, σ ≤ 1, sharp | `leap F`, every state free, single-site holder onto which another site couples surjectively; on the native ring (L ≥ 3) the coupling is onto; attained by the half-turn slots; as a statement about the substratum, conditional on posits (viii), (x), (xiii) and (xvi) | `site_span_le_one`, `site_not_M2_two`, `ring_coupling_onto`, `ring_site_span_le_one`; sharpness `T4_cur`, `T4_prev`, `control_kwire_L4_q3` | K |
| Free-state hypothesis necessary | with every site other than i and i + L/2 arranged, the single site i holds the pair over at least L − 2 steps | `window_span_arranged` | K |
| Stabilization bound | finite abelian state group, bijective additive update, additive holder, every state free: σ ≤ ν − 1 for the stabilization index ν of the window kernel | `G_stab`, `holds_forever`, `SK1` | K |
| Counting bound | holder valued in a finite group V: ν ≤ Ω(\|V\|); a k-site holder of `leap F` has σ ≤ 2k·Ω(\|Q\|) − 1, and σ ≤ 2k − 1 over ZMod p | `nu_le_Omega`, `span_le_Omega`, `leap_span_le`, `leap_span_le_zmod` | K |
| Onto-coupled and decoupled holders | jointly onto coupling from the rest gives σ ≤ 1 for every k; a holder the rest does not couple into meets (M1) at no time | `holder_three_core`, `holder_span_le_one`, `holder_decoupled_not_M1` | K |
| Path saturation | path on k + 1 sites, holder at the last k: σ = 2k − 1 over ZMod p for k = 1, 2, 3; the lower bound over every nontrivial abelian alphabet | `SK3_path_k1`, `SK3_path_k2`, `SK3_path_k3`, `SK3_exact_k1`, `SK3_exact_k2`, `SK3_exact_k3` | K |
| Onto hypothesis of the single-site bound | removable over ZMod p; necessary over a general alphabet (σ = 3 over (ZMod 3)²) | `site_span_le_one_zmod`, `decoupled_not_M1`, `SK5b`, `SK5b_exact` | K |

### 4.3 Refuted

| Statement | Refutation | Layer |
| --- | --- | --- |
| σ ≤ k for every k-site holder of every additive coupling F | `SK3_path_k2` (σ ≥ 3 at k = 2 over every nontrivial alphabet), `SK3_exact_k2` (σ = 3 over ZMod p) | K |

The ring statement σ ≤ k is not refuted (section 4.5).

### 4.4 Established limitations of the record criteria (proved)

| Limitation | Names | Layer |
| --- | --- | --- |
| Access-free retention along an orbit admits every transmission: for bijective φ a record held once is retained along the orbit of φ for every window | `MM3_orbit`, `bw_D1` | K |
| Accessibility is relative to a reader family fixed in advance: with unrestricted region readers every fresh screened hop of a wire is an access; with the tap fixed as reader, D2 separates the delay line from the decoupled carrier at s = 1, w ≤ 1 | `hop_access`, `D2_of_hop`, `bw_D2`, `control_dl0`, `control_dlT` | K |
| No criterion invariant under MM2's relabelling (MM7's class) separates the bare wire's moving cell from a fixed cell under the identity dynamics; (M1) and a lab-fixed reader family are not relabelling-invariant | `MM7_no_go`, `M1_not_relabelInvariant`, `D2_not_relabelInvariant` | K |
| Relabelling and joint holders can lose (M1) | `relabel_self_not_M1`, `MM1_joint_not_M1` | K |
| A record of an update with φ^[p] = id recurs with period p (`holds_mod`); every bijection of a finite state space has such a p, a standard fact not kernel-checked here, so a record held once and never again does not occur in such systems | `holds_mod`, `control_plate_recurs` | K |

### 4.5 Open, with the computed evidence

| Question | Evidence | Layer |
| --- | --- | --- |
| σ ≤ k on the native ring for every holder shape | every span ≤ k at L ≤ 12 (q = 2, 3) and L ≤ 10 (q = 5, 7); the parity pattern at the sizes computed; even-gap shapes need M1's time-0 clause | X |
| Ring interval index ν − 1 = 2⌈k/2⌉ − 1 | L ≤ 12 (q = 2, 3), L ≤ 10 (q = 5) | X |
| SK3 (σ = 2k − 1 on the path) for general k | 32 cases, n ≤ 7, k ≤ 6 | X; K for k ≤ 3 |
| The single-site bound over ZMod 4 or ZMod p² | 40 sampled systems, all σ = −1 | X |
| The refinement ν − 1 ≤ k + dim N_H − dim W_∞ | 394 of 394 random systems | X |
| D2 separation beyond s = 1, w ≤ 1; D1 failure on the tapped delay line and latch at w = 1 | s ≤ 12, w ≤ 3 | X |
| MM6 for q = 2, odd L and other lattices; the irregular q = 2 span table | none, or the q = 2 table only | X |
| A reader family defined from the dynamics alone | none | open |
| The SM §4.1.2 torus statements | none | open |

## 5. #1147

The general obligation O-RDY stays open. Measurement existence in sections 3 and 4 concerns recording a target; it does not establish that an embedded observer can prepare a ready state for a subsequent use inside the same joint lift, which is what #1147 asks.

#1147's planning block (read 2026-12-07) lists as prerequisites: "native retention (O-RET, #1032); native preparation, setting and readout sourcing (#866: O-REC, O-SET); access and instrument obligations in #914 (O-ACC, O-INS)". The table marks a prerequisite "to reconsider" where its text, quoted from the Issue named, requires the apparatus or its record holder to be produced natively before it may be used. No prerequisite, readiness or status is changed by this record.

| Prerequisite | Text read (Issue) | Demands apparatus self-preparation | Mark | Reason |
| --- | --- | --- | --- | --- |
| O-RET (#1032), classical-retention lead | prerequisites "Native realization of the external register/preparer and independent carrier write; actual later public read interaction" | yes: the register and its preparer must be natively realized | to reconsider | under the criterion one retained record read once suffices, and a supplied blank holder counts as a prepared recording mechanism (#914 comment 7464995693); the single-step retention a free single site can give is proved (σ ≤ 1, section 4.2) and arranged holders retain longer (`window_span_arranged`). Second-hold retention is a repeatability requirement, not an existence requirement |
| O-RET (#1032), cross-read coherence | "A physically sourced coherent carrier and a read capable of preserving coherence" | no: it concerns a coherent carrier, not the apparatus's own preparation | kept | measurement existence of a classical record does not bear on coherence |
| #866 row "Native preparation/request source" (O-REC/O-SET scope) | "Source the prepared joint input and two recorded requests through an independently justified initial distribution, physical boundary law, or native autonomous history" | in part: the prepared input of the apparatus must come from a native source; the two recorded requests are settings | to reconsider (apparatus-readiness part only) | items 6 and 12 show existence for arranged configurations with a supplied blank holder (section 3); the sourcing of the requests (settings) and of the object's ready state is not affected |
| #866 row NATIVE-INT-SRC-2 (O-REC/O-SET scope) | readiness "blocked: native ready/request producer and persistent-record source" | yes: a native ready producer for the observer's holder, and a persistent record | to reconsider | the criterion requires one measurement, not persistence beyond it; items 6 and 12 pass (M1)-(M3) with the holder supplied blank; the request producer is a setting question and stays |
| O-REC (#866) | "Accessible records: how an interaction produces a readable, persistent record", prerequisites "O-RET, O-ACC" | not stated in the planning text read | kept | sections 3 and 4 show readable records for one measurement; whether "persistent" asks more than (M2(w)) is for the owner |
| O-SET (#866) | "Setting-dependent interaction, NC-1" | no: it concerns settings | kept | not addressed by measurement existence |
| O-ACC (#914) | "Is one retained tick of access native?" | not stated in the planning text read | kept | T4 (native half-turn, w = 1, conditional on posits) bears on it; whether it discharges O-ACC is for the owner |
| O-INS (#914) | "Native preparation and measurement instrument", prerequisites "O-RDY, O-SET, O-REC, O-ACC" | yes: the instrument must be natively prepared | to reconsider | O-INS lists O-RDY as a prerequisite while #1147 lists O-INS as a prerequisite of O-RDY, so the two are each other's prerequisites; measurement existence with arranged or supplied apparatus (section 3) shows that an instrument can measure without its own native preparation; whether O-INS requires that preparation is for the owner. The cycle is reported to the owner as a finding |

MEAS-EXIST items 8 and 9 (O-RDY N-8 origin rule; decision 7, "until readiness is sourced") are #1147 inputs: their F parts show existence for arranged configurations (section 3), and item 9's bar on inferring readiness from a record that requires it stays.

## 6. Verification status and remediation (§A.46 item 4)

None of the records cited is on `main`. Each had one independent non-author result review, with its fixes applied: MEAS-EXIST (REVISE), MEAS-REC, MEAS-MOVE and SPAN-K (each ACCEPT WITH FIXES). A model's acceptance is evidence of review, not independent mathematical verification (§A.46 item 8). This record's restatements have had no independent review.

| Claim | Evidence level | Missing verification | Accountable Issue | What would resolve it |
| --- | --- | --- | --- | --- |
| Section 3 assessments (items 1, 2, 6, 8, 9, 12, 15 existence; 4, 5, 25 failure) | X at the stated sizes, over green controls; item 1 identified with Q-CON's cases through an off-`main` record | records not on `main`; this restatement unreviewed; item 1 rests on Q-CON; the W1 reading for items 8 and 9, the W2 reading for SC-04 and the w = 0 reading for `copy_cur` are writer readings | #914 | an independent review of this record; landing Q-CON, MEAS-EXIST and MEAS-REC under owner merge decisions (§A.50 item 1); owner decisions on the W1, W2 and w = 0 readings |
| Undecided items 11, 15, 16, 18, 19, 24; census candidates; torus statements | none | construction units; blind re-classification | #914 | separately approved construction units and the blind re-classification of MEAS-EXIST section 4 |
| Section 4.1 and 4.2 proved results | K, replayed by the reviews; recipes in each record | records not on `main`; `MeasRec.lean`, `MeasMove.lean` and `SpanK.lean` not in the build | #1794 | landing MEAS-REC, MEAS-MOVE and SPAN-K under owner merge decisions, with their recipes re-run from `main` |
| Section 4.3 refutation | K | as above | #1794 | as above |
| Section 4.4 limitations | K | as above | #914 | as above |
| Section 4.5 open questions | X, or none | proofs | #1794 (retention bounds), #914 (reader family, torus) | separately approved units; failure to prove is not disproof |
| T4 as a substratum measurement | K, conditional on posits (viii), (x), (xiii), (xvi) and odd q | the physical standing of those posits | #1794 | unchanged by this record; the condition is carried into every use |
| Section 5 marks "to reconsider" | record reading of Issue text, quoted here | owner decision | #1147 | an owner decision on each marked prerequisite and on the O-RDY/O-INS cycle |

## 7. Off-`main` references (§A.42 item 8)

| Reference | Used by | Classification |
| --- | --- | --- |
| MEAS-EXIST record (`meas-exist-914-20261206/`, in this tree from `cd3a28e0`) | section 3, original verdicts | support off `main`: a gap, closed by landing with or after that record |
| MEAS-REC record (`meas-rec-914-20261206/`, in this tree from `26ca2ee1`) | sections 2, 3, 4 | support off `main`: a gap, closed as above |
| MEAS-MOVE record (`meas-move-914-20261207/`, in this tree at `b461ae4e`) | section 4 | support off `main`: a gap, closed as above |
| SPAN-K record (`span-k-914-20261207/`, branch `research/span-k-914-20261207` at `db2ccccda7d73ad3d46b616a66e7e1b94e162b12`; not in this tree) | sections 4.2, 4.3, 4.5 | support off `main` and off this branch: a gap. This record lands only with or after the SPAN-K record, or with every SPAN-K row removed |
| Q-CON record (`4c75c7c9`) | item 1, through MEAS-EXIST | support off `main`: a gap, inherited |
| `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`), `OIBridge` | every kernel statement, through the records | support on `main` |
| #914 comment 7479733543 | authority | provenance; the text applied is quoted here (§A.42 item 7) |
| #914 comments 7464995693, 7465023033, 7465392532 | sections 2, 5 (criterion parts) | support used; the text used is quoted verbatim in section 1 |
| #1147, #1032, #866 and #914 planning text | section 5 marks | support used; the text used is quoted in section 5 |
