import Tab
/-! LF, file 2: what doesn't fit a gentle comparison becomes 0. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 30000
def one (a : L) : L → ℝ := fun b => if b = a then 1 else 0
/-- yes along +Z (e = 1) or -Z (e = -1) -/
def pZ (e : ℝ) : L → ℝ | no => 1 | Z => e | _ => 0
def pX (e : ℝ) : L → ℝ | no => 1 | X => e | _ => 0
def dd : L → L → ℝ | no => pX (-1) | X => pX 1 | Y => (fun | no => 1 | Y => 1 | _ => 0) | Z => pZ 1
def dz : L → L → ℝ | no => pZ (-1) | _ => pZ 1
noncomputable def cc : L → L → ℝ
  | no, no => 1/2 | no, X => 1/2 | X, no => -1/2 | X, X => 1/2 | Y, no => -1/2 | Y, X => -1/2 | Y, Y => 1 | Z, no => -1/2 | Z, X => -1/2 | Z, Z => 1 | _, _ => 0
noncomputable def cz : L → L → ℝ | no, no => 1/2 | no, Z => 1/2 | Z, no => -1/2 | Z, Z => 1/2 | _, _ => 0
def c1 : L → ℝ | no => 1 | _ => 0

theorem dz_eq (r : L) : ∃ e : ℝ, e^2 = 1 ∧ dz r = pZ e := by
  cases r
  · exact ⟨-1, by norm_num, rfl⟩
  all_goals exact ⟨1, one_pow _, rfl⟩
theorem pZ_dir {e : ℝ} (h : e^2 = 1) : Dir (pZ e) := ⟨rfl, by simp only [pZ]; linarith⟩
theorem dz_dir (r : L) : Dir (dz r) := by obtain ⟨e, h, k⟩ := dz_eq r; rw [k]; exact pZ_dir h
theorem dd_dir (r : L) : Dir (dd r) := by cases r <;> exact ⟨rfl, by simp only [dd, pX, pZ]; norm_num⟩
theorem cd (a b : L) : ∑ s, cc a s * dd s b = if b = a then 1 else 0 := by
  rw [sumL]; cases a <;> cases b <;> simp only [cc, dd, pX, pZ, reduceCtorEq, if_true, if_false] <;> norm_num
theorem czd {a : L} (h : ax a) (b : L) : ∑ s, cz a s * dz s b = if b = a then 1 else 0 := by
  rw [sumL]; rcases h with h | h <;> rw [h] <;> cases b <;> simp only [cz, dz, pZ, reduceCtorEq, if_true, if_false] <;> norm_num
section
variable {n : ℕ} {V : T n} {i j : Fin n} (hij : i ≠ j) {t : ℝ} (ht : t ^ 2 = 1)
  (rep : ∀ w, ax (w i) → ax (w j) → V (tw i j w) = t * V w)
include hij ht rep
/-- answers that contradict the comparison never come, whatever is asked elsewhere -/
theorem wrong {e : ℝ} (he : e ^ 2 = 1) (d : Fin n → L → ℝ) (di : d i = pZ (-(e*t))) (dj : d j = pZ e) : ev V d = 0 := by
  have h : ev V d = -ev V d := by
    conv_lhs => unfold ev; rw [← sum_tw i j]
    unfold ev; rw [← sum_neg_distrib]; refine sum_congr rfl fun w _ => ?_
    rw [split2 hij, split2 hij d w, tw_i, tw_j]
    have r : ∏ k ∈ (univ.erase i).erase j, d k (tw i j w k) = ∏ k ∈ (univ.erase i).erase j, d k (w k) :=
      prod_congr rfl fun k hk => by rw [mem_erase, mem_erase] at hk; simp [tw, hk.1, hk.2.1]
    rw [r, di, dj]
    by_cases a : ax (w i)
    · by_cases b : ax (w j)
      · rw [rep w a b]
        have e1 : pZ (-(e*t)) (fl (w i)) = -(e*t) * pZ (-(e*t)) (w i) := by
          rcases a with a | a <;> rw [a] <;> simp only [pZ, fl]
          · ring
          · linear_combination -(e^2 * ht) - he
        have e2 : pZ e (fl (w j)) = e * pZ e (w j) := by 
            rcases b with b | b <;> rw [b] <;> simp only [pZ, fl]
            · ring
            · linear_combination -he
        rw [e1, e2]; linear_combination (-(V w * pZ (-(e*t)) (w i) * pZ e (w j) * (∏ k ∈ (univ.erase i).erase j, d k (w k)))) * (e^2 * ht + he)
      · have : pZ e (w j) = 0 ∧ pZ e (fl (w j)) = 0 := by revert b; cases w j <;> simp [ax, pZ, fl]
        rw [this.1, this.2]; ring
    · have : pZ (-(e*t)) (w i) = 0 ∧ pZ (-(e*t)) (fl (w i)) = 0 := by revert a; cases w i <;> simp [ax, pZ, fl]
      rw [this.1, this.2]; ring
  linarith
/-- beside a sharp Z answer of j, body i has no X and no Y average -/
theorem side (pos : ∀ d : Fin n → L → ℝ, (∀ k, Dir (d k)) → 0 ≤ ev V d) {e : ℝ} (he : e^2 = 1) (d : Fin n → L → ℝ)
    (hd : ∀ k, Dir (d k)) (dj : d j = pZ e) :
    ev V (Function.update d i (one X)) = 0 ∧ ev V (Function.update d i (one Y)) = 0 := by
  have dj' : ∀ u, Function.update d i u j = pZ e := fun u => by rw [Function.update_of_ne hij.symm, dj]
  have w0 := wrong hij ht rep he (Function.update d i (pZ (-(e*t)))) (Function.update_self ..) (dj' _)
  rw [ev_lin, sumL] at w0; simp only [pZ, zero_mul, one_mul, add_zero] at w0
  refine ball (g0 := ev V (Function.update d i (one no))) (gz := ev V (Function.update d i (one Z))) (q := -(e*t)) ?_ w0 ?_
  · rw [neg_sq, mul_pow, he, ht, one_mul]
  · intro x y z h
    have := pos (Function.update d i (fun | no => 1 | X => x | Y => y | Z => z)) (by
      intro k; by_cases hk : k = i
      · subst hk; rw [Function.update_self]; exact ⟨rfl, h⟩
      · rw [Function.update_of_ne hk]; exact hd k)
    rw [ev_lin, sumL] at this; simp only [one_mul] at this; exact this
/-- **What doesn't fit is gone.** Repetition and non-negative chances in all directions are enough. -/
theorem gone (pos : ∀ d : Fin n → L → ℝ, (∀ k, Dir (d k)) → 0 ≤ ev V d) (w₀ : Word n) (hi : ¬ ax (w₀ i)) (hj : ax (w₀ j)) : V w₀ = 0 := by
  rw [inversion (S := L) V w₀ (fun k => if k = i then c1 else if k = j then cz (w₀ k) else cc (w₀ k))
    (fun k => if k = i then fun _ => one (w₀ i) else if k = j then dz else dd) ?_]
  · refine sum_eq_zero fun s _ => ?_
    have hd : ∀ k, Dir ((fun k => if k = j then dz (s k) else dd (s k)) k) := by
      intro k; dsimp only; split
      · exact dz_dir _
      · exact dd_dir _
    obtain ⟨e, he, dj⟩ := dz_eq (s j)
    have := side hij ht rep pos he (fun k => if k = j then dz (s k) else dd (s k)) hd (by rw [← dj]; exact if_pos rfl)
    have e0 : (fun k => (if k = i then fun _ => one (w₀ i) else if k = j then dz else dd) (s k))
        = Function.update (fun k => if k = j then dz (s k) else dd (s k)) i (one (w₀ i)) := by
      funext k; by_cases hk : k = i
      · subst hk; rw [Function.update_self, if_pos rfl]
      · rw [Function.update_of_ne hk, if_neg hk]; by_cases hk' : k = j
        · rw [if_pos hk', if_pos hk']
        · rw [if_neg hk', if_neg hk']
    rw [e0]
    have : ev V (Function.update (fun k => if k = j then dz (s k) else dd (s k)) i (one (w₀ i))) = 0 := by
      rcases h : w₀ i with _ | _ | _ | _
      · exact absurd (Or.inl h) hi
      · exact this.1
      · exact this.2
      · exact absurd (Or.inr h) hi
    rw [this, mul_zero]
  · intro k b; by_cases hk : k = i
    · rw [hk, if_pos rfl, if_pos rfl, sumL]; simp only [c1, one]; ring
    · simp only [if_neg hk]; by_cases hk' : k = j
      · simp only [if_pos hk']; rw [hk'] ; exact czd hj b
      · simp only [if_neg hk']; exact cd _ b
end
end Tab
