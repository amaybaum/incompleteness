import Mathlib
/-! V2.  Sharp lifetime of a private bit.  ω = the least overlap Σ_y min (K x y) (K x' y) of the error laws of two observer states.
D = difference of the two laws of (observer, outside) for the two values of the bit.  Any step (reversible or not, random or not), any outside.
For n two-valued cells ω = P(at least half of the cells are flipped), counted twice; majority repair reaches the bound (check.py). -/
namespace Sharp
open Finset
variable {M O : Type*} [Fintype M] [Fintype O]
def size {A : Type*} [Fintype A] (f : A → ℝ) : ℝ := ∑ a, |f a|
def outer (f : M × O → ℝ) (o : O) : ℝ := ∑ m, f (m, o)
def step {A : Type*} [Fintype A] (L : A → A → ℝ) (f : A → ℝ) (b : A) : ℝ := ∑ a, f a * L a b
structure Stoch {A : Type*} [Fintype A] (L : A → A → ℝ) : Prop where
  pos : ∀ a b, 0 ≤ L a b
  sum : ∀ a, ∑ b, L a b = 1
def errors (K : M → M → ℝ) (f : M × O → ℝ) (p : M × O) : ℝ := ∑ m, f (m, p.2) * K m p.1

theorem step_le {A : Type*} [Fintype A] {L : A → A → ℝ} (hL : Stoch L) (f : A → ℝ) : size (step L f) ≤ size f := by
  unfold size step
  calc ∑ b, |∑ a, f a * L a b| ≤ ∑ b, ∑ a, |f a| * L a b := sum_le_sum fun b _ => (abs_sum_le_sum_abs _ _).trans
        (le_of_eq (sum_congr rfl fun a _ => by rw [abs_mul, abs_of_nonneg (hL.pos a b)]))
    _ = ∑ a, |f a| * ∑ b, L a b := by rw [sum_comm]; exact sum_congr rfl fun a _ => (mul_sum _ _ _).symm
    _ = _ := sum_congr rfl fun a _ => by rw [hL.sum, mul_one]

/-- one part of the outside fixed: the errors shrink a difference of laws, apart from its total -/
theorem shrink [Nonempty M] {K : M → M → ℝ} (hK : Stoch K) {ω : ℝ} (w0 : 0 ≤ ω) (ovl : ∀ x x', ω ≤ ∑ y, min (K x y) (K x' y)) (g : M → ℝ) :
    ∑ y, |∑ x, g x * K x y| ≤ (1-ω) * ∑ x, |g x| + ω * |∑ x, g x| := by
  classical
  set s : M → ℝ := fun y => if 0 ≤ ∑ x, g x * K x y then 1 else -1 with hs
  have s1 : ∀ y, |s y| = 1 := fun y => by simp only [hs]; split_ifs <;> simp
  set h : M → ℝ := fun x => ∑ y, s y * K x y with hh
  have e : ∑ y, |∑ x, g x * K x y| = ∑ x, g x * h x := by
    have : ∀ y, |∑ x, g x * K x y| = s y * ∑ x, g x * K x y := by
      intro y; simp only [hs]; split_ifs with c
      · rw [abs_of_nonneg c, one_mul]
      · rw [abs_of_neg (not_le.1 c)]; ring
    simp only [this, hh, mul_sum]; rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  have h1 : ∀ x, |h x| ≤ 1 := fun x => by
    rw [← hK.sum x]; refine (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun y _ => ?_))
    rw [abs_mul, s1, one_mul, abs_of_nonneg (hK.pos _ _)]
  have h2 : ∀ x x', h x - h x' ≤ 2 * (1-ω) := fun x x' => by
    have a : h x - h x' ≤ ∑ y, |K x y - K x' y| := by
      simp only [hh]; rw [← sum_sub_distrib]
      refine sum_le_sum fun y _ => ?_
      rw [← mul_sub]; refine (le_abs_self _).trans ?_
      rw [abs_mul, s1, one_mul]
    have b : ∑ y, |K x y - K x' y| = 2 - 2 * ∑ y, min (K x y) (K x' y) := by
      have : ∀ y, |K x y - K x' y| = K x y + K x' y - 2 * min (K x y) (K x' y) := fun y => by
        rcases le_total (K x y) (K x' y) with c | c
        · rw [min_eq_left c, abs_of_nonpos (by linarith)]; ring
        · rw [min_eq_right c, abs_of_nonneg (by linarith)]; ring
      simp only [this, sum_sub_distrib, sum_add_distrib, ← mul_sum, hK.sum]; ring
    have := ovl x x'; linarith
  obtain ⟨top, _, ht⟩ := exists_max_image univ h univ_nonempty
  set c : ℝ := max (-ω) (h top - (1-ω)) with hc
  have c1 : |c| ≤ ω := by
    rw [abs_le]; exact ⟨le_max_left _ _, max_le (by linarith) (by linarith [(abs_le.1 (h1 top)).2])⟩
  have c2 : ∀ x, |h x - c| ≤ 1-ω := fun x => by
    have a := ht x (mem_univ _)
    have b := h2 top x
    have d := (abs_le.1 (h1 x)).1
    have l := le_max_right (-ω) (h top - (1-ω))
    rw [abs_le]; constructor
    · have : c ≤ h x + (1-ω) := max_le (by linarith) (by linarith)
      linarith
    · linarith
  rw [e]
  have : ∑ x, g x * h x = ∑ x, g x * (h x - c) + c * ∑ x, g x := by rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  rw [this]
  refine add_le_add ?_ ?_
  · rw [mul_sum]; refine sum_le_sum fun x _ => (le_abs_self _).trans ?_
    rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (c2 x) (abs_nonneg _)
  · refine (le_abs_self _).trans ?_
    rw [abs_mul]; exact mul_le_mul_of_nonneg_right c1 (abs_nonneg _)

theorem errors_le [Nonempty M] {K : M → M → ℝ} (hK : Stoch K) {ω : ℝ} (w0 : 0 ≤ ω) (ovl : ∀ x x', ω ≤ ∑ y, min (K x y) (K x' y)) (f : M × O → ℝ) :
    size (errors K f) ≤ (1-ω) * size f + ω * size (outer f) := by
  unfold size errors outer
  rw [Fintype.sum_prod_type_right, Fintype.sum_prod_type_right, mul_sum, mul_sum, ← sum_add_distrib]
  exact sum_le_sum fun o _ => shrink hK w0 ovl fun m => f (m, o)

/-- **Sharp total of private knowledge.**  (size D - size outer D)/4 is the gain in the chance to name the bit; size (D 0) ≤ 2. -/
theorem private_total [Nonempty M] (K : ℕ → M → M → ℝ) (hK : ∀ t, Stoch (K t)) {ω : ℝ} (w0 : 0 < ω) (ovl : ∀ t x x', ω ≤ ∑ y, min (K t x y) (K t x' y))
    (L : ℕ → M × O → M × O → ℝ) (hL : ∀ t, Stoch (L t)) (D : ℕ → M × O → ℝ) (law : ∀ t, D (t+1) = step (L t) (errors (K t) (D t))) (T : ℕ) :
    ∑ t ∈ range T, (size (D t) - size (outer (D t))) ≤ size (D 0) / ω := by
  have key : ∀ T, ω * ∑ t ∈ range T, (size (D t) - size (outer (D t))) ≤ size (D 0) - size (D T) := by
    intro T; induction T with
    | zero => simp
    | succ T ih =>
      have := (step_le (hL T) _).trans (errors_le (hK T) w0.le (ovl T) (D T))
      rw [← law T] at this
      rw [sum_range_succ, mul_add]; linarith
  have p : 0 ≤ size (D T) := sum_nonneg fun _ _ => abs_nonneg _
  rw [le_div_iff₀ w0, mul_comm]; linarith [key T]
/-- if the outside shows nothing of the bit, the bit fades at least as (1-ω)^t -/
theorem private_fades [Nonempty M] (K : ℕ → M → M → ℝ) (hK : ∀ t, Stoch (K t)) {ω : ℝ} (w0 : 0 < ω) (w1 : ω ≤ 1) (ovl : ∀ t x x', ω ≤ ∑ y, min (K t x y) (K t x' y))
    (L : ℕ → M × O → M × O → ℝ) (hL : ∀ t, Stoch (L t)) (D : ℕ → M × O → ℝ) (law : ∀ t, D (t+1) = step (L t) (errors (K t) (D t)))
    (quiet : ∀ t, size (outer (D t)) = 0) (T : ℕ) : size (D T) ≤ (1-ω)^T * size (D 0) := by
  induction T with
  | zero => simp
  | succ T ih =>
    have := (step_le (hL T) _).trans (errors_le (hK T) w0.le (ovl T) (D T))
    rw [← law T, quiet T] at this
    have := mul_le_mul_of_nonneg_left ih (show 0 ≤ 1-ω by linarith)
    rw [pow_succ]; linarith
end Sharp
#print axioms Sharp.private_total
#print axioms Sharp.private_fades
