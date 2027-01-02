import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
/-! C1: three comparisons and the ball; the circle and 2√2; the triple. -/
namespace C1
/-- a law of three ±1 comparisons; p i j k with 0 = agree (+1), 1 = differ (-1) -/
structure Law3 where
  p : Bool → Bool → Bool → ℝ
  nn : ∀ a b c, 0 ≤ p a b c
  one : p false false false + p false false true + p false true false + p false true true + p true false false + p true false true + p true true false + p true true true = 1
namespace Law3
variable (L : Law3)
def mX : ℝ := L.p false false false + L.p false false true + L.p false true false + L.p false true true - L.p true false false - L.p true false true - L.p true true false - L.p true true true
def mY : ℝ := L.p false false false + L.p false false true - L.p false true false - L.p false true true + L.p true false false + L.p true false true - L.p true true false - L.p true true true
def mZ : ℝ := L.p false false false - L.p false false true + L.p false true false - L.p false true true + L.p true false false - L.p true false true + L.p true true false - L.p true true true
/-- no parity needed: only the chance δ that all three agree enters -/
theorem sum_le : L.mX + L.mY + L.mZ ≤ 1 + 2 * L.p false false false := by
  have := L.one; have n := L.nn
  have := n true true true; have := n false true true; have := n true false true; have := n true true false
  have := n false false true; have := n false true false; have := n true false false
  unfold mX mY mZ; linarith
theorem neg_sum_le : -(L.mX + L.mY + L.mZ) ≤ 1 + 2 * L.p true true true := by
  have := L.one; have n := L.nn
  have := n false false false; have := n false true true; have := n true false true; have := n true true false
  have := n false false true; have := n false true false; have := n true false false
  unfold mX mY mZ; linarith
/-- **Ball, with errors.**  Two copies; each comparison's mean misses the square by at most ε; all three agree with chance at most δ. -/
theorem ball {x y z ε δ : ℝ} (hx : |L.mX - x * x| ≤ ε) (hy : |L.mY - y * y| ≤ ε) (hz : |L.mZ - z * z| ≤ ε) (h : L.p false false false ≤ δ) :
    x ^ 2 + y ^ 2 + z ^ 2 ≤ 1 + 3 * ε + 2 * δ := by
  have := L.sum_le; have := (abs_le.1 hx).1; have := (abs_le.1 hy).1; have := (abs_le.1 hz).1; nlinarith
/-- **Opposite preparations instead of the odd sign.**  s beside -s; "all three differ" never happens (as with the even sign). -/
theorem ball_opposite {x y z : ℝ} (hx : L.mX = x * (-x)) (hy : L.mY = y * (-y)) (hz : L.mZ = z * (-z)) (h : L.p true true true = 0) :
    x ^ 2 + y ^ 2 + z ^ 2 ≤ 1 := by have := L.neg_sum_le; rw [h, hx, hy, hz] at this; nlinarith
/-- **Dependent copies:** then only x + y + z ≤ 2.  e's: means of the products of single answers, at least 2x - 1 etc. -/
theorem dependent {x y z : ℝ} (hx : 2 * x - 1 ≤ L.mX) (hy : 2 * y - 1 ≤ L.mY) (hz : 2 * z - 1 ≤ L.mZ) (h : L.p false false false = 0) : x + y + z ≤ 2 := by
  have := L.sum_le; rw [h] at this; linarith
end Law3
/-- **Converse.**  Any two states of the ball have an odd table with the exact sum rule.  So the premise says no more than the ball. -/
theorem converse {x y z x' y' z' : ℝ} (h : x^2+y^2+z^2 ≤ 1) (h' : x'^2+y'^2+z'^2 ≤ 1) : ∃ L : Law3,
    L.mX = x*x' ∧ L.mY = y*y' ∧ L.mZ = z*z' ∧ L.p false false false = 0 ∧ L.p false true true = 0 ∧ L.p true false true = 0 ∧ L.p true true false = 0 := by
  refine ⟨⟨fun a b c => match a, b, c with
    | true, true, true => (1 - x*x' - y*y' - z*z')/4
    | true, false, false => (1 - x*x' + y*y' + z*z')/4
    | false, true, false => (1 + x*x' - y*y' + z*z')/4
    | false, false, true => (1 + x*x' + y*y' - z*z')/4
    | _, _, _ => 0, ?_, ?_⟩, ?_, ?_, ?_, rfl, rfl, rfl, rfl⟩
  · have a1 := sq_nonneg (x-x'); have a2 := sq_nonneg (y-y'); have a3 := sq_nonneg (z-z')
    have b1 := sq_nonneg (x+x'); have b2 := sq_nonneg (y+y'); have b3 := sq_nonneg (z+z')
    intro a b c; cases a <;> cases b <;> cases c <;> simp only <;> first | exact le_refl _ | nlinarith
  · simp only; ring
  all_goals simp only [Law3.mX, Law3.mY, Law3.mZ]; ring

/-- **2√2 from a circle, one pair, no comparison, no copies.**  For each far question the near state is (x₊,z₊) with chance p, (x₋,z₋) with 1-p, all in the circle. -/
theorem circle (p q xp zp xm zm xp' zp' xm' zm' : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1) (q0 : 0 ≤ q) (q1 : q ≤ 1)
    (h1 : xp^2+zp^2 ≤ 1) (h2 : xm^2+zm^2 ≤ 1) (h3 : xp'^2+zp'^2 ≤ 1) (h4 : xm'^2+zm'^2 ≤ 1) :
    (p*xp-(1-p)*xm) + (p*zp-(1-p)*zm) + (q*xp'-(1-q)*xm') - (q*zp'-(1-q)*zm') ≤ 2 * Real.sqrt 2 := by
  have r : ∀ a b : ℝ, a^2+b^2 ≤ 1 → a + b ≤ Real.sqrt 2 := fun a b h => Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg (a-b)])
  have a1 := r xp zp h1; have a2 := r (-xm) (-zm) (by linarith [neg_sq xm, neg_sq zm])
  have a3 := r xp' (-zp') (by linarith [neg_sq zp']); have a4 := r (-xm') zm' (by linarith [neg_sq xm'])
  nlinarith [mul_le_mul_of_nonneg_left a1 p0, mul_le_mul_of_nonneg_left a2 (sub_nonneg.2 p1), mul_le_mul_of_nonneg_left a3 q0, mul_le_mul_of_nonneg_left a4 (sub_nonneg.2 q1)]

/-! ### The triple: the four events keep a chance above 1/343 in every product, above 1/98 under comparison × single question -/
theorem two_low {a b : ℝ} (h : a^2+b^2 ≤ 1) : ¬ (a < -(5/7) ∧ b < -(5/7)) := by rintro ⟨x, y⟩; nlinarith
theorem low3 {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (_ : 0 ≤ c) (h : a*b*c < 1/343) : a < 1/7 ∨ b < 1/7 ∨ c < 1/7 := by
  by_contra k; push Not at k; obtain ⟨x, y, z⟩ := k
  have := mul_le_mul x y (by norm_num) ha; have := mul_le_mul this z (by norm_num) (mul_nonneg ha hb); norm_num at this; linarith
theorem low2 {a b : ℝ} (ha : 0 ≤ a) (_ : 0 ≤ b) (h : a*b < 1/49) : a < 1/7 ∨ b < 1/7 := by
  by_contra k; push Not at k; have := mul_le_mul k.1 k.2 (by norm_num) ha; norm_num at this; linarith
theorem side {a b : ℝ} (h : a^2+b^2 ≤ 1) : (0 ≤ (1+a)/2 ∧ 0 ≤ (1-a)/2) ∧ 0 ≤ (1+b)/2 ∧ 0 ≤ (1-b)/2 := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg (1+a), sq_nonneg (1-a), sq_nonneg (1+b), sq_nonneg (1-b)]
/-- a pair of the four single chances can't be low together -/
theorem excl {a b : ℝ} (h : a^2+b^2 ≤ 1) : ¬((1+a)/2 < 1/7 ∧ (1-a)/2 < 1/7) ∧ ¬((1+b)/2 < 1/7 ∧ (1-b)/2 < 1/7) ∧ ¬((1+a)/2 < 1/7 ∧ (1+b)/2 < 1/7) ∧
    ¬((1+a)/2 < 1/7 ∧ (1-b)/2 < 1/7) ∧ ¬((1-a)/2 < 1/7 ∧ (1+b)/2 < 1/7) ∧ ¬((1-a)/2 < 1/7 ∧ (1-b)/2 < 1/7) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rintro ⟨x, y⟩
  · linarith
  · linarith
  · exact two_low h ⟨by linarith, by linarith⟩
  · exact two_low (a := a) (b := -b) (by rw [neg_sq]; exact h) ⟨by linarith, by linarith⟩
  · exact two_low (a := -a) (b := b) (by rw [neg_sq]; exact h) ⟨by linarith, by linarith⟩
  · exact two_low (a := -a) (b := -b) (by rw [neg_sq, neg_sq]; exact h) ⟨by linarith, by linarith⟩
/-- six exclusions among four chances at one place -/
def Six (A₁ A₂ A₃ A₄ : Prop) : Prop := ¬(A₁ ∧ A₂) ∧ ¬(A₁ ∧ A₃) ∧ ¬(A₁ ∧ A₄) ∧ ¬(A₂ ∧ A₃) ∧ ¬(A₂ ∧ A₄) ∧ ¬(A₃ ∧ A₄)
/-- four events, three places: two of the events must be low at the same place -/
theorem pigeon3 {A₁ A₂ A₃ A₄ B₁ B₂ B₃ B₄ C₁ C₂ C₃ C₄ : Prop} (a : Six A₁ A₂ A₃ A₄) (b : Six B₁ B₂ B₃ B₄) (c : Six C₁ C₂ C₃ C₄)
    (l1 : A₁ ∨ B₁ ∨ C₁) (l2 : A₂ ∨ B₂ ∨ C₂) (l3 : A₃ ∨ B₃ ∨ C₃) (l4 : A₄ ∨ B₄ ∨ C₄) : False := by
  obtain ⟨a1,a2,a3,a4,a5,a6⟩ := a; obtain ⟨b1,b2,b3,b4,b5,b6⟩ := b; obtain ⟨c1,c2,c3,c4,c5,c6⟩ := c
  rcases l1 with l1|l1|l1 <;> rcases l2 with l2|l2|l2 <;> first
    | exact a1 ⟨l1,l2⟩ | exact b1 ⟨l1,l2⟩ | exact c1 ⟨l1,l2⟩
    | (rcases l3 with l3|l3|l3 <;> first
      | exact a2 ⟨l1,l3⟩ | exact b2 ⟨l1,l3⟩ | exact c2 ⟨l1,l3⟩ | exact a4 ⟨l2,l3⟩ | exact b4 ⟨l2,l3⟩ | exact c4 ⟨l2,l3⟩
      | (rcases l4 with l4|l4|l4 <;> first
        | exact a3 ⟨l1,l4⟩ | exact b3 ⟨l1,l4⟩ | exact c3 ⟨l1,l4⟩ | exact a5 ⟨l2,l4⟩ | exact b5 ⟨l2,l4⟩ | exact c5 ⟨l2,l4⟩ | exact a6 ⟨l3,l4⟩ | exact b6 ⟨l3,l4⟩ | exact c6 ⟨l3,l4⟩))
theorem pigeon2 {A₁ A₂ A₃ A₄ B₁ B₂ B₃ B₄ : Prop} (a : Six A₁ A₂ A₃ A₄) (b1 : ¬(B₁ ∧ B₃)) (b2 : ¬(B₁ ∧ B₄)) (b3 : ¬(B₂ ∧ B₃)) (b4 : ¬(B₂ ∧ B₄))
    (l1 : A₁ ∨ B₁) (l2 : A₂ ∨ B₂) (l3 : A₃ ∨ B₃) (l4 : A₄ ∨ B₄) : False := by
  obtain ⟨a1,a2,a3,a4,a5,a6⟩ := a
  rcases l1 with l1|l1 <;> rcases l2 with l2|l2 <;> rcases l3 with l3|l3 <;> rcases l4 with l4|l4 <;> first
    | exact a1 ⟨l1,l2⟩ | exact a2 ⟨l1,l3⟩ | exact a3 ⟨l1,l4⟩ | exact a4 ⟨l2,l3⟩ | exact a5 ⟨l2,l4⟩ | exact a6 ⟨l3,l4⟩
    | exact b1 ⟨l1,l3⟩ | exact b2 ⟨l1,l4⟩ | exact b3 ⟨l2,l3⟩ | exact b4 ⟨l2,l4⟩
/-- events (z,-z,x), (-z,x,z), (x,z,-z), (-x,-x,-x); states (x_i, z_i) of the three places -/
theorem products {x₁ z₁ x₂ z₂ x₃ z₃ : ℝ} (h₁ : x₁^2+z₁^2 ≤ 1) (h₂ : x₂^2+z₂^2 ≤ 1) (h₃ : x₃^2+z₃^2 ≤ 1) :
    1/343 ≤ (1+z₁)/2*((1-z₂)/2)*((1+x₃)/2) + (1-z₁)/2*((1+x₂)/2)*((1+z₃)/2) + (1+x₁)/2*((1+z₂)/2)*((1-z₃)/2) + (1-x₁)/2*((1-x₂)/2)*((1-x₃)/2) := by
  obtain ⟨⟨a1,a2⟩,a3,a4⟩ := side h₁; obtain ⟨⟨b1,b2⟩,b3,b4⟩ := side h₂; obtain ⟨⟨c1,c2⟩,c3,c4⟩ := side h₃
  have t1 := mul_nonneg (mul_nonneg a3 b4) c1; have t2 := mul_nonneg (mul_nonneg a4 b1) c3
  have t3 := mul_nonneg (mul_nonneg a1 b3) c4; have t4 := mul_nonneg (mul_nonneg a2 b2) c2
  by_contra k; push Not at k
  have l1 := low3 a3 b4 c1 (by linarith); have l2 := low3 a4 b1 c3 (by linarith)
  have l3 := low3 a1 b3 c4 (by linarith); have l4 := low3 a2 b2 c2 (by linarith)
  obtain ⟨p1,p2,p3,p4,p5,p6⟩ := excl h₁; obtain ⟨q1,q2,q3,q4,q5,q6⟩ := excl h₂; obtain ⟨r1,r2,r3,r4,r5,r6⟩ := excl h₃
  exact pigeon3 ⟨p2, fun h => p3 h.symm, fun h => p5 h.symm, fun h => p4 h.symm, fun h => p6 h.symm, p1⟩
    ⟨fun h => q4 h.symm, fun h => q2 h.symm, fun h => q6 h.symm, q3, q1, fun h => q5 h.symm⟩
    ⟨r3, r4, r1, r2, fun h => r5 h.symm, fun h => r6 h.symm⟩ l1 l2 l3 l4
/-- comparison of places 2 and 3 in any turned direction (r, s: images of the x and z axis, orthogonal unit vectors), single question at place 1 -/
theorem compared {x z rx ry rz sx sy sz : ℝ} (h : x^2+z^2 ≤ 1) (hr : rx^2+ry^2+rz^2 = 1) (hs : sx^2+sy^2+sz^2 = 1) (o : rx*sx+ry*sy+rz*sz = 0) :
    1/98 ≤ (1+z)/2*((1+rz)/2/2) + (1-z)/2*((1-sx)/2/2) + (1+x)/2*((1+sz)/2/2) + (1-x)/2*((1-rx)/2/2) := by
  have R : rz^2 + rx^2 ≤ 1 := by nlinarith [sq_nonneg ry]
  have Sg : sx^2 + sz^2 ≤ 1 := by nlinarith [sq_nonneg sy]
  -- rows: (rx,sx) and (rz,sz) also have length at most 1, by the two orthogonal unit vectors
  have row : ∀ a b a' b' a'' b'' : ℝ, a^2+a'^2+a''^2 = 1 → b^2+b'^2+b''^2 = 1 → a*b+a'*b'+a''*b'' = 0 → a^2+b^2 ≤ 1 := by
    intro a b a' b' a'' b'' k l m
    have : (a*b)^2 ≤ (1-a^2)*(1-b^2) := by
      have e1 : 1-a^2 = a'^2+a''^2 := by linarith
      have e2 : 1-b^2 = b'^2+b''^2 := by linarith
      have e3 : a*b = -(a'*b'+a''*b'') := by linarith
      rw [e1, e2, e3]; nlinarith [sq_nonneg (a'*b''-a''*b')]
    nlinarith
  have X := row rx sx ry sy rz sz hr hs o
  have Z := row rz sz ry sy rx sx (by linarith) (by linarith) (by linarith)
  obtain ⟨⟨a1,a2⟩,a3,a4⟩ := side h; obtain ⟨⟨b1,_⟩,_,b4⟩ := side R; obtain ⟨⟨_,c2⟩,c3,_⟩ := side Sg
  have t1 := mul_nonneg a3 b1; have t2 := mul_nonneg a4 c2; have t3 := mul_nonneg a1 c3; have t4 := mul_nonneg a2 b4
  by_contra k; push Not at k
  have l1 := low2 a3 b1 (by linarith); have l2 := low2 a4 c2 (by linarith); have l3 := low2 a1 c3 (by linarith); have l4 := low2 a2 b4 (by linarith)
  obtain ⟨p1,p2,p3,p4,p5,p6⟩ := excl h
  exact pigeon2 ⟨p2, fun h => p3 h.symm, fun h => p5 h.symm, fun h => p4 h.symm, fun h => p6 h.symm, p1⟩
    (excl Z).2.2.1 (excl R).2.2.2.1 (excl Sg).2.2.2.2.1 (fun h => (excl X).2.2.2.2.2 h.symm) l1 l2 l3 l4
/-- the constants of the network proof (p = 1/343, q = p/2, x = p/25, ε = xq) -/
theorem constants : let p : ℝ := 1/343; let q := p/2; let x := p/25
    q*(1+x) ≤ p - 4*x*(3+3*x+x^2) ∧ x*q = 1/5882450 := by norm_num
end C1
open C1
#print axioms Law3.ball
#print axioms Law3.ball_opposite
#print axioms Law3.dependent
#print axioms converse
#print axioms circle
#print axioms products
#print axioms compared
#print axioms constants
