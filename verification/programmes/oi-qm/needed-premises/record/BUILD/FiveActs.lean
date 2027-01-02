import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Three halves, five acts: XX23, XP13, X3, PP12 (notes n1..n4), then P2 or XX12, freely chosen (note b).
A asks x+p on all three pairs; `M l`, `N l`: means of a1*a3 and of a1*a2*a3 given the whole start `l` of everything that reaches B's notes. -/
open Finset
namespace FiveActs
def sg (b : Bool) : ℝ := if b then -1 else 1

/-- **Core with signs.** `q` = what fits a1a3, `r` = what fits a1a2a3. The four demands contradict each other,
because n2 n3 n4 was noted before the choice. `u`: note of P2. `v`: note of XX12. -/
theorem signs : ¬ ∃ n1 n2 n3 n4 u v q r : Bool,
    xor n3 (xor n4 u) = q ∧ xor n2 u = r ∧ xor n1 v = q ∧ xor n1 (xor n2 (xor n3 (xor n4 v))) = !r := by decide

theorem pair (M N m w c d : ℝ) (hM : |M| ≤ m) (hN : |N| ≤ m) (hc : |c| ≤ w) (hd : |d| ≤ w) :
    c * (M + N) + d * (M - N) ≤ 2 * (w * m) := by
  have m0 : 0 ≤ m := (abs_nonneg _).trans hM
  have e1 : (c + d) * M ≤ |c + d| * m := (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left hM (abs_nonneg _))
  have e2 : (c - d) * N ≤ |c - d| * m := (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left hN (abs_nonneg _))
  have e3 : |c + d| + |c - d| ≤ 2 * w := by
    have := abs_le.1 hc; have := abs_le.1 hd
    rcases abs_cases (c + d) with h | h <;> rcases abs_cases (c - d) with g | g <;> linarith
  nlinarith [mul_le_mul_of_nonneg_right e3 m0]

abbrev Four := Bool × Bool × Bool × Bool

/-- **Main inequality.** Any start `l`, any memory, any chance, any links between the halves. `w l n`: chance of the first four notes.
`A`, `B`: chances together with the fifth note, after P2 and after XX12. No independence and no digits are assumed. -/
theorem five {L : Type*} [Fintype L] (μ M N : L → ℝ) (μ0 : ∀ l, 0 ≤ μ l) (w : L → Four → ℝ) (w1 : ∀ l, ∑ n, w l n = 1)
    (A B : L → Four → Bool → ℝ) (A0 : ∀ l n b, 0 ≤ A l n b) (B0 : ∀ l n b, 0 ≤ B l n b)
    (hA : ∀ l n, A l n false + A l n true = w l n) (hB : ∀ l n, B l n false + B l n true = w l n) :
    ∑ l, μ l * ∑ n : Four, ∑ b, (A l n b * (sg n.2.2.1 * sg n.2.2.2 * sg b * M l + sg n.2.1 * sg b * N l)
      + B l n b * (sg n.1 * sg b * M l - sg n.1 * sg n.2.1 * sg n.2.2.1 * sg n.2.2.2 * sg b * N l))
    ≤ 2 * ∑ l, μ l * max |M l| |N l| := by
  rw [mul_sum]
  refine sum_le_sum fun l _ => ?_
  have key : ∑ n : Four, ∑ b, (A l n b * (sg n.2.2.1 * sg n.2.2.2 * sg b * M l + sg n.2.1 * sg b * N l)
      + B l n b * (sg n.1 * sg b * M l - sg n.1 * sg n.2.1 * sg n.2.2.1 * sg n.2.2.2 * sg b * N l))
      ≤ ∑ n : Four, 2 * (w l n * max |M l| |N l|) := by
    refine sum_le_sum fun n _ => ?_
    obtain ⟨n1, n2, n3, n4⟩ := n
    set n : Four := (n1, n2, n3, n4)
    have a := A0 l n false; have a' := A0 l n true; have b := B0 l n false; have b' := B0 l n true
    have ha := hA l n; have hb := hB l n
    have c1 : |A l n false - A l n true| ≤ w l n := abs_le.2 ⟨by linarith, by linarith⟩
    have c1' : |A l n true - A l n false| ≤ w l n := abs_le.2 ⟨by linarith, by linarith⟩
    have d1 : |B l n false - B l n true| ≤ w l n := abs_le.2 ⟨by linarith, by linarith⟩
    have d1' : |B l n true - B l n false| ≤ w l n := abs_le.2 ⟨by linarith, by linarith⟩
    have hM := le_max_left |M l| |N l|; have hN := le_max_right |M l| |N l|
    have hN' : |-N l| ≤ max |M l| |N l| := by rw [abs_neg]; exact hN
    have p1 := pair _ _ _ _ _ _ hM hN c1 d1; have p2 := pair _ _ _ _ _ _ hM hN c1 d1'
    have p3 := pair _ _ _ _ _ _ hM hN c1' d1; have p4 := pair _ _ _ _ _ _ hM hN c1' d1'
    have p5 := pair _ _ _ _ _ _ hM hN' c1 d1; have p6 := pair _ _ _ _ _ _ hM hN' c1 d1'
    have p7 := pair _ _ _ _ _ _ hM hN' c1' d1; have p8 := pair _ _ _ _ _ _ hM hN' c1' d1'
    cases n1 <;> cases n2 <;> cases n3 <;> cases n4 <;> simp only [Fintype.sum_bool, sg, if_true, if_false, Bool.false_eq_true, n] at * <;> linarith
  calc _ ≤ μ l * ∑ n : Four, 2 * (w l n * max |M l| |N l|) := mul_le_mul_of_nonneg_left key (μ0 l)
    _ = _ := by rw [← mul_sum, ← sum_mul, w1]; ring

/-- independent halves: the right side is at most 2 * D1 * D3, `D` = how well the start of a half tells A's answer -/
theorem split {K : Type*} [Fintype K] (h1 h2 h3 m1 m2 m3 : K → ℝ) (p1 : ∀ k, 0 ≤ h1 k) (p2 : ∀ k, 0 ≤ h2 k) (p3 : ∀ k, 0 ≤ h3 k)
    (one : ∑ k, h2 k = 1) (b : ∀ k, |m2 k| ≤ 1) :
    ∑ l : K × K × K, h1 l.1 * h2 l.2.1 * h3 l.2.2 * max |m1 l.1 * m3 l.2.2| |m1 l.1 * m2 l.2.1 * m3 l.2.2|
      ≤ (∑ k, h1 k * |m1 k|) * ∑ k, h3 k * |m3 k| := by
  calc _ ≤ ∑ l : K × K × K, (h1 l.1 * |m1 l.1|) * (h2 l.2.1 * (h3 l.2.2 * |m3 l.2.2|)) := by
        refine sum_le_sum fun l _ => ?_
        have e : max |m1 l.1 * m3 l.2.2| |m1 l.1 * m2 l.2.1 * m3 l.2.2| ≤ |m1 l.1| * |m3 l.2.2| := by
          refine max_le (by rw [abs_mul]) ?_
          rw [abs_mul, abs_mul]
          exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (abs_nonneg _) (b _)) (abs_nonneg _)
        have := mul_le_mul_of_nonneg_left e (mul_nonneg (mul_nonneg (p1 l.1) (p2 l.2.1)) (p3 l.2.2))
        linarith
    _ = _ := by
        simp only [Fintype.sum_prod_type, ← mul_sum]
        rw [← sum_mul, ← sum_mul, one, one_mul]

/-- **With the quantum means** 1/2, √2/4, 1/2, -√2/4 the start must tell the product of A's answers with mean at least (2+√2)/4 = 0.854. -/
theorem start_must_tell (S T a b c d : ℝ) (h : a + b + c - d ≤ 2 * S) (ST : S ≤ T)
    (ha : a = 1 / 2) (hb : b = √2 / 4) (hc : c = 1 / 2) (hd : d = -(√2 / 4)) : (2 + √2) / 4 ≤ T := by
  subst ha hb hc hd; linarith

/-- the start with only x and p (A's question fixed): equal with chance √2/4 each, unequal (2-√2)/4 each; equal digits tell A's answer, unequal ones nothing -/
noncomputable def dig (k : Bool × Bool) : ℝ := if k.1 = k.2 then √2 / 4 else (2 - √2) / 4
noncomputable def tells (k : Bool × Bool) : ℝ := if k.1 = k.2 then sg k.1 else 0
theorem digits_tell : (∑ k, dig k = 1) ∧ ∑ k, dig k * |tells k| = √2 / 2 := by
  constructor <;> simp [Fintype.sum_prod_type, dig, tells, sg] <;> ring
/-- **So these start digits are impossible:** D1 * D3 = 1/2 < (2+√2)/4 -/
theorem only_digits_fail : ¬ (2 + √2) / 4 ≤ (∑ k, dig k * |tells k|) * ∑ k, dig k * |tells k| := by
  rw [digits_tell.2]
  have h := Real.mul_self_sqrt (show (0:ℝ) ≤ 2 by norm_num); have := Real.sqrt_nonneg 2
  intro q; nlinarith
end FiveActs
#print axioms FiveActs.signs
#print axioms FiveActs.five
#print axioms FiveActs.split
#print axioms FiveActs.start_must_tell
#print axioms FiveActs.digits_tell
#print axioms FiveActs.only_digits_fail
