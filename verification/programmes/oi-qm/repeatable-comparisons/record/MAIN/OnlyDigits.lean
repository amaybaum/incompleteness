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

theorem flat (al be ga de : ℝ) (det : al * de - be * ga = 0) (u1 : 0 ≤ (1 - al) - be) (u2 : 0 ≤ (1 - al) + be)
    (v1 : 0 ≤ (1 - de) - ga) (v2 : 0 ≤ (1 - de) + ga) : al + de ≤ 1 := by
  have h := add_nonneg (mul_nonneg u1 v2) (mul_nonneg u2 v1)
  have e : ((1 - al) - be) * ((1 - de) + ga) + ((1 - al) + be) * ((1 - de) - ga) = 2 * (1 - al - de) + 2 * (al * de - be * ga) := by ring
  rw [e, det] at h; linarith

/-- the statement in bare numbers: `A B C D` chances of (right,right), (right,wrong), (wrong,right), (wrong,wrong) for question 0, primed for 1 -/
theorem core (A B C D A' B' C' D' m n k l : ℝ) (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hA' : 0 ≤ A') (hB' : 0 ≤ B') (hC' : 0 ≤ C') (hD' : 0 ≤ D') (n0 : A + B + C + D = 1) (n1 : A' + B' + C' + D' = 1)
    (f1 : (A - D) * (A - D) * (m - 1) - (A - D) * (B - C) * (n - 1) - (B - C) * (A - D) * (k - 1) + (B - C) * (B - C) * (l - 1) = 0)
    (f2 : (A - D) * (A' - D') * (m - 1) - (A - D) * (B' - C') * (n - 1) - (B - C) * (A' - D') * (k - 1) + (B - C) * (B' - C') * (l - 1) = 0)
    (f3 : (A' - D') * (A - D) * (m - 1) - (A' - D') * (B - C) * (n - 1) - (B' - C') * (A - D) * (k - 1) + (B' - C') * (B - C) * (l - 1) = 0)
    (f4 : (A' - D') * (A' - D') * (m - 1) - (A' - D') * (B' - C') * (n - 1) - (B' - C') * (A' - D') * (k - 1) + (B' - C') * (B' - C') * (l - 1) = 0)
    (sil : ((A + D) * (A + D) * m - (A + D) * (B + C) * n - (B + C) * (A + D) * k + (B + C) * (B + C) * l)
      + ((A' + D') * (A' + D') * m - (A' + D') * (B' + C') * n - (B' + C') * (A' + D') * k + (B' + C') * (B' + C') * l)
      - ((A + D) * (A' + D') * m - (A + D) * (B' + C') * n - (B + C) * (A' + D') * k + (B + C) * (B' + C') * l)
      - ((A' + D') * (A + D) * m - (A' + D') * (B + C) * n - (B' + C') * (A + D) * k + (B' + C') * (B + C) * l) = 0) :
    2 * (A - D) + 2 * (B' - C') ≤ 2 := by
  by_cases det : (A - D) * (B' - C') - (B - C) * (A' - D') = 0
  · linarith [flat _ _ _ _ det (by linarith) (by linarith) (by linarith) (by linarith)]
  · obtain ⟨h1, h2, h3, h4⟩ := form_zero (A - D) (B - C) (A' - D') (B' - C') (m - 1) (-(n - 1)) (-(k - 1)) (l - 1) det
      (by linear_combination f1) (by linear_combination f2) (by linear_combination f3) (by linear_combination f4)
    obtain rfl : m = 1 := by linarith
    obtain rfl : n = 1 := by linarith
    obtain rfl : k = 1 := by linarith
    obtain rfl : l = 1 := by linarith
    have e : ((A + D - B - C) - (A' + D' - B' - C')) ^ 2 = 0 := by linear_combination sil
    have := pow_eq_zero_iff (two_ne_zero) |>.mp e
    linarith

theorem sum4 (f : Bool × Bool → ℝ) : ∑ m, f m = f (true, true) + f (true, false) + (f (false, true) + f (false, false)) := by
  rw [Fintype.sum_prod_type]; simp only [Fintype.sum_bool]
theorem sgt : sg true = -1 := rfl
theorem sgf : sg false = 1 := rfl

/-- **If the change caused by a comparison depends only on the digits that are compared (and fresh chance), if the second note keeps its
relation to the far side, and if the two notes don't signal, then `S ≤ 2`.** -/
theorem only_digits (q : Bool → Bool × Bool → ℝ) (q0 : ∀ s w, 0 ≤ q s w) (q1 : ∀ s, ∑ w, q s w = 1)
    (g : Bool → Bool → Bool → Bool → ℝ)
    (compatible : ∀ s t, far q g s t = far q (fun _ _ _ _ => 1) s t)
    (silent : ∀ s t s' t', near q g s t = near q g s' t') : S q ≤ 2 := by
  have hS : S q = 2 * (q false (false, false) - q false (true, true)) + 2 * (q true (false, true) - q true (true, false)) := by
    simp [S, pr, sg, dx, dp, Fintype.sum_prod_type]; ring
  have n0 := q1 false; have n1 := q1 true
  have f1 := compatible false false; have f2 := compatible false true; have f3 := compatible true false; have f4 := compatible true true
  have N := silent false false false true
  have N' := silent true true true false
  simp only [far_eq, near_eq, K_one, sum4, sgt, sgf, Bool.xor_self, Bool.xor_true, Bool.xor_false, Bool.not_true, Bool.not_false] at f1 f2 f3 f4 N N' n0 n1
  rw [hS]
  refine core _ (q false (false, true)) (q false (true, false)) _ (q true (false, false)) _ _ (q true (true, true))
    (K g false false) (K g false true) (K g true false) (K g true true)
    (q0 _ _) (q0 _ _) (q0 _ _) (q0 _ _) (q0 _ _) (q0 _ _) (q0 _ _) (q0 _ _) (by linarith) (by linarith) ?_ ?_ ?_ ?_ ?_
  · linear_combination f1
  · linear_combination f2
  · linear_combination f3
  · linear_combination f4
  · linear_combination N + N'
/-- chances with one hidden flag per half: with chance `1-r` both digits fit A's answer, with `r` exactly one is wrong (flag 1) -/
def qr (r : ℝ) (s : Bool) (m : Bool × Bool) : ℝ := if xor m.1 (xor m.2 s) then r / 2 else if m.1 then 0 else 1 - r
/-- the change: reversed exactly if both flags `x+p+s` are 1. It depends on `s` and `t`, so on more than the four digits. -/
def flip (s t : Bool) (x p y z : Bool) : ℝ := if (xor x (xor p s)) && (xor y (xor z t)) then -1 else 1

/-- **Control: one more hidden digit per half is enough,** and reaches the quantum value: compatible, silent, `S = 2√2`. -/
theorem one_flag_suffices : ∃ r : ℝ, 0 ≤ r ∧ r ≤ 1 ∧ (∀ s m, 0 ≤ qr r s m) ∧ (∀ s, ∑ m, qr r s m = 1) ∧ S (qr r) = 2 * √2 ∧
    ∀ s t, far (qr r) (flip s t) s t = far (qr r) (fun _ _ _ _ => 1) s t ∧ near (qr r) (flip s t) s t = 0 := by
  have h2 : √2 * √2 = (2:ℝ) := Real.mul_self_sqrt (by norm_num)
  have h0 : 0 ≤ √2 := Real.sqrt_nonneg 2
  refine ⟨1 - √2 / 2, by nlinarith, by linarith, ?_, ?_, ?_, ?_⟩
  · intro s m; unfold qr; split_ifs <;> nlinarith
  · intro s; cases s <;> simp [sum4, qr] <;> ring
  · simp [S, pr, sg, dx, dp, qr, Fintype.sum_prod_type]; ring
  · intro s t
    rw [far_eq, far_eq, near_eq, K_one]
    cases s <;> cases t <;> simp [sum4, qr, flip, K, sg] <;> constructor <;> first | ring1 | linear_combination (1/2 : ℝ) * h2 | linear_combination (-1/2 : ℝ) * h2 | linear_combination (1/4 : ℝ) * h2 | linear_combination (-1/4 : ℝ) * h2
end OnlyDigits
#print axioms OnlyDigits.one_flag_suffices
#print axioms OnlyDigits.only_digits
