import Copy1

/-!
# Theorem G: the additive complementarity bound (L4)

Kernel statement of Theorem G of the independent advisory analysis on #914 (gains for a
conjugate pair under commuting sharp sets, Part A). Step 3 of its proof is
`OICopy1.pairing_of_mem_sup`, reused.

Encoding. `K` a finite field, `V` a finite `K`-vector space (the phase space). `β` is the
symplectic form transported to linear functionals; "commuting" means `β`-orthogonal. `Z`, `X` are
the conjugate pair (`β Z X ≠ 0`). The prior is uniform on `N = {v | d v = c d, d ∈ D}` with `D` a
finite commuting set that commutes with `Z` and `X` ((H2), (H3) with the direct-sum form of `ω`).
An adaptive protocol is a decision tree read at the initial phase point: each node applies an
affine map `x ↦ L x + b` (to the decision time) and reads finitely many linear functionals there;
each leaf applies the affine branch map to the deadline and records a list of functionals there.
`Reciprocal` is (H1) with (H4): at each leaf the linear part preserves `β` on functionals and the
recorded functionals are pairwise `β`-orthogonal. `BranchClause` is the branch clause: every
functional a decision reads, pulled back, lies in `W ⊔ span D` for every leaf `W` below it.

Conclusions: every cell (fixed decisions and record) has posterior of `(Z, X)` uniform on a line or
the plane; the optimal success probabilities are `p + (1 - p)/q` with `p` the weight of the cells
fixing `Z` (resp. `X`); hence gain_Z + gain_X ≤ 1, also for mixtures and randomized protocols.

Physical hypotheses ((H1)–(H4), the branch clause, the additive class) are hypotheses here, not
justified by the proof. No premise is adopted.
-/

namespace TheoremG

open Finset Module

set_option autoImplicit false
set_option linter.unusedSectionVars false

variable {K : Type} [Field K] [Fintype K] [DecidableEq K]
variable {V : Type} [AddCommGroup V] [Module K V] [Fintype V] [DecidableEq V]

/-! ### Protocols -/

/-- An adaptive protocol, read at the initial phase point. -/
inductive Proto (K V : Type) [Field K] [AddCommGroup V] [Module K V] : Type
  | leaf (L : V →ₗ[K] V) (b : V) (rec : List (Dual K V)) : Proto K V
  | node (m : ℕ) (L : V →ₗ[K] V) (b : V) (f : Fin m → Dual K V)
      (next : (Fin m → K) → Proto K V) : Proto K V

namespace Proto

/-- The values a node reads at the point `x`. -/
def vals {m : ℕ} (L : V →ₗ[K] V) (b : V) (f : Fin m → Dual K V) (x : V) : Fin m → K :=
  fun i => f i (L x + b)

/-- The observation: every decision value along the path, then the record values. -/
def run : Proto K V → V → List K
  | leaf L b rec, x => rec.map (fun r => r (L x + b))
  | node _ L b f next, x => List.ofFn (vals L b f x) ++ run (next (vals L b f x)) x

/-- The span of a leaf's recorded functionals pulled back to the initial point. -/
def leafSpan (L : V →ₗ[K] V) (rec : List (Dual K V)) : Submodule K (Dual K V) :=
  Submodule.span K {g | ∃ r ∈ rec, g = r.comp L}

/-- The spans `W_β` of all leaves of a protocol. -/
def leaves : Proto K V → Set (Submodule K (Dual K V))
  | leaf L _ rec => {leafSpan L rec}
  | node _ _ _ _ next => ⋃ v, leaves (next v)

/-- The span `W_β` of the leaf that `x` reaches. -/
def leafOf : Proto K V → V → Submodule K (Dual K V)
  | leaf L _ rec, _ => leafSpan L rec
  | node _ L b f next, x => leafOf (next (vals L b f x)) x

/-- (H1) and (H4): at every leaf the linear part of the branch map preserves `β` on functionals,
and the recorded functionals pairwise commute. -/
def Reciprocal (β : Dual K V →ₗ[K] Dual K V →ₗ[K] K) : Proto K V → Prop
  | leaf L _ rec => (∀ f g : Dual K V, β (f.comp L) (g.comp L) = β f g) ∧
      ∀ r ∈ rec, ∀ r' ∈ rec, β r r' = 0
  | node _ _ _ _ next => ∀ v, Reciprocal β (next v)

/-- The branch clause: every functional a decision reads, pulled back to the initial point, lies
in `W ⊔ J` for every leaf span `W` below the decision (`J = span D`). -/
def BranchClause (J : Submodule K (Dual K V)) : Proto K V → Prop
  | leaf _ _ _ => True
  | node m L b f next => (∀ W ∈ leaves (node m L b f next), ∀ i, (f i).comp L ∈ W ⊔ J) ∧
      ∀ v, BranchClause J (next v)

theorem leafOf_mem (P : Proto K V) (x : V) : leafOf P x ∈ leaves P := by
  induction P with
  | leaf L b rec => exact Set.mem_singleton _
  | node m L b f next ih => exact Set.mem_iUnion.2 ⟨_, ih _⟩

theorem leafOf_fg (P : Proto K V) (x : V) :
    ∃ G : Finset (Dual K V), leafOf P x = Submodule.span K (G : Set (Dual K V)) := by
  classical
  induction P with
  | leaf L b rec =>
    refine ⟨(rec.map (fun r => r.comp L)).toFinset, ?_⟩
    simp only [leafOf, leafSpan, List.coe_toFinset]
    congr 1
    ext g; simp [eq_comm]
  | node m L b f next ih => exact ih _

theorem leafOf_commute (β : Dual K V →ₗ[K] Dual K V →ₗ[K] K) (P : Proto K V)
    (hR : Reciprocal β P) (x : V) : ∀ a ∈ leafOf P x, ∀ a' ∈ leafOf P x, β a a' = 0 := by
  induction P with
  | leaf L b rec =>
    apply OICopy1.span_pairing_zero
    rintro _ ⟨r, hr, rfl⟩ _ ⟨r', hr', rfl⟩
    rw [hR.1]; exact hR.2 r hr r' hr'
  | node m L b f next ih => exact ih _ (hR _)

/-- Step 1: two points that agree on `J` have the same observation exactly when they agree on the
leaf span of one of them. -/
theorem run_eq_iff (J : Submodule K (Dual K V)) (P : Proto K V) (hBC : BranchClause J P)
    (x y : V) (hJ : ∀ j ∈ J, j y = j x) :
    run P y = run P x ↔ ∀ w ∈ leafOf P x, w y = w x := by
  induction P with
  | leaf L b rec =>
    simp only [run, leafOf, leafSpan]
    constructor
    · intro h w hw
      refine Submodule.span_induction (p := fun w _ => w y = w x) ?_ (by simp)
        (fun u v _ _ hu hv => by simp [hu, hv]) (fun a u _ hu => by simp [hu]) hw
      rintro _ ⟨r, hr, rfl⟩
      have := (List.map_inj_left.1 h) r hr
      simpa [map_add] using this
    · intro h
      refine List.map_inj_left.2 fun r hr => ?_
      have := h (r.comp L) (Submodule.subset_span ⟨r, hr, rfl⟩)
      simp only [LinearMap.comp_apply] at this
      simp [map_add, this]
  | node m L b f next ih =>
    -- the values read at the node agree as soon as the leaf span of `x` does
    have hv : (∀ w ∈ leafOf (next (vals L b f x)) x, w y = w x) →
        vals L b f y = vals L b f x := by
      intro hw
      funext i
      have hmem := hBC.1 _ (Set.mem_iUnion.2 ⟨_, leafOf_mem (next (vals L b f x)) x⟩) i
      obtain ⟨w, hwW, j, hjJ, he⟩ := Submodule.mem_sup.1 hmem
      have e1 : (f i).comp L y = (f i).comp L x := by
        rw [← he]; simp [hw w hwW, hJ j hjJ]
      simp only [vals, map_add]
      simpa using congrArg (· + f i b) e1
    constructor
    · intro h
      simp only [run] at h
      have hl := List.append_inj h (by simp)
      have hvv : vals L b f y = vals L b f x := List.ofFn_injective hl.1
      rw [hvv] at hl
      exact (ih _ (hBC.2 _)).1 hl.2
    · intro hw
      have hvv := hv hw
      simp only [run, leafOf] at hw ⊢
      rw [hvv]
      exact congrArg _ ((ih _ (hBC.2 _)).2 hw)

end Proto

open Proto

/-! ### Step 2: functionals constant on an affine set -/

/-- A functional constant on the solution set of `g = g x` (`g ∈ G`) lies in the span of `G`. -/
theorem mem_span_of_const (G : Finset (Dual K V)) (x : V) (l : Dual K V)
    (h : ∀ y, (∀ g ∈ G, g y = g x) → l y = l x) : l ∈ Submodule.span K (G : Set (Dual K V)) := by
  have hker : ⨅ i : (G : Set (Dual K V)), LinearMap.ker (i : Dual K V) ≤ LinearMap.ker l := by
    intro u hu
    rw [Submodule.mem_iInf] at hu
    have hg : ∀ g ∈ G, g (x + u) = g x := fun g hg => by
      have := hu ⟨g, hg⟩
      rw [LinearMap.mem_ker] at this
      simp [this]
    have := h (x + u) hg
    rw [LinearMap.mem_ker]
    simpa using this
  have := mem_span_of_iInf_ker_le_ker (L := fun i : (G : Set (Dual K V)) => (i : Dual K V)) hker
  simpa using this

/-! ### The setting -/

/-- The support of the prior: `N = {v | d v = c d, d ∈ D}`. -/
def supp (D : Finset (Dual K V)) (c : Dual K V → K) : Finset V :=
  univ.filter (fun v => ∀ d ∈ D, d v = c d)

/-- The cell of `x`: points of `N` with the same observation. -/
def cell (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V) (x : V) : Finset V :=
  (supp D c).filter (fun y => run P y = run P x)

/-- `l` is fixed in the cell of `x`. -/
def Fixed (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V) (l : Dual K V) (x : V) :
    Prop :=
  ∀ y ∈ cell D c P x, l y = l x

theorem agree_span (D : Finset (Dual K V)) (c : Dual K V → K) {x y : V}
    (hx : x ∈ supp D c) (hy : y ∈ supp D c) :
    ∀ j ∈ Submodule.span K (D : Set (Dual K V)), j y = j x := by
  intro j hj
  simp only [supp, mem_filter, mem_univ, true_and] at hx hy
  refine Submodule.span_induction (p := fun j _ => j y = j x) ?_ (by simp)
    (fun u v _ _ hu hv => by simp [hu, hv]) (fun a u _ hu => by simp [hu]) hj
  intro d hd
  rw [hx d hd, hy d hd]

/-- The cell of `x ∈ N` is the solution set of `g = g x` for `g` in a finite generating set of the
leaf span together with `D`. -/
theorem cell_eq_solutions (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x : V} (hx : x ∈ supp D c)
    (G : Finset (Dual K V)) (hG : leafOf P x = Submodule.span K (G : Set (Dual K V))) (y : V) :
    y ∈ cell D c P x ↔ ∀ g ∈ G ∪ D, g y = g x := by
  have hx' := hx
  simp only [supp, mem_filter, mem_univ, true_and] at hx'
  constructor
  · intro hy
    simp only [cell, mem_filter] at hy
    have hw := (run_eq_iff _ P hBC x y (agree_span D c hx hy.1)).1 hy.2
    intro g hg
    rcases mem_union.1 hg with hg | hg
    · exact hw g (by rw [hG]; exact Submodule.subset_span hg)
    · exact agree_span D c hx hy.1 g (Submodule.subset_span hg)
  · intro h
    have hyN : y ∈ supp D c := by
      simp only [supp, mem_filter, mem_univ, true_and]
      intro d hd; rw [h d (mem_union_right _ hd), hx' d hd]
    simp only [cell, mem_filter]
    refine ⟨hyN, (run_eq_iff _ P hBC x y (agree_span D c hx hyN)).2 ?_⟩
    intro w hw
    rw [hG] at hw
    refine Submodule.span_induction (p := fun w _ => w y = w x) ?_ (by simp)
      (fun u v _ _ hu hv => by simp [hu, hv]) (fun a u _ hu => by simp [hu]) hw
    intro g hg; exact h g (mem_union_left _ hg)

/-- Step 2: a functional is fixed in the cell of `x` iff it lies in `W_β ⊔ span D`. -/
theorem fixed_iff_mem (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x : V} (hx : x ∈ supp D c)
    (l : Dual K V) :
    Fixed D c P l x ↔ l ∈ leafOf P x ⊔ Submodule.span K (D : Set (Dual K V)) := by
  obtain ⟨G, hG⟩ := leafOf_fg P x
  constructor
  · intro h
    have := mem_span_of_const (G ∪ D) x l fun y hy =>
      h y ((cell_eq_solutions D c P hBC hx G hG y).2 hy)
    rwa [coe_union, Submodule.span_union, ← hG] at this
  · intro h y hy
    have hy' := (cell_eq_solutions D c P hBC hx G hG y).1 hy
    have hmem : l ∈ Submodule.span K ((G ∪ D : Finset (Dual K V)) : Set (Dual K V)) := by
      rwa [coe_union, Submodule.span_union, ← hG]
    refine Submodule.span_induction (p := fun w _ => w y = w x) ?_ (by simp)
      (fun u v _ _ hu hv => by simp [hu, hv]) (fun a u _ hu => by simp [hu]) hmem
    intro g hg; exact hy' g hg

/-! ### Step 3: `Z` and `X` are not both fixed -/

variable (β : Dual K V →ₗ[K] Dual K V →ₗ[K] K)

/-- Step 3 (an instance of `OICopy1.pairing_of_mem_sup`). -/
theorem not_both_fixed (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (P : Proto K V) (hR : Reciprocal β P)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x : V} (hx : x ∈ supp D c) :
    ¬ (Fixed D c P Z x ∧ Fixed D c P X x) := by
  rintro ⟨hZ, hX⟩
  rw [fixed_iff_mem D c P hBC hx] at hZ hX
  obtain ⟨j₁, hj₁, j₂, hj₂, he⟩ := OICopy1.pairing_of_mem_sup β (leafOf_commute β P hR x)
    (fun j hj => OICopy1.span_pairing_zero β (s := {Z}) (t := (D : Set (Dual K V)))
      (by rintro _ rfl d hd; exact (hDZX d hd).1) Z (Submodule.mem_span_singleton_self Z) j hj)
    (fun j hj => OICopy1.span_pairing_zero β (s := (D : Set (Dual K V))) (t := {X})
      (by rintro d hd _ rfl; exact (hDZX d hd).2.2.2) j hj X (Submodule.mem_span_singleton_self X))
    hZ hX
  have h0 := OICopy1.span_pairing_zero β (s := (D : Set (Dual K V))) (t := (D : Set (Dual K V)))
    (fun a ha b hb => hDD a ha b hb) j₁ hj₁ j₂ hj₂
  exact hZX (by rw [he, h0, neg_zero])

/-! ### Equidistribution in a cell -/

section Cells

variable (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V)

theorem cell_self {x : V} (hx : x ∈ supp D c) : x ∈ cell D c P x := by
  simp [cell, hx]

theorem cell_eq_of_mem {x y : V} (hy : y ∈ cell D c P x) : cell D c P y = cell D c P x := by
  simp only [cell, mem_filter] at hy ⊢
  ext z; simp [hy.2]

theorem fixed_congr {l : Dual K V} {x y : V} (hx : x ∈ supp D c) (hy : y ∈ cell D c P x) :
    Fixed D c P l y ↔ Fixed D c P l x := by
  unfold Fixed
  rw [cell_eq_of_mem D c P hy]
  constructor
  · intro h z hz; rw [h z hz, ← h x (cell_self D c P hx)]
  · intro h z hz; rw [h z hz, h y hy]

/-- Translating by a vector on which every cut-out functional vanishes preserves the cell. -/
theorem cell_translate (_hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P)
    {x : V} (_hx : x ∈ supp D c) {u : V} (hu : ∀ y ∈ cell D c P x, y + u ∈ cell D c P x)
    (hu' : ∀ y ∈ cell D c P x, y - u ∈ cell D c P x) (φ : V →ₗ[K] (K × K)) (z : K × K) :
    ((cell D c P x).filter (fun y => φ y = z)).card =
      ((cell D c P x).filter (fun y => φ y = z + φ u)).card := by
  apply card_nbij' (fun y => y + u) (fun y => y - u)
  · intro y hy
    simp only [coe_filter, Set.mem_ofPred_eq] at hy ⊢
    exact ⟨hu y hy.1, by rw [map_add, hy.2]⟩
  · intro y hy
    simp only [coe_filter, Set.mem_ofPred_eq] at hy ⊢
    exact ⟨hu' y hy.1, by rw [map_sub, hy.2, add_sub_cancel_right]⟩
  · intro y _; simp
  · intro y _; simp

/-- The difference of two points of a cell keeps the cell (both directions). -/
theorem cell_shift (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P)
    {x : V} (hx : x ∈ supp D c) {y₁ y₂ : V} (h₁ : y₁ ∈ cell D c P x) (h₂ : y₂ ∈ cell D c P x)
    (s : K) : ∀ y ∈ cell D c P x, y + s • (y₂ - y₁) ∈ cell D c P x := by
  obtain ⟨G, hG⟩ := leafOf_fg P x
  have e := cell_eq_solutions D c P hBC hx G hG
  intro y hy
  rw [e] at hy h₁ h₂ ⊢
  intro g hg
  rw [map_add, map_smul, map_sub, hy g hg, h₁ g hg, h₂ g hg, sub_self, smul_zero, add_zero]

/-- Fibres of `(Z, X)` over the image of a cell all have the same size. -/
theorem fibre_card_eq (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P)
    {x : V} (hx : x ∈ supp D c) (φ : V →ₗ[K] (K × K)) {y₁ y₂ : V}
    (h₁ : y₁ ∈ cell D c P x) (h₂ : y₂ ∈ cell D c P x) :
    ((cell D c P x).filter (fun y => φ y = φ y₁)).card =
      ((cell D c P x).filter (fun y => φ y = φ y₂)).card := by
  have hp := cell_shift D c P hBC hx h₁ h₂ 1
  have hm := cell_shift D c P hBC hx h₁ h₂ (-1)
  simp only [one_smul, neg_one_smul, ← sub_eq_add_neg] at hp hm
  rw [cell_translate D c P hBC hx hp hm φ (φ y₁)]
  congr 2; funext y; rw [map_sub]; congr 1; abel

/-- A functional not fixed in a cell takes every value on exactly `|cell| / q` points. -/
theorem fibre_card_mul (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P)
    {x : V} (hx : x ∈ supp D c) (l : Dual K V) (hnf : ¬ Fixed D c P l x) (k : K) :
    ((cell D c P x).filter (fun y => l y = k)).card * Fintype.card K = (cell D c P x).card := by
  classical
  obtain ⟨y₀, hy₀, hne⟩ : ∃ y₀ ∈ cell D c P x, l y₀ ≠ l x := by
    by_contra h; exact hnf fun y hy => by_contra fun h' => h ⟨y, hy, h'⟩
  set u : V := (l y₀ - l x)⁻¹ • (y₀ - x)
  have hlu : l u = 1 := by
    simp only [u, map_smul, map_sub, smul_eq_mul]
    exact inv_mul_cancel₀ (sub_ne_zero.2 hne)
  have hcell : ∀ s : K, ∀ y ∈ cell D c P x, y + s • u ∈ cell D c P x := by
    intro s y hy
    have := cell_shift D c P hBC hx (cell_self D c P hx) hy₀ (s * (l y₀ - l x)⁻¹) y hy
    simpa [u, smul_smul] using this
  -- every fibre has the size of the fibre over `k`
  have heq : ∀ k' : K, ((cell D c P x).filter (fun y => l y = k')).card =
      ((cell D c P x).filter (fun y => l y = k)).card := by
    intro k'
    apply card_nbij' (fun y => y + (k - k') • u) (fun y => y + (k' - k) • u)
    · intro y hy
      simp only [coe_filter, Set.mem_ofPred_eq] at hy ⊢
      refine ⟨hcell _ y hy.1, ?_⟩
      rw [map_add, map_smul, hlu, hy.2, smul_eq_mul, mul_one]; ring
    · intro y hy
      simp only [coe_filter, Set.mem_ofPred_eq] at hy ⊢
      refine ⟨hcell _ y hy.1, ?_⟩
      rw [map_add, map_smul, hlu, hy.2, smul_eq_mul, mul_one]; ring
    · intro y _; simp only [add_assoc, ← add_smul]; simp
    · intro y _; simp only [add_assoc, ← add_smul]; simp
  have hsum := card_eq_sum_card_fiberwise (f := l) (s := cell D c P x) (t := univ)
    (fun _ _ => mem_univ _)
  rw [hsum, sum_congr rfl (fun k' _ => heq k'), sum_const, card_univ, smul_eq_mul, mul_comm]

end Cells

/-! ### Posterior form -/

/-- In every cell, the law of `(Z, X)` is uniform on its image, which has `q` or `q²` points: a
line `ζ Z + ξ X = const` or the plane. -/
theorem posterior_form (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (P : Proto K V) (hR : Reciprocal β P)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x : V} (hx : x ∈ supp D c) :
    (((cell D c P x).image (LinearMap.prod Z X)).card = Fintype.card K ∨
      ((cell D c P x).image (LinearMap.prod Z X)).card = Fintype.card K ^ 2) ∧
    ∀ z ∈ (cell D c P x).image (LinearMap.prod Z X),
      ((cell D c P x).filter (fun y => LinearMap.prod Z X y = z)).card *
        ((cell D c P x).image (LinearMap.prod Z X)).card = (cell D c P x).card := by
  classical
  set φ : V →ₗ[K] (K × K) := LinearMap.prod Z X with hφ
  obtain ⟨G, hG⟩ := leafOf_fg P x
  have e := cell_eq_solutions D c P hBC hx G hG
  let U : Submodule K V := ⨅ g ∈ G ∪ D, LinearMap.ker g
  have hcellU : ∀ y, y ∈ cell D c P x ↔ y - x ∈ U := by
    intro y
    rw [e]
    simp only [U, Submodule.mem_iInf, LinearMap.mem_ker, map_sub, sub_eq_zero]
  set S : Submodule K (K × K) := U.map φ
  -- `|I| = |S|`
  have hI : ((cell D c P x).image φ).card = (univ.filter (fun w => w ∈ S)).card := by
    apply card_nbij' (fun z => z - φ x) (fun w => w + φ x)
    · intro z hz
      simp only [coe_image, Set.mem_image, mem_coe] at hz
      obtain ⟨y, hy, rfl⟩ := hz
      simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq]
      exact ⟨y - x, (hcellU y).1 hy, by simp [map_sub]⟩
    · intro w hw
      simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hw
      obtain ⟨u, hu, rfl⟩ := Submodule.mem_map.1 hw
      simp only [coe_image, Set.mem_image, mem_coe]
      exact ⟨x + u, (hcellU _).2 (by simpa using hu), by simp [add_comm]⟩
    · intro z _; simp
    · intro w _; simp
  have hS : (univ.filter (fun w => w ∈ S)).card = Fintype.card K ^ finrank K S := by
    rw [← Module.card_eq_pow_finrank (K := K) (V := S), Fintype.card_subtype]
  have hle : finrank K S ≤ 2 := by
    have := Submodule.finrank_le S
    rwa [Module.finrank_prod, Module.finrank_self] at this
  have hne : finrank K S ≠ 0 := by
    intro h0
    have hbot : S = ⊥ := Submodule.finrank_eq_zero.1 h0
    apply not_both_fixed β Z X hZX D c hDD hDZX P hR hBC hx
    have hk : ∀ y ∈ cell D c P x, φ y = φ x := by
      intro y hy
      have hm : φ (y - x) ∈ S := Submodule.mem_map_of_mem ((hcellU y).1 hy)
      rw [hbot, Submodule.mem_bot, map_sub, sub_eq_zero] at hm
      exact hm
    refine ⟨fun y hy => ?_, fun y hy => ?_⟩
    · have := congrArg Prod.fst (hk y hy); simpa [hφ] using this
    · have := congrArg Prod.snd (hk y hy); simpa [hφ] using this
  refine ⟨?_, ?_⟩
  · rw [hI, hS]
    have : finrank K S = 1 ∨ finrank K S = 2 := by omega
    rcases this with h | h <;> rw [h] <;> simp
  · intro z hz
    obtain ⟨y₁, hy₁, rfl⟩ := mem_image.1 hz
    have hsum := card_eq_sum_card_image φ (cell D c P x)
    rw [hsum, sum_congr rfl (fun z' hz' => ?_), sum_const, smul_eq_mul, mul_comm]
    obtain ⟨y₂, hy₂, rfl⟩ := mem_image.1 hz'
    exact fibre_card_eq D c P hBC hx φ hy₂ hy₁

/-! ### Step 4: success probabilities and gains -/

section Gains

variable (D : Finset (Dual K V)) (c : Dual K V → K) (P : Proto K V)

instance (l : Dual K V) (x : V) : Decidable (Fixed D c P l x) := by
  unfold Fixed; infer_instance

/-- Success probability of the decoder `g` for `l` under the uniform prior on `N`. -/
noncomputable def succ (l : Dual K V) (g : List K → K) : ℝ :=
  (((supp D c).filter (fun x => g (run P x) = l x)).card : ℝ) / (supp D c).card

/-- Weight of the cells in which `l` is fixed. -/
noncomputable def pFix (l : Dual K V) : ℝ :=
  (((supp D c).filter (fun x => Fixed D c P l x)).card : ℝ) / (supp D c).card

/-- The gain `(q P - 1) / (q - 1)`. -/
noncomputable def gain (p : ℝ) : ℝ := ((Fintype.card K : ℝ) * p - 1) / ((Fintype.card K : ℝ) - 1)

theorem one_lt_card : 1 < Fintype.card K := Fintype.one_lt_card

/-- One cell: `q · #{y | k = l y} ≤ ∑ (q [fixed] + [not fixed])`, with equality when `k` is the
fixed value of a fixed `l`, and always when `l` is not fixed. -/
theorem cell_count (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) {x₀ : V}
    (hx₀ : x₀ ∈ supp D c) (l : Dual K V) (k : K) :
    ((Fintype.card K : ℝ) * ((cell D c P x₀).filter (fun y => k = l y)).card ≤
      ∑ y ∈ cell D c P x₀, ((Fintype.card K : ℝ) * (if Fixed D c P l y then 1 else 0) +
        (if Fixed D c P l y then 0 else 1))) ∧
    ((Fixed D c P l x₀ → k = l x₀) →
      (Fintype.card K : ℝ) * ((cell D c P x₀).filter (fun y => k = l y)).card =
      ∑ y ∈ cell D c P x₀, ((Fintype.card K : ℝ) * (if Fixed D c P l y then 1 else 0) +
        (if Fixed D c P l y then 0 else 1))) := by
  classical
  have hfix : ∀ y ∈ cell D c P x₀, (Fixed D c P l y ↔ Fixed D c P l x₀) :=
    fun y hy => fixed_congr D c P hx₀ hy
  have hR : ∑ y ∈ cell D c P x₀, ((Fintype.card K : ℝ) * (if Fixed D c P l y then 1 else 0) +
        (if Fixed D c P l y then 0 else 1)) =
      ∑ y ∈ cell D c P x₀, ((Fintype.card K : ℝ) * (if Fixed D c P l x₀ then 1 else 0) +
        (if Fixed D c P l x₀ then 0 else 1)) :=
    sum_congr rfl fun y hy => by simp only [hfix y hy]
  rw [hR]
  have h2 : (cell D c P x₀).filter (fun y => k = l y) =
      (cell D c P x₀).filter (fun y => l y = k) := by
    ext y; simp [eq_comm]
  by_cases hF : Fixed D c P l x₀
  · simp only [hF, if_true, mul_one, add_zero, sum_const, nsmul_eq_mul]
    have hc := card_filter_le (cell D c P x₀) (fun y => k = l y)
    have hq : (0 : ℝ) ≤ Fintype.card K := Nat.cast_nonneg _
    refine ⟨?_, fun hk => ?_⟩
    · rw [mul_comm ((cell D c P x₀).card : ℝ)]
      exact mul_le_mul_of_nonneg_left (by exact_mod_cast hc) hq
    · have : (cell D c P x₀).filter (fun y => k = l y) = cell D c P x₀ :=
        filter_true_of_mem fun y hy => by rw [hk trivial, hF y hy]
      rw [this, mul_comm]
  · simp only [hF, if_false, mul_zero, zero_add, sum_const, nsmul_eq_mul, mul_one]
    have := fibre_card_mul D c P hBC hx₀ l hF k
    have e : (Fintype.card K : ℝ) * ((cell D c P x₀).filter (fun y => k = l y)).card =
        (cell D c P x₀).card := by
      rw [h2, mul_comm]; exact_mod_cast this
    exact ⟨le_of_eq e, fun _ => e⟩

/-- The per-cell count, summed: `q S ≤ q F + (|N| - F)`, with equality for a decoder that reads
the fixed value where `l` is fixed. -/
theorem count_le (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V)
    (g : List K → K) :
    (Fintype.card K : ℝ) * ∑ x ∈ supp D c, (if g (run P x) = l x then (1 : ℝ) else 0) ≤
      ∑ x ∈ supp D c, ((Fintype.card K : ℝ) * (if Fixed D c P l x then 1 else 0) +
        (if Fixed D c P l x then 0 else 1)) := by
  classical
  have hmaps : ∀ x ∈ supp D c, run P x ∈ (supp D c).image (run P) :=
    fun x hx => mem_image_of_mem _ hx
  rw [← sum_fiberwise_of_maps_to hmaps, ← sum_fiberwise_of_maps_to hmaps, mul_sum]
  refine sum_le_sum fun o ho => ?_
  obtain ⟨x₀, hx₀, rfl⟩ := mem_image.1 ho
  have hL : ∑ y ∈ (supp D c).filter (fun y => run P y = run P x₀),
      (if g (run P y) = l y then (1 : ℝ) else 0) =
      (((cell D c P x₀).filter (fun y => g (run P x₀) = l y)).card : ℝ) := by
    rw [natCast_card_filter]
    exact sum_congr rfl fun y hy => by rw [(mem_filter.1 hy).2]
  rw [hL]
  exact (cell_count D c P hBC hx₀ l (g (run P x₀))).1

theorem count_opt (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V) :
    ∃ g : List K → K,
    (Fintype.card K : ℝ) * ∑ x ∈ supp D c, (if g (run P x) = l x then (1 : ℝ) else 0) =
      ∑ x ∈ supp D c, ((Fintype.card K : ℝ) * (if Fixed D c P l x then 1 else 0) +
        (if Fixed D c P l x then 0 else 1)) := by
  classical
  let g : List K → K := fun o => if h : ∃ x ∈ supp D c, run P x = o then l h.choose else 0
  refine ⟨g, ?_⟩
  have hmaps : ∀ x ∈ supp D c, run P x ∈ (supp D c).image (run P) :=
    fun x hx => mem_image_of_mem _ hx
  rw [← sum_fiberwise_of_maps_to hmaps, ← sum_fiberwise_of_maps_to hmaps, mul_sum]
  refine sum_congr rfl fun o ho => ?_
  obtain ⟨x₀, hx₀, rfl⟩ := mem_image.1 ho
  have hL : ∑ y ∈ (supp D c).filter (fun y => run P y = run P x₀),
      (if g (run P y) = l y then (1 : ℝ) else 0) =
      (((cell D c P x₀).filter (fun y => g (run P x₀) = l y)).card : ℝ) := by
    rw [natCast_card_filter]
    exact sum_congr rfl fun y hy => by rw [(mem_filter.1 hy).2]
  rw [hL]
  refine (cell_count D c P hBC hx₀ l (g (run P x₀))).2 fun hF => ?_
  have hex : ∃ x ∈ supp D c, run P x = run P x₀ := ⟨x₀, hx₀, rfl⟩
  have hc : hex.choose ∈ cell D c P x₀ := by
    simp only [cell, mem_filter]; exact hex.choose_spec
  simp only [g, dif_pos hex]
  exact hF _ hc

theorem sum_split (l : Dual K V) :
    ∑ x ∈ supp D c, ((Fintype.card K : ℝ) * (if Fixed D c P l x then 1 else 0) +
        (if Fixed D c P l x then 0 else 1)) =
      (Fintype.card K : ℝ) * ((supp D c).filter (fun x => Fixed D c P l x)).card +
        ((supp D c).card - ((supp D c).filter (fun x => Fixed D c P l x)).card) := by
  rw [sum_add_distrib, ← mul_sum, ← natCast_card_filter]
  have h := natCast_card_filter (R := ℝ) (fun x => ¬ Fixed D c P l x) (supp D c)
  simp only [ite_not] at h
  rw [← h]
  have := card_filter_add_card_filter_not (s := supp D c) (fun x => Fixed D c P l x)
  have h' : ((((supp D c).filter (fun x => Fixed D c P l x)).card : ℝ) +
      ((supp D c).filter (fun x => ¬ Fixed D c P l x)).card) = (supp D c).card := by
    exact_mod_cast this
  linarith

/-- Optimal success probability, upper bound: `P_l(g) ≤ p_l + (1 - p_l) / q`. -/
theorem succ_le (hN : (supp D c).Nonempty)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V)
    (g : List K → K) :
    succ D c P l g ≤ pFix D c P l + (1 - pFix D c P l) / Fintype.card K := by
  have hq : (0 : ℝ) < Fintype.card K := by exact_mod_cast Fintype.card_pos
  have hn : (0 : ℝ) < (supp D c).card := by exact_mod_cast hN.card_pos
  have h := count_le D c P hBC l g
  rw [sum_split, ← natCast_card_filter] at h
  unfold succ pFix
  generalize (((supp D c).filter (fun x => g (run P x) = l x)).card : ℝ) = A at h ⊢
  generalize (((supp D c).filter (fun x => Fixed D c P l x)).card : ℝ) = F at h ⊢
  generalize ((supp D c).card : ℝ) = n at h hn ⊢
  generalize (Fintype.card K : ℝ) = q at h hq ⊢
  rw [show F / n + (1 - F / n) / q = (q * F + (n - F)) / (q * n) by field_simp,
    div_le_div_iff₀ hn (by positivity)]
  nlinarith [h]

/-- Optimal success probability, attained. -/
theorem succ_opt (hN : (supp D c).Nonempty)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V) :
    ∃ g, succ D c P l g = pFix D c P l + (1 - pFix D c P l) / Fintype.card K := by
  have hq : (0 : ℝ) < Fintype.card K := by exact_mod_cast Fintype.card_pos
  have hn : (0 : ℝ) < (supp D c).card := by exact_mod_cast hN.card_pos
  obtain ⟨g, h⟩ := count_opt D c P hBC l
  refine ⟨g, ?_⟩
  rw [sum_split, ← natCast_card_filter] at h
  unfold succ pFix
  generalize (((supp D c).filter (fun x => g (run P x) = l x)).card : ℝ) = A at h ⊢
  generalize (((supp D c).filter (fun x => Fixed D c P l x)).card : ℝ) = F at h ⊢
  generalize ((supp D c).card : ℝ) = n at h hn ⊢
  generalize (Fintype.card K : ℝ) = q at h hq ⊢
  rw [show F / n + (1 - F / n) / q = (q * F + (n - F)) / (q * n) by field_simp,
    div_eq_div_iff (ne_of_gt hn) (by positivity)]
  linear_combination n * h

/-- `g_l ≤ p_l` for every decoder, with equality for the optimal one. -/
theorem gain_le (hN : (supp D c).Nonempty)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V)
    (g : List K → K) : gain (K := K) (succ D c P l g) ≤ pFix D c P l := by
  have hq1 : (1 : ℝ) < Fintype.card K := by exact_mod_cast (one_lt_card (K := K))
  have h := succ_le D c P hN hBC l g
  unfold gain
  rw [div_le_iff₀ (by linarith)]
  have hq : (0 : ℝ) < Fintype.card K := by linarith
  have : (Fintype.card K : ℝ) * succ D c P l g ≤
      (Fintype.card K : ℝ) * (pFix D c P l + (1 - pFix D c P l) / Fintype.card K) :=
    mul_le_mul_of_nonneg_left h hq.le
  rw [mul_add, mul_div_cancel₀ _ (ne_of_gt hq)] at this
  nlinarith [this]

theorem gain_opt (hN : (supp D c).Nonempty)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (l : Dual K V) :
    ∃ g, gain (K := K) (succ D c P l g) = pFix D c P l := by
  obtain ⟨g, h⟩ := succ_opt D c P hN hBC l
  refine ⟨g, ?_⟩
  have hq1 : (1 : ℝ) < Fintype.card K := by exact_mod_cast (one_lt_card (K := K))
  have hq : (0 : ℝ) < Fintype.card K := by linarith
  unfold gain
  rw [h, div_eq_iff (by linarith)]
  field_simp
  ring

end Gains

/-- `p_Z + p_X ≤ 1`: the cells fixing `Z` and those fixing `X` are disjoint (step 3). -/
theorem pFix_add_le (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (P : Proto K V) (hR : Reciprocal β P)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) :
    pFix D c P Z + pFix D c P X ≤ 1 := by
  classical
  unfold pFix
  rcases (supp D c).eq_empty_or_nonempty with h | hN
  · simp [h]
  have hn : (0 : ℝ) < (supp D c).card := by exact_mod_cast hN.card_pos
  rw [← add_div, div_le_one hn]
  have hdisj : Disjoint ((supp D c).filter (fun x => Fixed D c P Z x))
      ((supp D c).filter (fun x => Fixed D c P X x)) := by
    rw [disjoint_filter]
    intro x hx h1 h2
    exact not_both_fixed β Z X hZX D c hDD hDZX P hR hBC hx ⟨h1, h2⟩
  have := card_union_of_disjoint hdisj
  have hsub : (supp D c).filter (fun x => Fixed D c P Z x) ∪
      (supp D c).filter (fun x => Fixed D c P X x) ⊆ supp D c :=
    union_subset (filter_subset _ _) (filter_subset _ _)
  have := card_le_card hsub
  exact_mod_cast (by omega : ((supp D c).filter (fun x => Fixed D c P Z x)).card +
    ((supp D c).filter (fun x => Fixed D c P X x)).card ≤ (supp D c).card)

/-- **Theorem G.** Under (H1)–(H4) and the branch clause, for every pair of decoders,
`gain_Z + gain_X ≤ 1`; the optimal gains are `p_Z` and `p_X` (`gain_opt`). -/
theorem theorem_G (Z X : Dual K V) (hZX : β Z X ≠ 0) (D : Finset (Dual K V))
    (c : Dual K V → K) (hN : (supp D c).Nonempty) (hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0)
    (hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0)
    (P : Proto K V) (hR : Reciprocal β P)
    (hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P) (g g' : List K → K) :
    gain (K := K) (succ D c P Z g) + gain (K := K) (succ D c P X g') ≤ 1 :=
  le_trans (add_le_add (gain_le D c P hN hBC Z g) (gain_le D c P hN hBC X g'))
    (pFix_add_le β Z X hZX D c hDD hDZX P hR hBC)

/-! ### Step 5: mixtures and randomized protocols -/

/-- One component of a mixture: a commuting sharp set and a protocol meeting the hypotheses. -/
structure Comp (Z X : Dual K V) where
  D : Finset (Dual K V)
  c : Dual K V → K
  P : Proto K V
  hN : (supp D c).Nonempty
  hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0
  hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0
  hR : Reciprocal β P
  hBC : BranchClause (Submodule.span K (D : Set (Dual K V))) P

theorem gain_mix {ι : Type} [Fintype ι] (w : ι → ℝ) (hw : ∑ k, w k = 1) (s : ι → ℝ) :
    gain (K := K) (∑ k, w k * s k) = ∑ k, w k * gain (K := K) (s k) := by
  have hq1 : (1 : ℝ) < Fintype.card K := by exact_mod_cast (one_lt_card (K := K))
  unfold gain
  have e : ∀ k, w k * (((Fintype.card K : ℝ) * s k - 1) / ((Fintype.card K : ℝ) - 1)) =
      (w k * ((Fintype.card K : ℝ) * s k) - w k) / ((Fintype.card K : ℝ) - 1) :=
    fun k => by ring
  rw [sum_congr rfl (fun k _ => e k), ← sum_div, sum_sub_distrib, hw, mul_sum]
  congr 2
  exact sum_congr rfl fun k _ => by ring

/-- **Theorem G for mixtures and randomized protocols.** Each component `k` (weight `w k`) has
its own commuting sharp set and protocol; the decoder may use `k` (told) or not (`g k` constant in
`k`). The success probability of the mixture is the weighted sum, and `gain_Z + gain_X ≤ 1`. -/
theorem theorem_G_mixture (Z X : Dual K V) (hZX : β Z X ≠ 0) {ι : Type} [Fintype ι]
    (w : ι → ℝ) (hw0 : ∀ k, 0 ≤ w k) (hw : ∑ k, w k = 1) (C : ι → Comp β Z X)
    (g g' : ι → List K → K) :
    gain (K := K) (∑ k, w k * succ (C k).D (C k).c (C k).P Z (g k)) +
      gain (K := K) (∑ k, w k * succ (C k).D (C k).c (C k).P X (g' k)) ≤ 1 := by
  rw [gain_mix w hw, gain_mix w hw, ← sum_add_distrib]
  calc ∑ k, (w k * gain (K := K) (succ (C k).D (C k).c (C k).P Z (g k)) +
        w k * gain (K := K) (succ (C k).D (C k).c (C k).P X (g' k)))
      ≤ ∑ k, w k * 1 := sum_le_sum fun k _ => by
        rw [← mul_add]
        exact mul_le_mul_of_nonneg_left
          (theorem_G β Z X hZX (C k).D (C k).c (C k).hN (C k).hDD (C k).hDZX (C k).P (C k).hR
            (C k).hBC (g k) (g' k)) (hw0 k)
    _ = 1 := by simp [hw]

end TheoremG

#print axioms TheoremG.Proto.run_eq_iff
#print axioms TheoremG.mem_span_of_const
#print axioms TheoremG.cell_eq_solutions
#print axioms TheoremG.fixed_iff_mem
#print axioms TheoremG.not_both_fixed
#print axioms TheoremG.fibre_card_mul
#print axioms TheoremG.posterior_form
#print axioms TheoremG.succ_le
#print axioms TheoremG.succ_opt
#print axioms TheoremG.gain_le
#print axioms TheoremG.gain_opt
#print axioms TheoremG.pFix_add_le
#print axioms TheoremG.theorem_G
#print axioms TheoremG.theorem_G_mixture
