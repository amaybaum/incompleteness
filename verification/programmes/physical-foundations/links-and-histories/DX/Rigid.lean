import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
/-! Theorem C, steps 4 and 5, for any number n of bodies: what a contact does in starts that are sure fixes all chances of all plans. -/
open Finset Function
namespace Rigid
variable {n : ℕ}
abbrev Bits (n : ℕ) := Fin n → Bool
/-- One direction per body, as a real pair (p, q): the averages are z = (p²-q²)/(p²+q²), x = 2pq/(p²+q²), the weight is p²+q². -/
abbrev Dirs (n : ℕ) := Fin n → Bool → ℝ
def v (p q : ℝ) : Bool → ℝ := fun b => cond b q p
def rot (c d : ℝ) (u : Bool → ℝ) : Bool → ℝ := v (c * u false - d * u true) (d * u false + c * u true)
/-- the acts: a contact (body i, device j), a turn of one body -/
inductive Act (n : ℕ) | con (i j : Fin n) (h : i ≠ j) | turn (i : Fin n)

/-- **Premises, all on chances.** `ch w s a`: weight of the starts s times the chance that, after the plan w, all bodies say yes
along the directions a. Readings in between are contacts with fresh bodies that are asked at the end. -/
structure World (c d : ℝ) (n : ℕ) (ch : List (Act n) → Dirs n → Dirs n → ℝ) : Prop where
  /-- no negative chance -/
  pos : ∀ w s a, 0 ≤ ch w s a
  /-- without acts: independent starts, each with the chance (1+cos)/2 -/
  none : ∀ s a, ch [] s a = ∏ k, (s k false * a k false + s k true * a k true) ^ 2
  /-- two averages fix a start: mixtures that agree in them agree in every plan -/
  mix : ∀ w s a i p q, ch w (update s i (v p q)) a = p^2 * ch w (update s i (v 1 0)) a + q^2 * ch w (update s i (v 0 1)) a
      + p*q/2 * (ch w (update s i (v 1 1)) a - ch w (update s i (v 1 (-1))) a)
  /-- the last questions enter through averages (used only: as a polynomial) -/
  ask : ∀ w s, ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, ch w s a = MvPolynomial.eval (fun q => a q.1 q.2) P
  /-- a turn of a fresh body is another fresh body -/
  turn : ∀ i w s a, ch (.turn i :: w) s a = ch w (update s i (rot c d (s i))) a
  /-- body surely yes: the contact changes nothing -/
  yes : ∀ i j h w s a, s i = v 1 0 → ch (.con i j h :: w) s a = ch w s a
  /-- body surely no: the device is turned over -/
  no : ∀ i j h w s a, s i = v 0 1 → ch (.con i j h :: w) s a = ch w (update s j (v (s j true) (s j false))) a
  /-- body and device both sure crosswise: the device stays, the body is reversed if the device says no -/
  cross : ∀ i j h w s a σ τ, σ^2 = 1 → τ^2 = 1 → s i = v 1 σ → s j = v 1 τ →
      ch (.con i j h :: w) s a = ch w (update s i (v 1 (σ*τ))) a

/-! Quantum theory with real numbers -/
def pr (s : Dirs n) (x : Bits n) : ℝ := ∏ k, s k (x k)
def step (c d : ℝ) : Act n → (Bits n → ℝ) → Bits n → ℝ
  | .con i j _, ψ => fun x => ψ (update x j (xor (x i) (x j)))
  | .turn i, ψ => fun x => rot c d (fun b => ψ (update x i b)) (x i)
def run (c d : ℝ) : List (Act n) → (Bits n → ℝ) → Bits n → ℝ
  | [], ψ => ψ
  | a :: w, ψ => run c d w (step c d a ψ)
def amp (c d : ℝ) (w : List (Act n)) (s a : Dirs n) : ℝ := ∑ x, run c d w (pr s) x * pr a x

theorem v_eta (u : Bool → ℝ) : v (u false) (u true) = u := by funext b; cases b <;> rfl
theorem pr_up (s : Dirs n) (i : Fin n) (u : Bool → ℝ) (x : Bits n) :
    pr (update s i u) x = u (x i) * ∏ k ∈ univ.erase i, s k (x k) := by
  unfold pr; rw [← mul_prod_erase univ _ (mem_univ i), update_self]
  congr 1; exact prod_congr rfl fun k hk => by rw [update_of_ne (ne_of_mem_erase hk)]
theorem pr_split (s : Dirs n) (i : Fin n) (x : Bits n) : pr s x = s i (x i) * ∏ k ∈ univ.erase i, s k (x k) := by
  unfold pr; rw [← mul_prod_erase univ _ (mem_univ i)]
theorem rest_up (s : Dirs n) (i : Fin n) (x : Bits n) (b : Bool) :
    ∏ k ∈ univ.erase i, s k (update x i b k) = ∏ k ∈ univ.erase i, s k (x k) :=
  prod_congr rfl fun k hk => by rw [update_of_ne (ne_of_mem_erase hk)]
theorem run_lin (c d : ℝ) (w : List (Act n)) : ∀ (ψ φ : Bits n → ℝ) (p q : ℝ),
    run c d w (fun x => p * ψ x + q * φ x) = fun x => p * run c d w ψ x + q * run c d w φ x := by
  induction w with
  | nil => intros; rfl
  | cons a w ih =>
    intro ψ φ p q
    have : step c d a (fun x => p * ψ x + q * φ x) = fun x => p * step c d a ψ x + q * step c d a φ x := by
      cases a with
      | con i j h => rfl
      | turn i => funext x; simp only [step, rot, v]; cases x i <;> simp <;> ring
    simp only [run, this, ih]
theorem amp_lin (c d : ℝ) (w : List (Act n)) (s a : Dirs n) (i : Fin n) (p q : ℝ) :
    amp c d w (update s i (v p q)) a = p * amp c d w (update s i (v 1 0)) a + q * amp c d w (update s i (v 0 1)) a := by
  have : pr (update s i (v p q)) = fun x => p * pr (update s i (v 1 0)) x + q * pr (update s i (v 0 1)) x := by
    funext x; simp only [pr_up, v]; cases x i <;> simp
  unfold amp; rw [this, run_lin, mul_sum, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun x _ => by ring
theorem amp_turn (c d : ℝ) (w : List (Act n)) (s a : Dirs n) (i : Fin n) :
    amp c d (.turn i :: w) s a = amp c d w (update s i (rot c d (s i))) a := by
  have : step c d (.turn i) (pr s) = pr (update s i (rot c d (s i))) := by
    funext x; rw [pr_up]; simp only [step]
    have e : (fun b => pr s (update x i b)) = fun b => s i b * ∏ k ∈ univ.erase i, s k (x k) := by
      funext b; rw [pr_split s i, rest_up, update_self]
    rw [e]; simp only [rot, v]; cases x i <;> simp <;> ring
  simp only [amp, run, this]
/-- the contact on a product, when only the device has to change -/
theorem con_pr {i j : Fin n} (h : i ≠ j) (c d : ℝ) (s s' : Dirs n) (r : ∀ k, k ≠ i → k ≠ j → s' k = s k)
    (e : ∀ p q, s i p * s j (xor p q) = s' i p * s' j q) : step c d (.con i j h) (pr s) = pr s' := by
  funext x; simp only [step]
  have hj : j ∈ univ.erase i := mem_erase.2 ⟨h.symm, mem_univ j⟩
  rw [pr_split s i, pr_split s' i, ← mul_prod_erase _ _ hj, ← mul_prod_erase _ _ hj, update_of_ne h, update_self,
    ← mul_assoc, ← mul_assoc, e]
  congr 1; refine prod_congr rfl fun k hk => ?_
  have k1 := ne_of_mem_erase hk; have k2 := ne_of_mem_erase (mem_of_mem_erase hk)
  rw [update_of_ne k1, r k k2 k1]
theorem amp_yes {i j : Fin n} (h : i ≠ j) (c d : ℝ) (w s a) (e : s i = v 1 0) :
    amp c d (.con i j h :: w) s a = amp c d w s a := by
  have : step c d (.con i j h) (pr s) = pr s := con_pr h c d s s (fun _ _ _ => rfl) (by
    intro p q; rw [e]; cases p <;> cases q <;> simp [v])
  simp only [amp, run, this]
theorem amp_no {i j : Fin n} (h : i ≠ j) (c d : ℝ) (w s a) (e : s i = v 0 1) :
    amp c d (.con i j h :: w) s a = amp c d w (update s j (v (s j true) (s j false))) a := by
  have : step c d (.con i j h) (pr s) = pr (update s j (v (s j true) (s j false))) :=
    con_pr h c d s _ (fun k _ k2 => update_of_ne k2 _ _) (by
      intro p q; rw [update_self, update_of_ne h, e]; cases p <;> cases q <;> simp [v])
  simp only [amp, run, this]
theorem amp_cross {i j : Fin n} (h : i ≠ j) (c d : ℝ) (w s a) (σ τ : ℝ) (t : τ^2 = 1) (e : s i = v 1 σ) (f : s j = v 1 τ) :
    amp c d (.con i j h :: w) s a = amp c d w (update s i (v 1 (σ*τ))) a := by
  have : step c d (.con i j h) (pr s) = pr (update s i (v 1 (σ*τ))) :=
    con_pr h c d s _ (fun k k1 _ => update_of_ne k1 _ _) (by
      intro p q; rw [update_self, update_of_ne h.symm, e, f]; cases p <;> cases q <;> simp [v]
      linear_combination (-σ) * t)
  simp only [amp, run, this]
theorem amp_none (c d : ℝ) (s a : Dirs n) : amp c d [] s a = ∏ k, (s k false * a k false + s k true * a k true) := by
  have : ∀ k, s k false * a k false + s k true * a k true = ∑ b, s k b * a k b := by intro k; rw [Fintype.sum_bool]; ring
  simp only [this, amp, run, pr, Fintype.prod_sum, prod_mul_distrib]
theorem amp_poly (c d : ℝ) (w : List (Act n)) (s : Dirs n) :
    ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, amp c d w s a = MvPolynomial.eval (fun q => a q.1 q.2) P :=
  ⟨∑ x, MvPolynomial.C (run c d w (pr s) x) * ∏ k, MvPolynomial.X (k, x k), fun a => by simp [amp, pr]⟩
theorem step_zero {c d : ℝ} (u : c^2 + d^2 = 1) (t : Act n) (ψ : Bits n → ℝ) (h : ∀ x, step c d t ψ x = 0) : ∀ x, ψ x = 0 := by
  intro x; cases t with
  | con i j hij =>
    have := h (update x j (xor (x i) (x j)))
    simpa [step, update_of_ne hij] using this
  | turn i =>
    have h0 := h (update x i false); have h1 := h (update x i true)
    simp only [step, rot, v, update_self, update_idem, cond_true, cond_false] at h0 h1
    have a0 : ψ (update x i false) = 0 := by linear_combination c * h0 + d * h1 - ψ (update x i false) * u
    have a1 : ψ (update x i true) = 0 := by linear_combination c * h1 - d * h0 - ψ (update x i true) * u
    rw [← update_eq_self i x]; cases x i
    · exact a0
    · exact a1
theorem run_zero {c d : ℝ} (u : c^2 + d^2 = 1) (w : List (Act n)) : ∀ ψ : Bits n → ℝ, (∀ x, run c d w ψ x = 0) → ∀ x, ψ x = 0 := by
  induction w with
  | nil => intro ψ h; exact h
  | cons t w ih => intro ψ h; exact step_zero u t ψ (ih _ h)
theorem amp_zero {c d : ℝ} (u : c^2 + d^2 = 1) (w : List (Act n)) (s : Dirs n) (h : ∀ a, amp c d w s a = 0) : ∀ x, pr s x = 0 := by
  refine run_zero u w _ fun x => ?_
  have := h fun k b => if b = x k then 1 else 0
  have e : ∀ y : Bits n, pr (fun k b => if b = x k then (1:ℝ) else 0) y = if y = x then 1 else 0 := by
    intro y; unfold pr; split
    · next g => subst g; simp
    · next g => obtain ⟨k, hk⟩ := ne_iff.1 g; exact prod_eq_zero (mem_univ k) (if_neg hk)
  simpa [amp, e] using this

/-! The step that leaves no room -/
theorem first_order (a b e : ℝ) (h : ∀ q : ℝ, 0 ≤ a*q + b*q^2 + e*q^3) : a = 0 := by
  by_contra ha
  obtain ⟨t, t0, t1, t2, t3⟩ : ∃ t : ℝ, 0 < t ∧ (|b|) * t ≤ 1/2 ∧ (|e|) * t ≤ 1/2 ∧ (|a|) * t ≤ 1/2 := by
    have k : 0 < 2*(|a|+|b|+|e|+1) := by positivity
    refine ⟨1/(2*(|a|+|b|+|e|+1)), by positivity, ?_, ?_, ?_⟩ <;> rw [mul_one_div, div_le_iff₀ k] <;>
      nlinarith [abs_nonneg a, abs_nonneg b, abs_nonneg e]
  have q := h (-(a*t))
  have b1 : b*t ≤ 1/2 := le_trans (by nlinarith [le_abs_self b]) t1
  have e1 : |e*t*(a*t)| ≤ 1/4 := by
    rw [abs_mul, abs_mul, abs_mul, abs_of_pos t0]
    nlinarith [mul_le_mul t2 t3 (by positivity) (by norm_num)]
  have e2 := neg_abs_le (e*t*(a*t))
  have a2 : 0 < a^2*t := by positivity
  have : a*(-(a*t)) + b*(-(a*t))^2 + e*(-(a*t))^3 = a^2*t*(-1 + b*t - e*t*(a*t)) := by ring
  rw [this] at q; nlinarith
theorem no_deviation (c0 c1 c2 c3 D : ℝ)
    (pos : ∀ p q r t : ℝ, 0 ≤ (c0*p*r + c1*p*t + c2*q*r + c3*q*t)^2 + D*(p*q*(r^2 - t^2))) : D * (c0^2 - c1^2) = 0 := by
  have := first_order (D*(c1^2-c0^2)) (D*(2*c1*c3-2*c0*c2)) (D*(c3^2-c2^2)) fun q => by
    have := pos 1 q (c1 + c3*q) (-(c0 + c2*q)); nlinarith [this]
  linarith

/-- **All plans, any number of bodies.** -/
theorem all_plans {c d : ℝ} (u : c^2 + d^2 = 1) {ch} (W : World c d n ch) : ∀ w s a, ch w s a = (amp c d w s a)^2 := by
  intro w
  induction w with
  | nil => intro s a; rw [W.none, amp_none, prod_pow]
  | cons t w ih =>
    cases t with
    | turn i => intro s a; rw [W.turn, ih, amp_turn]
    | con i j h =>
      intro s a
      by_cases hz : ∃ k, s k = v 0 0
      · obtain ⟨k, hk⟩ := hz
        have e : s = update s k (v 0 0) := by rw [← hk, update_eq_self]
        rw [e, W.mix, amp_lin]; ring
      push Not at hz
      let S : (Bool → ℝ) → (Bool → ℝ) → Dirs n := fun p q => update (update s i p) j q
      have Si : ∀ p q, S p q i = p := fun p q => by simp [S, update_of_ne h]
      have Sj : ∀ p q, S p q j = q := fun p q => by simp [S]
      have Sc : ∀ p q, S p q = update (update s j q) i p := fun p q => update_comm h.symm _ _ _ |>.symm
      let D : Dirs n → (Bool → ℝ) → (Bool → ℝ) → ℝ := fun a p q => ch (.con i j h :: w) (S p q) a - (amp c d (.con i j h :: w) (S p q) a)^2
      have d1 : ∀ a q, D a (v 1 0) q = 0 := fun a q => by
        simp only [D]; rw [W.yes _ _ _ _ _ _ (Si _ _), amp_yes h _ _ _ _ _ (Si _ _), ih, sub_self]
      have d2 : ∀ a q, D a (v 0 1) q = 0 := fun a q => by
        simp only [D]; rw [W.no _ _ _ _ _ _ (Si _ _), amp_no h _ _ _ _ _ (Si _ _), ih, sub_self]
      have d3 : ∀ a σ τ, σ^2 = 1 → τ^2 = 1 → D a (v 1 σ) (v 1 τ) = 0 := fun a σ τ hσ hτ => by
        simp only [D]; rw [W.cross _ _ _ _ _ _ σ τ hσ hτ (Si _ _) (Sj _ _), amp_cross h _ _ _ _ _ σ τ hτ (Si _ _) (Sj _ _), ih, sub_self]
      have m1 : ∀ a p q r, D a (v p q) r = p*q/2 * (D a (v 1 1) r - D a (v 1 (-1)) r) := fun a p q r => by
        have k1 := d1 a r; have k2 := d2 a r
        simp only [D, Sc] at k1 k2 ⊢; rw [W.mix _ _ _ i p q, amp_lin _ _ _ _ _ i p q, amp_lin _ _ _ _ _ i 1 1, amp_lin _ _ _ _ _ i 1 (-1)]
        linear_combination p^2 * k1 + q^2 * k2
      have m2 : ∀ a p r t, D a p (v r t) = r^2 * D a p (v 1 0) + t^2 * D a p (v 0 1) + r*t/2 * (D a p (v 1 1) - D a p (v 1 (-1))) :=
        fun a p r t => by
          simp only [D, S]; rw [W.mix _ _ _ j r t, amp_lin _ _ _ _ _ j r t, amp_lin _ _ _ _ _ j 1 1, amp_lin _ _ _ _ _ j 1 (-1)]; ring
      have m3 : ∀ a σ, σ^2 = 1 → ∀ r t, D a (v 1 σ) (v r t) = (r^2 - t^2) * D a (v 1 σ) (v 1 0) := fun a σ hσ r t => by
        have k1 := d3 a σ 1 hσ (by norm_num); have k2 := d3 a σ (-1) hσ (by norm_num)
        have k3 := m2 a (v 1 σ) 1 1; have k4 := m2 a (v 1 σ) r t
        rw [k1, k2] at k3 k4; linear_combination k4 - t^2 * k3
      let Δ : Dirs n → ℝ := fun a => D a (v 1 1) (v 1 0) - D a (v 1 (-1)) (v 1 0)
      have form : ∀ a p q r t, D a (v p q) (v r t) = Δ a / 2 * (p*q*(r^2 - t^2)) := fun a p q r t => by
        rw [m1, m3 a 1 (by norm_num), m3 a (-1) (by norm_num)]; simp only [Δ]; ring
      let C : Bool → Bool → Dirs n → ℝ := fun x y a => amp c d (.con i j h :: w) (S (v (cond x 0 1) (cond x 1 0)) (v (cond y 0 1) (cond y 1 0))) a
      have bil : ∀ a p q r t, amp c d (.con i j h :: w) (S (v p q) (v r t)) a
          = C false false a *p*r + C false true a *p*t + C true false a *q*r + C true true a *q*t := fun a p q r t => by
        have e1 : ∀ r' : Bool → ℝ, amp c d (.con i j h :: w) (S (v p q) r') a = p * amp c d (.con i j h :: w) (S (v 1 0) r') a
          + q * amp c d (.con i j h :: w) (S (v 0 1) r') a := fun r' => by simp only [Sc]; exact amp_lin _ _ _ _ _ i p q
        have e2 : ∀ p' : Bool → ℝ, amp c d (.con i j h :: w) (S p' (v r t)) a = r * amp c d (.con i j h :: w) (S p' (v 1 0)) a
          + t * amp c d (.con i j h :: w) (S p' (v 0 1)) a := fun p' => amp_lin _ _ _ _ _ j r t
        rw [e1, e2, e2]; simp only [C, cond_true, cond_false]; ring
      have gen : ∀ a, Δ a * ((C false false a)^2 - (C false true a)^2) = 0 := fun a => by
        have := no_deviation (C false false a) (C false true a) (C true false a) (C true true a) (Δ a / 2) fun p q r t => by
          rw [← form, ← bil]; simp only [D]; have := W.pos (.con i j h :: w) (S (v p q) (v r t)) a; linarith
        linear_combination 2 * this
      have zero : ∀ a, Δ a = 0 := by
        obtain ⟨P1, h1⟩ := W.ask (.con i j h :: w) (S (v 1 1) (v 1 0)); obtain ⟨P2, h2⟩ := W.ask (.con i j h :: w) (S (v 1 (-1)) (v 1 0))
        obtain ⟨Q1, g1⟩ := amp_poly c d (.con i j h :: w) (S (v 1 1) (v 1 0)); obtain ⟨Q2, g2⟩ := amp_poly c d (.con i j h :: w) (S (v 1 (-1)) (v 1 0))
        obtain ⟨R1, f1⟩ := amp_poly c d (.con i j h :: w) (S (v 1 0) (v 1 0)); obtain ⟨R2, f2⟩ := amp_poly c d (.con i j h :: w) (S (v 1 0) (v 0 1))
        have key : ((P1 - Q1^2) - (P2 - Q2^2)) * ((R1 - R2) * (R1 + R2)) = 0 := by
          refine MvPolynomial.funext fun y => ?_
          have := gen fun k b => y (k, b)
          simp only [Δ, D, C, cond_true, cond_false, h1, h2, g1, g2, f1, f2] at this
          simp only [map_mul, map_sub, map_add, map_pow, map_zero]; linear_combination this
        have nz : ∀ τ : ℝ, (∀ a, amp c d (.con i j h :: w) (S (v 1 0) (v 1 τ)) a = 0) → False := fun τ hh => by
          have hb : ∀ k, ∃ b, s k b ≠ 0 := fun k => by
            by_contra g; push Not at g; exact hz k (by funext b; rw [g b]; cases b <;> rfl)
          choose b hb using hb
          have := amp_zero u _ _ hh (update (update b i false) j false)
          refine absurd this (prod_ne_zero_iff.2 fun k _ => ?_)
          by_cases k2 : k = j
          · subst k2; simp [S, v]
          · by_cases k1 : k = i
            · subst k1; simp [S, v, k2]
            · simp [S, k1, k2, hb]
        have split : ∀ τ a, amp c d (.con i j h :: w) (S (v 1 0) (v 1 τ)) a = MvPolynomial.eval (fun q => a q.1 q.2) R1 + τ * MvPolynomial.eval (fun q => a q.1 q.2) R2 := by
          intro τ a; rw [← f1, ← f2]; simpa only [S, one_mul] using amp_lin c d (.con i j h :: w) (update s i (v 1 0)) a j 1 τ
        rcases mul_eq_zero.1 key with k | k
        · intro a; have := congrArg (MvPolynomial.eval fun q : Fin n × Bool => a q.1 q.2) k
          simp only [map_sub, map_pow, map_zero] at this
          simp only [Δ, D, h1, h2, g1, g2]; exact this
        · rcases mul_eq_zero.1 k with k | k
          · exact (nz (-1) fun a => by rw [split, sub_eq_zero.1 k]; ring).elim
          · exact (nz 1 fun a => by rw [split, eq_neg_of_add_eq_zero_left k, map_neg]; ring).elim
      have fin := form a (s i false) (s i true) (s j false) (s j true)
      rw [zero, v_eta, v_eta] at fin
      have e : S (s i) (s j) = s := by simp [S]
      simp only [D, e] at fin; linarith
/-- the premises are met, by quantum theory with real numbers -/
theorem real_quantum (c d : ℝ) (n : ℕ) : World c d n fun w s a => (amp c d w s a)^2 where
  pos _ _ _ := sq_nonneg _
  none s a := by rw [amp_none, prod_pow]
  mix w s a i p q := by rw [amp_lin c d w s a i p q, amp_lin c d w s a i 1 1, amp_lin c d w s a i 1 (-1)]; ring
  ask w s := by obtain ⟨P, h⟩ := amp_poly c d w s; exact ⟨P^2, fun a => by rw [h, map_pow]⟩
  turn i w s a := by rw [amp_turn]
  yes i j h w s a e := by rw [amp_yes h c d w s a e]
  no i j h w s a e := by rw [amp_no h c d w s a e]
  cross i j h w s a σ τ _ t e f := by rw [amp_cross h c d w s a σ τ t e f]
/-- exactly one theory meets the premises -/
theorem only_one {c d : ℝ} (u : c^2 + d^2 = 1) (ch) : World c d n ch ↔ ch = fun w s a => (amp c d w s a)^2 :=
  ⟨fun W => by funext w s a; exact all_plans u W w s a, fun e => e ▸ real_quantum c d n⟩
end Rigid
#print axioms Rigid.all_plans
#print axioms Rigid.only_one
