import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar covariance and finite packet transport (#1739)

The raw comparison holds only on an admissible class of tests. The action,
the class and the two shell maps are parameters. The analytic application
supplies their geometry and does not assume equal packet means.
-/

open MeasureTheory Set
open scoped Matrix

namespace BoostVac

def step (a : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1; -1, a]

def block (p r s : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![p, r; r, s]

theorem stationary_iff (a p r s : ℝ) :
    step a * block p r s * (step a)ᵀ = block p r s ↔ p = s ∧ 2 * r = a * s := by
  constructor
  · intro h
    have h₀ := congrArg (fun A : Matrix (Fin 2) (Fin 2) ℝ => A 0 0) h
    have h₁ := congrArg (fun A : Matrix (Fin 2) (Fin 2) ℝ => A 0 1) h
    simp [step, block, Matrix.mul_apply, Fin.sum_univ_two] at h₀ h₁
    constructor <;> linarith
  · rintro ⟨rfl, h⟩
    have hr : r = a * p / 2 := by linarith
    rw [hr]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [step, block, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- Coefficient of the inverse compatible metric on the strict stable sector. -/
theorem stable_weight (θ p r s : ℝ) (hθ : 0 < θ) (hπ : θ < Real.pi)
    (h : step (2 * Real.cos θ) * block p r s * (step (2 * Real.cos θ))ᵀ = block p r s) :
    let w := s * Real.sin θ
    block p r s = (w / Real.sin θ) • block 1 (Real.cos θ) 1 := by
  obtain ⟨hp, hr⟩ := (stationary_iff _ _ _ _).mp h
  have hsin := (Real.sin_pos_of_pos_of_lt_pi hθ hπ).ne'
  dsimp only
  rw [mul_div_cancel_right₀ s hsin]
  have hrc : r = s * Real.cos θ := by linarith
  rw [hp, hrc]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [block]

section Transport

variable {X E : Type*} [MeasurableSpace X] [MetricSpace E] [MeasurableSpace E]

/-- Integral against the sampled shell, before changing weights. -/
noncomputable def raw (μ : Measure X) (q : X → E) (g : E → ℝ) :=
  ∫ x, g (q x) ∂μ

/-- Integrated test on the comparison shell in the same underlying measure. -/
noncomputable def weighted (μ : Measure X) (p : X → E) (r : X → ℝ) (g : E → ℝ) :=
  ∫ x, r x * g (p x) ∂μ

def probe (B : E → E) (f : E → ℝ) (j : ℕ) := f ∘ B^[j]

def TestBound (g : E → ℝ) (L : ℝ) : Prop :=
  (∀ z, |g z| ≤ 1) ∧ ∀ x y, |g x - g y| ≤ L * dist x y

/-- Uniform specialisation of the bounded Lipschitz law. Admissibility includes
support of both g and g ∘ B. There is no hypothesis on weighted means. -/
def RawLaw (μ : Measure X) (q : X → E) (B : E → E) (admitTest : (E → ℝ) → Prop)
    (m ε : ℝ) : Prop :=
  ∀ g, admitTest g → ∀ L : ℝ, 0 ≤ L → TestBound g L →
    |raw μ q (g ∘ B) - raw μ q g| ≤ ε * μ.real univ * (1 + m * L)

omit [MeasurableSpace E] in
theorem raw_transport {μ : Measure X} {q : X → E} {B : E → E}
    {admitTest : (E → ℝ) → Prop} {m ε L : ℝ} {f : E → ℝ} {N : ℕ}
    (law : RawLaw μ q B admitTest m ε) (hL : 0 ≤ L)
    (had : ∀ i, i < N → admitTest (probe B f i))
    (hbd : ∀ i, i ≤ N → TestBound (probe B f i) L) (j : ℕ) (hj : j ≤ N) :
    |raw μ q (probe B f j) - raw μ q f| ≤
      j * (ε * μ.real univ * (1 + m * L)) := by
  induction j with
  | zero => simp [probe]
  | succ j ih =>
    have hstep := law _ (had j hj) L hL (hbd j (Nat.le_of_succ_le hj))
    have hnext : probe B f (j+1) = probe B f j ∘ B := by
      funext x
      simp only [probe, Function.comp_apply, Function.iterate_succ_apply]
    rw [hnext, Nat.cast_succ, add_mul, one_mul, add_comm]
    exact (abs_sub_le _ (raw μ q (probe B f j)) _).trans
      (add_le_add hstep (ih (Nat.le_of_succ_le hj)))

/-- Conversion is paid at a single endpoint, using almost everywhere estimates. -/
theorem endpoint {μ : Measure X} [IsFiniteMeasure μ]
    {p q : X → E} {r : X → ℝ} {g : E → ℝ} {L Δ δ : ℝ}
    (hp : Measurable p) (hq : Measurable q) (hr : Measurable r)
    (hg : Measurable g) (hL : 0 ≤ L) (hbd : TestBound g L)
    (hclose : ∀ᵐ x ∂μ, dist (p x) (q x) ≤ Δ)
    (hweight : ∀ᵐ x ∂μ, |r x - 1| ≤ δ) :
    |weighted μ p r g - raw μ q g| ≤ (L * Δ + δ) * μ.real univ := by
  have prod : Integrable (fun x => r x * g (p x)) μ := by
    refine (integrable_const (1 + δ)).mono'
      (hr.mul (hg.comp hp)).aestronglyMeasurable ?_
    filter_upwards [hweight] with x hx
    rw [Real.norm_eq_abs, abs_mul]
    have hrx : |r x| ≤ 1 + δ := by
      rw [abs_le] at hx ⊢
      constructor <;> linarith
    exact (mul_le_of_le_one_right (abs_nonneg _) (hbd.1 _)).trans hrx
  have samp : Integrable (fun x => g (q x)) μ := by
    refine (integrable_const (1 : ℝ)).mono' (hg.comp hq).aestronglyMeasurable ?_
    exact Filter.Eventually.of_forall fun x => by
      rw [Real.norm_eq_abs]
      exact hbd.1 _
  unfold weighted raw
  rw [← integral_sub prod samp, ← Real.norm_eq_abs]
  apply norm_integral_le_of_norm_le_const
  filter_upwards [hclose, hweight] with x hx hw
  rw [Real.norm_eq_abs]
  have hd := (hbd.2 (p x) (q x)).trans (mul_le_mul_of_nonneg_left hx hL)
  have hd' : |r x * g (p x) - g (p x)| ≤ δ := by
    rw [← sub_one_mul, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (hbd.1 _)).trans hw
  rw [add_comm]
  exact (abs_sub_le _ (g (p x)) _).trans (add_le_add hd' hd)

/-- A single raw comparison assumption controls every transported packet.
The input measure may be the restriction to a common momentum buffer. -/
theorem selector {μ : Measure X} [IsFiniteMeasure μ] {p q : X → E} {r : X → ℝ}
    {B : E → E} {f : E → ℝ} {admitTest : (E → ℝ) → Prop}
    {m ε L Δ δ Z : ℝ} {N : ℕ}
    (hp : Measurable p) (hq : Measurable q) (hr : Measurable r)
    (hf : Measurable f) (hB : Measurable B) (hL : 0 ≤ L) (hZ : 0 < Z)
    (law : RawLaw μ q B admitTest m ε)
    (had : ∀ i, i < N → admitTest (probe B f i))
    (hbd : ∀ i, i ≤ N → TestBound (probe B f i) L)
    (hclose : ∀ᵐ x ∂μ, dist (p x) (q x) ≤ Δ)
    (hweight : ∀ᵐ x ∂μ, |r x - 1| ≤ δ)
    (j : ℕ) (hj : j ≤ N) :
    |weighted μ p r (probe B f j) / Z - weighted μ p r f / Z| ≤
      μ.real univ / Z * (j * (1 + m * L) * ε + 2 * L * Δ + 2 * δ) := by
  have e₁ := endpoint hp hq hr (hf.comp (hB.iterate j)) hL (hbd j hj) hclose hweight
  have b₀ : TestBound f L := by simpa [probe] using hbd 0 (Nat.zero_le N)
  have e₀ := endpoint hp hq hr hf hL b₀ hclose hweight
  rw [abs_sub_comm] at e₀
  have t := raw_transport law hL had hbd j hj
  rw [← sub_div, abs_div, abs_of_pos hZ, div_mul_eq_mul_div]
  apply div_le_div_of_nonneg_right _ hZ.le
  calc
    _ ≤ |weighted μ p r (probe B f j) - raw μ q (probe B f j)| +
        (|raw μ q (probe B f j) - raw μ q f| + |raw μ q f - weighted μ p r f|) :=
      (abs_sub_le _ _ _).trans (add_le_add le_rfl (abs_sub_le _ _ _))
    _ ≤ _ := (add_le_add e₁ (add_le_add t e₀)).trans (by apply le_of_eq; ring)

/-- Restrict the original scalar spectrum to one closed buffer. Outside it
the shell and weight estimates need not hold. The paper checks the support
identity for the original, unrestricted raw law and each admissible test. -/
theorem band_selector [MetricSpace X] [BorelSpace X] [Zero X]
    (σ : Measure X) [IsFiniteMeasure σ] (K : ℝ)
    {p q : X → E} {r : X → ℝ} {B : E → E} {f : E → ℝ} {admitTest : (E → ℝ) → Prop}
    {m ε L Δ δ Z : ℝ} {N : ℕ}
    (hp : Measurable p) (hq : Measurable q) (hr : Measurable r)
    (hf : Measurable f) (hB : Measurable B) (hL : 0 ≤ L) (hZ : 0 < Z)
    (law : RawLaw (σ.restrict (Metric.closedBall 0 K)) q B admitTest m ε)
    (had : ∀ i, i < N → admitTest (probe B f i))
    (hbd : ∀ i, i ≤ N → TestBound (probe B f i) L)
    (hclose : ∀ x ∈ Metric.closedBall (0 : X) K, dist (p x) (q x) ≤ Δ)
    (hweight : ∀ x ∈ Metric.closedBall (0 : X) K, |r x - 1| ≤ δ) :
    let μ := σ.restrict (Metric.closedBall (0 : X) K)
    |weighted μ p r (probe B f N) / Z - weighted μ p r f / Z| ≤
      μ.real univ / Z * (N * (1 + m * L) * ε + 2 * L * Δ + 2 * δ) := by
  have mem := ae_restrict_mem (μ := σ) (measurableSet_closedBall (x := (0 : X)) (ε := K))
  exact selector hp hq hr hf hB hL hZ law had hbd
    (mem.mono fun x hx => hclose x hx) (mem.mono fun x hx => hweight x hx) N le_rfl

end Transport

#print axioms stationary_iff
#print axioms stable_weight
#print axioms raw_transport
#print axioms endpoint
#print axioms selector
#print axioms band_selector

end BoostVac
