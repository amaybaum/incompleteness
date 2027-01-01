import Graph

/- Boundary checks for review R3. The stencils concern the reduced graph
after cancellation of paired return currents. No external reader is built. -/
namespace R3
open PC.Graph
variable {V : Type}

theorem two_slots (g : Graph V) (s : State V) (d : Meter g s) :
    (run g 3 s).2 d.oy = s.1 d.zero ∧
    (run g 3 s).1 d.oy = (s.2 d.zero ^^ (s.1 d.q ^^ s.1 d.m)) := by
  refine ⟨?_,(stencil g s d).2.2.2.2.1⟩
  have hs := d.ready
  have sb := hs d.b (by simp)
  have sc := hs d.c (by simp)
  have sy := hs d.y (by simp)
  have sqb := hs d.qb (by simp)
  have smb := hs d.mb (by simp)
  have sqa := hs d.qa (by simp)
  have sma := hs d.ma (by simp)
  have soy := hs d.oy (by simp)
  simp only [run,tick,d.outy,d.py,d.qq,d.mm,parity,sb.1,sc.1,sy.2,
    sqb.2,smb.2,sqa.1,sma.1,soy.1,Bool.xor_false]

theorem slot_choice (g : Graph V) (s : State V) (d : Meter g s) (hm : s.1 d.m = true) :
    (if s.1 d.q then (run g 3 s).1 d.oy else (run g 3 s).2 d.oy) =
    (if s.1 d.q then s.2 d.zero else s.1 d.zero) := by
  rw [(two_slots g s d).1,(two_slots g s d).2,hm]
  cases s.1 d.q <;> simp

theorem later_read (g : Graph V) (s : State V) (a ring second bp bm : V)
    (edges : g a = [ring, second, bp, bm]) (paired : s.1 bp = s.1 bm) :
    ((tick g s).1 a ^^ s.1 second ^^ s.2 a) = s.1 ring := by
  simp only [tick,edges,parity,paired,Bool.xor_false,Bool.xor_self]
  cases s.1 ring <;> cases s.1 second <;> cases s.2 a <;> rfl

theorem same_sensitivity (g : Graph V) (v : V) (t : Nat)
    (s r pulse : State V) (e : delivered g t v s = delivered g t v r) :
    delivered g t v (add s pulse) = delivered g t v (add r pulse) := by
  rw [signal,signal,e]

#print axioms two_slots
#print axioms slot_choice
#print axioms later_read
#print axioms same_sensitivity
end R3
