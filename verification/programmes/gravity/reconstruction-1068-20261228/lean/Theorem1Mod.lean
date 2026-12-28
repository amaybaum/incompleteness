import Theorem1ModWraps

/-!
# Theorem 1 for values mod `q`: densities, the lattice `ℤ^d`, and the bijection lemma

Parts: `Theorem1ModCore.lean` (mixed differences, one-step transport, short windows, Lemma N),
`Theorem1ModWraps.lean` (mirror image, going round the wraps, induction), this file (statements).
The lattice is the infinite net `ℤ^d`; pairs of states that differ at finitely many cells are
compared.  The finite torus is treated in `Theorem1ModTorus.lean`.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

namespace RoundedMod
open Rounded (IsRounding IsNbr nbr)

section densities
variable {q : ℕ} {V : Type*} [AddCommGroup V] {A : Type*} [AddCommGroup A]

/-- `c` and `c'` differ at finitely many cells. -/
def FinDiff (c c' : Cfg q V) : Prop := {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}.Finite

/-- Total change `∑ₙ (hₙ c' - hₙ c)` of the densities `h` from state `c` to state `c'`. -/
noncomputable def tot (h : V → Cfg q V → A) (c c' : Cfg q V) : A := ∑ᶠ n, (h n c' - h n c)

/-- `hₙ` depends only on the values in the window `n + R`. -/
def LocalOn (R : Finset V) (h : V → Cfg q V → A) : Prop :=
  ∀ n c c', (∀ v ∈ R, c.1 (n + v) = c'.1 (n + v) ∧ c.2 (n + v) = c'.2 (n + v)) → h n c = h n c'

lemma FinDiff.refl (c : Cfg q V) : FinDiff c c := by simp [FinDiff]

lemma FinDiff.symm {c c' : Cfg q V} (h : FinDiff c c') : FinDiff c' c := by
  unfold FinDiff at *; simpa only [ne_comm] using h

lemma FinDiff.trans {a b c : Cfg q V} (h : FinDiff a b) (h' : FinDiff b c) : FinDiff a c := by
  refine (Set.Finite.union h h').subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not] at hh hn
  rw [hh.1.1, hh.1.2, hh.2.1, hh.2.2] at hn
  simp at hn

lemma finDiff_iff {c c' : Cfg q V} : FinDiff c c' ↔ c' - c ∈ U q V := by
  show Set.Finite _ ↔ Set.Finite _
  refine iff_of_eq (congrArg Set.Finite (Set.ext fun n => ?_))
  show (c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n) ↔ (c'.1 n - c.1 n ≠ 0 ∨ c'.2 n - c.2 n ≠ 0)
  rw [sub_ne_zero, sub_ne_zero, ne_comm, ne_comm (a := c.2 n)]

lemma supp_fin {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) {c c' : Cfg q V}
    (hd : FinDiff c c') : (Function.support fun n => h n c' - h n c).Finite := by
  have : (⋃ v ∈ R, (fun n => n + v) ⁻¹' {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}).Finite :=
    R.finite_toSet.biUnion fun v _ => Set.Finite.preimage (add_left_injective v).injOn hd
  refine this.subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_setOf_eq, not_exists, not_or, not_not] at hh
  exact hn (sub_eq_zero.2 (hl n c c' hh).symm)

lemma tot_add {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) {a b c : Cfg q V}
    (h1 : FinDiff a b) (h2 : FinDiff b c) : tot h a c = tot h a b + tot h b c := by
  unfold tot
  rw [← finsum_add_distrib (supp_fin hl h1) (supp_fin hl h2)]
  exact finsum_congr fun n => by abel

/-- A potential for the total change. -/
lemma exists_pot {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) :
    ∃ E : Cfg q V → A, ∀ c c', FinDiff c c' → E c' - E c = tot h c c' := by
  let r : Setoid (Cfg q V) := ⟨FinDiff, FinDiff.refl, FinDiff.symm, FinDiff.trans⟩
  refine ⟨fun c => tot h (Quotient.mk r c).out c, fun c c' hd => ?_⟩
  have h1 : Quotient.mk r c = Quotient.mk r c' := Quotient.sound hd
  have h2 : FinDiff (Quotient.mk r c').out c := by
    rw [← h1]; exact Quotient.exact (Quotient.out_eq (Quotient.mk r c))
  show tot h (Quotient.mk r c').out c' - tot h (Quotient.mk r c).out c = _
  rw [h1, tot_add hl h2 hd, add_sub_cancel_left]

lemma pot_ind [DecidableEq V] {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h)
    {E : Cfg q V → A} (hE : ∀ c c', FinDiff c c' → E c' - E c = tot h c c') {u v : Cfg q V}
    (hu : u ∈ U q V) {a b : V} (hua : ∀ s, s ≠ a → u.1 s = 0 ∧ u.2 s = 0)
    (hvb : ∀ s, s ≠ b → v.1 s = 0 ∧ v.2 s = 0)
    (hab : a - b ∉ Finset.image₂ (fun x y => x - y) R R) : Ind E u v := by
  intro c
  have h1 := hE (c + v) (c + v + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h2 := hE c (c + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h3 : tot h (c + v) (c + v + u) = tot h c (c + u) := by
    refine finsum_congr fun k => ?_
    have hU : (∀ w ∈ R, k + w ≠ a) → ∀ x : Cfg q V, h k (x + u) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hua _ (hk w hw)).1, (hua _ (hk w hw)).2]
    have hV : (∀ w ∈ R, k + w ≠ b) → ∀ x : Cfg q V, h k (x + v) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hvb _ (hk w hw)).1, (hvb _ (hk w hw)).2]
    by_cases hk : ∀ w ∈ R, k + w ≠ a
    · rw [hU hk, hU hk, sub_self, sub_self]
    · push Not at hk
      obtain ⟨w, hw, hwa⟩ := hk
      have hk' : ∀ w ∈ R, k + w ≠ b := fun w' hw' hb => hab
        (Finset.mem_image₂.2 ⟨w, hw, w', hw', by rw [← hwa, ← hb]; abel⟩)
      rw [add_right_comm, hV hk', hV hk']
  unfold M
  rw [add_right_comm, ← sub_eq_zero.2 h3, ← h1, ← h2]; abel

end densities

/-- **General form, values mod `q`.** Cells form an abelian group `V` with a translation-invariant
total order; `N` is a finite set of neighbours, symmetric under `v ↦ -v`, with largest member `e`,
and every cell lies below some multiple of `e` (`IsNbr`). `G` is any non-decreasing function with
`G (s + C) = G s + 1`, `C ≥ 2`. Rule on `ZMod q`: `(p, y) ↦ (y, G (S y) - p)`, where `S y` is the
whole-number sum of the representatives `0, …, q-1`. The densities `h` have one finite window `R`
whose differences are all below `(2 j + 3) e`, and `(j+1) C^j + C + 1 ≤ q`. If the total change
after a step is `κ` of the total change before it (`κ` a fixed automorphism of the value group,
e.g. the identity), for all pairs of states differing at finitely many cells, and the value group
has no element of order dividing `q` except `0`, then this total change is always zero.
What it does NOT state: anything for wider windows, smaller `q`, `C = 1`, finite lattices, or
quantities that are not sums of densities with one finite window. -/
theorem no_conserved_general_mod {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [LinearOrder V]
    [IsOrderedAddMonoid V] {A : Type*} [AddCommGroup A] {N : Finset V} {e : V} {C : ℕ} {G : ℤ → ℤ}
    (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) (κ : A ≃+ A)
    (htor : ∀ a : A, q • a = 0 → a = 0) (j : ℕ) (hq : (j + 1) * C ^ j + C + 1 ≤ q)
    (h : V → Cfg q V → A) (R : Finset V) (hl : LocalOn R h)
    (hw : ∀ u ∈ R, ∀ v ∈ R, u - v < (2 * (j + 1)) • e + e)
    (hcons : ∀ c c', FinDiff c c' → tot h (F N G c) (F N G c') = κ (tot h c c'))
    (c c' : Cfg q V) (hd : FinDiff c c') : tot h c c' = 0 := by
  obtain ⟨E, hE⟩ := exists_pot hl
  have hC : Cons N G κ E := fun c u hu => by
    have h1 : FinDiff c (c + u) := finDiff_iff.2 (by rwa [add_sub_cancel_left])
    rw [hE _ _ h1, hE _ _ (finDiff_iff.2 (F_mem N G hu c)), hcons _ _ h1]
  have hp : ∀ a s : V, s ≠ a → (P a : Cfg q V).1 s = 0 ∧ (P a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [P, hs]
  have hy : ∀ a s : V, s ≠ a → (Y a : Cfg q V).1 s = 0 ∧ (Y a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [Y, hs]
  have hR : ∀ a b, a - b ∉ Finset.image₂ (fun x y => x - y) R R →
      Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) := fun a b hab =>
    ⟨pot_ind hl hE (Y_mem a) (hy a) (hy b) hab,
      pot_ind hl hE (P_mem a) (hp a) (hy b) hab, pot_ind hl hE (Y_mem a) (hy a) (hp b) hab⟩
  have := const_on_U hN hs hG hC htor j hq (Finset.image₂ (fun x y => x - y) R R) hR
    (fun a b hab => (hR a b fun hh => by
      obtain ⟨u, hu, v, hv, huv⟩ := Finset.mem_image₂.1 hh
      exact absurd (hw u hu v hv) (not_lt.2 (huv ▸ hab))).2)
    c (c' - c) (finDiff_iff.1 hd)
  rw [← hE _ _ hd, ← this, add_sub_cancel, sub_self]

/-! ### The lattice `ℤ^d` -/

/-- The rounded rule mod `q` on `ℤ^d`: `(p, y) ↦ (y, ⌊(S y + r) / C⌋ - p)`, where `S y` is the
whole-number sum of the representatives `0, …, q-1` at the `2d` nearest neighbours. -/
def step {d q : ℕ} (C : ℕ) (r : ℤ) (c : Cfg q (Fin d → ℤ)) : Cfg q (Fin d → ℤ) :=
  (c.2, fun n =>
    ((⌊((Rounded.nsum (fun m => ((c.2 m).val : ℤ)) n + r : ℤ) : ℚ) / C⌋ : ℤ) : ZMod q) - c.1 n)

lemma step_eq {d q : ℕ} (C : ℕ) (r : ℤ) :
    step C r = F (q := q) (nbr d) (fun s => ⌊((s + r : ℤ) : ℚ) / (C : ℤ)⌋) := by
  funext c; unfold step F; simp only [← Rounded.S_nbr, Int.cast_natCast]; rfl

/-- `ℤ^(k+1)` ordered lexicographically with axis `a` first. -/
def Ax (k : ℕ) (_a : Fin (k + 1)) : Type := Fin (k + 1) → ℤ

section axis
variable {k : ℕ} {a : Fin (k + 1)}

instance : AddCommGroup (Ax k a) := inferInstanceAs (AddCommGroup (Fin (k + 1) → ℤ))

/-- Exchange of axis `0` and axis `a`. -/
def toL (x : Ax k a) : Lex (Fin (k + 1) → ℤ) := toLex fun i => x (Equiv.swap 0 a i)

lemma toL_inj : Function.Injective (toL : Ax k a → _) := fun x y h => funext fun i => by
  have := congrFun (toLex.injective h) (Equiv.swap 0 a i)
  simpa using this

noncomputable instance : LinearOrder (Ax k a) := LinearOrder.lift' toL toL_inj

lemma toL_add (x y : Ax k a) : toL (x + y) = toL x + toL y := rfl

instance : IsOrderedAddMonoid (Ax k a) :=
  Function.Injective.isOrderedAddMonoid toL toL_add Iff.rfl

lemma lt_ax {x y : Ax k a} (h : x a < y a) : x < y := by
  show toL x < toL y
  exact ⟨0, fun j hj => absurd hj (by simp), by simpa [toL] using h⟩

lemma toL_single (i : Fin (k + 1)) (z : ℤ) :
    toL (a := a) (Pi.single i z : Fin (k + 1) → ℤ) = toLex (Pi.single (Equiv.swap 0 a i) z) := by
  refine congrArg toLex (funext fun s => ?_)
  simp only [Pi.single_apply, Equiv.swap_apply_eq_iff]

lemma nbr_cases {d : ℕ} {v : Fin d → ℤ} (hv : v ∈ nbr d) :
    (∃ i, v = Pi.single i 1) ∨ ∃ i, v = -Pi.single i 1 := by
  simp only [nbr, Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at hv
  rcases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨i, rfl⟩]

lemma single_mem {d : ℕ} (i : Fin d) : (Pi.single i 1 : Fin d → ℤ) ∈ nbr d :=
  Finset.mem_union_left _ (Finset.mem_image.2 ⟨i, Finset.mem_univ _, rfl⟩)

lemma neg_single_mem {d : ℕ} (i : Fin d) : (-Pi.single i 1 : Fin d → ℤ) ∈ nbr d :=
  Finset.mem_union_right _ (Finset.mem_image.2 ⟨i, Finset.mem_univ _, rfl⟩)

lemma nbr_neg {d : ℕ} : ∀ v ∈ nbr d, -v ∈ nbr d := by
  intro v hv
  rcases nbr_cases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact neg_single_mem i
  · rw [neg_neg]; exact single_mem i

lemma toL_nbr {v : Ax k a} (hv : v ∈ nbr (k + 1)) : ofLex (toL v) ∈ nbr (k + 1) := by
  rcases nbr_cases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · have := toL_single (a := a) i 1
    rw [this]; exact single_mem _
  · have : toL (a := a) (-Pi.single i 1 : Fin (k + 1) → ℤ) = -toL (a := a) (Pi.single i 1 : Fin (k + 1) → ℤ) := rfl
    rw [this, toL_single]; exact neg_single_mem _

lemma isNbr_ax : IsNbr (V := Ax k a) (nbr (k + 1)) (Pi.single a 1 : Fin (k + 1) → ℤ) := by
  have h := Rounded.isNbr_nbr k
  have he : toL (a := a) (Pi.single a 1 : Fin (k + 1) → ℤ) = toLex (Pi.single 0 1) := by
    rw [toL_single, Equiv.swap_apply_right]
  refine ⟨?_, single_mem a, neg_single_mem a, fun v hv => ?_, fun v hv => ?_, fun v => ?_⟩
  · refine lt_ax ?_
    show (0 : ℤ) < (Pi.single a 1 : Fin (k + 1) → ℤ) a
    rw [Pi.single_eq_same]; exact zero_lt_one
  · show toL v ≤ toL (a := a) (Pi.single a 1 : Fin (k + 1) → ℤ)
    rw [he]; exact h.le _ (toL_nbr hv)
  · show -toL (a := a) (Pi.single a 1 : Fin (k + 1) → ℤ) ≤ toL v
    rw [he]; exact h.ge _ (toL_nbr hv)
  · refine ⟨(v a).toNat + 1, lt_ax ?_⟩
    show v a < (((v a).toNat + 1) • (Pi.single a 1 : Fin (k + 1) → ℤ)) a
    simp only [Pi.smul_apply, Pi.single_eq_same, nsmul_eq_mul, mul_one]
    push_cast
    have := Int.self_le_toNat (v a)
    omega

end axis

/-- **Theorem 1 mod `q`.**
Setting: values in `ZMod q` on the infinite net `ℤ^d`; rule `x' = ⌊(S x + r)/C⌋ - x_before` mod `q`,
where `S x` is the whole-number sum of the representatives `0, …, q-1` at the `2d` nearest
neighbours, `C ≥ 2` and `r` whole numbers. A state is `(p, y)`: the values one step ago and now.
Statement: let `h n` be densities, one per cell and possibly different from cell to cell, with
values in an abelian group `A` without elements of order dividing `q` (e.g. real or complex
numbers). `h n` depends only on the values in the window `n + R`; along ONE axis `a` the window `R`
covers at most `2 j + 3` cells (no limit along the other axes, but `R` is finite), and
`(j+1) C^j + C + 1 ≤ q`. Suppose that for all pairs of states differing at finitely many cells the
total change `∑ₙ (hₙ c' - hₙ c)` after one step is `κ` of the total change before it, with a fixed
automorphism `κ` of `A` (the identity for a conserved quantity; multiplication by `k ≠ 0` for
`E ∘ F = k E + const`). Then this total change is zero for all such pairs.
What it does NOT state: nothing about a finite torus (see `torus_no_conserved_quantity`); nothing about windows with more than
`2 j + 3` cells along every axis, for the given `q` (for each fixed `q` it covers only windows up to
a bounded width); nothing about values in groups with `q`-torsion such as `ZMod q` itself; nothing
about non-additive quantities or ones conserved only on part of the states; it does not say that
each `hₙ` is constant; it does not claim that the bound on `q` is the best one. -/
theorem rounded_rule_mod_no_conserved_quantity {d C q : ℕ} (hC : 2 ≤ C) (r : ℤ) (j : ℕ)
    (hq : (j + 1) * C ^ j + C + 1 ≤ q) {A : Type*} [AddCommGroup A]
    (htor : ∀ x : A, q • x = 0 → x = 0) (κ : A ≃+ A)
    (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → A) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (a : Fin d) (hw : ∀ u ∈ R, ∀ v ∈ R, u a - v a ≤ 2 * j + 2)
    (hcons : ∀ c c', FinDiff c c' → tot h (step C r c) (step C r c') = κ (tot h c c')) :
    ∀ c c', FinDiff c c' → tot h c c' = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by have := a.2; omega⟩
  have : NeZero q := ⟨by omega⟩
  rw [step_eq] at hcons
  refine no_conserved_general_mod (V := Ax k a) isNbr_ax nbr_neg
    (Rounded.isRounding_floor (by exact_mod_cast hC) r) κ htor j hq h R hlocal
    (fun u hu v hv => lt_ax ?_) hcons
  show u a - v a < (2 * (j + 1)) • (Pi.single a 1 : Fin (k + 1) → ℤ) a
    + (Pi.single a 1 : Fin (k + 1) → ℤ) a
  have := hw u hu v hv
  rw [Pi.single_eq_same, nsmul_eq_mul, mul_one]
  push_cast; omega

/-- Multiplication by `k ≠ 0` as an automorphism of the additive group. -/
def mulE {K : Type*} [Field K] (k : K) (hk : k ≠ 0) : K ≃+ K :=
  { Equiv.mulLeft₀ k hk with map_add' := mul_add k }

/-- **The same with numbers.** Densities with values in a field `K` of characteristic zero (real or
complex numbers), and `E ∘ F = k E + const` for a fixed `k ≠ 0` (`k = 1`: a conserved quantity;
`|k| = 1`: a phase). Same scope and same limits as `rounded_rule_mod_no_conserved_quantity`; in
particular it is a statement about the infinite net and about windows of bounded width. -/
theorem rounded_rule_mod_no_eigenquantity {d C q : ℕ} (hC : 2 ≤ C) (r : ℤ) (j : ℕ)
    (hq : (j + 1) * C ^ j + C + 1 ≤ q) {K : Type*} [Field K] [CharZero K] (k : K) (hk : k ≠ 0)
    (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → K) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (a : Fin d) (hw : ∀ u ∈ R, ∀ v ∈ R, u a - v a ≤ 2 * j + 2)
    (hcons : ∀ c c', FinDiff c c' → tot h (step C r c) (step C r c') = k * tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  rounded_rule_mod_no_conserved_quantity hC r j hq (fun x hx => by
    rw [nsmul_eq_mul, mul_eq_zero] at hx
    exact hx.resolve_left (Nat.cast_ne_zero.2 (by omega))) (mulE k hk) h R hlocal a hw hcons

/-- **Windows of at most three cells along one axis, `c = 3`, `q ≥ 5`** (any `r`, any dimension,
real-valued densities). Same limits as the general theorem; `q ≤ 4` is not covered. -/
theorem window_three_mod {d q : ℕ} (hq : 5 ≤ q) (r : ℤ) (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → ℝ)
    (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h) (a : Fin d)
    (hw : ∀ u ∈ R, ∀ v ∈ R, u a - v a ≤ 2)
    (hcons : ∀ c c', FinDiff c c' → tot h (step 3 r c) (step 3 r c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  rounded_rule_mod_no_eigenquantity (C := 3) (by norm_num) r 0 (by omega) (1 : ℝ) one_ne_zero h R hlocal a
    (by simpa using hw) (by simpa using hcons)

/-- **16-bit values, `c = 3`:** `q = 65536` and windows of at most 19 cells along one axis (any `r`,
any dimension, real-valued densities). Wider windows are not covered. -/
theorem window_nineteen_16bit {d : ℕ} (r : ℤ) (h : (Fin d → ℤ) → Cfg 65536 (Fin d → ℤ) → ℝ)
    (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h) (a : Fin d)
    (hw : ∀ u ∈ R, ∀ v ∈ R, u a - v a ≤ 18)
    (hcons : ∀ c c', FinDiff c c' → tot h (step 3 r c) (step 3 r c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  rounded_rule_mod_no_eigenquantity (C := 3) (by norm_num) r 8 (by norm_num) (1 : ℝ) one_ne_zero h R hlocal a
    (fun u hu v hv => by have := hw u hu v hv; push_cast; omega) (by simpa using hcons)

/-! ### The bijection lemma -/

open ComplexConjugate in
/-- **Bijection lemma.** `X` is a finite set, `F` a bijection of `X`, `M` a complex function on `X`,
not identically zero. If `|∑ conj(M x) M(F x)| = ∑ |M x|²` (the largest possible value), then there
is a fixed `c` with `|c| = 1` and `M (F x) = c M x` for all `x`.
What it does NOT state: anything when the two sides are only nearly equal, or for infinite `X`. -/
theorem bijection_lemma {X : Type*} [Fintype X] (F : X → X) (hF : Function.Bijective F) (M : X → ℂ)
    (hM : ∃ x, M x ≠ 0) (h : ‖∑ x, conj (M x) * M (F x)‖ = ∑ x, ‖M x‖ ^ 2) :
    ∃ c : ℂ, ‖c‖ = 1 ∧ ∀ x, M (F x) = c * M x := by
  set z : ℂ := ∑ x, conj (M x) * M (F x) with hz
  set s : ℝ := ∑ x, ‖M x‖ ^ 2 with hs
  have hs0 : 0 < s := by
    obtain ⟨x, hx⟩ := hM
    exact Finset.sum_pos' (fun _ _ => by positivity) ⟨x, Finset.mem_univ _, by positivity⟩
  have hs' : ∑ x, ‖M (F x)‖ ^ 2 = s := hF.sum_comp fun x => ‖M x‖ ^ 2
  have hc : ‖z / s‖ = 1 := by
    rw [norm_div, h, Complex.norm_real, Real.norm_of_nonneg hs0.le, div_self hs0.ne']
  refine ⟨z / s, hc, ?_⟩
  have hcross : ∑ x, (M (F x) * conj (z / s * M x)).re = s := by
    have h1 : ∑ x, M (F x) * conj (z / s * M x) = (s : ℂ) := by
      have h2 : ∀ x, M (F x) * conj (z / s * M x) = conj (z / s) * (conj (M x) * M (F x)) := fun x => by
        rw [map_mul]; ring
      rw [Finset.sum_congr rfl fun x _ => h2 x, ← Finset.mul_sum, ← hz, map_div₀, Complex.conj_ofReal,
        div_mul_eq_mul_div, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq, h]
      have : (s : ℂ) ≠ 0 := by exact_mod_cast hs0.ne'
      push_cast; field_simp
    rw [← Complex.re_sum, h1, Complex.ofReal_re]
  have hsum : ∑ x, Complex.normSq (M (F x) - z / s * M x) = 0 := by
    have h1 : ∀ x, Complex.normSq (M (F x) - z / s * M x) =
        ‖M (F x)‖ ^ 2 + ‖M x‖ ^ 2 - 2 * (M (F x) * conj (z / s * M x)).re := fun x => by
      rw [Complex.normSq_sub, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq, norm_mul, hc,
        one_mul]
    rw [Finset.sum_congr rfl fun x _ => h1 x, Finset.sum_sub_distrib, Finset.sum_add_distrib,
      ← Finset.mul_sum, hcross, hs', ← hs]
    ring
  intro x
  have := (Finset.sum_eq_zero_iff_of_nonneg fun x _ => Complex.normSq_nonneg _).1 hsum x
    (Finset.mem_univ x)
  exact sub_eq_zero.1 (Complex.normSq_eq_zero.1 this)

end RoundedMod

#print axioms RoundedMod.no_conserved_general_mod
#print axioms RoundedMod.rounded_rule_mod_no_conserved_quantity
#print axioms RoundedMod.rounded_rule_mod_no_eigenquantity
#print axioms RoundedMod.window_three_mod
#print axioms RoundedMod.window_nineteen_16bit
#print axioms RoundedMod.bijection_lemma
