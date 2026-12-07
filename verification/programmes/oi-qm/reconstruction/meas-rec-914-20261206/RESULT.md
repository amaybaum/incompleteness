# MEAS-REC (#914): recorded measurement as the capabilities (M1)-(M3)

This is the result of the unit plan in `PLAN.md`, which was posted on #914 as comment 7465371293 and whose plan text is reproduced in that file verbatim (the comment's introductory paragraph and attribution footer omitted).

**Owner approval.** #914 comment 7465377681 (`amaybaum`, 2026-12-06T21:35:21Z), mirrored at #1147 comment 7465378049 and #1794 comment 7465378375. The answer chosen was "Execute (Recommended)". Its option text reads:

> "Run as posted on a research branch, Lean-first; verdicts at w = 1 with w = 0 as diagnostic; the w = 1 question and span table come back to the owner; one independent result review."

**Base.** Branch `research/meas-rec-914-20261206`. It was cut from the MEAS-EXIST head `cd3a28e02748eb059ada3b5fdce31a8524d6843e` (branch `research/meas-exist-914-20261206`). That head's first-parent history contains `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`.

**Goal link (§A.47).** #914, through #866, #1147 and #1794. The owner's Q1 asks whether ordinary physical systems can measure, and what limits follow from embedding. This unit decides:
- which conditions make (M1)-(M3) realizable;
- which of copying, blankness, readiness, longer persistence and reuse a measurement needs;
- which MEAS-EXIST items change under (M1)-(M3).

**No status change.** Statuses change only by owner decision on this result. This unit edits no frozen record, paper, book chapter or posit-ledger entry.

**Review.** One independent non-author result review is outstanding.

## 1. Owner direction on retention (w = 1)

The direction is #914 comment 7465392532 (`amaybaum`, 2026-12-06T21:36:19Z). It answers the question in plan section 13 of whether one step of retention suffices. Quoted in part:

> "My decision is that is sufficient, provided the record is physically accessible during that interval."

> "Furthermore, retention in the same microscopic holder should be treated as a sufficient criterion for this bounded investigation, not a universal requirement. Real physical memory can move information between different components while preserving the record."

> "Do not impose an arbitrary minimum duration merely to exclude a particular transfer mechanism."

> "The retention decision above is conceptual guidance; any amendment to the registered MEAS-REC plan still requires the applicable approval."

**Scope of this record.**
- The plan's definitions are unchanged. M2(w) asks that the same holder hold the record over [s, s + w], and verdicts are stated at w = 1 with w = 0 as a diagnostic.
- Retention in the same holder is a sufficient criterion for this bounded investigation, not a universal requirement.
- A record that moves between components while it is preserved is outside this unit's definitions. It is a candidate follow-on and needs its own approval.
- The w = 1 verdict lines below are computed at the plan's w = 1; the direction does not change them, and they change no item's status. The direction's proviso that the record be physically accessible during the interval is carried only by H-acc's definitional reading of M2(1) (plan section 4); no check evaluates it.

## 2. Definitions (plan section 3, as kernel definitions)

Each definition below is in `lean/MeasRec.lean`, on top of `HoldsRecord φ o P t f := ∃ d, ∀ s ∈ P, d (o (φ^[t] s)) = f s`. That definition lives in `ObsFoundRecord.lean`, record `observer-foundations-1794-20261206`, which is on `main`.

- **M1** (acquisition by interaction):
  - f factors through the target coordinates on P;
  - at time 0, neither the holder `o` nor the complement of the target determines f on P;
  - `HoldsRecord φ o P s f` holds.
- **M2(w)** (retention): `HoldsRecord φ o P t f` holds for every t in [s, s + w], with the same `o`.
- **M3:** f takes two values on P.
- **Measures:** M1 ∧ M2(w) ∧ M3.
- **NoPrior:** the named strengthening of M1, reported separately. Every time-0 fibre of `o` meets every value of f.
- **Span σ:** the largest w for which M2(w) holds from the stated s.

`derived_stats` is a lemma, not a target. The decoded law is the pushforward of every law on P under f.

## 3. Results by target

Layers are kept distinct: **K** is a kernel-checked proof, **X** is exhaustive exact finite computation, and **C** is a conjecture. Each named theorem's `#print axioms` output is a subset of `[propext, Classical.choice, Quot.sound]` (`lean/MeasRec.out`, 30 lines). The file contains no `sorry`, `admit` or `native_decide`.

| Target | Statement established | Names | Layer | Label |
| --- | --- | --- | --- | --- |
| T1 | Setting: additive φ on V × (A × E), target A free, holder in r + VH, environment in e₀ + EH. Then (M1)-(M3) with window w hold for f of the target iff f is nonconstant and constant on the cosets of the join over t in [s, s + w] of the record kernels recKer_t = {a : M_t a ∈ B_t(VH) + N_t(EH)}. Some f meets them iff that join is proper. Special cases: VH = ⊥ is a ready holder, and EH = ⊥ is an arranged environment. | `holds_iff_recKer`, `window_iff`, `T1_measures_iff` (→: `.mp`, ←: `.mpr`), `T1_exists_iff` (→: `.mp`, ←: `.mpr`) | K | proved |
| T2 | Copying is not necessary, and a copy can measure. The clock-triggered `freeAdd` meets (M1)-(M3) with w = 1 and is a copy; in general a copy retained over the window meets M2(w), and meets M1 only when M1's time-0 clauses hold (the pre-correlated control is a retained record that fails them). The plate meets them with w = 1, and the rest records nothing over the window. | `T2_copy_sufficient_not_necessary` | K | proved |
| T3 | For surjective φ with holder, target and environment all free, every (M1)-(M3) measurement of a function of the target is destructive: the rest does not record it at s. | `T3_destructive` (from `no_copy_unready`) | K | proved |
| T4 | Setting: `leap (waveHom 1 L q 1)`, L even, q odd, every site free, and a region T disjoint from T + L/2. Pairs: R = T + L/2 meets (M1)-(M3) at s = qL/2 with w = 0, and no site outside R records f. Current slots: w = 1 on [qL/2, qL/2 + 1]. Previous slots: w = 1 on [qL/2 - 1, qL/2]. As a substratum measurement this reading is conditional on posits (viii), (x), (xiii) and (xvi) of the posit ledger of `papers/Main.md`, with an odd alphabet q; the half-turn fails at q = 2 (`countercontrol_half_turn_q2`). | `T4_pairs`, `T4_cur`, `T4_prev` | K | proved |
| T5, k = 1 | Setting: an additive second-order update `leap F` with every state free, and a single-site holder at h that another site j couples onto (u ↦ F(single j u) h surjective). Then no nonconstant record is held at three consecutive times, so σ ≤ 1. On the native ring with L ≥ 3, the coupling is onto. | `site_three_core`, `site_span_le_one`, `site_not_M2_two`, `ring_coupling_onto`, `ring_site_span_le_one` | K | proved |
| T5, k = 1, sharpness | The bound is attained: the half-turn's current and previous slots have σ = 1 (T4). At L = 4, q = 3 the current slot is held at 6 and 7 but not at 5 or 8; the previous slot at 5 and 6 but not at 4 or 7; and the pair at 6 but not at 5 or 7 (kernel); over the full period 12 the pair is held at 6 only (X, `comp/meas_rec.out`). | `T4_cur`, `T4_prev`, `control_kwire_L4_q3` | K | proved |
| T5, free-state hypothesis | The hypothesis is necessary. With every site other than i and i + L/2 arranged at e, the single site i holds the pair of i + L/2 at every time of [qL/2 - (L/2 - 1), qL/2 + (L/2 - 1)] (L even, q odd, q > 1). Its span is therefore at least L - 2, which exceeds 1 for L ≥ 4. | `window_span_arranged` | K | proved |
| T5, general k | Every span is at most k for L = 3..8 and q ∈ {2, 3, 5}. For q = 3, 5 the maximum is k for L even with k odd, and k - 1 otherwise. The general bound is open. Its strongest proved weakenings are the k = 1 theorem and `no_eternal_record`. | `comp/sigma.out` | X; C beyond the sizes computed | open |

## 4. The σ table (T5; `comp/sigma.py`)

The table gives the span of a k-site holder on `leap (waveHom 1 L q 1)` with every state free.
- Each entry is the minimum..maximum over regions, taken up to rotation, of the largest span of any nonconstant record of the class.
- The classes are: cur (f reads current slots only), prev (previous slots only), both (reads both kinds), and any.
- An entry of -1 means no record at any time.

The method is exact linear algebra over GF(q). Before the table, the script checks it against a brute-force partition computation: 96 checks at (L, q) = (3, 3), (4, 2), (4, 3), (5, 2), for the classes cur, prev and any. All 96 pass.

Maximum span (the `any` class) for q = 3. The entries for q = 5 are identical.

| L \ k | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 3 | 0 | 1 | | | | | |
| 4 | 1 | 1 | 3 | | | | |
| 5 | 0 | 1 | 2 | 3 | | | |
| 6 | 1 | 1 | 3 | 3 | 5 | | |
| 7 | 0 | 1 | 2 | 3 | 4 | 5 | |
| 8 | 1 | 1 | 3 | 3 | 5 | 5 | 7 |

Checks generated from the entries:
- every single-site span is at most 1, as the kernel bound requires;
- every span is at most k;
- the parity pattern above holds at q = 3 and q = 5;
- cur and prev spans are equal in every entry.

At q = 2 the table is irregular. A single site records nothing at any time, and the largest regions record nothing either. This matches the half-turn's failure at q = 2 (`countercontrol_half_turn_q2`). The full table, with minima and the `both` class, is in `comp/sigma.out`.

## 5. Controls (run first; every evaluated outcome passes; "single use" not evaluated, D3)

Kernel controls are in `lean/MeasRec.lean`, decided by `decide` on explicit systems. Computed controls are in `comp/meas_rec.out`, under "controls: all pass".

| Control (plan section 6) | Required outcome | Kernel | Computed |
| --- | --- | --- | --- |
| Plate: a clock of period n = 4 triggers a swap into a blank holder | M1-M3, σ = n - 1, destructive, single use | `control_plate`: Measures at s = 1, w = 3; no record at 5; the rest records nothing at t = 1..4 | span 3, destructive |
| Wire plus holder (shift register into a clock-triggered latch) | passes | `control_wire_latch`: Measures at s = 2, w = 2; no record at 5 | span 2 |
| Bare wire, holder one cell | σ = 0; fails M2(1); passes M2(0) | `control_bare_wire`: no cell holds the input at two consecutive times; Measures at s = 1, w = 0 | span 0 for every cell and s |
| Pre-correlated environment | fails M1 | `control_precorrelated` | fails M1 |
| Native half-turn, single site (K-wire) | σ per slot class | `control_kwire_L4_q3` (section 3) | cur [6, 7], prev [5, 6], pair [6]; linear = explicit |
| Unaffected holder | fails M1 | `control_unaffected` (`VAutonomous`) | fails M1 at every s |
| Holder = target at time 0 | fails M1 | `control_holder_is_target` | fails M1 |
| Built-in statistics | fails M1; K-hard, K-tuned rerun | `control_builtin_stats` | fails M1 at every s; MEAS-EXIST battery C0 (K-hard, K-tuned included) passes |
| Copy route: clock-triggered `freeAdd` | passes | `control_clock_add`: Measures at s = 1, w = 2; no record at 4; a copy | span 2, copy |
| Iterated `freeAdd` alone | σ = 0 | `control_freeAdd_alone` | span 0 at every s |

The plate's "single use" outcome has no formal clause in the plan. It is treated in section 8, D3.

## 6. Verdict lines (`comp/meas_rec.py`)

The lines are generated from the check booleans over "controls: all pass", using the template of plan section 7. The arrangements, decoders and laws are MEAS-EXIST's, imported unchanged. The (a) and (c1)-(c3) booleans are MEAS-EXIST's. All lines are at w = 1.

| Item | Arrangement (sizes) | Verdict at w = 1 | Span |
| --- | --- | --- | --- |
| 1 | Q-CON witnesses: L = 6, P = 2 (case B); L = 8, P = 4 (case B); L = 4, P = 4 (case C); q = 3, 5 | passes M1-M3 (all six) | 1 and 1 (L = 6); 7 and 15 (L = 8); 3 and 7 (L = 4, case C) |
| 2 | half-turn transfer, L = 4, 6, 8; q = 3, 5 | passes M1-M3 | 1 |
| 2 | `copy_cur` at its stated s = qL/2 + 1 | fails M2 | 0 |
| 2 | window (fwd), at s = qL/2 | passes M1-M3 | 2 (L = 4, 6), 4 (L = 8) |
| 2 | `memory_reuse`, first and reuse records, L = 6, 8 | passes M1-M3 | 1 |
| 4, 5, 25 | E2, η and β_c, L = 9-11 | fails M1 (the declared holder determines f at time 0) | 3 (η), 5 (β_c) |
| 6, 12 | E3, η, c = 0 and c = 1, L = 9-11 | passes M1-M3 | 2 (c = 0), 1 (c = 1) |
| 6, 12 | E3, β_c, c = 0 and c = 1 | passes M1-M3 | 8 and 3 (L = 9); at least 10 (L = 10, 11; horizon reached) |
| 8, 9 | E1 configurations whose holder the update prepares within the readiness budget (10 configurations) | passes M1-M3; typicality not tested | - |
| 15 (SC-04) | first record, the E3 η arrangement, L = 9-11 | passes M1-M3; the recorded reuse failure is outside M1-M3 | 1, 2 |

**Diagnostic, w = 0.** Every line is the same except `copy_cur`, which passes M1-M3 with span 0.

**NoPrior** holds for every evaluated arrangement except E2 (items 4, 5, 25), where M1 already fails.

**Comparison with MEAS-EXIST** (its section 1 and section 11, computed, not a status change):
- Under (M1)-(M3) at w = 1, the half-turn, the window and `memory_reuse`'s first record pass. Under (b) they failed as transfers; under (b') they failed on readiness or copy.
- E3 η with c = 1 passes. It failed only R2's two-opportunity persistence.
- Items 4, 5 and 25 still fail, now at M1: the request lies in the declared holder's coordinates at time 0.

The span-summary lines in `comp/meas_rec.out` give, for each arrangement, whether the holder was prepared by the update before s and whether the rest determines f at s (copy).
- Item 1 and E3: prepared and copied.
- The half-turn and the window: neither prepared nor copied, so both are destructive. For the half-turn, on free states, T3 requires this; the window's preparation is arranged, so T3 does not cover it.

## 7. What Lean exposed

1. **Retention on free states is bounded at one step for a single site, and the bound is sharp** (T5, k = 1).
   - Every additive second-order update with an onto-coupled neighbour satisfies σ ≤ 1. On the native ring this covers every L ≥ 3 and every q; as a statement about the substratum it is conditional on posits (viii), (x), (xiii) and (xvi).
   - The native half-turn reaches σ = 1.
   - Within this unit's definitions, therefore, w = 1 is the largest window a single free-state holder on the native ring can meet. Any w ≥ 2 excludes every such record.
   - This is the quantitative content behind plan section 13's question, which the owner's direction (section 1) answers.
2. **The free-state hypothesis cannot be dropped.** An arranged environment lets a single site hold a record over at least L - 2 steps (`window_span_arranged`). Item 1's case C shows spans of 3 and 7 for a single-site holder. The bound is a property of free preparations, not of the update alone.
3. **The onto-coupling hypothesis is used by the proof. Whether it is necessary is not decided.** It is not tested in this record.
4. **T1 needs only additivity.** Readiness (VH = ⊥) and arrangement (EH = ⊥) enter only as subgroups in the record kernel. No blankness or copy clause appears in the characterization.
5. **Plate recurrence.** The plate's record recurs (`control_plate_recurs`: its update has period 8, and the holder records the target again at t = 9). More generally, a record of a bijective update on a finite state space recurs with the update's period (`holds_mod`). A record held once and never again is therefore unavailable to such systems, and "single use" can mean only one record per period.

## 8. Discrepancies and writer readings

Readings W1-W3 were fixed in the header of `comp/meas_rec.py` before the run:
- **W1.** Items 8 and 9 use an E1 arrangement whose holder the update prepares at some 0 < t < s, within the readiness budget.
- **W2.** For SC-04, the first record is the E3 η arrangement. Reuse is outside M1-M3.
- **W3.** The w = 1 window is [s, s + 1] at the item's stated s.

Discrepancies:

- **D1.** Plan T4 says "a single-site f reading both slots is held at s alone".
  - Kernel-checked for the pair of the target site at L = 4, q = 3 (`control_kwire_L4_q3`), and computed for the same case.
  - For general L, `T4_pairs` proves the record at s with w = 0. It does not prove that the record is absent at s ± 1.
  - The σ table's `both` class reaches span 1 at a single site (L = 4, 6, 8). That class contains functionals of the whole initial state, not only of one target site's two slots. The plan's statement concerns the latter.
- **D2.** `copy_cur` fails M2(1) at its stated s = qL/2 + 1 under W3. Its record occupies [qL/2, qL/2 + 1], so it would pass M2(1) from s - 1. Under the w = 0 diagnostic it passes at the stated s.
- **D3.** The plate control's "single use" outcome had no formal clause and was not evaluated before the verdicts.
  - Under the reading "one record per clock period" it holds.
  - Under the reading "one record ever" no bijective finite update meets it (section 7, item 5).
  - The verdicts are printed over the outcomes that were checked: M1-M3, σ = n - 1 and destructive.
  - No (M1)-(M3) clause or item check reads reuse, so the verdicts do not depend on this outcome. Under the reading "one record ever" the required outcome is unattainable for any bijective finite update, so it is ill-posed rather than failed. Under "one record per period" the kernel shows records at t = 1-4, none at 5, and period 8; absence at 6 and 7 is computed only. Which reading the plan's control intends, or whether the control is amended, is for the owner.
- **D4.** MEAS-EXIST item 1 rests on Q-CON's witness arrangements, which are off `main` (section 10).

## 9. Classification (§A.31)

| Finding | Output |
| --- | --- |
| T5 single-site bound σ ≤ 1 on free states, and its sharpness | NEW |
| Free-state hypothesis necessary (`window_span_arranged`, item 1 case C) | NEW |
| T1 window characterization | ELABORATING |
| T2, T3 | CONFIRMING |
| T4 existence (pairs, current and previous slots) | POSITIVE |
| Plate recurrence; "single use" only per period | ELABORATING |

## 10. Open items

- T5 for general k. The general bound σ ≤ k, and the parity pattern of the maximum, are computed for L ≤ 8 only.
- Whether onto coupling is necessary for the k = 1 bound.
- The irregular q = 2 case. The SM §4.1.2 torus statements are not evaluated.
- Spans under restricted preparations in general. Only the window arrangement is kernel-checked.
- The follow-on for records that move between components while preserved (section 1). It needs its own approval.
- The owner's decision on item statuses, on the w = 1 verdict lines and on D3.
- The independent non-author result review.

## 11. Layers

- **K:** every statement in `lean/MeasRec.lean`, checked against `ObsFoundRecord.lean` on `main`.
- **X:** `comp/sigma.out` and `comp/meas_rec.out`, using exact arithmetic over GF(q) and exhaustive enumeration at the stated sizes, each over its own control battery.
- **C:** T5 for general k.

The item verdicts use MEAS-EXIST's arrangements as computed objects. They are not kernel-checked.

## 12. Off-`main` references (§A.42 item 8)

| Reference | Used by | Classification |
| --- | --- | --- |
| `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`, last written at `10e4c12d6c6479ea1211d7cca40dea0fb972a3a6`) | every kernel statement | support on `main`; identical to `main` at `2f8544bb` |
| MEAS-EXIST record and `comp/` (branch `research/meas-exist-914-20261206`, `cd3a28e0`) | item arrangements, battery C0, K-hard, K-tuned | support off `main`: a gap, closed by landing with or after that record |
| Q-CON record (`4c75c7c9`) | item 1 arrangements, through MEAS-EXIST | support off `main`: a gap, inherited |
| #914, #1147, #1794 comments | authority, owner direction | provenance |

## 13. Recipe and digests

**Lean.**
- Toolchain: Lean v4.33.0, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, and `OIBridge` built from `main` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` (`verification/lean-mathlib`).
- Step 1. In that project, compile the dependency to an olean directory `D`, with `--root` set to the directory holding `ObsFoundRecord.lean`: `lake env lean --root=<dir> -o D/ObsFoundRecord.olean <dir>/ObsFoundRecord.lean`.
- Step 2. Run `lean lean/MeasRec.lean` with `LEAN_PATH` set to `D` followed by the project's `LEAN_PATH`.
- Expected result: exit status 0 and stdout equal to `lean/MeasRec.out`.

**Python.** Python 3.13 with numpy 2.x. From `comp/`:
- `python3 sigma.py > sigma.out` (about 20 s).
- `python3 meas_rec.py > meas_rec.out` (about 19 s). It imports `../../meas-exist-914-20261206/comp` unchanged.

Both scripts are deterministic, and a rerun matched the committed outputs byte for byte.

| File | SHA-256 |
| --- | --- |
| `PLAN.md` | `5c57f70ebde6026534a356c9cb6ca2244836ffa25afc41fe8b5155a2313d648b` |
| `lean/MeasRec.lean` | `70c5e0f595aca05978c5c3fb83ba15c5ad15b8688e3ff0f884f22653a17a2d82` |
| `lean/MeasRec.out` | `9feeecfe7aaeb8ebebb43e227d2899f925cdd4ef6c16792c1b3fcb3a6595a6f2` |
| `comp/sigma.py` | `23160139bc2fcfdce4c25175b2605fb9b08422c61c400c2258f01ba272df2ec4` |
| `comp/sigma.out` | `58ea66f0113ad2389480ffdb19c795034b43a87aea862af3d3372dd587365532` |
| `comp/meas_rec.py` | `bf4e6b0871c517de1d9adb42bda9a61f67ec4955d0c5b44df7f3af5492c3479a` |
| `comp/meas_rec.out` | `9cdd0aa9a67f5e56be76cb9fdcec119f5315510c82e457779a5ad5523f5afe5f` |
