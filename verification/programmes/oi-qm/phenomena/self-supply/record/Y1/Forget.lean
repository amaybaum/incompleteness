import Mathlib
/-! Y1. Noise on every cell of a finite observer: all knowledge decays, whatever reversible second-order law runs, whatever order is supplied from outside,
    as long as the outside does not react.   `f` : a law (nonnegative weights) of the two slices.   J = log(number of states) - entropy, for total weight 1. -/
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
end Forget
#print axioms Forget.forget
#print axioms Forget.one_bit
#print axioms Forget.rounded_forgets
#print axioms Forget.forget_two
