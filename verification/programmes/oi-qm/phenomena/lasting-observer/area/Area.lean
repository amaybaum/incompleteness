import Mathlib
/-! Y1. Noise on every cell of a finite observer: all knowledge decays, whatever reversible second-order law runs, whatever order is supplied from outside,
    as long as the outside does not react.   `f` : a law (nonnegative weights) of the two slices.   J = log(number of states) - entropy, for total weight 1. -/
set_option linter.unusedSectionVars false
namespace Forget
open Finset
variable {α β A : Type*} [Fintype α] [Fintype β]

/-- knowledge about α contained in the weights f (natural log); for total weight 1 it is log |α| minus the entropy -/
noncomputable def J (f : α → ℝ) : ℝ := ∑ a, f a * Real.log (f a) - (∑ a, f a) * Real.log (∑ a, f a) + (∑ a, f a) * Real.log (Fintype.card α)

theorem J_equiv (e : α ≃ β) (f : β → ℝ) : J (fun a => f (e a)) = J f := by
  unfold J
  rw [e.sum_comp f, e.sum_comp (fun b => f b * Real.log (f b)), Fintype.card_congr e]

/-- chain rule: first half, then the second half given the first -/
theorem chain [Nonempty α] [Nonempty β] (f : α × β → ℝ) : J f = J (fun a => ∑ b, f (a, b)) + ∑ a, J (fun b => f (a, b)) := by
  unfold J
  have h1 : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h2 : (Fintype.card β : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [Fintype.sum_prod_type, Fintype.card_prod, Nat.cast_mul, Real.log_mul h1 h2, sum_add_distrib, sum_sub_distrib, ← sum_mul]
  ring

theorem gibbs1 {x s y t : ℝ} (hx : 0 ≤ x) (hs : x ≤ s) (hy : x ≤ y) (ht : y ≤ t) :
    x - s * y / t ≤ x * Real.log x - x * Real.log s - x * Real.log y + x * Real.log t := by
  rcases hx.eq_or_lt with rfl | hx
  · have : 0 ≤ s * y / t := div_nonneg (mul_nonneg hs hy) (hy.trans ht)
    simp; linarith
  · have hs' := hx.trans_le hs; have hy' := hx.trans_le hy; have ht' := hy'.trans_le ht
    have k := Real.log_le_sub_one_of_pos (show 0 < s * y / (x * t) by positivity)
    rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity)] at k
    have := mul_le_mul_of_nonneg_left k hx.le
    have e : x * (s * y / (x * t) - 1) = s * y / t - x := by field_simp
    rw [e] at this; nlinarith

/-- forgetting the first half does not add knowledge -/
theorem marg_le (f : α × β → ℝ) (hf : ∀ p, 0 ≤ f p) : J (fun b => ∑ a, f (a, b)) ≤ ∑ a, J (fun b => f (a, b)) := by
  set S := ∑ a, ∑ b, f (a, b) with hS
  have hS' : ∑ b, ∑ a, f (a, b) = S := sum_comm
  have t : ∀ a b, f (a, b) - (∑ b', f (a, b')) * (∑ a', f (a', b)) / S ≤
      f (a, b) * Real.log (f (a, b)) - f (a, b) * Real.log (∑ b', f (a, b')) - f (a, b) * Real.log (∑ a', f (a', b)) + f (a, b) * Real.log S := by
    intro a b
    refine gibbs1 (hf _) (single_le_sum (f := fun b' => f (a, b')) (fun _ _ => hf _) (mem_univ b)) (single_le_sum (f := fun a' => f (a', b)) (fun _ _ => hf _) (mem_univ a)) ?_
    rw [← hS']; exact single_le_sum (f := fun b' => ∑ a', f (a', b')) (fun _ _ => sum_nonneg fun _ _ => hf _) (mem_univ b)
  have T := sum_le_sum fun a (_ : a ∈ univ) => sum_le_sum fun b (_ : b ∈ univ) => t a b
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_div, ← mul_sum] at T
  rw [hS', ← hS, mul_div_assoc] at T
  have z : S * (S / S) = S := by by_cases h : S = 0 <;> simp [h]
  rw [z] at T
  have c : ∑ a, ∑ b, f (a, b) * Real.log (∑ a', f (a', b)) = ∑ b, (∑ a, f (a, b)) * Real.log (∑ a', f (a', b)) := by
    rw [sum_comm]; simp only [sum_mul]
  rw [c] at T
  unfold J
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul]
  rw [hS', ← hS]; linarith

/-- a noise: x becomes y with probability k x y -/
def app (k : α → α → ℝ) (f : α → ℝ) (y : α) : ℝ := ∑ x, f x * k x y
structure Noise (κ : ℝ) (k : α → α → ℝ) : Prop where
  nonneg : ∀ x y, 0 ≤ k x y
  total : ∀ x, ∑ y, k x y = 1
  decay : ∀ f : α → ℝ, (∀ x, 0 ≤ f x) → J (app k f) ≤ κ * J f

theorem app_nonneg {κ} {k : α → α → ℝ} (h : Noise κ k) (f : α → ℝ) (hf : ∀ x, 0 ≤ f x) (y) : 0 ≤ app k f y :=
  sum_nonneg fun x _ => mul_nonneg (hf x) (h.nonneg x y)
theorem app_total {κ} {k : α → α → ℝ} (h : Noise κ k) (f : α → ℝ) : ∑ y, app k f y = ∑ x, f x := by
  unfold app; rw [sum_comm]; simp [← mul_sum, h.total]

/-- noise on the second half only -/
def onB (k : β → β → ℝ) (f : α × β → ℝ) (p : α × β) : ℝ := app k (fun b => f (p.1, b)) p.2

/-- noise on the second half: knowledge drops, except for what is known about the first half alone -/
theorem onB_le [Nonempty α] [Nonempty β] {κ} {k : β → β → ℝ} (h : Noise κ k) (f : α × β → ℝ) (hf : ∀ p, 0 ≤ f p) :
    J (onB k f) ≤ κ * J f + (1 - κ) * J (fun a => ∑ b, f (a, b)) := by
  rw [chain (onB k f), chain f]
  have e : (fun a => ∑ b, onB k f (a, b)) = fun a => ∑ b, f (a, b) := by
    funext a; exact app_total h (fun b => f (a, b))
  have d : ∑ a, J (fun b => onB k f (a, b)) ≤ ∑ a, κ * J (fun b => f (a, b)) := sum_le_sum fun a _ => h.decay (fun b => f (a, b)) fun _ => hf _
  rw [← mul_sum] at d; rw [e]; nlinarith
/-- and what is known about the noisy half alone drops by the full factor -/
theorem margB_le {κ} (hκ : 0 ≤ κ) {k : β → β → ℝ} (h : Noise κ k) (f : α × β → ℝ) (hf : ∀ p, 0 ≤ f p) :
    J (fun b => ∑ a, onB k f (a, b)) ≤ κ * ∑ a, J (fun b => f (a, b)) := by
  have e : (fun b => ∑ a, onB k f (a, b)) = app k (fun b => ∑ a, f (a, b)) := by
    funext b; unfold onB app; rw [sum_comm]; simp [sum_mul]
  rw [e]
  exact (h.decay _ fun _ => sum_nonneg fun _ _ => hf _).trans (mul_le_mul_of_nonneg_left (marg_le f hf) hκ)

/-- **Tensor step and two-tick step in one.** Two halves are hit one after the other; in between the law may be rearranged by any bijection that lets the
half already hit steer the other one. -/
theorem two_steps [Nonempty α] [Nonempty β] {κ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) {k : β → β → ℝ} {l : α → α → ℝ} (hk : Noise κ k) (hl : Noise κ l)
    (σ : β → Equiv.Perm α) (f : α × β → ℝ) (hf : ∀ p, 0 ≤ f p) :
    J (onB l (fun q : β × α => onB k f ((σ q.1).symm q.2, q.1))) ≤ κ * J f := by
  have hg : ∀ q : β × α, 0 ≤ onB k f ((σ q.1).symm q.2, q.1) := fun q => app_nonneg hk _ (fun _ => hf _) _
  have A := onB_le hl (fun q : β × α => onB k f ((σ q.1).symm q.2, q.1)) hg
  let e : β × α ≃ α × β := { toFun := fun q => ((σ q.1).symm q.2, q.1), invFun := fun p => (p.2, σ p.2 p.1), left_inv := fun q => by simp, right_inv := fun p => by simp }
  have E : J (fun q : β × α => onB k f ((σ q.1).symm q.2, q.1)) = J (onB k f) := J_equiv e (onB k f)
  have M : (fun b => ∑ a, onB k f ((σ b).symm a, b)) = fun b => ∑ a, onB k f (a, b) := by
    funext b; exact (σ b).symm.sum_comp fun a => onB k f (a, b)
  rw [E] at A; simp only at A; rw [M] at A
  have B := margB_le h0 hk f hf
  have C : J (onB k f) ≤ J (fun a => ∑ b, f (a, b)) + κ * ∑ a, J (fun b => f (a, b)) := by
    have := onB_le hk f hf; rw [chain f] at this; nlinarith
  rw [chain f]
  have p1 := mul_le_mul_of_nonneg_left C h0
  have p2 := mul_le_mul_of_nonneg_left B (sub_nonneg.mpr h1)
  nlinarith

/-! ### The noise: each value is replaced by a uniform one with probability d -/
theorem J_const [Nonempty α] (c : ℝ) : J (fun _ : α => c) = 0 := by
  unfold J
  have h1 : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  by_cases hc : c = 0
  · simp [hc]
  · simp only [sum_const, card_univ, nsmul_eq_mul]; rw [Real.log_mul h1 hc]; ring
theorem J_smul (c : ℝ) (f : α → ℝ) : J (fun a => c * f a) = c * J f := by
  by_cases hc : c = 0
  · simp [hc, J]
  unfold J
  simp only [← mul_sum]
  have t : ∀ x : ℝ, c * x * Real.log (c * x) = c * x * Real.log c + c * (x * Real.log x) := by
    intro x; by_cases hx : x = 0
    · simp [hx]
    · rw [Real.log_mul hc hx]; ring
  simp only [t, sum_add_distrib, ← mul_sum, ← sum_mul]; ring

noncomputable def fresh (A : Type*) [Fintype A] [DecidableEq A] (d : ℝ) (x y : A) : ℝ := (1 - d) * (if x = y then 1 else 0) + d / Fintype.card A
theorem fresh_noise [Fintype A] [DecidableEq A] [Nonempty A] {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) : Noise (1 - d) (fresh A d) := by
  have hc : (Fintype.card A : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  refine ⟨fun x y => ?_, fun x => ?_, fun f hf => ?_⟩
  · unfold fresh; have : 0 ≤ 1 - d := by linarith
    split_ifs <;> positivity
  · unfold fresh; simp [sum_add_distrib]; field_simp; ring
  · let g : Bool × A → ℝ := fun p => if p.1 then (1 - d) * f p.2 else d * (∑ x, f x) / Fintype.card A
    have hg : ∀ p, 0 ≤ g p := by
      intro p; have : 0 ≤ ∑ x, f x := sum_nonneg fun _ _ => hf _
      have := hf p.2; have : 0 ≤ 1 - d := by linarith
      show 0 ≤ if p.1 then (1 - d) * f p.2 else d * (∑ x, f x) / Fintype.card A
      split_ifs <;> positivity
    have m := marg_le g hg
    have e : (fun b => ∑ a, g (a, b)) = app (fresh A d) f := by
      funext y; simp only [Fintype.sum_bool, g, app, fresh]
      simp [mul_add, sum_add_distrib, ← sum_mul]; ring
    rw [e, Fintype.sum_bool] at m
    simp only [g, if_true, Bool.false_eq_true, if_false] at m
    rwa [J_const, J_smul, add_zero] at m

/-- independent noise on n cells -/
def all (k : A → A → ℝ) (n : ℕ) (x y : Fin n → A) : ℝ := ∏ i, k (x i) (y i)
theorem all_noise [Fintype A] [Nonempty A] {κ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) {k : A → A → ℝ} (h : Noise κ k) (n : ℕ) : Noise κ (all k n) := by
  classical
  induction n with
  | zero =>
    refine ⟨fun x y => by simp [all], fun x => by simp [all], fun f _ => ?_⟩
    have : ∀ g : (Fin 0 → A) → ℝ, J g = 0 := by intro g; simp [J]
    rw [this, this, mul_zero]
  | succ n ih =>
    refine ⟨fun x y => prod_nonneg fun i _ => h.nonneg _ _, fun x => ?_, fun f hf => ?_⟩
    · unfold all; rw [← Fintype.prod_sum (fun i y => k (x i) y)]; simp [h.total]
    · let c : A × (Fin n → A) ≃ (Fin (n+1) → A) := Fin.consEquiv (fun _ => A)
      let c' : (Fin n → A) × A ≃ (Fin (n+1) → A) := (Equiv.prodComm _ _).trans c
      have T := two_steps h0 h1 (α := A) (β := Fin n → A) ih h (fun _ => Equiv.refl _) (fun p => f (c p)) (fun _ => hf _)
      rw [J_equiv c f] at T
      rw [← J_equiv c' (app (all k (n+1)) f)]
      refine le_of_eq_of_le (congrArg J ?_) T
      funext ⟨y, a⟩
      show app (all k (n+1)) f (Fin.cons a y) = _
      simp only [app, onB, Equiv.refl_symm, Equiv.refl_apply]
      rw [← c.sum_comp, Fintype.sum_prod_type]
      refine sum_congr rfl fun a' _ => ?_
      rw [sum_mul]; refine sum_congr rfl fun y' _ => ?_
      have : all k (n+1) (c (a', y')) (Fin.cons a y) = k a' a * all k n y' y := by
        unfold all; rw [Fin.prod_univ_succ]; simp [c, Fin.consEquiv]
      rw [this]; ring

/-! ### The law of the two slices of n cells under any second-order law and noise -/
/-- one tick: (older u, newer v) ↦ (v, σ v u with noise). `σ v` is any permutation of the slices, chosen by the newer slice. -/
noncomputable def tick {V : Type*} [Fintype V] (K : V → V → ℝ) (σ : V → Equiv.Perm V) (f : V × V → ℝ) : V × V → ℝ :=
  onB K fun q => f ((σ q.1).symm q.2, q.1)
noncomputable def run {V : Type*} [Fintype V] (K : V → V → ℝ) (σ : ℕ → V → Equiv.Perm V) (f : V × V → ℝ) : ℕ → V × V → ℝ
  | 0 => f
  | t+1 => tick K (σ t) (run K σ f t)
theorem tick_nonneg {V : Type*} [Fintype V] {κ} {K : V → V → ℝ} (h : Noise κ K) (σ) (f : V × V → ℝ) (hf : ∀ p, 0 ≤ f p) (p) : 0 ≤ tick K σ f p :=
  app_nonneg h _ (fun _ => hf _) _
theorem tick2 {V : Type*} [Fintype V] [Nonempty V] {κ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) {K : V → V → ℝ} (h : Noise κ K) (σ τ : V → Equiv.Perm V)
    (f : V × V → ℝ) (hf : ∀ p, 0 ≤ f p) : J (tick K τ (tick K σ f)) ≤ κ * J f := by
  have T := two_steps h0 h1 h h τ (fun q : V × V => f ((σ q.1).symm q.2, q.1)) (fun _ => hf _)
  let e : V × V ≃ V × V := { toFun := fun q => ((σ q.1).symm q.2, q.1), invFun := fun p => (p.2, σ p.2 p.1), left_inv := fun q => by simp, right_inv := fun p => by simp }
  have E : J (fun q : V × V => f ((σ q.1).symm q.2, q.1)) = J f := J_equiv e f
  rw [E] at T
  exact T

theorem run_nonneg {V : Type*} [Fintype V] {κ} {K : V → V → ℝ} (h : Noise κ K) (σ) (f : V × V → ℝ) (hf : ∀ p, 0 ≤ f p) : ∀ t p, 0 ≤ run K σ f t p
  | 0 => hf
  | t+1 => tick_nonneg h _ _ (run_nonneg h σ f hf t)
theorem run_total {V : Type*} [Fintype V] {κ} {K : V → V → ℝ} (h : Noise κ K) (σ) (f : V × V → ℝ) : ∀ t, ∑ p, run K σ f t p = ∑ p, f p
  | 0 => rfl
  | t+1 => by
    rw [← run_total h σ f t]
    let e : V × V ≃ V × V := { toFun := fun q => ((σ t q.1).symm q.2, q.1), invFun := fun p => (p.2, σ t p.2 p.1), left_inv := fun q => by simp, right_inv := fun p => by simp }
    rw [← e.sum_comp (run K σ f t)]
    show ∑ p : V × V, onB K (fun q => run K σ f t (e q)) p = _
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
    exact sum_congr rfl fun a _ => app_total h (fun b => run K σ f t (e (a, b)))

theorem J_le_max [Nonempty α] (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) (one : ∑ a, f a = 1) : J f ≤ Real.log (Fintype.card α) := by
  unfold J; rw [one]
  have : ∑ a, f a * Real.log (f a) ≤ 0 := sum_nonpos fun a _ => by
    have : f a ≤ 1 := one ▸ single_le_sum (f := f) (fun _ _ => hf _) (mem_univ a)
    exact mul_nonpos_of_nonneg_of_nonpos (hf a) (Real.log_nonpos (hf a) this)
  simp; linarith

/-- **Everything is forgotten in a time of order log(size).** n cells, finite set of values A, both slices.  σ t : any second-order reversible law, different at
every tick if one likes (all prescribed incoming values are allowed).  Every written value is replaced by a random one with probability d.
After 2m ticks at most (1-d)^m · 2 n log|A| of knowledge about the two slices is left, from every preparation. -/
theorem forget [Fintype A] [DecidableEq A] [Nonempty A] {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) (n : ℕ) (σ : ℕ → (Fin n → A) → Equiv.Perm (Fin n → A))
    (f : (Fin n → A) × (Fin n → A) → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (run (all (fresh A d) n) σ f (2*m)) ≤ (1 - d)^m * (2 * n * Real.log (Fintype.card A)) := by
  have N := all_noise (by linarith) (by linarith) (fresh_noise (A := A) h0 h1) n
  induction m with
  | zero =>
    refine (J_le_max f hf one).trans (le_of_eq ?_)
    simp [Fintype.card_prod]; rw [← pow_add, Real.log_pow]; push_cast; ring
  | succ m ih =>
    have k := tick2 (by linarith) (by linarith) N (σ (2*m)) (σ (2*m+1)) (run (all (fresh A d) n) σ f (2*m)) (run_nonneg N σ f hf _)
    have := mul_le_mul_of_nonneg_left ih (show 0 ≤ 1 - d by linarith)
    rw [pow_succ]; calc _ ≤ _ := k
      _ ≤ _ := this
      _ = _ := by ring

/-- knowledge needed for a certain answer: weights that live on at most half of the states carry at least log 2 -/
theorem half_costs (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) (one : ∑ a, f a = 1) (S : Finset α) (off : ∀ a, a ∉ S → f a = 0)
    (half : 2 * S.card ≤ Fintype.card α) : Real.log 2 ≤ J f := by
  have sS : ∑ a ∈ S, f a = 1 := by rw [← one]; exact sum_subset (subset_univ S) fun a _ h => off a h
  have ne : S.Nonempty := by by_contra h; rw [not_nonempty_iff_eq_empty] at h; simp [h] at sS
  have cS : (0:ℝ) < S.card := by exact_mod_cast ne.card_pos
  have t : ∀ a ∈ S, f a - 1 / S.card ≤ f a * Real.log (f a) + f a * Real.log S.card := by
    intro a _
    rcases (hf a).eq_or_lt with h | h
    · rw [← h]; simp
    · have k := Real.log_le_sub_one_of_pos (show 0 < 1 / (f a * S.card) by positivity)
      rw [one_div, Real.log_inv, Real.log_mul (by positivity) (by positivity)] at k
      have := mul_le_mul_of_nonneg_left k h.le
      have e : f a * ((f a * S.card)⁻¹ - 1) = 1 / S.card - f a := by field_simp
      rw [e] at this; nlinarith
  have T := sum_le_sum t
  rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, sS] at T
  have : ∑ a ∈ S, (1:ℝ) / S.card = 1 := by simp; field_simp
  rw [this] at T
  have q : ∑ a ∈ S, f a * Real.log (f a) = ∑ a, f a * Real.log (f a) := sum_subset (subset_univ S) fun a _ h => by rw [off a h]; simp
  rw [q] at T
  have L : Real.log 2 + Real.log S.card ≤ Real.log (Fintype.card α) := by
    rw [← Real.log_mul (by norm_num) cS.ne']; exact Real.log_le_log (by positivity) (by exact_mod_cast half)
  unfold J; rw [one]; simp; linarith

/-- **How long can n cells keep one bit?**  Two preparations f, g; if after 2m ticks some decoder (set S) still tells them apart with certainty, then
log 2 ≤ (1-d)^m · 2 n log|A|, i.e. m ≤ log(2 n log|A| / log 2) / d. -/
theorem one_bit [Fintype A] [DecidableEq A] [Nonempty A] {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) (n : ℕ) (σ : ℕ → (Fin n → A) → Equiv.Perm (Fin n → A))
    (f g : (Fin n → A) × (Fin n → A) → ℝ) (hf : ∀ p, 0 ≤ f p) (hg : ∀ p, 0 ≤ g p) (f1 : ∑ p, f p = 1) (g1 : ∑ p, g p = 1) (m : ℕ)
    (S : Finset ((Fin n → A) × (Fin n → A))) (yes : ∀ p, p ∉ S → run (all (fresh A d) n) σ f (2*m) p = 0)
    (no : ∀ p ∈ S, run (all (fresh A d) n) σ g (2*m) p = 0) : Real.log 2 ≤ (1 - d)^m * (2 * n * Real.log (Fintype.card A)) := by
  have N := all_noise (by linarith) (by linarith) (fresh_noise (A := A) h0 h1) n
  by_cases c : 2 * S.card ≤ Fintype.card ((Fin n → A) × (Fin n → A))
  · exact (half_costs _ (run_nonneg N σ f hf _) (by rw [run_total N, f1]) S yes c).trans (forget h0 h1 n σ f hf f1 m)
  · refine (half_costs _ (run_nonneg N σ g hg _) (by rw [run_total N, g1]) Sᶜ (fun p hp => no p (by simpa using hp)) ?_).trans (forget h0 h1 n σ g hg g1 m)
    rw [card_compl]; omega

/-! ### Two values: the sharp factor (1-d)^2 -/
noncomputable def D2 (x : ℝ) : ℝ := (1+x) * Real.log (1+x) + (1-x) * Real.log (1-x)
theorem D2_sum {x : ℝ} (h : |x| < 1) : HasSum (fun k : ℕ => x^(2*k+2) / ((2*k+1)*(k+1))) (D2 x) := by
  have hx2 : |x^2| < 1 := by rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg x) h two_ne_zero
  obtain ⟨l, r⟩ := abs_lt.mp h
  have a := (Real.hasSum_log_sub_log_of_abs_lt_one h).mul_left x
  have b := (Real.hasSum_pow_div_log_of_abs_lt_one hx2).neg
  have c := a.add b
  have v : x * (Real.log (1 + x) - Real.log (1 - x)) + - -Real.log (1 - x ^ 2) = D2 x := by
    have : 1 - x^2 = (1+x)*(1-x) := by ring
    rw [this, Real.log_mul (by linarith) (by linarith)]; unfold D2; ring
  rw [v] at c
  have e : (fun k : ℕ => x^(2*k+2) / ((2*k+1)*(k+1))) = fun b : ℕ => x * (2 * (1 / (2 * (b:ℝ) + 1)) * x ^ (2 * b + 1)) + -((x ^ 2) ^ (b + 1) / ((b:ℝ) + 1)) := by
   funext k
   have : (2*(k:ℝ)+1) ≠ 0 := by positivity
   have : ((k:ℝ)+1) ≠ 0 := by positivity
   field_simp; ring
  rw [e]; exact c
theorem D2_scale {ρ x : ℝ} (r0 : 0 ≤ ρ) (r1 : ρ < 1) (hx : |x| ≤ 1) : D2 (ρ * x) ≤ ρ^2 * D2 x := by
  have open' : ∀ y : ℝ, |y| < 1 → D2 (ρ*y) ≤ ρ^2 * D2 y := by
    intro y hy
    have h1 : |ρ*y| < 1 := by rw [abs_mul, abs_of_nonneg r0]; nlinarith [abs_nonneg y]
    refine hasSum_le (fun k => ?_) (D2_sum h1) ((D2_sum hy).mul_left (ρ^2))
    rw [← mul_div_assoc, mul_pow]
    refine div_le_div_of_nonneg_right ?_ (by positivity)
    refine mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one r0 r1.le (by omega)) ?_
    rw [show 2*k+2 = 2*(k+1) by ring, pow_mul]; positivity
  have cont : Continuous D2 := by
    unfold D2
    exact (Real.continuous_mul_log.comp (continuous_const.add continuous_id)).add (Real.continuous_mul_log.comp (continuous_const.sub continuous_id))
  have cl : IsClosed {y : ℝ | D2 (ρ*y) ≤ ρ^2 * D2 y} := isClosed_le (cont.comp (continuous_const.mul continuous_id)) (continuous_const.mul cont)
  have sub : Set.Icc (-1:ℝ) 1 ⊆ {y : ℝ | D2 (ρ*y) ≤ ρ^2 * D2 y} := by
    rw [← closure_Ioo (by norm_num : (-1:ℝ) ≠ 1)]
    exact closure_minimal (fun y hy => open' y (abs_lt.mpr hy)) cl
  exact sub (abs_le.mp hx)
/-- two weights a, b: J = (a+b)/2 · D2((a-b)/(a+b)) -/
theorem J_bool (f : Bool → ℝ) (hf : ∀ b, 0 ≤ f b) (pos : 0 < f true + f false) :
    J f = (f true + f false) / 2 * D2 ((f true - f false) / (f true + f false)) := by
  have ha := hf true; have hb := hf false
  set a := f true with ea; set b := f false with eb
  have e1 : 1 + (a-b)/(a+b) = 2*a/(a+b) := by field_simp; ring
  have e2 : 1 - (a-b)/(a+b) = 2*b/(a+b) := by field_simp; ring
  have t : ∀ c : ℝ, 0 ≤ c → (2*c/(a+b)) * Real.log (2*c/(a+b)) = (2*c/(a+b)) * (Real.log 2 + Real.log c - Real.log (a+b)) := by
    intro c hc; rcases hc.eq_or_lt with rfl | hc
    · simp
    · rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by norm_num) (by positivity)]
  unfold D2 J
  rw [e1, e2, t a ha, t b hb]; simp only [Fintype.sum_bool, Fintype.card_bool, Nat.cast_ofNat, ← ea, ← eb]
  field_simp; ring
/-- for two values the noise d (= a flip with probability d/2) shrinks knowledge by (1-d)^2 -/
theorem fresh_bool {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) : Noise ((1 - d)^2) (fresh Bool d) := by
  have N := fresh_noise (A := Bool) h0.le h1
  refine ⟨N.nonneg, N.total, fun f hf => ?_⟩
  have s0 : 0 ≤ f true + f false := add_nonneg (hf _) (hf _)
  rcases s0.eq_or_lt with z | pos
  · have a : f true = 0 := by linarith [hf true, hf false]
    have b : f false = 0 := by linarith [hf true, hf false]
    simp [J, app, a, b]
  · have tot : app (fresh Bool d) f true + app (fresh Bool d) f false = f true + f false := by
      have := app_total N f; simpa using this
    have dif : app (fresh Bool d) f true - app (fresh Bool d) f false = (1-d) * (f true - f false) := by
      simp [app, fresh]; ring
    rw [J_bool _ (app_nonneg N f hf) (by rw [tot]; exact pos), J_bool f hf pos, tot, dif, mul_div_assoc]
    have x1 : |(f true - f false) / (f true + f false)| ≤ 1 := by
      rw [abs_div, abs_of_pos pos, div_le_one pos, abs_le]; constructor <;> linarith [hf true, hf false]
    have := D2_scale (ρ := 1-d) (by linarith) (by linarith) x1
    have := mul_le_mul_of_nonneg_left this (show 0 ≤ (f true + f false)/2 by linarith)
    linarith
/-- **Two values, sharp form:** knowledge after 2m ticks ≤ (1-d)^(2m) · 2 n log 2 -/
theorem forget_two {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n : ℕ) (σ : ℕ → (Fin n → Bool) → Equiv.Perm (Fin n → Bool))
    (f : (Fin n → Bool) × (Fin n → Bool) → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (run (all (fresh Bool d) n) σ f (2*m)) ≤ (1 - d)^(2*m) * (2 * n * Real.log 2) := by
  have k0 : 0 ≤ (1-d)^2 := sq_nonneg _
  have k1 : (1-d)^2 ≤ 1 := by nlinarith
  have N := all_noise k0 k1 (fresh_bool h0 h1) n
  induction m with
  | zero =>
    refine (J_le_max f hf one).trans (le_of_eq ?_)
    simp [Fintype.card_prod]; rw [← pow_add, Real.log_pow]; push_cast; ring
  | succ m ih =>
    have k := tick2 k0 k1 N (σ (2*m)) (σ (2*m+1)) (run (all (fresh Bool d) n) σ f (2*m)) (run_nonneg N σ f hf _)
    have := mul_le_mul_of_nonneg_left ih k0
    calc _ ≤ _ := k
      _ ≤ _ := this
      _ = _ := by rw [show 2*(m+1) = 2 + 2*m by ring, pow_add]; ring

/-- the rounded rule on n cells at the places `at' i`, every other cell of the world having prescribed values `out t` (known supply, any schedule), is such a σ -/
noncomputable def rounded (q : ℕ) [NeZero q] (n : ℕ) (at' : Fin n → ℤ × ℤ × ℤ) (out : ℕ → ℤ × ℤ × ℤ → ZMod q) (t : ℕ) (v : Fin n → ZMod q) : Equiv.Perm (Fin n → ZMod q) :=
  let val (r : ℤ × ℤ × ℤ) : ℕ := (if h : ∃ i, at' i = r then v h.choose else out t r).val
  Equiv.subLeft fun i => (((∑ s ∈ ({(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)} : Finset (ℤ × ℤ × ℤ)), val (at' i + s)) + 1) / 3 : ℕ)
theorem rounded_forgets (q : ℕ) [NeZero q] {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) (n : ℕ) (at' : Fin n → ℤ × ℤ × ℤ) (out : ℕ → ℤ × ℤ × ℤ → ZMod q)
    (f : (Fin n → ZMod q) × (Fin n → ZMod q) → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (run (all (fresh (ZMod q) d) n) (rounded q n at' out) f (2*m)) ≤ (1 - d)^m * (2 * n * Real.log q) := by
  have := forget (A := ZMod q) h0 h1 n (rounded q n at' out) f hf one m
  rwa [ZMod.card] at this

/-! ## Area law. The outside is now arbitrary: it reacts, remembers, is free of errors, may be correlated with the observer from the start. -/
section Area
variable {V E C : Type*} [Fintype V] [Fintype E] [Fintype C]

theorem J_nonneg [Nonempty α] (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) : 0 ≤ J f := by
  have m := marg_le (fun p : α × Unit => f p.1) (fun p => hf p.1)
  have z : ∀ g : Unit → ℝ, J g = 0 := by intro g; simp [J]
  have c := chain (fun p : Unit × α => f p.2)
  have n := marg_le (fun p : α × α => f p.1 * (1 / Fintype.card α)) (fun p => mul_nonneg (hf _) (by positivity))
  have h : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  set S := ∑ a, f a with hS
  have c0 : (0:ℝ) < Fintype.card α := by exact_mod_cast Fintype.card_pos
  have S0 : 0 ≤ S := sum_nonneg fun _ _ => hf _
  rcases S0.eq_or_lt with s | s
  · have : ∀ a, f a = 0 := fun a => (sum_eq_zero_iff_of_nonneg fun _ _ => hf _).mp s.symm a (mem_univ a)
    simp [J, this]
  · have t : ∀ a, f a - S / Fintype.card α ≤ f a * Real.log (f a) - f a * Real.log S + f a * Real.log (Fintype.card α) := by
      intro a
      rcases (hf a).eq_or_lt with h0 | h0
      · rw [← h0]; simp; positivity
      · have k := Real.log_le_sub_one_of_pos (show 0 < S / (f a * Fintype.card α) by positivity)
        rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity)] at k
        have := mul_le_mul_of_nonneg_left k h0.le
        have e : f a * (S / (f a * Fintype.card α) - 1) = S / Fintype.card α - f a := by field_simp
        rw [e] at this; nlinarith
    have T := sum_le_sum fun a (_ : a ∈ univ) => t a
    simp only [sum_add_distrib, sum_sub_distrib, ← sum_mul] at T
    rw [← hS] at T; simp only [sum_const, card_univ, nsmul_eq_mul] at T
    have : (Fintype.card α : ℝ) * (S / Fintype.card α) = S := by field_simp
    rw [this] at T; unfold J; rw [← hS]; linarith

/-- knowledge is at most (total weight) · log(number of states) -/
theorem J_le_weight [Nonempty α] (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) : J f ≤ (∑ a, f a) * Real.log (Fintype.card α) := by
  have : ∑ a, f a * Real.log (f a) ≤ (∑ a, f a) * Real.log (∑ a, f a) := by
    rw [sum_mul]; refine sum_le_sum fun a _ => ?_
    rcases (hf a).eq_or_lt with h | h
    · rw [← h]; simp
    · exact mul_le_mul_of_nonneg_left (Real.log_le_log h (single_le_sum (f := f) (fun _ _ => hf _) (mem_univ a))) h.le
  unfold J; linarith

/-- learning c, one of |C| values, adds at most log |C| -/
theorem learn [Nonempty α] [Nonempty C] (g : α × C → ℝ) (hg : ∀ p, 0 ≤ g p) :
    ∑ c, J (fun a => g (a, c)) ≤ J (fun a => ∑ c, g (a, c)) + (∑ p, g p) * Real.log (Fintype.card C) := by
  have A := chain g
  have B := chain (fun p : C × α => g (p.2, p.1))
  have E := J_equiv (Equiv.prodComm C α) g
  have N := J_nonneg (fun c => ∑ a, g (a, c)) fun _ => sum_nonneg fun _ _ => hg _
  have W : ∑ a, J (fun c => g (a, c)) ≤ ∑ a, (∑ c, g (a, c)) * Real.log (Fintype.card C) := sum_le_sum fun a _ => J_le_weight _ fun _ => hg _
  rw [← sum_mul, ← Fintype.sum_prod_type] at W
  have E' : J (fun p : C × α => g (p.2, p.1)) = J g := E
  simp only at B; linarith

theorem tick_sum {ι : Type*} (s : Finset ι) (K : V → V → ℝ) (σ : V → Equiv.Perm V) (h : ι → V × V → ℝ) (p) :
    tick K σ (fun q => ∑ i ∈ s, h i q) p = ∑ i ∈ s, tick K σ (h i) p := by
  simp only [tick, onB, app, sum_mul]; rw [sum_comm]
/-- a condition on the older slice after a tick is a condition on the newer slice before it -/
theorem tick_ite (K : V → V → ℝ) (σ : V → Equiv.Perm V) (P : V → Prop) [DecidablePred P] (h : V × V → ℝ) (p) :
    tick K σ (fun q => if P q.2 then h q else 0) p = if P p.1 then tick K σ h p else 0 := by
  simp only [tick, onB, app]; split_ifs <;> simp

/-- one tick of the whole world: observer slices (u, v), outside e. The outside shows the observer only β e (its neighbour cells); S (β e) v is the
observer's law; the outside itself moves by ANY map ε that may depend on the observer. Only the observer's new values suffer noise K. -/
noncomputable def world [DecidableEq E] (K : V → V → ℝ) (S : C → V → Equiv.Perm V) (β : E → C) (ε : V → E → E) (f : (V × V) × E → ℝ) : (V × V) × E → ℝ :=
  fun p => ∑ e, if ε p.1.1 e = p.2 then tick K (S (β e)) (fun q => f (q, e)) p.1 else 0
/-- what the observer's slices alone follow -/
def own (f : (V × V) × E → ℝ) : V × V → ℝ := fun p => ∑ e, f (p, e)

theorem own_world [DecidableEq E] (K : V → V → ℝ) (S : C → V → Equiv.Perm V) (β : E → C) (ε : V → E → E) (f : (V × V) × E → ℝ) (p) :
    own (world K S β ε f) p = ∑ e, tick K (S (β e)) (fun q => f (q, e)) p := by
  unfold own world; rw [sum_comm]; simp

theorem area_step [DecidableEq E] [DecidableEq C] [Nonempty V] [Nonempty C] {κ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) {K : V → V → ℝ} (h : Noise κ K)
    (S T : C → V → Equiv.Perm V) (β γ : E → C) (ε δ : V → E → E) (f : (V × V) × E → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) :
    J (own (world K T γ δ (world K S β ε f))) ≤ κ * (J (own f) + 2 * Real.log (Fintype.card C)) := by
  let g : (V × V) × (C × C) → ℝ := fun x => ∑ e, if β e = x.2.1 ∧ γ (ε x.1.2 e) = x.2.2 then f (x.1, e) else 0
  have hg : ∀ x, 0 ≤ g x := fun x => sum_nonneg fun e _ => by split_ifs; exacts [hf _, le_rfl]
  have mg : (fun a => ∑ c, g (a, c)) = own f := by
    funext a; simp only [g, own]; rw [sum_comm]; refine sum_congr rfl fun e _ => ?_
    rw [Finset.sum_eq_single (β e, γ (ε a.2 e)) (fun c _ hc => if_neg fun w => hc (Prod.ext w.1.symm w.2.symm)) (fun h => absurd (mem_univ _) h)]
    exact if_pos ⟨rfl, rfl⟩
  have key : own (world K T γ δ (world K S β ε f)) = fun p => ∑ c : C × C, tick K (T c.2) (tick K (S c.1) (fun q => g (q, c))) p := by
    funext p
    rw [own_world]
    have L : ∀ c : C × C, tick K (S c.1) (fun q => g (q, c)) = fun q => ∑ e, if β e = c.1 ∧ γ (ε q.1 e) = c.2 then tick K (S (β e)) (fun r => f (r, e)) q else 0 := by
      intro c; funext q
      simp only [g]
      rw [tick_sum univ K (S c.1) (fun e q => if β e = c.1 ∧ γ (ε q.2 e) = c.2 then f (q, e) else 0)]
      refine sum_congr rfl fun e _ => ?_
      rw [tick_ite K (S c.1) (fun v => β e = c.1 ∧ γ (ε v e) = c.2) (fun q => f (q, e))]
      split_ifs with w
      · rw [w.1]
      · rfl
    simp only [L]
    simp only [world]
    have L2 : ∀ e' : E, tick K (T (γ e')) (fun q => ∑ e, if ε q.1 e = e' then tick K (S (β e)) (fun r => f (r, e)) q else 0) p
        = ∑ e, tick K (T (γ e')) (fun q => if ε q.1 e = e' then tick K (S (β e)) (fun r => f (r, e)) q else 0) p := fun e' => tick_sum univ _ _ _ _
    have L3 : ∀ c : C × C, tick K (T c.2) (fun q => ∑ e, if β e = c.1 ∧ γ (ε q.1 e) = c.2 then tick K (S (β e)) (fun r => f (r, e)) q else 0) p
        = ∑ e, tick K (T c.2) (fun q => if β e = c.1 ∧ γ (ε q.1 e) = c.2 then tick K (S (β e)) (fun r => f (r, e)) q else 0) p := fun c => tick_sum univ _ _ _ _
    simp only [L2, L3]
    rw [sum_comm, sum_comm (s := (univ : Finset (C × C)))]
    refine sum_congr rfl fun e _ => ?_
    rw [Fintype.sum_prod_type]
    set t := tick K (S (β e)) (fun r => f (r, e)) with ht
    have z : ∀ σ : V → Equiv.Perm V, tick K σ (fun _ => (0:ℝ)) p = 0 := by intro σ; simp [tick, onB, app]
    rw [Finset.sum_eq_single (β e) (fun c _ hc => by
        refine sum_eq_zero fun c2 _ => ?_
        have : (fun q : V × V => if β e = c ∧ γ (ε q.1 e) = c2 then t q else 0) = fun _ => (0:ℝ) := by
          funext q; rw [if_neg]; exact fun w => hc w.1.symm
        simp only [this, z]) (by simp)]
    simp only [true_and]
    rw [← Finset.sum_fiberwise (s := univ) (g := γ)]
    refine sum_congr rfl fun c2 _ => ?_
    have : ∀ e' ∈ univ.filter (fun e' => γ e' = c2), tick K (T (γ e')) (fun q => if ε q.1 e = e' then t q else 0) p
        = tick K (T c2) (fun q => if ε q.1 e = e' then t q else 0) p := by
      intro e' he; rw [(mem_filter.mp he).2]
    rw [sum_congr rfl this, ← tick_sum]
    congr 1; funext q
    rw [sum_ite_eq]
    have mm : ε q.1 e ∈ (univ.filter fun e' : E => γ e' = c2) ↔ γ (ε q.1 e) = c2 := by rw [mem_filter]; exact ⟨fun h => h.2, fun h => ⟨mem_univ _, h⟩⟩
    by_cases w : γ (ε q.1 e) = c2
    · rw [if_pos w]; exact if_pos (mm.mpr w)
    · rw [if_neg w]; exact if_neg fun h => w (mm.mp h)
  have M := marg_le (fun x : (C × C) × (V × V) => tick K (T x.1.2) (tick K (S x.1.1) (fun q => g (q, x.1))) x.2)
    (fun x => tick_nonneg h _ _ (tick_nonneg h _ _ fun _ => hg _) _)
  rw [key]
  have P : ∑ c : C × C, J (tick K (T c.2) (tick K (S c.1) (fun q => g (q, c)))) ≤ ∑ c : C × C, κ * J (fun q => g (q, c)) :=
    sum_le_sum fun c _ => tick2 h0 h1 h _ _ _ fun _ => hg _
  rw [← mul_sum] at P
  have Q := learn g hg
  rw [mg] at Q
  have tot : ∑ x, g x = 1 := by
    rw [Fintype.sum_prod_type]
    have := congrArg (fun F : V × V → ℝ => ∑ a, F a) mg
    refine this.trans ?_; unfold own; rw [← Fintype.sum_prod_type]; exact one
  rw [tot, one_mul, Fintype.card_prod, Nat.cast_mul, Real.log_mul (by exact_mod_cast Fintype.card_ne_zero) (by exact_mod_cast Fintype.card_ne_zero)] at Q
  refine (M.trans P).trans (mul_le_mul_of_nonneg_left ?_ h0)
  linarith

theorem world_nonneg [DecidableEq E] {κ} {K : V → V → ℝ} (h : Noise κ K) (S : C → V → Equiv.Perm V) (β : E → C) (ε : V → E → E) (f : (V × V) × E → ℝ)
    (hf : ∀ p, 0 ≤ f p) (p) : 0 ≤ world K S β ε f p :=
  sum_nonneg fun e _ => by split_ifs; exacts [tick_nonneg h _ _ (fun _ => hf _) _, le_rfl]
theorem tick_total {κ} {K : V → V → ℝ} (h : Noise κ K) (σ : V → Equiv.Perm V) (f : V × V → ℝ) : ∑ p, tick K σ f p = ∑ p, f p :=
  run_total h (fun _ => σ) f 1
theorem world_total [DecidableEq E] {κ} {K : V → V → ℝ} (h : Noise κ K) (S : C → V → Equiv.Perm V) (β : E → C) (ε : V → E → E) (f : (V × V) × E → ℝ) :
    ∑ p, world K S β ε f p = ∑ p, f p := by
  rw [Fintype.sum_prod_type]
  have := fun p => own_world K S β ε f p
  unfold own at this
  simp only [this]; rw [sum_comm]
  simp only [tick_total h]
  rw [Fintype.sum_prod_type, sum_comm]

/-- t ticks; every ingredient may change with time -/
noncomputable def life [DecidableEq E] (K : V → V → ℝ) (S : ℕ → C → V → Equiv.Perm V) (β : ℕ → E → C) (ε : ℕ → V → E → E) (f : (V × V) × E → ℝ) : ℕ → (V × V) × E → ℝ
  | 0 => f
  | t+1 => world K (S t) (β t) (ε t) (life K S β ε f t)

/-- **Area law, general form.** Knowledge kept inside, at any even time, whatever the outside does. -/
theorem area_general [DecidableEq E] [DecidableEq C] [Nonempty V] [Nonempty C] {κ} (h0 : 0 ≤ κ) (h1 : κ < 1) {K : V → V → ℝ} (h : Noise κ K)
    (S : ℕ → C → V → Equiv.Perm V) (β : ℕ → E → C) (ε : ℕ → V → E → E) (f : (V × V) × E → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (own (life K S β ε f (2*m))) ≤ κ^m * J (own f) + κ / (1 - κ) * (2 * Real.log (Fintype.card C)) := by
  have pos : ∀ t p, 0 ≤ life K S β ε f t p := by
    intro t; induction t with
    | zero => exact hf
    | succ t ih => exact world_nonneg h _ _ _ _ ih
  have tot : ∀ t, ∑ p, life K S β ε f t p = 1 := by
    intro t; induction t with
    | zero => exact one
    | succ t ih => exact (world_total h _ _ _ _).trans ih
  have c1 : (1:ℝ) ≤ Fintype.card C := by exact_mod_cast Fintype.card_pos
  have L : 0 ≤ 2 * Real.log (Fintype.card C) := by have := Real.log_nonneg c1; positivity
  have k1 : 0 < 1 - κ := by linarith
  induction m with
  | zero => simp only [mul_zero, pow_zero, one_mul]; have : 0 ≤ κ / (1-κ) * (2 * Real.log (Fintype.card C)) := by positivity
            show J (own f) ≤ _; linarith
  | succ m ih =>
    have s := area_step h0 h1.le h (S (2*m)) (S (2*m+1)) (β (2*m)) (β (2*m+1)) (ε (2*m)) (ε (2*m+1)) (life K S β ε f (2*m)) (pos _) (tot _)
    refine s.trans ?_
    have := mul_le_mul_of_nonneg_left ih h0
    have e : κ * (κ / (1-κ) * (2 * Real.log (Fintype.card C))) + κ * (2 * Real.log (Fintype.card C)) = κ / (1-κ) * (2 * Real.log (Fintype.card C)) := by field_simp; ring
    rw [pow_succ]; nlinarith

/-- **Area law.** n cells with values in A, b neighbour cells outside, noise d on every written value of the n cells. -/
theorem area [Fintype A] [DecidableEq A] [Nonempty A] [DecidableEq E] {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n b : ℕ)
    (S : ℕ → (Fin b → A) → (Fin n → A) → Equiv.Perm (Fin n → A)) (β : ℕ → E → Fin b → A) (ε : ℕ → (Fin n → A) → E → E)
    (f : ((Fin n → A) × (Fin n → A)) × E → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (own (life (all (fresh A d) n) S β ε f (2*m))) ≤ (1-d)^m * (2 * n * Real.log (Fintype.card A)) + (1-d)/d * (2 * b * Real.log (Fintype.card A)) := by
  have N := all_noise (by linarith) (by linarith) (fresh_noise (A := A) h0.le h1) n
  have G := area_general (by linarith) (by linarith) N S β ε f hf one m
  have own1 : ∑ p, own f p = 1 := by unfold own; rw [← Fintype.sum_prod_type]; exact one
  have I := J_le_max (own f) (fun p => sum_nonneg fun _ _ => hf _) own1
  have e1 : Real.log (Fintype.card ((Fin n → A) × (Fin n → A))) = 2 * n * Real.log (Fintype.card A) := by
    simp [Fintype.card_prod]; rw [← pow_add, Real.log_pow]; push_cast; ring
  have e2 : 2 * Real.log (Fintype.card (Fin b → A)) = 2 * b * Real.log (Fintype.card A) := by simp [Real.log_pow]; ring
  rw [e1] at I; rw [e2, sub_sub_cancel] at G
  have := mul_le_mul_of_nonneg_left I (pow_nonneg (show 0 ≤ 1 - d by linarith) m)
  linarith
/-- two values: the sharp factor -/
theorem area_two [DecidableEq E] {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n b : ℕ)
    (S : ℕ → (Fin b → Bool) → (Fin n → Bool) → Equiv.Perm (Fin n → Bool)) (β : ℕ → E → Fin b → Bool) (ε : ℕ → (Fin n → Bool) → E → E)
    (f : ((Fin n → Bool) × (Fin n → Bool)) × E → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (own (life (all (fresh Bool d) n) S β ε f (2*m))) ≤ (1-d)^(2*m) * (2 * n * Real.log 2) + (1-d)^2/(1-(1-d)^2) * (2 * b * Real.log 2) := by
  have N := all_noise (sq_nonneg _) (by nlinarith) (fresh_bool h0 h1) n
  have G := area_general (sq_nonneg _) (by nlinarith) N S β ε f hf one m
  have own1 : ∑ p, own f p = 1 := by unfold own; rw [← Fintype.sum_prod_type]; exact one
  have I := J_le_max (own f) (fun p => sum_nonneg fun _ _ => hf _) own1
  have e1 : Real.log (Fintype.card ((Fin n → Bool) × (Fin n → Bool))) = 2 * n * Real.log 2 := by
    simp [Fintype.card_prod]; rw [← pow_add, Real.log_pow]; push_cast; ring
  have e2 : 2 * Real.log (Fintype.card (Fin b → Bool)) = 2 * b * Real.log 2 := by simp [Real.log_pow]; ring
  rw [e1] at I; rw [e2, ← pow_mul] at G
  have := mul_le_mul_of_nonneg_left I (show 0 ≤ (1-d)^(2*m) by rw [pow_mul]; positivity)
  linarith

/-- weights that live on at most 1/N of the states carry at least log N -/
theorem share_costs (f : α → ℝ) (hf : ∀ a, 0 ≤ f a) (one : ∑ a, f a = 1) (N : ℕ) (hN : 0 < N) (D : Finset α) (off : ∀ a, a ∉ D → f a = 0)
    (sm : N * D.card ≤ Fintype.card α) : Real.log N ≤ J f := by
  have sS : ∑ a ∈ D, f a = 1 := by rw [← one]; exact sum_subset (subset_univ D) fun a _ h => off a h
  have ne : D.Nonempty := by by_contra h; rw [not_nonempty_iff_eq_empty] at h; simp [h] at sS
  have cS : (0:ℝ) < D.card := by exact_mod_cast ne.card_pos
  have cN : (0:ℝ) < N := by exact_mod_cast hN
  have t : ∀ a ∈ D, f a - 1 / D.card ≤ f a * Real.log (f a) + f a * Real.log D.card := by
    intro a _
    rcases (hf a).eq_or_lt with h | h
    · rw [← h]; simp
    · have k := Real.log_le_sub_one_of_pos (show 0 < 1 / (f a * D.card) by positivity)
      rw [one_div, Real.log_inv, Real.log_mul (by positivity) (by positivity)] at k
      have := mul_le_mul_of_nonneg_left k h.le
      have e : f a * ((f a * D.card)⁻¹ - 1) = 1 / D.card - f a := by field_simp
      rw [e] at this; nlinarith
  have T := sum_le_sum t
  rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, sS] at T
  have : ∑ a ∈ D, (1:ℝ) / D.card = 1 := by simp; field_simp
  rw [this] at T
  have q : ∑ a ∈ D, f a * Real.log (f a) = ∑ a, f a * Real.log (f a) := sum_subset (subset_univ D) fun a _ h => by rw [off a h]; simp
  rw [q] at T
  have L : Real.log N + Real.log D.card ≤ Real.log (Fintype.card α) := by
    rw [← Real.log_mul cN.ne' cS.ne']; exact Real.log_le_log (by positivity) (by exact_mod_cast sm)
  unfold J; rw [one]; simp; linarith
/-- **A record with N alternatives, read from the observer without error, costs log N.** Some alternative does, whatever sets D the reader uses. -/
theorem record_costs {N : ℕ} (hN : 0 < N) (f : Fin N → α → ℝ) (hf : ∀ i a, 0 ≤ f i a) (one : ∀ i, ∑ a, f i a = 1) (D : Fin N → Finset α)
    (dis : ∀ i j, i ≠ j → Disjoint (D i) (D j)) (off : ∀ i a, a ∉ D i → f i a = 0) : ∃ i, Real.log N ≤ J (f i) := by
  classical
  have tot : ∑ i, (D i).card ≤ Fintype.card α := by
    rw [← card_biUnion fun i _ j _ h => dis i j h]; exact card_le_univ _
  have : Nonempty (Fin N) := ⟨⟨0, hN⟩⟩
  obtain ⟨i, _, hi⟩ := exists_min_image univ (fun i => (D i).card) univ_nonempty
  refine ⟨i, share_costs _ (hf i) (one i) N hN (D i) (off i) ?_⟩
  calc N * (D i).card = ∑ _j : Fin N, (D i).card := by simp
    _ ≤ _ := sum_le_sum fun j hj => hi j hj
    _ ≤ _ := tot
end Area
end Forget
#print axioms Forget.area
#print axioms Forget.area_two
#print axioms Forget.record_costs
