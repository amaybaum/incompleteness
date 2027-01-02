import Steps
/-! LF, file 7: quantum theory of n two-valued bodies obeys all the rules with product -1. So the rules can be met together. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
local notation "conj" => starRingEnd ℂ
def form {n} (W : T n) (ψ : Bits n → ℂ) : ℂ := ∑ x, ∑ y, ψ x * conj (ψ y) * M W x y
/-- tables whose array is nowhere negative: the tables of quantum states, with weights -/
def Q (n : ℕ) : Set (T n) := {W | ∀ ψ, ∃ r : ℝ, 0 ≤ r ∧ form W ψ = r}
theorem rhv (d : L → ℝ) : rh d false false = d no + d Z ∧ rh d false true = d X - Complex.I * d Y ∧
    rh d true false = d X + Complex.I * d Y ∧ rh d true true = d no - d Z := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold rh <;> rw [sumL] <;> simp [si, cs] <;> ring
theorem rh_star (d : L → ℝ) (p q) : conj (rh d p q) = rh d q p := by
  obtain ⟨a, b, c, e⟩ := rhv d
  cases p <;> cases q <;> simp only [a, b, c, e, map_add, map_sub, map_mul, Complex.conj_ofReal, Complex.conj_I] <;> ring
theorem rh_sq {d : L → ℝ} (hd : Dir d) (p q) : rh d p false * rh d false q + rh d p true * rh d true q = 2 * rh d p q := by
  obtain ⟨a, b, c, e⟩ := rhv d; have hI := Complex.I_mul_I
  have h0 : (d no : ℂ) = 1 := by rw [hd.1]; simp
  have h : (d X : ℂ)^2 + (d Y : ℂ)^2 + (d Z : ℂ)^2 = 1 := by exact_mod_cast hd.2
  cases p <;> cases q <;> simp only [a, b, c, e, h0]
  · linear_combination h - (d Y : ℂ)^2 * hI
  · ring
  · ring
  · linear_combination h - (d Y : ℂ)^2 * hI
theorem sumWW {n} (F : Bits (n+1) → Bits (n+1) → ℂ) : ∑ x, ∑ y, F x y = ∑ x, ∑ y, ∑ p, ∑ q, F (co p x) (co q y) := by
  rw [sumW, sum_comm]; refine sum_congr rfl fun x _ => ?_
  simp only [sumW (fun y => F _ y)]
  rw [sum_comm (s := (univ : Finset (Bits n)))]; refine sum_congr rfl fun p _ => ?_
  rw [sum_comm]
theorem M_ask' {n} (W : T (n+1)) (d : L → ℝ) (x y : Bits n) :
    M (fun w => ∑ a, W (co a w) * d a) x y = 1/2 * ∑ p, ∑ q, M W (co p x) (co q y) * rh d q p := by
  have h : ∀ p q, M W (co p x) (co q y) * rh d q p = ∑ w, ∑ a, (W (co a w) : ℂ) * (si a p q * Ker w x y) * rh d q p := by
    intro p q; unfold M; rw [sumW, sum_comm, sum_mul]; refine sum_congr rfl fun w _ => ?_; rw [sum_mul]; refine sum_congr rfl fun a _ => ?_; rw [ker_co]; rfl
  obtain ⟨a, b, c, e⟩ := rhv d; have hI := Complex.I_mul_I
  rw [sum2, h, h, h, h, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, mul_sum]; unfold M
  refine sum_congr rfl fun w _ => ?_
  rw [sumL, sumL, sumL, sumL, a, b, c, e]; dsimp only; rw [sumL]; push_cast
  simp only [si, cs, if_true, if_false, reduceCtorEq]
  linear_combination (W (co Y w) : ℂ) * Ker w x y * d Y * hI
theorem q_scale {n} {W : T n} {r : ℝ} (h : W ∈ Q n) (hr : 0 < r) : (fun w => r * W w) ∈ Q n := by
  intro ψ; obtain ⟨s, hs, e⟩ := h ψ
  refine ⟨r * s, mul_nonneg hr.le hs, ?_⟩
  have k : ∀ x y, M (fun w => r * W w) x y = r * M W x y := by
    intro x y; unfold M; rw [mul_sum]; refine sum_congr rfl fun w _ => ?_; push_cast; ring
  push_cast; rw [← e]; unfold form; simp only [k, mul_sum]; exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem q_prep {n} {W : T n} {d} (h : W ∈ Q n) (hd : Dir d) : (fun w => W (tl w) * d (w 0)) ∈ Q (n+1) := by
  intro ψ
  obtain ⟨r, hr, e⟩ := h fun x => ψ (co false x) * rh d false false + ψ (co true x) * rh d true false
  obtain ⟨s, hs, f⟩ := h fun x => ψ (co false x) * rh d false true + ψ (co true x) * rh d true true
  refine ⟨1/2*(r+s), by positivity, ?_⟩
  push_cast; rw [← e, ← f]; unfold form; rw [sumWW, ← sum_add_distrib, mul_sum]
  refine sum_congr rfl fun x _ => ?_; rw [← sum_add_distrib, mul_sum]; refine sum_congr rfl fun y _ => ?_
  have m : ∀ p q, M (fun w => W (tl w) * d (w 0)) (co p x) (co q y) = M W x y * rh d p q := fun p q => M_prep W d _ _
  rw [sum2]; simp only [m, map_add, map_mul, rh_star]
  have a := rh_sq hd false false; have b := rh_sq hd false true; have c := rh_sq hd true false; have g := rh_sq hd true true
  linear_combination (-1/2 : ℂ) * M W x y * (ψ (co false x) * conj (ψ (co false y)) * a + ψ (co false x) * conj (ψ (co true y)) * b
    + ψ (co true x) * conj (ψ (co false y)) * c + ψ (co true x) * conj (ψ (co true y)) * g)
theorem q_ask {n} {W : T (n+1)} {d} (h : W ∈ Q (n+1)) (hd : Dir d) : (fun w => ∑ a, W (co a w) * d a) ∈ Q n := by
  intro ψ
  obtain ⟨r, hr, e⟩ := h fun w => ψ (tl w) * rh d false (w 0)
  obtain ⟨s, hs, f⟩ := h fun w => ψ (tl w) * rh d true (w 0)
  refine ⟨1/4*(r+s), by positivity, ?_⟩
  push_cast; rw [← e, ← f]; unfold form; rw [sumWW, sumWW, ← sum_add_distrib, mul_sum]
  refine sum_congr rfl fun x _ => ?_; rw [← sum_add_distrib, mul_sum]; refine sum_congr rfl fun y _ => ?_
  have t : ∀ (p : Bool) (z : Bits n), tl (co p z) = z := fun _ _ => rfl
  have t0 : ∀ (p : Bool) (z : Bits n), (co p z : Bits (n+1)) 0 = p := fun _ _ => rfl
  rw [M_ask', sum2, sum2, sum2]; simp only [t, t0, map_mul, rh_star]
  have a := rh_sq hd false false; have b := rh_sq hd false true; have c := rh_sq hd true false; have g := rh_sq hd true true
  linear_combination (-1/4 : ℂ) * ψ x * conj (ψ y) * (M W (co false x) (co false y) * a + M W (co true x) (co false y) * b
    + M W (co false x) (co true y) * c + M W (co true x) (co true y) * g)
theorem q_turn {n} {W : T (n+1)} (h : W ∈ Q (n+1)) : (fun w => hs (w 0) * W (co (hl (w 0)) (tl w))) ∈ Q (n+1) := by
  intro ψ
  obtain ⟨r, hr, e⟩ := h fun w => ψ (co false (tl w)) + cs (w 0) * ψ (co true (tl w))
  refine ⟨1/2*r, by positivity, ?_⟩
  push_cast; rw [← e]; unfold form; rw [sumWW, sumWW, mul_sum]
  refine sum_congr rfl fun x _ => ?_; rw [mul_sum]; refine sum_congr rfl fun y _ => ?_
  have t : ∀ (p : Bool) (z : Bits n), tl (co p z) = z := fun _ _ => rfl
  have t0 : ∀ (p : Bool) (z : Bits n), (co p z : Bits (n+1)) 0 = p := fun _ _ => rfl
  simp only [M_turn, sum2, t, t0, cs, map_add, map_mul, Bool.false_and, Bool.true_and, if_true, Bool.false_eq_true, if_false, map_one, map_neg]; ring
theorem q_compare {n} {W : T n} {i j : Fin n} (h : W ∈ Q n) (hij : i ≠ j) : ∃ V, (∀ b, V b ∈ Q n) ∧ Gentle (-1) i j W V := by
  classical
  let V : Bool → T n := fun b w => if fits i j w then 1/2 * (W w + sb b * sg (-1) (w i) (w j) * W (tw i j w)) else 0
  have g : Gentle (-1) i j W V := by
    constructor
    · intro w hw; simp only [V, if_pos hw, sb]; norm_num; ring
    · intro b w hw
      have hw' : fits i j (tw i j w) := by unfold fits at *; rwa [tw_i, tw_j, ax_fl, ax_fl]
      have s1 : sg (-1) (fl (w i)) (fl (w j)) = sg (-1) (w i) (w j) := by
        unfold fits at hw; revert hw; generalize w i = a, w j = b'; cases a <;> cases b' <;> simp [ax, sg, fl]
      have s2 : (sb b * sg (-1) (w i) (w j))^2 = 1 := by unfold sg sb; split_ifs <;> norm_num
      simp only [V, if_pos hw, if_pos hw', tw_i, tw_j, s1, tw_tw]; linear_combination (-1/2 * W (tw i j w)) * s2
  refine ⟨V, fun b ψ => ?_, g⟩
  obtain ⟨r, hr, e⟩ := h fun x => if (x i != x j) = b then ψ x else 0
  refine ⟨r, hr, ?_⟩; rw [← e]; unfold form; refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  rw [mask hij g (fun b w hw => if_neg hw)]
  by_cases a : (x i != x j) = b <;> by_cases c : (y i != y j) = b <;> simp [a, c]
theorem ev_ask {n} (W : T (n+1)) (d : Fin (n+1) → L → ℝ) : ev W d = ev (fun w => ∑ a, W (co a w) * d 0 a) (tl d) := by
  unfold ev; rw [sumW, sum_comm]; refine sum_congr rfl fun w _ => ?_
  rw [sum_mul]; refine sum_congr rfl fun a _ => ?_; rw [Fin.prod_univ_succ, mul_assoc]; rfl
theorem q_pos : ∀ {n} {W : T n} {d : Fin n → L → ℝ}, W ∈ Q n → (∀ k, Dir (d k)) → 0 ≤ ev W d := by
  intro n; induction n with
  | zero => intro W d h _
            obtain ⟨r, hr, e⟩ := h fun _ => 1
            simp [form, M, Ker] at e; simpa [ev, e] using hr
  | succ n ih => intro W d h hd; rw [ev_ask]; exact ih (q_ask h (hd 0)) fun k => hd k.succ
/-- **Quantum theory obeys the rules.** -/
theorem quantum_world : World (-1) Q :=
  ⟨q_scale, q_prep, q_ask, q_turn, q_compare, q_pos⟩
end Tab
#print axioms Tab.quantum_world
