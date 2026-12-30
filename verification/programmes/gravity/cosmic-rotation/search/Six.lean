/- Six orientations, two binary readings. Self-contained Lean 4.
   Rational probabilities. No symmetry of a joint law or independence is imposed. -/
namespace Six

structure Law where
  p : Rat
  q : Rat
  j : Rat
  nonneg : 0 ≤ j
  fst : j ≤ p
  snd : j ≤ q
  union : p + q - j ≤ 1

def xorP (x : Law) := x.p + x.q - 2*x.j
def anyP (x : Law) := x.p + x.q - x.j

/-- Only the one-sided constraints used by the proof. -/
def Tests (x y z u v w : Law) (a d e : Rat) : Prop :=
  1 - a ≤ x.p ∧ 4*x.q ≤ 1 + 4*d ∧
  3 - 4*a ≤ 4*y.p ∧ 3 - 4*d ≤ 4*y.q ∧
  4*z.p ≤ 1 + 4*a ∧ 1 - d ≤ z.q ∧
  u.p ≤ a ∧ 4*v.p ≤ 1 + 4*a ∧ 4*v.q ≤ 1 + 4*d ∧ w.q ≤ d ∧
  2*xorP x + 2*xorP z - 3*xorP y - xorP v ≤ 4*e ∧
  2*anyP x + 2*anyP z - 3*anyP y - anyP v ≤ 4*e ∧
  2*(x.q-x.j) + 2*(z.q-z.j) - 3*(y.q-y.j) - (v.q-v.j) ≤ 4*e ∧
  2*z.j + 2*v.j - 3*u.j - x.j ≤ 4*e ∧
  2*v.q + 2*x.q - 3*w.q - z.q ≤ 4*e

theorem lower (x y z u v w : Law) (a d e : Rat) (h : Tests x y z u v w a d e) :
    1 ≤ 4*e + 8*a + 8*d ∧ 1 ≤ 8*e + 6*a + 6*d ∧ 3 ≤ 40*e + 24*a + 12*d := by
  unfold Tests xorP anyP at h
  have hx := x.snd
  have hz := z.fst
  have hy := y.union
  have hv := v.nonneg
  have hu := u.fst
  grind

def swap (x : Law) : Law :=
  ⟨x.q, x.p, x.j, x.nonneg, x.snd, x.fst, by rw [Rat.add_comm]; exact x.union⟩

/-- Reflect sources about 30 degrees and exchange reported bits. -/
def Both (x y z u v w : Law) (a d e : Rat) : Prop :=
  Tests x y z u v w a d e ∧ Tests (swap z) (swap y) (swap x) (swap w) (swap v) (swap u) d a e

theorem trade (x y z u v w : Law) (a d e : Rat) (h : Both x y z u v w a d e) :
    1 ≤ 4*e + 8*a + 8*d ∧ 1 ≤ 8*e + 6*a + 6*d ∧
    3 ≤ 40*e + 24*a + 12*d ∧ 3 ≤ 40*e + 24*d + 12*a := by
  have k := lower _ _ _ _ _ _ _ _ _ h.1
  exact ⟨k.1, k.2.1, k.2.2, (lower _ _ _ _ _ _ _ _ _ h.2).2.2⟩

theorem equalTolerance (x y z u v w : Law) (b : Rat) (h : Both x y z u v w b b 0) :
    1 ≤ 12*b := by
  have k := (trade _ _ _ _ _ _ _ _ _ h).2.2.1
  grind

#print axioms trade
#print axioms equalTolerance
end Six

namespace Six

/-- Rows are counts of 00,01,10,11 in that order. -/
structure Row where
  m : Nat
  n : Nat
  r : Nat
  s : Nat
  deriving Inhabited

def Row.all (t : Row) := [t.m,t.n,t.r,t.s]

def dev (x y : Nat) := (x-y) + (y-x)

def ok (rows : List Row) (a d e : Nat) : Bool :=
  rows.length == 6 && (List.range 6).all fun i =>
    let row := rows[i]!
    let target := [360,270,90,0,90,270]
    let contrast := (List.range 4).map fun j =>
      let val := fun k => (rows[k%6]!).all[j]!
      dev (2*val (i+5) + 2*val (i+1)) (3*val i + val (i+3))
    row.all.sum == 360 &&
    dev (row.r+row.s) target[i]! <= a &&
    dev (row.n+row.s) target[(i+4)%6]! <= d &&
    contrast.sum <= 8*e

/-- All eight corners in units of 1/360. Last row achieves 1/12 in each arm. -/
def certificates : List (Nat × Nat × Nat × List Row) := [
  (0,0,90, [⟨0,0,270,90⟩,⟨0,90,90,180⟩,⟨0,270,0,90⟩,⟨90,270,0,0⟩,⟨180,90,90,0⟩,⟨90,0,270,0⟩]),
  (0,36,18, [⟨0,0,234,126⟩,⟨0,90,126,144⟩,⟨36,234,0,90⟩,⟨126,234,0,0⟩,⟨144,126,90,0⟩,⟨90,0,234,36⟩]),
  (36,0,18, [⟨36,0,234,90⟩,⟨0,126,90,144⟩,⟨0,234,0,126⟩,⟨90,234,0,36⟩,⟨144,90,126,0⟩,⟨126,0,234,0⟩]),
  (0,40,15, [⟨0,0,240,120⟩,⟨0,90,130,140⟩,⟨40,230,0,90⟩,⟨120,240,0,0⟩,⟨140,130,90,0⟩,⟨90,0,230,40⟩]),
  (40,0,15, [⟨40,0,230,90⟩,⟨0,130,90,140⟩,⟨0,240,0,120⟩,⟨90,230,0,40⟩,⟨140,90,130,0⟩,⟨120,0,240,0⟩]),
  (0,90,0, [⟨0,0,180,180⟩,⟨0,90,90,180⟩,⟨90,180,0,90⟩,⟨180,180,0,0⟩,⟨180,90,90,0⟩,⟨90,0,180,90⟩]),
  (90,0,0, [⟨90,0,180,90⟩,⟨0,90,90,180⟩,⟨0,180,0,180⟩,⟨90,180,0,90⟩,⟨180,90,90,0⟩,⟨180,0,180,0⟩]),
  (30,30,0, [⟨30,0,240,90⟩,⟨0,120,120,120⟩,⟨30,240,0,90⟩,⟨90,240,0,30⟩,⟨120,120,120,0⟩,⟨90,0,240,30⟩])]

set_option maxRecDepth 4000 in
theorem vertices :
    (certificates.map (fun t => (t.1,t.2.1,t.2.2.1)) =
     [(0,0,90),(0,36,18),(36,0,18),(0,40,15),(40,0,15),(0,90,0),(90,0,0),(30,30,0)]) ∧
    (certificates.all fun (a,d,e,rows) => ok rows a d e) = true := by
  decide +kernel

#print axioms vertices
end Six
