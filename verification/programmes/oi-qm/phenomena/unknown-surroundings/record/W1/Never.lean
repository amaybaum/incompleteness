import Mathlib
set_option linter.unusedSectionVars false
/-! A reversible world never cleans itself.  n cells, each wrong independently with probability ρ ≤ 1/2.  Apply any one-to-one map Φ to the pattern of
wrong cells: the mean number of wrong cells afterwards is at least nρ, the mean number at the start. -/
namespace Never
open Finset
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- probability of the pattern s -/
noncomputable def w (ρ : ℝ) (s : ι → Bool) : ℝ := ∏ i, if s i then ρ else 1 - ρ
/-- number of wrong cells -/
def num (s : ι → Bool) : ℕ := (univ.filter fun i => s i = true).card
omit [DecidableEq ι] in
theorem w_eq (ρ : ℝ) (s : ι → Bool) : w ρ s = ρ ^ num s * (1 - ρ) ^ (Fintype.card ι - num s) := by
  unfold w num
  rw [prod_ite, prod_const, prod_const]
  congr 2
  have := card_filter_add_card_filter_not (s := (univ : Finset ι)) (fun i => s i = true)
  rw [card_univ] at this; omega
omit [DecidableEq ι] in
theorem num_le (s : ι → Bool) : num s ≤ Fintype.card ι := card_le_univ _
theorem w_anti {ρ : ℝ} (h0 : 0 ≤ ρ) (h : ρ ≤ 1/2) {s s' : ι → Bool} (l : num s ≤ num s') : w ρ s' ≤ w ρ s := by
  rw [w_eq, w_eq]
  have a := num_le s'
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le l
  have e : Fintype.card ι - num s = (Fintype.card ι - num s') + d := by omega
  rw [e, hd, pow_add, pow_add]
  have p : ρ ^ d ≤ (1-ρ) ^ d := pow_le_pow_left₀ h0 (by linarith) d
  have q : 0 ≤ ρ ^ num s * (1-ρ) ^ (Fintype.card ι - (num s + d)) := mul_nonneg (pow_nonneg h0 _) (pow_nonneg (by linarith) _)
  nlinarith [mul_le_mul_of_nonneg_left p q]
theorem total (ρ : ℝ) : ∑ s : ι → Bool, w ρ s = 1 := by
  unfold w
  rw [← Fintype.prod_sum (fun (_ : ι) (b : Bool) => if b then ρ else 1 - ρ)]; simp
/-- **mean number of wrong cells after any reversible evolution ≥ mean number at the start** -/
theorem never_cleaner {ρ : ℝ} (h0 : 0 ≤ ρ) (h : ρ ≤ 1/2) (Φ : Equiv.Perm (ι → Bool)) :
    ∑ s : ι → Bool, w ρ s * num s ≤ ∑ s : ι → Bool, w ρ s * num (Φ s) := by
  have : Antivary (w ρ : (ι → Bool) → ℝ) (fun s => (num s : ℝ)) := by
    intro s s' l; have l2 : (num s : ℝ) < num s' := l; exact w_anti h0 h (Nat.cast_le.1 l2.le)
  exact this.sum_mul_le_sum_mul_comp_perm
/-- the mean at the start is nρ -/
theorem mean_start (ρ : ℝ) : ∑ s : ι → Bool, w ρ s * num s = Fintype.card ι * ρ := by
  have one : ∀ i : ι, ∑ s : ι → Bool, w ρ s * (if s i then 1 else 0) = ρ := by
    intro i
    have : ∀ s : ι → Bool, w ρ s * (if s i then 1 else 0) = ∏ j, (if s j then ρ else 1 - ρ) * (if j = i then (if s j then 1 else 0) else 1) := by
      intro s; rw [prod_mul_distrib]; unfold w; congr 1; simp
    simp only [this]
    rw [← Fintype.prod_sum (fun (j : ι) (b : Bool) => (if b then ρ else 1 - ρ) * (if j = i then (if b then (1:ℝ) else 0) else 1))]
    rw [← mul_prod_erase univ _ (mem_univ i)]
    rw [prod_eq_one]; · simp
    intro j hj; simp [(mem_erase.1 hj).1]
  have n : ∀ s : ι → Bool, (num s : ℝ) = ∑ i, if s i then 1 else 0 := by intro s; unfold num; simp
  simp only [n, mul_sum]
  rw [sum_comm]; simp only [one]; simp
/-- second-order rule on any finite set of cells V: (older, newer) ↦ (newer, older xor f(newer)); f arbitrary (for the rounded rule: 2, 3 or 4 ones) -/
def step {V : Type*} (f : (V → Bool) → V → Bool) : Equiv.Perm (Bool × V → Bool) where
  toFun s := fun p => if p.1 then xor (s (false, p.2)) (f (fun r => s (true, r)) p.2) else s (true, p.2)
  invFun s := fun p => if p.1 then s (false, p.2) else xor (s (true, p.2)) (f (fun r => s (false, r)) p.2)
  left_inv s := by funext ⟨b, r⟩; cases b <;> simp
  right_inv s := by funext ⟨b, r⟩; cases b <;> simp
/-- compare with a background: exclusive or with a fixed pattern -/
def mask {κ : Type*} (b : κ → Bool) : Equiv.Perm (κ → Bool) := ⟨fun s i => xor (s i) (b i), fun s i => xor (s i) (b i), fun s => by funext i; simp, fun s => by funext i; simp⟩
/-- **Any second-order rule, any background, any number of ticks**: world prepared as background + independent wrong cells of density ρ;
mean number of wrong cells on the two slices after t ticks is at least 2|V|ρ. -/
theorem world_never_cleaner {V : Type*} [Fintype V] [DecidableEq V] {ρ : ℝ} (h0 : 0 ≤ ρ) (h : ρ ≤ 1/2) (f : (V → Bool) → V → Bool)
    (B : Bool × V → Bool) (t : ℕ) :
    2 * Fintype.card V * ρ ≤ ∑ s, w ρ s * num (fun p => xor (((step f)^t) (fun q => xor (s q) (B q)) p) (((step f)^t) B p)) := by
  have := never_cleaner h0 h (((mask B).trans ((step f)^t)).trans (mask (((step f)^t) B)))
  rw [mean_start, Fintype.card_prod, Fintype.card_bool] at this
  push_cast at this
  exact this
end Never
#print axioms Never.never_cleaner
#print axioms Never.mean_start
#print axioms Never.world_never_cleaner
