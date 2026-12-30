/-!
# The microscopic front of the rounded cubic rule is readable at one cell per tick

Rule on Z³, any alphabet `q ≥ 2`:  new = (R(sum of the six neighbours) - old) mod q,  R(m) = floor((m+1)/3).

* `ride`     : a "terrace" (value 1 where `0 ≤ x + m(z+t)`, else 0) is an exact solution, for every height function `m`
               that rises by 0 or 1 per layer.  The sequence of rises is an arbitrary bit string; it moves one cell per tick.
* `cone`     : after `n` updates a cell depends only on cells at lattice distance at most `n`.
* `one_cell` : one background and ONE changed cell.  For every `T` the cell at distance `T` along the axis reads 0 without
               and 1 with the change, after exactly `T` updates.
* `silent`   : before that time the same cell does not notice the change.
So on this background the front of a one-cell change moves for ever at the largest speed the rule allows.
Not stated: that such a background is typical, or that it is stable against errors.
-/
namespace Terrace
abbrev Field := Int → Int → Int → Int
def R (m : Int) : Int := (m + 1) / 3
def next (q : Int) (p c : Field) : Field := fun x y z =>
  (R (c (x+1) y z + c (x-1) y z + c x (y+1) z + c x (y-1) z + c x y (z+1) + c x y (z-1)) - p x y z) % q
/-- the pair (older slice, newer slice) after `n` updates -/
def run (q : Int) (p c : Field) : Nat → Field × Field
  | 0 => (p, c)
  | n+1 => ((run q p c n).2, next q (run q p c n).1 (run q p c n).2)

def Rises (m : Int → Int) : Prop := ∀ i, m (i+1) = m i ∨ m (i+1) = m i + 1
def terrace (m : Int → Int) (t : Int) : Field := fun x _ z => if 0 ≤ x + m (z+t) then 1 else 0

theorem ride {q : Int} (hq : 2 ≤ q) {m : Int → Int} (h : Rises m) (t : Int) :
    next q (terrace m (t-1)) (terrace m t) = terrace m (t+1) := by
  funext x y z
  have h1 := h (z+t); have h0 := h (z+t-1)
  have e1 : z + 1 + t = z + t + 1 := by omega
  have e2 : z - 1 + t = z + t - 1 := by omega
  have e3 : z + (t+1) = z + t + 1 := by omega
  have e4 : z + (t-1) = z + t - 1 := by omega
  have e5 : z + t - 1 + 1 = z + t := by omega
  rw [e5] at h0
  simp only [next, terrace, R, e1, e2, e3, e4]
  generalize m (z+t+1) = a at *; generalize m (z+t) = b at *; generalize m (z+t-1) = c at *
  have key : ∀ v w : Int, v = w → 0 ≤ w → w < q → v % q = w := fun v w e l u => by
    subst e; exact Int.emod_eq_of_lt l u
  apply key
  · repeat' split
    all_goals omega
  · split <;> omega
  · split <;> omega

theorem run_terrace {q : Int} (hq : 2 ≤ q) {m : Int → Int} (h : Rises m) (n : Nat) :
    run q (terrace m (-1)) (terrace m 0) n = (terrace m ((n:Int)-1), terrace m n) := by
  induction n with
  | zero => simp [run]
  | succ n ih =>
    simp only [run, ih, ride hq h]
    have : ((n+1 : Nat) : Int) = (n:Int) + 1 := by omega
    rw [this]; congr 2; omega

def Near (n : Nat) (x y z a b c : Int) : Prop := (a-x).natAbs + (b-y).natAbs + (c-z).natAbs ≤ n

theorem cone {q : Int} {p c p' c' : Field} (n : Nat) : ∀ x y z : Int,
    (∀ a b d, Near n x y z a b d → p a b d = p' a b d ∧ c a b d = c' a b d) →
    (run q p c n).1 x y z = (run q p' c' n).1 x y z ∧ (run q p c n).2 x y z = (run q p' c' n).2 x y z := by
  induction n with
  | zero => intro x y z h; exact h x y z (by simp [Near])
  | succ n ih =>
    intro x y z h
    have go : ∀ u v w : Int, Near 1 x y z u v w →
        (run q p c n).1 u v w = (run q p' c' n).1 u v w ∧ (run q p c n).2 u v w = (run q p' c' n).2 u v w := by
      intro u v w k
      exact ih u v w fun a b d g => h a b d (by simp only [Near] at *; omega)
    refine ⟨(go x y z (by simp [Near])).2, ?_⟩
    simp only [run, next]
    rw [(go x y z (by simp [Near])).1, (go (x+1) y z (by simp only [Near]; omega)).2, (go (x-1) y z (by simp only [Near]; omega)).2,
      (go x (y+1) z (by simp only [Near]; omega)).2, (go x (y-1) z (by simp only [Near]; omega)).2,
      (go x y (z+1) (by simp only [Near]; omega)).2, (go x y (z-1) (by simp only [Near]; omega)).2]

/-- the background: a step edge with one kink -/
def m0 (i : Int) : Int := if i ≤ 0 then -1 else 0
/-- the same edge with the kink one layer earlier -/
def m1 (i : Int) : Int := if i ≤ -1 then -1 else 0
theorem rises0 : Rises m0 := fun i => by simp only [m0]; repeat' split <;> omega
theorem rises1 : Rises m1 := fun i => by simp only [m1]; repeat' split <;> omega

def older : Field := terrace m0 (-1)
def newer : Field := terrace m0 0
/-- the newer slice with the single cell (0,0,0) changed from 0 to 1 -/
def edited : Field := fun x y z => if x = 0 ∧ y = 0 ∧ z = 0 then 1 else newer x y z

theorem one_cell {q : Int} (hq : 2 ≤ q) (T : Nat) :
    (run q older newer T).2 0 0 (-(T:Int)) = 0 ∧ (run q older edited T).2 0 0 (-(T:Int)) = 1 := by
  constructor
  · unfold older newer; rw [run_terrace hq rises0]
    have : -(T:Int) + T = 0 := by omega
    simp [terrace, this, m0]
  · have := (cone (q := q) (p := older) (c := edited) (p' := terrace m1 (-1)) (c' := terrace m1 0) T 0 0 (-(T:Int)) ?_).2
    · rw [this, run_terrace hq rises1]
      have : -(T:Int) + T = 0 := by omega
      simp [terrace, this, m1]
    · intro a b d g
      simp only [Near] at g
      simp only [older, edited, newer, terrace, m0, m1]
      constructor
      · repeat' split
        all_goals omega
      · repeat' split
        all_goals omega

theorem silent {q : Int} (n T : Nat) (h : n < T) :
    (run q older edited n).2 0 0 (-(T:Int)) = (run q older newer n).2 0 0 (-(T:Int)) := by
  refine (cone n 0 0 (-(T:Int)) fun a b d g => ⟨rfl, ?_⟩).2
  simp only [Near] at g
  simp only [edited]; split <;> omega
end Terrace
#print axioms Terrace.ride
#print axioms Terrace.cone
#print axioms Terrace.one_cell
#print axioms Terrace.silent
