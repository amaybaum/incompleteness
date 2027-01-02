import Std

/- Lossless holding and use. Variables are signed displacements at the
   even member of the stripe. In the seven-step cone the four transverse
   neighbours contribute exactly 12. -/

namespace ReadersMemory

abbrev Row := Int → Int
def r (x : Int) := (1+x)/3
def quiet (u : Row) := ∀ z, -1 ≤ u (z-1) + u (z+1) ∧ u (z-1) + u (z+1) ≤ 1

theorem hold (v : Nat → Row) (a : quiet (v 0)) (b : quiet (v 1))
    (law : ∀ n z, v (n+2) z = r (v (n+1) (z-1) + v (n+1) (z+1)) - v n z)
    (n : Nat) : quiet (v n) ∧ ∀ z, v (n+2) z = -v n z := by
  have next : ∀ i, quiet (v i) → quiet (v (i+1)) →
      quiet (v (i+2)) ∧ ∀ z, v (i+2) z = -v i z := by
    intro i h k
    have e (z : Int) : v (i+2) z = -v i z := by
      have := k z
      rw [law,r]
      omega
    refine ⟨?_,e⟩
    intro z
    rw [e,e]
    have := h z
    omega
  have pair : ∀ i, quiet (v i) ∧ quiet (v (i+1)) := by
    intro i
    induction i with
    | zero => exact ⟨a,b⟩
    | succ i h => exact ⟨h.2,(next i h.1 h.2).1⟩
  exact ⟨(pair n).1,(next n (pair n).1 (pair n).2).2⟩

def step (l r a d : Int) := ((1+l+r)/3 - a + d + 3)%8 - 3

/-- Coordinates in a name such as p26 are relative tick 2 and position 6.
    At 0 the five even displacements at 2,4,6,8,10 are -g,e,-b,-1,0.
    At -1, positions 3,5,7,9 are blank. Positions 1 at ticks 1,3,5 are
    arbitrary units or blanks u,v,w, allowing the old source to change. -/
def relay (g e b u v w : Int) :=
  let p13 := step (-g) e 0 0
  let p15 := step e (-b) 0 0
  let p17 := step (-b) (-1) 0 (-1)
  let p19 := step (-1) 0 0 0
  let p22 := step u p13 (-g) 0
  let p24 := step p13 p15 e 0
  let p26 := step p15 p17 (-b) (-1)
  let p28 := step p17 p19 (-1) (-1)
  let p33 := step p22 p24 p13 0
  let p35 := step p24 p26 p15 (-1)
  let p37 := step p26 p28 p17 (-1)
  let p42 := step v p33 p22 0
  let p44 := step p33 p35 p24 0
  let p46 := step p35 p37 p26 (-2)
  let p53 := step p42 p44 p33 0
  let p55 := step p44 p46 p35 (-1)
  let p62 := step w p53 p42 0
  let p64 := step p53 p55 p44 1
  let p73 := step p62 p64 p53 0
  (p53,p62,p64,p73)

theorem action : ∀ (g e b : Bool) (u v w : Fin 3),
    relay g.toNat e.toNat b.toNat ((u.val:Int)-1) ((v.val:Int)-1) ((w.val:Int)-1) =
      (0,(g.toNat:Int),1,(g.toNat:Int)) := by
  decide +kernel

def clock (n : Int) :=
  if n = -2 then (-1:Int) else if n = 0 then 2 else
  if n = 2 then -2 else if n = 4 then 1 else 0

theorem packet (n : Int) :
    clock (n+1) = r (-clock (n+3) - clock (n-3)) - clock (n-1) := by
  by_cases lo : n < -5
  · unfold clock r
    repeat split
    all_goals omega
  by_cases hi : 7 < n
  · unfold clock r
    repeat split
    all_goals omega
  have finite : ∀ i : Fin 13,
      let k := (i.val:Int)-5
      clock (k+1) = r (-clock (k+3) - clock (k-3)) - clock (k-1) := by
    decide +kernel
  have eq := finite ⟨(n+5).toNat,by omega⟩
  simpa only [show ((n+5).toNat:Int)-5=n by omega] using eq

end ReadersMemory

#print axioms ReadersMemory.hold
#print axioms ReadersMemory.action
#print axioms ReadersMemory.packet
