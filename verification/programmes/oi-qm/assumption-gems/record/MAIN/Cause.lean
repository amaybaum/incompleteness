import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
/-!
COMMON CAUSE. Definitions and the first lemmas are those of `OnlyDigits.lean` (#2126): two alike, independent pairs. New from `Cause` on:
the pairs may share a hidden cause `l` that knows nothing of A's questions, and the change made by a comparison may depend on `l` as well.
Two alike, independent pairs. After A's question `s` a pair is in state `(a, X, P)`: `a` is A's answer (even), `X`, `P` say whether
B's digits `x = a+X`, `p = a+P` differ from it; `q s (X,P)` are the chances (they may depend on `s`: that is the link).
B compares the two halves twice: first the x's (true), then the p's. The second note is the true one times a change whose mean `g`
depends on the four digits `x1 p1 x2 p2` in any way (and on fresh chance), but on nothing else.
-/
open Finset
noncomputable section
namespace OnlyDigits
def sg (b : Bool) : ℝ := if b then -1 else 1
abbrev U := Bool × Bool × Bool
def pr (q : Bool × Bool → ℝ) (u : U) : ℝ := q u.2 / 2
def dx (u : U) : Bool := xor u.1 u.2.1
def dp (u : U) : Bool := xor u.1 u.2.2
/-- Bell's value -/
def S (q : Bool → Bool × Bool → ℝ) : ℝ :=
  (∑ u : U, pr (q false) u * (sg u.1 * (sg (dx u) + sg (dp u)))) + ∑ u : U, pr (q true) u * (sg u.1 * (sg (dx u) - sg (dp u)))
/-- second note together with A's two answers -/
def far (q : Bool → Bool × Bool → ℝ) (g : Bool → Bool → Bool → Bool → ℝ) (s t : Bool) : ℝ :=
  ∑ u : U, ∑ v : U, pr (q s) u * pr (q t) v * ((sg u.1 * sg v.1) * (sg (dp u) * sg (dp v)) * g (dx u) (dp u) (dx v) (dp v))
/-- both notes together, seen by B alone -/
def near (q : Bool → Bool × Bool → ℝ) (g : Bool → Bool → Bool → Bool → ℝ) (s t : Bool) : ℝ :=
  ∑ u : U, ∑ v : U, pr (q s) u * pr (q t) v * ((sg (dx u) * sg (dx v)) * (sg (dp u) * sg (dp v)) * g (dx u) (dp u) (dx v) (dp v))

/-- algebra: a form that vanishes on two independent vectors is zero -/
theorem form_zero (a b c d m n k l : ℝ) (det : a * d - b * c ≠ 0)
    (h1 : a * a * m + a * b * n + b * a * k + b * b * l = 0) (h2 : a * c * m + a * d * n + b * c * k + b * d * l = 0)
    (h3 : c * a * m + c * b * n + d * a * k + d * b * l = 0) (h4 : c * c * m + c * d * n + d * c * k + d * d * l = 0) :
    m = 0 ∧ n = 0 ∧ k = 0 ∧ l = 0 := by
  have hd : (a * d - b * c) ^ 2 ≠ 0 := pow_ne_zero 2 det
  refine ⟨?_, ?_, ?_, ?_⟩ <;> apply (mul_eq_zero.mp _).resolve_left hd
  · linear_combination d * d * h1 - d * b * h2 - b * d * h3 + b * b * h4
  · linear_combination -(d * c) * h1 + d * a * h2 + b * c * h3 - b * a * h4
  · linear_combination -(c * d) * h1 + c * b * h2 + a * d * h3 - a * b * h4
  · linear_combination c * c * h1 - c * a * h2 - a * c * h3 + a * a * h4

/-- the mean change, averaged over A's even answers: it can depend only on whether each half has equal digits -/
def K (g : Bool → Bool → Bool → Bool → ℝ) (w v : Bool) : ℝ :=
  (g false w false v + g false w true (!v) + g true (!w) false v + g true (!w) true (!v)) / 4

theorem avg (g : Bool → Bool → Bool → Bool → ℝ) (X P Y Q : Bool) :
    ∑ a : Bool, ∑ b : Bool, g (xor a X) (xor a P) (xor b Y) (xor b Q) = 4 * K g (xor X P) (xor Y Q) := by
  cases X <;> cases P <;> cases Y <;> cases Q <;> simp [K, Fintype.sum_bool] <;> ring

theorem sgm (a b : Bool) : sg (xor a b) = sg a * sg b := by cases a <;> cases b <;> simp [sg]
theorem sgs (a : Bool) : sg a * sg a = 1 := by cases a <;> simp [sg]

theorem resum (F : U → U → ℝ) : ∑ u : U, ∑ v : U, F u v =
    ∑ m : Bool × Bool, ∑ n : Bool × Bool, ∑ a : Bool, ∑ b : Bool, F (a, m) (b, n) := by
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  symm; rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]; exact (Fintype.sum_prod_type (fun v : U => F (a, m) v)).symm

/-- both sums with A's answers averaged away -/
theorem reduce (q : Bool → Bool × Bool → ℝ) (g : Bool → Bool → Bool → Bool → ℝ) (c : Bool → Bool → Bool → Bool → ℝ)
    (s t : Bool) (T : U → U → ℝ) (hT : ∀ u v, T u v = c u.2.1 u.2.2 v.2.1 v.2.2 * g (dx u) (dp u) (dx v) (dp v)) :
    ∑ u : U, ∑ v : U, pr (q s) u * pr (q t) v * T u v =
      ∑ m : Bool × Bool, ∑ n : Bool × Bool, q s m * q t n * (c m.1 m.2 n.1 n.2 * K g (xor m.1 m.2) (xor n.1 n.2)) := by
  have h : ∀ m n : Bool × Bool, q s m * q t n * (c m.1 m.2 n.1 n.2 * K g (xor m.1 m.2) (xor n.1 n.2)) =
      ∑ a : Bool, ∑ b : Bool, pr (q s) (a, m) * pr (q t) (b, n) * T (a, m) (b, n) := by
    intro m n
    have e := avg g m.1 m.2 n.1 n.2
    have : K g (xor m.1 m.2) (xor n.1 n.2) = (∑ a : Bool, ∑ b : Bool, g (xor a m.1) (xor a m.2) (xor b n.1) (xor b n.2)) / 4 := by
      rw [e]; ring
    rw [this]; simp only [hT, pr, dx, dp, Fintype.sum_bool]; ring
  rw [resum]; exact Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => (h m n).symm

theorem far_eq (q g s t) : far q g s t =
    ∑ m : Bool × Bool, ∑ n : Bool × Bool, q s m * q t n * (sg m.2 * sg n.2 * K g (xor m.1 m.2) (xor n.1 n.2)) := by
  unfold far
  refine reduce q g (fun _ P _ Q => sg P * sg Q) s t _ fun u v => ?_
  simp only [dp, sgm]; linear_combination (sg u.2.2 * sg v.2.2 * g (dx u) (xor u.1 u.2.2) (dx v) (xor v.1 v.2.2)) * (sgs u.1 * (sg v.1 * sg v.1) + sgs v.1)
theorem near_eq (q g s t) : near q g s t =
    ∑ m : Bool × Bool, ∑ n : Bool × Bool, q s m * q t n * (sg (xor m.1 m.2) * sg (xor n.1 n.2) * K g (xor m.1 m.2) (xor n.1 n.2)) := by
  unfold near
  refine reduce q g (fun X P Y Q => sg (xor X P) * sg (xor Y Q)) s t _ fun u v => ?_
  simp only [dx, dp, sgm]
  linear_combination (sg u.2.1 * sg u.2.2 * sg v.2.1 * sg v.2.2 * g (xor u.1 u.2.1) (xor u.1 u.2.2) (xor v.1 v.2.1) (xor v.1 v.2.2)) * (sgs u.1 * (sg v.1 * sg v.1) + sgs v.1)

theorem K_one : K (fun _ _ _ _ => 1) = fun _ _ => 1 := by funext w v; simp [K]; norm_num
theorem sum4 (f : Bool × Bool → ℝ) : ∑ m, f m = f (true, true) + f (true, false) + (f (false, true) + f (false, false)) := by
  rw [Fintype.sum_prod_type]; simp only [Fintype.sum_bool]
theorem sgt : sg true = -1 := rfl
theorem sgf : sg false = 1 := rfl
end OnlyDigits
namespace Cause
open OnlyDigits
/-! The eight cases. `z = u0+v1-1`, `t` = change of the chance of equal digits, `p = u0-u1`, `q = v1-v0`, `s = √2`. -/
section cases
variable {s z t p q : ℝ} (hs : s * s = 2) (s1 : 1.414 < s) (s2 : s < 1.415) (zt : z ≤ t) (t0 : -1 ≤ t) (t1 : t ≤ 1) (pz : z ≤ p) (qz : z ≤ q) (pq : z + t ≤ p + q)
  (a1 : |p| + |q| ≤ 2) (a2 : |q| ≤ 2 - |t|) (a3 : |p| ≤ 2 - |t|)
include hs s1 s2 zt
theorem c1 : 0 ≤ s / 2 - 2 * z + s * t ^ 2 := by
  have : s / 2 - 2 * t + s * t ^ 2 = s / 2 * (s * t - 1) ^ 2 + (2 - s * s) * (s * t ^ 2 / 2 - t) := by ring
  rw [hs] at this; nlinarith [mul_nonneg (by linarith : 0 ≤ s / 2) (sq_nonneg (s * t - 1))]
include pz
theorem c2 : 0 ≤ s / 2 - 2 * z + p ^ 2 + s / 2 * t ^ 2 := by
  rcases le_total z 0 with h | h
  · nlinarith [sq_nonneg p, mul_nonneg (by linarith : 0 ≤ s / 2) (sq_nonneg t)]
  · have : z ^ 2 ≤ p ^ 2 := by nlinarith
    have : z ^ 2 ≤ t ^ 2 := by nlinarith
    nlinarith [sq_nonneg (17 * z - 10)]
include qz a1
theorem c4 : 0 ≤ s / 2 - 2 * z + 2 * p * q := by
  rcases le_total z 0 with h | h
  · rcases abs_cases p with ⟨e, g⟩ | ⟨e, g⟩ <;> rcases abs_cases q with ⟨e', g'⟩ | ⟨e', g'⟩ <;> rw [e, e'] at a1
    · nlinarith [mul_nonneg g g']
    · nlinarith [sq_nonneg (2 * q + 1), mul_nonneg g (by linarith : 0 ≤ -q)]
    · nlinarith [sq_nonneg (2 * p + 1), mul_nonneg g' (by linarith : 0 ≤ -p)]
    · nlinarith [mul_pos (by linarith : 0 < -p) (by linarith : 0 < -q)]
  · nlinarith [mul_le_mul pz qz h (h.trans pz), sq_nonneg (2 * z - 1)]
theorem c5 : 0 ≤ s / 2 - 2 * z + p ^ 2 + q ^ 2 := by
  rcases le_total z 0 with h | h
  · nlinarith [sq_nonneg p, sq_nonneg q]
  · nlinarith [mul_le_mul pz pz h (h.trans pz), mul_le_mul qz qz h (h.trans qz), sq_nonneg (2 * z - 1)]
include pq t0 t1 a2
theorem c6 : 0 ≤ s / 2 - 2 * z + p ^ 2 + 2 * p * q - s / 2 * t ^ 2 := by
  have key : ∀ r w : ℝ, 0 ≤ r → r ≤ 1 → 0 ≤ w → w ≤ 1 - r → 0 ≤ s / 2 * (r * (2 - r)) - 2 * w * r + w ^ 2 := by
    intro r w r0 r1 w0 h
    nlinarith [mul_nonneg r0 w0, mul_nonneg r0 (by linarith : 0 ≤ 1 - r), mul_nonneg r0 (by linarith : (0:ℝ) ≤ 1 - r - w), sq_nonneg w,
        mul_nonneg (mul_nonneg r0 (by linarith : (0:ℝ) ≤ 2 - r)) (by linarith : 0 ≤ s - 1.414)]
  rcases le_total z 0 with h | h
  · rcases le_total 0 p with g | g
    · rcases le_total 0 q with g' | g'
      · nlinarith [mul_nonneg g g', sq_nonneg p, mul_nonneg (by linarith : 0 ≤ s / 2) (by nlinarith : 0 ≤ 1 - t ^ 2)]
      · have q2 : -q ≤ 2 := by linarith [neg_abs_le q, abs_nonneg p]
        nlinarith [sq_nonneg (p + q), mul_nonneg (by linarith : 0 ≤ -q) (by linarith : 0 ≤ 2 + q), mul_nonneg (by linarith : 0 ≤ s / 2) (by nlinarith : 0 ≤ 1 - t ^ 2)]
    · have T : 0 ≤ 1 - t ^ 2 := by nlinarith
      rcases le_total q 1 with g' | g'
      · nlinarith [mul_nonneg (by linarith : 0 ≤ -p) (by linarith : 0 ≤ 1 - q), mul_nonneg (by linarith : 0 ≤ s / 2) T, sq_nonneg p]
      · rw [abs_of_nonpos g, abs_of_nonneg (by linarith : 0 ≤ q)] at a1
        rw [abs_of_nonneg (by linarith : 0 ≤ q)] at a2
        have k := key (q - 1) (-p) (by linarith) (by linarith [abs_nonneg t]) (by linarith) (by linarith)
        have : (q - 1) * (2 - (q - 1)) ≤ 1 - t ^ 2 := by nlinarith [sq_abs t, abs_nonneg t]
        nlinarith [mul_le_mul_of_nonneg_left this (by linarith : 0 ≤ s / 2)]
  · have t2 : 0 ≤ t := h.trans zt
    have low : z ^ 2 + 2 * z * t ≤ p ^ 2 + 2 * p * q := by
      rcases le_total t q with g | g
      · nlinarith [mul_le_mul pz pz h (h.trans pz), mul_le_mul pz g t2 (h.trans pz)]
      · nlinarith [mul_le_mul pq pq (by linarith) (by linarith : 0 ≤ p + q), mul_self_le_mul_self (h.trans qz) g]
    have := key (1 - t) z (by linarith) (by linarith) h (by linarith)
    nlinarith
theorem c8 : 0 ≤ s / 2 - 2 * z + (p + q) ^ 2 - s * t ^ 2 := by
  rcases le_total 0 (z + t) with h | h
  · have : (z + t) ^ 2 ≤ (p + q) ^ 2 := by nlinarith
    have t2 : 0 ≤ t := by linarith
    rcases le_total t (1/2) with g | g
    · nlinarith [mul_nonneg (by linarith : 0 ≤ t - z) (by linarith : 0 ≤ 2 - z - 3 * t), sq_nonneg (4 * t - 2), mul_nonneg t2 (by linarith : 0 ≤ 1 / 2 - t)]
    · nlinarith [sq_nonneg (z + t - 1), mul_nonneg (by linarith : 0 ≤ t - 1 / 2) (by linarith : 0 ≤ 1 - t)]
  · have : t ≤ -z := by linarith
    have : |t| ≤ -z := abs_le.2 ⟨by linarith, this⟩
    nlinarith [sq_abs t, abs_nonneg t, abs_le.2 ⟨t0, t1⟩, sq_nonneg (p + q), mul_nonneg (abs_nonneg t) (by linarith [abs_le.2 ⟨t0, t1⟩] : 0 ≤ 1 - |t|)]
end cases

theorem ends (f g : ℝ) (h : 0 ≤ f + g) (h' : 0 ≤ f - g) (x : ℝ) (hx : |x| ≤ 1) : 0 ≤ f + g * x := by
  have := abs_le.1 hx
  nlinarith [mul_nonneg h (by linarith : 0 ≤ 1 + x), mul_nonneg h' (by linarith : 0 ≤ 1 - x)]
/-- a claim linear in each of three changes holds if it holds at the eight corners -/
theorem corners (a T P Q R : ℝ) (h1 : 0 ≤ a + 4 * T) (h2 : 0 ≤ a + 2 * T + 2 * P) (h3 : 0 ≤ a + 2 * T + 2 * Q) (h4 : 0 ≤ a + 2 * R)
    (h5 : 0 ≤ a + 2 * P + 2 * Q) (h6 : 0 ≤ a - 2 * T + 2 * P + 2 * R) (h7 : 0 ≤ a - 2 * T + 2 * Q + 2 * R) (h8 : 0 ≤ a - 4 * T + 2 * P + 2 * Q + 2 * R)
    (x y w : ℝ) (hx : |x| ≤ 1) (hy : |y| ≤ 1) (hw : |w| ≤ 1) :
    0 ≤ a + T * (x + 2 * y + w) + P * (1 - x) + R * (1 - y) + Q * (1 - w) := by
  have pp := ends (a + 3 * T + Q) (T - Q) (by linarith) (by linarith) w hw
  have pm := ends (a - T + 2 * R + Q) (T - Q) (by linarith) (by linarith) w hw
  have mp := ends (a + T + 2 * P + Q) (T - Q) (by linarith) (by linarith) w hw
  have mm := ends (a - 3 * T + 2 * P + 2 * R + Q) (T - Q) (by linarith) (by linarith) w hw
  have p := ends (a + T + T * w + R + Q * (1 - w)) (2 * T - R) (by linarith) (by linarith) y hy
  have m := ends (a - T + 2 * P + T * w + R + Q * (1 - w)) (2 * T - R) (by linarith) (by linarith) y hy
  have := ends (a + T * (2 * y + w) + P + R * (1 - y) + Q * (1 - w)) (T - P) (by linarith) (by linarith) x hx
  linarith

/-- **The certificate.** `u v e` : right minus wrong for halves with equal / unequal digits and chance of equal digits, for A's questions 0 and 1. `m n k l`: any change. -/
theorem cert (s : ℝ) (hs : s * s = 2) (s1 : 1.414 < s) (s2 : s < 1.415) (u0 v0 e0 u1 v1 e1 m n k l : ℝ)
    (hu0 : |u0| ≤ e0) (hv0 : |v0| ≤ 1 - e0) (hu1 : |u1| ≤ e1) (hv1 : |v1| ≤ 1 - e1)
    (hm : |m| ≤ 1) (hn : |n| ≤ 1) (hk : |k| ≤ 1) (hl : |l| ≤ 1) :
    2 * u0 + 2 * v1 ≤ 2 + s / 2 + s / 4 * (e0 - e1) ^ 2 * (m + n + k + l)
      + 1 / 2 * ((u0 - u1) ^ 2 * (1 - m) + (u0 - u1) * (v1 - v0) * (1 - n) + (v1 - v0) * (u0 - u1) * (1 - k) + (v1 - v0) ^ 2 * (1 - l)) := by
  have U0 := abs_le.1 hu0; have V0 := abs_le.1 hv0; have U1 := abs_le.1 hu1; have V1 := abs_le.1 hv1
  have M := abs_le.1 hm; have N := abs_le.1 hn; have Kk := abs_le.1 hk; have L := abs_le.1 hl
  set z := u0 + v1 - 1 with hz
  set t := e0 - e1 with ht
  set p := u0 - u1 with hp
  set q := v1 - v0 with hq
  have zt : z ≤ t := by linarith
  have pz : z ≤ p := by linarith
  have qz : z ≤ q := by linarith
  have pq : z + t ≤ p + q := by linarith
  have pa : |p| ≤ e0 + e1 := abs_le.2 ⟨by linarith, by linarith⟩
  have qa : |q| ≤ 2 - e0 - e1 := abs_le.2 ⟨by linarith, by linarith⟩
  have ta : |t| ≤ e0 + e1 := abs_le.2 ⟨by linarith, by linarith⟩
  have tb : |t| ≤ 2 - e0 - e1 := abs_le.2 ⟨by linarith, by linarith⟩
  have t0 : -1 ≤ t := by linarith
  have t1 : t ≤ 1 := by linarith
  have a1 : |p| + |q| ≤ 2 := by linarith
  have a2 : |q| ≤ 2 - |t| := by linarith
  have a3 : |p| ≤ 2 - |t| := by linarith
  have h1 := c1 hs s1 s2 zt
  have h2 := c2 hs s1 s2 zt pz
  have h3 := c2 hs s1 s2 zt qz
  have h4 := c4 hs s1 s2 zt pz qz a1
  have h5 := c5 hs s1 s2 zt pz qz a1
  have h6 := c6 hs s1 s2 zt t0 t1 pz qz pq a1 a2
  have h7 := c6 (p := q) (q := p) hs s1 s2 zt t0 t1 qz pz (by linarith) (by linarith) a3
  have h8 := c8 hs s1 s2 zt t0 t1 pz qz pq a1 a2
  have := corners (s / 2 - 2 * z) (s / 4 * t ^ 2) (1 / 2 * p ^ 2) (1 / 2 * q ^ 2) (p * q)
    (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
    m ((n + k) / 2) l hm (abs_le.2 ⟨by linarith, by linarith⟩) hl
  have hzz : 2 * u0 + 2 * v1 = 2 * z + 2 := by rw [hz]; ring
  rw [hzz]; linarith

variable {Λ : Type*} [Fintype Λ]
theorem K_abs (g : Bool → Bool → Bool → Bool → ℝ) (hg : ∀ a b c d, |g a b c d| ≤ 1) (w v : Bool) : |K g w v| ≤ 1 := by
  unfold K
  have h1 := abs_le.1 (hg false w false v); have h2 := abs_le.1 (hg false w true (!v))
  have h3 := abs_le.1 (hg true (!w) false v); have h4 := abs_le.1 (hg true (!w) true (!v))
  exact abs_le.2 ⟨by linarith, by linarith⟩

/-- **Common cause.** Pairs alike and independent once the hidden cause `l` is given; `l` knows nothing of A's questions; the change `g l`
depends on the compared digits and on `l`. If the second note keeps its relation to the far side (`compatible`) and the two notes don't signal
(`silent`), both on average over `l`, then `S ≤ 2 + 1/√2 = 2.7071`. -/
theorem common_cause (μ : Λ → ℝ) (m0 : ∀ l, 0 ≤ μ l) (m1 : ∑ l, μ l = 1) (q : Λ → Bool → Bool × Bool → ℝ) (q0 : ∀ l s w, 0 ≤ q l s w)
    (q1 : ∀ l s, ∑ w, q l s w = 1) (g : Λ → Bool → Bool → Bool → Bool → ℝ) (hg : ∀ l a b c d, |g l a b c d| ≤ 1)
    (compatible : ∀ s t, ∑ l, μ l * far (q l) (g l) s t = ∑ l, μ l * far (q l) (fun _ _ _ _ => 1) s t)
    (silent : ∀ s t s' t', ∑ l, μ l * near (q l) (g l) s t = ∑ l, μ l * near (q l) (g l) s' t') :
    ∑ l, μ l * S (q l) ≤ 2 + √2 / 2 := by
  have hs : √2 * √2 = (2:ℝ) := Real.mul_self_sqrt (by norm_num)
  have s1 : (1.414:ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √2 < (1.415:ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have pt : ∀ l, S (q l) ≤ 2 + √2 / 2
      + √2 / 4 * (near (q l) (g l) false false - near (q l) (g l) false true - near (q l) (g l) true false + near (q l) (g l) true true)
      + 1 / 2 * ((far (q l) (fun _ _ _ _ => 1) false false - far (q l) (g l) false false) - (far (q l) (fun _ _ _ _ => 1) false true - far (q l) (g l) false true)
        - (far (q l) (fun _ _ _ _ => 1) true false - far (q l) (g l) true false) + (far (q l) (fun _ _ _ _ => 1) true true - far (q l) (g l) true true)) := by
    intro l
    have hS : S (q l) = 2 * (q l false (false, false) - q l false (true, true)) + 2 * (q l true (false, true) - q l true (true, false)) := by
      simp [S, pr, sg, dx, dp, Fintype.sum_prod_type]; ring
    have n0 := q1 l false; have n1 := q1 l true
    simp only [sum4] at n0 n1
    have p := q0 l
    have a1 := p false (false, false); have a2 := p false (false, true); have a3 := p false (true, false); have a4 := p false (true, true)
    have b1 := p true (false, false); have b2 := p true (false, true); have b3 := p true (true, false); have b4 := p true (true, true)
    have c := cert (√2) hs s1 s2 (q l false (false, false) - q l false (true, true)) (q l false (false, true) - q l false (true, false)) (q l false (false, false) + q l false (true, true))
      (q l true (false, false) - q l true (true, true)) (q l true (false, true) - q l true (true, false)) (q l true (false, false) + q l true (true, true))
      (K (g l) false false) (K (g l) false true) (K (g l) true false) (K (g l) true true)
      (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
      (K_abs _ (hg l) _ _) (K_abs _ (hg l) _ _) (K_abs _ (hg l) _ _) (K_abs _ (hg l) _ _)
    rw [hS]; refine c.trans (le_of_eq ?_)
    simp only [far_eq, near_eq, K_one, sum4, sgt, sgf, Bool.xor_self, Bool.xor_true, Bool.xor_false, Bool.not_true, Bool.not_false]
    have o0 : q l false (false, true) + q l false (true, false) = 1 - (q l false (false, false) + q l false (true, true)) := by linarith
    have o1 : q l true (false, true) + q l true (true, false) = 1 - (q l true (false, false) + q l true (true, true)) := by linarith
    generalize K (g l) false false = m; generalize K (g l) false true = n; generalize K (g l) true false = k; generalize K (g l) true true = r
    generalize q l false (false, false) = A at *; generalize q l false (false, true) = B at *; generalize q l false (true, false) = C at *; generalize q l false (true, true) = D at *
    generalize q l true (false, false) = A' at *; generalize q l true (false, true) = B' at *; generalize q l true (true, false) = C' at *; generalize q l true (true, true) = D' at *
    obtain rfl : D = 1 - A - B - C := by linarith
    obtain rfl : D' = 1 - A' - B' - C' := by linarith
    ring
  have tot := sum_le_sum fun l (_ : l ∈ univ) => mul_le_mul_of_nonneg_left (pt l) (m0 l)
  refine tot.trans (le_of_eq ?_)
  have A1 := silent false false false true; have A2 := silent true true true false
  have B1 := compatible false false; have B2 := compatible false true; have B3 := compatible true false; have B4 := compatible true true
  have e : ∑ l, μ l * (2 + √2 / 2) = 2 + √2 / 2 := by rw [← sum_mul, m1, one_mul]
  rw [← sub_eq_zero]
  have : (∑ l, μ l * (2 + √2 / 2
      + √2 / 4 * (near (q l) (g l) false false - near (q l) (g l) false true - near (q l) (g l) true false + near (q l) (g l) true true)
      + 1 / 2 * ((far (q l) (fun _ _ _ _ => 1) false false - far (q l) (g l) false false) - (far (q l) (fun _ _ _ _ => 1) false true - far (q l) (g l) false true)
        - (far (q l) (fun _ _ _ _ => 1) true false - far (q l) (g l) true false) + (far (q l) (fun _ _ _ _ => 1) true true - far (q l) (g l) true true))))
      = ∑ l, μ l * (2 + √2 / 2) + √2 / 4 * (∑ l, μ l * near (q l) (g l) false false - ∑ l, μ l * near (q l) (g l) false true - ∑ l, μ l * near (q l) (g l) true false + ∑ l, μ l * near (q l) (g l) true true)
        + 1 / 2 * ((∑ l, μ l * far (q l) (fun _ _ _ _ => 1) false false - ∑ l, μ l * far (q l) (g l) false false) - (∑ l, μ l * far (q l) (fun _ _ _ _ => 1) false true - ∑ l, μ l * far (q l) (g l) false true)
        - (∑ l, μ l * far (q l) (fun _ _ _ _ => 1) true false - ∑ l, μ l * far (q l) (g l) true false) + (∑ l, μ l * far (q l) (fun _ _ _ _ => 1) true true - ∑ l, μ l * far (q l) (g l) true true)) := by
    simp only [← sum_sub_distrib, ← sum_add_distrib, mul_sum]
    exact sum_congr rfl fun l _ => by ring
  rw [this, e, B1, B2, B3, B4, A1, ← A2]; ring
/-- that is below the quantum value -/
theorem below : 2 + √2 / 2 < 2 * √2 := by
  have s1 : (1.414:ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  linarith
end Cause
#print axioms Cause.cert
#print axioms Cause.common_cause
#print axioms Cause.below
