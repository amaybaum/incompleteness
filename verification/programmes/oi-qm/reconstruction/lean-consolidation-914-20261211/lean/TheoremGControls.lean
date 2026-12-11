import TheoremGBridge

/-!
# Theorem G (L4): controls

Concrete witnesses over `K = ZMod 2`, `V = K⁴` with coordinates `(u0, v0, u1, v1)`,
`Z = v0`, `X = u0`, and `β` the form `u0 ∧ v0 + u1 ∧ v1` on functionals. Each control except
`bound_attained` drops one hypothesis and proves that the others hold. `h2_needed`, `h3_needed`, `reciprocity_needed` and
`commuting_record_needed` exhibit `p_Z = p_X = 1`, hence optimal gains `(1, 1)` by `gain_opt`;
`branch_witness` exhibits success 1 for decoders of the record alone:

* `h2_needed` drops (H2), `D` commuting;
* `h3_needed` drops (H3), `D` commuting with `Z` and `X`;
* `reciprocity_needed` drops (H1), `β`-preservation by the branch map;
* `branch_witness` drops the branch clause; decoders of the record alone reach gains `(1, 1)`
  and the record determines the branch;
* `commuting_record_needed` drops (H4); trivial by construction;
* `diagonal_needed`: with a non-alternating form, recorded functionals that commute at distinct
  positions but not with themselves give `p_Z = p_X = 1`;
* `bound_attained`: all hypotheses hold, `p_Z = 1` and `p_X = 0`, so the optimal gains are `(1, 0)`.
-/

namespace TheoremG.Controls

open Finset Module Proto TheoremG

set_option autoImplicit false

abbrev K2 := ZMod 2
abbrev V4 := Fin 4 → K2

/-- Coordinate functionals: `u0 = pr 0`, `v0 = pr 1`, `u1 = pr 2`, `v1 = pr 3`. -/
def pr (i : Fin 4) : Dual K2 V4 := LinearMap.proj i

/-- Basis vector. -/
def e (i : Fin 4) : V4 := Pi.single i 1

/-- `β f g = f e0 g e1 − f e1 g e0 + f e2 g e3 − f e3 g e2`. -/
def βc : Dual K2 V4 →ₗ[K2] Dual K2 V4 →ₗ[K2] K2 :=
  LinearMap.mk₂ K2 (fun f g => f (e 0) * g (e 1) - f (e 1) * g (e 0) + f (e 2) * g (e 3) -
      f (e 3) * g (e 2))
    (by intros; simp only [LinearMap.add_apply]; ring)
    (by intros; simp only [LinearMap.smul_apply, smul_eq_mul]; ring)
    (by intros; simp only [LinearMap.add_apply]; ring)
    (by intros; simp only [LinearMap.smul_apply, smul_eq_mul]; ring)

theorem βc_apply (f g : Dual K2 V4) :
    βc f g = f (e 0) * g (e 1) - f (e 1) * g (e 0) + f (e 2) * g (e 3) - f (e 3) * g (e 2) := rfl

theorem βc_alt (f : Dual K2 V4) : βc f f = 0 := by rw [βc_apply]; ring

theorem pr_e (i j : Fin 4) : pr i (e j) = if i = j then 1 else 0 := by
  simp [pr, e, Pi.single_apply]

theorem pr_apply (i : Fin 4) (x : V4) : pr i x = x i := rfl

theorem leaf_id_mem (r : Dual K2 V4) (rs : List (Dual K2 V4)) (h : r ∈ rs) :
    r ∈ leafSpan LinearMap.id rs :=
  Submodule.subset_span ⟨r, h, (LinearMap.comp_id r).symm⟩

theorem id_preserves (f g : Dual K2 V4) : βc (f.comp LinearMap.id) (g.comp LinearMap.id) = βc f g := by
  simp

theorem zero_mem_supp (D : Finset (Dual K2 V4)) : (0 : V4) ∈ supp D (fun _ => 0) := by
  simp [supp]

/-- Functionals vanishing at `v`. -/
def killAt (v : V4) : Submodule K2 (Dual K2 V4) := LinearMap.ker (Module.Dual.eval K2 V4 v)

theorem mem_killAt (v : V4) (f : Dual K2 V4) : f ∈ killAt v ↔ f v = 0 := by
  simp [killAt]

open Classical in
/-- (H2) is needed. -/
theorem h2_needed :
    let D : Finset (Dual K2 V4) := {pr 2, pr 3}
    let P : Proto K2 V4 := leaf LinearMap.id 0 [pr 1 + pr 3, pr 0 + pr 2]
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧
    (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    Reciprocal βc P ∧ BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (supp D (fun _ => 0)).Nonempty ∧
    ¬ (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    pFix D (fun _ => 0) P (pr 1) = 1 ∧ pFix D (fun _ => 0) P (pr 0) = 1 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  have hD3 : pr 3 ∈ Submodule.span K2 (D : Set (Dual K2 V4)) :=
    Submodule.subset_span (by simp [D])
  have hD2 : pr 2 ∈ Submodule.span K2 (D : Set (Dual K2 V4)) :=
    Submodule.subset_span (by simp [D])
  refine ⟨βc_alt, by simp [βc_apply, pr_e], ?_, ⟨id_preserves, ?_⟩, trivial, hN, ?_, ?_, ?_⟩
  · intro d hd
    simp only [D, mem_insert, mem_singleton] at hd
    rcases hd with rfl | rfl <;> simp [βc_apply, pr_e]
  · intro r hr r' hr'
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr hr'
    rcases hr with rfl | rfl <;> rcases hr' with rfl | rfl <;>
      simp [βc_apply, pr_e] <;> decide
  · intro h
    have := h (pr 2) (by simp [D]) (pr 3) (by simp [D])
    simp [βc_apply, pr_e] at this
  · rw [pFix_leaf D _ hN, if_pos]
    have h1 := leaf_id_mem (pr 1 + pr 3) [pr 1 + pr 3, pr 0 + pr 2] (by simp)
    have key := Submodule.sub_mem _ (Submodule.mem_sup_left h1) (Submodule.mem_sup_right hD3)
    convert key using 1; abel
  · rw [pFix_leaf D _ hN, if_pos]
    have h1 := leaf_id_mem (pr 0 + pr 2) [pr 1 + pr 3, pr 0 + pr 2] (by simp)
    have key := Submodule.sub_mem _ (Submodule.mem_sup_left h1) (Submodule.mem_sup_right hD2)
    convert key using 1; abel

open Classical in
/-- (H3) is needed. -/
theorem h3_needed :
    let D : Finset (Dual K2 V4) := {pr 1 + pr 2, pr 0 + pr 3}
    let P : Proto K2 V4 := leaf LinearMap.id 0 [pr 1, pr 3]
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧ (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    Reciprocal βc P ∧ BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (supp D (fun _ => 0)).Nonempty ∧
    ¬ (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    pFix D (fun _ => 0) P (pr 1) = 1 ∧ pFix D (fun _ => 0) P (pr 0) = 1 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  refine ⟨βc_alt, by simp [βc_apply, pr_e], ?_, ⟨id_preserves, ?_⟩, trivial, hN, ?_, ?_, ?_⟩
  · intro d hd d' hd'
    simp only [D, mem_insert, mem_singleton] at hd hd'
    rcases hd with rfl | rfl <;> rcases hd' with rfl | rfl <;>
      simp [βc_apply, pr_e] <;> decide
  · intro r hr r' hr'
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr hr'
    rcases hr with rfl | rfl <;> rcases hr' with rfl | rfl <;> simp [βc_apply, pr_e]
  · intro h
    have := (h (pr 1 + pr 2) (by simp [D])).2.2.1
    simp [βc_apply, pr_e] at this
  · rw [pFix_leaf D _ hN, if_pos]
    exact Submodule.mem_sup_left (leaf_id_mem _ _ (by simp))
  · rw [pFix_leaf D _ hN, if_pos]
    have h1 := leaf_id_mem (pr 3) [pr 1, pr 3] (by simp)
    have hD : pr 0 + pr 3 ∈ Submodule.span K2 (D : Set (Dual K2 V4)) :=
      Submodule.subset_span (by simp [D])
    have : pr 0 = (pr 0 + pr 3) - pr 3 := by abel
    rw [this]
    exact Submodule.sub_mem _ (Submodule.mem_sup_right hD) (Submodule.mem_sup_left h1)

/-- The branch map of `reciprocity_needed`: `v1 ↦ v1 + v0`. -/
def Lr : V4 →ₗ[K2] V4 := LinearMap.id + (LinearMap.single K2 (fun _ => K2) 3).comp (LinearMap.proj 1)

theorem Lr_apply (x : V4) (i : Fin 4) : Lr x i = x i + if i = 3 then x 1 else 0 := by
  simp [Lr, Pi.single_apply]

open Classical in
/-- (H1), `β`-preservation by the branch map, is needed; the record commutes at the deadline. -/
theorem reciprocity_needed :
    let D : Finset (Dual K2 V4) := {pr 3}
    let P : Proto K2 V4 := leaf Lr 0 [pr 3, pr 0]
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧ (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    (∀ r ∈ [pr 3, pr 0], ∀ r' ∈ [pr 3, pr 0], βc r r' = 0) ∧
    ¬ (∀ f g : Dual K2 V4, βc (f.comp Lr) (g.comp Lr) = βc f g) ∧
    BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (supp D (fun _ => 0)).Nonempty ∧
    pFix D (fun _ => 0) P (pr 1) = 1 ∧ pFix D (fun _ => 0) P (pr 0) = 1 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  have hD : pr 3 ∈ Submodule.span K2 (D : Set (Dual K2 V4)) := Submodule.subset_span (by simp [D])
  have hpb3 : (pr 3).comp Lr = pr 3 + pr 1 := LinearMap.ext fun x => by
    simp [pr_apply, Lr_apply]
  have hpb0 : (pr 0).comp Lr = pr 0 := LinearMap.ext fun x => by simp [pr_apply, Lr_apply]
  have hmem : ∀ r ∈ [pr 3, pr 0], r.comp Lr ∈ leafSpan Lr [pr 3, pr 0] :=
    fun r hr => Submodule.subset_span ⟨r, hr, rfl⟩
  refine ⟨βc_alt, by simp [βc_apply, pr_e], ?_, ?_, ?_, ?_, trivial, hN, ?_, ?_⟩
  · intro d hd d' hd'
    simp only [D, mem_singleton] at hd hd'
    subst hd hd'; exact βc_alt _
  · intro d hd
    simp only [D, mem_singleton] at hd
    subst hd; simp [βc_apply, pr_e]
  · intro r hr r' hr'
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr hr'
    rcases hr with rfl | rfl <;> rcases hr' with rfl | rfl <;> simp [βc_apply, pr_e]
  · intro h
    have := h (pr 3) (pr 0)
    rw [hpb3, hpb0] at this
    simp [βc_apply, pr_e] at this
  · rw [pFix_leaf D _ hN, if_pos]
    have h1 := hmem (pr 3) (by simp)
    rw [hpb3] at h1
    have : pr 1 = (pr 3 + pr 1) - pr 3 := by abel
    rw [this]
    exact Submodule.sub_mem _ (Submodule.mem_sup_left h1) (Submodule.mem_sup_right hD)
  · rw [pFix_leaf D _ hN, if_pos]
    have h1 := hmem (pr 0) (by simp)
    rw [hpb0] at h1
    exact Submodule.mem_sup_left h1

/-- The protocol of `branch_witness`: read `Z`, then shift `v1` by the value read and record
`v1, X`. -/
def Pb : Proto K2 V4 :=
  node 1 LinearMap.id 0 ![pr 1] fun z => leaf LinearMap.id (z 0 • e 3) [pr 3, pr 0]

theorem run_Pb (x : V4) :
    run Pb x = [x 1, x 3 + x 1, x 0] := by
  simp [Pb, run, vals, pr_apply, e]

/-- Decoders of the record alone (the suffix of `run` after the decision value). -/
def gZ (l : List K2) : K2 := (l.drop 1).getD 0 0
def gX (l : List K2) : K2 := (l.drop 1).getD 1 0

open Classical in
/-- The branch clause cannot be weakened to "the record determines the branch": without it,
decoders of the record alone reach gains `(1, 1)`, and the record determines the branch. -/
theorem branch_witness :
    let D : Finset (Dual K2 V4) := {pr 3}
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧ (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    Reciprocal βc Pb ∧ (supp D (fun _ => 0)).Nonempty ∧
    ¬ BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) Pb ∧
    (∀ x ∈ supp D (fun _ => 0), vals LinearMap.id 0 ![pr 1] x = fun _ => gZ (run Pb x)) ∧
    succ D (fun _ => 0) Pb (pr 1) gZ = 1 ∧ succ D (fun _ => 0) Pb (pr 0) gX = 1 ∧
    gain (K := K2) (succ D (fun _ => 0) Pb (pr 1) gZ) +
      gain (K := K2) (succ D (fun _ => 0) Pb (pr 0) gX) = 2 := by
  intro D
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  have hsupp : ∀ x ∈ supp D (fun _ => 0), x 3 = 0 := by
    intro x hx
    simp only [supp, mem_filter, mem_univ, true_and, D, mem_singleton, forall_eq] at hx
    exact hx
  have hn : ((supp D (fun _ => 0)).card : ℝ) ≠ 0 := by exact_mod_cast hN.card_pos.ne'
  have hZ : succ D (fun _ => 0) Pb (pr 1) gZ = 1 := by
    unfold succ
    rw [filter_true_of_mem fun x hx => by simp [run_Pb, gZ, hsupp x hx, pr_apply]]
    exact div_self hn
  have hX : succ D (fun _ => 0) Pb (pr 0) gX = 1 := by
    unfold succ
    rw [filter_true_of_mem fun x hx => by simp [run_Pb, gX, pr_apply]]
    exact div_self hn
  refine ⟨βc_alt, by simp [βc_apply, pr_e], ?_, ?_, ?_, hN, ?_, ?_, hZ, hX, ?_⟩
  · intro d hd d' hd'
    simp only [D, mem_singleton] at hd hd'
    subst hd hd'; exact βc_alt _
  · intro d hd
    simp only [D, mem_singleton] at hd
    subst hd; simp [βc_apply, pr_e]
  · intro v
    refine ⟨id_preserves, ?_⟩
    intro r hr r' hr'
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr hr'
    rcases hr with rfl | rfl <;> rcases hr' with rfl | rfl <;> simp [βc_apply, pr_e]
  · intro h
    have hW : leafSpan LinearMap.id [pr 3, pr 0] ∈ leaves Pb :=
      Set.mem_iUnion.2 ⟨0, Set.mem_singleton _⟩
    have hm := h.1 _ hW 0
    simp only [Matrix.cons_val_fin_one, LinearMap.comp_id] at hm
    have hle : leafSpan LinearMap.id [pr 3, pr 0] ⊔ Submodule.span K2 (D : Set (Dual K2 V4)) ≤
        killAt (e 1) := by
      refine sup_le (Submodule.span_le.2 ?_) (Submodule.span_le.2 ?_)
      · rintro _ ⟨r, hr, rfl⟩
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
        rcases hr with rfl | rfl <;> simp [mem_killAt, pr_e]
      · intro d hd
        simp only [D, coe_singleton, Set.mem_singleton_iff] at hd
        subst hd; simp [mem_killAt, pr_e]
    have := (mem_killAt _ _).1 (hle hm)
    simp [pr_e] at this
  · intro x hx
    funext i
    fin_cases i
    simp [vals, run_Pb, gZ, pr_apply, hsupp x hx]
  · rw [hZ, hX]; simp [gain]; norm_num

open Classical in
/-- (H4) is needed; trivial by construction (the record contains `Z` and `X`). Every other
hypothesis holds. -/
theorem commuting_record_needed :
    let D : Finset (Dual K2 V4) := ∅
    let P : Proto K2 V4 := leaf LinearMap.id 0 [pr 1, pr 0]
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧
    (∀ f g : Dual K2 V4, βc (f.comp LinearMap.id) (g.comp LinearMap.id) = βc f g) ∧
    ¬ Reciprocal βc P ∧
    BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    (supp D (fun _ => 0)).Nonempty ∧
    pFix D (fun _ => 0) P (pr 1) = 1 ∧ pFix D (fun _ => 0) P (pr 0) = 1 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  refine ⟨βc_alt, by simp [βc_apply, pr_e], id_preserves, ?_, trivial,
    fun d hd => (Finset.notMem_empty d hd).elim, fun d hd => (Finset.notMem_empty d hd).elim,
    hN, ?_, ?_⟩
  · intro h
    have := h.2 (pr 1) (by simp) (pr 0) (by simp)
    simp [βc_apply, pr_e] at this
  · rw [pFix_leaf D _ hN, if_pos]
    exact Submodule.mem_sup_left (leaf_id_mem _ _ (by simp))
  · rw [pFix_leaf D _ hN, if_pos]
    exact Submodule.mem_sup_left (leaf_id_mem _ _ (by simp))

/-- A non-alternating form: `β' f g = f e0 g e0`. -/
def βbad : Dual K2 V4 →ₗ[K2] Dual K2 V4 →ₗ[K2] K2 :=
  LinearMap.mk₂ K2 (fun f g => f (e 0) * g (e 0))
    (by intros; simp only [LinearMap.add_apply]; ring)
    (by intros; simp only [LinearMap.smul_apply, smul_eq_mul]; ring)
    (by intros; simp only [LinearMap.add_apply]; ring)
    (by intros; simp only [LinearMap.smul_apply, smul_eq_mul]; ring)

open Classical in
/-- With a non-alternating form, the record `[Z]` with `Z = X` commutes at distinct positions
(`List.Pairwise`) but not with itself, and `p_Z = p_X = 1`: the diagonal condition in
`Reciprocal` (automatic for an alternating form) is needed. The branch clause, (H2) and (H3) hold;
`β'` is not alternating. -/
theorem diagonal_needed :
    let D : Finset (Dual K2 V4) := ∅
    let P : Proto K2 V4 := leaf LinearMap.id 0 [pr 0]
    βbad (pr 0) (pr 0) ≠ 0 ∧
    (∀ f g : Dual K2 V4, βbad (f.comp LinearMap.id) (g.comp LinearMap.id) = βbad f g) ∧
    [pr 0].Pairwise (fun r r' => βbad r r' = 0) ∧ ¬ Reciprocal βbad P ∧
    BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (∀ d ∈ D, ∀ d' ∈ D, βbad d d' = 0) ∧
    (∀ d ∈ D, βbad (pr 0) d = 0 ∧ βbad d (pr 0) = 0 ∧ βbad (pr 0) d = 0 ∧ βbad d (pr 0) = 0) ∧
    (supp D (fun _ => 0)).Nonempty ∧ pFix D (fun _ => 0) P (pr 0) = 1 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  refine ⟨by simp [βbad, pr_e], fun f g => by simp, by simp, ?_, trivial,
    fun d hd => (Finset.notMem_empty d hd).elim, fun d hd => (Finset.notMem_empty d hd).elim,
    hN, ?_⟩
  · intro h
    have := h.2 (pr 0) (by simp) (pr 0) (by simp)
    simp [βbad, pr_e] at this
  · rw [pFix_leaf D _ hN, if_pos]
    exact Submodule.mem_sup_left (leaf_id_mem _ _ (by simp))

open Classical in
/-- The bound is attained: all hypotheses hold, `p_Z = 1`, `p_X = 0`. -/
theorem bound_attained :
    let D : Finset (Dual K2 V4) := ∅
    let P : Proto K2 V4 := leaf LinearMap.id 0 [pr 1]
    (∀ f, βc f f = 0) ∧ βc (pr 1) (pr 0) ≠ 0 ∧ Reciprocal βc P ∧
    BranchClause (Submodule.span K2 (D : Set (Dual K2 V4))) P ∧
    (∀ d ∈ D, ∀ d' ∈ D, βc d d' = 0) ∧
    (∀ d ∈ D, βc (pr 1) d = 0 ∧ βc d (pr 1) = 0 ∧ βc (pr 0) d = 0 ∧ βc d (pr 0) = 0) ∧
    (supp D (fun _ => 0)).Nonempty ∧
    pFix D (fun _ => 0) P (pr 1) = 1 ∧ pFix D (fun _ => 0) P (pr 0) = 0 := by
  intro D P
  have hN : (supp D (fun _ => 0)).Nonempty := ⟨0, zero_mem_supp D⟩
  refine ⟨βc_alt, by simp [βc_apply, pr_e], ⟨id_preserves, ?_⟩, trivial,
    fun d hd => (Finset.notMem_empty d hd).elim, fun d hd => (Finset.notMem_empty d hd).elim,
    hN, ?_, ?_⟩
  · intro r hr r' hr'
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr hr'
    subst hr hr'; exact βc_alt _
  · rw [pFix_leaf D _ hN, if_pos]
    exact Submodule.mem_sup_left (leaf_id_mem _ _ (by simp))
  · rw [pFix_leaf D _ hN, if_neg]
    intro hm
    have hle : leafSpan LinearMap.id [pr 1] ⊔ Submodule.span K2 (D : Set (Dual K2 V4)) ≤
        killAt (e 0) := by
      refine sup_le (Submodule.span_le.2 ?_) (by simp [D])
      rintro _ ⟨r, hr, rfl⟩
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      subst hr; simp [mem_killAt, pr_e]
    have := (mem_killAt _ _).1 (hle hm)
    simp [pr_e] at this

end TheoremG.Controls

#print axioms TheoremG.Controls.h2_needed
#print axioms TheoremG.Controls.h3_needed
#print axioms TheoremG.Controls.reciprocity_needed
#print axioms TheoremG.Controls.branch_witness
#print axioms TheoremG.Controls.commuting_record_needed
#print axioms TheoremG.Controls.diagonal_needed
#print axioms TheoremG.Controls.bound_attained
