import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-! `K (s,t)`: chance that XX gives s and ZZ gives t (true = "equal"); odd sign: YY = -XX·ZZ.
`mu a l`: chance of content l after a preparation by question a (sign at random);
`h a l` in [-1,1]: how well l fixes the sign of the answer that was prepared. -/
def sg (b : Bool) : ℝ := if b then 1 else -1
def cX (k : Bool × Bool → ℝ) : ℝ := ∑ o, k o * sg o.1
def cZ (k : Bool × Bool → ℝ) : ℝ := ∑ o, k o * sg o.2
def cY (k : Bool × Bool → ℝ) : ℝ := ∑ o, k o * (-(sg o.1 * sg o.2))

theorem cube (x y z : ℝ) (hx : |x| ≤ 1) (hy : |y| ≤ 1) (hz : |z| ≤ 1) : x + y + z - x*y*z ≤ 2 := by
  rw [abs_le] at hx hy hz
  nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (sub_nonneg.2 hy.2),
    mul_nonneg (show 0 ≤ 1 - x*y by nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (show 0 ≤ 1+y by linarith), mul_nonneg (sub_nonneg.2 hy.2) (show 0 ≤ 1+x by linarith)]) (sub_nonneg.2 hz.2)]

/-- every odd contact, every pair of contents -/
theorem point (k : Bool × Bool → ℝ) (h0 : ∀ o, 0 ≤ k o) (h1 : ∑ o, k o = 1) (x y z : ℝ)
    (hx : |x| ≤ 1) (hy : |y| ≤ 1) (hz : |z| ≤ 1) :
    1 + x*y*z ≤ (1 - cX k * x) + (1 - cY k * y) + (1 - cZ k * z) := by
  have nx : |(-x)| ≤ 1 := by rwa [abs_neg]
  have ny : |(-y)| ≤ 1 := by rwa [abs_neg]
  have nz : |(-z)| ≤ 1 := by rwa [abs_neg]
  have a := mul_le_mul_of_nonneg_left (cube x (-y) z hx ny hz) (h0 (true,true))
  have b := mul_le_mul_of_nonneg_left (cube x y (-z) hx hy nz) (h0 (true,false))
  have c := mul_le_mul_of_nonneg_left (cube (-x) y z nx hy hz) (h0 (false,true))
  have d := mul_le_mul_of_nonneg_left (cube (-x) (-y) (-z) nx ny nz) (h0 (false,false))
  unfold cX cY cZ sg
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at *
  norm_num
  have e := congrArg (· * (2 - x*y*z)) h1
  simp only [one_mul] at e
  linarith

section main
variable {L : Type*} [Fintype L]
/-- share of runs in which comparison a contradicts the two prepared signs -/
noncomputable def err (mu h : L → ℝ) (c : L → L → ℝ) : ℝ := ∑ l, ∑ m, mu l * mu m * ((1 - c l m * (h l * h m))/2)

/-- MAIN: overlap² ≤ 2(εX+εY+εZ) = 6·(average comparison error). -/
theorem mark_trade (K : L → L → Bool × Bool → ℝ) (h0 : ∀ l m o, 0 ≤ K l m o) (h1 : ∀ l m, ∑ o, K l m o = 1)
    (mX mY mZ hX hY hZ w : L → ℝ)
    (bX : ∀ l, |hX l| ≤ 1) (bY : ∀ l, |hY l| ≤ 1) (bZ : ∀ l, |hZ l| ≤ 1)
    (hw : ∀ l, 0 ≤ w l ∧ w l ≤ mX l ∧ w l ≤ mY l ∧ w l ≤ mZ l) :
    (∑ l, w l)^2 ≤ 2 * (err mX hX (fun l m => cX (K l m)) + err mY hY (fun l m => cY (K l m))
      + err mZ hZ (fun l m => cZ (K l m))) := by
  have key : (∑ l, w l)^2 + (∑ l, w l * (hX l * hY l * hZ l))^2 ≤
      2 * (err mX hX (fun l m => cX (K l m)) + err mY hY (fun l m => cY (K l m))
      + err mZ hZ (fun l m => cZ (K l m))) := by
    unfold err
    rw [sq, sq, Finset.sum_mul_sum, Finset.sum_mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
      ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_le_sum fun l _ => ?_
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_le_sum fun m _ => ?_
    obtain ⟨a0,a1,a2,a3⟩ := hw l
    obtain ⟨b0,b1,b2,b3⟩ := hw m
    have pr : ∀ u v : ℝ, |u| ≤ 1 → |v| ≤ 1 → |u*v| ≤ 1 := fun u v hu hv => by
      rw [abs_mul]; exact mul_le_one₀ hu (abs_nonneg v) hv
    have cb : ∀ (o : Bool), |sg o| ≤ 1 := by intro o; cases o <;> simp [sg]
    have av : ∀ g : Bool × Bool → ℝ, (∀ o, |g o| ≤ 1) → |∑ o, K l m o * g o| ≤ 1 := fun g hg => by
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      rw [← h1 l m]
      refine Finset.sum_le_sum fun o _ => ?_
      rw [abs_mul, abs_of_nonneg (h0 l m o)]
      simpa using mul_le_mul_of_nonneg_left (hg o) (h0 l m o)
    have cx : |cX (K l m)| ≤ 1 := av _ fun o => cb _
    have cz : |cZ (K l m)| ≤ 1 := av _ fun o => cb _
    have cy : |cY (K l m)| ≤ 1 := av _ fun o => by rw [abs_neg]; exact pr _ _ (cb _) (cb _)
    have tx := pr _ _ (bX l) (bX m); have ty := pr _ _ (bY l) (bY m); have tz := pr _ _ (bZ l) (bZ m)
    have P := point (K l m) (h0 l m) (h1 l m) _ _ _ tx ty tz
    have sX : 0 ≤ 1 - cX (K l m) * (hX l * hX m) := by linarith [(abs_le.1 (pr _ _ cx tx)).2]
    have sY : 0 ≤ 1 - cY (K l m) * (hY l * hY m) := by linarith [(abs_le.1 (pr _ _ cy ty)).2]
    have sZ : 0 ≤ 1 - cZ (K l m) * (hZ l * hZ m) := by linarith [(abs_le.1 (pr _ _ cz tz)).2]
    have e1 := mul_le_mul_of_nonneg_right (mul_le_mul a1 b1 b0 (a0.trans a1)) sX
    have e2 := mul_le_mul_of_nonneg_right (mul_le_mul a2 b2 b0 (a0.trans a2)) sY
    have e3 := mul_le_mul_of_nonneg_right (mul_le_mul a3 b3 b0 (a0.trans a3)) sZ
    have P' := mul_le_mul_of_nonneg_left P (mul_nonneg a0 b0)
    nlinarith
  nlinarith [sq_nonneg (∑ l, w l * (hX l * hY l * hZ l))]

/-- Shared background b, fixed before the preparations are chosen: the same bound for contents seen TOGETHER with b. -/
theorem background {B : Type*} [Fintype B] (P O E : B → ℝ) (p0 : ∀ b, 0 ≤ P b) (p1 : ∑ b, P b = 1)
    (h : ∀ b, (O b)^2 ≤ E b) : (∑ b, P b * O b)^2 ≤ ∑ b, P b * E b := by
  set c := ∑ b, P b * O b with hc
  have s : 0 ≤ ∑ b, P b * (O b - c)^2 := Finset.sum_nonneg fun b _ => mul_nonneg (p0 b) (sq_nonneg _)
  have e : ∑ b, P b * (O b - c)^2 = ∑ b, P b * (O b)^2 - c^2 := by
    have : ∀ b, P b * (O b - c)^2 = P b * (O b)^2 - 2*c*(P b * O b) + c^2 * P b := fun b => by ring
    simp_rw [this]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← hc, p1]; ring
  have f : ∑ b, P b * (O b)^2 ≤ ∑ b, P b * E b := Finset.sum_le_sum fun b _ => mul_le_mul_of_nonneg_left (h b) (p0 b)
  linarith

/-- No independence at all: joint contents W after XX-, YY-, ZZ-preparations with equal signs overlap at most by the sum of errors. -/
theorem joint_mark {W : Type*} [Fintype W] (K : W → Bool × Bool → ℝ) (h0 : ∀ l o, 0 ≤ K l o)
    (h1 : ∀ l, ∑ o, K l o = 1) (pX pY pZ w : W → ℝ) (hw : ∀ l, 0 ≤ w l ∧ w l ≤ pX l ∧ w l ≤ pY l ∧ w l ≤ pZ l) :
    ∑ l, w l ≤ ∑ l, pX l * ((1 - cX (K l))/2) + ∑ l, pY l * ((1 - cY (K l))/2) + ∑ l, pZ l * ((1 - cZ (K l))/2) := by
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun l _ => ?_
  obtain ⟨a0,a1,a2,a3⟩ := hw l
  have H := h1 l
  have n1 := h0 l (true,true); have n2 := h0 l (true,false); have n3 := h0 l (false,true); have n4 := h0 l (false,false)
  unfold cX cY cZ sg
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at *
  norm_num
  have x0 := mul_le_mul_of_nonneg_right a1 (add_nonneg n3 n4)
  have y0 := mul_le_mul_of_nonneg_right a2 (add_nonneg n1 n4)
  have z0 := mul_le_mul_of_nonneg_right a3 (add_nonneg n2 n4)
  have g : w l = w l * ((K l (true,true) + K l (true,false)) + (K l (false,true) + K l (false,false))) := by rw [H, mul_one]
  have := mul_nonneg a0 n4
  nlinarith

/-- Whoever names an unused question with error below 1/3 reads a far choice: r a g = chance of naming g if the far act asked a. -/
theorem mark_message (r : Fin 3 → Fin 3 → ℝ) (s : ∀ a, ∑ g, r a g = 1) (d : ℝ) (h : ∑ a, r a a ≤ 1 - 3*d) :
    ∃ a b, a ≠ b ∧ 3*d/2 ≤ r b a - r a a := by
  by_contra hc
  push Not at hc
  have s0 := s 0; have s1 := s 1; have s2 := s 2
  simp only [Fin.sum_univ_three] at *
  have := hc 0 1 (by decide); have := hc 0 2 (by decide); have := hc 1 0 (by decide)
  have := hc 1 2 (by decide); have := hc 2 0 (by decide); have := hc 2 1 (by decide)
  linarith

/-- A complete look names an unused question with total error = overlap, and so carries a message of size (1-overlap)/2. -/
theorem look_message (mu : Fin 3 → L → ℝ) (s : ∀ a, ∑ l, mu a l = 1) :
    ∃ (g : L → Fin 3), (∀ l a, mu (g l) l ≤ mu a l) ∧ ∃ a b, a ≠ b ∧
      (1 - ∑ l, mu (g l) l)/2 ≤ (∑ l, if g l = a then mu b l else 0) - ∑ l, if g l = a then mu a l else 0 := by
  have ex : ∀ l, ∃ a, ∀ b, mu a l ≤ mu b l := fun l => by
    obtain ⟨a, _, h⟩ := Finset.exists_min_image Finset.univ (fun a => mu a l) ⟨0, Finset.mem_univ _⟩
    exact ⟨a, fun b => h b (Finset.mem_univ _)⟩
  choose g hg using ex
  refine ⟨g, hg, ?_⟩
  have R := mark_message (fun a k => ∑ l, if g l = k then mu a l else 0) (fun a => by
      rw [Finset.sum_comm]; simpa using s a) ((1 - ∑ l, mu (g l) l)/3) (by
      rw [Finset.sum_comm]
      have : ∀ l, (∑ a, if g l = a then mu a l else 0) = mu (g l) l := fun l => by simp
      simp_rw [this]; linarith)
  obtain ⟨a, b, n, e⟩ := R
  exact ⟨a, b, n, by linarith⟩
end main

/-- Reading the singles: if two bodies both have means (u,u,u) and each comparison misses the product by at most 2e in the mean, 3u² ≤ 1+6e. -/
theorem singles (k : Bool × Bool → ℝ) (h0 : ∀ o, 0 ≤ k o) (h1 : ∑ o, k o = 1) (u e : ℝ)
    (x : u^2 - 2*e ≤ cX k) (y : u^2 - 2*e ≤ cY k) (z : u^2 - 2*e ≤ cZ k) : 3*u^2 ≤ 1 + 6*e := by
  have a := h0 (false,false)
  unfold cX cY cZ sg at *
  simp only [Fintype.sum_prod_type, Fintype.sum_bool] at *
  norm_num at *
  linarith

/-- Six contents (question, sign). A contact's chance f shows nothing of a far choice of question
exactly when it is linear in (x,y,z): f = c ± α_question. -/
theorem silent_iff_linear (f : Fin 3 → Bool → ℝ) :
    (∀ a b, f a true + f a false = f b true + f b false) ↔ ∃ (c : ℝ) (al : Fin 3 → ℝ), ∀ a s, f a s = c + sg s * al a := by
  constructor
  · intro h
    refine ⟨(f 0 true + f 0 false)/2, fun a => (f a true - f a false)/2, fun a s => ?_⟩
    have := h a 0
    cases s <;> simp [sg] <;> linarith
  · rintro ⟨c, al, h⟩ a b
    rw [h, h, h, h]; simp only [sg, if_true, if_false, Bool.false_eq_true]; ring
#print axioms mark_trade
#print axioms background
#print axioms joint_mark
#print axioms mark_message
#print axioms look_message
#print axioms singles
#print axioms silent_iff_linear
