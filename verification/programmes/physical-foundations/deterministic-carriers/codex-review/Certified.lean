/-! Check of a construction by Codex: a certified return with abstention in the unchanged rounded rule, two values, ℤ³.  Independent proof, core Lean.
Slice t+2 = slice t, changed where 2, 3 or 4 of the six neighbours are 1 on slice t+1. -/
namespace Certified
abbrev Slice := Int → Int → Int → Bool
def g (a b c d e f : Bool) : Bool :=
  let s := a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat
  decide (2 ≤ s ∧ s ≤ 4)
def G (s : Slice) (x y z : Int) : Bool := g (s (x-1) y z) (s (x+1) y z) (s x (y-1) z) (s x (y+1) z) (s x y (z-1)) (s x y (z+1))
def next (u v : Slice) : Slice := fun x y z => xor (u x y z) (G v x y z)
/-- the rounding of the raw rule -/
theorem raw (a b c d e f : Bool) : (g a b c d e f).toNat = ((a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat + 1)/3) % 2 := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
/-- the observer: a box with a flat face at x = 0 -/
def O (x y z : Int) : Prop := -5 ≤ x ∧ x ≤ 0 ∧ -5 ≤ y ∧ y ≤ 5 ∧ -5 ≤ z ∧ z ≤ 5
/-- its preparation: slice 0 holds only the bit b at the origin, slice 1 only a 1 at (0,1,0); outside nothing is assumed -/
def Prep (b : Bool) (u v : Slice) : Prop :=
  ∀ x y z, O x y z → u x y z = (decide (x = 0 ∧ y = 0 ∧ z = 0) && b) ∧ v x y z = decide (x = 0 ∧ y = 1 ∧ z = 0)
/-- the certificate, read on slices 3 and 4 only -/
def Cert (s3 s4 : Slice) : Prop :=
  (∀ x y z, O x y z → -3 ≤ x + y + z → -3 ≤ x + y - z → -3 ≤ x - y + z → -3 ≤ x - y - z → s3 x y z = decide (x = 0 ∧ y = -1 ∧ z = 0)) ∧
  s4 0 2 0 = false ∧ s4 0 1 1 = false ∧ s4 0 1 (-1) = false

theorem end_ : ∀ e1 a p m l r far b : Bool, a = xor b (g false e1 false true false false) →
    xor true (g false p a false false false) = false → g false m false a false false = true →
    g false l false false a false = false → g false r false false false a = false →
    xor a (g false (xor e1 (g a far m p r l)) true false false false) = !b := by
  intro e1 a p m l r far b
  cases e1 <;> cases a <;> cases p <;> cases m <;> cases l <;> cases r <;> cases far <;> cases b <;> decide
theorem q : ∀ d : Bool, g false d false false false false = false := by decide
theorem q1 : ∀ d : Bool, g false d false false false true = d ∧ g false d false false true false = d ∧ g false d true false false false = d ∧ g false d false true false false = d := by decide

/-- **Whenever the certificate shows, slice 4 of the origin is the opposite of the lost bit, for every outside.** -/
theorem correct {b : Bool} {u v s2 s3 s4 : Slice} (h : Prep b u v) (e2 : s2 = next u v) (e3 : s3 = next v s2) (e4 : s4 = next s2 s3)
    (c : Cert s3 s4) : s4 0 0 0 = !b := by
  obtain ⟨c3, c1, c2, c4⟩ := c
  have k1 : v (-1) (0) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k2 : v (0) (-1) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k3 : v (0) (1) (0) = true := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k4 : v (0) (0) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k5 : v (0) (0) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k6 : u (0) (0) (0) = b := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have a2 : s2 (0) (0) (0) = xor (u (0) (0) (0)) (g (v (-1) (0) (0)) (v (1) (0) (0)) (v (0) (-1) (0)) (v (0) (1) (0)) (v (0) (0) (-1)) (v (0) (0) (1))) := by rw [e2]; rfl
  rw [k1, k2, k3, k4, k5, k6] at a2
  have k8 : v (-2) (1) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k9 : v (-1) (2) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k10 : v (-1) (1) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k11 : v (-1) (1) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k12 : u (-1) (1) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k7x : s2 (-1) (1) (0) = xor (u (-1) (1) (0)) (g (v (-2) (1) (0)) (v (0) (1) (0)) (v (-1) (0) (0)) (v (-1) (2) (0)) (v (-1) (1) (-1)) (v (-1) (1) (1))) := by rw [e2]; rfl
  have k7 : s2 (-1) (1) (0) = false := by rw [k7x, k8, k3, k1, k9, k10, k11, k12]; rfl
  have k14 : s3 (-1) (2) (0) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k15 : s3 (0) (1) (0) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k16 : s3 (0) (3) (0) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k17 : s3 (0) (2) (-1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k18 : s3 (0) (2) (1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k13x : s4 (0) (2) (0) = xor (s2 (0) (2) (0)) (g (s3 (-1) (2) (0)) (s3 (1) (2) (0)) (s3 (0) (1) (0)) (s3 (0) (3) (0)) (s3 (0) (2) (-1)) (s3 (0) (2) (1))) := by rw [e4]; rfl
  have k13 : s2 (0) (2) (0) = false := by
    rw [k14, k15, k16, k17, k18, q] at k13x; simpa [c1, c2, c4] using k13x.symm
  have k20 : s3 (-1) (1) (-1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k21 : s3 (0) (0) (-1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k22 : s3 (0) (1) (-2) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k19x : s4 (0) (1) (-1) = xor (s2 (0) (1) (-1)) (g (s3 (-1) (1) (-1)) (s3 (1) (1) (-1)) (s3 (0) (0) (-1)) (s3 (0) (2) (-1)) (s3 (0) (1) (-2)) (s3 (0) (1) (0))) := by rw [e4]; rfl
  have k19 : s2 (0) (1) (-1) = false := by
    rw [k20, k21, k17, k22, k15, q] at k19x; simpa [c1, c2, c4] using k19x.symm
  have k24 : s3 (-1) (1) (1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k25 : s3 (0) (0) (1) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k26 : s3 (0) (1) (2) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have k23x : s4 (0) (1) (1) = xor (s2 (0) (1) (1)) (g (s3 (-1) (1) (1)) (s3 (1) (1) (1)) (s3 (0) (0) (1)) (s3 (0) (2) (1)) (s3 (0) (1) (0)) (s3 (0) (1) (2))) := by rw [e4]; rfl
  have k23 : s2 (0) (1) (1) = false := by
    rw [k24, k25, k18, k15, k26, q] at k23x; simpa [c1, c2, c4] using k23x.symm
  have bp : s3 (0) (1) (0) = xor (v (0) (1) (0)) (g (s2 (-1) (1) (0)) (s2 (1) (1) (0)) (s2 (0) (0) (0)) (s2 (0) (2) (0)) (s2 (0) (1) (-1)) (s2 (0) (1) (1))) := by rw [e3]; rfl
  rw [k7, k13, k19, k23, k3, k15] at bp
  have k28 : v (-2) (-1) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k29 : v (-1) (-2) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k30 : v (-1) (-1) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k31 : v (-1) (-1) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k32 : u (-1) (-1) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k27x : s2 (-1) (-1) (0) = xor (u (-1) (-1) (0)) (g (v (-2) (-1) (0)) (v (0) (-1) (0)) (v (-1) (-2) (0)) (v (-1) (0) (0)) (v (-1) (-1) (-1)) (v (-1) (-1) (1))) := by rw [e2]; rfl
  have k27 : s2 (-1) (-1) (0) = false := by rw [k27x, k28, k2, k29, k1, k30, k31, k32]; rfl
  have k34 : v (0) (-3) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k35 : v (0) (-2) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k36 : v (0) (-2) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k37 : u (0) (-2) (0) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k33x : s2 (0) (-2) (0) = xor (u (0) (-2) (0)) (g (v (-1) (-2) (0)) (v (1) (-2) (0)) (v (0) (-3) (0)) (v (0) (-1) (0)) (v (0) (-2) (-1)) (v (0) (-2) (1))) := by rw [e2]; rfl
  have k33 : s2 (0) (-2) (0) = false := by rw [k33x, k29, k34, k2, k35, k36, k37]; cases v (1) (-2) (0) <;> rfl
  have k39 : v (0) (-1) (-2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k40 : u (0) (-1) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k38x : s2 (0) (-1) (-1) = xor (u (0) (-1) (-1)) (g (v (-1) (-1) (-1)) (v (1) (-1) (-1)) (v (0) (-2) (-1)) (v (0) (0) (-1)) (v (0) (-1) (-2)) (v (0) (-1) (0))) := by rw [e2]; rfl
  have k38 : s2 (0) (-1) (-1) = false := by rw [k38x, k30, k35, k4, k39, k2, k40]; cases v (1) (-1) (-1) <;> rfl
  have k42 : v (0) (-1) (2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k43 : u (0) (-1) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k41x : s2 (0) (-1) (1) = xor (u (0) (-1) (1)) (g (v (-1) (-1) (1)) (v (1) (-1) (1)) (v (0) (-2) (1)) (v (0) (0) (1)) (v (0) (-1) (0)) (v (0) (-1) (2))) := by rw [e2]; rfl
  have k41 : s2 (0) (-1) (1) = false := by rw [k41x, k31, k36, k5, k2, k42, k43]; cases v (1) (-1) (1) <;> rfl
  have k44 : s3 (0) (-1) (0) = true := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have bm : s3 (0) (-1) (0) = xor (v (0) (-1) (0)) (g (s2 (-1) (-1) (0)) (s2 (1) (-1) (0)) (s2 (0) (-2) (0)) (s2 (0) (0) (0)) (s2 (0) (-1) (-1)) (s2 (0) (-1) (1))) := by rw [e3]; rfl
  rw [k27, k33, k38, k41, k2, k44] at bm
  have k46 : v (-2) (0) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k47 : v (-1) (0) (2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k48 : u (-1) (0) (1) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k45x : s2 (-1) (0) (1) = xor (u (-1) (0) (1)) (g (v (-2) (0) (1)) (v (0) (0) (1)) (v (-1) (-1) (1)) (v (-1) (1) (1)) (v (-1) (0) (0)) (v (-1) (0) (2))) := by rw [e2]; rfl
  have k45 : s2 (-1) (0) (1) = false := by rw [k45x, k46, k5, k31, k11, k1, k47, k48]; rfl
  have k50 : v (0) (1) (2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k51 : v (0) (0) (3) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k52 : u (0) (0) (2) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k49x : s2 (0) (0) (2) = xor (u (0) (0) (2)) (g (v (-1) (0) (2)) (v (1) (0) (2)) (v (0) (-1) (2)) (v (0) (1) (2)) (v (0) (0) (1)) (v (0) (0) (3))) := by rw [e2]; rfl
  have k49 : s2 (0) (0) (2) = false := by rw [k49x, k47, k42, k50, k5, k51, k52]; cases v (1) (0) (2) <;> rfl
  have bl : s3 (0) (0) (1) = xor (v (0) (0) (1)) (g (s2 (-1) (0) (1)) (s2 (1) (0) (1)) (s2 (0) (-1) (1)) (s2 (0) (1) (1)) (s2 (0) (0) (0)) (s2 (0) (0) (2))) := by rw [e3]; rfl
  rw [k45, k41, k23, k49, k5, k25] at bl
  have k54 : v (-2) (0) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k55 : v (-1) (0) (-2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k56 : u (-1) (0) (-1) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k53x : s2 (-1) (0) (-1) = xor (u (-1) (0) (-1)) (g (v (-2) (0) (-1)) (v (0) (0) (-1)) (v (-1) (-1) (-1)) (v (-1) (1) (-1)) (v (-1) (0) (-2)) (v (-1) (0) (0))) := by rw [e2]; rfl
  have k53 : s2 (-1) (0) (-1) = false := by rw [k53x, k54, k4, k30, k10, k55, k1, k56]; rfl
  have k58 : v (0) (1) (-2) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k59 : v (0) (0) (-3) = false := by rw [(h _ _ _ (by unfold O; omega)).2]; decide
  have k60 : u (0) (0) (-2) = false := by rw [(h _ _ _ (by unfold O; omega)).1]; simp
  have k57x : s2 (0) (0) (-2) = xor (u (0) (0) (-2)) (g (v (-1) (0) (-2)) (v (1) (0) (-2)) (v (0) (-1) (-2)) (v (0) (1) (-2)) (v (0) (0) (-3)) (v (0) (0) (-1))) := by rw [e2]; rfl
  have k57 : s2 (0) (0) (-2) = false := by rw [k57x, k55, k39, k58, k59, k4, k60]; cases v (1) (0) (-2) <;> rfl
  have br : s3 (0) (0) (-1) = xor (v (0) (0) (-1)) (g (s2 (-1) (0) (-1)) (s2 (1) (0) (-1)) (s2 (0) (-1) (-1)) (s2 (0) (1) (-1)) (s2 (0) (0) (-2)) (s2 (0) (0) (0))) := by rw [e3]; rfl
  rw [k53, k38, k19, k57, k4, k21] at br
  have ea : s3 (1) (0) (0) = xor (v (1) (0) (0)) (g (s2 (0) (0) (0)) (s2 (2) (0) (0)) (s2 (1) (-1) (0)) (s2 (1) (1) (0)) (s2 (1) (0) (-1)) (s2 (1) (0) (1))) := by rw [e3]; rfl
  have k61 : s3 (-1) (0) (0) = false := by rw [c3 _ _ _ (by unfold O; omega) (by omega) (by omega) (by omega) (by omega)]; decide
  have fin : s4 (0) (0) (0) = xor (s2 (0) (0) (0)) (g (s3 (-1) (0) (0)) (s3 (1) (0) (0)) (s3 (0) (-1) (0)) (s3 (0) (1) (0)) (s3 (0) (0) (-1)) (s3 (0) (0) (1))) := by rw [e4]; rfl
  rw [k61, k44, k15, k21, k25, ea] at fin
  rw [show s4 0 0 0 = s4 (0) (0) (0) from rfl, fin]
  refine end_ _ _ _ _ _ _ _ _ a2 bp.symm ?_ ?_ ?_
  · simpa using bm.symm
  · simpa using bl.symm
  · simpa using br.symm

/-! ### The loss: the partner start -/
/-- flip slice 1 of the outside cell n = (1,0,0) … -/
def v' (v : Slice) : Slice := fun x y z => xor (v x y z) (decide (x = 1 ∧ y = 0 ∧ z = 0))
/-- … and correct slice 0 so that slice 2 stays the same everywhere -/
def u' (u v : Slice) : Slice := fun x y z => xor (next u v x y z) (G (v' v) x y z)
theorem same2 (u v : Slice) : next (u' u v) (v' v) = next u v := by
  funext x y z; unfold u' next; simp
theorem same3 (u v : Slice) (x y z : Int) (o : O x y z) : next (v' v) (next (u' u v) (v' v)) x y z = next v (next u v) x y z := by
  rw [same2]
  have : v' v x y z = v x y z := by unfold v'; rw [decide_eq_false (by unfold O at o; omega)]; simp
  show xor (v' v x y z) _ = xor (v x y z) _
  rw [this]
theorem twice (u v : Slice) : v' (v' v) = v ∧ u' (u' u v) (v' v) = u := by
  have h : v' (v' v) = v := by funext x y z; simp [v']
  refine ⟨h, ?_⟩
  funext x y z
  show xor (next (u' u v) (v' v) x y z) (G (v' (v' v)) x y z) = u x y z
  rw [same2, h]; simp [next]
/-- the partner is again a start of the stated kind, with the other bit -/
theorem partner {b : Bool} {u v : Slice} (h : Prep b u v) : Prep (!b) (u' u v) (v' v) := by
  intro x y z o
  have hv : v' v x y z = v x y z := by unfold v'; rw [decide_eq_false (by unfold O at o; omega)]; simp
  refine ⟨?_, by rw [hv]; exact (h x y z o).2⟩
  by_cases c : x = 0 ∧ y = 0 ∧ z = 0
  · obtain ⟨rfl, rfl, rfl⟩ := c
    have w : ∀ x y z, O x y z → v x y z = decide (x = 0 ∧ y = 1 ∧ z = 0) := fun x y z o => (h x y z o).2
    have u0 := (h 0 0 0 o).1
    show xor (xor (u 0 0 0) (G v 0 0 0)) (G (v' v) 0 0 0) = _
    rw [u0]
    unfold G v'
    rw [w (0-1) 0 0 (by unfold O; omega), w 0 (0-1) 0 (by unfold O; omega), w 0 (0+1) 0 (by unfold O; omega), w 0 0 (0-1) (by unfold O; omega), w 0 0 (0+1) (by unfold O; omega)]
    cases v (0+1) 0 0 <;> cases b <;> decide
  · have far : ∀ x' y' z' : Int, ¬ (x' = 1 ∧ y' = 0 ∧ z' = 0) → v' v x' y' z' = v x' y' z' := fun x' y' z' h => by
      unfold v'; rw [decide_eq_false h]; simp
    have : G (v' v) x y z = G v x y z := by
      unfold O at o
      unfold G
      rw [far _ _ _ (by omega), far _ _ _ (by omega), far _ _ _ (by omega), far _ _ _ (by omega), far _ _ _ (by omega), far _ _ _ (by omega)]
    show xor (xor (u x y z) (G v x y z)) (G (v' v) x y z) = _
    rw [this, (h x y z o).1, decide_eq_false c]; simp

/-- **Lost at slice 3, certified at slice 4.**  Every start of the kind has a partner of the kind with the other bit, partner of partner = start, all of slice 2
is the same, the whole observer is the same on slices 2 and 3; and wherever the certificate shows, slice 4 gives the bit. -/
theorem lost_and_certified {b : Bool} {u v : Slice} (h : Prep b u v) :
    Prep (!b) (u' u v) (v' v) ∧ (v' (v' v) = v ∧ u' (u' u v) (v' v) = u) ∧ next (u' u v) (v' v) = next u v ∧
    (∀ x y z, O x y z → next (v' v) (next (u' u v) (v' v)) x y z = next v (next u v) x y z) ∧
    (Cert (next v (next u v)) (next (next u v) (next v (next u v))) → next (next u v) (next v (next u v)) 0 0 0 = !b) :=
  ⟨partner h, twice u v, same2 u v, same3 u v, correct h rfl rfl rfl⟩
end Certified
#print axioms Certified.correct
#print axioms Certified.lost_and_certified
