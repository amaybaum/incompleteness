import Return

/- Native site comparison. No autonomous event log is assumed. -/
namespace Delayed

def fwd : Nat → State → State
  | 0, s => s
  | n+1, s => tick (fwd n s)

theorem evolution (n : Nat) (s r : State) :
    fwd n (add s r) = add (fwd n s) (fwd n r) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [fwd, ih, linear, fwd, fwd]

def site8 (s : State) := (s.q 8, s.p 8)

theorem switches (s : State) (ok : Prior s) :
    Prior (add s d) ∧ (add s d).q 1 = !(s.q 1) ∧
    exteriorEq (fwd 2 (add s d)) (fwd 2 s) ∧
    exteriorEq (fwd 3 (add s d)) (fwd 3 s) ∧
    site8 (fwd 6 (add s d)) = site8 (fwd 6 s) ∧
    (fwd 7 (add s d)).q 8 = !((fwd 7 s).q 8) := by
  obtain ⟨f,e,g,_⟩ := reappears s
  refine ⟨admissible ok,f,e,g,?_,?_⟩
  · rw [evolution]
    have a : (fwd 6 d).q 8 = false := by decide
    have b : (fwd 6 d).p 8 = false := by decide
    simp only [site8, add, a, b, Bool.xor_false]
  · rw [evolution]
    have a : (fwd 7 d).q 8 = true := by decide
    simp [add,a]

def setP0 (v : Bool) (s : State) : State :=
  ⟨s.q, fun i => if i = 0 then v else s.p i⟩
theorem erased (s : State) (v : Bool) (n : Nat) :
    fwd n (setP0 v (fwd 2 (add s d))) = fwd n (setP0 v (fwd 2 s)) := by
  have a : fwd 2 d = pOnly := ext (by decide) (by decide)
  rw [evolution,a]
  apply congrArg (fwd n)
  apply ext
  · intro i
    simp [setP0, add, pOnly]
  · intro i
    by_cases h : i = 0 <;> simp [setP0, add, pOnly, h]
#print axioms switches
#print axioms erased
end Delayed
