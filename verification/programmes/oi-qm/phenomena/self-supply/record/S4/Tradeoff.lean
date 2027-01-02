import Mathlib
/-! Exact trade-off for the linear counterpart  X(t+1) = A X(t) - X(t-1), A symmetric.
A reading is a pair (x, y): coefficients on the newer and on the older slots. -/
open Finset
namespace S4
variable {ι : Type*} [Fintype ι]

abbrev Reading (ι : Type*) := (ι → ℝ) × (ι → ℝ)

/-- bracket of two readings -/
def br (f g : Reading ι) : ℝ := ∑ i, (f.1 i * g.2 i - f.2 i * g.1 i)

/-- a reading of the state after one tick, as a reading of the state before it -/
def pull (A : ι → ι → ℝ) (f : Reading ι) : Reading ι :=
  (fun i => (∑ j, A i j * f.1 j) + f.2 i, fun i => - f.1 i)

theorem br_pull (A : ι → ι → ℝ) (hA : ∀ i j, A i j = A j i) (f g : Reading ι) :
    br (pull A f) (pull A g) = br f g := by
  have h : ∑ i, (∑ j, A i j * f.1 j) * g.1 i = ∑ i, f.1 i * ∑ j, A i j * g.1 j := by
    simp_rw [sum_mul, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [hA j i]; ring
  have e : br (pull A f) (pull A g) = br f g
      + (∑ i, f.1 i * ∑ j, A i j * g.1 j - ∑ i, (∑ j, A i j * f.1 j) * g.1 i) := by
    simp only [br, pull]
    rw [← sum_sub_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by ring
  rw [e, h]; ring

theorem br_pull_iter (A : ι → ι → ℝ) (hA : ∀ i j, A i j = A j i) (T : ℕ) (f g : Reading ι) :
    br ((pull A)^[T] f) ((pull A)^[T] g) = br f g := by
  induction T generalizing f g with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ih, br_pull A hA]

/-- readings taken on disjoint sets of cells at one tick have bracket zero -/
theorem br_disjoint (f g : Reading ι) (h : ∀ i, (f.1 i = 0 ∧ f.2 i = 0) ∨ (g.1 i = 0 ∧ g.2 i = 0)) :
    br f g = 0 := by
  refine sum_eq_zero fun i _ => ?_
  rcases h i with ⟨a, b⟩ | ⟨a, b⟩ <;> simp [a, b]

/-- variance of the error a reading takes over from the apparatus: independent slots, sd `sn i`, `so i` -/
def errVar [DecidableEq ι] (s : ι) (sn so : ι → ℝ) (f : Reading ι) : ℝ :=
  ∑ i ∈ univ.erase s, ((sn i * f.1 i) ^ 2 + (so i * f.2 i) ^ 2)

/-- **Trade-off.** Two disjoint parts read at tick T; one is unbiased for c, the other for p of cell s.
If in every apparatus cell sd(newer) * sd(older) ≥ h, then Var₁ * Var₂ ≥ h². -/
theorem tradeoff [DecidableEq ι] (A : ι → ι → ℝ) (hA : ∀ i j, A i j = A j i) (T : ℕ) (f g : Reading ι)
    (hd : ∀ i, (f.1 i = 0 ∧ f.2 i = 0) ∨ (g.1 i = 0 ∧ g.2 i = 0)) (s : ι) (sn so : ι → ℝ) (h : ℝ)
    (h0 : 0 ≤ h) (hh : ∀ i, i ≠ s → h ≤ sn i * so i)
    (fc : ((pull A)^[T] f).1 s = 1) (fp : ((pull A)^[T] f).2 s = 0)
    (gc : ((pull A)^[T] g).1 s = 0) (gp : ((pull A)^[T] g).2 s = 1) :
    h ^ 2 ≤ errVar s sn so ((pull A)^[T] f) * errVar s sn so ((pull A)^[T] g) := by
  have b0 : br ((pull A)^[T] f) ((pull A)^[T] g) = 0 := by
    rw [br_pull_iter A hA, br_disjoint f g hd]
  generalize (pull A)^[T] f = F at *
  generalize (pull A)^[T] g = G at *
  have b1 : ∑ i ∈ univ.erase s, (F.1 i * G.2 i - F.2 i * G.1 i) = -1 := by
    have := add_sum_erase univ (fun i => F.1 i * G.2 i - F.2 i * G.1 i) (mem_univ s)
    simp only [br] at b0
    rw [b0, fc, fp, gc, gp] at this; linarith
  have key : h ≤ ∑ i ∈ univ.erase s,
      (√((sn i * F.1 i) ^ 2 + (so i * F.2 i) ^ 2) * √((sn i * G.1 i) ^ 2 + (so i * G.2 i) ^ 2)) := by
    have t : ∀ i ∈ univ.erase s, h * |F.1 i * G.2 i - F.2 i * G.1 i| ≤
        √((sn i * F.1 i) ^ 2 + (so i * F.2 i) ^ 2) * √((sn i * G.1 i) ^ 2 + (so i * G.2 i) ^ 2) := by
      intro i hi
      have hne := (mem_erase.mp hi).1
      rw [← Real.sqrt_mul (by positivity)]
      apply Real.le_sqrt_of_sq_le
      have h1 : h ^ 2 ≤ (sn i * so i) ^ 2 := pow_le_pow_left₀ h0 (hh i hne) 2
      rw [mul_pow, sq_abs]
      calc h ^ 2 * (F.1 i * G.2 i - F.2 i * G.1 i) ^ 2
          ≤ (sn i * so i) ^ 2 * (F.1 i * G.2 i - F.2 i * G.1 i) ^ 2 :=
            mul_le_mul_of_nonneg_right h1 (sq_nonneg _)
        _ ≤ _ := by
            nlinarith [sq_nonneg ((sn i * F.1 i) * (sn i * G.1 i) + (so i * F.2 i) * (so i * G.2 i))]
    calc h = h * |∑ i ∈ univ.erase s, (F.1 i * G.2 i - F.2 i * G.1 i)| := by rw [b1]; norm_num
      _ ≤ h * ∑ i ∈ univ.erase s, |F.1 i * G.2 i - F.2 i * G.1 i| :=
          mul_le_mul_of_nonneg_left (abs_sum_le_sum_abs _ _) h0
      _ = ∑ i ∈ univ.erase s, h * |F.1 i * G.2 i - F.2 i * G.1 i| := mul_sum _ _ _
      _ ≤ _ := sum_le_sum t
  have cs := sum_mul_sq_le_sq_mul_sq (univ.erase s)
    (fun i => √((sn i * F.1 i) ^ 2 + (so i * F.2 i) ^ 2)) (fun i => √((sn i * G.1 i) ^ 2 + (so i * G.2 i) ^ 2))
  have e : ∀ F : Reading ι, ∑ i ∈ univ.erase s, √((sn i * F.1 i) ^ 2 + (so i * F.2 i) ^ 2) ^ 2 = errVar s sn so F :=
    fun F => sum_congr rfl fun i _ => Real.sq_sqrt (by positivity)
  rw [e, e] at cs
  exact (pow_le_pow_left₀ h0 key 2).trans cs

/-- rounding: three pointers with offsets 0,1,2 read c exactly; and one unknown neighbour of width 3 is hidden -/
theorem three_offsets (c : ℤ) : (c + 1) / 3 + (c + 1 + 1) / 3 + (c + 2 + 1) / 3 = c + 1 := by omega
theorem hidden_three (k u : ℤ) (h : -1 ≤ u ∧ u ≤ 1) : (3 * k + u + 1) / 3 = k := by omega
end S4
#print axioms S4.tradeoff
#print axioms S4.br_pull_iter
#print axioms S4.three_offsets
#print axioms S4.hidden_three
