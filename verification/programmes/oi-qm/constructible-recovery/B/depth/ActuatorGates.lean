import ActuatorLocal

namespace Actuator

def one (z : Field × Field) : Field := next z.1 z.2
def two (z : Field × Field) : Field := next z.2 (one z)

/-- Two local enables followed by two masked raw bits at distinct sites. -/
def gates (z : Field × Field) (x y a b : Bool) : Prop :=
  one z 0 0 7 = (if a && b then 3 else 2+x.toNat) ∧
  one z 0 0 9 = (if a && b then 3 else 2+y.toNat) ∧
  two z 0 0 6 = 4 - (x && !a).toNat ∧
  two z 0 0 10 = 4 - (y && !b).toNat

theorem gates_cut (x y a b : Bool) : gates (minusOne a b, zero x y a b) x y a b := by
  unfold gates
  cases x <;> cases y <;> cases a <;> cases b <;> decide +kernel

theorem gated {u v : Field} (x y a b : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    gates (release x y u v) x y a b := by
  obtain ⟨r,s⟩ := through_zero x y a b hu hv
  have m := next_same (r.small (by decide : 3 ≤ 5)) s
  have n := next_same (s.small (by decide : 2 ≤ 4)) m
  unfold gates two one
  rw [n 0 0 6 (by decide) (by decide) (by decide), n 0 0 10 (by decide) (by decide) (by decide),
      m 0 0 7 (by decide) (by decide) (by decide), m 0 0 9 (by decide) (by decide) (by decide)]
  exact gates_cut x y a b
end Actuator
