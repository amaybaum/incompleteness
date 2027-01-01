import Front

namespace Front

/- A distinction which does not affect the stream can return with a single extra port. -/
def change (v : F) : F := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = -2 then v x y z - 1 else v x y z

theorem changed {u v : F} {r s : Bool} {p k : Int} (h : Ready u v r s p k) :
    Ready u (change v) r s (p-1) k := by
  refine ⟨h.old,h.oldC,?_,?_⟩
  · intro i j z hz
    simp [change, show z ≠ -2 by omega,h.new i j z hz]
  · simp [change,h.pilot]

theorem same (r s : Bool) (qs : List Command) :
    live (mid1 false r s) (mid2 false r s) qs =
    live (mid1 true r s) (mid2 true r s) qs := by
  rw [calibrated qs false (build false r s), calibrated qs true (build true r s)]

theorem splitPort (f j : Bool) :
    second (mid1 f true true) (change (mid2 f true true)) false false j 0 0 0 = bit f := by
  rw [response (changed (build f true true))]
  cases j <;> cases f <;> rfl

#print axioms same
#print axioms splitPort
end Front

namespace Select
/- Conditional on any fixed independent stock, one answer determines the other.
   Each input pair occurs once. Invalid symbols count zero. -/
def hit {G : Type} [DecidableEq G] (a b : G) : Nat := if a = b then 1 else 0

theorem line {G : Type} [DecidableEq G] (a d e : G) (hne : d ≠ e)
    (f : G → G) (v w : G) :
    hit v a + hit (f v) d + hit w a + hit (f w) e ≤ 3 := by
  unfold hit
  repeat' first | omega | split
  all_goals grind

theorem bound {G : Type} [DecidableEq G] (d e : G) (hne : d ≠ e)
    (f : G → G) (v w r s : G) :
    hit v d + hit (f v) d + hit w d + hit (f w) e +
    hit r e + hit (f r) d + hit s e + hit (f s) e ≤ 6 := by
  have p := line d d e hne f v w
  have q := line e d e hne f r s
  omega

#print axioms bound
end Select
