import Mathlib

/-!
# BORN-PHYS (#1059): record-level monomiality of the dynamics

Setting: a module `H` over a commutative ring, a linear map `U` (the one-step dynamics), readouts
`Q t y` with `Q t y ∘ U = U ∘ Q (t+1) y` (the relation `Q_t = U^{-t} P U^t` gives), configurations
`V` with labels `C t x` and an update `Mv` with `C (t+1) x = C t (Mv x)`. The joint eigenspace of
label `x` is `JE x = {v | ∀ t y, Q t y v = [y = C t x] v}`.

* `JE_map` : `U` maps `JE x` into `JE (Mv x)`.
* `JE_indep` : with labels `x ↦ (C 0 x, C 1 x)` injective, the joint eigenspaces are independent.
* `blockMonomial_of_diag` (L4) : if `K` is `U`-invariant and spanned by its joint eigenvectors
  (every readout diagonal on `K`), then `K = ⨆ x, K ⊓ JE x`, the blocks are independent and `U`
  maps each block `K ⊓ JE x` into the block of `Mv x`: monomial at the record level, arbitrary
  inside blocks.
* `diag_on_K_of_diag_on_S` : if every readout is diagonal on `S = ⨆ x, S x` with `S x ≤ JE x`,
  then the smallest `U`-invariant submodule containing `S` is spanned by its joint eigenvectors.
* `weilForm_eq_zero` : with at least three sites, a bilinear form on the coordinate space
  `Fin 2 × Fin n → R` that vanishes on every pair of coordinate vectors avoiding some common site
  is zero.
* `nonvac_*` (K-nonvac) : the classical permutation model on `ZMod 3` meets the hypotheses with
  a nonzero block and `S ≠ K`.
-/

namespace BornPhys

open Submodule

section Records

variable {R H V Y : Type*} [CommRing R] [AddCommGroup H] [Module R H] [DecidableEq Y]

/-- The joint eigenspace of label `x`. -/
def JE (Q : ℕ → Y → H →ₗ[R] H) (C : ℕ → V → Y) (x : V) : Submodule R H :=
  ⨅ t, ⨅ y, LinearMap.ker (Q t y - if y = C t x then LinearMap.id else 0)

theorem mem_JE {Q : ℕ → Y → H →ₗ[R] H} {C : ℕ → V → Y} {x : V} {v : H} :
    v ∈ JE Q C x ↔ ∀ t y, Q t y v = if y = C t x then v else 0 := by
  simp only [JE, mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply]
  refine forall_congr' fun t => forall_congr' fun y => ?_
  split_ifs <;> simp [sub_eq_zero]

variable (U : H →ₗ[R] H) (Q : ℕ → Y → H →ₗ[R] H) (C : ℕ → V → Y) (Mv : V → V)

/-- `U` maps the joint eigenspace of `x` into that of `Mv x`. -/
theorem JE_map (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x)) (x : V) {v : H} (hv : v ∈ JE Q C x) :
    U v ∈ JE Q C (Mv x) := by
  rw [mem_JE] at hv ⊢
  intro t y
  have h := LinearMap.congr_fun (hQ t y) v
  simp only [LinearMap.comp_apply] at h
  rw [h, hv (t + 1) y, hC]
  split_ifs <;> simp

theorem JE_map_le (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x)) (x : V) :
    (JE Q C x).map U ≤ JE Q C (Mv x) := by
  rintro _ ⟨v, hv, rfl⟩
  exact JE_map U Q C Mv hQ hC x hv

theorem JE_map_pow_le (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x)) (m : ℕ) (x : V) :
    (JE Q C x).map (U ^ m) ≤ JE Q C (Mv^[m] x) := by
  induction m generalizing x with
  | zero =>
    rintro _ ⟨v, hv, rfl⟩
    simpa using hv
  | succ m ih =>
    rintro _ ⟨v, hv, rfl⟩
    rw [pow_succ, Module.End.mul_apply, Function.iterate_succ_apply]
    exact ih (Mv x) ⟨U v, JE_map U Q C Mv hQ hC x hv, rfl⟩

/-- Joint eigenspaces with distinct window labels `(C 0 x, C 1 x)` are independent. -/
theorem JE_indep (hinj : Function.Injective fun x => (C 0 x, C 1 x)) :
    iSupIndep (JE Q C) := by
  intro x
  rw [disjoint_iff, eq_bot_iff]
  intro v hv
  rw [mem_inf] at hv
  obtain ⟨hvx, hvs⟩ := hv
  set E : H →ₗ[R] H := (Q 0 (C 0 x)).comp (Q 1 (C 1 x))
  have hEx : E v = v := by
    have h1 := (mem_JE.1 hvx) 1 (C 1 x)
    have h0 := (mem_JE.1 hvx) 0 (C 0 x)
    simp only [if_true] at h0 h1
    simp [E, h1, h0]
  have hker : (⨆ (j : V) (_ : j ≠ x), JE Q C j) ≤ LinearMap.ker E := by
    refine iSup₂_le fun j hj => ?_
    intro u hu
    rw [LinearMap.mem_ker]
    have hne : (C 0 j, C 1 j) ≠ (C 0 x, C 1 x) := fun h => hj (hinj h)
    have h1 := (mem_JE.1 hu) 1 (C 1 x)
    have h0 := (mem_JE.1 hu) 0 (C 0 x)
    by_cases e1 : C 1 x = C 1 j
    · have e0 : C 0 x ≠ C 0 j := by
        intro e0; exact hne (by rw [e0, e1])
      rw [if_pos e1] at h1
      rw [if_neg e0] at h0
      simp [E, h1, h0]
    · rw [if_neg e1] at h1
      simp [E, h1]
  have := hker hvs
  rw [LinearMap.mem_ker, hEx] at this
  simp [this]

/-- **L4 (`blockMonomial_of_diag`).** If `K` is `U`-invariant and spanned by its joint
eigenvectors, then `K` is the independent sum of the blocks `K ⊓ JE x` and `U` maps each block into
the block of `Mv x`. -/
theorem blockMonomial_of_diag (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x))
    (hinj : Function.Injective fun x => (C 0 x, C 1 x))
    (K : Submodule R H) (hK : ∀ v ∈ K, U v ∈ K) (hdiag : K = ⨆ x, K ⊓ JE Q C x) :
    K = (⨆ x, K ⊓ JE Q C x) ∧ iSupIndep (fun x => K ⊓ JE Q C x) ∧
      ∀ x, (K ⊓ JE Q C x).map U ≤ K ⊓ JE Q C (Mv x) := by
  refine ⟨hdiag, (JE_indep Q C hinj).mono fun x => inf_le_right, fun x => ?_⟩
  rintro _ ⟨v, hv, rfl⟩
  exact mem_inf.2 ⟨hK v hv.1, JE_map U Q C Mv hQ hC x hv.2⟩

/-- The smallest `U`-invariant submodule containing `S`. -/
def orbitSpan (S : Submodule R H) : Submodule R H := ⨆ m : ℕ, S.map (U ^ m)

theorem le_orbitSpan (S : Submodule R H) : S ≤ orbitSpan U S := by
  intro v hv
  exact (le_iSup (fun m : ℕ => S.map (U ^ m)) 0) ⟨v, hv, by simp⟩

theorem orbitSpan_invariant (S : Submodule R H) : ∀ v ∈ orbitSpan U S, U v ∈ orbitSpan U S := by
  intro v hv
  have hle : (orbitSpan U S).map U ≤ orbitSpan U S := by
    rw [orbitSpan, Submodule.map_iSup]
    refine iSup_le fun m => ?_
    rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
    exact (le_iSup (fun m : ℕ => S.map (U ^ m)) (m + 1))
      ⟨w, hw, by rw [pow_succ', Module.End.mul_apply]⟩
  exact hle ⟨v, hv, rfl⟩

/-- **Diagonal on `S` gives diagonal on `K`.** If every readout is diagonal on `S = ⨆ x, S x`
(`S x ≤ JE x`), then the orbit span `K` of `S` is spanned by its joint eigenvectors. -/
theorem diag_on_K_of_diag_on_S (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x)) (Sx : V → Submodule R H)
    (hSx : ∀ x, Sx x ≤ JE Q C x) :
    orbitSpan U (⨆ x, Sx x) = ⨆ x, orbitSpan U (⨆ x, Sx x) ⊓ JE Q C x := by
  set K := orbitSpan U (⨆ x, Sx x)
  apply le_antisymm
  · show (⨆ m : ℕ, (⨆ x, Sx x).map (U ^ m)) ≤ _
    refine iSup_le fun m => ?_
    rw [Submodule.map_iSup]
    refine iSup_le fun x => ?_
    have h1 : (Sx x).map (U ^ m) ≤ K := by
      refine le_trans ?_ (le_iSup (fun m : ℕ => (⨆ x, Sx x).map (U ^ m)) m)
      exact Submodule.map_mono (le_iSup Sx x)
    have h2 : (Sx x).map (U ^ m) ≤ JE Q C (Mv^[m] x) :=
      (Submodule.map_mono (hSx x)).trans (JE_map_pow_le U Q C Mv hQ hC m x)
    exact (le_inf h1 h2).trans (le_iSup (fun x => K ⊓ JE Q C x) (Mv^[m] x))
  · exact iSup_le fun x => inf_le_left

/-- L4 with the chain from `S`: under the hypotheses of `diag_on_K_of_diag_on_S`, the dynamics
is block-monomial on the orbit span. -/
theorem blockMonomial_of_diag_S (hQ : ∀ t y, (Q t y).comp U = U.comp (Q (t + 1) y))
    (hC : ∀ t x, C (t + 1) x = C t (Mv x))
    (hinj : Function.Injective fun x => (C 0 x, C 1 x)) (Sx : V → Submodule R H)
    (hSx : ∀ x, Sx x ≤ JE Q C x) :
    let K := orbitSpan U (⨆ x, Sx x)
    K = (⨆ x, K ⊓ JE Q C x) ∧ iSupIndep (fun x => K ⊓ JE Q C x) ∧
      ∀ x, (K ⊓ JE Q C x).map U ≤ K ⊓ JE Q C (Mv x) :=
  blockMonomial_of_diag U Q C Mv hQ hC hinj _ (orbitSpan_invariant U _)
    (diag_on_K_of_diag_on_S U Q C Mv hQ hC Sx hSx)

end Records

section Weil

/-- **The native Weil class with three or more sites.** A bilinear form on the coordinate space
`Fin 2 × Fin n → R` (coordinates `(p_k, c_k)` as `(0, k)`, `(1, k)`) that vanishes on every pair of
coordinate vectors whose sites avoid some common site `i` is zero when `n ≥ 3`. -/
theorem weilForm_eq_zero {R : Type*} [CommRing R] {n : ℕ} (hn : 3 ≤ n)
    (B : LinearMap.BilinForm R (Fin 2 × Fin n → R))
    (h : ∀ (i : Fin n) (a b : Fin 2 × Fin n), a.2 ≠ i → b.2 ≠ i →
      B (Pi.single a 1) (Pi.single b 1) = 0) : B = 0 := by
  refine LinearMap.ext_basis (Pi.basisFun R _) (Pi.basisFun R _) fun a b => ?_
  simp only [Pi.basisFun_apply, LinearMap.zero_apply]
  have hcard : ({a.2, b.2} : Finset (Fin n)).card < (Finset.univ : Finset (Fin n)).card := by
    calc ({a.2, b.2} : Finset (Fin n)).card ≤ 2 := Finset.card_le_two
      _ < 3 := by norm_num
      _ ≤ n := hn
      _ = _ := by simp
  obtain ⟨i, -, hi⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
  exact h i a b (Ne.symm hi.1) (Ne.symm hi.2)

end Weil

section NonVac

/-! K-nonvac: the classical permutation model on `ZMod 3` (configurations, records and labels
`C t x = x + t`, update `x ↦ x + 1`, `U` the permutation of point functions, readouts the
indicators), with `S` the span of one point function. -/

abbrev H3 := ZMod 3 → ℚ

def U3 : H3 →ₗ[ℚ] H3 where
  toFun f z := f (z - 1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def Q3 (t : ℕ) (y : ZMod 3) : H3 →ₗ[ℚ] H3 where
  toFun f z := if y = z + t then f z else 0
  map_add' f g := by funext z; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c f := by funext z; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

def C3 (t : ℕ) (x : ZMod 3) : ZMod 3 := x + t

def S3 (x : ZMod 3) : Submodule ℚ H3 := if x = 0 then span ℚ {Pi.single 0 1} else ⊥

theorem nonvac_hQ : ∀ t y, (Q3 t y).comp U3 = U3.comp (Q3 (t + 1) y) := by
  intro t y
  apply LinearMap.ext
  intro f
  funext z
  simp only [LinearMap.comp_apply, Q3, U3, LinearMap.coe_mk, AddHom.coe_mk]
  have : z - 1 + ((t + 1 : ℕ) : ZMod 3) = z + (t : ZMod 3) := by push_cast; ring
  rw [this]

theorem nonvac_hC : ∀ t x, C3 (t + 1) x = C3 t (x + 1) := by
  intro t x; simp only [C3]; push_cast; ring

theorem nonvac_hinj : Function.Injective fun x => (C3 0 x, C3 1 x) := by
  intro x x' h
  simpa [C3] using congrArg Prod.fst h

theorem nonvac_single_mem : (Pi.single 0 1 : H3) ∈ JE Q3 C3 0 := by
  rw [mem_JE]
  intro t y
  funext z
  simp only [Q3, C3, LinearMap.coe_mk, AddHom.coe_mk, zero_add]
  by_cases hz : z = 0
  · subst hz; by_cases hy : y = (t : ZMod 3) <;> simp [hy]
  · by_cases hy : y = (t : ZMod 3) <;> simp [hy, hz]

theorem nonvac_hSx : ∀ x, S3 x ≤ JE Q3 C3 x := by
  intro x
  unfold S3
  split_ifs with hx
  · subst hx
    rw [span_le, Set.singleton_subset_iff]
    exact nonvac_single_mem
  · exact bot_le

theorem nonvac_S : (⨆ x, S3 x) = span ℚ {(Pi.single 0 1 : H3)} := by
  apply le_antisymm
  · refine iSup_le fun x => ?_
    unfold S3; split_ifs
    · exact le_rfl
    · exact bot_le
  · have : S3 0 = span ℚ {(Pi.single 0 1 : H3)} := by simp [S3]
    rw [← this]; exact le_iSup S3 0

/-- K-nonvac: the block of label `0` is nonzero, and `S` is not `U`-invariant (`S ≠ K`); the L4
conclusion holds on `K`. -/
theorem nonvac :
    (orbitSpan U3 (⨆ x, S3 x)) ⊓ JE Q3 C3 0 ≠ ⊥ ∧ (⨆ x, S3 x) ≠ orbitSpan U3 (⨆ x, S3 x) ∧
    (let K := orbitSpan U3 (⨆ x, S3 x)
     K = (⨆ x, K ⊓ JE Q3 C3 x) ∧ iSupIndep (fun x => K ⊓ JE Q3 C3 x) ∧
      ∀ x, (K ⊓ JE Q3 C3 x).map U3 ≤ K ⊓ JE Q3 C3 (x + 1)) := by
  have hmem : (Pi.single 0 1 : H3) ∈ orbitSpan U3 (⨆ x, S3 x) := by
    apply le_orbitSpan
    rw [nonvac_S]; exact subset_span rfl
  refine ⟨?_, ?_, blockMonomial_of_diag_S U3 Q3 C3 (· + 1) nonvac_hQ nonvac_hC nonvac_hinj S3
    nonvac_hSx⟩
  · intro h
    have : (Pi.single 0 1 : H3) ∈ (orbitSpan U3 (⨆ x, S3 x)) ⊓ JE Q3 C3 0 :=
      mem_inf.2 ⟨hmem, nonvac_single_mem⟩
    rw [h, mem_bot] at this
    have := congrFun this 0
    simp at this
  · intro h
    have hU : U3 (Pi.single 0 1) ∈ orbitSpan U3 (⨆ x, S3 x) :=
      orbitSpan_invariant U3 _ _ hmem
    rw [← h, nonvac_S, mem_span_singleton] at hU
    obtain ⟨a, ha⟩ := hU
    have h1 := congrFun ha 1
    simp [U3] at h1

end NonVac

end BornPhys

#print axioms BornPhys.JE_map
#print axioms BornPhys.JE_indep
#print axioms BornPhys.blockMonomial_of_diag
#print axioms BornPhys.diag_on_K_of_diag_on_S
#print axioms BornPhys.blockMonomial_of_diag_S
#print axioms BornPhys.weilForm_eq_zero
#print axioms BornPhys.nonvac
