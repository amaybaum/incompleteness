# OI-OBS-FOUND R3: Lean stage (plan)

**Standing.** Draft r2. It answers plan review 1 (#1800 comment 7456468812: REVISE, four
defects L-1 to L-4 and one nit) and its delta review (#1800 comment 7456591292: ACCEPT WITH
CHANGES, change C-1 and option O-1). A bounded plan for the kernel stage
of R3 (RESULT.md section 14 of this directory). It authorizes nothing (§A.45 rule 3), adopts no premise,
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
`290e5a1362364b941c8ed21d6ea3831a564694f6`, the accepted section 14. Its reviews are #1800
comments 7455586933 and 7456201846 (both REVISE), 7456202100 (a delta review with two defects)
and 7456202326 (ACCEPT). `lean/ObsFoundRecord.lean` there is blob `c2c912cc`, identical to the
file on `main` at `a9aa5ae3408c2ebd3c4e33a4457b15e654d92a2a`; the line numbers of §2 are at that
commit, and every name was checked to exist there.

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
  - D5: each positive statement names the sites it fixes. `ring_half_turn_swap` measures with no
    site fixed, and the holder part of `ring_copy_cur` and the bound `ring_copy_cur_only` fix no
    site either. No statement asserts readiness produced without initially supplied resources.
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
replaces the `chebU` and `chebU'` of the 14.10 sketch, so `U_n` needs no new definition. The only
new definitions are the coordinate maps that the controls use (§5).

## 3. Registered statements

Fixed before any proof. They are inserted verbatim, each followed by its proof, after
`open OIBridge.SecondOrderCircuit (leap curOf prevOf)`, `open Polynomial (aeval)` and
`open Polynomial.Chebyshev (S)`. Priority order is the owner's.

```lean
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

theorem ring_window_fwd (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (s : ℕ) (hs : s < L / 2)
    (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ i → m ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x m = e m) →
      dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + s] x i) =
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) :=

theorem ring_window_bwd (L q : ℕ) [NeZero L] (hL : Even L) (hq : Odd q) (s : ℕ) (hs0 : 0 < s)
    (hs : s < L / 2) (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ dec : ZMod q × ZMod q → ZMod q × ZMod q, ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
      (∀ m, m ≠ i → m ≠ i + (fun _ => ((L / 2 : ℕ) : ZMod L)) → x m = e m) →
      dec ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 - s] x i) =
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) :=

theorem ring_memory_reuse (L q : ℕ) [NeZero L] (hL : Even L) (hL6 : 6 ≤ L) (hq : Odd q)
    (i : Fin 1 → ZMod L) (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    ∃ (dec₁ : ZMod q × ZMod q → ZMod q) (y : ZMod q × ZMod q) (dec₃ : ZMod q × ZMod q → ZMod q),
      ∀ x : (Fin 1 → ZMod L) → ZMod q × ZMod q,
        (x i).1 = (e i).1 → (x (i - fun _ => 1)).2 = (e (i - fun _ => 1)).2 →
        x (i + fun _ => ((L / 2 : ℕ) : ZMod L)) = e (i + fun _ => ((L / 2 : ℕ) : ZMod L)) →
        (x (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) - fun _ => 1)).2 =
          (e (i + (fun _ => ((L / 2 : ℕ) : ZMod L)) - fun _ => 1)).2 →
        dec₁ (leap ⇑(waveHom 1 L q 1) x i) = (x (i + fun _ => 1)).2 ∧
          (leap ⇑(waveHom 1 L q 1))^[q * L / 2] x i = y ∧
          dec₃ ((leap ⇑(waveHom 1 L q 1))^[q * L / 2 + 1] x i) =
            (x (i + fun _ => ((L / 2 + 1 : ℕ) : ZMod L))).2 :=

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
- **5c (`ring_window_fwd`, `ring_window_bwd`).** Case A (L4), the two halves of the window
  `|s| < L/2`, registered separately so that each is labelled on its own. `L` even, `q` odd, every
  site other than `i` and `j = i + L/2` fixed at `e`; the decoder may depend on `s` and `e`.
- **5d (`ring_memory_reuse`).** Case A (L5). `L` even and at least 6, `q` odd. Exactly `p_i`,
  `c_{i−1}`, the pair `x_j` and `c_{j−1}` are fixed, at the values of `e`; every other value,
  `c_i` included, is free. This is the record's resource set. Its minimality is computation only
  and not registered. Measurement of `c_{i+1}` at `t = 1`, a fixed holder pair at `qL/2`,
  measurement of `c_{j+1}` at `qL/2 + 1`. Route: `ring_half_turn`, then one `leap_apply` step and
  `waveHom_one_apply`.
- **5e (`torus_copy_three`).** `q ∣ 2d − 1` (with `d ≥ 1` from `k : Fin d`, so `q` is odd),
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
- **Repeated measurement of one quantity** and the target-retained copies, which the record leaves
  OPEN.

## 5. Controls and countercontrols

**Method.** `decide`, plain or `+kernel`, does not reduce `leap` on sites `Fin d → ZMod L`: the
decision procedure stops at the enumeration of that function space. Each control is therefore
proved in two steps. A coordinate lemma, proved by `simp`, `fin_cases` and `abel`, reads the
update in `ZMod L` coordinates (`d = 1`: `waveHom_one_apply`, `iterate_leap_wave_one`; `d = 2`:
`waveHom_two_apply`, `iterate_leap_wave_two`). `decide` then evaluates the closed statement in
those coordinates. Negated universal statements are proved from explicit witnesses. There is no
`native_decide`. Every control below was proved at drafting (§9) and is inserted with its proof;
none uses a registered statement or its proof.

```lean
open OIBridge.SubstratumInterfaceAudit (waveF dir)

/-- C-idx: the indexing of `U_n` against the paper's `U_1 = A`, `U_2 = A² − 1`, `U_3 = A³ − 2A`. -/
theorem control_cheb_index {K : Type*} [Ring K] (a : K) :
    aeval a (S ℤ (-1)) = 0 ∧ aeval a (S ℤ 0) = 1 ∧ aeval a (S ℤ 1) = a ∧
      aeval a (S ℤ 2) = a ^ 2 - 1 ∧ aeval a (S ℤ 3) = a ^ 3 - 2 * a := by
  have h3 : S ℤ 3 = Polynomial.X ^ 3 - 2 * Polynomial.X := by
    have := Polynomial.Chebyshev.S_add_two ℤ 1
    norm_num at this
    rw [this, Polynomial.Chebyshev.S_two]; ring
  refine ⟨by simp, by simp, by simp, by simp [Polynomial.Chebyshev.S_two], ?_⟩
  simp [h3, map_ofNat]

/-- The ring update in `ZMod L` coordinates (`d = 1`, `α = 1`). -/
def ringStep (L q : ℕ) (y : ZMod L → ZMod q × ZMod q) : ZMod L → ZMod q × ZMod q :=
  fun n => ((y n).2, (y (n + 1)).2 + (y (n - 1)).2 - (y n).1)

/-- The ring rule (`d = 1`) as the sum of the two neighbours. -/
theorem waveHom_one_apply (L q : ℕ) (c : (Fin 1 → ZMod L) → ZMod q) (i : Fin 1 → ZMod L) :
    waveHom 1 L q 1 c i = c (fun _ => i 0 + 1) + c (fun _ => i 0 - 1) := by
  show waveF 1 L q 1 c i = _
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_one, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  congr 2 <;> funext k <;> fin_cases k <;> simp [sub_eq_add_neg]

/-- The ring update read in `ZMod L` coordinates. -/
theorem iterate_leap_wave_one (L q : ℕ) (t : ℕ) (x : (Fin 1 → ZMod L) → ZMod q × ZMod q)
    (i : Fin 1 → ZMod L) :
    (leap ⇑(waveHom 1 L q 1))^[t] x i = (ringStep L q)^[t] (fun n => x (fun _ => n)) (i 0) := by
  induction t generalizing x with
  | zero =>
    have : (fun _ : Fin 1 => i 0) = i := funext fun k => by fin_cases k; rfl
    simp [this]
  | succ t ih =>
    have hs : (fun n => leap ⇑(waveHom 1 L q 1) x (fun _ => n)) =
        ringStep L q (fun n => x (fun _ => n)) := by
      funext n
      rw [OIBridge.SecondOrderCircuit.leap_apply, waveHom_one_apply]
      rfl
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, hs]

/-- K-inst: the half-turn at `L = 4`, `q = 3`, on every single-site configuration. -/
theorem control_half_turn_L4_q3 (j : ZMod 4) (a b : ZMod 3) :
    (leap ⇑(waveHom 1 4 3 1))^[6] (fun i => if i 0 = j then (a, b) else 0) =
      fun i => if i 0 + 2 = j then (a, b) else 0 := by
  funext i
  rw [iterate_leap_wave_one]
  generalize i 0 = n
  revert n j a b
  decide

/-- CC-even: the half-turn fails at `q = 2` (`L = 4`), from an explicit witness. -/
theorem countercontrol_half_turn_q2 :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 2 × ZMod 2) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 2 1))^[4] x i = x (i + fun _ => 2) := by
  intro h
  have h1 := h (fun i => if i 0 = 0 then (0, 1) else 0) 0
  rw [iterate_leap_wave_one] at h1
  revert h1
  decide

/-- CC-shift (mutation): `qL/2` steps are not the identity at `L = 4`, `q = 3`. -/
theorem countercontrol_half_turn_shift :
    ¬ ∀ (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) (i : Fin 1 → ZMod 4),
      (leap ⇑(waveHom 1 4 3 1))^[6] x i = x i := by
  intro h
  have h1 := h (fun i => if i 0 = 0 then (0, 1) else 0) 0
  rw [iterate_leap_wave_one] at h1
  revert h1
  decide

/-- CC-copy (mutation of fidelity): at `L = 4`, `q = 3`, with nothing fixed, the sites other
than `0` at `t = 7` do not determine `c_2`. -/
theorem countercontrol_copy_unfixed :
    ∃ x x' : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3, (x 2).2 ≠ (x' 2).2 ∧
      ∀ k, k ≠ 0 → (leap ⇑(waveHom 1 4 3 1))^[7] x k = (leap ⇑(waveHom 1 4 3 1))^[7] x' k := by
  refine ⟨fun i => if i 0 = 0 then (2, 0) else if i 0 = 1 then (1, 1) else
      if i 0 = 2 then (1, 2) else (0, 2),
    fun i => if i 0 = 0 then (2, 0) else if i 0 = 1 then (0, 1) else
      if i 0 = 2 then (2, 1) else (2, 2), by decide, fun k hk => ?_⟩
  have hk' : k 0 ≠ 0 := fun h0 => hk (funext fun m => by fin_cases m; exact h0)
  rw [iterate_leap_wave_one, iterate_leap_wave_one]
  generalize k 0 = n at hk'
  revert n
  decide

/-- CC-window: at `L = 4`, `q = 3`, with every site other than `0` and `2` at `0`, the holder `0`
at `t = 8 = qL/2 + L/2` does not determine the pair at `2`: the bound `s < L/2` is used. -/
theorem countercontrol_window_bound :
    ∃ x x' : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3,
      (∀ m, m ≠ 0 → m ≠ 2 → x m = 0 ∧ x' m = 0) ∧ x 2 ≠ x' 2 ∧
        (leap ⇑(waveHom 1 4 3 1))^[8] x 0 = (leap ⇑(waveHom 1 4 3 1))^[8] x' 0 := by
  refine ⟨fun i => if i 0 = 2 then (0, 2) else 0, fun i => if i 0 = 0 then (0, 1) else 0,
    fun m h0 h2 => ?_, by decide, ?_⟩
  · have a0 : m 0 ≠ 0 := fun h => h0 (funext fun k => by fin_cases k; exact h)
    have a2 : m 0 ≠ 2 := fun h => h2 (funext fun k => by fin_cases k; exact h)
    simp [a0, a2]
  · rw [iterate_leap_wave_one, iterate_leap_wave_one]
    decide

/-- CC-odd: at `q = 3`, `L = 4`, the current slot of site `0` is prepared at `t = 5`, so
`Even q` is used by `wave_noslice_even`. -/
theorem countercontrol_noslice_odd :
    (curR ({0} : Finset (Fin 1 → ZMod 4)) (Q := ZMod 3)).comp
      (linB (splitDyn (waveHom 1 4 3 1) {0} ∅ (Finset.disjoint_empty_right _)) 5) = 0 := by
  refine (lin_prep_proj_native (waveHom 1 4 3 1) {0} 5 0 (curR _)).1 ⟨0, fun x hx => ?_⟩
  have hx' : x = fun i => if i 0 = 0 then x 0 else 0 := by
    funext i
    by_cases h : i 0 = 0
    · have : i = 0 := funext fun m => by fin_cases m; exact h
      simp [this]
    · have hi : i ∉ ({0} : Finset (Fin 1 → ZMod 4)) := by
        simp only [Finset.mem_singleton]
        exact fun h' => h (by rw [h']; rfl)
      rw [if_neg h, hx i hi]
      rfl
  funext k
  obtain ⟨k, hk⟩ := k
  rw [Finset.mem_singleton] at hk
  subst hk
  change ((leap ⇑(waveHom 1 4 3 1))^[5] x 0).2 = 0
  rw [hx', iterate_leap_wave_one]
  generalize x 0 = v
  obtain ⟨a, b⟩ := v
  revert a b
  decide

/-- The torus update for `d = 2` in `ZMod L × ZMod L` coordinates. -/
def torusStep2 (L q : ℕ) (y : ZMod L × ZMod L → ZMod q × ZMod q) :
    ZMod L × ZMod L → ZMod q × ZMod q :=
  fun n => ((y n).2, (y (n.1 + 1, n.2)).2 + (y (n.1 - 1, n.2)).2 + (y (n.1, n.2 + 1)).2 +
    (y (n.1, n.2 - 1)).2 - (y n).1)

/-- A site of the `d = 2` torus from its two coordinates. -/
def pt2 {L : ℕ} (n : ZMod L × ZMod L) : Fin 2 → ZMod L := fun k => if k = 0 then n.1 else n.2

theorem pt2_eta {L : ℕ} (i : Fin 2 → ZMod L) : pt2 (i 0, i 1) = i :=
  funext fun k => by fin_cases k <;> rfl

/-- The rule for `d = 2` as the sum of the four axis neighbours. -/
theorem waveHom_two_apply (L q : ℕ) (c : (Fin 2 → ZMod L) → ZMod q) (i : Fin 2 → ZMod L) :
    waveHom 2 L q 1 c i = c (pt2 (i 0 + 1, i 1)) + c (pt2 (i 0 - 1, i 1)) +
      c (pt2 (i 0, i 1 + 1)) + c (pt2 (i 0, i 1 - 1)) := by
  show waveF 2 L q 1 c i = _
  simp only [waveF, one_mul, Fintype.sum_prod_type, Fin.sum_univ_two, Fintype.sum_bool, dir]
  simp only [if_true, Bool.false_eq_true, if_false]
  have h1 : i + Pi.single 0 1 = pt2 (i 0 + 1, i 1) := by
    funext k; fin_cases k <;> simp [pt2]
  have h2 : i + -Pi.single 0 1 = pt2 (i 0 - 1, i 1) := by
    funext k; fin_cases k <;> simp [pt2, sub_eq_add_neg]
  have h3 : i + Pi.single 1 1 = pt2 (i 0, i 1 + 1) := by
    funext k; fin_cases k <;> simp [pt2]
  have h4 : i + -Pi.single 1 1 = pt2 (i 0, i 1 - 1) := by
    funext k; fin_cases k <;> simp [pt2, sub_eq_add_neg]
  rw [h1, h2, h3, h4]
  abel

/-- The `d = 2` update read in `ZMod L × ZMod L` coordinates. -/
theorem iterate_leap_wave_two (L q : ℕ) (t : ℕ) (x : (Fin 2 → ZMod L) → ZMod q × ZMod q)
    (i : Fin 2 → ZMod L) :
    (leap ⇑(waveHom 2 L q 1))^[t] x i = (torusStep2 L q)^[t] (fun n => x (pt2 n)) (i 0, i 1) := by
  induction t generalizing x with
  | zero => simp [pt2_eta]
  | succ t ih =>
    have hs : (fun n => leap ⇑(waveHom 2 L q 1) x (pt2 n)) =
        torusStep2 L q (fun n => x (pt2 n)) := by
      funext n
      rw [OIBridge.SecondOrderCircuit.leap_apply, waveHom_two_apply]
      rfl
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, hs]

/-- CC-div: at `(d, q, L) = (2, 5, 5)`, where `5 ∤ 3`, the holder's pair at `t = 3` depends on
its own initial pair. -/
theorem countercontrol_torus_div :
    ∃ x x' : (Fin 2 → ZMod 5) → ZMod 5 × ZMod 5, (∀ m, m ≠ 0 → x m = 0 ∧ x' m = 0) ∧
      (leap ⇑(waveHom 2 5 5 1))^[3] x 0 ≠ (leap ⇑(waveHom 2 5 5 1))^[3] x' 0 := by
  refine ⟨fun m => if m = 0 then (0, 1) else 0, 0, fun m hm => ⟨by simp [hm], rfl⟩, ?_⟩
  rw [iterate_leap_wave_two, iterate_leap_wave_two]
  have h0 : ∀ n : ZMod 5 × ZMod 5, (pt2 n = 0) ↔ n = 0 := by
    intro n
    constructor
    · intro h
      have h1 := congrFun h 0
      have h2 := congrFun h 1
      simp [pt2] at h1 h2
      exact Prod.ext h1 h2
    · rintro rfl
      funext k; fin_cases k <;> rfl
  simp only [h0]
  decide

/-- C-fid-even (fidelity check, not a control): the `q = 2` instance of `wave_noslice_even` has
the type of `wave_noslice`. -/
theorem control_noslice_even_two (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L))
    (hR : R.Nonempty) (t : ℕ) :
    (curR R (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0 :=
  wave_noslice_even d L 2 even_two R hR t
```

| Control | Covers | Checks |
| --- | --- | --- |
| C-idx | 1 | the index convention against the paper's `U_1 = A`, `U_2 = A² − 1`, `U_3 = A³ − 2A` |
| K-inst | 2, 4, 5a to 5d | the half-turn at `L = 4`, `q = 3`, on every single-site configuration |
| CC-even | 2, 4 | `q = 2` does not half-turn: `Odd q` cannot be dropped |
| CC-shift | 2 | mutation: the shift is not 0 |
| CC-odd | 3 | at `q = 3`, `L = 4`, site `0`'s slice is prepared at `t = 5`: `Even q` is used |
| CC-window | 5c | the window bound: at `s = L/2` (`L = 4`, `q = 3`, `t = 8`) the holder does not determine `x_j` |
| CC-copy | 5b | mutation of fidelity: without the fixed `p_{j+1}` the copy fails at `L = 4`, `q = 3` |
| CC-div | 5e | `q ∤ 2d − 1` at `(2, 5, 5)`: the holder's own pair enters, so the divisibility hypothesis is used |
| K-AX | all | `#print axioms` on every new declaration |

`control_noslice_even_two` is a statement-fidelity check, not a control: it shows that the
`q = 2` instance of `wave_noslice_even` is Q1's `wave_noslice`, and it covers no label. Q1's
`wave_noslice` is the kernel statement that `q = 2` never prepares; no further `q = 2` control is
added. The witnesses of CC-even, CC-shift, CC-window, CC-copy and CC-div are written into the proofs as
explicit configurations. CC-copy is a single-instance control, not a minimality theorem.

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

**Productivity test (§A.31), fixed now.** The stage is a gem iff the kernel REFUTES a registered
statement, or a proof shows that a hypothesis absent from section 14's statement is needed (a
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
| `ring_window_fwd`, `ring_window_bwd` | NEW at corpus scope (Case A (L4)) | CONFIRMING |
| `ring_memory_reuse` | ELABORATING (Case A (L5)) | CONFIRMING |
| `torus_copy_three` | ELABORATING (Case B (L3)) | CONFIRMING |

"Expected" states the class an outcome would take, not a predicted outcome.

## 7. Budget and stops

- **Budget.** At most two writer sessions, one designated writer, at most one helper agent, within
  §A.40. Session 1: §3 items 1 to 4. Session 2: item 5. The controls are already proved. No CI
  dispatch beyond the automatic runs on #1800.
- **Order and dependencies.**
  - Lemma C and Lemma D before `ring_half_turn`. Criterion P (slice, only if) and Lemma D before
    `ring_slice_iff` (a) ⇒ (c). `wave_noslice_even` uses `wave_site_return` through
    `ZMod.castHom`, not criterion P.
  - `ring_half_turn` before items 5a to 5d.
  - `ring_window_fwd`: by `ring_half_turn` the holder at `qL/2 + s` holds `(M^s x)(j)`, and by
    `cheb_add_inv` the site blocks satisfy `(U_n)_{jj} = [n even]` and `(U_n)_{ji} = 0` for
    `n ≤ s < L/2`, so the block on `j` is invertible and `x_i` does not enter.
  - `ring_window_bwd` needs `M^{−1} = J M J` with the forward argument, or a mod-`q` count like the
    half-turn's. It may be labelled OPEN without affecting the forward half.
  - `ring_memory_reuse` uses `ring_half_turn` and one step of `leap`.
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
| Statements frozen before proof | K-REG: the first execution commit inserts §3 verbatim with `sorry` bodies and §5 verbatim with its proofs; the file then checks with no error and every §5 axiom line is within K-AX |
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

**Drafting check.** §3 with `sorry` bodies and §5 with its proofs were inserted into the file at
`D` and checked this way: exit 0, no error, 16 `sorry` warnings, one for each statement of §3, 18 s,
peak 7.2 GB. Every §5 declaration except `control_noslice_even_two` lists only `propext`,
`Classical.choice` and `Quot.sound`, or a subset; that check's axiom line contains `sorryAx`
through `wave_noslice_even` until that theorem is proved. The registered statements elaborate as
written; this is not evidence for any label.

## 10. §A.42 item 8 trace

| Reference | Used by | Classification |
| --- | --- | --- |
| #914 comment 7456204567 | authorization | provenance; quoted |
| RESULT.md section 14 and `lean/ObsFoundRecord.lean` at `290e5a13` (branch) | statements, groundwork | support off `main`; closed by landing with the thread's record, no later than any claim that uses it |
| `ObsFoundRecord.lean` and `OIBridge` at `a9aa5ae3` | groundwork lines | support on `main` |
| #1800 comments 7455586933, 7456201846, 7456202100 and 7456202326 | acceptance of section 14 | provenance |
| #1800 comments 7456468812 and 7456591292 | plan review 1 and its delta review | provenance |
| Mathlib at `db584cd6` | `Polynomial.Chebyshev.S` | pinned dependency |

No off-`main` content supports a claim of this plan; it makes none.
