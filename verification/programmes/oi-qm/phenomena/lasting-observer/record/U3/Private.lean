import Mathlib
import Export
/-! U3.  Can a finite observer keep a message for ever that the outside does not have?  No: with errors on every cell the part of the message that is only in
the observer has a finite total over all times. -/
set_option linter.unusedSectionVars false
namespace Private
open Finset Forget Export
variable {M X Y Z E O : Type*} [Fintype M] [Fintype X] [Fintype Y] [Fintype Z] [Fintype E] [Fintype O]

/-- information of M about X; `f m x` = joint weights (total one).  Equals Σ_m p(m) D(p(x|m) ‖ p(x)). -/
noncomputable def G (f : M → X → ℝ) : ℝ := ∑ m, J (f m) - J fun x => ∑ m, f m x

theorem G_nonneg (f : M → X → ℝ) (hf : ∀ m x, 0 ≤ f m x) : 0 ≤ G f := by
  have := marg_le (fun p : M × X => f p.1 p.2) fun p => hf _ _
  unfold G; linarith

theorem G_equiv (e : X ≃ Y) (f : M → Y → ℝ) : G (fun m x => f m (e x)) = G f := by
  unfold G
  rw [← J_equiv e fun y => ∑ m, f m y]; simp only [J_equiv e]

/-- splitting: first X, then Y given X -/
theorem G_chain [Nonempty X] [Nonempty Y] (f : M → X × Y → ℝ) : G f = G (fun m x => ∑ y, f m (x, y)) + ∑ x, G fun m y => f m (x, y) := by
  unfold G
  have a : ∀ m, J (f m) = _ := fun m => chain (f m)
  have b := chain fun p => ∑ m, f m p
  rw [b]; simp only [a, sum_add_distrib, sum_sub_distrib]
  have c : (fun x => ∑ y, ∑ m, f m (x, y)) = fun x => ∑ m, ∑ y, f m (x, y) := by funext x; exact sum_comm
  rw [c, sum_comm (f := fun m x => J fun y => f m (x, y))]; ring

/-- if the message only fixes the weight, there is no information -/
theorem G_scaled (w : M → ℝ) (g : X → ℝ) : G (fun m x => w m * g x) = 0 := by
  unfold G
  have : (fun x => ∑ m, w m * g x) = fun x => (∑ m, w m) * g x := by funext x; rw [sum_mul]
  rw [this, J_smul]; simp only [J_smul, ← sum_mul]; ring

theorem G_smul (c : ℝ) (f : M → X → ℝ) : G (fun m x => c * f m x) = c * G f := by
  unfold G; simp only [J_smul, ← mul_sum]; ring

/-- a noisy reading of X tells no more than X -/
theorem G_read [Nonempty X] [Nonempty Y] (f : M → X → ℝ) (hf : ∀ m x, 0 ≤ f m x) (L : X → Y → ℝ) (h0 : ∀ x y, 0 ≤ L x y) (h1 : ∀ x, ∑ y, L x y = 1) :
    G (fun m y => ∑ x, f m x * L x y) ≤ G f := by
  let h : M → X × Y → ℝ := fun m p => f m p.1 * L p.1 p.2
  have a : G h = G f := by
    rw [G_chain]
    have : ∀ x, G (fun m y => h m (x, y)) = 0 := fun x => G_scaled (fun m => f m x) (L x)
    simp only [this, sum_const_zero, add_zero]
    congr 1; funext m x; show ∑ y, f m x * L x y = _; rw [← mul_sum, h1, mul_one]
  have b : G h = G (fun m y => ∑ x, f m x * L x y) + ∑ y, G fun m x => h m (x, y) := by
    rw [← G_equiv (Equiv.prodComm Y X) h, G_chain]; rfl
  have c : 0 ≤ ∑ y, G fun m x => h m (x, y) := sum_nonneg fun y _ => G_nonneg _ fun m x => mul_nonneg (hf _ _) (h0 _ _)
  linarith

/-- with probability at least δ all of the observer is replaced by a random state -/
structure Blank (δ : ℝ) (K : O → O → ℝ) : Prop where
  pos : 0 ≤ δ
  le : δ ≤ 1
  split : ∃ K' : O → O → ℝ, (∀ x y, 0 ≤ K' x y) ∧ (∀ x, ∑ y, K' x y = 1) ∧ ∀ x y, K x y = (1-δ) * K' x y + δ / Fintype.card O

/-- one round of errors: what is known about M through (outside, observer) shrinks towards what the outside alone knows -/
theorem G_noise [Nonempty E] [Nonempty O] {δ} {K : O → O → ℝ} (h : Blank δ K) (f : M → E × O → ℝ) (hf : ∀ m p, 0 ≤ f m p) :
    G (fun m => onB K (f m)) ≤ (1-δ) * G f + δ * G (fun m e => ∑ o, f m (e, o)) := by
  classical
  obtain ⟨K', k0, k1, ks⟩ := h.split
  have hN : (0:ℝ) < Fintype.card O := by exact_mod_cast Fintype.card_pos
  -- a flag b: true = errors K', false = all random
  let g : M → Bool × (E × O) → ℝ := fun m p => if p.1 then (1-δ) * f m p.2 else δ * ((∑ o, f m (p.2.1, o)) * (1 / Fintype.card O))
  have gn : ∀ m p, 0 ≤ g m p := by
    intro m p
    have a := hf m p.2
    have b : 0 ≤ ∑ o, f m (p.2.1, o) := sum_nonneg fun _ _ => hf _ _
    have c := h.pos; have d : 0 ≤ 1-δ := by linarith [h.le]
    show 0 ≤ if p.1 then _ else _
    split_ifs <;> positivity
  let L : Bool × (E × O) → E × O → ℝ := fun p q => if p.2.1 = q.1 then (if p.1 then K' p.2.2 q.2 else if p.2.2 = q.2 then 1 else 0) else 0
  have L0 : ∀ p q, 0 ≤ L p q := by
    intro p q; show 0 ≤ ite _ _ _
    split_ifs <;> first | exact k0 _ _ | norm_num
  have L1 : ∀ p, ∑ q, L p q = 1 := by
    rintro ⟨b, e, o⟩
    rw [Fintype.sum_prod_type]
    cases b <;> simp [L, k1]
  have R := G_read g gn L L0 L1
  have out : (fun m q => ∑ p, g m p * L p q) = fun m => onB K (f m) := by
    funext m ⟨e, y⟩
    rw [Fintype.sum_prod_type, Fintype.sum_bool, Fintype.sum_prod_type, Fintype.sum_prod_type]
    simp only [g, L, if_true, Bool.false_eq_true, if_false]
    simp only [mul_ite, mul_zero, mul_one]
    rw [sum_comm, sum_comm (s := (univ : Finset E))]
    simp only [sum_ite_eq', mem_univ, if_true]
    show _ = ∑ x, f m (e, x) * K x y
    simp only [ks, mul_add, sum_add_distrib, ← sum_mul]
    congr 1
    · exact sum_congr rfl fun x _ => by ring
    · ring
  rw [out] at R
  refine R.trans (le_of_eq ?_)
  rw [G_chain, Fintype.sum_bool]
  have flag : G (fun m b => ∑ p, g m (b, p)) = 0 := by
    have : (fun m b => ∑ p, g m (b, p)) = fun m b => (∑ p, f m p) * (if b then 1-δ else δ) := by
      funext m b; cases b
      · simp only [g, Bool.false_eq_true, if_false, ← mul_sum]
        rw [Fintype.sum_prod_type, Fintype.sum_prod_type]; simp only [sum_const, card_univ, nsmul_eq_mul]
        rw [mul_comm]; congr 1
        exact sum_congr rfl fun e _ => by field_simp
      · simp only [g, if_true, ← mul_sum]; ring
    rw [this]; exact G_scaled _ _
  have t : G (fun m p => g m (true, p)) = (1-δ) * G f := by simp only [g, if_true]; exact G_smul _ _
  have r : G (fun m p => g m (false, p)) = δ * G (fun m e => ∑ o, f m (e, o)) := by
    simp only [g, Bool.false_eq_true, if_false]
    rw [G_smul (δ) (fun m (p : E × O) => (∑ o, f m (p.1, o)) * (1 / (Fintype.card O : ℝ))), G_chain]
    have z : ∀ e, G (fun m (_ : O) => (∑ o, f m (e, o)) * (1 / (Fintype.card O : ℝ))) = 0 := fun e => G_scaled _ fun _ => _
    simp only [z, sum_const_zero, add_zero]
    congr 2; funext m e; simp only [sum_const, card_univ, nsmul_eq_mul]; field_simp
  rw [flag, t, r]; ring

/-- information about the message in outside and observer together, and in the outside alone, before the errors of tick t -/
noncomputable def both (K : O → O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : M → E × O → ℝ) (t : ℕ) : ℝ := G fun m => world K U (f m) t
noncomputable def outer (K : O → O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : M → E × O → ℝ) (t : ℕ) : ℝ := G fun m e => ∑ o, world K U (f m) t (e, o)
noncomputable def inner (K : O → O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : M → E × O → ℝ) (t : ℕ) : ℝ := G fun m o => ∑ e, world K U (f m) t (e, o)

section run
variable [Nonempty E] [Nonempty O] {κ δ : ℝ} {K : O → O → ℝ} (N : Noise κ K) (B : Blank δ K) (U : ℕ → Equiv.Perm (E × O)) (f : M → E × O → ℝ) (hf : ∀ m p, 0 ≤ f m p)
include N B hf
theorem both_step (t : ℕ) : both K U f (t+1) ≤ (1-δ) * both K U f t + δ * outer K U f t := by
  have := G_noise B (fun m => world K U (f m) t) fun m => world_nonneg N U (f m) (hf m) t
  have e : both K U f (t+1) = G (fun m => onB K (world K U (f m) t)) := G_equiv (U t).symm fun m => onB K (world K U (f m) t)
  rw [e]; exact this
omit B in
theorem outer_le_both (t : ℕ) : outer K U f t ≤ both K U f t := by
  unfold outer both; rw [G_chain fun m => world K U (f m) t]
  exact le_add_of_nonneg_right (sum_nonneg fun e _ => G_nonneg _ fun m _ => world_nonneg N U (f m) (hf m) t _)
omit B in
theorem inner_le_both (t : ℕ) : inner K U f t ≤ both K U f t := by
  unfold inner both
  rw [← G_equiv (Equiv.prodComm O E) fun m => world K U (f m) t, G_chain]
  exact le_add_of_nonneg_right (sum_nonneg fun o _ => G_nonneg _ fun m _ => world_nonneg N U (f m) (hf m) t _)

/-- **B2(iii), no lasting private memory.** The information about M that observer and outside together have and the outside alone has not,
summed over ALL ticks, is at most (information at the start)/δ. -/
theorem private_is_summable (T : ℕ) : δ * ∑ t ∈ range T, (both K U f t - outer K U f t) ≤ both K U f 0 := by
  have : both K U f T + δ * ∑ t ∈ range T, (both K U f t - outer K U f t) ≤ both K U f 0 := by
    induction T with
    | zero => simp
    | succ T ih => rw [sum_range_succ]; have := both_step N B U f hf T; nlinarith
  have z : 0 ≤ both K U f T := G_nonneg _ fun m => world_nonneg N U (f m) (hf m) T
  linarith

/-- If the outside never has more than a, the observer has at most a + (1-δ)^t (start - a) after t ticks -/
theorem private_decays (a : ℝ) (quiet : ∀ t, outer K U f t ≤ a) (t : ℕ) : inner K U f t ≤ a + (1-δ)^t * (both K U f 0 - a) := by
  refine (inner_le_both N U f hf t).trans ?_
  induction t with
  | zero => simp
  | succ t ih =>
    have s := both_step N B U f hf t
    have q := mul_le_mul_of_nonneg_left (quiet t) B.pos
    have r := mul_le_mul_of_nonneg_left ih (show 0 ≤ 1-δ by linarith [B.le])
    rw [pow_succ]; nlinarith
end run

/-- n cells, each replaced by a random value with probability d < 1: δ = d^n -/
theorem cells_blank {A : Type*} [Fintype A] [DecidableEq A] [Nonempty A] {d : ℝ} (h0 : 0 ≤ d) (h1 : d < 1) {n : ℕ} (hn : n ≠ 0) :
    Blank (d^n) (all (fresh A d) n) := by
  have hc : (0:ℝ) < Fintype.card A := by exact_mod_cast Fintype.card_pos
  have lt : d^n < 1 := pow_lt_one₀ h0 h1 hn
  have ne : 1 - d^n ≠ 0 := by linarith
  have N := all_noise (by linarith) (by linarith) (fresh_noise (A := A) h0 h1.le) n
  have card : (Fintype.card (Fin n → A) : ℝ) = (Fintype.card A : ℝ)^n := by simp
  refine ⟨by positivity, lt.le, fun x y => (all (fresh A d) n x y - d^n / Fintype.card (Fin n → A)) / (1 - d^n), fun x y => ?_, fun x => ?_, fun x y => ?_⟩
  · refine div_nonneg (sub_nonneg.2 ?_) (by linarith)
    rw [card, ← div_pow]
    calc (d / Fintype.card A)^n = ∏ _i : Fin n, d / (Fintype.card A : ℝ) := by simp [div_pow]
      _ ≤ _ := prod_le_prod (fun _ _ => by positivity) fun i _ => by
        unfold fresh; have : 0 ≤ 1-d := by linarith
        split_ifs <;> simp <;> linarith
  · have : (Fintype.card (Fin n → A) : ℝ) ≠ 0 := by rw [card]; positivity
    rw [← sum_div, sum_sub_distrib, N.total]
    simp only [sum_const, card_univ, nsmul_eq_mul]
    rw [mul_div_cancel₀ _ this, div_self ne]
  · field_simp; ring

/-- **For n cells.** -/
theorem private_cells {A : Type*} [Fintype A] [DecidableEq A] [Nonempty A] [Nonempty E] {d : ℝ} (h0 : 0 ≤ d) (h1 : d < 1) {n : ℕ} (hn : n ≠ 0)
    (U : ℕ → Equiv.Perm (E × (Fin n → A))) (f : M → E × (Fin n → A) → ℝ) (hf : ∀ m p, 0 ≤ f m p)
    (a : ℝ) (quiet : ∀ t, outer (all (fresh A d) n) U f t ≤ a) (t : ℕ) :
    inner (all (fresh A d) n) U f t ≤ a + (1-d^n)^t * (both (all (fresh A d) n) U f 0 - a) :=
  private_decays (all_noise (by linarith) (by linarith) (fresh_noise (A := A) h0 h1.le) n) (cells_blank h0 h1 hn) U f hf a quiet t
end Private
#print axioms Private.private_is_summable
#print axioms Private.private_decays
#print axioms Private.private_cells
