import Std

/- Finite supports per output vertex. No global finiteness. -/
namespace PC.Reset
variable {V : Type}
abbrev Bits (V : Type) := V → Bool
abbrev Graph (V : Type) := V → List V
def add (f h : Bits V) : Bits V := fun a => f a ^^ h a
def parity (f : Bits V) : List V → Bool
  | [] => false
  | a :: xs => f a ^^ parity f xs

theorem split (f h : Bits V) (xs : List V) :
    parity (add f h) xs = (parity f xs ^^ parity h xs) := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    rw [parity, ih, parity, parity]
    exact (by decide : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

theorem zero_sum (xs : List V) : parity (fun _ => false) xs = false := by
  induction xs <;> simp_all [parity]

theorem swap (w : V → V → Bool) (xs ys : List V) :
    parity (fun a => parity (w a) ys) xs =
    parity (fun b => parity (fun a => w a b) xs) ys := by
  induction xs with
  | nil => exact (zero_sum ys).symm
  | cons i xs ih =>
    rw [parity, ih]
    exact (split (w i) (fun b => parity (fun a => w a b) xs) ys).symm

def wave (g : Graph V) (q p : Bits V) : Nat → Bits V
  | 0 => q
  | 1 => fun a => parity q (g a) ^^ p a
  | n+2 => fun a => parity (wave g q p (n+1)) (g a) ^^ wave g q p n a

theorem superpose (g : Graph V) (q p h k : Bits V) (t : Nat) :
    wave g (add q h) (add p k) t = add (wave g q p t) (wave g h k t) := by
  have rearrange : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide
  induction t using Nat.strongRecOn with
  | ind t ih =>
    funext i
    match t with
    | 0 => rfl
    | 1 =>
      simp only [wave, split]
      exact rearrange _ _ _ _
    | n+2 =>
      rw [wave, ih (n+1) (by omega), ih n (by omega)]
      simp only [split]
      exact rearrange _ _ _ _

/-- At any coordinate where two independent idle histories differ, no common
    loaded equipment offset, however distributed, makes them agree. -/
theorem no_idle_erase (g : Graph V) (q p r s h k : Bits V) (t : Nat) (a : V)
    (idle : wave g q p t a ≠ wave g r s t a) :
    wave g (add q h) (add p k) t a ≠ wave g (add r h) (add s k) t a := by
  rw [superpose, superpose]
  exact fun eq => idle (Bool.xor_left_inj.mp eq)

variable [DecidableEq V]
def unitBit (j : V) : Bits V := fun i => decide (i = j)
def reciprocal (g : Graph V) : Prop :=
  ∀ a b, parity (unitBit b) (g a) = parity (unitBit a) (g b)

theorem unit_symm (a b : V) : unitBit a b = unitBit b a := by
  simp [unitBit, eq_comm]

/-- The physical response to toggling one previous bit. -/
def response (g : Graph V) (a b : V) :=
  wave g (fun _ => false) (unitBit b) 3 a

theorem formula (g : Graph V) (a b : V) :
    response g a b = (parity (fun x => parity (unitBit b) (g x)) (g a) ^^ unitBit b a) := by
  simp [response, wave, zero_sum]

theorem response_swap (g : Graph V) (h : reciprocal g) (a b : V) :
    response g a b = response g b a := by
  have via (j : V) :
      (fun x => parity (unitBit j) (g x)) = (fun x => parity (unitBit x) (g j)) :=
    funext fun x => h x j
  rw [formula, formula, via b, via a, unit_symm b a, swap unitBit]
  have sym (i : V) : (fun j => unitBit j i) = unitBit i := funext fun j => unit_symm j i
  simp only [sym]

theorem flip (g : Graph V) (q p : Bits V) (a b : V) :
    wave g q (add p (unitBit b)) 3 a = (wave g q p 3 a ^^ response g a b) := by
  have e : add q (fun _ => false) = q := by funext i; simp [add]
  have z := congrFun (superpose g q p (fun _ => false) (unitBit b) 3) a
  rw [e] at z
  exact z

/-- For a=q8, b=q10, either every p10-pair disagrees at q8,
    or every p8-pair agrees at q10. Either is fatal to the isolated preset. -/
theorem reset_dichotomy (g : Graph V) (h : reciprocal g) (a b : V) :
    (∀ q p, wave g q (add p (unitBit b)) 3 a ≠ wave g q p 3 a) ∨
    (∀ q p, wave g q (add p (unitBit a)) 3 b = wave g q p 3 b) := by
  cases hv : response g a b with
  | false =>
    right
    intro q p
    rw [flip, response_swap g h b a, hv, Bool.xor_false]
  | true =>
    left
    intro q p
    rw [flip, hv]
    cases wave g q p 3 a <;> decide

/-- b and a have exactly one common neighbour in the reference 12-cycle.
    Only the displayed fragment matters, so the rest can be left blank. -/
def ringPart : Graph Nat
  | 10 => [9,11]
  | 9 => [8,10]
  | 11 => [10,0]
  | 8 => [7,9]
  | 7 => [6,8]
  | _ => []

theorem baseline : response ringPart 10 8 = true ∧ response ringPart 8 10 = true := by decide

#print axioms split
#print axioms zero_sum
#print axioms swap
#print axioms superpose
#print axioms no_idle_erase
#print axioms unit_symm
#print axioms formula
#print axioms response_swap
#print axioms flip
#print axioms reset_dichotomy
#print axioms baseline
end PC.Reset
