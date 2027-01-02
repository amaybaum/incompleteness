import Mathlib.Analysis.Complex.Norm
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Field
/-! n independent copies of one linked pair.  Near questions X (false), Z (true); far questions: any finite set B.
c a b = mean of near answer × far answer.  The near observer asks, in ONE run, every "string" s (X or Z on each copy, product of the
answers) with an EVEN number of Z.  No sign, angle, ball or vector is assumed. -/
open Finset
namespace Strings
def sg (b : Bool) : ℝ := if b then -1 else 1
@[simp] theorem sgt : sg true = -1 := rfl
@[simp] theorem sgf : sg false = 1 := rfl
def Even' {n : ℕ} (s : Fin n → Bool) : Prop := ∏ i, sg (s i) = 1
variable {B : Type}
/-- One joint question for n copies.  O: what the near record can show; `J b`: law of (record, product of the n far answers) when the far side
asks b i on copy i; `silent`: the law p of the near record is the same for all far questions; `u s o`: the answer to string s in record o;
`sum`: beside the far answers, string s has the mean that independent copies, asked singly, give: the product of the pair means. -/
structure Joint (c : Bool → B → ℝ) (n : ℕ) where
  O : Type
  fin : Fintype O
  p : O → ℝ
  J : (Fin n → B) → O → Bool → ℝ
  nn : ∀ b o w, 0 ≤ J b o w
  silent : ∀ b o, J b o false + J b o true = p o
  one : ∑ o, p o = 1
  u : (Fin n → Bool) → O → Bool
  sum : ∀ s, Even' s → ∀ b, ∑ o, sg (u s o) * (J b o false - J b o true) = ∏ i, c (s i) (b i)

theorem prodsum {n : ℕ} {A : Type} [Fintype A] [DecidableEq A] (f : Fin n → A → ℝ) : ∑ t : Fin n → A, ∏ i, f i (t i) = ∏ i, ∑ a, f i a := by
  rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
theorem prodsumC {n : ℕ} {A : Type} [Fintype A] [DecidableEq A] (f : Fin n → A → ℂ) : ∑ t : Fin n → A, ∏ i, f i (t i) = ∏ i, ∑ a, f i a := by
  rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
/-- the weights act on n copies as an isometry -/
theorem isometry {n : ℕ} (w : Bool → ℝ) (ξ : Bool → Bool → ℝ) (P : Bool → ℝ)
    (orth : ∀ a a', ∑ b, w b * (ξ a b * ξ a' b) = if a = a' then P a else 0) (h : (Fin n → Bool) → ℝ) :
    ∑ t : Fin n → Bool, (∏ i, w (t i)) * (∑ s, h s * ∏ i, ξ (s i) (t i)) ^ 2 = ∑ s, h s ^ 2 * ∏ i, P (s i) := by
  have key : ∀ s s' : Fin n → Bool, ∑ t : Fin n → Bool, (∏ i, w (t i)) * ((∏ i, ξ (s i) (t i)) * ∏ i, ξ (s' i) (t i)) = if s = s' then ∏ i, P (s i) else 0 := by
    intro s s'
    simp_rw [← prod_mul_distrib]
    rw [prodsum (fun i b => w b * (ξ (s i) b * ξ (s' i) b))]
    simp_rw [orth]
    split_ifs with e
    · subst e; simp
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 e
      exact prod_eq_zero (mem_univ i) (by simp [hi])
  calc _ = ∑ t : Fin n → Bool, ∑ s, ∑ s', h s * h s' * ((∏ i, w (t i)) * ((∏ i, ξ (s i) (t i)) * ∏ i, ξ (s' i) (t i))) := by
        refine sum_congr rfl fun t _ => ?_
        rw [sq, sum_mul_sum, mul_sum]; refine sum_congr rfl fun s _ => ?_
        rw [mul_sum]; exact sum_congr rfl fun s' _ => by ring
    _ = ∑ s, ∑ s', h s * h s' * (if s = s' then ∏ i, P (s i) else 0) := by
        rw [sum_comm]; refine sum_congr rfl fun s _ => ?_
        rw [sum_comm]; refine sum_congr rfl fun s' _ => ?_
        rw [← mul_sum, key]
    _ = _ := by refine sum_congr rfl fun s _ => ?_; simp only [mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]; ring

/-- **Core.**  A weight (w, ξ) whose value on c is V: a joint question for an even number n of copies forces V^n ≤ 4. -/
theorem core {c : Bool → B → ℝ} {n : ℕ} (hn : Even n) (Q : Joint c n) (e : Bool → B) (w : Bool → ℝ) (ξ : Bool → Bool → ℝ) (P : Bool → ℝ) (V : ℝ)
    (w0 : ∀ b, 0 ≤ w b) (w1 : ∑ b, w b = 1) (orth : ∀ a a', ∑ b, w b * (ξ a b * ξ a' b) = if a = a' then P a else 0)
    (val : ∑ a, ∑ b, w b * (ξ a b * c a (e b)) = V) (tr : ∑ a, P a = V) : V ^ n ≤ 4 := by
  classical
  let _ := Q.fin
  have P0 : ∀ a, 0 ≤ P a := fun a => by
    have := orth a a; rw [if_pos rfl] at this; rw [← this]
    exact sum_nonneg fun b _ => mul_nonneg (w0 b) (mul_self_nonneg _)
  let ev : (Fin n → Bool) → ℝ := fun s => (1 + ∏ i, sg (s i)) / 2
  have evv : ∀ s, ev s = 0 ∨ (ev s = 1 ∧ Even' s) := fun s => by
    have : (∏ i, sg (s i)) * (∏ i, sg (s i)) = 1 := by
      rw [← prod_mul_distrib]; exact prod_eq_one fun i _ => by cases s i <;> simp
    rcases mul_self_eq_one_iff.1 this with h | h
    · right; exact ⟨by simp [ev, h], h⟩
    · left; simp [ev, h]
  let D := fun (t : Fin n → Bool) (o : Q.O) => Q.J (fun i => e (t i)) o false - Q.J (fun i => e (t i)) o true
  let W : (Fin n → Bool) → ℝ := fun t => ∏ i, w (t i)
  have W0 : ∀ t, 0 ≤ W t := fun t => prod_nonneg fun i _ => w0 _
  have W1 : ∑ t, W t = 1 := by rw [prodsum (fun _ b => w b), w1]; simp
  let f := fun (t : Fin n → Bool) (o : Q.O) => ∑ s, (ev s * sg (Q.u s o)) * ∏ i, ξ (s i) (t i)
  -- value of the n-fold game
  have L : ∑ t, W t * ∑ o, f t o * D t o = (V ^ n + (∑ a, sg a * ∑ b, w b * (ξ a b * c a (e b))) ^ n) / 2 := by
    have a1 : ∀ t, ∑ o, f t o * D t o = ∑ s, ev s * ∏ i, (ξ (s i) (t i) * c (s i) (e (t i))) := fun t => by
      simp only [f, sum_mul]; rw [sum_comm]; refine sum_congr rfl fun s _ => ?_
      rcases evv s with h | ⟨h, hs⟩
      · simp [h]
      · rw [prod_mul_distrib, ← Q.sum s hs (fun i => e (t i)), h, mul_sum, one_mul]
        exact sum_congr rfl fun o _ => by simp only [D]; ring
    simp only [a1]; conv_lhs => simp only [mul_sum]
    rw [sum_comm]
    have a2 : ∀ s, ∑ t, W t * (ev s * ∏ i, (ξ (s i) (t i) * c (s i) (e (t i)))) = ev s * ∏ i, ∑ b, w b * (ξ (s i) b * c (s i) (e b)) := fun s => by
      rw [← prodsum (fun i b => w b * (ξ (s i) b * c (s i) (e b))), mul_sum]
      refine sum_congr rfl fun t _ => ?_
      simp only [W]; rw [prod_mul_distrib (f := fun i => w (t i))]; ring
    simp_rw [a2, ev, add_div, add_mul, sum_add_distrib]
    have b1 : ∑ s : Fin n → Bool, 1 / 2 * ∏ i, ∑ b, w b * (ξ (s i) b * c (s i) (e b)) = V ^ n / 2 := by
      rw [← mul_sum, prodsum (fun _ a => ∑ b, w b * (ξ a b * c a (e b))), prod_const, card_univ, Fintype.card_fin, val]; ring
    have b2 : ∑ s : Fin n → Bool, (∏ i, sg (s i)) / 2 * ∏ i, ∑ b, w b * (ξ (s i) b * c (s i) (e b)) = (∑ a, sg a * ∑ b, w b * (ξ a b * c a (e b))) ^ n / 2 := by
      have : ∀ s : Fin n → Bool, (∏ i, sg (s i)) / 2 * ∏ i, ∑ b, w b * (ξ (s i) b * c (s i) (e b)) = 1 / 2 * ∏ i, (sg (s i) * ∑ b, w b * (ξ (s i) b * c (s i) (e b))) := fun s => by
        rw [prod_mul_distrib (f := fun i => sg (s i))]; ring
      simp_rw [this]
      rw [← mul_sum, prodsum (fun _ a => sg a * ∑ b, w b * (ξ a b * c a (e b))), prod_const, card_univ, Fintype.card_fin]; ring
    rw [b1, b2]
  have L' : V ^ n / 2 ≤ ∑ t, W t * ∑ o, f t o * D t o := by rw [L]; linarith [hn.pow_nonneg (∑ a, sg a * ∑ b, w b * (ξ a b * c a (e b)))]
  have iso : ∀ o, ∑ t, W t * f t o ^ 2 ≤ V ^ n := fun o => by
    rw [isometry w ξ P orth (fun s => ev s * sg (Q.u s o))]
    calc _ ≤ ∑ s : Fin n → Bool, ∏ i, P (s i) := sum_le_sum fun s _ => by
            have : (ev s * sg (Q.u s o)) ^ 2 ≤ 1 := by rcases evv s with h | ⟨h, -⟩ <;> rw [h] <;> cases Q.u s o <;> norm_num
            exact mul_le_of_le_one_left (prod_nonneg fun i _ => P0 _) this
      _ = _ := by rw [prodsum (fun _ a => P a), prod_const, card_univ, Fintype.card_fin, tr]
  have p0 : ∀ o, 0 ≤ Q.p o := fun o => by
    by_cases hB : Nonempty (Fin n → Bool)
    · obtain ⟨t⟩ := hB; rw [← Q.silent (fun i => e (t i)) o]; exact add_nonneg (Q.nn ..) (Q.nn ..)
    · exact absurd ⟨fun _ => false⟩ hB
  have U : ∑ t, W t * ∑ o, f t o * D t o ≤ V ^ n / 4 + 1 := by
    calc _ ≤ ∑ t, W t * ∑ o, Q.p o * (f t o ^ 2 / 4 + 1) := sum_le_sum fun t _ => mul_le_mul_of_nonneg_left (sum_le_sum fun o _ => by
            have s := Q.silent (fun i => e (t i)) o
            have n0 := Q.nn (fun i => e (t i)) o false; have n1 := Q.nn (fun i => e (t i)) o true
            simp only [D]; rw [← s]
            nlinarith [mul_nonneg n0 (sq_nonneg (f t o - 2)), mul_nonneg n1 (sq_nonneg (f t o + 2))]) (W0 t)
      _ = ∑ o, Q.p o * ((∑ t, W t * f t o ^ 2) / 4 + ∑ t, W t) := by
            simp_rw [mul_sum]; rw [sum_comm]; refine sum_congr rfl fun o _ => ?_
            rw [sum_div, ← sum_add_distrib, mul_sum]; exact sum_congr rfl fun t _ => by ring
      _ ≤ ∑ o, Q.p o * (V ^ n / 4 + 1) := sum_le_sum fun o _ => mul_le_mul_of_nonneg_left (by rw [W1]; linarith [iso o]) (p0 o)
      _ = _ := by rw [← sum_mul, Q.one, one_mul]
  linarith

/-- If one angle can't serve both columns, a weight of value above 1 exists. -/
theorem weight {x y x' y' g : ℝ} (g1 : g ^ 2 < 1) (hx : x ^ 2 ≤ 1) (hy : y ^ 2 ≤ 1) (hx' : x' ^ 2 ≤ 1) (hy' : y' ^ 2 ≤ 1)
    (a : x * y < g) (b : g < x' * y') (f : 1 < x ^ 2 + y ^ 2 + g ^ 2 - 2 * g * x * y) (f' : 1 < x' ^ 2 + y' ^ 2 + g ^ 2 - 2 * g * x' * y') :
    (x - g * y) * (y - g * x) < 0 ∧ 0 < (x' - g * y') * (y' - g * x') := by
  have aux : ∀ x y g : ℝ, g ^ 2 < 1 → x ^ 2 ≤ 1 → y ^ 2 ≤ 1 → x * y < g → 1 < x ^ 2 + y ^ 2 + g ^ 2 - 2 * g * x * y → (x - g * y) * (y - g * x) < 0 := by
    intro x y g g1 hx hy a f
    have e : (x - g * y) * (y - g * x) = x * y * (1 + g ^ 2) - g * (x ^ 2 + y ^ 2) := by ring
    have s1 : x ^ 2 + y ^ 2 ≤ 1 + (x * y) ^ 2 := by nlinarith [mul_nonneg (sub_nonneg.2 hx) (sub_nonneg.2 hy)]
    rw [e]; rcases le_or_gt 0 g with h | h
    · have := mul_pos (sub_pos.2 a) (sub_pos.2 g1)
      rcases h.eq_or_lt with h | h
      · subst h; nlinarith
      · nlinarith [mul_lt_mul_of_pos_left f h]
    · have q : (x * y) * g < 1 := by
        have : (x * y) ^ 2 ≤ 1 := by rw [mul_pow]; exact mul_le_one₀ hx (sq_nonneg _) hy
        nlinarith [sq_nonneg (x * y - g)]
      nlinarith [mul_le_mul_of_nonneg_left s1 (neg_nonneg.2 h.le), mul_pos (sub_pos.2 a) (sub_pos.2 q)]
  refine ⟨aux x y g g1 hx hy a f, ?_⟩
  have := aux (-x') y' (-g) (by simpa using g1) (by simpa using hx') hy' (by linarith) (by nlinarith)
  nlinarith

/-- Two far columns: a common angle exists. -/
theorem two_columns {c : Bool → B → ℝ} (h1 : ∀ a b, c a b ^ 2 ≤ 1) (H : ∀ n, Nonempty (Joint c n)) (b b' : B) :
    c false b' * c true b' - √((1 - c false b' ^ 2) * (1 - c true b' ^ 2)) ≤ c false b * c true b + √((1 - c false b ^ 2) * (1 - c true b ^ 2)) := by
  by_contra k; rw [not_le] at k
  have nn : ∀ b, 0 ≤ (1 - c false b ^ 2) * (1 - c true b ^ 2) := fun b => mul_nonneg (by linarith [h1 false b]) (by linarith [h1 true b])
  have r := fun b => Real.sq_sqrt (nn b)
  have r0 := fun b => Real.sqrt_nonneg ((1 - c false b ^ 2) * (1 - c true b ^ 2))
  have q := r b; have q' := r b'; have q0 := r0 b; have q0' := r0 b'
  have hx := h1 false b; have hy := h1 true b; have hx' := h1 false b'; have hy' := h1 true b'
  generalize √((1 - c false b ^ 2) * (1 - c true b ^ 2)) = s at *
  generalize √((1 - c false b' ^ 2) * (1 - c true b' ^ 2)) = s' at *
  obtain ⟨g, g1, g2⟩ := exists_between k
  set x := c false b with ex; set y := c true b with ey; set x' := c false b' with ex'; set y' := c true b' with ey'
  have up : -1 ≤ x * y + s := by
    by_contra m; nlinarith [sq_nonneg (x + y), mul_nonneg (sub_nonneg.2 hx) (sub_nonneg.2 hy), abs_mul_abs_self (x*y), sq_nonneg (x*y+1)]
  have lo : x' * y' - s' ≤ 1 := by
    by_contra m; nlinarith [sq_nonneg (x' - y'), mul_nonneg (sub_nonneg.2 hx') (sub_nonneg.2 hy'), sq_nonneg (x'*y'-1)]
  have gg : g ^ 2 < 1 := by nlinarith
  have f : 1 < x ^ 2 + y ^ 2 + g ^ 2 - 2 * g * x * y := by nlinarith
  have f' : 1 < x' ^ 2 + y' ^ 2 + g ^ 2 - 2 * g * x' * y' := by nlinarith
  obtain ⟨N0, N1⟩ := weight gg hx hy hx' hy' (by linarith) (by linarith) f f'
  have rp : 0 < 1 - g ^ 2 := by linarith
  set A0 := (x - g * y) * (y - g * x) with hA0; set A1 := (x' - g * y') * (y' - g * x') with hA1
  have dp : 0 < A1 - A0 := by linarith
  let w : Bool → ℝ := fun t => if t then -A0 / (A1 - A0) else A1 / (A1 - A0)
  let ξ : Bool → Bool → ℝ := fun a t => (if a then (if t then y' - g * x' else y - g * x) else (if t then x' - g * y' else x - g * y)) / (1 - g ^ 2)
  let P : Bool → ℝ := fun a => ∑ t, w t * (ξ a t * ξ a t)
  let V := (w false * (x ^ 2 + y ^ 2 - 2 * g * x * y) + w true * (x' ^ 2 + y' ^ 2 - 2 * g * x' * y')) / (1 - g ^ 2)
  have ws : w false + w true = 1 := by
    show A1 / (A1 - A0) + -A0 / (A1 - A0) = 1
    rw [← add_div, ← sub_eq_add_neg, div_self dp.ne']
  have wp : 0 < w false := by simp only [w]; simpa using div_pos N1 dp
  have wq : 0 < w true := by simp only [w]; simpa using div_pos (neg_pos.2 N0) dp
  have bal : w false * A0 + w true * A1 = 0 := by simp only [w]; field_simp; simp; ring
  have V1 : 1 < V := by
    simp only [V]; rw [lt_div_iff₀ rp]
    nlinarith [mul_lt_mul_of_pos_left f wp, mul_lt_mul_of_pos_left f' wq]
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt 4 (one_lt_pow₀ V1 two_ne_zero)
  obtain ⟨Q⟩ := H (2 * m)
  have := core (even_two_mul m) Q (fun t => if t then b' else b) w ξ P V (fun t => by cases t <;> first | exact wp.le | exact wq.le) (by simpa [add_comm] using ws)
    (by
      have off : w false * ((x - g * y) * (y - g * x)) + w true * ((x' - g * y') * (y' - g * x')) = 0 := bal
      intro a a'; cases a <;> cases a' <;> simp [P, ξ]
      · field_simp; linarith
      · field_simp; linarith)
    (by simp [ξ, V, ← ex, ← ey, ← ex', ← ey']; field_simp; ring)
    (by
      have off : w false * ((x - g * y) * (y - g * x)) + w true * ((x' - g * y') * (y' - g * x')) = 0 := bal
      simp [P, ξ, V]; field_simp
      linear_combination (-2 * g) * off)
  rw [pow_mul] at this; linarith

/-- **Main theorem.**  If for every number of copies all even strings can be asked in one silent run, with the sum rule beside the far answers,
then one number g (the cosine between the two near questions) makes every 3 × 3 table [1 g x; g 1 y; x y 1] positive. -/
theorem all_copies [Fintype B] [Nonempty B] {c : Bool → B → ℝ} (h1 : ∀ a b, c a b ^ 2 ≤ 1) (H : ∀ n, Nonempty (Joint c n)) :
    ∃ g : ℝ, g ^ 2 ≤ 1 ∧ ∀ b, c false b ^ 2 + c true b ^ 2 + g ^ 2 - 2 * g * c false b * c true b ≤ 1 := by
  obtain ⟨b₀, -, hb⟩ := exists_max_image univ (fun b => c false b * c true b - √((1 - c false b ^ 2) * (1 - c true b ^ 2))) univ_nonempty
  have nn : ∀ b, 0 ≤ (1 - c false b ^ 2) * (1 - c true b ^ 2) := fun b => mul_nonneg (by linarith [h1 false b]) (by linarith [h1 true b])
  have main : ∀ b, c false b ^ 2 + c true b ^ 2 + (c false b₀ * c true b₀ - √((1 - c false b₀ ^ 2) * (1 - c true b₀ ^ 2))) ^ 2
      - 2 * (c false b₀ * c true b₀ - √((1 - c false b₀ ^ 2) * (1 - c true b₀ ^ 2))) * c false b * c true b ≤ 1 := fun b => by
    have l := hb b (mem_univ b); have r := two_columns h1 H b b₀; have q := Real.sq_sqrt (nn b); have := Real.sqrt_nonneg ((1 - c false b ^ 2) * (1 - c true b ^ 2))
    beta_reduce at l
    nlinarith [mul_nonneg (sub_nonneg.2 l) (sub_nonneg.2 r)]
  refine ⟨_, ?_, main⟩
  have q := Real.sq_sqrt (nn b₀); have q0 := Real.sqrt_nonneg ((1 - c false b₀ ^ 2) * (1 - c true b₀ ^ 2)); have hx := h1 false b₀; have hy := h1 true b₀
  generalize √((1 - c false b₀ ^ 2) * (1 - c true b₀ ^ 2)) = s at *
  generalize c false b₀ = x at *; generalize c true b₀ = y at *
  have u : x * y ≤ 1 := by nlinarith [sq_nonneg (x - y)]
  have l : -1 ≤ x * y := by nlinarith [sq_nonneg (x + y)]
  have s1 : s ≤ 1 + x * y := abs_le_of_sq_le_sq (by nlinarith [sq_nonneg (x + y)]) (by linarith) |> (abs_le.1 · |>.2)
  nlinarith
end Strings
open Strings
#print axioms all_copies
