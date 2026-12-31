import Std

/- Serial exchanges and a local reusable meter. Timing is scaled to integer data.
   r/s is the remaining conformal reach before a trip. A post-return processing
   interval divides the remainder by b. The application has b,s >= 1. -/
namespace PhysicalLifetime

def available (b : Nat) : Nat → Nat → List Nat → Prop
  | r, _, [] => 0 < r
  | r, s, d::ds => s*d < r ∧ available b (r-s*d) (s*b) ds

def bill (b : Nat) : List Nat → Nat
  | [] => 0
  | d::ds => d + b * bill b ds

theorem deadline (b r s : Nat) (ds : List Nat) :
    available b r s ds ↔ s * bill b ds < r := by
  induction ds generalizing r s with
  | nil => simp [available, bill]
  | cons d ds ih =>
    rw [available, ih, bill, Nat.mul_add, ← Nat.mul_assoc]
    omega

def geometric (b : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 1+b*geometric b n

theorem uniform (b d n : Nat) :
    bill b (List.replicate n d) = d*geometric b n := by
  induction n with
  | zero => simp [bill, geometric]
  | succ n ih =>
    rw [List.replicate_succ, bill, ih, geometric, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm b]

theorem lower (b d : Nat) (ds : List Nat) (h : ∀ x ∈ ds, d ≤ x) :
    d*geometric b ds.length ≤ bill b ds := by
  induction ds with
  | nil => simp [bill, geometric]
  | cons x xs ih =>
    rw [List.length_cons, geometric, Nat.mul_add, Nat.mul_one, bill, Nat.mul_left_comm d]
    exact Nat.add_le_add (h x (by simp)) (Nat.mul_le_mul_left _ (ih (fun y hy => h y (by simp [hy]))))

theorem geometric_identity (b n : Nat) (hb : 1 ≤ b) :
    (b-1)*geometric b n + 1 = b^n := by
  induction n with
  | zero => simp [geometric]
  | succ n ih =>
    rw [geometric, Nat.pow_succ, ← ih, Nat.mul_add, Nat.mul_one, Nat.add_mul,
      Nat.one_mul, Nat.mul_left_comm (b-1), Nat.mul_comm b]
    omega

/-- If a charged battery is the only energy source, a net loss e per cycle
    is distinct from the working reserve w which survives each cycle. -/
def powered (w e : Nat) : Nat → Nat → Prop
  | stock, 0 => w ≤ stock
  | stock, n+1 => w+e ≤ stock ∧ powered w e (stock-e) n

theorem energy (w e stock n : Nat) : powered w e stock n ↔ w + n*e ≤ stock := by
  induction n generalizing stock with
  | zero => simp [powered]
  | succ n ih =>
    rw [powered, ih, Nat.succ_mul]
    omega

/-- Equal-energy binary rails. At successive local contacts, a sample first
    flips a pointer, the pointer switches an actuator, and the same sample
    clears the pointer. Keeping the sample is part of the state. -/
structure Device where
  sample : Bool
  pointer : Bool
  actuator : Bool
  deriving DecidableEq

def sense (v : Device) := {v with pointer := v.pointer ^^ v.sample}
def act (v : Device) := {v with actuator := v.actuator ^^ v.pointer}
def cycle (v : Device) := sense (act (sense v))

theorem action (a x : Bool) :
    (sense ⟨x,false,a⟩).pointer = x ∧
    cycle ⟨x,false,a⟩ = ⟨x,false,a ^^ x⟩ := by
  cases a <;> cases x <;> decide

theorem undo (v : Device) : cycle (cycle v) = v := by
  obtain ⟨x,r,a⟩ := v
  cases x <;> cases r <;> cases a <;> decide

def repeated (v : Device) : Nat → Device
  | 0 => v
  | n+1 => cycle (repeated v n)

theorem repeat_two (v : Device) (n : Nat) : repeated v (n+2) = repeated v n := by
  rw [repeated, repeated, undo]

def useList : List Bool → Bool → Bool
  | [], a => a
  | x::xs, a => useList xs (cycle ⟨x,false,a⟩).actuator

theorem erase_pair (xs : List Bool) (a : Bool) :
    useList (true::true::xs) a = useList (false::false::xs) a := by
  cases a <;> rfl

#print axioms deadline
#print axioms uniform
#print axioms lower
#print axioms geometric_identity
#print axioms energy
#print axioms action
#print axioms undo
#print axioms repeat_two
#print axioms erase_pair

end PhysicalLifetime
