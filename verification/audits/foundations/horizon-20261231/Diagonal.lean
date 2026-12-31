import Std

/- The six-neighbour rounded rule on an infinite cubic lattice.
   Time n indexes the pair (n-1,n), so the freely chosen initial slices are -1,0. -/
namespace HorizonDiagonal
abbrev Field := Int → Int → Int → Int
abbrev Profile := Int → Int

def step (q : Int) (a b : Field) : Field := fun x y z =>
  ((b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z +
    b x y (z+1) + b x y (z-1) + 1) / 3 - a x y z) % q

def run (q : Int) (a b : Field) : Nat → Field × Field
  | 0 => (a,b)
  | n+1 => let w := run q a b n; (w.2, step q w.1 w.2)

def plane (u : Profile) (t : Int) : Field := fun x y z => u (x+y+z+t)
def Valid (q : Int) (u : Profile) := ∀ i, 0 ≤ u i ∧ u i < q

theorem diagonal (q : Int) (u : Profile) (hu : Valid q u) (t : Int) :
    step q (plane u (t-1)) (plane u t) = plane u (t+1) := by
  funext x y z
  simp only [step, plane]
  have a := hu (x+y+z+(t+1))
  have lin : (u (x+1+y+z+t) + u (x-1+y+z+t) + u (x+(y+1)+z+t)
      + u (x+(y-1)+z+t) + u (x+y+(z+1)+t) + u (x+y+(z-1)+t) + 1) / 3
      - u (x+y+z+(t-1)) = u (x+y+z+(t+1)) := by
    rw [show x+1+y+z+t = x+y+z+(t+1) by omega,
        show x-1+y+z+t = x+y+z+(t-1) by omega,
        show x+(y+1)+z+t = x+y+z+(t+1) by omega,
        show x+(y-1)+z+t = x+y+z+(t-1) by omega,
        show x+y+(z+1)+t = x+y+z+(t+1) by omega,
        show x+y+(z-1)+t = x+y+z+(t-1) by omega]
    omega
  rw [lin, Int.emod_eq_of_lt a.1 a.2]

def Inside (T x y z : Int) : Prop := -T ≤ x ∧ x ≤ T ∧ -T ≤ y ∧ y ≤ T ∧ -T ≤ z ∧ z ≤ T
instance (T x y z : Int) : Decidable (Inside T x y z) := by unfold Inside; infer_instance

def clip (T c : Int) (f : Field) : Field := fun x y z => if Inside T x y z then f x y z else c

theorem finite_cone (q T : Int) (u : Profile) (hu : Valid q u) (a b : Field)
    (ha : ∀ x y z, Inside T x y z → a x y z = plane u (-1) x y z)
    (hb : ∀ x y z, Inside T x y z → b x y z = plane u 0 x y z) (n : Nat) :
    ∀ x y z, Inside (T-n) x y z →
      (run q a b n).1 x y z = plane u (n-1) x y z ∧
      (run q a b n).2 x y z = plane u n x y z := by
  induction n with
  | zero =>
    simpa [run] using (show ∀ x y z, Inside T x y z →
      a x y z = plane u (-1) x y z ∧ b x y z = plane u 0 x y z from
      fun x y z h => ⟨ha x y z h, hb x y z h⟩)
  | succ n ih =>
    intro x y z h
    have cur := ih x y z (by unfold Inside at *; omega)
    simp only [run, Int.natCast_succ, Int.add_sub_cancel]
    refine ⟨cur.2, ?_⟩
    rw [← diagonal q u hu (n:Int)]
    simp only [step]
    rw [cur.1, (ih (x+1) y z (by unfold Inside at *; omega)).2,
        (ih (x-1) y z (by unfold Inside at *; omega)).2,
        (ih x (y+1) z (by unfold Inside at *; omega)).2,
        (ih x (y-1) z (by unfold Inside at *; omega)).2,
        (ih x y (z+1) (by unfold Inside at *; omega)).2,
        (ih x y (z-1) (by unfold Inside at *; omega)).2]

theorem stream (q c : Int) (u : Profile) (hu : Valid q u) (T n : Nat) (hn : n ≤ T) :
    (run q (clip T c (plane u (-1))) (clip T c (plane u 0)) n).2 0 0 0 = u n := by
  have h := finite_cone q T u hu (clip T c (plane u (-1))) (clip T c (plane u 0))
    (fun x y z hx => ite_eq_left hx) (fun x y z hx => ite_eq_left hx) n 0 0 0 (by unfold Inside; omega)
  simpa [plane] using h.2

theorem shield (u : Profile) (T D c : Int) (h : ∀ i, i < D → u i = c)
    (x y z : Int) (hs : x+y+z < D) :
    clip T c (plane u (-1)) x y z = c ∧ clip T c (plane u 0) x y z = c := by
  simp [clip, plane, h (x+y+z) hs, h (x+y+z+ -1) (by omega)]

end HorizonDiagonal
#print axioms HorizonDiagonal.diagonal
#print axioms HorizonDiagonal.finite_cone
#print axioms HorizonDiagonal.stream
#print axioms HorizonDiagonal.shield
