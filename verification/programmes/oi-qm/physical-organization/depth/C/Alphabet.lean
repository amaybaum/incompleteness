import Std

/- Finite reverse exposure. Each parent contributes two equal-mass
   possibilities for the next bit, either one hit and one miss or two
   misses. The comparator keeps all its inactive parents at score zero. -/
namespace Alphabet
abbrev Cell := Nat × Bool

def total (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => f x + total f xs

def before (ps : List Cell) : List Nat := ps.map Prod.fst

def after : List Cell → List Nat
  | [] => []
  | (x,true) :: ps => x :: (x+1) :: after ps
  | (x,false) :: ps => x :: x :: after ps

def missing : List Cell → Nat
  | [] => 0
  | (_,true) :: ps => missing ps
  | (_,false) :: ps => missing ps + 1

def quiet (ps : List Cell) : Prop := ∀ x, (x,false) ∈ ps → x=0

def convex (f : Nat → Nat) : Prop := ∀ x y, x ≤ y → f (x+1) + f y ≤ f (y+1) + f x
def mix (f : Nat → Nat) (x : Nat) := f x + f (x+1)

theorem preserves {f : Nat → Nat} (h : convex f) : convex (mix f) := by
  intro x y e
  have := h x y e
  have := h (x+1) (y+1) (by omega)
  unfold mix
  omega

theorem bound (ps : List Cell) {f : Nat → Nat} (h : convex f) :
    total f (after ps) + missing ps * f 1 ≤
      total (mix f) (before ps) + missing ps * f 0 := by
  induction ps with
  | nil => simp [after, before, total, missing]
  | cons p ps ih =>
    obtain ⟨x,b⟩ := p
    have hs : f 1 + f x ≤ f (x+1) + f 0 := h 0 x (Nat.zero_le _)
    unfold before at *
    cases b <;> simp only [List.map_cons, after, total, missing, Nat.succ_mul, mix] <;> omega

theorem exactQuiet (ps : List Cell) (hq : quiet ps) (f : Nat → Nat) :
    total f (after ps) + missing ps * f 1 =
      total (mix f) (before ps) + missing ps * f 0 := by
  induction ps with
  | nil => simp [after, before, total, missing]
  | cons p ps ih =>
    obtain ⟨x,b⟩ := p
    have tail := ih (fun i hi => hq i (List.mem_cons_of_mem _ hi))
    unfold before at *
    cases b with
    | false =>
      have e := hq x List.mem_cons_self
      subst x
      simp only [List.map_cons, after, total, missing, Nat.succ_mul, mix, Nat.zero_add]
      omega
    | true =>
      simp only [List.map_cons, after, total, missing, mix]
      omega

/-- At each step the two populations have the same number of
    inactive positions. Only the comparator is constrained to keep
    inactive positions among the zero scores. -/
inductive Trace : List Nat → List Nat → Prop where
  | start (xs : List Nat) : Trace xs xs
  | expose (p q : List Cell) (eq : missing p = missing q) (zero : quiet q)
      (hist : Trace (before p) (before q)) : Trace (after p) (after q)

theorem convexOrder {xs ys : List Nat} (h : Trace xs ys)
    (f : Nat → Nat) (hc : convex f) : total f xs ≤ total f ys := by
  induction h generalizing f with
  | start => exact Nat.le_refl _
  | expose p q eq z _ ih =>
    have A := bound p hc
    rw [eq] at A
    have B := exactQuiet q z f
    have C := ih (mix f) (preserves hc)
    omega

theorem excess {xs ys : List Nat} (h : Trace xs ys) (b : Nat) :
    total (fun x => x-b) xs ≤ total (fun x => x-b) ys := by
  apply convexOrder h
  intro x y e
  dsimp only
  omega

#print axioms preserves
#print axioms bound
#print axioms exactQuiet
#print axioms convexOrder
#print axioms excess
end Alphabet
