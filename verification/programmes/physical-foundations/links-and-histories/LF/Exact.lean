import Main
import Model
import Sign
/-! LF, file 9: quantum theory is the largest world of the rules, each quantum table belongs to it, and without comparisons the result fails. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
/-- **Exactly quantum.** Quantum theory obeys the rules, and every world of the rules lies inside it. -/
theorem largest : World (-1) Q ∧ ∀ 𝒲 : ∀ n, Set (T n), World (-1) 𝒲 → ∀ n, 𝒲 n ⊆ Q n :=
  ⟨quantum_world, fun _ h _ _ hW ψ => ⟨_, (any h hW ψ).1, Complex.ext rfl (any h hW ψ).2⟩⟩
theorem complete {n} (x y x' y' : Bits n) : ∑ w : Word n, Ker w y' x' * Ker w x y = if x = x' ∧ y = y' then 2^n else 0 := by
  unfold Ker; simp only [← prod_mul_distrib]; rw [← Fintype.prod_sum (fun k a => si a (y' k) (x' k) * si a (x k) (y k))]
  have l : ∀ p q p' q' : Bool, ∑ a, si a q' p' * si a p q = if p = p' ∧ q = q' then 2 else 0 := by
    intro p q p' q'; rw [sumL]
    cases p <;> cases q <;> cases p' <;> cases q' <;> simp [si, cs] <;> norm_num
  simp only [l]; split
  · next e => simp [e.1, e.2]
  · next e =>
    have : ∃ k, ¬ (x k = x' k ∧ y k = y' k) := by by_contra c; push Not at c; exact e ⟨funext fun k => (c k).1, funext fun k => (c k).2⟩
    obtain ⟨k, hk⟩ := this; exact prod_eq_zero (mem_univ k) (if_neg hk)
open scoped ComplexOrder in
/-- The table of any positive matrix belongs to this world. -/
theorem of_state {n} {W : T n} {ρ : Matrix (Bits n) (Bits n) ℂ} (hρ : ρ.PosSemidef) (hW : ∀ w, (W w : ℂ) = ∑ x, ∑ y, ρ x y * Ker w y x) : W ∈ Q n := by
  have m : ∀ x y, M W x y = 2^n * ρ x y := by
    intro x y; unfold M; simp only [hW, sum_mul]; rw [sum_comm]
    have : ∀ x', ∑ w : Word n, ∑ y', ρ x' y' * Ker w y' x' * Ker w x y = if x = x' then 2^n * ρ x' y else 0 := by
      intro x'; rw [sum_comm]
      have : ∀ y', ∑ w : Word n, ρ x' y' * Ker w y' x' * Ker w x y = if y = y' then (if x = x' then 2^n * ρ x' y' else 0) else 0 := by
        intro y'; simp only [mul_assoc]; rw [← mul_sum, complete]; by_cases a : x = x' <;> by_cases b : y = y' <;> simp [a, b, mul_comm]
      simp only [this, sum_ite_eq, mem_univ, if_true]
    simp only [this, sum_ite_eq, mem_univ, if_true]
  intro ψ
  have p := hρ.dotProduct_mulVec_nonneg (fun x => star (ψ x))
  rw [Complex.nonneg_iff] at p
  refine ⟨_, mul_nonneg (by positivity : (0:ℝ) ≤ 2^n) p.1, ?_⟩
  have e : form W ψ = ((2^n : ℝ) : ℂ) * (star (fun x => star (ψ x)) ⬝ᵥ ρ.mulVec fun x => star (ψ x)) := by
    unfold form; simp only [dotProduct, Matrix.mulVec, mul_sum, m, Pi.star_apply, Complex.star_def, Complex.conj_conj]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_; push_cast; ring
  rw [e, Complex.ofReal_mul]; congr 1; exact Complex.ext rfl p.2.symm

/-- all tables without a negative chance -/
def P (n : ℕ) : Set (T n) := {W | ∀ d : Fin n → L → ℝ, (∀ k, Dir (d k)) → 0 ≤ ev W d}
theorem two_dir {d e : L → ℝ} (hd : Dir d) (he : Dir e) : 0 ≤ ∑ a, d a * e a := by
  rw [sumL, hd.1, he.1]; nlinarith [hd.2, he.2, sq_nonneg (d X + e X), sq_nonneg (d Y + e Y), sq_nonneg (d Z + e Z)]
theorem p_prep {n} {W : T n} {e} (h : W ∈ P n) (he : Dir e) : (fun w => W (tl w) * e (w 0)) ∈ P (n+1) := by
  intro d hd; rw [ev_ask]
  have : ev (fun w => ∑ a, W (tl (co a w)) * e ((co a w : Word (n+1)) 0) * d 0 a) (tl d) = ev W (tl d) * ∑ a, e a * d 0 a := by
    unfold ev; rw [sum_mul]; refine sum_congr rfl fun w _ => ?_
    have : ∑ a, W (tl (co a w)) * e ((co a w : Word (n+1)) 0) * d 0 a = W w * ∑ a, e a * d 0 a := by
      rw [mul_sum]; exact sum_congr rfl fun a _ => mul_assoc _ _ _
    dsimp only; rw [this]; ring
  rw [this]; exact mul_nonneg (h _ fun k => hd k.succ) (two_dir he (hd 0))
theorem p_ask {n} {W : T (n+1)} {e} (h : W ∈ P (n+1)) (he : Dir e) : (fun w => ∑ a, W (co a w) * e a) ∈ P n := by
  intro d hd
  have := h (co e d) (fun k => by refine Fin.cases ?_ ?_ k; exacts [he, hd])
  rw [ev_ask] at this; exact this
theorem p_turn {n} {W : T (n+1)} (h : W ∈ P (n+1)) : (fun w => hs (w 0) * W (co (hl (w 0)) (tl w))) ∈ P (n+1) := by
  intro d hd; rw [ev_ask]
  have := h (co (fun a => hs a * d 0 (hl a)) (tl d)) (fun k => by
    refine Fin.cases ?_ ?_ k
    · exact ⟨by show hs no * d 0 no = 1; rw [(hd 0).1]; simp [hs],
        by show (hs X * d 0 Z)^2 + (hs Y * d 0 Y)^2 + (hs Z * d 0 X)^2 = 1; simp only [hs]; linear_combination (hd 0).2⟩
    · exact fun k => hd k.succ)
  rw [ev_ask] at this
  have e : (fun w => ∑ a, W (co a w) * (co (fun a => hs a * d 0 (hl a)) (tl d) : Fin (n+1) → L → ℝ) 0 a)
      = fun w : Word n => ∑ a, hs ((co a w : Word (n+1)) 0) * W (co (hl ((co a w : Word (n+1)) 0)) (tl (co a w))) * d 0 a := by
    funext w; show ∑ a, W (co a w) * (hs a * d 0 (hl a)) = ∑ a, hs a * W (co (hl a) w) * d 0 a
    rw [sumL, sumL]; simp only [hs, hl]; ring
  rw [e] at this; exact this
/-- two bodies that agree in X, in Y and in Z -/
def twin : T 2 := fun w => if w 0 = w 1 then 1 else 0
theorem twin_P : twin ∈ P 2 := by
  intro d hd; rw [ev_ask, ev_ask]; unfold ev
  rw [Fintype.sum_eq_single (fun k => k.elim0) (fun w hw => absurd (Subsingleton.elim w _) hw), Fin.prod_univ_zero, mul_one]
  have : ∀ b : L, ∑ a, twin (co a (co b fun k => k.elim0)) * d 0 a = d 0 b := by
    intro b; show ∑ a, (if a = b then (1:ℝ) else 0) * d 0 a = d 0 b; simp
  simp only [this]; exact two_dir (hd 0) (hd 1)
/-- twin is no quantum table: "opposite in every letter" would get a negative chance -/
theorem twin_no : twin ∉ Q 2 := by
  intro h
  obtain ⟨r, hr, e⟩ := h fun x => if x 0 = x 1 then 0 else cs (x 0)
  let o : Bits 0 := fun k => k.elim0
  have m : ∀ p q p' q' : Bool, M twin (co p (co q o)) (co p' (co q' o)) = ∑ a, si a p p' * si a q q' := by
    intro p q p' q'; unfold M; rw [sumW]; refine sum_congr rfl fun a _ => ?_; rw [sumW]
    have : ∀ b, ∑ w : Word 0, (twin (co a (co b w)) : ℂ) * Ker (co a (co b w)) (co p (co q o)) (co p' (co q' o)) = if a = b then si a p p' * si b q q' else 0 := by
      intro b; rw [Fintype.sum_eq_single (fun k => k.elim0) (fun w hw => absurd (Subsingleton.elim w _) hw), ker_co, ker_co]
      show ((if a = b then (1:ℝ) else 0 : ℝ) : ℂ) * (si a p p' * (si b q q' * ∏ k : Fin 0, _)) = _
      split <;> simp
    simp only [this, sum_ite_eq, mem_univ, if_true]
  have f : form twin (fun x => if x 0 = x 1 then 0 else cs (x 0)) = -4 := by
    unfold form; rw [sumWW, sumWW, Fintype.sum_eq_single o (fun w hw => absurd (Subsingleton.elim w _) hw), Fintype.sum_eq_single o (fun w hw => absurd (Subsingleton.elim w _) hw)]
    have c : ∀ p q p' q' : Bool, (if (co p (co q o) : Bits 2) 0 = (co p (co q o) : Bits 2) 1 then 0 else cs ((co p (co q o) : Bits 2) 0)) *
        (starRingEnd ℂ) (if (co p' (co q' o) : Bits 2) 0 = (co p' (co q' o) : Bits 2) 1 then 0 else cs ((co p' (co q' o) : Bits 2) 0)) * M twin (co p (co q o)) (co p' (co q' o))
        = (if p = q then 0 else cs p) * (starRingEnd ℂ) (if p' = q' then 0 else cs p') * ∑ a, si a p p' * si a q q' := by
      intro p q p' q'; rw [m]; rfl
    simp only [c, sum2, sumL]; simp [si, cs]; norm_num
  rw [f] at e; have : r = -4 := by exact_mod_cast e.symm
  linarith
/-- **Without comparisons the result fails**: all other rules hold in P, and P has a table that isn't quantum. -/
theorem without_compare : (∀ {n} {W : T n} {r : ℝ}, W ∈ P n → 0 < r → (fun w => r * W w) ∈ P n) ∧
    (∀ {n} {W : T n} {d}, W ∈ P n → Dir d → (fun w => W (tl w) * d (w 0)) ∈ P (n+1)) ∧
    (∀ {n} {W : T (n+1)} {d}, W ∈ P (n+1) → Dir d → (fun w => ∑ a, W (co a w) * d a) ∈ P n) ∧
    (∀ {n} {W : T (n+1)}, W ∈ P (n+1) → (fun w => hs (w 0) * W (co (hl (w 0)) (tl w))) ∈ P (n+1)) ∧ twin ∈ P 2 ∧ twin ∉ Q 2 :=
  ⟨fun h hr d hd => by
    have := mul_nonneg hr.le (h d hd); unfold ev at *; rw [mul_sum] at this; simpa only [mul_assoc] using this,
   p_prep, p_ask, p_turn, twin_P, twin_no⟩
open scoped ComplexOrder in
/-- **All together**, with the sign not given: constant products ±1, and bodies can be prepared. -/
theorem reconstruction {s : ℝ} (hs : s ^ 2 = 1) {𝒲 : ∀ n, Set (T n)} (h : World s 𝒲) (start : (fun _ => 1) ∈ 𝒲 0) :
    s = -1 ∧ ∀ n, ∀ W ∈ 𝒲 n, ∃ ρ : Matrix (Bits n) (Bits n) ℂ, ρ.PosSemidef ∧ ∀ w, (W w : ℂ) = ∑ x, ∑ y, ρ x y * Ker w y x := by
  have k := sign hs h start; subst k; exact ⟨rfl, fun _ _ hW => quantum h hW⟩
open scoped ComplexOrder in
theorem start_Q : (fun _ => 1) ∈ Q 0 := of_state (ρ := 1) Matrix.PosSemidef.one (fun w => by simp [Ker, Matrix.one_apply])
end Tab
#print axioms Tab.reconstruction
#print axioms Tab.start_Q
#print axioms Tab.largest
#print axioms Tab.of_state
#print axioms Tab.without_compare
