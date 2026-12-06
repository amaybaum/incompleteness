# OI-OBS-FOUND R3: Lean stage (plan)

**Standing.** Draft, awaiting independent review. A bounded plan for the kernel stage of R3
(RESULT.md section 14 of this directory). It authorizes nothing (§A.45 rule 3), adopts no premise,
changes no manuscript, ledger or status surface, and fixes no expected outcome. PLAN.md and
RESULT.md are not changed by it. No proof work starts before independent acceptance of this plan.

**Authorization.** Owner decision (`amaybaum`, 2026-12-06, about 10:50Z), recorded at #914 comment
7456204567 (2026-12-06T10:54:44Z), item 3, verbatim: "The general mathematical preparation
criterion. The ring half-turn construction. The impossibility result for even alphabets. The
characterization of preparation on rings. The substantive recording and observer-capability
results from the accepted revision." and "Reuse existing Q1 mathematics wherever possible.
Formalize supporting lemmas and controls only as needed. Keep all native physical interpretations
conditional and preserve H-prep and every other premise status." Item 5: "Apply
minimum-sufficient verification throughout."

**Goal link (§A.47).** H-prep and OF-4 (#1794). The stage decides, for each statement of §3,
whether the paper proof of section 14 survives kernel checking as registered, so that the R3
answer to the section 13 question (whether Q1's no-go is a property of `waveRule d L 2 1` or of
second-order reversible updates in general) rests on kernel theorems or is corrected. It does not
decide R1 or R2.

**Accountable Issue.** #1794. Guiding draft pull request #1800.

**Drafting snapshot `D`.** Branch `research/obsfound-r3-1794-20261206` at
`290e5a1362364b941c8ed21d6ea3831a564694f6` (the accepted section 14). `lean/ObsFoundRecord.lean` there is blob `c2c912cc`,
identical to the file on `main` at `a9aa5ae3408c2ebd3c4e33a4457b15e654d92a2a`; the line numbers of
§2 are at that commit, and every name was checked to exist there.

***

## 1. Scope, and what is not claimed

- **Object.** Kernel statements about `leap`, `waveHom d L q 1` and additive `F`, with alphabet
  `ZMod q` (or any additive group for §3.1). Read as statements about OI's substratum, the
  `waveHom` results are conditional on ledger items (xiii), (viii) and (x), as in RESULT 14.9.
  No physical applicability beyond the native model is claimed.
- **Ensembles.** Every statement quantifies over all initial values of the free sites
  (unrestricted initial configurations), with the sites it names fixed at arbitrary values, as in
  Q1. Nothing is stated for restricted or correlated ensembles; R1 and R2 stay pending.
- **The five distinctions (14.2).**
  - D1 and D3 (G and T) are not registered (§4).
  - Every statement is in the setting of D2: a fixed environment.
  - D4: slice statements (`wave_noslice_even`, `ring_slice_iff`) and region statements
    (`ring_region_prep`, `ring_site_prep`) are kept apart, and no observable statement is
    registered.
  - D5: each positive statement names the sites it fixes. Only `ring_half_turn_swap` fixes none.
    No statement asserts readiness produced without initially supplied resources.
- **Premises.** H-prep and every other premise keep their statuses; no posit change is proposed.
- **Placement.** One new section `R3`, inserted before `end ObsFound` in
  `lean/ObsFoundRecord.lean`, with its `#print axioms` lines appended at the end of the file. No
  existing declaration changes. No move into the shared library.

## 2. Groundwork reused (at `a9aa5ae3`)

`lean/ObsFoundRecord.lean` of this directory, namespace `ObsFound`:
- `HoldsRecord` (78), `eq_of_not_reads` (954), `leapHom` (1208), `splitDyn` (1252),
  `splitDyn_iterate` (1257), `waveHom` (1301), `linB` (1479), `lin_region` (1486),
  `lin_prep` (1495), `lin_prep_native` (1542), `leap_prev_succ` (1658), `curR` (1663),
  `lin_prep_proj_native` (1667), `lin_prep_native_one` (1701), `lin_copy_free_holder` (1912),
  `no_copy_unready` (1993);
- `diag_pow_char2_ring` (2277), `site_return_char2_ring` (2285), `wave_site_return` (2338),
  `wave_noslice` (2344), `wave_site_free_no_record` (2368).

`verification/lean-mathlib/OIBridge/`: `SecondOrderCircuit.leap` (line 67),
`SubstratumInterfaceAudit.waveF` (160) and `waveRule` (164). Mathlib (tag `v4.33.0`, `db584cd6`):
`Polynomial.Chebyshev.S` (`Mathlib/RingTheory/Polynomial/Chebyshev.lean`, line 632), with
`S_add_two`, `S_neg_one`, `S_neg_two`. `S ℤ n` is the paper's `U_n` (`U_{−1} = 0`, `U_0 = 1`,
`U_{n+1} = A U_n − U_{n−1}`), evaluated at `F` by `aeval` in the ring `AddMonoid.End (ι → Q)`. It
replaces the `chebU` and `chebU'` of the 14.10 sketch, so no new definition is introduced.

## 3. Registered statements

Fixed before any proof. They are inserted verbatim, each followed by its proof, after
`open OIBridge.SecondOrderCircuit (leap curOf prevOf)`, `open Polynomial (aeval)` and
`open Polynomial.Chebyshev (S)`. Priority order is the owner's.

```lean
open OIBridge.SecondOrderCircuit (leap curOf prevOf)
open Polynomial (aeval)
open Polynomial.Chebyshev (S)

theorem leap_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q] (F : AddMonoid.End (ι → Q))
    (t : ℕ) (x : ι → Q × Q) (i : ι) :
    (leap ⇑F)^[t] x i =
      (aeval F (S ℤ ((t : ℤ) - 1)) (curOf x) i - aeval F (S ℤ ((t : ℤ) - 2)) (prevOf x) i,
       aeval F (S ℤ (t : ℤ)) (curOf x) i - aeval F (S ℤ ((t : ℤ) - 1)) (prevOf x) i) :=

theorem slice_prep_iff_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]
    (F : AddMonoid.End (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => ((leap ⇑F)^[t] x i).2) = y) ↔
      ∀ i ∈ R, ∀ j ∈ R, ∀ a : Q,
        aeval F (S ℤ (t : ℤ)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 1)) (Pi.single j a) i = 0 :=

theorem region_prep_iff_cheb {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]
    (F : AddMonoid.End (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => (leap ⇑F)^[t] x i) = y) ↔
      ∀ i ∈ R, ∀ j ∈ R, ∀ a : Q,
        aeval F (S ℤ (t : ℤ)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 1)) (Pi.single j a) i = 0 ∧
          aeval F (S ℤ ((t : ℤ) - 2)) (Pi.single j a) i = 0 :=

theorem cheb_add_inv {K : Type*} [Ring K] (s : Kˣ) (n : ℕ) :
    aeval ((s : K) + ((s⁻¹ : Kˣ) : K)) (S ℤ (n : ℤ)) =
      ∑ k ∈ Finset.range (n + 1), ((s ^ ((n : ℤ) - 2 * (k : ℤ)) : Kˣ) : K) :=

theorem ring_half_turn (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : Fin 1 → ZMod L) :
    (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x i = x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) :=

theorem ring_region_prep (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (R : Finset (Fin 1 → ZMod L))
    (hR : Disjoint R (R.image (· + fun _ => ((L / 2 : ℕ) : ZMod L)))) :
    linB (splitDyn (waveHom 1 L q 1) R ∅ (Finset.disjoint_empty_right R)) (q * L / 2) = 0 :=

theorem ring_site_prep (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (i : Fin 1 → ZMod L) :
    linB (splitDyn (waveHom 1 L q 1) {i} ∅ (Finset.disjoint_empty_right _)) (q * L / 2) = 0 :=

theorem wave_noslice_even (d L q : ℕ) [NeZero L] (hq : Even q)
    (R : Finset (Fin d → ZMod L)) (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod q)).comp
      (linB (splitDyn (waveHom d L q 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 :=

theorem ring_slice_iff (L q : ℕ) [NeZero L] (hq : 2 ≤ q) :
    (∃ (R : Finset (Fin 1 → ZMod L)) (_ : R.Nonempty) (t : ℕ),
        (curR R (Q := ZMod q)).comp
          (linB (splitDyn (waveHom 1 L q 1) R ∅ (Finset.disjoint_empty_right R)) t) = 0) ↔
      Even L ∧ Odd q :=

theorem ring_half_turn_swap (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (R : Finset (Fin 1 → ZMod L)) :
    HoldsRecord (leap ⇑(waveHom 1 L q 1))
        (fun (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : R) => x i) Set.univ (q * L / 2)
        (fun (x : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i : R) =>
          x ((i : Fin 1 → ZMod L) + fun _ => ((L / 2 : ℕ) : ZMod L))) ∧
      ∀ x x' : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        (∀ k, k ∉ R.image (· + fun _ => ((L / 2 : ℕ) : ZMod L)) → x k = x' k) →
        ∀ k, k ∉ R →
          (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x k = (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x' k :=

theorem ring_copy_cur (L q : ℕ) [NeZero L] (hL : Even L) (hL4 : 4 ≤ L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (p : ZMod q) :
    (∃ dec : ZMod q × ZMod q → ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x i) =
          (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2) ∧
      (∃ dec' : ({k : Fin 1 → ZMod L // k ≠ i} → ZMod q × ZMod q) → ZMod q,
        ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
          (x (i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L))).1 = p →
          dec' (fun k => (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x k) =
            (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2) :=

theorem ring_copy_cur_only (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (x x' : (Fin 1 → ZMod L) → ZMod q × ZMod q)
    (hx : ∀ k, k ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x k = x' k)
    (hc : (x (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2 = (x' (i + fun _ => ((L / 2 : ℕ) : ZMod L))).2)
    (k : Fin 1 → ZMod L) (hk : k ≠ i) :
    (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x k =
      (leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x' k :=

theorem torus_copy_three (d L q : ℕ) [NeZero L] (hL : 5 ≤ L) (hq : q ∣ 2 * d - 1)
    (i : Fin d → ZMod L) (k : Fin d) (e : (Fin d → ZMod L) → ZMod q × ZMod q) :
    (∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin d → ZMod L) → ZMod q × ZMod q,
        (∀ m, m ≠ i → m ≠ i + Pi.single k 1 → x m = e m) →
        dec ((leap ⇑(waveHom d L q 1))^[3] x i) = x (i + Pi.single k 1)) ∧
      (∃ dec' : ({m : Fin d → ZMod L // m ≠ i} → ZMod q × ZMod q) → ZMod q × ZMod q,
        ∀ x : (Fin d → ZMod L) → ZMod q × ZMod q,
          (∀ m, m ≠ i → m ≠ i + Pi.single k 1 → x m = e m) →
          dec' (fun m => (leap ⇑(waveHom d L q 1))^[3] x m) = x (i + Pi.single k 1)) :=
```

Notes on hypotheses.
- **1 (criterion P, Lemma C, Lemma D).** Any additive group `Q`, any additive `F`, any index type,
  every `t ≥ 0` (at `t = 0` both sides say `R` is empty or `Q` trivial). Lemma D holds in any
  ring, commutative or not, since every term is a power of `s`. These are the strongest forms the
  paper proofs reach.
- **2 (`ring_half_turn`, `ring_region_prep`, `ring_site_prep`).** `L` even and `q` odd; `L = 2` is
  included (there `A = 2S`, as 14.4 notes). `ring_site_prep` is R3-1 (b).
- **3 (`wave_noslice_even`).** `q` even, every `d` and `L`. `q = 0` (`ZMod 0 = ℤ`) is admitted
  because the ring map to `ZMod 2` exists there too; it is not read as an alphabet.
- **4 (`ring_slice_iff`).** `q ≥ 2`, every `L ≥ 1`; (c) ⇒ (a) is `ring_site_prep`.
- **5a (`ring_half_turn_swap`).** Every site free. The reading as a measurement of a disjoint
  target uses `R ∩ (R + L/2) = ∅`, which the statement does not need.
- **5b (`ring_copy_cur`, `ring_copy_cur_only`).** `L` even and at least 4, `q` odd. Holder `{i}`,
  `j = i + L/2`. Only `p_{j+1}` is fixed, and every other value is free. The second statement is
  the record's "the copies are exactly the functions of `c_j`".
- **5c (`torus_copy_three`).** `q ∣ 2d − 1` (with `d ≥ 1` from `k : Fin d`, so `q` is odd),
  `L ≥ 5`, every site other than `i` and `j = i + e_k` fixed at `e`. The full pair is copied.
- **6 (characteristic-2 odd degree).** Not registered: no proof of §3 uses R3-6.

## 4. Not registered

- **Computation-only statements of the record.** The minimality of resource sets, the dimension-2
  copies of Case A at `t_0 ± s`, and Case B at `L = 4` (14.9). They are not Lean targets, and
  CC-copy (§5) is a single-instance control, not a minimality theorem.
- **Elementary or immediate.** G, T and R3-9 (none consumed), R3-5 and the `t = 4` criterion
  (walk counts), R3-7, R3-8, Rec-0 (`rec_of_linB_zero` of the sketch; immediate from `lin_region`).
- **Outside the selected rule.** R3-6 and Case C (outside (x)); R3-10 and Case D (not the
  selected rule).
- **Case A (L4) and (L5).** (L4) is NEW at corpus scope and not in this stage's statement list;
  its proof needs the backward cone through `M^{−1} = J M J` and Lemma E at `n < L`. It enters
  only by an amendment accepted before its work starts.

## 5. Controls and countercontrols

Proved by evaluation (`decide`, without `native_decide`) or by the cited declaration; none uses a
registered statement's proof. `control_noslice_even_two` is a typing check only.

```lean
theorem control_cheb_index {K : Type*} [Ring K] (a : K) :
    aeval a (S ℤ (-1)) = 0 ∧ aeval a (S ℤ 0) = 1 ∧ aeval a (S ℤ 1) = a ∧
      aeval a (S ℤ 2) = a ^ 2 - 1 ∧ aeval a (S ℤ 3) = a ^ 3 - 2 * a :=

theorem control_half_turn_L4_q3 (j : Fin 1 → ZMod 4) (a b : ZMod 3) :
    (leap ⇑(waveHom 1 4 3 1))^[6] (Pi.single j (a, b)) =
      fun i => (Pi.single j (a, b) : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) (i + fun _ => 2) :=

theorem countercontrol_half_turn_q2 :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 2 1))^[4] x i = x (i + fun _ => 2) :=

theorem countercontrol_half_turn_shift :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 3 1))^[6] x i = x i :=

theorem control_q2_L4_noslice (t : ℕ) :
    (curR ({0} : Finset (Fin 1 → ZMod 4)) (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom 1 4 2 1) {0} ∅ (Finset.disjoint_empty_right _)) t) ≠ 0 :=

theorem control_noslice_even_two (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L))
    (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 :=
  wave_noslice_even d L 2 even_two R hR t

theorem countercontrol_copy_unfixed :
    ∃ x x' : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3, (x 2).2 ≠ (x' 2).2 ∧
      ∀ k, k ≠ 0 → (leap ⇑(waveHom 1 4 3 1))^[7] x k = (leap ⇑(waveHom 1 4 3 1))^[7] x' k :=

theorem countercontrol_torus_div :
    ∃ x x' : (Fin 2 → ZMod 5) → ZMod 5 × ZMod 5, (∀ m, m ≠ 0 → x m = 0 ∧ x' m = 0) ∧
      (leap ⇑(waveHom 2 5 5 1))^[3] x 0 ≠ (leap ⇑(waveHom 2 5 5 1))^[3] x' 0 :=
```

| Control | Covers | Checks |
| --- | --- | --- |
| C-idx | 1 | the index convention against the paper's `U_1 = A`, `U_2 = A² − 1`, `U_3 = A³ − 2A` |
| K-inst | 2, 4, 5a, 5b | the half-turn at `L = 4`, `q = 3`, on every single-site configuration, independently of the general proof |
| CC-even | 2, 4 | `q = 2` does not half-turn: `Odd q` cannot be dropped |
| CC-shift | 2 | mutation: the shift is not 0 |
| K-q2 | 3, 4 | `q = 2` never prepares, by evaluation at `L = 4` (period 4) |
| C-fid-even | 3 | the `q = 2` instance is Q1's `wave_noslice` |
| CC-copy | 5b | mutation of fidelity: without the fixed `p_{j+1}` the copy fails at `L = 4`, `q = 3` |
| CC-div | 5c | `q ∤ 2d − 1` at `(2, 5, 5)`: the holder's own pair enters, so the divisibility hypothesis is used |
| K-AX | all | `#print axioms` on every new declaration |

The witnesses of CC-copy and CC-div are found by evaluation and written into the proof as explicit
configurations.

## 6. Decision rule, labels and productivity

**Labels, per registered statement.** Generated from kernel outcomes, only over green controls
that cover it. A failed or vacuous control voids the labels it covers.
- **PROVED:** the statement is in the file verbatim, the recipe of §9 exits 0, there is no
  `sorry`, `admit` or `native_decide`, and its axiom line is a subset of `propext`,
  `Classical.choice`, `Quot.sound`.
- **REFUTED:** the kernel proves the negation of the statement or of an instance of it. The
  paper statement in RESULT section 14 is then corrected in place (§A.27), with §A.25
  propagation, and the statements that use it are labelled OPEN.
- **OPEN:** neither, within the budget; the failed step is named.

A statement is never weakened during proof. A variant with another hypothesis is reported
separately, and only by an amendment of this plan accepted by independent review before its
proof starts.

**Productivity test (§A.31), fixed now.** The stage is a gem iff a registered statement is
REFUTED, or a proof shows that a hypothesis absent from section 14's statement is needed (a
hidden assumption). Either would be NEW. A kernel proof of a statement as registered moves its
evidence layer from paper derivation to kernel-checked proof and leaves its class unchanged. It is
CONFIRMING of the paper proof. Labels move no correctness band (§A.23: consistency axis only).

| Statement | Class in the record (14.9) | Expected output of this stage |
| --- | --- | --- |
| `leap_cheb`, `slice_prep_iff_cheb`, `region_prep_iff_cheb`, `cheb_add_inv` | ELABORATING | CONFIRMING |
| `ring_half_turn`, `ring_region_prep`, `ring_site_prep` | NEW at corpus scope (R3-2, R3-3) | CONFIRMING |
| `wave_noslice_even` | ELABORATING (R3-4) | CONFIRMING |
| `ring_slice_iff` | NEW at corpus scope (R3-1) | CONFIRMING |
| `ring_half_turn_swap` | ELABORATING (Case A (L1), (L2)) | CONFIRMING |
| `ring_copy_cur`, `ring_copy_cur_only` | NEW at corpus scope (Case A (L3)) | CONFIRMING |
| `torus_copy_three` | ELABORATING (Case B (L3)) | CONFIRMING |

"Expected" states the class an outcome would take, not a predicted outcome.

## 7. Budget and stops

- **Budget.** At most two writer sessions, one designated writer, at most one helper agent, within
  §A.40. Session 1: §3 items 1 to 4 with their controls. Session 2: item 5 with its controls. No
  CI dispatch beyond the automatic runs on #1800.
- **Order and dependencies.** Lemma C and Lemma D before `ring_half_turn`. Criterion P (slice, only
  if) and Lemma D before `ring_slice_iff` (a) ⇒ (c). `ring_half_turn` before items 5a and 5b.
  `wave_noslice_even` uses `wave_site_return` through `ZMod.castHom`, not criterion P.
- **Memory and time.** Baseline: the peak resident memory of `lake env lean` on a file holding
  only the four imports of `ObsFoundRecord.lean`, measured on the session's machine at its start
  (6.3 GB at drafting; the whole Q1 file then peaked at 6.6 GB in 14 s). A file check whose peak
  exceeds the baseline by more than 2 GB, or which runs longer than 20 minutes, is a stop for the
  statement being worked.
- **Stops.**
  - At the end of a session's cap, its unproved statements are labelled OPEN with the gap named.
  - A failed control stops work on the statements it covers.
  - An edit to an existing declaration, to RESULT.md outside a §6 REFUTED correction, or to any
    file outside this directory stops all work.
  - A provenance anomaly (§A.26) stops all work.
  - Stops of every automated text write and suspended operations stand as recorded (§A.49,
    §A.51 item 5).
  - A bearing on `papers/` or `book/` goes to the coordinator for §A.25 handling; it is not edited
    here.

## 8. Invariant → checkpoint (§A.41)

| Property asserted of the execution | Checkpoint |
| --- | --- |
| Statements frozen before proof | K-REG: the first execution commit inserts §3 and §5 verbatim with `sorry` bodies; the file then checks with no error |
| No statement weakened | K-DIFF: at the result commit each statement in the file is compared with §3 and §5 line by line; no difference |
| Existing declarations unchanged | `git diff --numstat` of `ObsFoundRecord.lean` from the accepted plan's commit shows 0 deleted lines |
| Kernel validity | K-AX: the recipe of §9 exits 0; every new axiom line is a subset of the three allowed; `grep` finds no `sorry`, `admit` or `native_decide` |
| Controls green before labels | RESULT records each §5 control as checked at a commit no later than the label |
| Scope | `git diff --stat` from the accepted plan's commit lists only files in this directory |
| Budget | RESULT records sessions used, helper agents, and the peak memory and time of each file check against the baseline |

## 9. Recipe

From `verification/lean-mathlib`, with the pinned Mathlib and `OIBridge` built (toolchain
`leanprover/lean4:v4.33.0`):

```sh
lake env lean ../programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean
```

Expected: exit status 0; no `sorry`, `admit` or `native_decide` in the file; one `#print axioms`
line per declaration of §3 and §5, each a subset of `[propext, Classical.choice, Quot.sound]`.

**Drafting check.** §3 and §5, with `sorry` bodies, were inserted into the file at `D` and checked
this way: no error, 20 `sorry` warnings (`control_noslice_even_two` has a term body), 11 s, peak
6.6 GB. This shows that the statements elaborate as written. It is not evidence for any label.

## 10. §A.42 item 8 trace

| Reference | Used by | Classification |
| --- | --- | --- |
| #914 comment 7456204567 | authorization | provenance; quoted |
| RESULT.md section 14 and `lean/ObsFoundRecord.lean` at `290e5a13` (branch) | statements, groundwork | branch content of this thread; lands with the thread's record |
| `ObsFoundRecord.lean` and `OIBridge` at `a9aa5ae3` | groundwork lines | support on `main` |
| #1800 comment 7455586933 and the later delta reviews of section 14 | acceptance of the record | provenance |
| Mathlib at `db584cd6` | `Polynomial.Chebyshev.S` | pinned dependency |

No off-`main` content supports a claim of this plan; it makes none.
