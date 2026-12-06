/-
  BallPairBodies.lean — COMPOSE-868, targets T2a, T2b, T2b′, T2c and T3a: for two Euclidean balls
  the weak composite interface (COMP-1) does not determine the joint body.

  On the coordinate model `Model.modelData 3 3` with factor bodies `ball3`, the diagonal tables
  `diagM s` (`s` a sign vector) are normalized and nonnegative on every product of effects, so
  they lie in the maximal body, and they are separated from the convex hull of the product states
  by an explicit linear functional with value `-2`. Hence `ball3MinComposite.Ω` is a proper subset
  of `ball3MaxComposite.Ω`: two distinct locally tomographic composites over the same product data.

  T2c. The tables whose image under the Pauli dictionary of `EqvK2Schema` is positive semidefinite
  (`Q3`) contain the product states (`prodState_mem_Q3`, through `Matrix.PosSemidef.kronecker`) and
  lie in the maximal cone (`Q3_subset_maxCone`). Their normalized part `ΩQ` is the body of a third
  locally tomographic composite over the same product data (`quantumComposite`), strictly between
  the minimal and the maximal body (`three_bodies`): the singlet table `diagM (fun _ => -1)` is in
  `ΩQ` and not in the minimal body, and `diagM (fun _ => 1)` is in the maximal body and not in `Q3`.

  T3a (`eball_minBody_ne_maxBody`). For `eball d`, `eball d'` with `d, d' ≥ 2` the minimal and
  maximal bodies of `Model.modelData d d'` differ: the table with entries one at `(0, 0)`,
  `(1, 1)` and `(2, 2)` is in the maximal body and is separated from the products by a linear
  functional with value `-1`. The general statement for non-simplex factors (T3) is not proved here.

  CHSH countercontrol for T1d (`chsh_countercontrol`): with the tests `(1 + a · x) / 2` on `ball3`
  and the correlation convention of `ClassicalComposition.lean`, the CHSH combination is `14/5` at
  `diagM (fun _ => 1)` and `-14/5` at the singlet table, by exact arithmetic.

  Conditional mathematics on the interface; nothing here supplies the interface from an OI
  construction or selects a joint body.
-/
import OIBridge.CompositeInterface
import OIBridge.CompositeDimension
import OIBridge.EqvK2Converse
import Mathlib.Analysis.Matrix.Order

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

/-! ### T2c: the quantum body between the minimal and maximal bodies -/

section QuantumBody

open Matrix EqvK2Schema MonoidalCompletion CompositeDimension
open scoped ComplexOrder Kronecker

theorem tokMat_isHermitian (v : HVec 3) : (tokMat v).IsHermitian := by
  rw [EqvK2Converse.tokMat_eq]
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;> simp

theorem tensorOf_eq_kronecker (A B : Matrix (Fin 2) (Fin 2) ℂ) : tensorOf A B = A ⊗ₖ B := by
  ext p q; rfl

theorem tokMat_posSemidef {v : HVec 3} (h0 : 0 ≤ v 0)
    (h : v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 ≤ v 0 ^ 2) : (tokMat v).PosSemidef := by
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg (tokMat_isHermitian v) fun u => ?_
  rw [EqvK2Converse.tokMat_eq, Complex.nonneg_iff]
  simp [dotProduct, mulVec, Fin.sum_univ_two, Complex.mul_re, Complex.mul_im]
  constructor
  · generalize (u 0).re = a1, (u 0).im = a2, (u 1).re = b1, (u 1).im = b2
    have hv3 : v 3 ^ 2 ≤ v 0 ^ 2 := by nlinarith [sq_nonneg (v 1), sq_nonneg (v 2)]
    have hP : 0 ≤ v 0 + v 3 := by nlinarith [sq_nonneg (v 0 + v 3), sq_nonneg (v 0 - v 3)]
    have hQ : 0 ≤ v 0 - v 3 := by nlinarith [sq_nonneg (v 0 + v 3), sq_nonneg (v 0 - v 3)]
    have hW : v 1 ^ 2 + v 2 ^ 2 ≤ (v 0 + v 3) * (v 0 - v 3) := by nlinarith
    have key : (v 0 + v 3) * (2 * (a1 * ((v 0 + v 3) / 2 * a1 + (v 1 / 2 * b1 - -v 2 / 2 * b2)) +
        a2 * ((v 0 + v 3) / 2 * a2 + (v 1 / 2 * b2 + -v 2 / 2 * b1)) +
      (b1 * (v 1 / 2 * a1 - v 2 / 2 * a2 + (v 0 - v 3) / 2 * b1) +
        b2 * (v 1 / 2 * a2 + v 2 / 2 * a1 + (v 0 - v 3) / 2 * b2)))) =
        ((v 0 + v 3) * a1 + v 1 * b1 + v 2 * b2) ^ 2 +
        ((v 0 + v 3) * a2 + v 1 * b2 - v 2 * b1) ^ 2 +
        ((v 0 + v 3) * (v 0 - v 3) - v 1 ^ 2 - v 2 ^ 2) * (b1 ^ 2 + b2 ^ 2) := by ring
    rcases eq_or_lt_of_le hP with hP0 | hPpos
    · have h1 : v 1 = 0 := by nlinarith [sq_nonneg (v 1), sq_nonneg (v 2)]
      have h2 : v 2 = 0 := by nlinarith [sq_nonneg (v 1), sq_nonneg (v 2)]
      rw [← hP0, h1, h2]
      nlinarith [mul_nonneg hQ (add_nonneg (sq_nonneg b1) (sq_nonneg b2))]
    · have hpos : 0 ≤ (v 0 + v 3) * (2 * (a1 * ((v 0 + v 3) / 2 * a1 + (v 1 / 2 * b1 - -v 2 / 2 * b2)) +
        a2 * ((v 0 + v 3) / 2 * a2 + (v 1 / 2 * b2 + -v 2 / 2 * b1)) +
      (b1 * (v 1 / 2 * a1 - v 2 / 2 * a2 + (v 0 - v 3) / 2 * b1) +
        b2 * (v 1 / 2 * a2 + v 2 / 2 * a1 + (v 0 - v 3) / 2 * b2)))) := by
        rw [key]
        have := mul_nonneg (sub_nonneg.mpr hW) (add_nonneg (sq_nonneg b1) (sq_nonneg b2))
        nlinarith [sq_nonneg ((v 0 + v 3) * a1 + v 1 * b1 + v 2 * b2),
          sq_nonneg ((v 0 + v 3) * a2 + v 1 * b2 - v 2 * b1)]
      have := (mul_nonneg_iff_of_pos_left hPpos).mp hpos
      linarith
  · ring

theorem tens_mem_Q3 {X Y : HVec 3} (hX0 : 0 ≤ X 0) (hX : X 1 ^ 2 + X 2 ^ 2 + X 3 ^ 2 ≤ X 0 ^ 2)
    (hY0 : 0 ≤ Y 0) (hY : Y 1 ^ 2 + Y 2 ^ 2 + Y 3 ^ 2 ≤ Y 0 ^ 2) : tens X Y ∈ Q3 := by
  show (dict (tens X Y)).PosSemidef
  rw [dict_tens, tensorOf_eq_kronecker]
  exact (tokMat_posSemidef hX0 hX).kronecker (tokMat_posSemidef hY0 hY)

theorem hom_bound {x : Fin 3 → ℝ} (hx : x ∈ TransitiveBody.eball 3) :
    0 ≤ CompositeDimension.hom x 0 ∧ CompositeDimension.hom x 1 ^ 2 + CompositeDimension.hom x 2 ^ 2 +
      CompositeDimension.hom x 3 ^ 2 ≤ CompositeDimension.hom x 0 ^ 2 := by
  have : ∑ j, x j ^ 2 ≤ 1 := hx
  rw [Fin.sum_univ_three] at this
  refine ⟨by simp [CompositeDimension.hom], ?_⟩
  have h1 : CompositeDimension.hom x 1 = x 0 := CompositeDimension.hom_succ x 0
  have h2 : CompositeDimension.hom x 2 = x 1 := CompositeDimension.hom_succ x 1
  have h3 : CompositeDimension.hom x 3 = x 2 := CompositeDimension.hom_succ x 2
  rw [h1, h2, h3, CompositeDimension.hom_zero]
  linarith


/-- **T2c (i).** Product states of two copies of `eball 3` have positive semidefinite dictionary
image. -/
theorem prodState_mem_Q3 {x y : Fin 3 → ℝ} (hx : x ∈ TransitiveBody.eball 3)
    (hy : y ∈ TransitiveBody.eball 3) : CompositeDimension.prodState x y ∈ Q3 :=
  tens_mem_Q3 (hom_bound hx).1 (hom_bound hx).2 (hom_bound hy).1 (hom_bound hy).2

theorem ehom_bound {e : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} (he : IsEffectOn (TransitiveBody.eball 3) e) :
    0 ≤ ehom e 0 ∧ ehom e 1 ^ 2 + ehom e 2 ^ 2 + ehom e 3 ^ 2 ≤ ehom e 0 ^ 2 := by
  rw [TransitiveBody.eball_three] at he
  exact coeff_bound_of_effect he

/-- **T2c (ii).** Every table with positive semidefinite dictionary image is nonnegative on every
product of effects of `eball 3`. -/
theorem Q3_subset_maxCone : Q3 ⊆ maxCone (TransitiveBody.eball 3) := by
  intro ω hω e f he hf
  have ht := tens_mem_Q3 (ehom_bound he).1 (ehom_bound he).2 (ehom_bound hf).1 (ehom_bound hf).2
  have h := mem_dualW.mp (Q3_subset_dualW ht) ω hω
  have heq : prodEffVal e f ω = ipW ω (tens (ehom e) (ehom f)) := by
    simp only [prodEffVal, pairVal, ipW, tens_apply]
    refine Finset.sum_congr rfl fun μ _ => Finset.sum_congr rfl fun ν _ => ?_
    ring
  rw [heq]
  exact h

/-- The normalized quantum body of the ball pair. -/
def ΩQ : Set (Carrier 3 3) := {ω | ω ∈ Q3 ∧ ω 0 0 = 1}

/-- **T2c (iii).** The quantum body is convex. -/
theorem convex_ΩQ : Convex ℝ ΩQ := by
  intro ω hω ω' hω' a b ha hb hab
  refine ⟨?_, ?_⟩
  · show (dict (a • ω + b • ω')).PosSemidef
    rw [dict_add, dict_smul, dict_smul]
    exact (hω.1.smul ha).add (hω'.1.smul hb)
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hω.2, hω'.2, mul_one, hab]

theorem pEff_unit_unit (ω : Carrier 3 3) : pEff (unitEff 3) (unitEff 3) ω = ω 0 0 := by
  have h1 : ∀ i : Fin 3, coeff (unitEff 3) i.succ = 0 := fun i => by
    rw [coeff_succ, unitEff_linear, LinearMap.zero_apply]
  have h0 : coeff (unitEff 3) 0 = 1 := by rw [coeff_zero, unitEff_apply]
  rw [pEff_apply]
  simp [Fin.sum_univ_succ, h0, h1]

theorem ΩQ_subset_maxBody : ΩQ ⊆ (modelData 3 3).maxBody ball3 ball3 := by
  intro ω hω
  refine ⟨by rw [modelData_prodEff, pEff_unit_unit]; exact hω.2, fun e f he hf => ?_⟩
  rw [← TransitiveBody.eball_three] at he hf
  rw [modelData_prodEff, ← prodEffVal_eq_pEff]
  exact Q3_subset_maxCone hω.1 e f he hf

/-- **T2c, the quantum composite.** The quantum body over the product data of the coordinate model
is a locally tomographic composite of two copies of `ball3`; (iv) is its field `lt`. -/
def quantumComposite : Composite ball3 ball3 (Carrier 3 3) where
  toProductData := modelData 3 3
  Ω := ΩQ
  convex := convex_ΩQ
  prod_mem x hx y hy := ⟨prodState_mem_Q3 (TransitiveBody.eball_three ▸ hx)
    (TransitiveBody.eball_three ▸ hy), by
      show Model.hom x 0 * Model.hom y 0 = 1
      rw [Model.hom_zero, Model.hom_zero, one_mul]⟩
  prodEff_effect e f he hf ω hω :=
    (modelData 3 3).isEffectOn_maxBody ball3 ball3 he hf ω (ΩQ_subset_maxBody hω)
  prodEff_unit ω hω := by rw [modelData_prodEff, pEff_unit_unit]; exact hω.2
  lt _ _ _ _ H := modelData_ext fun e f =>
    (modelData 3 3).prodEff_eq_of_eff_eq (boundedAffine_of_isCompact ball3_isCompact)
      (boundedAffine_of_isCompact ball3_isCompact) H e f

/-- The singlet table: `diagM` with all spatial signs `-1`. -/
theorem diagM_neg_eq : diagM (fun _ => -1) =
    fun μ ν : Fin 4 => if μ = ν then (if μ = 0 then (1 : ℝ) else -1) else 0 := by
  funext μ ν
  fin_cases μ <;> fin_cases ν <;> rfl

/-- **T2c witness.** The singlet table lies in `Q3`. -/
theorem singlet_mem_Q3 : diagM (fun _ => -1) ∈ Q3 := by
  rw [diagM_neg_eq]
  show (dict _).PosSemidef
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg (dict_isHermitian _) fun u => ?_
  rw [Complex.nonneg_iff]
  simp [dict, dotProduct, mulVec, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_four,
    pauli, Matrix.one_apply, Complex.mul_re, Complex.mul_im]
  constructor
  · nlinarith [sq_nonneg ((u (0, 1)).re - (u (1, 0)).re), sq_nonneg ((u (0, 1)).im - (u (1, 0)).im)]
  · ring

/-- **T2c witness.** The all-ones diagonal table is not in `Q3`: its table pairing with the singlet
table is `-2`, while `Q3` is contained in its dual. -/
theorem diagM_one_not_mem_Q3 : diagM (fun _ => 1) ∉ Q3 := by
  intro h
  have hpair := mem_dualW.mp (Q3_subset_dualW singlet_mem_Q3) _ h
  have hval : ipW (diagM (fun _ => 1)) (diagM (fun _ => -1)) = -2 := by
    rw [diagM_neg_eq]
    simp [ipW, Fin.sum_univ_four, diagM, Model.hom_zero, hom3_1, hom3_2, hom3_3]
    norm_num
  linarith

/-- **T2c.** Three distinct locally tomographic composites over the same product data:
`ball3MinComposite.Ω ⊂ quantumComposite.Ω ⊂ ball3MaxComposite.Ω`. -/
theorem three_bodies :
    ball3MinComposite.Ω ⊂ quantumComposite.Ω ∧ quantumComposite.Ω ⊂ ball3MaxComposite.Ω := by
  have hs : ∀ j : Fin 3, (fun _ => (-1 : ℝ)) j ^ 2 = 1 := fun _ => by norm_num
  have hsing : diagM (fun _ => -1) ∈ quantumComposite.Ω :=
    ⟨singlet_mem_Q3, by simp [diagM, Model.hom_zero]⟩
  refine ⟨Set.ssubset_iff_subset_ne.mpr ⟨quantumComposite.toPreComposite.minBody_subset,
    fun h => diagM_not_mem_minBody hs (show diagM (fun _ => -1) ∈ ball3MinComposite.Ω from h ▸ hsing)⟩,
    Set.ssubset_iff_subset_ne.mpr ⟨quantumComposite.toPreComposite.subset_maxBody,
    fun h => diagM_one_not_mem_Q3 (h ▸ diagM_one_separates.1).1⟩⟩

end QuantumBody

/-! ### CHSH countercontrol for T1d -/

section CHSHControl

/-- The linear functional `x ↦ a · x` of the chart. -/
def obs (a : Fin 3 → ℝ) : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ := ∑ i, a i • coord i

theorem obs_apply (a x : Fin 3 → ℝ) : obs a x = a 0 * x 0 + a 1 * x 1 + a 2 * x 2 := by
  rw [obs, affine_sum_apply, Fin.sum_univ_three]
  simp only [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, coord_apply]

theorem coeff_obs (a : Fin 3 → ℝ) : coeff (obs a) 0 = 0 ∧ coeff (obs a) 1 = a 0 ∧
    coeff (obs a) 2 = a 1 ∧ coeff (obs a) 3 = a 2 := by
  have h : ∀ x : Fin 3 → ℝ, coeff (obs a) 0 + coeff (obs a) 1 * x 0 + coeff (obs a) 2 * x 1 +
      coeff (obs a) 3 * x 2 = a 0 * x 0 + a 1 * x 1 + a 2 * x 2 := fun x =>
    (eval_coeff3 (obs a) x).symm.trans (obs_apply a x)
  have h0 := h ![0, 0, 0]
  have h1 := h ![1, 0, 0]
  have h2 := h ![0, 1, 0]
  have h3 := h ![0, 0, 1]
  simp at h0 h1 h2 h3
  refine ⟨h0, ?_, ?_, ?_⟩ <;> linarith

/-- The two-outcome test `(1 + a · x) / 2`. -/
def tEff (a : Fin 3 → ℝ) : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ := (1 / 2 : ℝ) • unitEff 3 + (1 / 2 : ℝ) • obs a

theorem tEff_isEffectOn {a : Fin 3 → ℝ} (ha : a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 = 1) :
    IsEffectOn ball3 (tEff a) := by
  intro x hx
  have hx' : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 ≤ 1 := hx
  have hv : tEff a x = 1 / 2 + (a 0 * x 0 + a 1 * x 1 + a 2 * x 2) / 2 := by
    simp only [tEff, AffineMap.coe_add, AffineMap.coe_smul, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, unitEff_apply, obs_apply]
    ring
  have hcs : (a 0 * x 0 + a 1 * x 1 + a 2 * x 2) ^ 2 ≤ 1 := by
    nlinarith [sq_nonneg (a 0 * x 1 - a 1 * x 0), sq_nonneg (a 0 * x 2 - a 2 * x 0),
      sq_nonneg (a 1 * x 2 - a 2 * x 1)]
  rw [hv]
  constructor <;> nlinarith [sq_nonneg (a 0 * x 0 + a 1 * x 1 + a 2 * x 2 - 1),
    sq_nonneg (a 0 * x 0 + a 1 * x 1 + a 2 * x 2 + 1)]

theorem two_tEff_sub (a : Fin 3 → ℝ) : (2 : ℝ) • tEff a - unitEff 3 = obs a := by
  refine AffineMap.ext fun x => ?_
  simp only [tEff, AffineMap.coe_sub, AffineMap.coe_add, AffineMap.coe_smul, Pi.sub_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, unitEff_apply]
  ring

/-- The correlation of two two-outcome tests at a table of the coordinate model. It is definitionally
`corr P` of `ClassicalComposition.lean` for `P` the maximal or the quantum ball-pair composite
(checked by `rfl` when the two modules are compiled together). -/
def corrM (e f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (ω : Carrier 3 3) : ℝ :=
  (modelData 3 3).prodEff ((2 : ℝ) • e - unitEff 3) ((2 : ℝ) • f - unitEff 3) ω

theorem corrM_tEff_diagM (a b s : Fin 3 → ℝ) :
    corrM (tEff a) (tEff b) (diagM s) = s 0 * (a 0 * b 0) + s 1 * (a 1 * b 1) + s 2 * (a 2 * b 2) := by
  rw [corrM, two_tEff_sub, two_tEff_sub, modelData_prodEff, pEff_diagM]
  obtain ⟨ha0, ha1, ha2, ha3⟩ := coeff_obs a
  obtain ⟨hb0, hb1, hb2, hb3⟩ := coeff_obs b
  rw [ha0, ha1, ha2, ha3, hb0, hb1, hb2, hb3]
  ring

/-- The test directions of the countercontrol. -/
def aDir : Fin 2 → Fin 3 → ℝ := ![![1, 0, 0], ![0, 1, 0]]
def bDir : Fin 2 → Fin 3 → ℝ := ![![3 / 5, 4 / 5, 0], ![4 / 5, -3 / 5, 0]]

/-- The CHSH combination at a table of the coordinate model for the countercontrol's tests. -/
def chshM (ω : Carrier 3 3) : ℝ :=
  corrM (tEff (aDir 0)) (tEff (bDir 0)) ω + corrM (tEff (aDir 0)) (tEff (bDir 1)) ω +
    corrM (tEff (aDir 1)) (tEff (bDir 0)) ω - corrM (tEff (aDir 1)) (tEff (bDir 1)) ω

/-- **CHSH countercontrol for T1d.** The tests are effects on `ball3`; at the table
`diagM (fun _ => 1)` of the maximal ball-pair body the CHSH combination is `14/5`, and at the
singlet table of the quantum body it is `-14/5`. Both exceed `2` in absolute value, so the bound of
T1d is not a property of every pre-composite. -/
theorem chsh_countercontrol :
    (∀ i, IsEffectOn ball3 (tEff (aDir i))) ∧ (∀ j, IsEffectOn ball3 (tEff (bDir j))) ∧
    diagM (fun _ => 1) ∈ ball3MaxComposite.Ω ∧ chshM (diagM (fun _ => 1)) = 14 / 5 ∧
    diagM (fun _ => -1) ∈ quantumComposite.Ω ∧ chshM (diagM (fun _ => -1)) = -(14 / 5) := by
  refine ⟨fun i => tEff_isEffectOn ?_, fun j => tEff_isEffectOn ?_, diagM_one_separates.1, ?_,
    ⟨singlet_mem_Q3, by simp [diagM, Model.hom_zero]⟩, ?_⟩
  · fin_cases i <;> simp [aDir]
  · fin_cases j <;> simp [bDir] <;> norm_num
  · simp only [chshM, corrM_tEff_diagM]; simp [aDir, bDir]; norm_num
  · simp only [chshM, corrM_tEff_diagM]; simp [aDir, bDir]; norm_num

end CHSHControl

/-! ### T3a: two Euclidean balls of dimension at least two -/

section TwoBalls

variable {d d' : ℕ}

/-- An affine functional of the chart in its homogeneous coefficients. -/
theorem eval_coeff (e : (Fin d → ℝ) →ᵃ[ℝ] ℝ) (x : Fin d → ℝ) :
    e x = coeff e 0 + ∑ i, coeff e i.succ * x i := by
  rw [← sum_coeff_hom e x, Fin.sum_univ_succ, hom_zero, mul_one]
  exact congrArg (fun s => _ + s) (Finset.sum_congr rfl fun i _ => by rw [hom_succ])

/-- The point with coordinates `a`, `b` at `i₁`, `i₂` and zero elsewhere. -/
def pt2 (i₁ i₂ : Fin d) (a b : ℝ) : Fin d → ℝ :=
  fun j => a * (if j = i₁ then 1 else 0) + b * (if j = i₂ then 1 else 0)

theorem sum_mul_pt2 (c : Fin d → ℝ) (i₁ i₂ : Fin d) (a b : ℝ) :
    ∑ j, c j * pt2 i₁ i₂ a b j = a * c i₁ + b * c i₂ := by
  simp only [pt2, mul_add, Finset.sum_add_distrib, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

theorem sum_sq_pt2 {i₁ i₂ : Fin d} (h12 : i₁ ≠ i₂) (a b : ℝ) :
    ∑ j, pt2 i₁ i₂ a b j ^ 2 = a ^ 2 + b ^ 2 := by
  have h : ∀ j, pt2 i₁ i₂ a b j ^ 2 =
      a ^ 2 * (if j = i₁ then 1 else 0) + b ^ 2 * (if j = i₂ then 1 else 0) := fun j => by
    simp only [pt2]
    by_cases h1 : j = i₁
    · subst h1; simp [h12]
    · by_cases h2 : j = i₂
      · subst h2; simp [h1]
      · simp [h1, h2]
  rw [Finset.sum_congr rfl fun j _ => h j]
  simp only [Finset.sum_add_distrib, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]

theorem pair_sq_le {x : Fin d → ℝ} (hx : x ∈ TransitiveBody.eball d) {i₁ i₂ : Fin d}
    (h12 : i₁ ≠ i₂) : x i₁ ^ 2 + x i₂ ^ 2 ≤ 1 := by
  have hx' : ∑ j, x j ^ 2 ≤ 1 := hx
  have h := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ {i₁, i₂})
    (fun j _ _ => sq_nonneg (x j))
  rw [Finset.sum_pair h12] at h
  linarith

/-- The coefficients of an effect on a Euclidean ball, on two coordinates. -/
theorem coeff_bound2 {i₁ i₂ : Fin d} (h12 : i₁ ≠ i₂) {e : (Fin d → ℝ) →ᵃ[ℝ] ℝ}
    (he : IsEffectOn (TransitiveBody.eball d) e) :
    0 ≤ coeff e 0 ∧ coeff e i₁.succ ^ 2 + coeff e i₂.succ ^ 2 ≤ coeff e 0 ^ 2 := by
  set c0 := coeff e 0
  set c1 := coeff e i₁.succ
  set c2 := coeff e i₂.succ
  have h0 : 0 ≤ c0 := by
    have h := (he 0 (by show ∑ j, (0 : Fin d → ℝ) j ^ 2 ≤ 1; simp)).1
    rw [eval_coeff] at h
    simpa using h
  refine ⟨h0, ?_⟩
  set C := c1 ^ 2 + c2 ^ 2 with hC
  rcases eq_or_lt_of_le (show 0 ≤ C by positivity) with hz | hpos
  · rw [← hz]; positivity
  set r := Real.sqrt C with hr
  have hr0 : 0 < r := Real.sqrt_pos.mpr hpos
  have hrr : r ^ 2 = C := Real.sq_sqrt hpos.le
  have hmem : pt2 i₁ i₂ (-c1 / r) (-c2 / r) ∈ TransitiveBody.eball d := by
    show ∑ j, pt2 i₁ i₂ (-c1 / r) (-c2 / r) j ^ 2 ≤ 1
    rw [sum_sq_pt2 h12, div_pow, div_pow, neg_sq, neg_sq, ← add_div, ← hC, ← hrr,
      div_self (by positivity)]
  have hval := (he _ hmem).1
  rw [eval_coeff, sum_mul_pt2] at hval
  have hval' : 0 ≤ c0 - C / r := by
    have : -c1 / r * c1 + -c2 / r * c2 = -(C / r) := by rw [hC]; ring
    linarith
  have hCr : C / r = r := by rw [← hrr, sq, mul_div_assoc, div_self hr0.ne', mul_one]
  rw [hCr] at hval'
  rw [← hrr]
  nlinarith

/-- The table with entry one at `(μ₀, ν₀)` and zero elsewhere. -/
def sglt (μ₀ : Fin (d + 1)) (ν₀ : Fin (d' + 1)) : Carrier d d' :=
  fun μ ν => if μ = μ₀ ∧ ν = ν₀ then 1 else 0

theorem pEff_sglt (e : (Fin d → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin d' → ℝ) →ᵃ[ℝ] ℝ) (μ₀ : Fin (d + 1))
    (ν₀ : Fin (d' + 1)) : pEff e f (sglt μ₀ ν₀) = coeff e μ₀ * coeff f ν₀ := by
  rw [pEff_apply, Finset.sum_eq_single μ₀, Finset.sum_eq_single ν₀]
  · simp [sglt]
  · intro ν _ hν; simp [sglt, hν]
  · intro h; exact absurd (Finset.mem_univ _) h
  · intro μ _ hμ
    exact Finset.sum_eq_zero fun ν _ => by simp [sglt, hμ]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem pEff_add' (e : (Fin d → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin d' → ℝ) →ᵃ[ℝ] ℝ) (ω ω' : Carrier d d') :
    pEff e f (ω + ω') = pEff e f ω + pEff e f ω' := by
  simp only [pEff_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]

/-- The witness table of T3a: entries one at `(0, 0)`, `(i₁ + 1, j₁ + 1)`, `(i₂ + 1, j₂ + 1)`. -/
def tau (i₁ i₂ : Fin d) (j₁ j₂ : Fin d') : Carrier d d' :=
  sglt 0 0 + sglt i₁.succ j₁.succ + sglt i₂.succ j₂.succ

theorem pEff_tau (e : (Fin d → ℝ) →ᵃ[ℝ] ℝ) (f : (Fin d' → ℝ) →ᵃ[ℝ] ℝ) (i₁ i₂ : Fin d)
    (j₁ j₂ : Fin d') : pEff e f (tau i₁ i₂ j₁ j₂) = coeff e 0 * coeff f 0 +
      coeff e i₁.succ * coeff f j₁.succ + coeff e i₂.succ * coeff f j₂.succ := by
  rw [tau, pEff_add', pEff_add', pEff_sglt, pEff_sglt, pEff_sglt]

theorem tau_mem_maxBody {i₁ i₂ : Fin d} (h12 : i₁ ≠ i₂) {j₁ j₂ : Fin d'} (k12 : j₁ ≠ j₂) :
    tau i₁ i₂ j₁ j₂ ∈ (modelData d d').maxBody (TransitiveBody.eball d)
      (TransitiveBody.eball d') := by
  refine ⟨?_, fun e f he hf => ?_⟩
  · rw [modelData_prodEff, pEff_tau]
    have h1 : ∀ {k : ℕ} (i : Fin k), coeff (unitEff k) i.succ = 0 := fun i => by
      rw [coeff_succ, unitEff_linear, LinearMap.zero_apply]
    rw [coeff_zero, coeff_zero, unitEff_apply, unitEff_apply]
    simp only [h1]
    ring
  · rw [modelData_prodEff, pEff_tau]
    obtain ⟨hc0, hc⟩ := coeff_bound2 h12 he
    obtain ⟨hd0, hd⟩ := coeff_bound2 k12 hf
    have := diag_pos_aux (c1 := coeff e i₁.succ) (c2 := coeff e i₂.succ) (c3 := 0)
      (d1 := coeff f j₁.succ) (d2 := coeff f j₂.succ) (d3 := 0) (s0 := 1) (s1 := 1) (s2 := 0) hc0 hd0
      (by linarith) (by linarith) (by norm_num) (by norm_num) (by norm_num)
    linarith

/-- The separating functional of T3a. -/
def sepT (i₁ i₂ : Fin d) (j₁ j₂ : Fin d') (ω : Carrier d d') : ℝ :=
  ω 0 0 - ω i₁.succ j₁.succ - ω i₂.succ j₂.succ

theorem tau_not_mem_minBody {i₁ i₂ : Fin d} (h12 : i₁ ≠ i₂) {j₁ j₂ : Fin d'} (k12 : j₁ ≠ j₂) :
    tau i₁ i₂ j₁ j₂ ∉ (modelData d d').minBody (TransitiveBody.eball d)
      (TransitiveBody.eball d') := by
  intro hmem
  have hsub : Set.image2 (modelData d d').prodState (TransitiveBody.eball d)
      (TransitiveBody.eball d') ⊆ {ω | 0 ≤ sepT i₁ i₂ j₁ j₂ ω} := by
    rintro _ ⟨x, hx, y, hy, rfl⟩
    have hx2 := pair_sq_le hx h12
    have hy2 := pair_sq_le hy k12
    show 0 ≤ sepT i₁ i₂ j₁ j₂ (pState x y)
    simp only [sepT, pState, hom_zero, hom_succ]
    nlinarith [sq_nonneg (x i₁ - y j₁), sq_nonneg (x i₂ - y j₂)]
  have hconv : Convex ℝ {ω : Carrier d d' | 0 ≤ sepT i₁ i₂ j₁ j₂ ω} := by
    intro ω hω ω' hω' a b ha hb hab
    simp only [Set.mem_ofPred_eq, sepT, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hω hω' ⊢
    nlinarith [mul_nonneg ha hω, mul_nonneg hb hω']
  have h := convexHull_min hsub hconv hmem
  have hz : (0 : Fin (d + 1)) ≠ i₁.succ := (Fin.succ_ne_zero i₁).symm
  have hz2 : (0 : Fin (d + 1)) ≠ i₂.succ := (Fin.succ_ne_zero i₂).symm
  have hs12 : i₁.succ ≠ i₂.succ := fun h => h12 (Fin.succ_injective _ h)
  simp only [Set.mem_ofPred_eq, sepT, tau, sglt, Pi.add_apply] at h
  simp [hz, hz2, hs12, hs12.symm, (Fin.succ_ne_zero i₁), (Fin.succ_ne_zero i₂)] at h
  linarith

/-- **T3a.** For two Euclidean balls of dimensions at least two, the minimal and maximal bodies of
the coordinate model differ; both are bodies of locally tomographic composites over the same product
data (`Model.minComposite`, `Model.maxComposite`). -/
theorem eball_minBody_ne_maxBody (hd : 2 ≤ d) (hd' : 2 ≤ d') :
    (modelData d d').minBody (TransitiveBody.eball d) (TransitiveBody.eball d') ≠
      (modelData d d').maxBody (TransitiveBody.eball d) (TransitiveBody.eball d') := by
  intro h
  have h12 : (⟨0, by omega⟩ : Fin d) ≠ ⟨1, by omega⟩ := by simp [Fin.ext_iff]
  have k12 : (⟨0, by omega⟩ : Fin d') ≠ ⟨1, by omega⟩ := by simp [Fin.ext_iff]
  exact tau_not_mem_minBody h12 k12 (h ▸ tau_mem_maxBody h12 k12)

end TwoBalls

end

#print axioms eball_minBody_ne_maxBody
#print axioms chsh_countercontrol
#print axioms prodState_mem_Q3
#print axioms Q3_subset_maxCone
#print axioms convex_ΩQ
#print axioms singlet_mem_Q3
#print axioms diagM_one_not_mem_Q3
#print axioms three_bodies
#print axioms diagM_mem_jointStates
#print axioms diagM_not_mem_convexHull_products
#print axioms diagM_mem_maxBody
#print axioms diagM_not_mem_minBody
#print axioms diagM_one_separates
#print axioms ball3Min_ssubset_ball3Max

end Compose868
end OIBridge
