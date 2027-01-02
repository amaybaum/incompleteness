import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
/-! OI's kind of law: `next i = F i (values now of the neighbours of i) - (value before of i)`, no self-term.
If the sites can be coloured with two colours so that neighbours differ (cubic lattice, even torus), the digits fall into
TWO WORLDS that never influence each other, for ANY `F`, linear or not. `now i` and `before i` are in different worlds. -/
namespace TwoWorlds
variable {ι K : Type*} [AddCommGroup K]

/-- state: (now, before) -/
def step (F : ι → (ι → K) → K) (s : (ι → K) × (ι → K)) : (ι → K) × (ι → K) := (fun i => F i s.1 - s.2 i, s.1)

/-- `s` and `s'` have the same digits in world `b`: `now i` for sites of colour `b`, `before i` for the others -/
def Same (c : ι → Bool) (b : Bool) (s s' : (ι → K) × (ι → K)) : Prop :=
  (∀ i, c i = b → s.1 i = s'.1 i) ∧ (∀ i, c i ≠ b → s.2 i = s'.2 i)

/-- one tick: world `b` alone decides world `b` (whose colour label flips) -/
theorem same_step (F : ι → (ι → K) → K) (N : ι → Set ι) (c : ι → Bool)
    (only : ∀ i u v, (∀ j ∈ N i, u j = v j) → F i u = F i v) (col : ∀ i, ∀ j ∈ N i, c j ≠ c i)
    (b : Bool) (s s' : (ι → K) × (ι → K)) (h : Same c b s s') : Same c (!b) (step F s) (step F s') := by
  refine ⟨fun i hi => ?_, fun i hi => ?_⟩
  · have e := only i s.1 s'.1 fun j hj => h.1 j (by
      have := col i j hj; rw [hi] at this; revert this; cases c j <;> cases b <;> simp)
    have e' := h.2 i (by rw [hi]; cases b <;> simp)
    simp only [step, e, e']
  · exact h.1 i (by revert hi; cases c i <;> cases b <;> simp)

/-- **Two worlds for ever.** Whatever is read in one world, at any time, says nothing about the other one:
it doesn't change if the other world is changed at will. -/
theorem two_worlds (F : ι → (ι → K) → K) (N : ι → Set ι) (c : ι → Bool)
    (only : ∀ i u v, (∀ j ∈ N i, u j = v j) → F i u = F i v) (col : ∀ i, ∀ j ∈ N i, c j ≠ c i)
    (b : Bool) (s s' : (ι → K) × (ι → K)) (h : Same c b s s') (t : ℕ) :
    Same c (Nat.rec b (fun _ x => !x) t) ((step F)^[t] s) ((step F)^[t] s') := by
  induction t with
  | zero => exact h
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply']; exact same_step F N c only col _ _ _ ih

/-- **Control: a self-term joins the worlds** (one site, two values, `next = now - before`): the same `now`, different
`before`, and one tick later `now` differs. Without a self-term `next = - before` only swaps the two worlds' labels. -/
theorem control_self_term : ∃ s s' : (Fin 1 → ZMod 2) × (Fin 1 → ZMod 2), s.1 = s'.1 ∧
    (step (fun i u => u i) s).2 = (step (fun i u => u i) s').2 ∧
    ((step (fun i u => u i))^[2] s).2 ≠ ((step (fun i u => u i))^[2] s').2 ∧
    ((step (fun _ _ => (0 : ZMod 2)))^[2] s).1 = ((step (fun _ _ => (0 : ZMod 2)))^[2] s').1 :=
  ⟨(fun _ => 1, fun _ => 0), (fun _ => 1, fun _ => 1), rfl, by decide, by decide, by decide⟩

section Line
variable {R : Type*} [Field R]
/-- the linear law on the endless line -/
def line (a : R) (i : ℤ) (u : ℤ → R) : R := a * (u (i - 1) + u (i + 1))

/-- **A digit carried for ever by a moving pair of cells.** Linear law on an ENDLESS line. Two starts that agree in one
world except for the record's digit `now 0`: at every time `t`, cells `t` and `-t` both show the difference, multiplied
by `a ^ t`. So both cells fix the record's digit if `a` is invertible, for a reader who knows all other digits of that
world at the start. (For `a = 0` the statement is empty. Nothing is said about finite rings or cells at rest.) -/
theorem fact_lasts (a : R) (s s' : (ℤ → R) × (ℤ → R)) (h1 : ∀ i, i ≠ 0 → i % 2 = 0 → s.1 i = s'.1 i)
    (h2 : ∀ i, i % 2 ≠ 0 → s.2 i = s'.2 i) (t : ℕ) :
    ((step (line a))^[t] s).1 t - ((step (line a))^[t] s').1 t = a ^ t * (s.1 0 - s'.1 0) ∧
    ((step (line a))^[t] s).1 (-t) - ((step (line a))^[t] s').1 (-t) = a ^ t * (s.1 0 - s'.1 0) := by
  have key : ∀ t : ℕ, (∀ i : ℤ, (i + t) % 2 = 0 → (t : ℤ) < i ∨ i < -t →
        ((step (line a))^[t] s).1 i = ((step (line a))^[t] s').1 i) ∧
      (∀ i : ℤ, (i + t) % 2 ≠ 0 → (t : ℤ) ≤ i ∨ i ≤ -t →
        ((step (line a))^[t] s).2 i = ((step (line a))^[t] s').2 i) ∧
      ((step (line a))^[t] s).1 t - ((step (line a))^[t] s').1 t = a ^ t * (s.1 0 - s'.1 0) ∧
      ((step (line a))^[t] s).1 (-t) - ((step (line a))^[t] s').1 (-t) = a ^ t * (s.1 0 - s'.1 0) := by
    intro t
    induction t with
    | zero =>
      refine ⟨fun i hi h => h1 i (by omega) (by simpa using hi), fun i hi _ => h2 i (by simpa using hi), ?_, ?_⟩ <;> simp
    | succ t ih =>
      obtain ⟨o, p, q, r⟩ := ih
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      set u := (step (line a))^[t] s
      set v := (step (line a))^[t] s'
      push_cast
      refine ⟨fun i hi h => ?_, fun i hi h => ?_, ?_, ?_⟩
      · simp only [step, line]
        rw [o (i - 1) (by omega) (by omega), o (i + 1) (by omega) (by omega), p i (by omega) (by omega)]
      · exact o i (by omega) (by omega)
      · simp only [step, line]
        rw [o (t + 1 + 1) (by omega) (by omega), p (t + 1) (by omega) (by omega), add_sub_cancel_right]
        rw [pow_succ]; linear_combination a * q
      · simp only [step, line]
        rw [show (-((t : ℤ) + 1) + 1) = -t by ring, o (-((t : ℤ) + 1) - 1) (by omega) (by omega),
          p (-((t : ℤ) + 1)) (by omega) (by omega)]
        rw [pow_succ]; linear_combination a * r
  exact (key t).2.2
end Line
end TwoWorlds
#print axioms TwoWorlds.two_worlds
#print axioms TwoWorlds.fact_lasts
#print axioms TwoWorlds.control_self_term
