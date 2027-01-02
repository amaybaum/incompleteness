/- Cell part of law M+.  Directions 0..5 = +x,-x,+y,-y,+z,-z.  A gas state is a number below 64 (bit b = particle in direction b). -/
def bit (g b : Nat) : Bool := g.testBit b
def put (g b : Nat) (v : Bool) : Nat := if g.testBit b = v then g else g ^^^ (1 <<< b)
def cnt (g : Nat) : Nat := ((List.range 6).filter (fun b => bit g b)).length
/-- momentum along axis a, shifted by one to stay in Nat -/
def mom (g a : Nat) : Nat := 1 + (if bit g (2*a) then 1 else 0) - (if bit g (2*a+1) then 1 else 0)
def full (g a : Nat) : Bool := bit g (2*a) && bit g (2*a+1)
def empty (g a : Nat) : Bool := !bit g (2*a) && !bit g (2*a+1)
def setA (g a : Nat) (v : Bool) : Nat := put (put g (2*a) v) (2*a+1) v
def axes (p : Nat → Bool) : List Nat := (List.range 3).filter p
/-- gas collision -/
def col (g : Nat) : Nat :=
  match axes (full g), axes (empty g) with
  | [f], [_, _] => setA (setA g f false) ((f+1)%3) true
  | [_, _], [e] => setA (setA g e true) ((e+1)%3) false
  | [f], [e] => setA (setA g f false) e true
  | _, _ => g
/-- pay k head-on pairs, k = 1,2,3 -/
def pay (k g : Nat) : Option Nat :=
  match k, axes (full g), axes (empty g) with
  | 3, [_, _, _], _ => some 0
  | 2, [f, f'], [] => some (setA (setA g f false) f' false)
  | 1, [f, f'], [] => some (setA g ((3 - f - f' + 2)%3) false)
  | 1, [f], [] => some (setA g f false)
  | 1, [f], [e] => if f = ((3 - f - e) + 2)%3 then some (setA g f false) else none
  | 1, [_, _], [e] => some (setA g ((e+2)%3) false)
  | _, _, _ => none
def ord (i : Nat) : Nat := [0,2,4,1,3,5].getD i 0
def pos (d : Nat) : Nat := [0,3,1,4,2,5].getD d 0
/-- the turning step: signal direction d, gas g without d; next occupied direction in the cycle -/
def turn (d g : Nat) : Nat × Nat :=
  if bit g d then (d, g) else
  let S := put g d true
  let q := ((List.range 6).map (fun j => (pos d + 1 + j) % 6)).find? (fun q => bit S (ord q))
  let o := ord (q.getD 0)
  (o, put S o false)

theorem col_bijective : ∀ g < 64, ∀ h < 64, col g = col h → g = h := by decide +kernel
theorem col_conserves : ∀ g < 64, col g < 64 ∧ cnt (col g) = cnt g ∧ ∀ a < 3, mom (col g) a = mom g a := by decide +kernel
/-- paying k pairs costs 2k units, keeps the momentum, and different states stay different: so paying back is its inverse -/
theorem pay_conserves : ∀ k < 4, ∀ g < 64, ∀ h ∈ pay k g, h < 64 ∧ cnt h + 2*k = cnt g ∧ ∀ a < 3, mom h a = mom g a := by decide +kernel
theorem pay_injective : ∀ k < 4, ((List.range 64).filterMap (pay k)).Nodup := by decide +kernel
theorem turn_injective : ((List.range 384).map (fun i => let r := turn (i/64) (i%64); 64*r.1 + r.2)).Nodup := by decide +kernel
theorem turn_conserves : ∀ d < 6, ∀ g < 64, (turn d g).1 < 6 ∧ cnt (turn d g).2 = cnt g ∧
    ∀ a < 3, mom (turn d g).2 a + (if (turn d g).1 = 2*a then 1 else 0) + (if d = 2*a+1 then 1 else 0)
           = mom g a + (if d = 2*a then 1 else 0) + (if (turn d g).1 = 2*a+1 then 1 else 0) := by decide +kernel
#eval IO.println (toString ((List.range 64).map col))
#eval IO.println (toString ([1,2,3].map (fun k => (List.range 64).map (fun g => (pay k g).getD 255))))
#print axioms col_bijective
#print axioms col_conserves
#print axioms pay_conserves
#print axioms pay_injective
#print axioms turn_injective
#print axioms turn_conserves
