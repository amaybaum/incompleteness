import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
/-! Theorem C, steps 1 and 3: no negative chance in the table after one contact, and the uncopied value 17/8, fix that table. -/
namespace Full
/-- Table after a contact, in the shape given by the bookkeeping premises (PROOF.md). Body start (b0,bz,bx), device start (d0,dz,dx),
body question (c0,c1,c2), device question (g0,g1,g2). Free numbers: p, q kicks on the device's cross count; a, b, k link; α, β kick on the body. -/
def B (p q a b k α β : ℝ) (b0 bz bx d0 dz dx c0 c1 c2 g0 g1 g2 : ℝ) : ℝ :=
  c0*g0*b0*d0 + c1*g0*bz*d0 + c0*g1*bz*dz + c1*g1*b0*dz + c0*g2*dx*(b0*p + bz*q) + c1*g2*dx*(b0*q + bz*p)
  + c2*g0*α*bx*dx + c2*g1*β*bx*dx + c2*g2*bx*(a*d0 + b*dz + k*dx)
/-- The used device as a device: average of a fresh body (start and question at -60 degrees from the axis; r = sin 60), for device start d. -/
noncomputable def H (p q a b k α β r d0 dz dx : ℝ) : ℝ := B p q a b k α β 1 (1/2) (-r) d0 dz dx 0 (1/2) (-r) 1 0 0
/-- the uncopied test: E(0°,Z) + E(120°,Z) + E(0°,H) - E(120°,H); body yes along 0°, contact along 60°, blank device -/
noncomputable def S (p q a b k α β r : ℝ) : ℝ :=
  let E := fun c2 h0 h1 h2 => B p q a b k α β 1 (1/2) (-r) 1 1 0 0 (1/2) c2 h0 h1 h2
  let h0 := H p q a b k α β r 1 0 0; let h1 := H p q a b k α β r 0 1 0; let h2 := H p q a b k α β r 0 0 1
  E (-r) 0 1 0 + E r 0 1 0 + E (-r) h0 h1 h2 - E r h0 h1 h2
theorem value (p q a b k α β r : ℝ) (hr : r^2 = 3/4) : S p q a b k α β r = 1 + 9/8*((a+b)*α) := by
  simp only [S, H, B]; linear_combination (2*(a+b)*α*(r^2 + 3/4)) * hr
/-- chances are never negative, for all directions (unit pairs) of both starts and both questions -/
def Pos (p q a b k α β : ℝ) : Prop := ∀ z x w y c s g h : ℝ, z^2+x^2 = 1 → w^2+y^2 = 1 → c^2+s^2 = 1 → g^2+h^2 = 1 →
  0 ≤ B p q a b k α β 1 z x 1 w y 1 c s 1 g h
theorem bound {p q a b k α β r : ℝ} (hr : r^2 = 3/4) (P : Pos p q a b k α β) : S p q a b k α β r ≤ 17/8 := by
  rw [value _ _ _ _ _ _ _ r hr]
  have a1 := P 0 1 0 1 0 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a2 := P 0 1 0 1 0 1 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a3 := P 0 1 0 1 0 (-1) 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a4 := P 0 1 0 1 0 (-1) 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have m1 := P 0 1 1 0 0 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have m2 := P 0 1 1 0 0 1 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  simp only [B] at a1 a2 a3 a4 m1 m2; norm_num at a1 a2 a3 a4 m1 m2
  have x1 : α ≤ 1 := by linarith
  have x2 : -1 ≤ α := by linarith
  have y1 : a + b ≤ 1 := by linarith
  have y2 : -1 ≤ a + b := by linarith
  nlinarith
/-- **17/8 fixes the contact on the table.** Link and kick are full and equal (±1), everything else is as for the contact of quantum theory. -/
theorem full {p q a b k α β r : ℝ} (hr : r^2 = 3/4) (P : Pos p q a b k α β) (h : S p q a b k α β r = 17/8) :
    a = α ∧ α^2 = 1 ∧ b = 0 ∧ β = 0 ∧ k = 0 ∧ p = 1 ∧ q = 0 := by
  rw [value _ _ _ _ _ _ _ r hr] at h
  have a1 := P 0 1 0 1 0 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a2 := P 0 1 0 1 0 1 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a3 := P 0 1 0 1 0 (-1) 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have a4 := P 0 1 0 1 0 (-1) 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have m1 := P 0 1 1 0 0 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have m2 := P 0 1 1 0 0 1 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  simp only [B] at a1 a2 a3 a4 m1 m2; norm_num at a1 a2 a3 a4 m1 m2
  have x1 : α ≤ 1 := by linarith
  have x2 : -1 ≤ α := by linarith
  have y1 : a + b ≤ 1 := by linarith
  have y2 : -1 ≤ a + b := by linarith
  have one : (a+b)*α = 1 := by linarith
  have e : a + b = α := by nlinarith [sq_nonneg (a+b-α)]
  have sq : α^2 = 1 := by rw [e] at one; linarith
  have b1 := P 0 1 0 1 0 (-α) 1 0 (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have b2 := P 0 1 0 1 0 (-α) (-1) 0 (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have c1 := P 0 1 0 1 0 (-α) 0 1 (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have c2 := P 0 1 0 1 0 (-α) 0 (-1) (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have c3 := P 0 1 0 (-1) 0 α 0 1 (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have c4 := P 0 1 0 (-1) 0 α 0 (-1) (by norm_num) (by norm_num) (by linarith) (by norm_num)
  have f1 := P 1 0 0 1 1 0 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have f2 := P (-1) 0 0 1 (-1) 0 0 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have g1 := P 0 1 (3/5) (4/5) 0 (-α) 0 1 (by norm_num) (by norm_num) (by linarith) (by norm_num)
  simp only [B] at b1 b2 c1 c2 c3 c4 f1 f2 g1
  have ab1 : 0 ≤ -(α*β) := by linear_combination b1 - sq
  have ab2 : 0 ≤ α*β := by linear_combination b2 - sq
  have ab : α*β = 0 := by linarith
  have hβ : β = 0 := by linear_combination α*ab - β*sq
  have p1 : p = α*(a+k) := le_antisymm (by linear_combination c2 - sq) (by linear_combination c1 - sq)
  have p2 : p = α*(a-k) := le_antisymm (by linear_combination c3 - sq) (by linear_combination c4 - sq)
  have hk : k = 0 := by linear_combination (α/2)*(p2 - p1) - k*sq
  have pa : p = α*a := by rw [p1, hk, add_zero]
  have pu : p ≤ 1 := by linear_combination (1/4)*f1 + (1/4)*f2
  have bb : α*b = 1 - p := by rw [pa]; linear_combination α*e + sq
  have pl : 1 ≤ p := by linear_combination (5/2)*g1 - 2*sq + (5/2)*pa - (3/2)*bb - 2*α*hk
  have hp : p = 1 := le_antisymm pu pl
  have ha : a = α := by linear_combination α*(hp - pa) - a*sq
  have hb : b = 0 := by linarith
  have t0 : (0:ℝ) < 1 + (q/4)^2 := by positivity
  obtain ⟨c, hc⟩ : ∃ c, c*(1 + (q/4)^2) = -(q/2) := ⟨-(q/2)/(1 + (q/4)^2), div_mul_cancel₀ _ t0.ne'⟩
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ*(1 + (q/4)^2) = 1 - (q/4)^2 := ⟨(1 - (q/4)^2)/(1 + (q/4)^2), div_mul_cancel₀ _ t0.ne'⟩
  have circ : c^2 + (-α*ρ)^2 = 1 := by
    have : (c^2 + (-α*ρ)^2 - 1) * (1 + (q/4)^2)^2 = 0 := by
      linear_combination (c*(1 + (q/4)^2) - q/2)*hc + (ρ*(1 + (q/4)^2) + (1 - (q/4)^2))*hρ + ρ^2*(1 + (q/4)^2)^2*sq
    have := (mul_eq_zero.1 this).resolve_right (pow_ne_zero 2 t0.ne'); linarith
  have w := P 0 1 0 1 c (-α*ρ) 0 1 (by norm_num) (by norm_num) circ (by norm_num)
  simp only [B] at w; rw [hk, hp, ha, hβ, hb] at w
  have w2 := mul_nonneg w t0.le
  have w3 : 0 ≤ -(q^2/4) := by
    linear_combination w2 + q*hc - 2*α^2*hρ - 2*(1 - (q/4)^2)*sq
  have hq : q = 0 := pow_eq_zero_iff (n := 2) two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg q))
  exact ⟨ha, sq, hb, hβ, hk, hp, hq⟩
/-- With sign +: starts that are sure crosswise stay a product table, the body reversed if the device says no. -/
theorem sure (σ τ : ℝ) (ht : τ^2 = 1) (c0 c1 c2 g0 g1 g2 : ℝ) :
    B 1 0 1 0 0 1 0 1 0 σ 1 0 τ c0 c1 c2 g0 g1 g2 = (c0 + σ*τ*c2)*(g0 + τ*g2) := by
  simp only [B]; linear_combination (-(σ*c2*g2)) * ht
/-- the premises are met: for the contact of quantum theory each chance is a square -/
theorem half {z x : ℝ} (h : z^2 + x^2 = 1) : ∃ m p q : ℝ, 0 < m ∧ m = p^2 + q^2 ∧ m*z = p^2 - q^2 ∧ m*x = 2*p*q := by
  by_cases e : z = -1
  · subst e; have : x = 0 := by simpa using h
    exact ⟨1, 0, 1, by norm_num, by norm_num, by norm_num, by rw [this]; norm_num⟩
  · have g : 0 < 1 + z := by
      have : 0 ≤ 1 + z := by nlinarith [sq_nonneg x]
      exact lt_of_le_of_ne this fun k => e (by linarith)
    exact ⟨2*(1+z), 1+z, x, by linarith, by linear_combination -h, by linear_combination h, by ring⟩
theorem met : Pos 1 0 1 0 0 1 0 := by
  intro z x w y c s g h h1 h2 h3 h4
  obtain ⟨m1, p1, q1, n1, e1, f1, g1⟩ := half h1; obtain ⟨m2, p2, q2, n2, e2, f2, g2⟩ := half h2
  obtain ⟨m3, p3, q3, n3, e3, f3, g3⟩ := half h3; obtain ⟨m4, p4, q4, n4, e4, f4, g4⟩ := half h4
  have k : m1*m2*m3*m4 * B 1 0 1 0 0 1 0 1 z x 1 w y 1 c s 1 g h
      = B 1 0 1 0 0 1 0 m1 (m1*z) (m1*x) m2 (m2*w) (m2*y) m3 (m3*c) (m3*s) m4 (m4*g) (m4*h) := by simp only [B]; ring
  have l : B 1 0 1 0 0 1 0 m1 (m1*z) (m1*x) m2 (m2*w) (m2*y) m3 (m3*c) (m3*s) m4 (m4*g) (m4*h)
      = 4*(p1*p2*p3*p4 + p1*q2*p3*q4 + q1*q2*q3*p4 + q1*p2*q3*q4)^2 := by
    rw [f1, g1, f2, g2, f3, g3, f4, g4, e1, e2, e3, e4]; simp only [B]; ring
  exact nonneg_of_mul_nonneg_right (by rw [k, l]; positivity) (by positivity : 0 < m1*m2*m3*m4)
end Full
#print axioms Full.full
#print axioms Full.bound
#print axioms Full.sure
#print axioms Full.met
