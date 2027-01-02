import Combined
import StripePair

/- Two subsequent raw slices still identify the substituted pair.
   Adapt the A calculation to the *combined* field with a different
   code, signed transverse phase and a new address convention. -/
namespace AfterUse
open StripeWake Unified
set_option maxHeartbeats 2000000

def replace (r : Bool) (x : Slice) (m : Int) : Slice :=
  fun i j w => if i%4 = 0 ∧ j%4 = 0 ∧ w = sign r 16 then m else x i j w

def seen (x : Field) (r u v : Bool) (i : Nat) : Int × Int :=
  let n := 163+20*i
  let now := replace r (x (n+1)) (word u v)
  let first := update (x n) now
  let second := update now first
  (first 0 0 (sign r 17), second 0 0 (sign r 16) % 2)

theorem read (k : K) (a b r u v : Bool) (i : Nat) :
    seen (witness k a b r) r u v i =
      (3 + ((xor u v).toNat : Int), (u.toNat : Int)) := by
  have ⟨h,g,j⟩ := memory (!a) (!b) i
  have ⟨p,q⟩ := inner (!a) (!b) i
  cases r <;>
    simp [seen,replace,update,neighbours,witness,mirror,liftField,sign,
      Unified.trace,archive,paint,
      show ¬163+20*i<71 by omega,show ¬163+20*i+1<71 by omega,
      show 163+20*i-60=103+20*i by omega,
      show 163+20*i+1-60=104+20*i by omega,h,g,j,p,q]
  all_goals cases a <;> cases b <;> cases u <;> cases v <;> decide +kernel

theorem retained (k : K) (a b r : Bool) (x : Field)
    (h : Law x (mirror r (setting k a b)))
    (start0 : x 0 = witness k a b r 0) (start1 : x 1 = witness k a b r 1)
    (u v : Bool) (i : Nat) :
    seen x r u v i = (3 + ((xor u v).toNat : Int), (u.toNat : Int)) := by
  have eq : x = witness k a b r := funext fun n =>
    (unique _ _ _ h (mirrorLaw _ _ _ (lift k a b)) start0 start1 n).1
  rw [eq,read]

theorem injective : ∀ u v p q : Bool,
    ((3 + ((xor u v).toNat : Int), (u.toNat : Int)) =
     (3 + ((xor p q).toNat : Int), (p.toNat : Int))) ↔ u = p ∧ v = q := by
  decide +kernel

#print axioms retained
end AfterUse
