import Fibre

/- A weighted, finite triple-score inequality. No use of real logarithms.
   Extra weight for a hit is nonnegative in each coordinate. -/
namespace Price
open RecoveryFibre

structure Odds where
  unit : Nat
  x : Nat
  y : Nat
  p : Nat

/-- A true error bit is a miss. bad means the parity guess differs
from the XOR of the two individual guesses. -/
def pay (o : Odds) (bad : Bool) (e : BitPair) :=
  (if e.1 then o.unit else o.unit+o.x) *
  (if e.2 then o.unit else o.unit+o.y) *
  (if ((e.1 ^^ e.2) ^^ bad) then o.unit else o.unit+o.p)

def sum4 (b : BitPair → Nat) :=
  b (false,false) + b (false,true) + b (true,false) + b (true,true)

def z (o : Odds) := sum4 (pay o false)
def deficit (o : Odds) := o.x * o.y * o.p

theorem consistent_max (o : Odds) :
    sum4 (pay o true) + deficit o = z o := by
  simp [z,sum4,pay,deficit,Nat.add_mul,Nat.mul_add]
  ac_rfl

variable {S : Type} {k n : Nat}
-- At each cut the choice (score, mismatch) may vary with all later inputs.
def Rules (S : Type) : Nat → Type
  | 0 => Unit
  | k+1 => (S → Word k → Bool × Bool) × Rules S k

def score (o : Odds) (pad : Bool) (decision : Bool × Bool) (e : BitPair) :=
  if decision.1 then
    4 * pay o decision.2 e +
    (if pad && decision.2 && !e.1 && !e.2 then 4 * deficit o else 0)
  else z o

def stakes (o : Odds) (pad : Bool) : {m : Nat} → Rules S m → Tickets S m
  | 0, _ => ()
  | t+1, f => ((fun s x => score o pad (f.1 s x)), stakes o pad (m := t) f.2)

theorem normalized (o : Odds) (f : Rules S k) : valid (z o) (stakes o true f) := by
  induction k with
  | zero => trivial
  | succ k ih =>
    simp only [valid,stakes]
    refine ⟨?_,ih _⟩
    intro s x
    change sum4 (score o true (f.1 s x)) = _
    cases e : f.1 s x with
    | mk take bad =>
      cases take
      · simp [sum4,score]
        omega
      cases bad
      · simp [score,z,sum4,Nat.mul_add]
      rw [← consistent_max]
      simp [sum4,score,Nat.mul_add]
      <;> omega

theorem smaller (o : Odds) (a : Script S n) (f : Rules S n)
    (w : S → Nat) (x : S × Word n) :
    reward w a (stakes o false f) x ≤ reward w a (stakes o true f) x := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    simp only [stakes,reward]
    apply Nat.mul_le_mul _ (ih _ _ _)
    simp [score]
    split <;> omega

theorem totals {X : Type} (g h : X → Nat) (p : ∀ x, g x ≤ h x) (l : List X) :
    amount g l ≤ amount h l := by
  unfold amount
  induction l with
  | nil => exact Nat.le_refl _
  | cons x l ih =>
    simp only [total,if_true]
    exact Nat.add_le_add (p x) ih

/-- Uniform full stock and label counts, with any terminal weighting.
    Divide by (4*z)^n times terminal weight to get the normalized moment. -/
theorem triple (o : Odds) (a : Script S n) (f : Rules S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l) (w : S → Nat) :
    amount (reward w a (stakes o false f)) (box l (words n)) ≤
      (4*z o)^n * amount w l := by
  rw [← product_law a (stakes o true f) _ (normalized o f) l h cover w]
  exact totals _ _ (smaller o a f w) _

end Price
