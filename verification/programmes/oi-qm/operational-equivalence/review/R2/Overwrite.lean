import Recorder

/-! Outside the common additive-control class.
One blind absolute overwrite at site 8, then read only currents at site 9.
No implementation or access to the displaced bit is assumed. -/
namespace Overwrite
open RingRead

def clear8 (s : State) : State :=
  ⟨fun i => if i = 8 then false else s.q i, s.p⟩

theorem one (s : State) (i : Site) :
    (wave s).q i = (ray s (i+1) ^^ s.q (i-1)) := by
  have h : i+1-1 = i := (by decide : ∀ j : Site, j+1-1 = j) i
  rw [ray,h]
  exact (by decide : ∀ a b c : Bool, ((a ^^ b) ^^ c) = ((b ^^ c) ^^ a))
    (s.q (i-1)) (s.q (i+1)) (s.p i)

theorem shift3 (s : State) (i : Site) : ray (run 3 s) i = ray s (i+3) := by
  simp only [run, propagate]
  exact congrArg (ray s) ((by decide : ∀ j : Site, j+1+1+1 = j+3) i)

theorem three (s : State) (i : Site) :
    (run 3 s).q i =
    (ray s (i+3) ^^ (ray s (i+1) ^^ (ray s (i-1) ^^ s.q (i-3)))) := by
  simp only [run, one, propagate]
  obtain ⟨a,b,c,d⟩ := (by decide : ∀ j : Site, j+1+1+1 = j+3 ∧ j-1+1+1 = j+1 ∧
    j-1-1+1 = j-1 ∧ j-1-1-1 = j-3) i
  rw [a,b,c,d]

theorem one_sensor (s : State) (stock : Stock s) :
    let r := clear8 (run 3 s)
    (wave r).q 9 = s.p 0 ∧ ((run 6 r).q 9 ^^ r.q 9) = s.q 0 := by
  intro r
  constructor
  · rw [one]
    change (ray (run 3 s) 10 ^^ false) = s.p 0
    rw [shift3]
    change ((s.q 1 ^^ s.p 0) ^^ false) = s.p 0
    rw [stock.2 1 (by decide) (by decide)]
    simp
  · rw [show run 6 r = run 3 (run 3 r) from rfl, three, shift3, shift3, shift3, three]
    change ((ray (run 3 s) 3 ^^ (ray (run 3 s) 1 ^^ (ray (run 3 s) 11 ^^
      (ray (run 3 s) 9 ^^ (ray (run 3 s) 7 ^^ (ray (run 3 s) 5 ^^ (run 3 s).q 3)))))) ^^
      (run 3 s).q 9) = s.q 0
    simp only [shift3, three]
    change ((ray s 6 ^^ (ray s 4 ^^ (ray s 2 ^^ (ray s 0 ^^ (ray s 10 ^^ (ray s 8 ^^
      (ray s 6 ^^ (ray s 4 ^^ (ray s 2 ^^ s.q 0))))))))) ^^
      (ray s 0 ^^ (ray s 10 ^^ (ray s 8 ^^ s.q 6)))) = s.q 0
    rw [stock.2 6 (by decide) (by decide)]
    exact (by decide : ∀ a b c d e f x : Bool,
      ((a ^^ (b ^^ (c ^^ (d ^^ (e ^^ (f ^^ (a ^^ (b ^^ (c ^^ x))))))))) ^^
      (d ^^ (e ^^ (f ^^ false)))) = x)
      (ray s 6) (ray s 4) (ray s 2) (ray s 0) (ray s 10) (ray s 8) (s.q 0)
end Overwrite

#print axioms Overwrite.one_sensor
