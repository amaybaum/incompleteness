import ActuatorGates

namespace Actuator

def bounded (v : Field) := ∀ i j k, v i j k < 8

/-- Recover the older raw digit of a free step. -/
theorem recover (u v : Field) (hu : bounded u) : next (next u v) v = u := by
  funext i j k
  have b := hu i j k
  simp only [next]
  omega

/-- A proposed free realization starts with f,g (ticks -3,-2). It must
supply the same actual release apertures as a single-site override of 01. -/
structure Matches (z : Symbol) (x y : Bool) (f g : Field) : Prop where
  older : bounded f
  newer : bounded g
  past : Same 5 (next f g) (minusOne false true)
  present : Same 4 (next g (next f g))
    (setAt 0 1 7 (level z) (zero x y false true))

def preimage (z : Symbol) (x y : Bool) : Field :=
  let p := minusOne false true
  next p (next (setAt 0 1 7 (level z) (zero x y false true)) p)

theorem reverse_cut {z : Symbol} {x y : Bool} {f g : Field} (h : Matches z x y f g) :
    Same 3 f (preimage z x y) := by
  have a := next_same h.present h.past
  rw [recover g _ h.newer] at a
  have b := next_same (h.past.small (by decide : 3 ≤ 5)) a
  rw [recover f _ h.older] at b
  exact b

theorem needed (x y : Bool) :
    preimage .plus x y 0 0 7 = 3-x.toNat ∧
    preimage .minus x y 3 1 7 = 3+x.toNat := by
  cases x <;> cases y <;> decide +kernel

/-- A fresh load at w=-3 cannot change either tested site at w=-1 on that
same tick. No preparation, however large, can give the exact prescribed pair
of apertures by free motion from that load for either nonzero override. -/
theorem obstruction (z : Symbol) (hz : z ≠ .silent) (y : Bool)
    (f g : Bool → Field)
    (fresh : ∀ i j, f false i j 7 = f true i j 7)
    (h : ∀ x, Matches z x y (f x) (g x)) : False := by
  have e := reverse_cut (h false)
  have d := reverse_cut (h true)
  cases z with
  | silent => exact hz rfl
  | plus =>
    have b := fresh 0 0
    rw [e 0 0 7 (by decide) (by decide) (by decide),
        d 0 0 7 (by decide) (by decide) (by decide),
        (needed false y).1, (needed true y).1] at b
    contradiction
  | minus =>
    have b := fresh 3 1
    rw [e 3 1 7 (by decide) (by decide) (by decide),
        d 3 1 7 (by decide) (by decide) (by decide),
        (needed false y).2, (needed true y).2] at b
    contradiction
end Actuator
