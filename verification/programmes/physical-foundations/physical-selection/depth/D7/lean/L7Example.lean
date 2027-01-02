import L7Final
/-! Control: the premises can be met, with a non-trivial middle part. The round cone in three dimensions
(real quantum theory with two levels) has a `Question` for every pure state. -/
open Set Filter Topology
set_option linter.unusedVariables false

namespace L7
noncomputable section
abbrev E3 := ℝ × ℝ × ℝ
def Cone3 : Set E3 := {x | 0 ≤ x.1 ∧ x.2.1 ^ 2 + x.2.2 ^ 2 ≤ x.1 ^ 2}
def u3 : E3 →ₗ[ℝ] ℝ := LinearMap.fst ℝ ℝ (ℝ × ℝ)
def lf (r p q : ℝ) : E3 →ₗ[ℝ] ℝ where
  toFun x := r * x.1 + p * x.2.1 + q * x.2.2
  map_add' x y := by simp; ring
  map_smul' c x := by simp; ring
@[simp] lemma lf_apply (r p q : ℝ) (x : E3) : lf r p q x = r * x.1 + p * x.2.1 + q * x.2.2 := rfl
@[simp] lemma u3_apply (x : E3) : u3 x = x.1 := rfl

lemma carrier3 : Carrier Cone3 u3 where
  closed := by
    have h1 : IsClosed {x : E3 | 0 ≤ x.1} := isClosed_le continuous_const continuous_fst
    have h2 : IsClosed {x : E3 | x.2.1 ^ 2 + x.2.2 ^ 2 ≤ x.1 ^ 2} := isClosed_le (by fun_prop) (by fun_prop)
    exact h1.inter h2
  zero := by simp [Cone3]
  add := by
    rintro ⟨t, p, q⟩ ⟨h1, h2⟩ ⟨t', p', q'⟩ ⟨h3, h4⟩
    simp only [Cone3, mem_ofPred_eq, Prod.mk_add_mk] at *
    refine ⟨by positivity, ?_⟩
    have : p * p' + q * q' ≤ t * t' := by
      apply abs_le_of_sq_le_sq' _ (by positivity) |>.2
      nlinarith [sq_nonneg (p * q' - q * p'), mul_le_mul h2 h4 (by positivity) (by positivity)]
    nlinarith
  smul := by
    rintro c hc ⟨t, p, q⟩ ⟨h1, h2⟩
    simp only [Cone3, mem_ofPred_eq, Prod.smul_mk, smul_eq_mul] at *
    exact ⟨by positivity, by nlinarith [mul_le_mul_of_nonneg_left h2 (sq_nonneg c)]⟩
  pos := by
    rintro ⟨t, p, q⟩ ⟨h1, h2⟩ h0
    simp only [u3_apply] at *
    rcases h1.eq_or_lt with e | e
    · exfalso; apply h0; subst e
      have hp : p = 0 := by nlinarith [sq_nonneg p, sq_nonneg q]
      have hq : q = 0 := by nlinarith [sq_nonneg p, sq_nonneg q]
      simp [hp, hq]
    · exact e
  full := by
    rw [eq_top_iff]
    rintro ⟨t, p, q⟩ _
    have a0 : ((1, 0, 0) : E3) ∈ Cone3 := by simp [Cone3]
    have a1 : ((1, 1, 0) : E3) ∈ Cone3 := by simp [Cone3]
    have a2 : ((1, 0, 1) : E3) ∈ Cone3 := by simp [Cone3]
    have : ((t, p, q) : E3) = (t - p - q) • ((1, 0, 0) : E3) + p • ((1, 1, 0) : E3) + q • ((1, 0, 1) : E3) := by
      simp; ring
    rw [this]
    exact add_mem (add_mem (Submodule.smul_mem _ _ (Submodule.subset_span a0))
      (Submodule.smul_mem _ _ (Submodule.subset_span a1))) (Submodule.smul_mem _ _ (Submodule.subset_span a2))

lemma pure3 {a : E3} (ha : a ∈ (Base Cone3 u3).extremePoints ℝ) : ∃ c s : ℝ, c ^ 2 + s ^ 2 = 1 ∧ a = (1, c, s) := by
  obtain ⟨t, p, q⟩ := a
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := ha
  simp only [u3_apply] at h1 h2 h3
  subst h3
  refine ⟨p, q, ?_, rfl⟩
  by_contra hne
  have lt : p ^ 2 + q ^ 2 < 1 := lt_of_le_of_ne (by linarith) hne
  set d := (1 - (p ^ 2 + q ^ 2)) / 3 with hd
  have d0 : 0 < d := by rw [hd]; linarith
  have d1 : d ≤ 1 := by rw [hd]; nlinarith [sq_nonneg p, sq_nonneg q]
  have p1 : |p| ≤ 1 := by rw [← sq_le_one_iff_abs_le_one]; nlinarith [sq_nonneg q]
  obtain ⟨p2, p3⟩ := abs_le.1 p1
  have m1 : ((1, p + d, q) : E3) ∈ Base Cone3 u3 := ⟨⟨by norm_num, by simp only; nlinarith⟩, rfl⟩
  have m2 : ((1, p - d, q) : E3) ∈ Base Cone3 u3 := ⟨⟨by norm_num, by simp only; nlinarith⟩, rfl⟩
  have := h4 m1 m2 ⟨1/2, 1/2, by norm_num, by norm_num, by norm_num, by ext <;> simp <;> ring⟩
  simp at this; linarith

variable (c s : ℝ)
def ea : E3 →ₗ[ℝ] ℝ := lf (1/2) (c/2) (s/2)
def eb : E3 →ₗ[ℝ] ℝ := lf (1/2) (-c/2) (-s/2)
def ez : E3 →ₗ[ℝ] ℝ := lf 0 (-s) c

def N3 : E3 →ₗ[ℝ] E3 →ₗ[ℝ] (E3 →ₗ[ℝ] ℝ) →ₗ[ℝ] E3 :=
  LinearMap.mk₂ ℝ (fun x y => eb c s x • (LinearMap.applyₗ y).smulRight (1, -c, -s)
    + ea c s y • (LinearMap.applyₗ ((1, c, s) : E3)).smulRight (ea c s x • ((1, c, s) : E3) + ez c s x • ((0, -s, c) : E3))
    + (1/2 * ez c s x * ez c s y) • (LinearMap.applyₗ ((0, -s, c) : E3)).smulRight ((0, -s, c) : E3))
    (by intro x x' y; refine LinearMap.ext fun f => ?_; simp only [map_add, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply]; module)
    (by intro k x y; refine LinearMap.ext fun f => ?_; simp only [map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, smul_eq_mul]; module)
    (by intro x y y'; refine LinearMap.ext fun f => ?_; simp only [map_add, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply]; module)
    (by intro k x y; refine LinearMap.ext fun f => ?_; simp only [map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, smul_eq_mul]; module)

lemma N3_apply (x y : E3) (f : E3 →ₗ[ℝ] ℝ) : N3 c s x y f = (eb c s x * f y) • ((1, -c, -s) : E3)
    + (ea c s y * f (1, c, s)) • (ea c s x • ((1, c, s) : E3) + ez c s x • ((0, -s, c) : E3))
    + (1/2 * ez c s x * ez c s y * f (0, -s, c)) • ((0, -s, c) : E3) := by
  simp only [N3, LinearMap.mk₂_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, LinearMap.applyₗ_apply_apply]
  module

variable {c s} (h : c ^ 2 + s ^ 2 = 1)
include h

lemma dec3 (x : E3) : x = ea c s x • ((1, c, s) : E3) + eb c s x • ((1, -c, -s) : E3) + ez c s x • ((0, -s, c) : E3) := by
  obtain ⟨t, p, q⟩ := x
  simp only [ea, eb, ez, lf_apply, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
  refine ⟨by ring, by linear_combination (-p) * h, by linear_combination (-q) * h⟩

lemma mem3 {A B M : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hM : M ^ 2 ≤ 4 * A * B) :
    A • ((1, c, s) : E3) + B • ((1, -c, -s) : E3) + M • ((0, -s, c) : E3) ∈ Cone3 := by
  simp only [Cone3, mem_ofPred_eq, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
  refine ⟨by linarith, ?_⟩
  have : (A * c + B * -c + M * -s) ^ 2 + (A * s + B * -s + M * c) ^ 2 = (A - B) ^ 2 + M ^ 2 := by
    linear_combination ((A - B) ^ 2 + M ^ 2) * h
  rw [this]; nlinarith

lemma pos3 {x : E3} (hx : x ∈ Cone3) : 0 ≤ ea c s x ∧ 0 ≤ eb c s x ∧ ez c s x ^ 2 ≤ 4 * ea c s x * eb c s x := by
  obtain ⟨t, p, q⟩ := x
  obtain ⟨h1, h2⟩ := hx
  simp only at h1 h2
  have k : (c * p + s * q) ^ 2 ≤ t ^ 2 := by nlinarith [sq_nonneg (c * q - s * p)]
  obtain ⟨k1, k2⟩ := abs_le_of_sq_le_sq' k h1
  simp only [ea, eb, ez, lf_apply]
  refine ⟨by linarith, by linarith, ?_⟩
  have : (0 * t + -s * p + c * q) ^ 2 + (c * p + s * q) ^ 2 = p ^ 2 + q ^ 2 := by
    linear_combination (p ^ 2 + q ^ 2) * h
  nlinarith

lemma test3 {f : E3 →ₗ[ℝ] ℝ} (hf : Test Cone3 f) :
    0 ≤ f (1, c, s) ∧ 0 ≤ f (1, -c, -s) ∧ f (0, -s, c) ^ 2 ≤ f (1, c, s) * f (1, -c, -s) := by
  have k : ∀ A B M : ℝ, 0 ≤ A → 0 ≤ B → M ^ 2 ≤ 4 * A * B → 0 ≤ A * f (1, c, s) + B * f (1, -c, -s) + M * f (0, -s, c) := by
    intro A B M hA hB hM
    simpa only [map_add, map_smul, smul_eq_mul] using hf _ (mem3 h hA hB hM)
  have a1 := k 1 0 0 (by norm_num) (by norm_num) (by norm_num)
  have a2 := k 0 1 0 (by norm_num) (by norm_num) (by norm_num)
  simp only [one_mul, zero_mul, add_zero, zero_add] at a1 a2
  refine ⟨a1, a2, ?_⟩
  set F := f (1, c, s); set G := f (1, -c, -s); set H := f (0, -s, c)
  have g : ∀ r : ℝ, 0 ≤ F * (r * r) + (2 * H) * r + G := by
    intro r
    have := k (r ^ 2) 1 (2 * r) (by positivity) (by norm_num) (by nlinarith)
    nlinarith
  have := discrim_le_zero g
  rw [discrim] at this; nlinarith

lemma question3 : ∃ e N, Question Cone3 u3 (1, c, s) e N := by
  have ue : u3 - ea c s = eb c s := by
    refine LinearMap.ext fun x => ?_
    simp [ea, eb]; ring
  have aC : ((1, c, s) : E3) ∈ Cone3 := ⟨by norm_num, by simp only; nlinarith⟩
  have bC : ((1, -c, -s) : E3) ∈ Cone3 := ⟨by norm_num, by simp only; nlinarith⟩
  have ab : eb c s (1, c, s) = 0 := by simp only [eb, lf_apply]; linear_combination (-1/2) * h
  have ba : ea c s (1, -c, -s) = 0 := by simp only [ea, lf_apply]; linear_combination (-1/2) * h
  have z1 : ∀ x ∈ Cone3, eb c s x = 0 → ez c s x = 0 := fun x hx h0 => by
    have := (pos3 h hx).2.2; rw [h0] at this; nlinarith [sq_nonneg (ez c s x)]
  have z0 : ∀ x ∈ Cone3, ea c s x = 0 → ez c s x = 0 := fun x hx h0 => by
    have := (pos3 h hx).2.2; rw [h0] at this; nlinarith [sq_nonneg (ez c s x)]
  refine ⟨ea c s, N3 c s, ?_, fun x hx => (pos3 h hx).1, by rw [ue]; exact fun x hx => (pos3 h hx).2.1, ?_, ?_, ?_⟩
  · simp only [ea, lf_apply]; linear_combination (1/2) * h
  · rw [ue]; intro x hx h0
    refine ⟨ea c s x, ?_⟩
    conv_lhs => rw [dec3 h x, h0, z1 x hx h0]
    simp
  · rw [ue]; intro g hg g1 g0 x hx
    have a1 := g1 _ ⟨aC, ab⟩
    have a0 := g0 _ ⟨bC, ba⟩
    have := (test3 h hg).2.2
    rw [a1, zero_mul] at this
    have a2 : g (0, -s, c) = 0 := by nlinarith [sq_nonneg (g (0, -s, c))]
    rw [dec3 h x]; simp only [map_add, map_smul, a1, a0, a2]; simp
  · rw [ue]
    refine ⟨fun x hx y hy f hf => ?_, fun x hx y f => ?_, fun y hy x f => ?_, fun x hx y hy f => ?_⟩
    · obtain ⟨x1, x0, xz⟩ := pos3 h hx
      obtain ⟨y1, y0, yz⟩ := pos3 h hy
      obtain ⟨f1, f0, fz⟩ := test3 h hf
      have fy := hf y hy
      have fe : f y = ea c s y * f (1, c, s) + eb c s y * f (1, -c, -s) + ez c s y * f (0, -s, c) := by
        conv_lhs => rw [dec3 h y]
        simp only [map_add, map_smul, smul_eq_mul]
      have := mem3 h (A := ea c s x * (ea c s y * f (1, c, s))) (B := eb c s x * f y)
        (M := ez c s x * (ea c s y * f (1, c, s) + 1/2 * ez c s y * f (0, -s, c))) (by positivity) (by positivity) ?_
      · rw [N3_apply]; convert this using 1; module
      · set F := f (1, c, s); set G := f (1, -c, -s); set H := f (0, -s, c)
        set X := ea c s x; set X' := eb c s x; set Y := ea c s y; set Y' := eb c s y
        set z := ez c s x; set w := ez c s y
        have k1 : (w * H) ^ 2 ≤ 4 * (Y * F) * (Y' * G) := by
          have := mul_le_mul yz fz (sq_nonneg _) (by positivity)
          nlinarith
        have k2 : (Y * F + 1/2 * w * H) ^ 2 ≤ (Y * F) * f y := by rw [fe]; nlinarith
        have := mul_le_mul xz k2 (sq_nonneg _) (by positivity)
        nlinarith
    · have e0 := hx.2
      have ez0 := z0 x hx.1 e0
      rw [N3_apply]
      conv_rhs => rw [dec3 h x]
      rw [e0, ez0]; module
    · have e0 := hy.2
      have ez0 := z1 y hy.1 e0
      have fe : f y = ea c s y * f (1, c, s) := by
        conv_lhs => rw [dec3 h y, e0, ez0]
        simp only [map_add, map_smul, smul_eq_mul, zero_mul, add_zero]
      rw [N3_apply, ez0, fe]
      conv_rhs => rw [dec3 h x]
      module
    · have e0 := hx.2
      have ez0 := z1 x hx.1 e0
      have e1 := hy.2
      rw [N3_apply, e0, ez0, e1]; module

omit h in
/-- all premises hold together for the round cone, which has a middle part of dimension 1 -/
theorem premises_hold : Carrier Cone3 u3 ∧ ∀ a ∈ (Base Cone3 u3).extremePoints ℝ, ∃ e N, Question Cone3 u3 a e N := by
  refine ⟨carrier3, fun a ha => ?_⟩
  obtain ⟨c, s, h, rfl⟩ := pure3 ha
  exact question3 h

omit h in
theorem example3 : SelfDual Cone3 ∧ Homogeneous Cone3 := one_joint_question premises_hold.1 premises_hold.2

#print axioms premises_hold
end
end L7
