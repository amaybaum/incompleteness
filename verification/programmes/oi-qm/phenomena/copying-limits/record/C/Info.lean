import Mathlib
/-! C.  Entropy form.  Sum of what separate parts know about ANY question ≤ entropy of the question + readiness.
Readiness = Σ log|parts| − entropy of the start.  Natural logarithms, finite set of starts, no assumption of independence. -/
open Finset Real
namespace Info
variable {W X V : Type*} [Fintype W] [Fintype X] [Fintype V]

/-- entropy of a finite weight function -/
noncomputable def H (p : X → ℝ) : ℝ := ∑ x, negMulLog (p x)
/-- law of f under p -/
noncomputable def law (p : W → ℝ) (f : W → X) (x : X) : ℝ := by classical exact ∑ w, if f w = x then p w else 0
/-- information between two functions of the start -/
noncomputable def I (p : W → ℝ) (U : W → V) (f : W → X) : ℝ := H (law p U) + H (law p f) - H (law p fun w => (U w, f w))

omit [Fintype X] in
theorem law_nonneg {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (f : W → X) (x : X) : 0 ≤ law p f x := by
  unfold law; exact Finset.sum_nonneg fun w _ => by split_ifs <;> simp [h w]

theorem law_sum (p : W → ℝ) (f : W → X) (F : X → ℝ) : ∑ x, law p f x * F x = ∑ w, p w * F (f w) := by
  classical
  simp only [law, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [Finset.sum_eq_single (f w)] <;> simp +contextual [eq_comm]

omit [Fintype X] in
theorem le_law {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (f : W → X) (w : W) : p w ≤ law p f (f w) := by
  classical
  unfold law
  refine le_trans (by simp) (Finset.single_le_sum (f := fun w' => if f w' = f w then p w' else 0) (fun w' _ => by split_ifs <;> simp [h w']) (mem_univ w))

/-- entropy of a function of the start, written over the starts -/
theorem H_law (p : W → ℝ) (f : W → X) : H (law p f) = ∑ w, p w * -log (law p f (f w)) := by
  rw [← law_sum p f fun x => -log (law p f x)]
  exact Finset.sum_congr rfl fun x _ => by simp [negMulLog]

/-- Gibbs, summed over the starts: q any weights with total ≤ 1 -/
theorem gibbs {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (f : W → X) (q : X → ℝ) (q0 : ∀ x, 0 ≤ q x) (q1 : ∑ x, q x ≤ 1)
    (ac : ∀ w, 0 < p w → 0 < q (f w)) : H (law p f) ≤ ∑ w, p w * -log (q (f w)) := by
  have key : ∀ w, p w * -log (law p f (f w)) ≤ p w * -log (q (f w)) + p w * (q (f w) / law p f (f w) - 1) := fun w => by
    rcases (h w).eq_or_lt with e | e
    · simp [← e]
    have a := lt_of_lt_of_le e (le_law h f w)
    have := Real.log_le_sub_one_of_pos (div_pos (ac w e) a)
    rw [Real.log_div (ac w e).ne' a.ne'] at this
    nlinarith
  rw [H_law]
  refine (Finset.sum_le_sum fun w _ => key w).trans ?_
  rw [Finset.sum_add_distrib]
  have : ∑ w, p w * (q (f w) / law p f (f w) - 1) ≤ 0 := by
    rw [← law_sum p f fun x => q x / law p f x - 1]
    have : ∀ x, law p f x * (q x / law p f x - 1) ≤ q x - law p f x := fun x => by
      rcases (law_nonneg h f x).eq_or_lt with e | e
      · simp [← e, q0 x]
      · rw [mul_sub, mul_div_cancel₀ _ e.ne', mul_one]
    refine (Finset.sum_le_sum fun x _ => this x).trans ?_
    have t : ∑ x, law p f x = 1 := by simpa [one] using law_sum p f fun _ => 1
    rw [Finset.sum_sub_distrib, t]; linarith
  linarith

theorem law_total {p : W → ℝ} (one : ∑ w, p w = 1) (f : W → X) : ∑ x, law p f x = 1 := by simpa [one] using law_sum p f fun _ => 1

theorem H_le_card {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (f : W → X) : H (law p f) ≤ log (Fintype.card X) := by
  have ne : Nonempty X := by
    by_contra c
    rw [not_nonempty_iff] at c
    have := law_total one f; simp at this
  have c0 : (0:ℝ) < Fintype.card X := by exact_mod_cast Fintype.card_pos
  have := gibbs h one f (fun _ => 1 / (Fintype.card X : ℝ)) (fun _ => by positivity) (by simp [c0.ne']) (fun _ _ => by positivity)
  rw [← Finset.sum_mul, one] at this
  simpa using this

/-- entropy does not grow or shrink under an injective step -/
theorem H_inj {p : W → ℝ} (f : W → X) (inj : Function.Injective f) : H (law p f) = H p := by
  classical
  rw [H_law]
  refine Finset.sum_congr rfl fun w _ => ?_
  have : law p f (f w) = p w := by simp [law, inj.eq_iff]
  rw [this]; simp [negMulLog]

variable {k : ℕ} {O : Fin k → Type*} [∀ i, Fintype (O i)]

/-- **Reading budget.** p: law of the start (source, apparatus, noise, faults, any correlation).  step: injective into parts O i (all parts, the
rest included).  U: any question about the start.  Then Σ_i I(U; part i) ≤ H(U) + (Σ_i H(part i) − H(start)). -/
theorem budget {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (step : W → ∀ i, O i) (inj : Function.Injective step) (U : W → V) :
    ∑ i, I p U (fun w => step w i) ≤ H (law p U) + (∑ i, H (law p fun w => step w i) - H p) := by
  classical
  -- comparison law: u, then the parts independently given u
  let u := law p U
  let j : (i : Fin k) → V × O i → ℝ := fun i => law p fun w => (U w, step w i)
  have u0 : ∀ v, 0 ≤ u v := law_nonneg h U
  have j0 : ∀ i x, 0 ≤ j i x := fun i => law_nonneg h _
  have marg : ∀ i v, ∑ o, j i (v, o) = u v := fun i v => by
    simp only [j, u, law, Prod.mk.injEq]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun w _ => ?_
    by_cases e : U w = v <;> simp [e]
  let q : V × (∀ i, O i) → ℝ := fun x => u x.1 * ∏ i, (j i (x.1, x.2 i) / u x.1)
  have q1 : ∑ x, q x ≤ 1 := by
    rw [Fintype.sum_prod_type]
    have : ∀ v, ∑ o : ∀ i, O i, q (v, o) ≤ u v := fun v => by
      simp only [q]
      rw [← Finset.mul_sum, ← Fintype.prod_sum (fun i o => j i (v, o) / u v)]
      have : ∀ i, ∑ o, j i (v, o) / u v = u v / u v := fun i => by rw [← Finset.sum_div, marg]
      simp only [this]
      rcases (u0 v).eq_or_lt with e | e
      · simp [← e]
      · simp [e.ne']
    exact (Finset.sum_le_sum fun v _ => this v).trans (law_total one U).le
  have up : ∀ w, 0 < p w → 0 < u (U w) := fun w e => lt_of_lt_of_le e (le_law h U w)
  have jp : ∀ i w, 0 < p w → 0 < j i (U w, step w i) := fun i w e => lt_of_lt_of_le e (le_law h (fun w => (U w, step w i)) w)
  have g := gibbs h one (fun w => (U w, step w)) q
    (fun x => mul_nonneg (u0 _) (Finset.prod_nonneg fun i _ => div_nonneg (j0 _ _) (u0 _))) q1
    (fun w e => mul_pos (up w e) (Finset.prod_pos fun i _ => div_pos (jp i w e) (up w e)))
  rw [H_inj (fun w => (U w, step w)) (fun a b e => inj (Prod.ext_iff.1 e).2)] at g
  have l : ∀ w, p w * -log (q (U w, step w)) = p w * -log (u (U w)) + ∑ i, (p w * -log (j i (U w, step w i)) - p w * -log (u (U w))) := fun w => by
    rcases (h w).eq_or_lt with e | e
    · simp [← e]
    simp only [q]
    rw [Real.log_mul (up w e).ne' (Finset.prod_pos fun i _ => div_pos (jp i w e) (up w e)).ne',
      Real.log_prod (fun i _ => (div_pos (jp i w e) (up w e)).ne')]
    simp only [Real.log_div (jp _ w e).ne' (up w e).ne']
    rw [← Finset.sum_congr rfl fun i _ => (mul_sub (p w) (-log (j i (U w, step w i))) (-log (u (U w)))), ← Finset.mul_sum, neg_add, mul_add]
    congr 2
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [Finset.sum_congr rfl fun w _ => l w, Finset.sum_add_distrib, Finset.sum_comm, ← H_law p U] at g
  have r : ∀ i, ∑ w, (p w * -log (j i (U w, step w i)) - p w * -log (u (U w))) = H (j i) - H u := fun i => by
    rw [Finset.sum_sub_distrib, ← H_law p U, ← H_law p fun w => (U w, step w i)]
  rw [Finset.sum_congr rfl fun i _ => r i] at g
  simp only [I]
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib]
  rw [Finset.sum_sub_distrib] at g
  linarith

/-- the same with the sizes of the parts -/
theorem budget_card {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (step : W → ∀ i, O i) (inj : Function.Injective step) (U : W → V) :
    ∑ i, I p U (fun w => step w i) ≤ H (law p U) + (∑ i, log (Fintype.card (O i)) - H p) := by
  have := budget h one step inj U
  have := Finset.sum_le_sum fun i (_ : i ∈ univ) => H_le_card h one fun w => step w i
  linarith

/-- A part that determines U knows all of it. -/
theorem I_determined (p : W → ℝ) (U : W → V) (f : W → X) (g : X → V) (d : ∀ w, g (f w) = U w) :
    I p U f = H (law p U) := by
  classical
  have : H (law p fun w => (U w, f w)) = H (law p f) := by
    rw [H_law, H_law]
    refine Finset.sum_congr rfl fun w _ => ?_
    congr 3
    simp only [law, Prod.mk.injEq]
    refine Finset.sum_congr rfl fun w' _ => ?_
    by_cases e : f w' = f w
    · simp [e, ← d]
    · simp [e]
  rw [I, this]; ring

/-- information is never negative -/
theorem I_nonneg {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (U : W → V) (f : W → X) : 0 ≤ I p U f := by
  have g := gibbs h one (fun w => (U w, f w)) (fun x => law p U x.1 * law p f x.2)
    (fun x => mul_nonneg (law_nonneg h U _) (law_nonneg h f _))
    (by rw [Fintype.sum_prod_type]; simp [← Finset.mul_sum, law_total one])
    (fun w e => mul_pos (lt_of_lt_of_le e (le_law h U w)) (lt_of_lt_of_le e (le_law h f w)))
  have l : ∀ w, p w * -log (law p U (U w) * law p f (f w)) = p w * -log (law p U (U w)) + p w * -log (law p f (f w)) := fun w => by
    rcases (h w).eq_or_lt with e | e
    · simp [← e]
    rw [Real.log_mul (lt_of_lt_of_le e (le_law h U w)).ne' (lt_of_lt_of_le e (le_law h f w)).ne']; ring
  rw [Finset.sum_congr rfl fun w _ => l w, Finset.sum_add_distrib, ← H_law, ← H_law] at g
  unfold I; linarith

/-- **No free second copy.** If two different parts each determine U, the readiness is at least H(U), whatever the question U is. -/
theorem second_copy {p : W → ℝ} (h : ∀ w, 0 ≤ p w) (one : ∑ w, p w = 1) (step : W → ∀ i, O i) (inj : Function.Injective step) (U : W → V)
    (a b : Fin k) (ab : a ≠ b) (ga : O a → V) (gb : O b → V)
    (da : ∀ w, ga (step w a) = U w) (db : ∀ w, gb (step w b) = U w) :
    H (law p U) ≤ ∑ i, log (Fintype.card (O i)) - H p := by
  classical
  have := budget_card h one step inj U
  have two : ∑ i ∈ {a, b}, I p U (fun w => step w i) ≤ ∑ i, I p U (fun w => step w i) :=
    Finset.sum_le_sum_of_subset_of_nonneg (subset_univ _) fun i _ _ => I_nonneg h one U _
  rw [Finset.sum_pair ab, I_determined p U (fun w => step w a) ga da, I_determined p U (fun w => step w b) gb db] at two
  linarith

section laws
/-! Preparation laws.  This part is classical and needs neither reversibility nor finitely many ready states. -/
variable {Y : Type*} [Fintype Y]
/-- overlap of two laws: 0 = never confused, 1 = equal -/
noncomputable def overlap (p q : X → ℝ) : ℝ := ∑ x, √(p x) * √(q x)

/-- a channel never lowers the overlap -/
theorem overlap_mono (T : X → Y → ℝ) (T0 : ∀ x y, 0 ≤ T x y) (T1 : ∀ x, ∑ y, T x y = 1) (p q : X → ℝ) (p0 : ∀ x, 0 ≤ p x) (q0 : ∀ x, 0 ≤ q x) :
    overlap p q ≤ overlap (fun y => ∑ x, p x * T x y) (fun y => ∑ x, q x * T x y) := by
  unfold overlap
  calc _ = ∑ y, ∑ x, √(p x * T x y) * √(q x * T x y) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun x _ => ?_
        have : ∀ y, √(p x * T x y) * √(q x * T x y) = √(p x) * √(q x) * T x y := fun y => by
          rw [Real.sqrt_mul (p0 x), Real.sqrt_mul (q0 x)]
          calc _ = √(p x) * √(q x) * (√(T x y) * √(T x y)) := by ring
            _ = _ := by rw [Real.mul_self_sqrt (T0 x y)]
        simp only [this]; rw [← Finset.mul_sum, T1, mul_one]
    _ ≤ _ := Finset.sum_le_sum fun y _ => Real.sum_sqrt_mul_sqrt_le _ (fun x => mul_nonneg (p0 x) (T0 x y)) (fun x => mul_nonneg (q0 x) (T0 x y))

/-- **Independent copies of a preparation.** One channel (any apparatus, any amount of ready states) that turns p into p×p and q into q×q
exists only if the overlap c of p and q satisfies c = 0 or c ≥ 1 (never confused, or equal). -/
theorem no_law_cloning (T : X → X × X → ℝ) (T0 : ∀ x y, 0 ≤ T x y) (T1 : ∀ x, ∑ y, T x y = 1) (p q : X → ℝ) (p0 : ∀ x, 0 ≤ p x) (q0 : ∀ x, 0 ≤ q x)
    (cp : ∀ y, ∑ x, p x * T x y = p y.1 * p y.2) (cq : ∀ y, ∑ x, q x * T x y = q y.1 * q y.2) : overlap p q = 0 ∨ 1 ≤ overlap p q := by
  have m := overlap_mono T T0 T1 p q p0 q0
  simp only [cp, cq] at m
  have e : overlap (fun y : X × X => p y.1 * p y.2) (fun y => q y.1 * q y.2) = overlap p q * overlap p q := by
    unfold overlap
    rw [Fintype.sum_prod_type, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    rw [Real.sqrt_mul (p0 x), Real.sqrt_mul (q0 x)]; ring
  rw [e] at m
  have z : 0 ≤ overlap p q := Finset.sum_nonneg fun x _ => by positivity
  rcases z.eq_or_lt with h | h
  · exact Or.inl h.symm
  · right; by_contra c; push Not at c; nlinarith
end laws
end Info
#print axioms Info.budget
#print axioms Info.budget_card
#print axioms Info.I_determined
#print axioms Info.second_copy
#print axioms Info.I_nonneg
#print axioms Info.no_law_cloning
