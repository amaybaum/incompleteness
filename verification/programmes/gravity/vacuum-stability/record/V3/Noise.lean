import Mathlib
/-!
Noise on every cell: departure from the uniform law decays geometrically under any reversible update.
-/
open Finset Real
namespace Noise
variable {α β : Type*} [Fintype α] [Fintype β]

/-- departure from uniformity, homogeneous form: for a law of mass 1 this is log|β| minus the entropy -/
noncomputable def D (v : β → ℝ) : ℝ :=
  ∑ y, v y * log (v y) - (∑ y, v y) * log (∑ y, v y) + (∑ y, v y) * log (Fintype.card β)

theorem logsum {x y a b : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : 0 < a) (hb : 0 < b) :
    (x+y) * (log (x+y) - log (a+b)) ≤ x * (log x - log a) + y * (log y - log b) := by
  have key : ∀ {x s a c : ℝ}, 0 ≤ x → 0 < a → 0 < c → x ≤ s → x * (log s - log c) + (x - a * s / c) ≤ x * (log x - log a) := by
    intro x s a c hx ha hc hs
    rcases hx.eq_or_lt with rfl | hx
    · have : 0 ≤ a * s / c := by positivity
      simp; linarith
    · have hs' : 0 < s := lt_of_lt_of_le hx hs
      have h := Real.log_le_sub_one_of_pos (show 0 < a * s / (c * x) by positivity)
      rw [log_div (by positivity) (by positivity), log_mul ha.ne' hs'.ne', log_mul hc.ne' hx.ne'] at h
      have h2 := mul_le_mul_of_nonneg_left h hx.le
      have : x * (a * s / (c * x) - 1) = a * s / c - x := by field_simp
      rw [this] at h2; nlinarith
  have h1 := key hx ha (add_pos ha hb) (show x ≤ x + y by linarith)
  have h2 := key hy hb (add_pos ha hb) (show y ≤ x + y by linarith)
  have h3 : a * (x+y) / (a+b) + b * (x+y) / (a+b) = x + y := by field_simp
  nlinarith

theorem D_add (u v : β → ℝ) (hu : ∀ y, 0 ≤ u y) (hv : ∀ y, 0 ≤ v y) : D (fun y => u y + v y) ≤ D u + D v := by
  rcases (sum_nonneg fun y _ => hu y : 0 ≤ ∑ y, u y).eq_or_lt with h | ha
  · have : ∀ y, u y = 0 := fun y => (sum_eq_zero_iff_of_nonneg fun y _ => hu y).mp h.symm y (mem_univ _)
    simp [D, this]
  rcases (sum_nonneg fun y _ => hv y : 0 ≤ ∑ y, v y).eq_or_lt with h | hb
  · have : ∀ y, v y = 0 := fun y => (sum_eq_zero_iff_of_nonneg fun y _ => hv y).mp h.symm y (mem_univ _)
    simp [D, this]
  have h := sum_le_sum fun y (_ : y ∈ univ) => logsum (hu y) (hv y) ha hb
  simp only [mul_sub, sum_sub_distrib, sum_add_distrib, ← sum_mul] at h
  simp only [D, sum_add_distrib]
  nlinarith

theorem D_smul (c : ℝ) (v : β → ℝ) (hv : ∀ y, 0 ≤ v y) : D (fun y => c * v y) = c * D v := by
  rcases eq_or_ne c 0 with rfl | hc
  · simp [D]
  have e : ∀ x : ℝ, c * x * log (c * x) = c * (x * log x) + c * log c * x := by
    intro x
    rcases eq_or_ne x 0 with rfl | hx
    · simp
    · rw [log_mul hc hx]; ring
  simp only [D, ← mul_sum, e, sum_add_distrib]; ring

theorem D_mix {ι : Type*} (s : Finset ι) (w : ι → ℝ) (f : ι → β → ℝ) (hw : ∀ i, 0 ≤ w i) (hf : ∀ i y, 0 ≤ f i y) :
    D (fun y => ∑ i ∈ s, w i * f i y) ≤ ∑ i ∈ s, w i * D (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [D]
  | insert i s hi ih =>
    simp only [sum_insert hi]
    refine (D_add _ _ (fun y => mul_nonneg (hw i) (hf i y)) (fun y => sum_nonneg fun j _ => mul_nonneg (hw j) (hf j y))).trans ?_
    rw [D_smul _ _ (hf i)]; linarith

/-- chain rule -/
theorem D_chain [Nonempty α] [Nonempty β] (p : α × β → ℝ) :
    D p = D (fun x => ∑ z, p (x,z)) + ∑ x, D (fun z => p (x,z)) := by
  have hc : log ((Fintype.card (α × β) : ℕ) : ℝ) = log (Fintype.card α) + log (Fintype.card β) := by
    rw [Fintype.card_prod, Nat.cast_mul, log_mul] <;> simp
  simp only [D, Fintype.sum_prod_type, hc, sum_add_distrib, sum_sub_distrib, ← sum_mul]; ring

theorem D_equiv (e : α ≃ β) (p : β → ℝ) : D (fun x => p (e x)) = D p := by
  simp only [D, e.sum_comp (fun y => p y * log (p y)), e.sum_comp p, Fintype.card_congr e]

theorem D_le (v : β → ℝ) (hv : ∀ y, 0 ≤ v y) : D v ≤ (∑ y, v y) * log (Fintype.card β) := by
  have : ∑ y, v y * log (v y) ≤ (∑ y, v y) * log (∑ y, v y) := by
    rw [sum_mul]
    refine sum_le_sum fun y _ => ?_
    rcases (hv y).eq_or_lt with h | h
    · simp [← h]
    · exact mul_le_mul_of_nonneg_left (log_le_log h (single_le_sum (fun y _ => hv y) (mem_univ y))) h.le
  unfold D; linarith

/-- a noise kernel: K x x' is the probability that x becomes x' -/
structure Kernel (β : Type*) [Fintype β] where
  k : β → β → ℝ
  nonneg : ∀ x y, 0 ≤ k x y
  sum_one : ∀ x, ∑ y, k x y = 1
def Kernel.app (K : Kernel β) (v : β → ℝ) (y : β) : ℝ := ∑ x, K.k x y * v x
theorem Kernel.app_nonneg (K : Kernel β) (v : β → ℝ) (hv : ∀ y, 0 ≤ v y) (y : β) : 0 ≤ K.app v y :=
  sum_nonneg fun x _ => mul_nonneg (K.nonneg x y) (hv x)
theorem Kernel.app_sum (K : Kernel β) (v : β → ℝ) : ∑ y, K.app v y = ∑ x, v x := by
  unfold Kernel.app; rw [sum_comm]; simp [← sum_mul, K.sum_one]
/-- the kernel brings every law closer to uniform by the factor η -/
def Contracts (K : Kernel β) (η : ℝ) : Prop := ∀ v : β → ℝ, (∀ y, 0 ≤ v y) → D (K.app v) ≤ η * D v

/-- independent noise on two parts -/
def prod (K : Kernel α) (M : Kernel β) : Kernel (α × β) where
  k p q := K.k p.1 q.1 * M.k p.2 q.2
  nonneg p q := mul_nonneg (K.nonneg _ _) (M.nonneg _ _)
  sum_one p := by simp [Fintype.sum_prod_type, ← mul_sum, M.sum_one, K.sum_one]

theorem contracts_prod [Nonempty α] [Nonempty β] (K : Kernel α) (M : Kernel β) (η : ℝ) (h0 : 0 ≤ η)
    (hK : Contracts K η) (hM : Contracts M η) : Contracts (prod K M) η := by
  intro p hp
  let p1 : α → β → ℝ := fun x' z => ∑ x, K.k x x' * p (x,z)
  have hp1 : ∀ x' z, 0 ≤ p1 x' z := fun x' z => sum_nonneg fun x _ => mul_nonneg (K.nonneg _ _) (hp _)
  have e : ∀ x' z', (prod K M).app p (x',z') = M.app (p1 x') z' := by
    intro x' z'
    simp only [Kernel.app, prod, Fintype.sum_prod_type, p1, mul_sum]
    rw [sum_comm]; exact sum_congr rfl fun z _ => sum_congr rfl fun x _ => by ring
  have em : (fun x' => ∑ z', (prod K M).app p (x',z')) = K.app (fun x => ∑ z, p (x,z)) := by
    funext x'
    simp only [e, Kernel.app_sum]
    simp only [p1, Kernel.app, mul_sum]; exact sum_comm
  rw [D_chain, D_chain p, em]
  have h1 := hK (fun x => ∑ z, p (x,z)) (fun x => sum_nonneg fun z _ => hp _)
  have h2 : ∀ x', D (fun z' => (prod K M).app p (x',z')) ≤ η * ∑ x, K.k x x' * D (fun z => p (x,z)) := by
    intro x'
    simp only [e]
    refine (hM (p1 x') (hp1 x')).trans (mul_le_mul_of_nonneg_left ?_ h0)
    exact D_mix univ (fun x => K.k x x') (fun x z => p (x,z)) (fun x => K.nonneg _ _) (fun x z => hp _)
  have h3 := sum_le_sum fun x' (_ : x' ∈ univ) => h2 x'
  have h4 : ∑ x', η * ∑ x, K.k x x' * D (fun z => p (x,z)) = η * ∑ x, D (fun z => p (x,z)) := by
    rw [← mul_sum, sum_comm]; simp [← sum_mul, K.sum_one]
  rw [h4] at h3
  linarith

/-- n cells with alphabet Q each (for the lattice rule Q is the pair older/newer value) -/
def Cells (Q : Type) : ℕ → Type
  | 0 => Unit
  | n+1 => Q × Cells Q n
instance instF (Q : Type) [Fintype Q] : ∀ n, Fintype (Cells Q n)
  | 0 => inferInstanceAs (Fintype Unit)
  | n+1 => letI := instF Q n; inferInstanceAs (Fintype (Q × Cells Q n))
instance instN (Q : Type) [Nonempty Q] : ∀ n, Nonempty (Cells Q n)
  | 0 => inferInstanceAs (Nonempty Unit)
  | n+1 => letI := instN Q n; inferInstanceAs (Nonempty (Q × Cells Q n))
def unitK : Kernel Unit := ⟨fun _ _ => 1, fun _ _ => by norm_num, fun _ => by simp⟩
/-- the same independent noise on every cell -/
def all {Q : Type} [Fintype Q] (K : Kernel Q) : ∀ n, Kernel (Cells Q n)
  | 0 => unitK
  | n+1 => prod K (all K n)

theorem D_unit (v : Unit → ℝ) : D v = 0 := by simp [D]

theorem contracts_all {Q : Type} [Fintype Q] [Nonempty Q] (K : Kernel Q) (η : ℝ) (h0 : 0 ≤ η) (hK : Contracts K η) :
    ∀ n, Contracts (all K n) η
  | 0 => by
    show Contracts unitK η
    intro v _; rw [D_unit, D_unit, mul_zero]
  | n+1 => contracts_prod K (all K n) η h0 hK (contracts_all K η h0 hK n)

theorem card_cells (Q : Type) [Fintype Q] : ∀ n, Fintype.card (Cells Q n) = Fintype.card Q ^ n
  | 0 => by show Fintype.card Unit = _; simp
  | n+1 => by
    show Fintype.card (Q × Cells Q n) = _
    rw [Fintype.card_prod, card_cells Q n, pow_succ, mul_comm]

/-- the law after t ticks: a reversible update φ_t of all cells, then noise on every cell -/
noncomputable def law {Q : Type} [Fintype Q] (K : Kernel Q) (n : ℕ) (φ : ℕ → Cells Q n ≃ Cells Q n) (p : Cells Q n → ℝ) :
    ℕ → Cells Q n → ℝ
  | 0 => p
  | t+1 => (all K n).app (fun x => law K n φ p t ((φ t).symm x))

/-- **No reversible update survives noise that acts everywhere.** Whatever the update, the cells and the preparation,
the departure from the uniform law after t ticks is at most η^t n log|Q|. -/
theorem noise_wins {Q : Type} [Fintype Q] [Nonempty Q] (K : Kernel Q) (η : ℝ) (h0 : 0 ≤ η) (hK : Contracts K η)
    (n : ℕ) (φ : ℕ → Cells Q n ≃ Cells Q n) (p : Cells Q n → ℝ) (hp : ∀ x, 0 ≤ p x) (h1 : ∑ x, p x = 1) (t : ℕ) :
    D (law K n φ p t) ≤ η ^ t * (n * log (Fintype.card Q)) := by
  have hpos : ∀ t x, 0 ≤ law K n φ p t x := by
    intro t; induction t with
    | zero => exact hp
    | succ t ih => exact fun x => Kernel.app_nonneg _ _ (fun y => ih _) x
  induction t with
  | zero =>
    have := D_le p hp
    rw [h1, card_cells] at this
    simpa [law, log_pow] using this
  | succ t ih =>
    calc D (law K n φ p (t+1)) ≤ η * D (fun x => law K n φ p t ((φ t).symm x)) :=
          contracts_all K η h0 hK n _ (fun x => hpos t _)
      _ = η * D (law K n φ p t) := by rw [D_equiv (φ t).symm (law K n φ p t)]
      _ ≤ η * (η ^ t * (n * log (Fintype.card Q))) := mul_le_mul_of_nonneg_left ih h0
      _ = _ := by ring

/-- the simplest noise: with probability ε the cell is replaced by a uniform value -/
noncomputable def erase (Q : Type) [Fintype Q] [Nonempty Q] [DecidableEq Q] (ε : ℝ) (h0 : 0 ≤ ε) (h1 : ε ≤ 1) : Kernel Q where
  k x y := (1-ε) * (if x = y then 1 else 0) + ε * (1 / Fintype.card Q)
  nonneg x y := by
    have : (0:ℝ) ≤ if x = y then 1 else 0 := by split_ifs <;> norm_num
    have h2 : 0 ≤ 1 - ε := by linarith
    positivity
  sum_one x := by
    rw [sum_add_distrib, ← mul_sum, sum_const, card_univ, nsmul_eq_mul]
    have : (Fintype.card Q : ℝ) ≠ 0 := by simp
    simp; field_simp; ring

theorem erase_contracts (Q : Type) [Fintype Q] [Nonempty Q] [DecidableEq Q] (ε : ℝ) (h0 : 0 ≤ ε) (h1 : ε ≤ 1) :
    Contracts (erase Q ε h0 h1) (1-ε) := by
  intro v hv
  have hm : 0 ≤ ∑ x, v x := sum_nonneg fun x _ => hv x
  have e : (erase Q ε h0 h1).app v = fun y => (1-ε) * v y + (ε * (∑ x, v x) / Fintype.card Q) * 1 := by
    funext y
    simp only [Kernel.app, erase, add_mul, sum_add_distrib]
    congr 1
    · simp [mul_assoc, ← mul_sum]
    · rw [← mul_sum]; ring
  have u0 : D (fun _ : Q => (1:ℝ)) = 0 := by simp [D]
  have hc : 0 ≤ ε * (∑ x, v x) / Fintype.card Q := by positivity
  rw [e]
  refine (D_add _ _ (fun y => mul_nonneg (by linarith) (hv y)) (fun _ => by linarith)).trans ?_
  rw [D_smul _ _ hv, D_smul _ _ (fun _ => by norm_num), u0]; simp
end Noise
#print axioms Noise.noise_wins
#print axioms Noise.erase_contracts
