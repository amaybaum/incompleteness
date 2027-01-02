import Mathlib
/-! C.  One budget for reading, copying, noise and repair.  Finite sets are the starts and part states usable in the task;
nothing is said about the size of the world. -/
open Finset
namespace Budget

/-- Hölder for k factors, in the form needed: the k-th roots of the normalised counts add up to at most 1. -/
theorem holder {V : Type*} [Fintype V] {k : ℕ} (hk : 0 < k) (x : Fin k → V → ℝ) (hx : ∀ i v, 0 ≤ x i v) (z : V → ℝ)
    (hz : ∀ v, 0 ≤ z v) (h : ∀ v, z v ^ k ≤ ∏ i, x i v) : (∑ v, z v) ^ k ≤ ∏ i, ∑ v, x i v := by
  have k0 : (k:ℝ) ≠ 0 := by positivity
  by_cases c : ∃ i, ∑ v, x i v = 0
  · obtain ⟨i, hi⟩ := c
    have hi' := (Finset.sum_eq_zero_iff_of_nonneg (fun v _ => hx i v)).1 hi
    have : ∀ v, z v = 0 := fun v => by
      have q := h v
      rw [Finset.prod_eq_zero (mem_univ i) (hi' v (mem_univ v))] at q
      exact pow_eq_zero_iff (by omega) |>.1 (le_antisymm q (pow_nonneg (hz v) k))
    simp only [this, Finset.sum_const_zero, zero_pow (by omega : k ≠ 0)]
    exact Finset.prod_nonneg fun i _ => Finset.sum_nonneg fun v _ => hx i v
  push Not at c
  have X : ∀ i, 0 < ∑ v, x i v := fun i => lt_of_le_of_ne (Finset.sum_nonneg fun v _ => hx i v) (c i).symm
  set P := ∏ i, ∑ v, x i v with hP
  have P0 : 0 < P := Finset.prod_pos fun i _ => X i
  have am : ∀ v, z v ≤ P ^ (1/(k:ℝ)) * ∑ i, (1/(k:ℝ)) * (x i v / ∑ w, x i w) := fun v => by
    have g := Real.geom_mean_le_arith_mean_weighted univ (fun _ : Fin k => 1/(k:ℝ)) (fun i => x i v / ∑ w, x i w)
      (fun _ _ => by positivity) (by simp [k0]) (fun i _ => div_nonneg (hx i v) (X i).le)
    refine le_trans ?_ (mul_le_mul_of_nonneg_left g (by positivity))
    rw [Real.finsetProd_rpow _ _ (fun i _ => div_nonneg (hx i v) (X i).le), ← Real.mul_rpow P0.le
      (Finset.prod_nonneg fun i _ => div_nonneg (hx i v) (X i).le), Finset.prod_div_distrib, ← hP, mul_div_cancel₀ _ P0.ne']
    calc z v = (z v ^ k) ^ (1/(k:ℝ)) := by
          rw [one_div, Real.pow_rpow_inv_natCast (hz v) (by omega)]
      _ ≤ _ := Real.rpow_le_rpow (pow_nonneg (hz v) k) (h v) (by positivity)
  have tot : ∑ v, z v ≤ P ^ (1/(k:ℝ)) := by
    refine (Finset.sum_le_sum fun v _ => am v).trans ?_
    rw [← Finset.mul_sum, Finset.sum_comm]
    have : ∀ i : Fin k, ∑ v, (1/(k:ℝ)) * (x i v / ∑ w, x i w) = 1/(k:ℝ) := fun i => by
      rw [← Finset.mul_sum, ← Finset.sum_div, div_self (X i).ne', mul_one]
    rw [Finset.sum_congr rfl fun i _ => this i]; simp [k0]
  calc (∑ v, z v) ^ k ≤ (P ^ (1/(k:ℝ))) ^ k := pow_le_pow_left₀ (Finset.sum_nonneg fun v _ => hz v) tot k
    _ = P := by rw [one_div, Real.rpow_inv_natCast_pow P0.le (by omega)]

section counting
variable {W V R : Type*} [Fintype W] [Fintype V] [DecidableEq V] [Fintype R] {k : ℕ} {O : Fin k → Type*} [∀ i, Fintype (O i)]

/-- **Copying with errors, any question.** W: possible starts (source, apparatus, noise, faults, in any correlation).
U: the question.  Each answer is compatible with at most M starts.  `step`: injective into k holders and a rest.  K: the starts for which
ALL holders answer U correctly with any decoders g.  Then K^k ≤ M^(k-1)·|O₁|⋯|O_k|·|R|. -/
theorem errors (hk : 0 < k) (step : W → (∀ i, O i) × R) (inj : Function.Injective step) (U : W → V) (M : ℕ)
    (hM : ∀ v, #{w | U w = v} ≤ M) (g : ∀ i, O i → V) :
    #{w | ∀ i, g i ((step w).1 i) = U w} ^ k ≤ M ^ (k-1) * ((∏ i, Fintype.card (O i)) * Fintype.card R) := by
  classical
  let K : V → ℕ := fun v => #{w | (∀ i, g i ((step w).1 i) = U w) ∧ U w = v}
  let x : Fin k → V → ℕ := fun i v => #{o | g i o = v}
  have sK : #{w | ∀ i, g i ((step w).1 i) = U w} = ∑ v, K v := by
    rw [Finset.card_eq_sum_card_fiberwise (f := U) (t := univ) (fun _ _ => mem_coe.2 (mem_univ _))]
    exact Finset.sum_congr rfl fun v _ => by simp only [K, Finset.filter_filter]
  have sx : ∀ i, ∑ v, x i v = Fintype.card (O i) := fun i => by
    rw [← Finset.card_univ, Finset.card_eq_sum_card_fiberwise (f := g i) (t := univ) (fun _ _ => mem_coe.2 (mem_univ _))]
  have a : ∀ v, K v ≤ M := fun v => (Finset.card_le_card fun w hw => by simp at hw ⊢; exact hw.2).trans (hM v)
  have b : ∀ v, K v ≤ (∏ i, x i v) * Fintype.card R := fun v => by
    rw [← Fintype.card_piFinset, ← Finset.card_univ, ← Finset.card_product]
    refine Finset.card_le_card_of_injOn step (fun w hw => ?_) inj.injOn
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hw
    simp only [coe_product, coe_univ, Set.mem_prod, mem_coe, Fintype.mem_piFinset, mem_filter, mem_univ, true_and, Set.mem_univ, and_true]
    exact fun i => (hw.1 i).trans hw.2
  have c : ∀ v, K v ^ k ≤ (M^(k-1) * Fintype.card R) * ∏ i, x i v := fun v => by
    obtain ⟨j, rfl⟩ : ∃ j, k = j+1 := ⟨k-1, by omega⟩
    rw [pow_succ, Nat.add_sub_cancel]
    calc K v ^ j * K v ≤ M^j * ((∏ i, x i v) * Fintype.card R) := Nat.mul_le_mul (Nat.pow_le_pow_left (a v) j) (b v)
      _ = _ := by ring
  obtain ⟨i0⟩ : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  set C := M^(k-1) * Fintype.card R with hC
  have fin := holder hk (fun i v => if i = i0 then (C:ℝ) * x i v else x i v)
    (fun i v => by split_ifs <;> positivity) (fun v => (K v:ℝ)) (fun v => by positivity) (fun v => by
      rw [show (∏ i, if i = i0 then (C:ℝ) * x i v else (x i v:ℝ)) = C * ∏ i, (x i v:ℝ) by
        rw [← Finset.mul_prod_erase _ _ (mem_univ i0), ← Finset.mul_prod_erase _ (fun i => (x i v:ℝ)) (mem_univ i0), if_pos rfl, mul_assoc]
        congr 2
        exact Finset.prod_congr rfl fun i hi => if_neg (Finset.ne_of_mem_erase hi)]
      exact_mod_cast c v)
  have e : (∏ i, ∑ v, if i = i0 then (C:ℝ) * x i v else (x i v:ℝ)) = C * ∏ i, (Fintype.card (O i):ℝ) := by
    rw [← Finset.mul_prod_erase _ _ (mem_univ i0), ← Finset.mul_prod_erase _ (fun i => (Fintype.card (O i):ℝ)) (mem_univ i0), ← mul_assoc]
    congr 1
    · simp only [if_true]; rw [← Finset.mul_sum, ← sx i0]; push_cast; rfl
    · refine Finset.prod_congr rfl fun i hi => ?_
      simp only [if_neg (Finset.ne_of_mem_erase hi), ← sx i]; push_cast; rfl
  rw [e] at fin
  rw [sK]
  have : ((∑ v, K v : ℕ):ℝ)^k ≤ ((C * ∏ i, Fintype.card (O i) : ℕ):ℝ) := by push_cast; exact_mod_cast fin
  calc _ ≤ C * ∏ i, Fintype.card (O i) := by exact_mod_cast this
    _ = _ := by rw [hC]; ring

/-- **Exact copies.** N source states, M apparatus states, k holders each determining the source state: N^k·M ≤ |O₁|⋯|O_k|·|R|. -/
theorem copies {S A : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Nonempty A] (hk : 0 < k) (step : S × A → (∀ i, O i) × R)
    (inj : Function.Injective step) (g : ∀ i, O i → S) (h : ∀ s a i, g i ((step (s,a)).1 i) = s) :
    Fintype.card S ^ k * Fintype.card A ≤ (∏ i, Fintype.card (O i)) * Fintype.card R := by
  classical
  have := errors hk step inj Prod.fst (Fintype.card A) (fun s => by
    rw [← Finset.card_univ]
    refine Finset.card_le_card_of_injOn Prod.snd (fun _ _ => mem_coe.2 (mem_univ _)) ?_
    rintro ⟨a, b⟩ ha ⟨c, d⟩ hc e
    simp at ha hc e; simp [ha, hc, e]) g
  have full : ({w : S × A | ∀ i, g i ((step w).1 i) = w.1} : Finset (S × A)) = univ := by
    ext ⟨s, a⟩; simp [h s a]
  rw [full, Finset.card_univ, Fintype.card_prod, mul_pow] at this
  have p : 0 < Fintype.card A := Fintype.card_pos
  obtain ⟨j, rfl⟩ : ∃ j, k = j+1 := ⟨k-1, by omega⟩
  rw [Nat.add_sub_cancel] at this
  refine Nat.le_of_mul_le_mul_left (c := Fintype.card A ^ j) ?_ (by positivity)
  calc _ = Fintype.card S ^ (j+1) * Fintype.card A ^ (j+1) := by ring
    _ ≤ _ := this

/-- **Ready states needed.** If all parts together have N·D·M states, then D ≥ N^(k-1). -/
theorem ready {S A : Type*} [Fintype S] [Nonempty S] [DecidableEq S] [Fintype A] [Nonempty A] (hk : 0 < k) (step : S × A → (∀ i, O i) × R)
    (inj : Function.Injective step) (g : ∀ i, O i → S) (h : ∀ s a i, g i ((step (s,a)).1 i) = s) (D : ℕ)
    (size : (∏ i, Fintype.card (O i)) * Fintype.card R = Fintype.card S * D * Fintype.card A) : Fintype.card S ^ (k-1) ≤ D := by
  have := copies hk step inj g h
  rw [size] at this
  have p : 0 < Fintype.card A := Fintype.card_pos
  have q : 0 < Fintype.card S := Fintype.card_pos
  obtain ⟨j, rfl⟩ : ∃ j, k = j+1 := ⟨k-1, by omega⟩
  refine Nat.le_of_mul_le_mul_left (c := Fintype.card S * Fintype.card A) ?_ (by positivity)
  calc _ = Fintype.card S ^ (j+1) * Fintype.card A := by simp; ring
    _ ≤ _ := this
    _ = _ := by ring
end counting

section rounds
variable {Mem Out A E : Type*}
def outs (step : Mem × Out → Mem × Out) (bad : E → Mem) (sup : A → Out) : (n : ℕ) → (Fin n → E) → A → Out
  | 0, _, a => sup a
  | n+1, e, a => (step (bad (e (Fin.last n)), outs step bad sup n (fun i => e i.castSucc) a)).2

/-- injectivity inside `outside_pays` (#2143), isolated -/
theorem outs_inj (step : Mem × Out → Mem × Out) (inj : Function.Injective step)
    (bad : E → Mem) (hb : Function.Injective bad) (sup : A → Out) (hs : Function.Injective sup) (good : Mem) (n : ℕ)
    (restored : ∀ i < n, ∀ (e : Fin (i+1) → E) a, (step (bad (e (Fin.last i)), outs step bad sup i (fun j => e j.castSucc) a)).1 = good) :
    ∀ m ≤ n, Function.Injective (fun p : A × (Fin m → E) => outs step bad sup m p.2 p.1) := by
  intro m
  induction m with
  | zero => rintro _ ⟨a, e⟩ ⟨a', e'⟩ h; exact Prod.ext (hs h) (Subsingleton.elim _ _)
  | succ m ih =>
    rintro hm ⟨a, e⟩ ⟨a', e'⟩ h
    have q := inj (Prod.ext ((restored m (by omega) e a).trans (restored m (by omega) e' a').symm) h)
    have q1 := hb (Prod.ext_iff.1 q).1
    have q2 := @ih (by omega) (a, fun j => e j.castSucc) (a', fun j => e' j.castSucc) (Prod.ext_iff.1 q).2
    obtain ⟨rfl, q3⟩ := Prod.ext_iff.1 q2
    refine Prod.ext rfl (funext fun i => ?_)
    induction i using Fin.lastCases with
    | last => exact q1
    | cast j => exact congrFun q3 j

/-- **One budget for sustained repair and copying.** n rounds; in each round the memory suffers one of E faults and is exactly restored;
S: everything ever read and still held (all rounds together), A: apparatus ignorance.  After n rounds k disjoint parts of the outside
each determine S.  Then |S|^k·|A|·|E|^n ≤ |outside|. -/
theorem one_budget {S R : Type*} {k : ℕ} {O : Fin k → Type*} [∀ i, Fintype (O i)] [Fintype R] [Fintype S] [DecidableEq S] [Fintype A]
    [Fintype E] [Nonempty A] [Nonempty E] (hk : 0 < k)
    (step : Mem × Out → Mem × Out) (inj : Function.Injective step) (bad : E → Mem) (hb : Function.Injective bad)
    (sup : S × A → Out) (hs : Function.Injective sup) (good : Mem) (n : ℕ)
    (restored : ∀ i < n, ∀ (e : Fin (i+1) → E) a, (step (bad (e (Fin.last i)), outs step bad sup i (fun j => e j.castSucc) a)).1 = good)
    (parts : Out → (∀ i, O i) × R) (hp : Function.Injective parts) (g : ∀ i, O i → S)
    (held : ∀ s a e i, g i ((parts (outs step bad sup n e (s, a))).1 i) = s) :
    Fintype.card S ^ k * (Fintype.card A * Fintype.card E ^ n) ≤ (∏ i, Fintype.card (O i)) * Fintype.card R := by
  have J := outs_inj step inj bad hb sup hs good n restored n le_rfl
  have := copies (A := A × (Fin n → E)) hk (fun w => parts (outs step bad sup n w.2.2 (w.1, w.2.1))) (by
    rintro ⟨s, a, e⟩ ⟨s', a', e'⟩ h
    have := @J ((s, a), e) ((s', a'), e') (hp h)
    simp only [Prod.mk.injEq] at this ⊢; tauto) g (fun s a i => held s a.1 a.2 i)
  simpa [Fintype.card_prod] using this
end rounds

section possible
/-- **Attained.** With k holders over the group G, one holding the source and the others ready at 0, one bijection of all parts copies the
complete state exactly k times and leaves the apparatus noise alone. -/
theorem attained {G A : Type*} [AddCommGroup G] (j : ℕ) : ∃ T : ((Fin (j+1) → G) × A) → ((Fin (j+1) → G) × A), Function.Bijective T ∧
    ∀ s a, T (fun i => if i = 0 then s else 0, a) = (fun _ => s, a) := by
  refine ⟨fun w => (fun i => if i = 0 then w.1 0 else w.1 i + w.1 0, w.2), Function.bijective_iff_has_inverse.2
    ⟨fun w => (fun i => if i = 0 then w.1 0 else w.1 i - w.1 0, w.2), fun w => ?_, fun w => ?_⟩, fun s a => ?_⟩
  · ext i <;> simp; split_ifs with h <;> simp [h]
  · ext i <;> simp; split_ifs with h <;> simp [h]
  · ext i <;> simp; intro h; simp [h]

/-- **No type distinction.** Any function f of any source is read with the source untouched, by one bijection that uses |V| ready states,
whatever f is (one slot, the other slot, their parity, or f = everything). -/
theorem any_function {S V : Type*} [AddCommGroup V] (f : S → V) : ∃ T : S × V → S × V, Function.Bijective T ∧ ∀ s, T (s, 0) = (s, f s) :=
  ⟨fun w => (w.1, w.2 + f w.1), Function.bijective_iff_has_inverse.2 ⟨fun w => (w.1, w.2 - f w.1), fun w => by simp, fun w => by simp⟩,
    fun s => by simp⟩
end possible

section needed
/-- without injectivity: two holders and one noise bit in four joint states -/
theorem needs_injective : ∃ step : Bool × Bool → (Fin 2 → Bool) × Unit, (∀ s a i, (step (s,a)).1 i = s) ∧
    ¬ Fintype.card Bool ^ 2 * Fintype.card Bool ≤ (∏ _i : Fin 2, Fintype.card Bool) * Fintype.card Unit :=
  ⟨fun w => (fun _ => w.1, ()), fun _ _ _ => rfl, by simp⟩
end needed
end Budget
#print axioms Budget.errors
#print axioms Budget.copies
#print axioms Budget.ready
#print axioms Budget.one_budget
#print axioms Budget.attained
#print axioms Budget.any_function
#print axioms Budget.needs_injective
