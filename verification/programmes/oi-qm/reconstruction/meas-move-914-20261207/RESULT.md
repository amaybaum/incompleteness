# MEAS-MOVE (#914): records preserved while they move between components

This is the result of the unit plan in `PLAN.md`. The plan was posted on #914 as comment 7473624212, and `PLAN.md` reproduces its plan text verbatim.

**Owner approval.** #914 comment 7473985921 (`amaybaum`, 2026-12-07T06:35:03Z). The answer chosen was "Execute (Recommended)". Its option text reads:

> "Run as posted on a research branch from MEAS-REC's head, Lean-first, verdicts at w = 1 with w = 0 separately, one independent result review, no merge, no posit change, no amendment of MEAS-REC."

**Base.** The branch is `research/meas-move-914-20261207`. It was cut from the MEAS-REC head `26ca2ee162ead60560a3444b73a9bce95c42a651` (branch `research/meas-rec-914-20261206`).
- The plan names `579035518e6c3acbc7a3dc7430943379ba2e388a`. The head `26ca2ee1` is a single record-only commit on top of it.
- That commit changes only MEAS-REC's `RESULT.md` (one line added, two removed). `MeasRec.lean` is the same blob at both commits (SHA-256 `70c5e0f5…2a17a2d82`).

**Goal link (§A.47).** #914, with #1147 and #1794. The unit decides two things:
- whether (M1)-(M3) extend to records whose holder changes, without admitting every transmission;
- what "accessible as a record" means in a reversible dynamics.

**No status change.** This unit edits no frozen record, paper, book chapter, posit-ledger entry or MEAS-REC file. Statuses change only by owner decision on this result.

**Review.** One independent non-author result review was made at `3da78b2f`, with verdict ACCEPT WITH FIXES. Its fixes F1–F9 are applied in this commit.

## 1. Definitions (plan section 2, as kernel definitions)

The definitions are stated in `lean/MeasMove.lean`, namespace `MeasMove`. They are built on `HoldsRecord` (`ObsFoundRecord.lean`) and on `M1`, `M2` and `M3` (`MeasRec.lean`).

- `M2T` (D0) is retention along a holder trajectory `o : ℕ → S → V`, at every time of `[s, s + w]`.
- `D1` is D0 along the orbit `orbitHolder τ os s`, that is `os ∘ τ⁻¹^[t - s]`. Here `τ` is in a declared group `G` and commutes with `φ`, and every holder of the orbit lies in a declared class `Reg`.
- `AccessEvent` is the conjunction of three conditions together with `1 ≤ k`:
  - (A1) the reader holds `f` at `a + k`;
  - (A2) the reader does not hold `f` at `a`;
  - (A3) `Screened`: the reader's state at `a + k` is a function of the reader's state and the holder's state at `a`, on the image of the preparation.
- `D2` is D0 together with an access event at some `a` in the window, by a reader from a family `𝔇` fixed before evaluation.
- `MeasT0`, `MeasT1` and `MeasT2` are each (M1) for the holder at `s`, then D0, D1 or D2, then (M3).

No minimum duration is imposed. The window `w = 0` with an access at `a = s` is admitted.

## 2. Results by target

Layers: K is kernel-checked (Lean v4.33.0, with only `propext`, `Classical.choice` and `Quot.sound`, and no `sorry`, `admit` or `native_decide`). X is exhaustive exact computation (`comp/meas_move.py`).

| Target | Result | Kernel witness | Layer |
| --- | --- | --- | --- |
| MM1 (→) | D0 implies M2 for the joint holder `y ↦ (i ↦ o (s + i) y)` over the window. | `MM1_joint` | K |
| MM1 (←) | For a constant trajectory, M2 and D0 are the same proposition. | `MM1_const` (definitional) | K |
| MM1, (M1) | On the bare wire, the joint holder over `[1, 4]` fails (M1) at `s = 1`, while the holder at `1` meets it. | `MM1_joint_not_M1` | K |
| MM2 (both directions) | For `τ` a permutation commuting with `φ`, D0 along the orbit holds iff M2 holds for `os ∘ τ^[s]` under `τ⁻¹ ∘ φ`. | `MM2_relabel` (`.1` and `.2`, via `orbit_relabel`) | K |
| MM2, (M1) | With `τ = φ`, the relabelled holder fails (M1) whenever the original holds `f` at `s`. | `relabel_self_not_M1`, `MM2_bw_not_M1` | K |
| MM3 | For bijective `φ`, a record held at `s` is retained, in the sense of D0, for every `w` along the orbit of `φ`. On the bare wire, D1 holds for every `s` and `w`. | `MM3_orbit`, `bw_D1` | K |
| MM4 (general) | A fresh, screened successor hop is an access event by the next holder. With the next holder in `𝔇`, such a hop turns D0 into D2. | `hop_access`, `D2_of_hop` | K |
| MM4 (bare wire) | With all cells as readers, D2 holds for every `s` and `w`. The proof's access event is by cell `s + 1` at `a = s`; the statement records only `(s + 1) mod 4 ≠ s mod 4`. | `bw_D2` | K |
| MM4 (isolated latch) | D0 holds for every `s` and `w`, and D2 fails with every region disjoint from the latch. | `control_iso_latch` | K |
| MM5 (→) | D2 implies D0, for every reader family. | `MM5_D2_D0` | K |
| MM5 (D0 does not imply D2) | Decoupled carrier with the tap as reader: D0 and D1 hold for every `s` and `w`, and D2 fails for every `s` and `w`. | `control_dl0` | K |
| MM6 (general) | For any additive second-order update `leap F` on a finite site set, with every state free: a region holds site `i`'s initial pair at `t` iff it contains the support of the propagator to `i`. That support is the unique least such region. | `region_holds_iff`, `least_region` | K |
| MM6 (ring) | For even `L`, odd `q > 1` and every `t`, the least region size is `min(2τ + 1, 2(qL/2 − τ) + 1, L)` with `τ = t mod qL/2`. | `MM6_ring`, `MM6_least` | K |
| MM6 (no bounded mover) | For `L/2 ≤ τ ≤ qL/2 − L/2`, only the whole ring holds the pair. | `MM6_whole_ring` | K |
| MM6 instance | `L = 4`, `q = 3`, for every `t`. | `MM6_L4_q3` (a corollary of `MM6_ring`) | K |
| MM6 table | `L ≤ 10` and `q ∈ {3, 5}`, over the full period: the formula, uniqueness of the least region, and its equality with the propagator support. | none (computed) | X |
| MM7 | Every criterion in MM7's class that holds for the fixed cell `0` under the identity dynamics holds for the bare wire's moving cell. D0 lies in the class. | `MM7_no_go`, `M2T_relabelInvariant` | K |
| MM7, outside the class | D2 with the lab-frame reader family (all cells) lies outside the class, and so does (M1). | `D2_not_relabelInvariant`, `M1_not_relabelInvariant` | K |

MM6's two regimes are given by separate lemmas:
- Light cone and antipodal cone: `blockNZ_cone`, `card_cone`, `supp_back` and `half_turn_back`, with the time reversal `ObsFound.iterate_leap_swap`.
- Whole ring: `cnt_mid` and `supp_char`.

Periodicity in `t` with period `qL/2` is `supp_period`, from the half-turn translation by `L/2`.

## 3. Controls (plan section 4; every row passes)

Each row is evaluated twice: by a kernel proof and by an exhaustive computation over every `s ≤ 8` and `w ≤ 3`, with the stated times taken from W2. The controls table of `comp/meas_move.out` prints "controls: all pass (19/19)".

| Control | Must show | Kernel | Computed |
| --- | --- | --- | --- |
| Delay line, tap decoupled | D0 and D1 pass for every `w`; D2 fails. | `control_dl0` (every `s` and `w`) | pass |
| Delay line, `𝔇 = {tap}` | D2 passes exactly at tap-phase times (W1). | `dlT_tap_completion`: the completion times are `t ≡ 0 (mod 4)` with `t ≥ 4`. `control_dlT` gives `MeasT2` at `s = 1`, `w ≤ 1`. | pass; completion times `[4, 8, 12, 16]`; access start times every `a ≤ 12` except `4, 8, 12` (any `k`), and `3, 7, 11` with `k = 1` |
| `wireLatch`, `𝔇 = {latch}` | D2 passes at the latch time, and (A3) holds. | `control_wire_latch_D2`: `a = 1`, `k = 1`; the latch already holds at `2..4`. | pass; start times `[0, 1]` |
| Isolated latch, readers disjoint from it (W4) | D0 passes for every `w`; D2 fails. | `control_iso_latch` | pass |
| `plate`, `𝔇 = {plate cell}` | D2 passes at the trigger time. | `control_plate_D2` (`a = 0`) | pass |
| `clockAdd`, `𝔇 = {holder cell}` | D2 passes at the trigger time. | `control_clock_add_D2` (`a = 0`) | pass |
| `preCorr` | (M1) fails for every `s`, so `MeasT2` fails. | `control_precorrelated_T2` (every trajectory and every `𝔇`) | pass |
| Screening: target `(b, c)`, holder copies `b`, reader copies `(b, c)` | (A3) fails; a reader copying `b` alone passes. | `control_screening` | pass |
| `bareWire`, all cells as readers (W6) | D2 passes. | `bw_D2` | pass |

For the screening control, the reader copying `(b, c)` meets (A1) and (A2) at `a = 0` for every `k ≥ 1` and fails (A3) there. It already holds `f` at `a = 1`, so D2 fails with it.

## 4. Verdict lines (`comp/meas_move.py`)

The script evaluates the definitions independently of the kernel proofs. It reads `lean/MeasMove.out` for which named theorems the kernel reports with admissible axioms. It prints the following lines.

`MeasT` lines, at the stated `s` (W2):

```
  w = 1  bareWire, moving cell (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 passes
  w = 0  bareWire, moving cell (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 passes
  w = 1  delay line, tap decoupled (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 fails
  w = 0  delay line, tap decoupled (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 fails
  w = 1  delay line, tap copies cell 3 (s = 1): MeasT_0 passes; MeasT_1 fails; MeasT_2 passes
  w = 0  delay line, tap copies cell 3 (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 passes
  w = 1  wireLatch, wire then latch (s = 1): MeasT_0 passes; MeasT_1 fails; MeasT_2 passes
  w = 0  wireLatch, wire then latch (s = 1): MeasT_0 passes; MeasT_1 passes; MeasT_2 passes
```

Labels, printed over "controls: all pass":

```
D2 with the designated tap separates delay line from decoupled carrier: w = 1 True; w = 0 True

controls: all pass
MOVE-REDUCES: A moving record satisfies M2 for the joint holder over its window, and an orbit of a declared symmetry is same-holder retention for the relabelled dynamics.
ACCESS-NEEDS-INTERFACE: D2 separates the delay line from the decoupled carrier for a reader family fixed before evaluation, and does not with unrestricted region readers on the bare wire.
RING-CONE: the formula k(t) = min(2 tau + 1, 2(qL/2 - tau) + 1, L) is kernel-proved for all even L and odd q > 1; the computed table (L <= 10, q in {3, 5}) agrees.
FRAME-NEEDED: No criterion in MM7's class separates the bare wire from same-holder retention under the identity dynamics.
```

NO-SEPARATION is not printed: at `s = 1` (W2), at both `w = 1` and `w = 0`, D2 with the designated tap separates the delay line from the decoupled carrier. At `w = 0` the separation depends on `s`: it fails at `s = 4, 8, 12` (computed for `s ≤ 12`), where (A2) fails because the tap holds the record at `a = s`. RING-CONE-FAILS is not printed.

## 5. What Lean exposed

1. **Moving records reduce to fixed-holder retention.** Two routes give this (MM1, MM2):
   - The joint holder over a window carries every D0 record as an M2 record.
   - An orbit of a commuting symmetry is same-holder retention for the relabelled dynamics.

   The relabelling with `τ = φ` loses (M1) whenever the original holder holds `f` at `s` (`relabel_self_not_M1`). The joint holder can lose it: on the bare wire over `[1, 4]` it contains cell `0`, which holds the target's state at time `0` (`MM1_joint_not_M1`); over `[1, 1 + w]` with `w ≤ 2` it meets (M1) (computed). The moving description is therefore not redundant in general once (M1) is required.
2. **D0 and D1 alone admit every transmission.** For bijective `φ`, every record held once is held for every window along the orbit of `φ` itself (`MM3_orbit`). This holds even where `no_eternal_record` bars every fixed holder. D1's restriction to a declared group and region class is what separates it from D0, and that restriction carries no access content.
3. **Accessibility is relative to an interface.** With an unrestricted region reader family, every fresh, screened hop of a lossless wire is an access event (`hop_access`, `D2_of_hop`, `bw_D2`). D2 then separates nothing on the bare wire. With a reader family fixed per system before evaluation, D2 separates the delay line from the decoupled carrier at `s = 1`, `w ≤ 1` (`control_dl0`, `control_dlT`). By computation over `s ≤ 12` and `w ≤ 3`, it separates them at every `w` from `1` to `3`; at `w = 0` it does not at `s = 4, 8, 12`, where the tap already holds the record at `a = s` and D2 fails on both systems. The distinction the owner draws is thus captured relative to a declared reader family, not from the dynamics alone. This is the outcome named in plan section 10.
4. **A frame-free criterion cannot draw it.** Every criterion invariant under MM2's relabelling that holds for a fixed cell under the identity dynamics holds for the bare wire's moving cell (`MM7_no_go`); the converse is the class's defining equivalence and is not stated as a separate theorem. (M1) and a lab-frame reader family break that invariance (`M1_not_relabelInvariant`, `D2_not_relabelInvariant`). Any criterion that separates a moving record from same-holder retention is therefore not invariant under MM2's relabelling; (M1), through its fixed target/environment split, and a lab-fixed reader family are two such criteria.
5. **On the native ring, the record does not move in a bounded holder.** For every additive second-order update, the least region holding a site's initial pair is the support of the propagator, and it is unique (`least_region`). On the ring this support is the light-cone interval of radius `τ`, then the whole ring, then the interval of radius `qL/2 − τ` about the antipodal site (`MM6_ring`). Between `L/2` and `qL/2 − L/2` steps, only the whole ring holds the pair (`MM6_whole_ring`). The record spreads and refocuses rather than travelling as a bounded moving holder.
6. **A readout coupling breaks D1's declared symmetry.** This is computed, not kernel-checked. For the tapped delay line and for `wireLatch`, `MeasT1` fails at `w = 1` and passes at `w = 0`.
   - The tap reads one fixed cell, so no nontrivial wire translation commutes with the tapped dynamics.
   - For `wireLatch` the declared group is trivial (W3).
   - The identity alone retains no moving record for a step.

   On these two systems D1 fails at `w = 1` because the declared group contains no nontrivial translation commuting with the dynamics.

## 6. Classification (§A.31)

The productivity test is met: the unit yields facts stronger than restating the definitions, and they constrain the definition of accessible records.

- **ELABORATING.** Item 3 and item 4: accessibility relative to a declared interface, and the relabelling no-go. Plan section 10 named this outcome in advance; the unit establishes it in the kernel for the stated systems and class.
- **NEW.** Item 5: the least holding region is the propagator support for any additive second-order update, and the ring has no bounded moving holder.
- **POSITIVE.** Item 1: moving records reduce to M2 for the joint holder, with the (M1) caveat.
- **CONFIRMING.** Item 2: MM3, as the plan expected.
- **ELABORATING.** Item 6: computed only.

Assumption-watch marker, carried from plan section 7: D0's time-indexed trajectory and decoder are an unaccounted clock. Items 3 and 4 show that they become physical only through a declared group or reader family.

## 7. Open items

- Whether a reader family can be defined from `φ` alone without a minimum-duration exclusion (plan section 10). Any candidate is a new question, to be separately preregistered.
- MM6 for `q = 2`, for odd `L` and for other lattices. `region_holds_iff` and `least_region` apply to any additive update. The closed form is proved only for the ring with even `L` and odd `q > 1`.
- Item 6 of section 5 at kernel level (`MeasT1` at `w = 1` for the tapped delay line and `wireLatch`).
- The bearing of items 3 to 5 on the status of any #914, #1147 or #1794 item goes to the owner.

## 8. Discrepancies and writer readings

1. **Base.** The branch was cut from `26ca2ee1`, not from `579035518`, which the plan names. The difference is one record-only commit, and `MeasRec.lean` is unchanged (see Base).
2. **Checker defect in the first computed run.** In the first run of `comp/meas_move.py`, the W6 row of the bare-wire control reported FAIL.
   - The checker compared the reader cell with the holder at `s`. W6 requires comparing it with the holder at the access time `a`.
   - The defect was in the checker's implementation. The control's requirement and the decision rule were not changed.
   - The corrected line is `disj = all(ev is not None and ev[0] != f"cell {ev[1] % 4}" for ok, ev in res)`.
   - The first run's script and output are kept outside the repository as provenance: SHA-256 `1d819e6b879ee37afc7dd2f11324c7f1e56482a6955d079424e96019ec1d9b7f` (script) and `3e107f623057dc8c827f9bf8519a3a9e7992af6cc10240d3d5c02ef9d827f786` (output).
   - No verdict line was printed over that run, because it did not reach "controls: all pass".
3. **MM6 order (plan section 6).** The plan asks for the `L = 4`, `q = 3` instance in Lean before the general case. `decide`, and `decide +kernel`, did not reduce on the support-cardinality statement. The instance `MM6_L4_q3` was obtained after the general theorem, as a corollary of it. It is reported as an instance.
4. **Control method (plan section 4).** The plan names "`decide` per time, `holds_mod` for all-`w` rows, a pairs lemma for (A3) proved first".
   - The per-time rows use `holdsRecord_iff_pairs` with `decide`.
   - The all-`w` rows are proved for every `s` and `w` from iterate lemmas, not with `holds_mod`.
   - (A3) is proved by exhibiting the screening function. No separate pairs lemma for (A3) was written.
   - The controls and their requirements are as preregistered.
5. **MM1 (←).** The plan states an implication. The kernel proves the two propositions identical (`Iff.rfl`).
6. **Writer readings**, fixed in `comp/meas_move.py` before its first run:
   - W1: "D2 passes exactly at tap-phase times" is read as the completion times `a + k` of the tap's access events. These are exactly `t ≡ 0 (mod 4)` with `t ≥ 4`. Access start times are recorded in `comp/meas_move.out`.
   - W2: the stated times are `s = 1` for the wire systems and `wireLatch`, and `s = 0` for `plate`, `clockAdd` and the screening system.
   - W3: the declared groups are the wire's cyclic translations for the bare wire and both delay lines, and the trivial group otherwise. Declared regions are single cells.
   - W4: "all regions disjoint from" the isolated latch are the empty region and `{c}`, as masked readers.
   - W5: the `wireLatch` holder trajectory is wire cell `0` at `t = 0`, wire cell `1` at `t = 1`, and the latch from `t = 2`.
   - W6: on the bare wire the reader family is every single cell, and the access found must use a cell other than the holder at `a`.
7. **RING-CONE scope (plan section 5).** The plan states the formula for every even `L` and odd `q`. At `q = 1` every site value is `0`, the propagator support and the least holding region are empty, and the formula, which is at least `1`, fails at `(L, q, t) = (2, 1, 0)`; no record exists there ((M3) fails). The kernel theorem and the printed label are stated for odd `q > 1`, and the label differs from the plan's template only by that bound.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Used by | Classification |
| --- | --- | --- |
| `MeasRec.lean` (MEAS-REC record, branch `research/meas-rec-914-20261206` at `26ca2ee1`; same blob at `579035518`) | every kernel statement (`M1`, `M2`, `M3`, the reused systems, `holdsRecord_iff_pairs`, `control_bare_wire`, `control_wire_latch`, `ringφ`) | support off `main`: a gap, closed by landing no earlier than MEAS-REC |
| `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`) | every kernel statement | support on `main`: identical to `main` at `2f8544bb` (SHA-256 `0589b060…ec187fe9`) |
| `OIBridge` modules (`verification/lean-mathlib`) | `leap`, `waveHom`, through `ObsFoundRecord` and `MeasRec` | support on `main`: all 82 sources built are identical to `main` at `2f8544bb` |
| First computed run (session scratchpad) | no claim | provenance |
| #914 comments 7473624212 and 7473985921 | plan text, authority | provenance |
| O-RET `DESIGN-PULSE.md` (plan section 7) | no claim | provenance |

## 10. Recipe and digests

**Lean.**
- Toolchain: Lean v4.33.0 and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. `OIBridge` is built from `main` at `2f8544bbd283031068d58b85402967915ad7ea9e` (`verification/lean-mathlib`).
- Step 1. Build `ObsFoundRecord.olean` into a directory `D`, as in MEAS-REC's recipe.
- Step 2. With `LEAN_PATH` set to `D` followed by the project's `LEAN_PATH`, compile `MeasRec.olean` into a directory `D2`:

  ```
  lean --root=<MEAS-REC lean dir> -o D2/MeasRec.olean MeasRec.lean
  ```

  Its stdout equals MEAS-REC's `lean/MeasRec.out`.
- Step 3. Run `lean lean/MeasMove.lean` with `LEAN_PATH` set to `D2`, then `D`, then the project's `LEAN_PATH`.
- Expected result: exit status 0, with stdout equal to `lean/MeasMove.out`. That file has 75 `#print axioms` lines, each listing a subset of `propext`, `Classical.choice` and `Quot.sound`. The run takes about 30 s.

**Python.** Python 3.13, standard library only. From `comp/`, run:

```
python3 -I meas_move.py > meas_move.out
```

It takes about 15 s and reads `../lean/MeasMove.out`. After the label lines it prints the `(s, w)` D2-separation table for `s ≤ 12`, `w ≤ 3` and the joint-holder (M1) check over `[1, 1 + w]`, `w ≤ 3`, which sections 4 and 5 cite.

Both runs are deterministic. A rerun of each matched the committed output byte for byte.

| File | SHA-256 |
| --- | --- |
| `PLAN.md` | `1256fb946c1a788c3af4802a36ade4c6353de4417eec92b550d69a5debc2dbf3` |
| `lean/MeasMove.lean` | `41734e7ccc6253688b214237bbb610bd3bd2893fc9e8922d08cae572fc5f622b` |
| `lean/MeasMove.out` | `7c41eee57d1ef47d660c6f43ce3e0b1ea54b007164ff90505d641b8660f40e4b` |
| `comp/meas_move.py` | `18f116bbe43b64e67678bfd91cea4ae7e50ca33334e2020893298a87a1cc418e` |
| `comp/meas_move.out` | `6f33ce09edd9a116577ae0ba62678a30f3fd78d938a1864cd22d14c2046bfdff` |
