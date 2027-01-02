import Mathlib
import Forget
/-! U3.  World = outside E × observer O (finite sets).  One tick: errors on O (independent of everything), then any bijection of E × O.
J = log(number of states) - entropy (natural logarithms), taken from Forget.lean. -/
set_option linter.unusedSectionVars false
namespace Export
open Finset Forget
variable {α β E O M X Y : Type*} [Fintype α] [Fintype β] [Fintype E] [Fintype O] [Fintype M] [Fintype X] [Fintype Y]

/-! ### Small facts -/
theorem J_le_mass (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) : J f ≤ (∑ a, f a) * Real.log (Fintype.card α) := by
  unfold J
  have : ∑ a, f a * Real.log (f a) ≤ ∑ a, f a * Real.log (∑ a, f a) := by
    refine sum_le_sum fun a _ => ?_
    rcases (hf a).eq_or_lt with h | h
    · rw [← h]; simp
    · exact mul_le_mul_of_nonneg_left (Real.log_le_log h (single_le_sum (f := f) (fun _ _ => hf _) (mem_univ a))) h.le
  rw [← sum_mul] at this; linarith

theorem J_nonneg [Nonempty α] (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) : 0 ≤ J f := by
  have hN : (0:ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  set S := ∑ a, f a with hS
  have S0 : 0 ≤ S := sum_nonneg fun a _ => hf a
  rcases S0.eq_or_lt with z | pos
  · have : ∀ a, f a = 0 := fun a => (sum_eq_zero_iff_of_nonneg (fun a _ => hf a)).1 (hS ▸ z.symm) a (mem_univ a)
    simp [J, this]
  have t : ∀ a, f a - S / Fintype.card α ≤ f a * Real.log (f a) - f a * Real.log S + f a * Real.log (Fintype.card α) := by
    intro a
    rcases (hf a).eq_or_lt with h | h
    · rw [← h]; simp; positivity
    · have k := Real.log_le_sub_one_of_pos (show 0 < S / (f a * Fintype.card α) by positivity)
      rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity)] at k
      have k2 := mul_le_mul_of_nonneg_left k h.le
      have e : f a * (S / (f a * Fintype.card α) - 1) = S / Fintype.card α - f a := by field_simp
      rw [e] at k2; nlinarith
  have T := sum_le_sum fun a (_ : a ∈ univ) => t a
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul] at T
  have u : ∑ _a : α, S / (Fintype.card α : ℝ) = S := by simp; field_simp
  rw [u, ← hS] at T
  unfold J; rw [← hS]; linarith

/-- product weights -/
theorem J_prod [Nonempty α] [Nonempty β] (p : α → ℝ) (g : β → ℝ) (p1 : ∑ a, p a = 1) (g1 : ∑ b, g b = 1) :
    J (fun q : α × β => p q.1 * g q.2) = J p + J g := by
  rw [chain]
  have a : (fun a => ∑ b, p a * g b) = p := by funext a; rw [← mul_sum, g1, mul_one]
  have b : ∀ a, J (fun b => p a * g b) = p a * J g := fun a => J_smul _ _
  simp only [a, b, ← sum_mul, p1, one_mul]

/-! ### The world -/
/-- knowledge about the observer alone -/
noncomputable def knowO (f : E × O → ℝ) : ℝ := J fun o => ∑ e, f (e, o)
/-- knowledge about the outside alone -/
noncomputable def knowE (f : E × O → ℝ) : ℝ := J fun e => ∑ o, f (e, o)
/-- knowledge about the observer held by somebody who sees the outside -/
noncomputable def condO (f : E × O → ℝ) : ℝ := ∑ e, J fun o => f (e, o)
/-- entropy -/
noncomputable def H (f : α → ℝ) : ℝ := - ∑ a, f a * Real.log (f a)
theorem J_eq (f : α → ℝ) (one : ∑ a, f a = 1) : J f = Real.log (Fintype.card α) - H f := by unfold J H; rw [one]; simp; ring

noncomputable def world (K : O → O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ) : ℕ → E × O → ℝ
  | 0 => f
  | t+1 => fun s => onB K (world K U f t) ((U t).symm s)

section one
variable {κ : ℝ} {K : O → O → ℝ} (h : Noise κ K) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ) (hf : ∀ p, 0 ≤ f p)
include h hf
theorem world_nonneg : ∀ t s, 0 ≤ world K U f t s
  | 0 => hf
  | t+1 => fun _ => app_nonneg h _ (fun _ => world_nonneg t _) _
omit hf in
theorem world_total : ∀ t, ∑ s, world K U f t s = ∑ s, f s
  | 0 => rfl
  | t+1 => by
    rw [← world_total t]
    show ∑ s, onB K (world K U f t) ((U t).symm s) = _
    rw [(U t).symm.sum_comp (onB K (world K U f t)), Fintype.sum_prod_type, Fintype.sum_prod_type]
    exact sum_congr rfl fun a _ => app_total h fun b => world K U f t (a, b)

/-- one tick loses at least (1-κ) times the knowledge about the observer -/
theorem loss [Nonempty E] [Nonempty O] (t : ℕ) : J (world K U f (t+1)) ≤ J (world K U f t) - (1-κ) * condO (world K U f t) := by
  have A := onB_le h (world K U f t) (world_nonneg h U f hf t)
  have B := chain (world K U f t)
  have C : J (world K U f (t+1)) = J (onB K (world K U f t)) := J_equiv (U t).symm _
  have D : condO (world K U f t) = J (world K U f t) - J (fun a => ∑ b, world K U f t (a, b)) := by unfold condO; linarith
  rw [C, D]; nlinarith

theorem losses [Nonempty E] [Nonempty O] (T : ℕ) : J (world K U f T) + (1-κ) * ∑ t ∈ range T, condO (world K U f t) ≤ J f := by
  induction T with
  | zero => simp [world]
  | succ T ih => rw [sum_range_succ, mul_add]; have := loss h U f hf T; linarith
end one

theorem knowO_le_condO (f : E × O → ℝ) (hf : ∀ p, 0 ≤ f p) : knowO f ≤ condO f := marg_le f hf
theorem condO_nonneg [Nonempty O] (f : E × O → ℝ) (hf : ∀ p, 0 ≤ f p) : 0 ≤ condO f := sum_nonneg fun _ _ => J_nonneg _ fun _ => hf _
theorem condO_le (f : E × O → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) : condO f ≤ Real.log (Fintype.card O) := by
  have : condO f ≤ ∑ e, (∑ o, f (e, o)) * Real.log (Fintype.card O) := sum_le_sum fun e _ => J_le_mass _ fun _ => hf _
  rwa [← sum_mul, ← Fintype.sum_prod_type, one, one_mul] at this

/-- **B1, balance.** Everything is counted, nothing is estimated except the action of the errors. -/
theorem balance [Nonempty E] [Nonempty O] {κ} {K : O → O → ℝ} (h : Noise κ K) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ) (hf : ∀ p, 0 ≤ f p) (T : ℕ) :
    knowE (world K U f T) + condO (world K U f T) + (1-κ) * ∑ t ∈ range T, condO (world K U f t) ≤ knowE f + condO f := by
  have a := losses h U f hf T
  rw [chain (world K U f T), chain f] at a; exact a

/-- **B1.** If the observer is known to at least J0 at every tick, the entropy of the outside rises by at least (1-κ) J0 per tick,
up to one single amount log|O|.  No assumption on correlations between E and O at the start or at the end, none on the size of E. -/
theorem entropy_export [Nonempty E] [Nonempty O] {κ} (k1 : κ ≤ 1) {K : O → O → ℝ} (h : Noise κ K) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ)
    (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (T : ℕ) (J0 : ℝ) (keep : ∀ t < T, J0 ≤ knowO (world K U f t)) :
    T * ((1-κ) * J0) - Real.log (Fintype.card O) ≤ H (fun e => ∑ o, world K U f T (e, o)) - H (fun e => ∑ o, f (e, o)) := by
  have b := balance h U f hf T
  have c := condO_le f hf one
  have d := condO_nonneg (world K U f T) (world_nonneg h U f hf T)
  have e : T * J0 ≤ ∑ t ∈ range T, condO (world K U f t) := by
    have := card_nsmul_le_sum (range T) (fun t => condO (world K U f t)) J0 fun t ht =>
      (keep t (mem_range.1 ht)).trans (knowO_le_condO _ (world_nonneg h U f hf t))
    simpa using this
  have e' := mul_le_mul_of_nonneg_left e (show 0 ≤ 1-κ by linarith)
  have x1 : knowE f = _ := J_eq (fun e => ∑ o, f (e, o)) (by rw [← Fintype.sum_prod_type]; exact one)
  have x2 : knowE (world K U f T) = _ := J_eq (fun e => ∑ o, world K U f T (e, o)) (by rw [← Fintype.sum_prod_type, world_total h, one])
  rw [x1, x2] at b; nlinarith

/-- n two-valued cells, each replaced by a random value with probability d at every tick: at least d(2-d) J0 per tick -/
theorem entropy_export_cells [Nonempty E] {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n : ℕ) (U : ℕ → Equiv.Perm (E × (Fin n → Bool))) (f : E × (Fin n → Bool) → ℝ)
    (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (T : ℕ) (J0 : ℝ) (keep : ∀ t < T, J0 ≤ knowO (world (all (fresh Bool d) n) U f t)) :
    T * (d*(2-d) * J0) - n * Real.log 2 ≤ H (fun e => ∑ o, world (all (fresh Bool d) n) U f T (e, o)) - H (fun e => ∑ o, f (e, o)) := by
  have := entropy_export (κ := (1-d)^2) (by nlinarith) (all_noise (sq_nonneg _) (by nlinarith) (fresh_bool h0 h1) n) U f hf one T J0 keep
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin, Nat.cast_pow, Nat.cast_ofNat, Real.log_pow] at this
  have e : 1 - (1-d)^2 = d*(2-d) := by ring
  rwa [e] at this

/-! ### A message -/
/-- laws p m on the observer, each living on its own set S m (disjoint): the average knowledge is at least log (number of messages) -/
theorem decode_costs [Nonempty M] (p : M → O → ℝ) (hp : ∀ m o, 0 ≤ p m o) (p1 : ∀ m, ∑ o, p m o = 1) (S : M → Finset O)
    (off : ∀ m o, o ∉ S m → p m o = 0) (dis : ∀ m m', m ≠ m' → Disjoint (S m) (S m')) :
    Fintype.card M * Real.log (Fintype.card M) ≤ ∑ m, J (p m) := by
  classical
  have hK : (0:ℝ) < Fintype.card M := by exact_mod_cast Fintype.card_pos
  have hO : 0 < Fintype.card O := by
    obtain ⟨m⟩ := ‹Nonempty M›
    by_contra z
    have : IsEmpty O := Fintype.card_eq_zero_iff.1 (by omega)
    have := p1 m; simp at this
  have hN : (0:ℝ) < Fintype.card O := by exact_mod_cast hO
  set k : ℝ := (Fintype.card M : ℝ)
  set N : ℝ := (Fintype.card O : ℝ)
  have one : ∀ m, Real.log k + 1 - (S m).card * (k/N) ≤ J (p m) := by
    intro m
    have sS : ∑ o ∈ S m, p m o = 1 := by rw [← p1 m]; exact sum_subset (subset_univ _) fun o _ h => off m o h
    have q : ∑ o ∈ S m, p m o * Real.log (p m o) = ∑ o, p m o * Real.log (p m o) := sum_subset (subset_univ _) fun o _ h => by rw [off m o h]; simp
    have t : ∀ o ∈ S m, p m o * Real.log k + p m o - k/N ≤ p m o * Real.log (p m o) + p m o * Real.log N := by
      intro o _
      rcases (hp m o).eq_or_lt with h | h
      · rw [← h]; simp; positivity
      · have a := Real.log_le_sub_one_of_pos (show 0 < k / (p m o * N) by positivity)
        rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity)] at a
        have b := mul_le_mul_of_nonneg_left a h.le
        have e : p m o * (k / (p m o * N) - 1) = k/N - p m o := by field_simp
        rw [e] at b; nlinarith
    have T := sum_le_sum t
    simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul, sS, sum_const, nsmul_eq_mul, q] at T
    unfold J; rw [p1 m]; simp only [Real.log_one]; linarith
  have A := sum_le_sum fun m (_ : m ∈ univ) => one m
  have B : (∑ m, ((S m).card : ℝ)) ≤ N := by
    have : (univ.biUnion S).card = ∑ m, (S m).card := card_biUnion fun m _ m' _ ne => dis m m' ne
    have c : (univ.biUnion S).card ≤ Fintype.card O := card_le_univ _
    rw [this] at c; have c2 : ((∑ m, (S m).card : ℕ) : ℝ) ≤ (Fintype.card O : ℝ) := Nat.cast_le.2 c
    rw [Nat.cast_sum] at c2; exact c2
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul, sum_const, card_univ, nsmul_eq_mul] at A
  have C := mul_le_mul_of_nonneg_right B (show 0 ≤ k/N by positivity)
  have e : N * (k/N) = k := by field_simp
  rw [e] at C; linarith

/-- **B1 for a message.** Whichever of the messages m is prepared, suppose the observer alone shows it at every tick (disjoint sets S t m).
Then, averaged over the messages, the entropy of the outside *given the message* rises by at least (1-κ) log|M| per tick, up to one amount log|O|. -/
theorem message_export [Nonempty E] [Nonempty O] [Nonempty M] {κ} (k1 : κ ≤ 1) {K : O → O → ℝ} (h : Noise κ K) (U : ℕ → Equiv.Perm (E × O))
    (f : M → E × O → ℝ) (hf : ∀ m p, 0 ≤ f m p) (one : ∀ m, ∑ p, f m p = 1) (T : ℕ) (S : ℕ → M → Finset O)
    (dis : ∀ t m m', m ≠ m' → Disjoint (S t m) (S t m')) (shows : ∀ t < T, ∀ m o, o ∉ S t m → ∑ e, world K U (f m) t (e, o) = 0) :
    Fintype.card M * (T * ((1-κ) * Real.log (Fintype.card M)) - Real.log (Fintype.card O)) ≤
      ∑ m, (H (fun e => ∑ o, world K U (f m) T (e, o)) - H (fun e => ∑ o, f m (e, o))) := by
  have b : ∀ m, (1-κ) * ∑ t ∈ range T, condO (world K U (f m) t) - Real.log (Fintype.card O) ≤
      H (fun e => ∑ o, world K U (f m) T (e, o)) - H (fun e => ∑ o, f m (e, o)) := by
    intro m
    have b := balance h U (f m) (hf m) T
    have c := condO_le (f m) (hf m) (one m)
    have d := condO_nonneg (world K U (f m) T) (world_nonneg h U (f m) (hf m) T)
    have x1 : knowE (f m) = _ := J_eq (fun e => ∑ o, f m (e, o)) (by rw [← Fintype.sum_prod_type]; exact one m)
    have x2 : knowE (world K U (f m) T) = _ := J_eq (fun e => ∑ o, world K U (f m) T (e, o)) (by rw [← Fintype.sum_prod_type, world_total h, one])
    rw [x1, x2] at b; linarith
  refine le_trans ?_ (sum_le_sum fun m _ => b m)
  rw [sum_sub_distrib, ← mul_sum, sum_comm]
  have c : ∀ t ∈ range T, Fintype.card M * Real.log (Fintype.card M) ≤ ∑ m, condO (world K U (f m) t) := by
    intro t ht
    refine (decode_costs (fun m o => ∑ e, world K U (f m) t (e, o)) (fun m o => sum_nonneg fun _ _ => world_nonneg h U (f m) (hf m) t _) (fun m => ?_) (S t)
      (shows t (mem_range.1 ht)) (dis t)).trans (sum_le_sum fun m _ => knowO_le_condO _ (world_nonneg h U (f m) (hf m) t))
    rw [← Fintype.sum_prod_type_right, world_total h, one]
  have d := card_nsmul_le_sum (range T) _ _ c
  have d' := mul_le_mul_of_nonneg_left d (show 0 ≤ 1-κ by linarith)
  simp only [card_range, nsmul_eq_mul, sum_const, card_univ] at d' ⊢
  linarith
end Export
#print axioms Export.message_export
#print axioms Export.balance
#print axioms Export.entropy_export
#print axioms Export.entropy_export_cells
