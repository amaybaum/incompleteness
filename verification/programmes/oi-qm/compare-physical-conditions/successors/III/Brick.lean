import Std
namespace Brick

/-- The integer representatives of two consecutive slices. -/
abbrev Field := Int → Int → Int → Int
abbrev State := Field × Field
def tick (q : Int) (s : State) : State :=
  (s.2, fun x y z =>
    ((s.2 (x-1) y z + s.2 (x+1) y z + s.2 x (y-1) z + s.2 x (y+1) z +
      s.2 x y (z-1) + s.2 x y (z+1) + 1) / 3 - s.1 x y z) % q)

structure Tile where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  i : Int
  deriving DecidableEq, Repr

def square (t : Tile) (x y : Int) : Int :=
  if x = 0 then (if y = 0 then t.a else if y = 1 then t.d else if y = 2 then t.g else 0)
  else if x = 1 then (if y = 0 then t.b else if y = 1 then t.e else if y = 2 then t.h else 0)
  else if x = 2 then (if y = 0 then t.c else if y = 1 then t.f else if y = 2 then t.i else 0)
  else 0
def val (t : Tile) (x y z : Int) := if z = 0 then square t x y else 0
def plane (b : Int) (t : Tile) : Field := fun x y z => b + val t x y z
def small (t : Tile) : Bool :=
  [t.a,t.b,t.c,t.d,t.e,t.f,t.g,t.h,t.i].all (fun u => decide (-1 ≤ u ∧ u ≤ 1))
def advance (p s : Tile) : Tile :=
  ⟨(s.b+s.d+1)/3-p.a, (s.a+s.c+s.e+1)/3-p.b, (s.b+s.f+1)/3-p.c,
   (s.a+s.e+s.g+1)/3-p.d, (s.b+s.d+s.f+s.h+1)/3-p.e, (s.c+s.e+s.i+1)/3-p.f,
   (s.d+s.h+1)/3-p.g, (s.g+s.e+s.i+1)/3-p.h, (s.f+s.h+1)/3-p.i⟩

theorem bound {t : Tile} (h : small t) (x y z : Int) :
    -1 ≤ val t x y z ∧ val t x y z ≤ 1 := by
  simp [small] at h
  unfold val square
  repeat' split
  all_goals omega

def flux (s : Tile) (x y z : Int) :=
    val s (x-1) y z + val s (x+1) y z + val s x (y-1) z +
    val s x (y+1) z + val s x y (z-1) + val s x y (z+1)

theorem outside (t : Tile) {x y z : Int}
    (h : z ≠ 0 ∨ x < 0 ∨ x > 2 ∨ y < 0 ∨ y > 2) : val t x y z = 0 := by
  unfold val square
  repeat' split
  all_goals omega

theorem delta (p s : Tile) (hs : small s) (x y z : Int) :
    (flux s x y z + 1) / 3 - val p x y z = val (advance p s) x y z := by
  by_cases h : z ≠ 0 ∨ x < 0 ∨ x > 2 ∨ y < 0 ∨ y > 2
  · rw [outside p h, outside (advance p s) h]
    unfold flux
    have bd := bound hs
    by_cases hz : z ≠ 0
    · rw [outside s (Or.inl hz), outside s (Or.inl hz), outside s (Or.inl hz),
          outside s (Or.inl hz)]
      by_cases hu : z = 1
      · rw [show val s x y (z+1) = 0 from outside s (by omega)]
        have := bd x y (z-1)
        omega
      · rw [show val s x y (z-1) = 0 from outside s (by omega)]
        have := bd x y (z+1)
        omega
    · rw [show val s x y (z-1) = 0 from outside s (by omega),
          show val s x y (z+1) = 0 from outside s (by omega)]
      rcases h with hh | hh | hh | hh | hh
      · contradiction
      all_goals
        have h1 := bd (x-1) y z
        have h2 := bd (x+1) y z
        have h3 := bd x (y-1) z
        have h4 := bd x (y+1) z
        repeat (first | rw [show val s (x-1) y z = 0 from outside s (by omega)]
                      | rw [show val s (x+1) y z = 0 from outside s (by omega)]
                      | rw [show val s x (y-1) z = 0 from outside s (by omega)]
                      | rw [show val s x (y+1) z = 0 from outside s (by omega)])
        omega
  · have hz : z = 0 := by omega
    have hx : x = 0 ∨ x = 1 ∨ x = 2 := by omega
    have hy : y = 0 ∨ y = 1 ∨ y = 2 := by omega
    subst z
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
      simp [flux, val, square, advance] <;> omega

theorem fullStep (p s : Tile) (hs : small s) (hn : small (advance p s)) (q b : Int)
    (h : 1 ≤ b) (k : b+1 < q) :
    tick q (plane b p, plane b s) = (plane b s, plane b (advance p s)) := by
  unfold tick
  apply Prod.ext
  · rfl
  funext x y z
  have h1 := delta p s hs x y z
  have h2 := bound hn x y z
  unfold flux at h1
  simp only [plane]
  rw [Int.emod_eq_of_lt (by omega) (by omega)]
  omega

def run (q : Int) : Nat → State → State
  | 0, s => s
  | n+1, s => run q n (tick q s)

def place (b : Int) (u : Tile × Tile) : State := (plane b u.1, plane b u.2)

def code (a t : Bool) : Tile × Tile :=
  (⟨if t then 1 else -1,0,-1,0,if a then -1 else 1,0,-1,0,if t then -1 else 1⟩,
   ⟨0,if t then 1 else -1,0,if a then -1 else 0,0,if a then -1 else 0,0,
    if t then -1 else 1,0⟩)

def check : Nat → Tile × Tile → Tile × Tile → Bool
  | 0, u, v => decide (u = v)
  | n+1, u, v =>
    let w := advance u.1 u.2
    small u.2 && small w && check n (u.2,w) v

theorem sound {q b : Int} (h : 1 ≤ b) (k : b+1 < q) (n : Nat)
    (u v : Tile × Tile) (p : check n u v) :
    run q n (place b u) = place b v := by
  induction n generalizing u with
  | zero =>
    simp [check] at p
    rw [p]
    rfl
  | succ n ih =>
    simp only [check, Bool.and_eq_true] at p
    rw [run]
    unfold place
    rw [fullStep _ _ p.1.1 p.1.2 _ _ h k]
    exact ih _ p.2

set_option maxHeartbeats 3000000 in
theorem finite (a t : Bool) : check 12 (code a t) (code a (a ^^ t)) := by
  cases a <;> cases t <;> decide +kernel

theorem recorder {q b : Int} (h : 1 ≤ b) (k : b+1 < q) (a t : Bool) :
    run q 12 (place b (code a t)) = place b (code a (a ^^ t)) :=
  sound h k 12 _ _ (finite a t)

theorem reuse {q b : Int} (h : 1 ≤ b) (k : b+1 < q) (a t : Bool) :
    run q 12 (run q 12 (place b (code a t))) = place b (code a t) := by
  rw [recorder h k, recorder h k]
  cases a <;> cases t <;> rfl

#print axioms finite
#print axioms recorder
#print axioms reuse
end Brick

namespace Brick
/-- The two local decoders and the rotation of the prepared square.
    A half-turn interchanges pointer encodings and fixes both control encodings. -/
def read (b : Int) (s : State) : Bool × Bool :=
  (decide (s.1 1 1 0 < b), decide (b < s.2 1 0 0))

theorem answers {q b : Int} (h : 1 ≤ b) (k : b+1 < q) (a t : Bool) :
    read b (run q 12 (place b (code a t))) = (a, a ^^ t) := by
  rw [recorder h k]
  cases a <;> cases t <;>
    simp [read, place, code, plane, val, square] <;> omega

def half (u : Tile) : Tile := ⟨u.i,u.h,u.g,u.f,u.e,u.d,u.c,u.b,u.a⟩
theorem rotated (a t : Bool) :
    (half (code a t).1, half (code a t).2) = code a (!t) := by
  cases a <;> cases t <;> rfl
#print axioms answers
#print axioms rotated
end Brick
