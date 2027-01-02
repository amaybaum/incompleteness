import Std

/- Ordinary leading waves of two inward sources reach a marked station.
Positions i,j are residues in 0..3. Axial position k stands for w = k - 8.
Time labels are relative to the ordinary choice tick of the receiver.
There is no receiver command drive. -/
namespace Actuator
abbrev Field := Nat → Nat → Nat → Nat

def next (u v : Field) : Field := fun i j k =>
  let z := v ((i+1)%4) j k + v ((i+3)%4) j k
         + v i ((j+1)%4) k + v i ((j+3)%4) k + v i j (k+1) + v i j (k-1)
  ((z+1)/3 + 8 - u i j k) % 8

def centre (k : Nat) : Bool := k == 5 || k == 11
def inside (k : Nat) : Bool := k == 6 || k == 10
def outside (k : Nat) : Bool := k == 4 || k == 12
def payload (x y : Bool) (k : Nat) := if k < 8 then x.toNat else y.toNat

/-- Tick -5. The two waves have the same previous digit in either phase. -/
def old : Field := fun i j k =>
  if (i+j)%4 == 2 && centre k then (if j%2 == 0 then 1 else 5)
  else if i == 1 && j == 2 && k == 8 then 4 else 3

/-- Tick -4, before the marker. Two opposite arms from the unused source bits. -/
def arrive (a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 2 && (inside k || outside k) then
    let n := payload a b k + (if inside k then 1 else 3)
    if j%2 == 0 then n else 6-n
  else if i == 1 && j == 3 && k == 8 then 4 else 3

def mark (v : Field) : Field := fun i j k =>
  if (i+j)%4 == 0 && (inside k || outside k) then
    (v i j k + if j%2 == 0 then 1 else 7) % 8
  else v i j k

def put (x y : Bool) (v : Field) : Field := fun i j k =>
  if (i+j)%4 == 0 && centre k then
    let h := 1 - payload x y k
    (v i j k + if j%2 == 0 then h else 8-h) % 8
  else v i j k

def release (x y : Bool) (u v : Field) : Field × Field :=
  let m := mark v
  let d := put x y (next u m)
  let e := next m d
  let f := next d e
  (f, next e f)

def read (z : Field × Field) : Nat :=
  let p := next z.1 z.2
  let q := next z.2 p
  let r := next p q
  next q r 0 0 8

/- The following four explicit intermediate fields are certificates for the
local updates. The checks below consume no assumed truth tables. -/
def first (x y a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 0 && centre k then
    if j%2 == 0 then 5 - payload x y k else 1 + payload x y k
  else if (i+j)%4 == 2 && (centre k || k == 7 || k == 9) then
    let n := (if centre k then 4 else 2) + payload a b k
    if j%2 == 0 then n else 6-n
  else if i == 1 && j == 2 && k == 8 then 2 else 3

def second (x y a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 0 && (inside k || outside k) then
    if j%2 == 0 then 3 - payload x y k else 3 + payload x y k
  else if (i+j)%4 == 2 && inside k then (if j%2 == 0 then 5 else 1)
  else if k == 8 then
    if i == 0 && j == 2 then 2 + (a && b).toNat
    else if i == 2 && j == 0 then 2 + (a || b).toNat
    else if i == 3 && j == 3 then 4 - (a || b).toNat
    else if i == 1 && j == 3 then 2 else 3
  else 3

/-- Select a column in order 00,01,10,11. -/
def col (a b : Bool) (u v w z : Nat) : Nat :=
  if a then (if b then z else w) else (if b then v else u)

/-- At tick -1 the entire relevant field is independent of the payload. -/
def minusOne (a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 0 && centre k then (if j%2 == 0 then 1 else 5)
  else if (i+j)%4 == 2 && centre k then
    (if j%2 == 0 then 3-payload a b k else 3+payload a b k)
  else if (i+j)%4 == 2 && (k == 7 || k == 9) then
    let c := if k == 7 then col a b else col b a
    if i == 0 then c 4 4 3 4
    else if i == 1 then c 1 1 2 2
    else if i == 2 then c 4 5 4 4 else c 2 1 2 2
  else if k == 8 then
    if i == 0 && j == 3 then col a b 3 2 2 3
    else if i == 1 && j == 0 then col a b 2 3 3 3
    else if i == 1 && j == 2 then col a b 3 3 3 4 else 3
  else 3

def data (x y : Bool) : Field := fun i j k =>
  if inside k || outside k then
    (if j%2 == 0 then 2 + payload x y k else 4 - payload x y k)
  else if i == 1 && j == 3 && k == 8 then 4 else 3

def control (a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 2 && inside k then
    let c := if k == 6 then col a b else col b a
    if i == 0 then 1 else if i == 1 then c 4 4 5 5
    else if i == 2 then c 1 2 1 1 else c 5 4 5 5
  else if k == 8 && (i+j)%4 == 2 then
    if i == 0 then col a b 5 4 4 4
    else if i == 1 then 1+a.toNat+b.toNat
    else if i == 2 then 4 else col a b 1 2 2 2
  else if k == 7 || k == 9 then
    if i == 0 && j == 3 then col a b 3 2 2 3
    else if i == 1 && j == 0 then col a b 2 3 3 3 else 3
  else 3

def zero (x y a b : Bool) : Field := fun i j k =>
  if (i+j)%4 == 0 then data x y i j k else control a b i j k

def wanted (x y a b : Bool) : Nat :=
  4 - ((x && !a) || (y && !b)).toNat

theorem response (x y a b : Bool) :
    read (minusOne a b, zero x y a b) = wanted x y a b := by
  cases x <;> cases y <;> cases a <;> cases b <;> decide +kernel

/- Finite aperture. At radius 8 all represented sites have nonnegative k.
The axial k-1 truncation is never queried at an updating site with k=0. -/
def side (i : Nat) := min i (4-i)
def span (i j k : Nat) := side i + side j + (k-8) + (8-k)
def Same (r : Nat) (f g : Field) : Prop :=
  ∀ i j k, i < 4 → j < 4 → span i j k ≤ r → f i j k = g i j k

def check (p : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => p n && check p n

def tested (r : Nat) (f g : Field) : Bool :=
  check (fun i => check (fun j => check (fun k =>
    if span i j k ≤ r then f i j k == g i j k else true) 17) 4) 4

theorem checked {p : Nat → Bool} {n : Nat} (h : check p n = true) (i : Nat)
    (hi : i < n) : p i = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [check, Bool.and_eq_true] at h
    by_cases e : i = n
    · exact e.symm ▸ h.1
    · exact ih h.2 (by omega)

theorem tested_ok {r : Nat} {f g : Field} (hr : r ≤ 8) (h : tested r f g = true) :
    Same r f g := by
  intro i j k hi hj hs
  have hk : k < 17 := by unfold span at hs; omega
  have b := checked (checked (checked h i hi) j hj) k hk
  simpa only [if_pos hs, beq_iff_eq] using b

def certificate (x y a b : Bool) : Bool :=
  let m := mark (arrive a b)
  let p := first x y a b
  let q := second x y a b
  let r := minusOne a b
  tested 7 (put x y (next old m)) p &&
  tested 6 (next m p) q &&
  tested 5 (next p q) r &&
  tested 4 (next q r) (zero x y a b)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem certifies (x y a b : Bool) : certificate x y a b = true := by
  cases x <;> cases y <;> cases a <;> cases b <;> decide +kernel

theorem Same.small {f g : Field} {r t : Nat} (h : Same r f g) (ht : t ≤ r) : Same t f g := by
  intro i j k hi hj hr
  exact h i j k hi hj (Nat.le_trans hr ht)

theorem Same.trans {f g h : Field} {r : Nat} (p : Same r f g) (q : Same r g h) :
    Same r f h := by
  intro i j k hi hj hk
  exact (p i j k hi hj hk).trans (q i j k hi hj hk)

theorem side_bound {i : Nat} (hi : i < 4) :
    side ((i+1)%4) ≤ side i + 1 ∧ side ((i+3)%4) ≤ side i + 1 := by
  have cases : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases cases with h|h|h|h <;> subst i <;> decide

theorem next_same {u v u' v' : Field} {r : Nat} (hu : Same r u u')
    (hv : Same (r+1) v v') : Same r (next u v) (next u' v') := by
  intro i j k hi hj hk
  have ai := side_bound hi
  have aj := side_bound hj
  unfold span at hk
  have i1 := hv ((i+1)%4) j k (by omega) hj (by unfold span; omega)
  have i2 := hv ((i+3)%4) j k (by omega) hj (by unfold span; omega)
  have j1 := hv i ((j+1)%4) k hi (by omega) (by unfold span; omega)
  have j2 := hv i ((j+3)%4) k hi (by omega) (by unfold span; omega)
  have k1 := hv i j (k+1) hi hj (by unfold span; omega)
  have k2 := hv i j (k-1) hi hj (by unfold span; omega)
  simp only [next, i1, i2, j1, j2, k1, k2, hu i j k hi hj hk]

theorem mark_same {r : Nat} {v v' : Field} (h : Same r v v') :
    Same r (mark v) (mark v') := by
  intro i j k hi hj hk
  simp only [mark, h i j k hi hj hk]

theorem put_same {r : Nat} {v v' : Field} (x y : Bool) (h : Same r v v') :
    Same r (put x y v) (put x y v') := by
  intro i j k hi hj hk
  simp only [put, h i j k hi hj hk]

theorem through_zero {u v : Field} (x y a b : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    Same 5 (release x y u v).1 (minusOne a b) ∧
    Same 4 (release x y u v).2 (zero x y a b) := by
  have h := certifies x y a b
  simp only [certificate, Bool.and_eq_true] at h
  obtain ⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩ := h
  have m := mark_same hv
  have d := (put_same x y (next_same hu m)).trans (tested_ok (by decide) h₁)
  have e := (next_same (m.small (by decide : 6 ≤ 8)) d).trans (tested_ok (by decide) h₂)
  have f := (next_same (d.small (by decide : 5 ≤ 7)) e).trans (tested_ok (by decide) h₃)
  have g := (next_same (e.small (by decide : 4 ≤ 6)) f).trans (tested_ok (by decide) h₄)
  exact ⟨f,g⟩

theorem read_same {p q : Field × Field} (hp : Same 5 p.1 q.1) (hq : Same 4 p.2 q.2) :
    read p = read q := by
  have a := next_same (hp.small (by decide : 3 ≤ 5)) hq
  have b := next_same (hq.small (by decide : 2 ≤ 4)) a
  have c := next_same (a.small (by decide : 1 ≤ 3)) b
  have d := next_same (b.small (by decide : 0 ≤ 2)) c
  exact d 0 0 8 (by decide) (by decide) (by decide)

/-- Terminal response for arbitrary exterior material, given actual incoming
waves and two stationary units in the two apertures at ticks -5 and -4. -/
theorem chosen {u v : Field} (x y a b : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    read (release x y u v) = 4 - ((x && !a) || (y && !b)).toNat := by
  obtain ⟨p,q⟩ := through_zero x y a b hu hv
  exact (read_same (q := (minusOne a b,zero x y a b)) p q).trans (response x y a b)

/-- The physical control word first enters the receiving dynamics before
the decision tick. At that tick the four words give a raw trit nearby. -/
theorem command_sum {u v : Field} (x y a b : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    (release x y u v).2 1 1 8 = 1 + a.toNat + b.toNat :=
  (through_zero x y a b hu hv).2 1 1 8 (by decide) (by decide) (by decide)

end Actuator
