import Std
namespace Calibration

/- A selected terminal is a uniform-half bound on the retained histories.
   A branch with both certificates costs nothing. A discarded sibling of
   no larger mass costs one factor two, even if that sibling never misses. -/
inductive Tree where
  | done (success error : Nat)
  | branch (l r : Tree)

def Tree.total : Tree → Nat
  | .done x y => x + y
  | .branch l r => l.total + r.total
def Tree.missed : Tree → Nat
  | .done _ y => y
  | .branch l r => l.missed + r.missed

inductive Protected : Nat → Tree → Prop where
  | terminal {n x y : Nat} (h : x ≤ y) : Protected n (.done x y)
  | both {n : Nat} {l r : Tree} (p : Protected n l) (q : Protected n r) :
      Protected n (.branch l r)
  | left {n : Nat} {l r : Tree} (p : Protected n l) (h : r.total ≤ l.total) :
      Protected (n+1) (.branch l r)
  | right {n : Nat} {l r : Tree} (q : Protected n r) (h : l.total ≤ r.total) :
      Protected (n+1) (.branch l r)

theorem floor {n : Nat} {t : Tree} (hp : Protected n t) :
    t.total ≤ 2^(n+1) * t.missed := by
  induction hp with
  | @terminal n x y h =>
    have pow : 2 ≤ 2^(n+1) := by
      rw [Nat.pow_succ]
      have pos : 0 < 2^n := Nat.two_pow_pos n
      omega
    exact Nat.le_trans (show x + y ≤ 2*y by omega) (Nat.mul_le_mul_right y pow)
  | both _ _ l r =>
    rw [Tree.total,Tree.missed,Nat.mul_add]
    exact Nat.add_le_add l r
  | left _ h ih =>
    rw [Tree.total,Tree.missed,Nat.pow_succ,Nat.mul_add]
    rw [Nat.mul_comm _ 2,Nat.mul_assoc]
    omega
  | right _ h ih =>
    rw [Tree.total,Tree.missed,Nat.pow_succ,Nat.mul_add]
    rw [Nat.mul_comm _ 2,Nat.mul_assoc,Nat.mul_assoc]
    omega

abbrev Pair := Bool × Bool
abbrev Table := Bool → Bool → Pair → Pair
def Rigid (f : Table) (u c k : Bool) : Prop := ∀ p r, (f u c (p,r)).1 = (p ^^ k)
def H (x : Pair) : Pair := (x.2,x.1)
def C (x y : Pair) : Pair × Pair := ((x.1,x.2 ^^ y.2),(x.1 ^^ y.1,y.2))
def sense (f : Table) (w : Pair) (c r : Bool) : Pair × Bool :=
  ((w.1,(f w.1 c (w.2,r)).1),c ^^ w.1)

structure Sample where
  v : Bool
  first : Bool
  second : Bool
  flagP : Bool

/-- Apply H to (k,v). S on this candidate may exchange a flag into
    a vacant socket. A second S with that socket as source can
    exchange the candidate with the previous store. Both charges
    are present, but an empty source suppresses the whole second S. -/
def tryOne (f : Table) (u c k : Bool) (s : Sample) (old : Pair) : Pair :=
  let m := sense f (H (k,s.v)) c s.first
  let flag := if m.2 = (c ^^ u) then some (true,s.flagP) else none
  match flag with
  | none => old
  | some a =>
    let z := sense f a false s.second
    if z.2 then m.1 else old

theorem replace {f : Table} {u c k : Bool} (h : Rigid f u c k)
    (s : Sample) (old : Pair) :
    tryOne f u c k s old = if s.v = u then (u,false) else old := by
  by_cases eq : s.v = u
  · simp [tryOne,sense,H,eq,h k s.first]
  · simp [tryOne,sense,H,eq]

def repeatOn (f : Table) (u c k : Bool) : List Sample → Pair → Pair
  | [], old => old
  | s::tail, old => repeatOn f u c k tail (tryOne f u c k s old)

def absent (u : Bool) : List Sample → Bool
  | [] => true
  | s::tail => (s.v != u) && absent u tail

theorem stored {f : Table} {u c k : Bool} (h : Rigid f u c k)
    (xs : List Sample) (p : Bool) :
    repeatOn f u c k xs (u,p) = (u, p && absent u xs) := by
  induction xs generalizing p with
  | nil => simp [repeatOn,absent]
  | cons s tail ih =>
    rw [repeatOn, replace h]
    by_cases eq : s.v = u
    · simp [eq,absent,ih]
    · have neq : (s.v != u) = true := bne_iff_ne.mpr eq
      simp [eq,absent,ih,neq]

/-- The store's visible bias u is cancelled by a recipient with that q.
    The target arrives only after the trials. -/
def useStore (t st : Pair) (u z : Bool) : Pair × Bool :=
  let y := C (H t) st
  (H y.1,(C y.2 (u,z)).2.1)

theorem attempt {f : Table} {u c k : Bool} (h : Rigid f u c k)
    (xs : List Sample) (a b p z : Bool) :
    useStore (a,b) (repeatOn f u c k xs (u,p)) u z =
      ((a ^^ (p && absent u xs),b), b) := by
  rw [stored h]
  cases u <;> cases b <;> rfl

#print axioms floor
#print axioms replace
#print axioms stored
#print axioms attempt
end Calibration
