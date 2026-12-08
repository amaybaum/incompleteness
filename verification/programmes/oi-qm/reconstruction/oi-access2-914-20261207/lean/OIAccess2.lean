import OIAccess

/-!
# OI-ACCESS-2: readiness laws and operational nonclassicality

On top of `OIAccess`:

* T1a (`T1a`): a finite ontic model (preparation laws `D`, responses `E` with values in
  `[0, 1]`, table `T = D Eᵀ`) whose rows of `D` satisfy every linear relation among the rows of
  `T`, and whose responses satisfy every linear relation among the columns of `T`, gives a
  simplex embedding of `T` (`SimplexEmb`): linear maps on the state and effect spans into the
  simplex and the unit cube reproducing `T`.
* T1b (`T1b_i`, `T1b_ii`): the preparation-side condition is not necessary (two ontic states
  with equal responses); without it embeddability can fail (the square bit as class C, M = 2,
  k = 1), by a linear inequality valid for every simplex embedding (`sq_ineq`).
* T1c (`T1c_refuted`): native preparation descent (every row relation of `T` holds among the
  rows of `D`) alone does not give a simplex embedding: a four-state counterexample.
* T1d (`points_descent`, `T1d`): a fragment containing every point preparation and every point
  effect meets both hypotheses of T1a; in class U at the capacity of `A1_extend` the record
  readout effects are the point indicators and the record-conditioned rest states are distinct
  points.
* T2 (`C_joint_mp`, `C_joint_mpr`, `C_excl_mp`, `C_excl_mpr`, `C_excl_vacuous`): in class C
  (register cells ready at zero, system `Fin M → Bool`, every cell permutation available), joint
  access and necessary exclusion are support conditions; `ring_closure` and `star_closure`
  identify the edge-swap families of rings and stars with every cell permutation.

Not claimed: any physical support for a readiness law; any statement about quantum structure.
-/

namespace OIAccess2

open Finset OIAccess

/-! ### Simplex embeddings and T1a -/

section Embedding

variable {S F : Type*} [Fintype S] [Fintype F] [DecidableEq S] [DecidableEq F]

/-- Column `e` of a table. -/
def colT (T : S → F → ℝ) (e : F) : S → ℝ := fun s => T s e

/-- A simplex embedding of the table `T` into the carrier `Λ`: a linear map `ι` on the state
space (states are the rows `T s`) into the simplex and a linear map `κ` on the effect space
(effects are the columns) into the unit cube, with `⟨κ e, ι s⟩ = T s e`. -/
def SimplexEmb (T : S → F → ℝ) (Λ : Type*) [Fintype Λ] : Prop :=
  ∃ ι : (F → ℝ) →ₗ[ℝ] (Λ → ℝ), ∃ κ : (S → ℝ) →ₗ[ℝ] (Λ → ℝ),
    (∀ s l, 0 ≤ ι (T s) l) ∧ (∀ s, ∑ l, ι (T s) l = 1) ∧
    (∀ e l, 0 ≤ κ (colT T e) l ∧ κ (colT T e) l ≤ 1) ∧
    ∀ s e, ∑ l, κ (colT T e) l * ι (T s) l = T s e

/-- The table of an ontic model. -/
def tab {Λ : Type*} [Fintype Λ] (D : S → Λ → ℝ) (E : F → Λ → ℝ) : S → F → ℝ :=
  fun s e => ∑ l, D s l * E e l

/-- Every linear relation among the rows of `T` holds among the rows of `D`. -/
def PrepDesc {Λ : Type*} [Fintype Λ] (D : S → Λ → ℝ) (T : S → F → ℝ) : Prop :=
  ∀ c : S → ℝ, ∑ s, c s • T s = 0 → ∑ s, c s • D s = 0

/-- Every linear relation among the columns of `T` holds among the responses `E`. -/
def EffDesc {Λ : Type*} [Fintype Λ] (E : F → Λ → ℝ) (T : S → F → ℝ) : Prop :=
  ∀ c : F → ℝ, ∑ e, c e • colT T e = 0 → ∑ e, c e • E e = 0

/-- A linear map whose kernel contains that of `A` factors through `A`. -/
theorem factor {U V W : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] (A : U →ₗ[ℝ] V) (B : U →ₗ[ℝ] W)
    (h : LinearMap.ker A ≤ LinearMap.ker B) : ∃ C : V →ₗ[ℝ] W, ∀ u, C (A u) = B u := by
  obtain ⟨g, hg⟩ := LinearMap.exists_extend
    (((LinearMap.ker A).liftQ B h).comp (A.quotKerEquivRange.symm : LinearMap.range A →ₗ[ℝ] _))
  refine ⟨g, fun u => ?_⟩
  have := congrArg (fun φ => φ ⟨A u, LinearMap.mem_range_self A u⟩) hg
  simp only [LinearMap.comp_apply, Submodule.subtype_apply] at this
  rw [this]
  simp [LinearMap.quotKerEquivRange_symm_apply_image]

/-- A family with relation-preserving images has a linear map sending each member to its
image. -/
theorem lin_of_desc {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
    {I : Type*} [Fintype I] [DecidableEq I] (v : I → V) (w : I → W)
    (h : ∀ c : I → ℝ, ∑ i, c i • v i = 0 → ∑ i, c i • w i = 0) :
    ∃ C : V →ₗ[ℝ] W, ∀ i, C (v i) = w i := by
  obtain ⟨C, hC⟩ := factor (Fintype.linearCombination ℝ v) (Fintype.linearCombination ℝ w)
    (fun c hc => by
      simp only [LinearMap.mem_ker, Fintype.linearCombination_apply] at hc ⊢
      exact h c hc)
  exact ⟨C, fun i => by simpa using hC (Pi.single i 1)⟩

/-- **T1a (sufficiency).** -/
theorem T1a {Λ : Type*} [Fintype Λ] (D : S → Λ → ℝ) (E : F → Λ → ℝ)
    (hD0 : ∀ s l, 0 ≤ D s l) (hD1 : ∀ s, ∑ l, D s l = 1) (hE : ∀ e l, 0 ≤ E e l ∧ E e l ≤ 1)
    (hP : PrepDesc D (tab D E)) (hM : EffDesc E (tab D E)) : SimplexEmb (tab D E) Λ := by
  obtain ⟨ι, hι⟩ := lin_of_desc (tab D E) D hP
  obtain ⟨κ, hκ⟩ := lin_of_desc (colT (tab D E)) E hM
  refine ⟨ι, κ, fun s l => ?_, fun s => ?_, fun e l => ?_, fun s e => ?_⟩
  · rw [hι]; exact hD0 s l
  · rw [hι]; exact hD1 s
  · rw [hκ]; exact hE e l
  · rw [hι, hκ]; simp only [tab]; exact Finset.sum_congr rfl fun l _ => mul_comm _ _

/-- **T1b (i).** Two ontic states with equal responses: the preparation-side condition fails,
and the table is simplex-embeddable. -/
theorem T1b_i :
    ¬ PrepDesc (fun s : Fin 2 => (Pi.single s 1 : Fin 2 → ℝ))
        (tab (fun s : Fin 2 => (Pi.single s 1 : Fin 2 → ℝ)) (fun _ : Unit => fun _ => 1)) ∧
      SimplexEmb (tab (fun s : Fin 2 => (Pi.single s 1 : Fin 2 → ℝ))
        (fun _ : Unit => fun _ => (1 : ℝ))) (Fin 1) := by
  have hT : ∀ s e, tab (fun s : Fin 2 => (Pi.single s 1 : Fin 2 → ℝ))
      (fun _ : Unit => fun _ => (1 : ℝ)) s e = 1 := by
    intro s e; fin_cases s <;> simp [tab]
  refine ⟨fun h => ?_, ?_⟩
  · have := congrFun (h (fun s => if s = 0 then 1 else -1) (by
      funext e; simp [Fin.sum_univ_two, hT])) 0
    simp [Fin.sum_univ_two] at this
  · refine ⟨(LinearMap.proj () : (Unit → ℝ) →ₗ[ℝ] ℝ).smulRight (fun _ => (1 : ℝ)),
      (LinearMap.proj 0 : (Fin 2 → ℝ) →ₗ[ℝ] ℝ).smulRight (fun _ => (1 : ℝ)),
      fun s l => ?_, fun s => ?_, fun e l => ?_, fun s e => ?_⟩ <;>
      simp [hT, colT]

/-- The square bit: two classical bits, preparations the four points, readouts the single
cells (class C, M = 2, k = 1, with point preparations). Effect `(j, v)`: cell `j` reads `v`. -/
def sqD : Bool × Bool → Bool × Bool → ℝ := fun s l => if l = s then 1 else 0

def sqE : Bool × Bool → Bool × Bool → ℝ := fun e l =>
  if (if e.1 then l.2 else l.1) = e.2 then 1 else 0

/-- The inequality valid for every simplex embedding of a table on the square-bit scenario with
the preparation equivalence `T₀₀ + T₁₁ = T₀₁ + T₁₀`: with `a` = cell 1 reads 0 and `c` = cell 2
reads 0, `1 ≤ (1 - p(a|01)) + p(c|01) + (1 - p(c|00)) + p(a|11)`. -/
theorem sq_ineq (T : Bool × Bool → Bool × Bool → ℝ) {Λ : Type*} [Fintype Λ]
    (heq : T (false, false) + T (true, true) = T (false, true) + T (true, false))
    (h : SimplexEmb T Λ) :
    1 ≤ (1 - T (false, true) (false, false)) + T (false, true) (true, false) +
      (1 - T (false, false) (true, false)) + T (true, true) (false, false) := by
  obtain ⟨ι, κ, h0, h1, hk, hp⟩ := h
  have hμ : ∀ l, ι (T (false, false)) l + ι (T (true, true)) l =
      ι (T (false, true)) l + ι (T (true, false)) l := fun l => by
    have := congrFun (congrArg ι heq) l
    simpa [map_add] using this
  set a := κ (colT T (false, false))
  set c := κ (colT T (true, false))
  have key : ∀ l, ι (T (false, true)) l ≤ (1 - a l) * ι (T (false, true)) l +
      c l * ι (T (false, true)) l + (1 - c l) * ι (T (false, false)) l +
      a l * ι (T (true, true)) l := fun l => by
    have hx := h0 (false, true) l; have hy := h0 (false, false) l
    have hz := h0 (true, true) l; have hw := h0 (true, false) l
    obtain ⟨ha0, ha1⟩ := hk (false, false) l
    obtain ⟨hc0, hc1⟩ := hk (true, false) l
    have e := hμ l
    rcases le_total (a l + c l) 1 with hac | hac
    · nlinarith [mul_nonneg (show 0 ≤ 1 - c l - a l by linarith) hy, mul_nonneg ha0 hw,
        mul_nonneg hc0 hx]
    · nlinarith [mul_nonneg (show 0 ≤ a l + c l - 1 by linarith) hz, mul_nonneg
        (show 0 ≤ 1 - c l by linarith) hw, mul_nonneg (show 0 ≤ 1 - a l by linarith) hx]
  have hs := Finset.sum_le_sum fun l (_ : l ∈ (univ : Finset Λ)) => key l
  simp only [Finset.sum_add_distrib, sub_mul, one_mul, Finset.sum_sub_distrib] at hs
  rw [h1] at hs
  have p1 : ∑ l, a l * ι (T (false, true)) l = _ := hp (false, true) (false, false)
  have p2 : ∑ l, c l * ι (T (false, true)) l = _ := hp (false, true) (true, false)
  have p3 : ∑ l, c l * ι (T (false, false)) l = _ := hp (false, false) (true, false)
  have p4 : ∑ l, a l * ι (T (true, true)) l = _ := hp (true, true) (false, false)
  linarith [h1 (false, false)]

/-- **T1b (ii).** The square bit: the preparation-side condition fails, and no simplex embedding
exists, since the table violates `sq_ineq`. -/
theorem T1b_ii : ¬ PrepDesc sqD (tab sqD sqE) ∧
    ∀ (Λ : Type) [Fintype Λ], ¬ SimplexEmb (tab sqD sqE) Λ := by
  have hT : ∀ s e, tab sqD sqE s e = sqE e s := fun s e => by
    simp [tab, sqD]
  have heq : tab sqD sqE (false, false) + tab sqD sqE (true, true) =
      tab sqD sqE (false, true) + tab sqD sqE (true, false) := by
    funext e; simp only [Pi.add_apply, hT]; rcases e with ⟨_ | _, _ | _⟩ <;> simp [sqE]
  refine ⟨fun h => ?_, fun Λ _ hE => ?_⟩
  · have := congrFun (h (fun s => if s.1 = s.2 then 1 else -1) (by
      funext e; simp only [Fintype.sum_prod_type, Fintype.sum_bool, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, hT, Pi.zero_apply]; rcases e with ⟨_ | _, _ | _⟩ <;>
        simp [sqE])) (false, false)
    simp [Fintype.sum_prod_type, sqD] at this
  · have := sq_ineq _ heq hE
    simp only [hT, sqE] at this
    norm_num at this

/-! ### T1d: points on both sides, and class U at the capacity of `A1_extend` -/

omit [DecidableEq S] [DecidableEq F] in
/-- A fragment whose preparations include every point law and whose effects include every point
indicator meets both hypotheses of T1a. -/
theorem points_descent {X : Type*} [Fintype X] [DecidableEq X] (D : S → X → ℝ)
    (E : F → X → ℝ) (hD : ∀ x, ∃ s, D s = Pi.single x 1) (hE : ∀ x, ∃ e, E e = Pi.single x 1) :
    PrepDesc D (tab D E) ∧ EffDesc E (tab D E) := by
  constructor
  · intro c hc
    funext x
    obtain ⟨e, he⟩ := hE x
    have := congrFun hc e
    simpa [tab, he, Finset.sum_apply, Pi.single_apply, mul_ite] using this
  · intro c hc
    funext x
    obtain ⟨s, hs⟩ := hD x
    have := congrFun hc s
    simpa [tab, colT, hs, Finset.sum_apply, Pi.single_apply] using this

/-- **T1d.** Class U, every bijection available, at the capacity of `A1_extend`: for every ready
state the record readout effects are the point indicators of the rest, and the
record-conditioned rest states are pairwise distinct points; and every fragment containing every
point preparation and every point effect is simplex-embeddable (`points_descent`, `T1a`). -/
theorem T1d {O X C : Type*} [Fintype O] [DecidableEq O] [Fintype X] [DecidableEq X] [Nonempty X]
    [Fintype C] [DecidableEq C] (R : Finset O) (RC : Finset C) (hC : RC.card < Fintype.card C) :
    (∃ m : ℕ, ∃ φ : Equiv.Perm ((O × (Fin m → C)) × X), ∃ dec : O × (Fin m → C) → X,
      ∀ r ∈ ReadyExt R RC m, (∀ x x₀, dec (φ (r, x)).1 = x₀ ↔ x = x₀) ∧
        Function.Injective (fun x => (φ (r, x)).2)) ∧
    ∀ {S F : Type} [Fintype S] [Fintype F] [DecidableEq S] [DecidableEq F] (D : S → X → ℝ)
      (E : F → X → ℝ), (∀ s l, 0 ≤ D s l) → (∀ s, ∑ l, D s l = 1) →
      (∀ e l, 0 ≤ E e l ∧ E e l ≤ 1) → (∀ x, ∃ s, D s = Pi.single x 1) →
      (∀ x, ∃ e, E e = Pi.single x 1) → SimplexEmb (tab D E) X := by
  refine ⟨?_, fun D E h0 h1 hE hD hE' => ?_⟩
  · obtain ⟨m, φ, ⟨dec, hdec⟩, ⟨d', hd'⟩⟩ := A1_extend (X := X) R RC hC
    refine ⟨m, φ, dec, fun r hr => ⟨fun x x₀ => ?_, fun x y hxy => ?_⟩⟩
    · have := hdec (r, x) hr
      simp only [Function.iterate_one, Function.comp, id] at this
      rw [this]
    · have h1 := hd' (r, x) hr
      have h2 := hd' (r, y) hr
      simp only [Function.iterate_one, Function.comp, id] at h1 h2
      simp only at hxy
      rw [← h1, ← h2, hxy]
  · obtain ⟨hP, hM⟩ := points_descent D E hD hE'
    exact T1a D E h0 h1 hE hP hM

/-! ### T1c: native preparation descent alone does not give embeddability -/

/-- The counterexample found first by the exhaustive search of `comp/oi_access2.py`:
`Λ = Fin 4`, preparations uniform on `{0,1}, {0,2}, {1,3}, {2,3}`, measurements
`{0} | {1,2,3}`, `{0,1,2} | {3}`, `{0,1,3} | {2}`. -/
noncomputable def cxD (s l : Fin 4) : ℝ :=
  if (s = 0 ∧ (l = 0 ∨ l = 1)) ∨ (s = 1 ∧ (l = 0 ∨ l = 2)) ∨ (s = 2 ∧ (l = 1 ∨ l = 3)) ∨
    (s = 3 ∧ (l = 2 ∨ l = 3)) then 1 / 2 else 0

noncomputable def cxE (e : Fin 6) (l : Fin 4) : ℝ :=
  if (e = 0 ∧ l = 0) ∨ (e = 1 ∧ l ≠ 0) ∨ (e = 2 ∧ l ≠ 3) ∨ (e = 3 ∧ l = 3) ∨ (e = 4 ∧ l ≠ 2) ∨
    (e = 5 ∧ l = 2) then 1 else 0

/-- **T1c (refuted).** Native preparation descent holds for the counterexample, and its table has
no simplex embedding into any finite carrier: every embedding satisfies
`p(5|1) ≤ p(5|0) + 2 p(0|3) + 2 p(3|1)`, which the table violates (`1/2 ≤ 0`). -/
theorem T1c_refuted : PrepDesc cxD (tab cxD cxE) ∧
    ∀ (Λ : Type) [Fintype Λ], ¬ SimplexEmb (tab cxD cxE) Λ := by
  constructor
  · intro c hc
    have q : ∀ e, ∑ s, c s * tab cxD cxE s e = 0 := fun e => by
      simpa [Finset.sum_apply] using congrFun hc e
    have q0 := q 0; have q3 := q 3; have q5 := q 5
    simp [tab, Fin.sum_univ_four, cxD, cxE] at q0 q3 q5
    norm_num at q0 q3 q5
    funext l
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Fin.sum_univ_four]
    fin_cases l <;> simp [cxD] <;> linarith
  · intro Λ _ ⟨ι, κ, h0, h1, hk, hp⟩
    have heq : tab cxD cxE 0 + tab cxD cxE 3 = tab cxD cxE 1 + tab cxD cxE 2 := by
      funext e; fin_cases e <;> (simp [tab, Fin.sum_univ_four, cxD, cxE]; try norm_num)
    have hc1 : colT (tab cxD cxE) 5 + colT (tab cxD cxE) 4 =
        colT (tab cxD cxE) 0 + colT (tab cxD cxE) 1 := by
      funext s; fin_cases s <;> simp [colT, tab, Fin.sum_univ_four, cxD, cxE]
    have hc2 : (2 : ℝ) • (colT (tab cxD cxE) 0 + colT (tab cxD cxE) 3) =
        colT (tab cxD cxE) 0 + colT (tab cxD cxE) 1 := by
      funext s; fin_cases s <;> simp [colT, tab, Fin.sum_univ_four, cxD, cxE] <;> norm_num
    set μ := fun s => ι (tab cxD cxE s)
    set e := fun f => κ (colT (tab cxD cxE) f)
    have hμ : ∀ l, μ 0 l + μ 3 l = μ 1 l + μ 2 l := fun l => by
      simpa [μ, map_add] using congrFun (congrArg ι heq) l
    have he : ∀ l, e 5 l ≤ 2 * (e 0 l + e 3 l) := fun l => by
      have a1 := congrFun (congrArg κ hc1) l
      have a2 := congrFun (congrArg κ hc2) l
      simp only [map_add, map_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at a1 a2
      have := (hk 4 l).1
      simp only [e]; linarith
    have key : ∀ l, e 5 l * μ 1 l ≤ e 5 l * μ 0 l + 2 * (e 0 l * μ 3 l) +
        2 * (e 3 l * μ 1 l) := fun l => by
      have ha := h0 0 l; have hb := h0 1 l; have hc := h0 2 l; have hd := h0 3 l
      have he0 := (hk 0 l).1; have he3 := (hk 3 l).1; have he5 := (hk 5 l).1
      have hm := hμ l; have hl := he l
      simp only [μ, e] at *
      rcases le_total (ι (tab cxD cxE 1) l) (ι (tab cxD cxE 0) l) with hab | hab
      · nlinarith [mul_le_mul_of_nonneg_left hab he5, mul_nonneg he0 hd, mul_nonneg he3 hb]
      · nlinarith [mul_le_mul_of_nonneg_right hl (sub_nonneg.2 hab), mul_nonneg he0 hc,
          mul_nonneg he3 ha]
    have hs := Finset.sum_le_sum fun l (_ : l ∈ (univ : Finset Λ)) => key l
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum] at hs
    have p1 : ∑ l, e 5 l * μ 1 l = _ := hp 1 5
    have p2 : ∑ l, e 5 l * μ 0 l = _ := hp 0 5
    have p3 : ∑ l, e 0 l * μ 3 l = _ := hp 3 0
    have p4 : ∑ l, e 3 l * μ 1 l = _ := hp 1 3
    simp [tab, cxD, cxE] at p1 p2 p3 p4
    norm_num at p1 p2 p3 p4
    linarith

end Embedding

/-! ### T2: class C -/

section ClassC

variable {k M : ℕ}

/-- The cells: `k` register cells and `M` system cells. -/
abbrev Cell (k M : ℕ) := Fin k ⊕ Fin M

/-- A cell permutation: position `c` receives the content of cell `τ c`. -/
def cellPerm (τ : Equiv.Perm (Cell k M)) (s : (Fin k → Bool) × (Fin M → Bool)) :
    (Fin k → Bool) × (Fin M → Bool) :=
  (fun j => Sum.elim s.1 s.2 (τ (Sum.inl j)), fun i => Sum.elim s.1 s.2 (τ (Sum.inr i)))

/-- Class C family: every cell permutation. -/
def GC (k M : ℕ) : Set ((Fin k → Bool) × (Fin M → Bool) → (Fin k → Bool) × (Fin M → Bool)) :=
  Set.range (cellPerm (k := k) (M := M))

/-- Register cells ready at zero. -/
def R0 (k : ℕ) : Set (Fin k → Bool) := {fun _ => false}

/-- `h` depends only on the system cells in `T`. -/
def DepOn {Q : Type*} (h : (Fin M → Bool) → Q) (T : Finset (Fin M)) : Prop :=
  ∀ x y : Fin M → Bool, (∀ i ∈ T, x i = y i) → h x = h y

/-- The support of `h`: the system cells on which it depends. -/
noncomputable def supp {Q : Type*} (h : (Fin M → Bool) → Q) : Finset (Fin M) := by
  classical exact univ.filter fun i => ¬ DepOn h ({i}ᶜ)

/-- The system cells moved into the register by `τ`. -/
noncomputable def movedIn (τ : Equiv.Perm (Cell k M)) : Finset (Fin M) := by
  classical exact univ.filter fun i => ∃ j, τ (Sum.inl j) = Sum.inr i

theorem depOn_mono {Q : Type*} {h : (Fin M → Bool) → Q} {T U : Finset (Fin M)}
    (hT : DepOn h T) (hTU : T ⊆ U) : DepOn h U := fun x y hxy => hT x y fun i hi => hxy i (hTU hi)

/-- On a full product, `h` depends only on its support (the support is well defined). -/
theorem depOn_supp {Q : Type*} (h : (Fin M → Bool) → Q) : DepOn h (supp h) := by
  classical
  intro x y hxy
  have key : ∀ D : Finset (Fin M), ∀ x : Fin M → Bool, (∀ i, i ∉ D → x i = y i) →
      (∀ i ∈ supp h, x i = y i) → h x = h y := by
    intro D
    induction D using Finset.induction_on with
    | empty => intro x hx _; exact congrArg h (funext fun i => hx i (Finset.notMem_empty i))
    | insert i D hi ih =>
      intro x hx hs
      by_cases hsi : i ∈ supp h
      · exact ih x (fun j hj => by
          by_cases hji : j = i
          · subst hji; exact hs j hsi
          · exact hx j (by simp [hji, hj])) hs
      · have hdep : DepOn h ({i}ᶜ) := by simpa [supp] using hsi
        have h1 : h x = h (Function.update x i (y i)) := hdep _ _ fun j hj => by
          rw [Function.update_of_ne (by simpa using hj)]
        rw [h1]
        exact ih _ (fun j hj => by
          by_cases hji : j = i
          · subst hji; simp
          · rw [Function.update_of_ne hji]; exact hx j (by simp [hji, hj]))
          (fun j hj => by
            by_cases hji : j = i
            · subst hji; simp
            · rw [Function.update_of_ne hji]; exact hs j hj)
  exact key univ x (fun i hi => absurd (Finset.mem_univ i) hi) hxy

theorem depOn_iff {Q : Type*} (h : (Fin M → Bool) → Q) (T : Finset (Fin M)) :
    DepOn h T ↔ supp h ⊆ T := by
  classical
  refine ⟨fun hT i hi => by_contra fun hiT => ?_, fun hs => depOn_mono (depOn_supp h) hs⟩
  have : DepOn h ({i}ᶜ) := depOn_mono hT fun j hj => by
    simp only [Finset.mem_compl, Finset.mem_singleton]; rintro rfl; exact hiT hj
  simp [supp, this] at hi

theorem mem_movedIn {τ : Equiv.Perm (Cell k M)} {i : Fin M} :
    i ∈ movedIn τ ↔ ∃ j, τ (Sum.inl j) = Sum.inr i := by
  classical simp [movedIn]

theorem stays {τ : Equiv.Perm (Cell k M)} {i : Fin M} (hi : i ∉ movedIn τ) :
    ∃ i', τ (Sum.inr i') = Sum.inr i := by
  rcases h : τ.symm (Sum.inr i) with j | i'
  · exact absurd (mem_movedIn.2 ⟨j, by rw [← h]; simp⟩) hi
  · exact ⟨i', by rw [← h]; simp⟩

/-- The register records `h` after `τ` iff `h` depends only on the moved-in cells. -/
theorem rec_iff {Q : Type*} (τ : Equiv.Perm (Cell k M)) (h : (Fin M → Bool) → Q) :
    Rec (cellPerm τ) (R0 k) h ↔ DepOn h (movedIn τ) := by
  classical
  constructor
  · rintro ⟨d, hd⟩ x y hxy
    have h1 := hd ((fun _ => false), x) rfl
    have h2 := hd ((fun _ => false), y) rfl
    simp only [Function.iterate_one, Function.comp] at h1 h2
    rw [← h1, ← h2]
    congr 1
    funext j
    simp only [cellPerm]
    rcases hτ : τ (Sum.inl j) with j' | i
    · rfl
    · exact hxy i (mem_movedIn.2 ⟨j, hτ⟩)
  · intro hdep
    refine ⟨fun r => h fun i => if hi : ∃ j, τ (Sum.inl j) = Sum.inr i then r (Classical.choose hi)
      else false, fun s hs => ?_⟩
    obtain ⟨o, x⟩ := s
    simp only [R0, Set.mem_singleton_iff] at hs
    subst hs
    simp only [Function.iterate_one, Function.comp]
    refine hdep _ _ fun i hi => ?_
    have hi' := mem_movedIn.1 hi
    rw [dif_pos hi']
    simp only [cellPerm, Classical.choose_spec hi', Sum.elim_inr]

/-- `h` survives in the rest after `τ` iff it depends only on the cells not moved in. -/
theorem rest_iff {Q : Type*} (τ : Equiv.Perm (Cell k M)) (h : (Fin M → Bool) → Q) :
    RestHolds (cellPerm τ) (R0 k) h ↔ DepOn h (movedIn τ)ᶜ := by
  classical
  constructor
  · rintro ⟨d, hd⟩ x y hxy
    have h1 := hd ((fun _ => false), x) rfl
    have h2 := hd ((fun _ => false), y) rfl
    simp only [Function.iterate_one, Function.comp] at h1 h2
    rw [← h1, ← h2]
    congr 1
    funext i'
    simp only [cellPerm]
    rcases hτ : τ (Sum.inr i') with j' | i
    · rfl
    · refine hxy i (Finset.mem_compl.2 fun hm => ?_)
      obtain ⟨j, hj⟩ := mem_movedIn.1 hm
      exact absurd (τ.injective (hj.trans hτ.symm)) (by simp)
  · intro hdep
    refine ⟨fun z => h fun i => if hi : ∃ i', τ (Sum.inr i') = Sum.inr i then z (Classical.choose hi)
      else false, fun s hs => ?_⟩
    obtain ⟨o, x⟩ := s
    simp only [R0, Set.mem_singleton_iff] at hs
    subst hs
    simp only [Function.iterate_one, Function.comp]
    refine hdep _ _ fun i hi => ?_
    have hi' := stays (Finset.mem_compl.1 hi)
    rw [dif_pos hi']
    simp only [cellPerm, Classical.choose_spec hi', Sum.elim_inr]

theorem movedIn_card (τ : Equiv.Perm (Cell k M)) : (movedIn τ).card ≤ k := by
  classical
  calc (movedIn τ).card ≤ ((univ : Finset (Fin k)).map Function.Embedding.inl).card :=
        Finset.card_le_card_of_injOn (fun i => τ.symm (Sum.inr i)) (fun i hi => by
          obtain ⟨j, hj⟩ := mem_movedIn.1 hi
          simp only [Finset.coe_map, Set.mem_image, Finset.coe_univ, Set.mem_univ, true_and]
          exact ⟨j, by rw [← hj]; simp⟩)
          (fun i _ i' _ h => by simpa using h)
    _ = k := by simp

/-- Every set of at most `k` system cells is the moved-in set of some cell permutation. -/
theorem exists_movedIn (T : Finset (Fin M)) (hT : T.card ≤ k) :
    ∃ τ : Equiv.Perm (Cell k M), movedIn τ = T := by
  classical
  obtain ⟨U, -, hU⟩ := Finset.exists_subset_card_eq (s := (univ : Finset (Fin k)))
    (n := k - T.card) (by simp)
  let A : Finset (Cell k M) := (univ : Finset (Fin k)).map Function.Embedding.inl
  let Q : Finset (Cell k M) := T.map Function.Embedding.inr ∪ U.map Function.Embedding.inl
  have hQ : Q.card = k := by
    rw [Finset.card_union_of_disjoint (by
      simp only [Finset.disjoint_left, Finset.mem_map, Function.Embedding.inr_apply,
        Function.Embedding.inl_apply]
      rintro _ ⟨_, _, rfl⟩ ⟨_, _, h⟩; cases h)]
    simp [hU]; omega
  have hA : A.card = k := by simp [A]
  let e : {c // c ∈ A} ≃ {c // c ∈ Q} := Fintype.equivOfCardEq (by simp [hA, hQ])
  refine ⟨Equiv.extendSubtype e, Finset.ext fun i => ⟨fun hi => ?_, fun hi => ?_⟩⟩
  · obtain ⟨j, hj⟩ := mem_movedIn.1 hi
    have hmem := (e ⟨Sum.inl j, by simp [A]⟩).2
    rw [← Equiv.extendSubtype_apply_of_mem e (Sum.inl j) (by simp [A]), hj] at hmem
    simpa [Q] using hmem
  · obtain ⟨⟨c, hc⟩, hce⟩ := e.surjective ⟨Sum.inr i, by simp [Q, hi]⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_map.1 hc
    refine mem_movedIn.2 ⟨j, ?_⟩
    exact (Equiv.extendSubtype_apply_of_mem e (Sum.inl j) hc).trans (congrArg Subtype.val hce)

variable {Q Q' : Type*} (f : (Fin M → Bool) → Q) (g : (Fin M → Bool) → Q')

/-- **T2, joint access (→).** -/
theorem C_joint_mp (h : JointAcc (GC k M) (R0 k) f g) : (supp f ∪ supp g).card ≤ k := by
  obtain ⟨w, ⟨τ, rfl⟩, hr⟩ := h
  have hd := (rec_iff τ _).1 hr
  have hf : DepOn f (movedIn τ) := fun x y hxy => congrArg Prod.fst (hd x y hxy)
  have hg : DepOn g (movedIn τ) := fun x y hxy => congrArg Prod.snd (hd x y hxy)
  exact (Finset.card_le_card (Finset.union_subset ((depOn_iff _ _).1 hf)
    ((depOn_iff _ _).1 hg))).trans (movedIn_card τ)

/-- **T2, joint access (←).** -/
theorem C_joint_mpr (h : (supp f ∪ supp g).card ≤ k) : JointAcc (GC k M) (R0 k) f g := by
  obtain ⟨τ, hτ⟩ := exists_movedIn _ h
  refine ⟨cellPerm τ, ⟨τ, rfl⟩, (rec_iff τ _).2 fun x y hxy => Prod.ext ?_ ?_⟩
  · exact depOn_supp f x y fun i hi => hxy i (hτ ▸ Finset.mem_union_left _ hi)
  · exact depOn_supp g x y fun i hi => hxy i (hτ ▸ Finset.mem_union_right _ hi)

theorem C_joint_iff : JointAcc (GC k M) (R0 k) f g ↔ (supp f ∪ supp g).card ≤ k :=
  ⟨C_joint_mp f g, C_joint_mpr f g⟩

theorem rest_supp (τ : Equiv.Perm (Cell k M)) :
    RestHolds (cellPerm τ) (R0 k) g ↔ Disjoint (supp g) (movedIn τ) := by
  rw [rest_iff, depOn_iff, Finset.subset_compl_iff_disjoint_right]

/-- **T2, exclusion (→).** -/
theorem C_excl_mp (h : (∃ w ∈ GC k M, Rec w (R0 k) f) ∧ NecExcl (GC k M) (R0 k) f g) :
    (supp f).card ≤ k ∧ supp f ∩ supp g ≠ ∅ := by
  obtain ⟨⟨w, ⟨τ, rfl⟩, hr⟩, hN⟩ := h
  have hc := (Finset.card_le_card ((depOn_iff _ _).1 ((rec_iff τ f).1 hr))).trans (movedIn_card τ)
  refine ⟨hc, fun he => ?_⟩
  obtain ⟨σ, hσ⟩ := exists_movedIn _ hc
  refine hN _ ⟨σ, rfl⟩ ((rec_iff σ f).2 (hσ ▸ depOn_supp f)) ((rest_supp g σ).2 ?_)
  rw [hσ, Finset.disjoint_iff_inter_eq_empty, Finset.inter_comm]; exact he

/-- **T2, exclusion (←).** -/
theorem C_excl_mpr (h : (supp f).card ≤ k ∧ supp f ∩ supp g ≠ ∅) :
    (∃ w ∈ GC k M, Rec w (R0 k) f) ∧ NecExcl (GC k M) (R0 k) f g := by
  obtain ⟨σ, hσ⟩ := exists_movedIn _ h.1
  refine ⟨⟨_, ⟨σ, rfl⟩, (rec_iff σ f).2 (hσ ▸ depOn_supp f)⟩, ?_⟩
  rintro w ⟨τ, rfl⟩ hr hrest
  have h1 := (depOn_iff _ _).1 ((rec_iff τ f).1 hr)
  have h2 := (rest_supp g τ).1 hrest
  obtain ⟨i, hi⟩ := Finset.nonempty_iff_ne_empty.2 h.2
  rw [Finset.mem_inter] at hi
  exact Finset.disjoint_left.1 h2 hi.2 (h1 hi.1)

theorem C_excl_iff : ((∃ w ∈ GC k M, Rec w (R0 k) f) ∧ NecExcl (GC k M) (R0 k) f g) ↔
    (supp f).card ≤ k ∧ supp f ∩ supp g ≠ ∅ :=
  ⟨C_excl_mp f g, C_excl_mpr f g⟩

/-- **T2, vacuous exclusion.** With no record of `f` available, `NecExcl` holds vacuously. -/
theorem C_excl_vacuous (h : k < (supp f).card) : NecExcl (GC k M) (R0 k) f g := by
  rintro w ⟨τ, rfl⟩ hr _
  exact absurd ((Finset.card_le_card ((depOn_iff _ _).1 ((rec_iff τ f).1 hr))).trans
    (movedIn_card τ)) (not_le.2 h)

end ClassC

/-! ### Edge swaps on rings and stars generate every cell permutation -/

section Swaps

variable {n : ℕ}

/-- Ring edge swaps on `n + 2` cells. -/
def ringSwaps (n : ℕ) : Set (Equiv.Perm (Fin (n + 2))) :=
  Set.range fun i : Fin (n + 2) => Equiv.swap i (i + 1)

/-- Star edge swaps on `n + 2` cells, centre `0`. -/
def starSwaps (n : ℕ) : Set (Equiv.Perm (Fin (n + 2))) :=
  {σ | ∃ i : Fin (n + 2), i ≠ 0 ∧ σ = Equiv.swap 0 i}

theorem pretrans_of_zero {S : Set (Equiv.Perm (Fin (n + 2)))}
    (h : ∀ i : Fin (n + 2), ∃ g ∈ Subgroup.closure S, g 0 = i) :
    MulAction.IsPretransitive (Subgroup.closure S) (Fin (n + 2)) := by
  refine ⟨fun a b => ?_⟩
  obtain ⟨ga, hga, ha⟩ := h a
  obtain ⟨gb, hgb, hb⟩ := h b
  refine ⟨⟨gb * ga⁻¹, (Subgroup.closure S).mul_mem hgb ((Subgroup.closure S).inv_mem hga)⟩, ?_⟩
  rw [Subgroup.mk_smul, Equiv.Perm.smul_def, Equiv.Perm.mul_apply, ← ha]
  simp [hb]

theorem ring_closure : Subgroup.closure (ringSwaps n) = ⊤ := by
  have hS : ∀ σ ∈ ringSwaps n, σ.IsSwap := by
    rintro _ ⟨i, rfl⟩
    refine ⟨i, i + 1, fun h => ?_, rfl⟩
    have := congrArg Fin.val h
    rw [Fin.val_add] at this
    rcases Nat.lt_or_ge (i.val + 1) (n + 2) with h' | h'
    · rw [Nat.mod_eq_of_lt (by simpa using h')] at this; simp at this
    · have : i.val = n + 1 := by omega
      simp_all
  have : MulAction.IsPretransitive (Subgroup.closure (ringSwaps n)) (Fin (n + 2)) := by
    refine pretrans_of_zero fun i => ?_
    induction i using Fin.induction with
    | zero => exact ⟨1, (Subgroup.closure _).one_mem, rfl⟩
    | succ i ih =>
      obtain ⟨g, hg, hgi⟩ := ih
      refine ⟨Equiv.swap i.castSucc (i.castSucc + 1) * g,
        (Subgroup.closure _).mul_mem (Subgroup.subset_closure ⟨_, rfl⟩) hg, ?_⟩
      rw [Equiv.Perm.mul_apply, hgi, Equiv.swap_apply_left, Fin.coeSucc_eq_succ]
  exact closure_of_isSwap_of_isPretransitive hS

theorem star_closure : Subgroup.closure (starSwaps n) = ⊤ := by
  have hS : ∀ σ ∈ starSwaps n, σ.IsSwap := by
    rintro _ ⟨i, hi, rfl⟩; exact ⟨0, i, Ne.symm hi, rfl⟩
  have : MulAction.IsPretransitive (Subgroup.closure (starSwaps n)) (Fin (n + 2)) := by
    refine pretrans_of_zero fun i => ?_
    by_cases hi : i = 0
    · exact ⟨1, (Subgroup.closure _).one_mem, hi ▸ rfl⟩
    · exact ⟨_, Subgroup.subset_closure ⟨i, hi, rfl⟩, Equiv.swap_apply_left _ _⟩
  exact closure_of_isSwap_of_isPretransitive hS

end Swaps

end OIAccess2

/-! ### Static import control and axioms -/

open Lean in
/-- Every constant a declaration depends on, transitively, through types and through every
body, theorem proofs included. -/
partial def oiaccess2Deps (env : Environment) (root : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut stack : List Name := [root]
  for _ in [0:1000000] do
    match stack with
    | [] => break
    | c :: rest =>
      stack := rest
      if seen.contains c then continue
      seen := seen.insert c
      if let some ci := env.find? c then
        let used := ci.type.getUsedConstants ++
          ((ci.value? (allowOpaque := true)).map (·.getUsedConstants)).getD #[]
        for u in used do
          if !seen.contains u then stack := u :: stack
  return seen

open Lean Elab Command in
elab "#oiaccess2_import_check" : command => do
  let env ← getEnv
  let roots := [``OIAccess2.T1a, ``OIAccess2.T1b_i, ``OIAccess2.T1b_ii, ``OIAccess2.sq_ineq,
    ``OIAccess2.points_descent, ``OIAccess2.T1d, ``OIAccess2.C_joint_mp,
    ``OIAccess2.C_joint_mpr, ``OIAccess2.C_excl_mp, ``OIAccess2.C_excl_mpr,
    ``OIAccess2.C_excl_vacuous, ``OIAccess2.ring_closure, ``OIAccess2.star_closure,
    ``OIAccess2.T1c_refuted,
    ``OIAccess.A0_refines_of_access, ``OIAccess.A0_access_of_refines,
    ``OIAccess.A1_joint_iff, ``OIAccess.A1_extend, ``OIAccess.A1_no_excl, ``OIAccess.A3_mp,
    ``OIAccess.A3_mpr, ``OIAccess.no_broadcast, ``OIAccess.A2_fwd, ``OIAccess.A2_excl_mpr,
    ``OIAccess.A2_excl_mp, ``OIAccess.A2_family_mp, ``OIAccess.A2_family_mpr,
    ``OIAccess.A1_sharp_nonproduct, ``OIAccess.A1_sharp_capacity, ``OIAccess.A1_sharp_all_ready,
    ``OIAccess.A2_sharp_zero_divisor, ``OIAccess.A2_armA_broadcast, ``OIAccess.A2_swap_joint]
  let bad := [`Complex, `InnerProductSpace, `Matrix.unitaryGroup, `BornNat]
  for r in roots do
    let deps := oiaccess2Deps env r
    let mut hits : Array Name := #[]
    for d in deps.toList do
      let inMod := match env.getModuleIdxFor? d with
        | some i => (env.header.moduleNames[i.toNat]?.getD .anonymous).toString
        | none => ""
      if bad.any (fun b => b.isPrefixOf d) || (inMod.splitOn "WeylTwirl").length > 1 ||
          (inMod.splitOn "BornNat").length > 1 then
        hits := hits.push d
    logInfo m!"K-IMPORT-STATIC {r} deps={deps.size} hits={hits.size}"
  let ctl := oiaccess2Deps env ``Complex.I_mul_I
  let ctlHits := ctl.toList.filter (fun d => bad.any (fun b => b.isPrefixOf d))
  logInfo m!"K-IMPORT-STATIC-COUNTERCONTROL Complex.I_mul_I hits={ctlHits.length}"

#oiaccess2_import_check

#print axioms OIAccess2.factor
#print axioms OIAccess2.lin_of_desc
#print axioms OIAccess2.T1a
#print axioms OIAccess2.T1b_i
#print axioms OIAccess2.sq_ineq
#print axioms OIAccess2.T1b_ii
#print axioms OIAccess2.points_descent
#print axioms OIAccess2.T1d
#print axioms OIAccess2.T1c_refuted
#print axioms OIAccess2.depOn_supp
#print axioms OIAccess2.depOn_iff
#print axioms OIAccess2.rec_iff
#print axioms OIAccess2.rest_iff
#print axioms OIAccess2.movedIn_card
#print axioms OIAccess2.exists_movedIn
#print axioms OIAccess2.C_joint_mp
#print axioms OIAccess2.C_joint_mpr
#print axioms OIAccess2.C_joint_iff
#print axioms OIAccess2.C_excl_mp
#print axioms OIAccess2.C_excl_mpr
#print axioms OIAccess2.C_excl_iff
#print axioms OIAccess2.C_excl_vacuous
#print axioms OIAccess2.ring_closure
#print axioms OIAccess2.star_closure
