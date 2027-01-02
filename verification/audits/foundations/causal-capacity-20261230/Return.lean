import Std

/- Standalone checks for the two-bit visible junction in Return.md. -/
namespace OIReturn

abbrev Pair := Bool × Bool
abbrev Tape := Nat → Pair

structure World where
  v : Pair
  h : Bool
  feed : Tape
  out : Tape

def push (a : Pair) (s : Tape) : Tape
  | 0 => a
  | n+1 => s n

def pop (s : Tape) : Tape := fun n => s (n+1)

theorem restore (s : Tape) : push (s 0) (pop s) = s := by
  funext n
  cases n <;> rfl

def act (d u : Bool) : Pair := (d, u ^^ d)

def step (w : World) : World :=
  ⟨((w.feed 0).1, w.h ^^ w.v.1), w.v.1, pop w.feed,
   push (act w.v.2 (w.feed 0).2) w.out⟩

def back (w : World) : World :=
  ⟨(w.h, (w.out 0).1), w.v.2 ^^ w.h,
   push (w.v.1, (w.out 0).2 ^^ (w.out 0).1) w.feed, pop w.out⟩

theorem cancel (a b : Bool) : ((a ^^ b) ^^ b) = a := by
  cases a <;> cases b <;> rfl

theorem undo (w : World) : back (step w) = w := by
  cases w with
  | mk v h f o =>
    change World.mk (v.1, v.2) ((h ^^ v.1) ^^ v.1)
      (push ((f 0).1, ((f 0).2 ^^ v.2) ^^ v.2) (pop f)) o = _
    rw [cancel, cancel]
    exact congrArg (fun s => World.mk v h s o) (restore f)

theorem redo (w : World) : step (back w) = w := by
  cases w with
  | mk v h f o =>
    change World.mk (v.1, (v.2 ^^ h) ^^ h) h f
      (push ((o 0).1, ((o 0).2 ^^ (o 0).1) ^^ (o 0).1) (pop o)) = _
    rw [cancel, cancel]
    exact congrArg (fun s => World.mk v h f s) (restore o)

def run (w : World) : Nat → World
  | 0 => w
  | t+1 => step (run w t)

theorem feed_at (w : World) (t j : Nat) :
    (run w t).feed j = w.feed (j+t) := by
  induction t generalizing j with
  | zero => rfl
  | succ t ih =>
    change (run w t).feed (j+1) = _
    rw [ih, show j + 1 + t = j + (t + 1) by omega]

theorem sample (w : World) (t : Nat) :
    (run w (t+1)).v.1 = (w.feed t).1 := by
  change ((run w t).feed 0).1 = _
  rw [feed_at, Nat.zero_add]

theorem readback (w : World) (t : Nat) :
    (run w (t+2)).v.2 = ((run w t).v.1 ^^ (run w (t+1)).v.1) := rfl

theorem used (w : World) (t : Nat) :
    (run w (t+3)).out 0 =
      act ((run w t).v.1 ^^ (run w (t+1)).v.1) (w.feed (t+2)).2 := by
  change act _ ((run w (t+2)).feed 0).2 = _
  rw [feed_at, Nat.zero_add]
  rfl

theorem sensitive (x u : Bool) :
    (act (false ^^ x) u).2 ≠ (act (true ^^ x) u).2 := by
  cases x <;> cases u <;> decide

def masked (x b h : Bool) : Pair := (b, h ^^ x)

theorem masks (x b h : Bool) : masked x (masked x b h).1 (masked x b h).2 = (b,h) :=
  Prod.ext rfl (cancel h x)

theorem first (w : World) :
    (run w 1).v = masked w.v.1 (w.feed 0).1 w.h := rfl

theorem second (w : World) :
    (run w 2).v = masked w.v.1 (w.feed 1).1 (w.feed 0).1 := by
  change (_, w.v.1 ^^ (w.feed 0).1) = _
  rw [Bool.xor_comm]
  rfl

theorem later (w : World) (t : Nat) :
    (run w (t+3)).v = masked (w.feed t).1 (w.feed (t+2)).1 (w.feed (t+1)).1 := by
  apply Prod.ext
  · exact sample w (t+2)
  · rw [readback w (t+1), sample w t, sample w (t+1), Bool.xor_comm]
    rfl

theorem erased (w z : World) (t : Nat) (hf : w.feed = z.feed) :
    (run w (t+3)).v = (run z (t+3)).v := by
  rw [later, later, hf]

/-- For every endpoint and fixed target bit, both hidden histories occur locally.
    Here b is the previous visible sample and a is the previous hidden bit. -/
def contextMap (a b c : Bool) : Pair × Bool := ((c, a ^^ b), b)

theorem rich (v : Pair) (b : Bool) :
    contextMap (v.2 ^^ b) b v.1 = (v,b) := by
  unfold contextMap
  rw [cancel]

theorem unique_context (a b c : Bool) (v : Pair) (k : Bool) :
    contextMap a b c = (v,k) ↔ a = (v.2 ^^ k) ∧ b = k ∧ c = v.1 := by
  rcases v with ⟨x,y⟩
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases k <;> decide

/-- A two-time observation recovers the root sample despite row collapse. -/
theorem recover (w : World) :
    ((run w 2).v.2 ^^ (run w 1).v.1) = w.v.1 :=
  cancel w.v.1 (run w 1).v.1

#print axioms rich
#print axioms unique_context
#print axioms recover
#print axioms undo
#print axioms redo
#print axioms readback
#print axioms sample
#print axioms used
#print axioms sensitive
#print axioms masks
#print axioms first
#print axioms second
#print axioms later
#print axioms erased

end OIReturn
