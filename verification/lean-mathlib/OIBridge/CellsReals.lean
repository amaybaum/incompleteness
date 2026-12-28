import Mathlib

/-! # Two facts about non-negative expressions on pairs of unit vectors -/

namespace OIBridge.Cells

theorem zero_of_quad {k : ℝ} (h : ∀ t : ℝ, 0 ≤ t ^ 2 + t * k) : k = 0 := by
  have := h (-k / 2)
  nlinarith [sq_nonneg k]

/-- the point of the unit circle with rational parameter `t` -/
theorem circ (t : ℝ) : ((1 - t ^ 2) / (1 + t ^ 2)) ^ 2 + (2 * t / (1 + t ^ 2)) ^ 2 = 1 := by
  have : 1 + t ^ 2 ≠ 0 := by positivity
  field_simp; ring

theorem zero_of_circ {k : ℝ}
    (hk : ∀ t : ℝ, 0 ≤ 1 - (1 - t ^ 2) / (1 + t ^ 2) + 2 * t / (1 + t ^ 2) * k) : k = 0 := by
  refine zero_of_quad fun t => ?_
  have := hk t
  have e : 1 - (1 - t ^ 2) / (1 + t ^ 2) + 2 * t / (1 + t ^ 2) * k = 2 / (1 + t ^ 2) * (t ^ 2 + t * k) := by
    have : 1 + t ^ 2 ≠ 0 := by positivity
    field_simp; ring
  rw [e] at this
  exact (mul_nonneg_iff_of_pos_left (by positivity)).1 this

/-- A share `p` that does not depend on the partner cannot be there. -/
theorem no_free_part {p1 p2 x0 x1 x2 x3 : ℝ}
    (h : ∀ ρ σ : ℝ, (ρ = 1 ∨ ρ = -1) → (σ = 1 ∨ σ = -1) → ∀ b1 b2 b3 : ℝ, b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1 →
      0 ≤ 1 + ρ * b3 + σ * (p1 * b1 + p2 * b2 + ρ * (x0 + x1 * b1 + x2 * b2 + x3 * b3))) :
    p1 = 0 ∧ p2 = 0 := by
  have o : (1:ℝ) = 1 ∨ (1:ℝ) = -1 := .inl rfl
  have m : (-1:ℝ) = 1 ∨ (-1:ℝ) = -1 := .inr rfl
  have a1 := h 1 1 o o 0 0 (-1) (by norm_num)
  have a2 := h 1 (-1) o m 0 0 (-1) (by norm_num)
  have a3 := h (-1) 1 m o 0 0 1 (by norm_num)
  have a4 := h (-1) (-1) m m 0 0 1 (by norm_num)
  have x0' : x0 = 0 := by linarith
  have x3' : x3 = 0 := by linarith
  subst x0' x3'
  have key : ∀ ρ, (ρ = 1 ∨ ρ = -1) → ∀ c1 c2 : ℝ, c1 ^ 2 + c2 ^ 2 = 1 →
      p1 * c1 + p2 * c2 + ρ * (x1 * c1 + x2 * c2) = 0 := by
    intro ρ hρ c1 c2 hc
    refine zero_of_quad fun t => ?_
    have hpos : 0 < 1 + t ^ 2 := by positivity
    have := h ρ 1 hρ o (2 * t / (1 + t ^ 2) * c1) (2 * t / (1 + t ^ 2) * c2) (-ρ * ((1 - t ^ 2) / (1 + t ^ 2)))
      (by
        have h1 := circ t
        have h2 : ρ ^ 2 = 1 := by rcases hρ with rfl | rfl <;> norm_num
        linear_combination h1 + (2 * t / (1 + t ^ 2)) ^ 2 * hc + ((1 - t ^ 2) / (1 + t ^ 2)) ^ 2 * h2)
    have h2 : ρ * ρ = 1 := by rcases hρ with rfl | rfl <;> norm_num
    have e : 1 + ρ * (-ρ * ((1 - t ^ 2) / (1 + t ^ 2))) + 1 * (p1 * (2 * t / (1 + t ^ 2) * c1) +
        p2 * (2 * t / (1 + t ^ 2) * c2) + ρ * (0 + x1 * (2 * t / (1 + t ^ 2) * c1) +
        x2 * (2 * t / (1 + t ^ 2) * c2) + 0 * (-ρ * ((1 - t ^ 2) / (1 + t ^ 2))))) =
        2 / (1 + t ^ 2) * (t ^ 2 + t * (p1 * c1 + p2 * c2 + ρ * (x1 * c1 + x2 * c2))) := by
      have : ρ * (-ρ * ((1 - t ^ 2) / (1 + t ^ 2))) = -((1 - t ^ 2) / (1 + t ^ 2)) := by
        linear_combination (-((1 - t ^ 2) / (1 + t ^ 2))) * h2
      rw [this]; field_simp; ring
    rw [e] at this
    exact (mul_nonneg_iff_of_pos_left (by positivity)).1 this
  have k1 := key 1 o 1 0 (by norm_num)
  have k2 := key (-1) m 1 0 (by norm_num)
  have k3 := key 1 o 0 1 (by norm_num)
  have k4 := key (-1) m 0 1 (by norm_num)
  constructor <;> linarith

/-- the values of a two-sided affine expression -/
def aff (m : Fin 4 → Fin 4 → ℝ) (a b : Fin 3 → ℝ) : ℝ :=
  m 0 0 + a 0 * m 1 0 + a 1 * m 2 0 + a 2 * m 3 0 + b 0 * m 0 1 + b 1 * m 0 2 + b 2 * m 0 3
  + a 0 * b 0 * m 1 1 + a 0 * b 1 * m 1 2 + a 0 * b 2 * m 1 3
  + a 1 * b 0 * m 2 1 + a 1 * b 1 * m 2 2 + a 1 * b 2 * m 2 3
  + a 2 * b 0 * m 3 1 + a 2 * b 1 * m 3 2 + a 2 * b 2 * m 3 3

/-- second half of `third_only`: near a certain value nothing of first order can stand -/
theorem third_aux {m30 m31 m32 m03 m13 m23 m33 : ℝ}
    (g : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ a1 a2 a3 b1 b2 b3 : ℝ, a1 ^ 2 + a2 ^ 2 + a3 ^ 2 = 1 →
      b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1 → 0 ≤ 1 + s * (a1 * b1 + a2 * b2) + (a3 * m30 + b3 * m03 +
        a1 * b3 * m13 + a2 * b3 * m23 + a3 * b1 * m31 + a3 * b2 * m32 + a3 * b3 * m33)) :
    m30 = 0 ∧ m31 = 0 ∧ m32 = 0 ∧ m03 = 0 ∧ m13 = 0 ∧ m23 = 0 := by
  have o : (1:ℝ) = 1 ∨ (1:ℝ) = -1 := .inl rfl
  have n : (-1:ℝ) = 1 ∨ (-1:ℝ) = -1 := .inr rfl
  have T : ∀ k : ℝ, (∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → 0 ≤ 1 - c + s * k) → k = 0 :=
    fun k h => zero_of_circ fun t => h _ _ (circ t)
  have a1 := T (m30 + m31) fun c s h =>
    (g (-1) n c 0 s 1 0 0 (by linear_combination h) (by norm_num)).trans_eq (by ring)
  have a2 := T (m30 - m31) fun c s h =>
    (g 1 o c 0 s (-1) 0 0 (by linear_combination h) (by norm_num)).trans_eq (by ring)
  have a3 := T (m30 + m32) fun c s h =>
    (g (-1) n 0 c s 0 1 0 (by linear_combination h) (by norm_num)).trans_eq (by ring)
  have b1 := T (m03 + m13) fun c s h =>
    (g (-1) n 1 0 0 c 0 s (by norm_num) (by linear_combination h)).trans_eq (by ring)
  have b2 := T (m03 - m13) fun c s h =>
    (g 1 o (-1) 0 0 c 0 s (by norm_num) (by linear_combination h)).trans_eq (by ring)
  have b3 := T (m03 + m23) fun c s h =>
    (g (-1) n 0 1 0 0 c s (by norm_num) (by linear_combination h)).trans_eq (by ring)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- Two perfect correlations leave room only for the third one. -/
theorem third_only {m : Fin 4 → Fin 4 → ℝ} (h0 : m 0 0 = 0)
    (h1 : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ a b : Fin 3 → ℝ, a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 = 1 →
      b 0 ^ 2 + b 1 ^ 2 + b 2 ^ 2 = 1 → 0 ≤ 1 + s * (a 0 * b 0 + a 1 * b 1) + aff m a b)
    (h2 : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ a b : Fin 3 → ℝ, a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 = 1 →
      b 0 ^ 2 + b 1 ^ 2 + b 2 ^ 2 = 1 → 0 ≤ 1 + s * (a 0 * b 0 - a 1 * b 1) - aff m a b) :
    ∀ i j, (i, j) ≠ (3, 3) → m i j = 0 := by
  have o : (1:ℝ) = 1 ∨ (1:ℝ) = -1 := .inl rfl
  have n : (-1:ℝ) = 1 ∨ (-1:ℝ) = -1 := .inr rfl
  have g1 : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ a1 a2 a3 b1 b2 b3 : ℝ, a1 ^ 2 + a2 ^ 2 + a3 ^ 2 = 1 →
      b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1 → 0 ≤ 1 + s * (a1 * b1 + a2 * b2) + aff m ![a1, a2, a3] ![b1, b2, b3] :=
    fun s hs a1 a2 a3 b1 b2 b3 ha hb => by simpa using h1 s hs ![a1, a2, a3] ![b1, b2, b3] (by simpa using ha) (by simpa using hb)
  have g2 : ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ a1 a2 a3 b1 b2 b3 : ℝ, a1 ^ 2 + a2 ^ 2 + a3 ^ 2 = 1 →
      b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1 → 0 ≤ 1 + s * (a1 * b1 - a2 * b2) - aff m ![a1, a2, a3] ![b1, b2, b3] :=
    fun s hs a1 a2 a3 b1 b2 b3 ha hb => by simpa using h2 s hs ![a1, a2, a3] ![b1, b2, b3] (by simpa using ha) (by simpa using hb)
  simp only [aff, h0, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at g1 g2
  have p1 := g1 (-1) n 1 0 0 1 0 0 (by norm_num) (by norm_num)
  have p2 := g1 (-1) n (-1) 0 0 (-1) 0 0 (by norm_num) (by norm_num)
  have p3 := g1 1 o 1 0 0 (-1) 0 0 (by norm_num) (by norm_num)
  have p4 := g1 1 o (-1) 0 0 1 0 0 (by norm_num) (by norm_num)
  have q1 := g1 (-1) n 0 1 0 0 1 0 (by norm_num) (by norm_num)
  have q2 := g1 (-1) n 0 (-1) 0 0 (-1) 0 (by norm_num) (by norm_num)
  have q3 := g1 1 o 0 1 0 0 (-1) 0 (by norm_num) (by norm_num)
  have q4 := g1 1 o 0 (-1) 0 0 1 0 (by norm_num) (by norm_num)
  have m11 : m 1 1 = 0 := by linarith
  have m10 : m 1 0 = 0 := by linarith
  have m01 : m 0 1 = 0 := by linarith
  have m22 : m 2 2 = 0 := by linarith
  have m20 : m 2 0 = 0 := by linarith
  have m02 : m 0 2 = 0 := by linarith
  have r1 := g1 (-1) n (3/5) (4/5) 0 (3/5) (4/5) 0 (by norm_num) (by norm_num)
  have r2 := g1 1 o (3/5) (4/5) 0 (-3/5) (-4/5) 0 (by norm_num) (by norm_num)
  have r3 := g2 (-1) n (3/5) (4/5) 0 (3/5) (-4/5) 0 (by norm_num) (by norm_num)
  have r4 := g2 1 o (3/5) (4/5) 0 (-3/5) (4/5) 0 (by norm_num) (by norm_num)
  have m12 : m 1 2 = 0 := by linarith
  have m21 : m 2 1 = 0 := by linarith
  obtain ⟨m30, m31, m32, m03, m13, m23⟩ := third_aux (m30 := m 3 0) (m31 := m 3 1) (m32 := m 3 2)
    (m03 := m 0 3) (m13 := m 1 3) (m23 := m 2 3) (m33 := m 3 3) fun s hs a1 a2 a3 b1 b2 b3 ha hb =>
      (g1 s hs a1 a2 a3 b1 b2 b3 ha hb).trans_eq (by rw [m11, m10, m01, m22, m20, m02, m12, m21]; ring)
  clear g1 g2 h1 h2 p1 p2 p3 p4 q1 q2 q3 q4 r1 r2 r3 r4
  intro i j hij
  fin_cases i <;> fin_cases j <;> first | assumption | exact absurd rfl hij

end OIBridge.Cells
