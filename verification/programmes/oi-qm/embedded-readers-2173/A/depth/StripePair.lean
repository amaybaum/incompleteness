import StripeUse
set_option maxHeartbeats 2000000

namespace StripeWake
open Bins

def innerCode (a b : Bool) : Int :=
  if b then 3 else if a then 2 else 4

theorem innerCheck : ∀ a b : Bool, ∀ k : Fin 8,
    view (pack a b (103+20*k.val)) 15 = innerCode a b ∧
    view (pack a b (104+20*k.val)) 14 = 3 := by
  decide +kernel

theorem inner (a b : Bool) (k : Nat) :
    path a b (103+20*k) 15 = innerCode a b ∧ path a b (104+20*k) 14 = 3 := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k < 8
    · rw [(represents a b (103+20*k) (by omega)).1,(represents a b (104+20*k) (by omega)).1]
      exact innerCheck a b ⟨k,h⟩
    have prev := ih (k-3) (by omega)
    rw [show 103+20*k=103+20*(k-3)+60 by omega,show 104+20*k=104+20*(k-3)+60 by omega,
        advance a b (103+20*(k-3)) (by omega),advance a b (104+20*(k-3)) (by omega)]
    exact prev

abbrev Slice := Int → Int → Int → Int

def change (x : Slice) (m : Int) : Slice :=
  fun i j w => if i%4 = 0 ∧ j%4 = 0 ∧ w = 16 then m else x i j w

def update (x y : Slice) : Slice :=
  fun i j w => ((1 + neighbours (fun _ => y) 0 i j w)/3 - x i j w) % 8

/-- Use positive axial orientation. At one selected recurrence replace
only the designated current memory in the transverse quotient. Two free
updates suffice for a joint decoder of the replacement in every context. -/
theorem readPair (a b u v : Bool) (k : Nat) :
    let old := liftField (path a b) (103+20*k)
    let now := change (liftField (path a b) (104+20*k)) (code u v)
    let first := update old now
    let second := update now first
    first 0 0 17 = output u v ∧ second 0 0 16 % 2 = 1-(u.toNat:Int) := by
  have ⟨h,g,j⟩ := memory a b k
  have ⟨p,q⟩ := inner a b k
  simp [update,neighbours,liftField,change,paint,h,g,j,p,q]
  cases a <;> cases b <;> cases u <;> cases v <;> decide +kernel

end StripeWake
