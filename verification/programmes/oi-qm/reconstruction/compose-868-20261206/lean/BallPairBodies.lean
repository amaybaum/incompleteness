/-
  BallPairBodies.lean — COMPOSE-868, targets T2a, T2b and T2b′: for two copies of the ball the
  weak composite interface (COMP-1) does not determine the joint body.

  On the coordinate model `Model.modelData 3 3` with factor bodies `ball3`, the diagonal tables
  `diagM s` (`s` a sign vector) are normalized and nonnegative on every product of effects, so
  they lie in the maximal body, and they are separated from the convex hull of the product states
  by an explicit linear functional with value `-2`. Hence `ball3MinComposite.Ω` is a proper subset
  of `ball3MaxComposite.Ω`: two distinct locally tomographic composites over the same product data.

  Conditional mathematics on the interface; nothing here supplies the interface from an OI
  construction or selects a joint body.
-/
import OIBridge.CompositeInterface
import OIBridge.CompositeDimension

namespace OIBridge
namespace Compose868

noncomputable section

open Set KInfFoundations CompositeInterface CompositeInterface.Model

/-- The diagonal table with signs `s` on the three spatial indices. -/
def diagM (s : Fin 3 → ℝ) : Carrier 3 3 := fun μ ν => if μ = ν then hom s μ else 0

theorem hom3_1 (x : Fin 3 → ℝ) : hom x 1 = x 0 := hom_succ x 0
theorem hom3_2 (x : Fin 3 → ℝ) : hom x 2 = x 1 := hom_succ x 1
theorem hom3_3 (x : Fin 3 → ℝ) : hom x 3 = x 2 := hom_succ x 2

/-- Evaluation of an affine functional of the ball chart in its homogeneous coefficients. -/
theorem eval_coeff3 (e : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (x : Fin 3 → ℝ) :
    e x = coeff e 0 + coeff e 1 * x 0 + coeff e 2 * x 1 + coeff e 3 * x 2 := by
  rw [← sum_coeff_hom e x, Fin.sum_univ_four, hom_zero, mul_one, hom3_1, hom3_2, hom3_3]

/-- The coefficients of an effect on the ball: the constant term dominates the Euclidean norm of
the linear part. -/
theorem coeff_bound_of_effect {e : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} (he : IsEffectOn ball3 e) :
    0 ≤ coeff e 0 ∧ coeff e 1 ^ 2 + coeff e 2 ^ 2 + coeff e 3 ^ 2 ≤ coeff e 0 ^ 2 := by
  set c0 := coeff e 0
  set c1 := coeff e 1
  set c2 := coeff e 2
  set c3 := coeff e 3
  have h0 : 0 ≤ c0 := by
    have := (he 0 zero_mem_ball3).1
    rw [eval_coeff3] at this
    simpa using this
  refine ⟨h0, ?_⟩
  set C := c1 ^ 2 + c2 ^ 2 + c3 ^ 2 with hC
  rcases eq_or_lt_of_le (show 0 ≤ C by positivity) with hz | hpos
  · rw [← hz]; positivity
  set r := Real.sqrt C with hr
  have hr0 : 0 < r := Real.sqrt_pos.mpr hpos
  have hrr : r ^ 2 = C := Real.sq_sqrt hpos.le
  set x : Fin 3 → ℝ := ![-c1 / r, -c2 / r, -c3 / r] with hx
  have hxmem : x ∈ ball3 := by
    rw [mem_ball3]
    simp only [hx, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    rw [div_pow, div_pow, div_pow, ← add_div, ← add_div, neg_sq, neg_sq, neg_sq, ← hC, hrr,
      div_self hpos.ne']
  have hval := (he x hxmem).1
  rw [eval_coeff3] at hval
  simp only [hx, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at hval
  have hsum : c1 * (-c1 / r) + c2 * (-c2 / r) + c3 * (-c3 / r) = -r := by
    field_simp
    nlinarith [hrr]
  have hge : r ≤ c0 := by linarith
  nlinarith [hrr]

/-- The value of a product effect on a diagonal table. -/
theorem pEff_diagM (e f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (s : Fin 3 → ℝ) :
    pEff e f (diagM s) = coeff e 0 * coeff f 0 + s 0 * (coeff e 1 * coeff f 1) +
      s 1 * (coeff e 2 * coeff f 2) + s 2 * (coeff e 3 * coeff f 3) := by
  rw [pEff_apply]
  simp [Fin.sum_univ_four, diagM, hom_zero, hom3_1, hom3_2, hom3_3]
  ring

/-- Cauchy–Schwarz with signs, in the form needed for positivity. -/
theorem diag_pos_aux {c0 c1 c2 c3 d0 d1 d2 d3 s0 s1 s2 : ℝ} (hc0 : 0 ≤ c0) (hd0 : 0 ≤ d0)
    (hc : c1 ^ 2 + c2 ^ 2 + c3 ^ 2 ≤ c0 ^ 2) (hd : d1 ^ 2 + d2 ^ 2 + d3 ^ 2 ≤ d0 ^ 2)
    (hs0 : s0 ^ 2 ≤ 1) (hs1 : s1 ^ 2 ≤ 1) (hs2 : s2 ^ 2 ≤ 1) :
    0 ≤ c0 * d0 + s0 * (c1 * d1) + s1 * (c2 * d2) + s2 * (c3 * d3) := by
  set u1 := s0 * d1
  set u2 := s1 * d2
  set u3 := s2 * d3
  have hu : u1 ^ 2 + u2 ^ 2 + u3 ^ 2 ≤ d0 ^ 2 := by
    have h1 : u1 ^ 2 ≤ d1 ^ 2 := by
      simp only [u1, mul_pow]; nlinarith [sq_nonneg d1]
    have h2 : u2 ^ 2 ≤ d2 ^ 2 := by
      simp only [u2, mul_pow]; nlinarith [sq_nonneg d2]
    have h3 : u3 ^ 2 ≤ d3 ^ 2 := by
      simp only [u3, mul_pow]; nlinarith [sq_nonneg d3]
    linarith
  have hX : s0 * (c1 * d1) + s1 * (c2 * d2) + s2 * (c3 * d3) = c1 * u1 + c2 * u2 + c3 * u3 := by
    simp only [u1, u2, u3]; ring
  have hcs : (c1 * u1 + c2 * u2 + c3 * u3) ^ 2 ≤ (c1 ^ 2 + c2 ^ 2 + c3 ^ 2) *
      (u1 ^ 2 + u2 ^ 2 + u3 ^ 2) := by
    nlinarith [sq_nonneg (c1 * u2 - c2 * u1), sq_nonneg (c1 * u3 - c3 * u1),
      sq_nonneg (c2 * u3 - c3 * u2)]
  have hprod : (c1 ^ 2 + c2 ^ 2 + c3 ^ 2) * (u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ≤ (c0 * d0) ^ 2 := by
    rw [show (c0 * d0) ^ 2 = c0 ^ 2 * d0 ^ 2 by ring]
    exact mul_le_mul hc hu (by positivity) (sq_nonneg _)
  have hcd : 0 ≤ c0 * d0 := mul_nonneg hc0 hd0
  have hgoal : c0 * d0 + s0 * (c1 * d1) + s1 * (c2 * d2) + s2 * (c3 * d3) =
      c0 * d0 + (c1 * u1 + c2 * u2 + c3 * u3) := by rw [← hX]; ring
  rw [hgoal]
  nlinarith [sq_nonneg (c1 * u1 + c2 * u2 + c3 * u3 + c0 * d0)]

/-- **T2a (model form).** A diagonal table with entries of absolute value at most one on the
spatial indices lies in the maximal body of the ball pair. -/
theorem diagM_mem_maxBody {s : Fin 3 → ℝ} (hs : ∀ j, s j ^ 2 ≤ 1) :
    diagM s ∈ (modelData 3 3).maxBody ball3 ball3 := by
  refine ⟨?_, fun e f he hf => ?_⟩
  · rw [modelData_prodEff, pEff_diagM]
    have h1 : ∀ i : Fin 3, coeff (unitEff 3) i.succ = 0 := fun i => by
      rw [coeff_succ, unitEff_linear, LinearMap.zero_apply]
    have h0 : coeff (unitEff 3) 0 = 1 := by rw [coeff_zero, unitEff_apply]
    rw [h0, show (1 : Fin 4) = Fin.succ 0 from rfl, show (2 : Fin 4) = Fin.succ 1 from rfl,
      show (3 : Fin 4) = Fin.succ 2 from rfl, h1, h1, h1]
    ring
  · rw [modelData_prodEff, pEff_diagM]
    obtain ⟨hc0, hc⟩ := coeff_bound_of_effect he
    obtain ⟨hd0, hd⟩ := coeff_bound_of_effect hf
    exact diag_pos_aux hc0 hd0 hc hd (hs 0) (hs 1) (hs 2)

/-- The separating functional of a sign vector. -/
def sepL (s : Fin 3 → ℝ) (ω : Carrier 3 3) : ℝ :=
  ω 0 0 - s 0 * ω 1 1 - s 1 * ω 2 2 - s 2 * ω 3 3

theorem sepL_pState {s : Fin 3 → ℝ} (hs : ∀ j, s j ^ 2 = 1) {x y : Fin 3 → ℝ} (hx : x ∈ ball3)
    (hy : y ∈ ball3) : 0 ≤ sepL s (pState x y) := by
  rw [mem_ball3] at hx hy
  simp only [sepL, pState, hom_zero, hom3_1, hom3_2, hom3_3]
  nlinarith [sq_nonneg (x 0 - s 0 * y 0), sq_nonneg (x 1 - s 1 * y 1),
    sq_nonneg (x 2 - s 2 * y 2), hs 0, hs 1, hs 2]

theorem convex_sepL (s : Fin 3 → ℝ) : Convex ℝ {ω : Carrier 3 3 | 0 ≤ sepL s ω} := by
  intro ω hω ω' hω' a b ha hb hab
  simp only [Set.mem_ofPred_eq, sepL, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hω hω' ⊢
  nlinarith [mul_nonneg ha hω, mul_nonneg hb hω']

/-- **T2b (model form).** A diagonal table with a sign vector is outside the minimal body. -/
theorem diagM_not_mem_minBody {s : Fin 3 → ℝ} (hs : ∀ j, s j ^ 2 = 1) :
    diagM s ∉ (modelData 3 3).minBody ball3 ball3 := by
  intro hmem
  have hsub : Set.image2 (modelData 3 3).prodState ball3 ball3 ⊆ {ω | 0 ≤ sepL s ω} := by
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact sepL_pState hs hx hy
  have h := convexHull_min hsub (convex_sepL s) hmem
  simp only [Set.mem_ofPred_eq, sepL, diagM, if_true, hom_zero, hom3_1, hom3_2, hom3_3] at h
  nlinarith [hs 0, hs 1, hs 2]

/-- **T2b′ (interface form).** The all-ones diagonal table lies in the maximal composite of the
ball pair and not in the minimal one; the minimal body is a proper subset of the maximal body. -/
theorem diagM_one_separates :
    diagM (fun _ => 1) ∈ ball3MaxComposite.Ω ∧ diagM (fun _ => 1) ∉ ball3MinComposite.Ω :=
  ⟨diagM_mem_maxBody fun _ => by norm_num, diagM_not_mem_minBody fun _ => by norm_num⟩

theorem ball3Min_ssubset_ball3Max : ball3MinComposite.Ω ⊂ ball3MaxComposite.Ω :=
  Set.ssubset_iff_subset_ne.mpr ⟨ball3Min_subset_ball3Max, fun h =>
    diagM_one_separates.2 (h ▸ diagM_one_separates.1)⟩

/-! ### The same facts on the DIM-1 carrier of the pair theorems -/

/-- The two homogenizations agree. -/
theorem dim_hom_eq (x : Fin 3 → ℝ) : CompositeDimension.hom x = hom x := rfl

theorem dim_prodState_eq (x y : Fin 3 → ℝ) :
    CompositeDimension.prodState x y = pState x y := rfl

/-- The DIM-1 product-effect value is the model pairing. -/
theorem prodEffVal_eq_pEff (e f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (ω : Carrier 3 3) :
    CompositeDimension.prodEffVal e f ω = pEff e f ω := by
  have he : CompositeDimension.ehom e = coeff e := rfl
  have hf : CompositeDimension.ehom f = coeff f := rfl
  rw [CompositeDimension.prodEffVal, he, hf, CompositeDimension.pairVal, pEff_apply]
  refine Finset.sum_congr rfl fun μ _ => Finset.sum_congr rfl fun ν _ => ?_
  ring

/-- **T2a.** A diagonal table with entries of absolute value at most one on the spatial indices is
a joint state of two copies of `eball 3`. -/
theorem diagM_mem_jointStates {s : Fin 3 → ℝ} (hs : ∀ j, s j ^ 2 ≤ 1) :
    diagM s ∈ CompositeDimension.jointStates (TransitiveBody.eball 3) := by
  have h := diagM_mem_maxBody hs
  rw [TransitiveBody.eball_three]
  refine ⟨fun e f he hf => ?_, by simp [diagM, hom_zero]⟩
  rw [prodEffVal_eq_pEff]
  exact h.2 e f he hf

/-- **T2b.** A diagonal table with a sign vector is outside the convex hull of the product states
of two copies of `eball 3`. -/
theorem diagM_not_mem_convexHull_products {s : Fin 3 → ℝ} (hs : ∀ j, s j ^ 2 = 1) :
    diagM s ∉ convexHull ℝ (Set.image2 CompositeDimension.prodState (TransitiveBody.eball 3)
      (TransitiveBody.eball 3)) := by
  rw [TransitiveBody.eball_three]
  exact diagM_not_mem_minBody hs

end

#print axioms diagM_mem_jointStates
#print axioms diagM_not_mem_convexHull_products
#print axioms diagM_mem_maxBody
#print axioms diagM_not_mem_minBody
#print axioms diagM_one_separates
#print axioms ball3Min_ssubset_ball3Max

end Compose868
end OIBridge
