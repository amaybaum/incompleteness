import Mathlib
/-! U3.  Exact restoration, no probabilities.  The memory shows `good m` after every round; in round i it is hit by error e i (whatever it does: `bad m e`),
then a reversible step of memory and outside runs, possibly a different one at every round. -/
namespace Exact
variable {Mem Out Err M A : Type*}

/-- the outside after n rounds -/
def outs (step : ℕ → Mem × Out → Mem × Out) (bad : Err → Mem) (start : Out) : (n : ℕ) → (Fin n → Err) → Out
  | 0, _ => start
  | n+1, e => (step n (bad (e (Fin.last n)), outs step bad start n (fun i => e i.castSucc))).2

/-- **B2 for exact restoration.** Message and outside together determine the whole error history and the initial state of the outside. -/
theorem outside_and_message_know (step : ℕ → Mem × Out → Mem × Out) (inj : ∀ n, Function.Injective (step n)) (bad : M → Err → Mem)
    (hb : ∀ m, Function.Injective (bad m)) (good : M → Mem) (n : ℕ)
    (restored : ∀ m, ∀ i < n, ∀ (e : Fin (i+1) → Err) a, (step i (bad m (e (Fin.last i)), outs step (bad m) a i (fun j => e j.castSucc))).1 = good m)
    (m : M) {a a' : Out} {e e' : Fin n → Err} (h : outs step (bad m) a n e = outs step (bad m) a' n e') : a = a' ∧ e = e' := by
  induction n with
  | zero => exact ⟨h, Subsingleton.elim _ _⟩
  | succ n ih =>
    have r := restored m n (by omega) e a
    have r' := restored m n (by omega) e' a'
    have q := inj n (Prod.ext (r.trans r'.symm) h)
    have q1 := hb m (Prod.ext_iff.1 q).1
    obtain ⟨rfl, q2⟩ := ih (fun m i hi => restored m i (by omega)) (Prod.ext_iff.1 q).2
    refine ⟨rfl, funext fun i => ?_⟩
    induction i using Fin.lastCases with
    | last => exact q1
    | cast j => exact congrFun q2 j

/-- **The outside alone:** whatever it looks like at the end, at most |M| histories (with initial outsides) are compatible with it.
So all but log|M| of the history is readable without the message. -/
theorem few_histories [Fintype M] [Fintype Err] [Fintype Out] [DecidableEq Out] (step : ℕ → Mem × Out → Mem × Out)
    (inj : ∀ n, Function.Injective (step n)) (bad : M → Err → Mem) (hb : ∀ m, Function.Injective (bad m)) (good : M → Mem) (n : ℕ)
    (restored : ∀ m, ∀ i < n, ∀ (e : Fin (i+1) → Err) a, (step i (bad m (e (Fin.last i)), outs step (bad m) a i (fun j => e j.castSucc))).1 = good m)
    (final : Out) : Nat.card {p : Out × (Fin n → Err) // ∃ m, outs step (bad m) p.1 n p.2 = final} ≤ Fintype.card M := by
  classical
  let pick : {p : Out × (Fin n → Err) // ∃ m, outs step (bad m) p.1 n p.2 = final} → M := fun p => p.2.choose
  have : Function.Injective pick := by
    intro p p' h
    have a := p.2.choose_spec
    have b := p'.2.choose_spec
    have h' : p.2.choose = p'.2.choose := h
    rw [h'] at a
    obtain ⟨x, y⟩ := outside_and_message_know step inj bad hb good n restored _ (a.trans b.symm)
    exact Subtype.ext (Prod.ext x y)
  rw [← Nat.card_eq_fintype_card]; exact Nat.card_le_card_of_injective pick this

/-- **The message need not go out.** If errors act as shifts on the memory (x ↦ x + e), then moving the error into a blank place outside is a reversible step
that restores every message, and what lies outside is the error alone, the same for every message. -/
theorem exported_without_message {G : Type*} [AddCommGroup G] (c : M → G) (dec : G → G) (E : Set G) (ok : ∀ m, ∀ e ∈ E, dec (c m + e) = e) :
    ∃ step : G × G ≃ G × G, ∀ m, ∀ e ∈ E, step (c m + e, 0) = (c m, e) := by
  -- (x, y) ↦ (x, y + dec x) ↦ (x - y', y')
  refine ⟨(({ toFun := fun p => (p.1, p.2 + dec p.1), invFun := fun p => (p.1, p.2 - dec p.1), left_inv := fun p => by simp, right_inv := fun p => by simp } : G × G ≃ G × G)).trans
    { toFun := fun p => (p.1 - p.2, p.2), invFun := fun p => (p.1 + p.2, p.2), left_inv := fun p => by simp, right_inv := fun p => by simp }, fun m e he => ?_⟩
  simp [ok m e he]

/-- **A key is possible once.** Two values: the error is exported mixed with the message; the outside alone fits both errors. -/
theorem padded : ∃ step : (Bool × Bool) × Bool ≃ (Bool × Bool) × Bool,
    ∀ m e : Bool, step ((m, m ^^ e), false) = ((m, m), e ^^ m) := by
  refine ⟨{ toFun := fun p => ((p.1.1, p.1.1 ^^ p.2), p.1.2 ^^ p.2), invFun := fun p => ((p.1.1, p.2 ^^ (p.1.1 ^^ p.1.2)), p.1.1 ^^ p.1.2), left_inv := ?_, right_inv := ?_ }, ?_⟩ <;>
  decide

/-- **B3 count.** What stays reachable (observer and everything that can still act on it) has at most R states; everything it will ever show is a function of these.
If all histories are to stay readable, |Err|^n ≤ R. -/
theorem reachable_must_grow {R W Future : Type*} [Fintype R] [Fintype Err] (n : ℕ) (state : (Fin n → Err) → R × W) (future : R → Future)
    (read : Future → Fin n → Err) (all : ∀ e, read (future (state e).1) = e) : Fintype.card Err ^ n ≤ Fintype.card R := by
  classical
  have : Function.Injective fun e : Fin n → Err => (state e).1 := fun e e' h => by
    have h' : (state e).1 = (state e').1 := h
    rw [← all e, h', all e']
  simpa using Fintype.card_le_of_injective _ this
end Exact
#print axioms Exact.outside_and_message_know
#print axioms Exact.few_histories
#print axioms Exact.exported_without_message
#print axioms Exact.padded
#print axioms Exact.reachable_must_grow
