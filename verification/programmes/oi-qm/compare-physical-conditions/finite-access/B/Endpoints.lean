import Std
namespace MovingAnswer

abbrev Field := Int → Int → Int → Int
abbrev State := Field × Field

def total (v : Field) (x y z : Int) :=
  v (x-1) y z + v (x+1) y z + v x (y-1) z +
  v x (y+1) z + v x y (z-1) + v x y (z+1)

def tick (q : Int) (s : State) : State :=
  (s.2, fun x y z => ((total s.2 x y z + 1) / 3 - s.1 x y z) % q)

/-- No assumptions on sites behind the front or other sites in its plane. -/
def Lead (d y : Int) (r s : State) :=
  s.2 1 y 0 = r.2 1 y 0 - d ∧
  ∀ x k z, y < k → s.1 x k z = r.1 x k z ∧ s.2 x k z = r.2 x k z

/-- The reference is sensitive to the decrement and the answer cannot wrap. -/
def Ready (q d y : Int) (r : State) :=
  (∃ m : Int, total r.2 1 (y+1) 0 = 3*m+d-2) ∧
  0 < (tick q r).2 1 (y+1) 0

theorem step {q d y : Int} (hq : 0 < q) (hd : d = 1 ∨ d = 2)
    {r s : State} (first : Lead d y r s) (channel : Ready q d y r) :
    Lead 1 (y+1) (tick q r) (tick q s) := by
  obtain ⟨atSite, ahead⟩ := first
  obtain ⟨⟨m,hm⟩, pos⟩ := channel
  constructor
  · have h : total s.2 1 (y+1) 0 = total r.2 1 (y+1) 0 - d := by
      unfold total
      rw [(ahead _ _ _ (by omega : y < y+1)).2,
          (ahead _ _ _ (by omega : y < y+1)).2,
          show y+1-1 = y by omega, atSite,
          (ahead _ _ _ (by omega : y < y+1+1)).2,
          (ahead _ _ _ (by omega : y < y+1)).2,
          (ahead _ _ _ (by omega : y < y+1)).2]
      omega
    simp only [tick] at pos ⊢
    rw [h,hm,(ahead 1 (y+1) 0 (by omega)).1]
    rw [hm] at pos
    have h1 : (3*m+d-2+1)/3 = m := by omega
    have h2 : (3*m+d-2-d+1)/3 = m-1 := by omega
    rw [h1] at pos
    rw [h2,h1,show m - 1 - r.1 1 (y+1) 0 = (m - r.1 1 (y+1) 0) - 1 by omega]
    have small := Int.emod_lt_of_pos (m - r.1 1 (y+1) 0) hq
    rw [← Int.emod_sub_emod (m - r.1 1 (y+1) 0) q 1]
    exact Int.emod_eq_of_lt (by omega) (by omega)
  · intro x k z hk
    have H := ahead x k z (by omega)
    refine ⟨H.2,?_⟩
    simp only [tick,total]
    rw [(ahead (x-1) k z (by omega)).2,(ahead (x+1) k z (by omega)).2,
        (ahead x (k-1) z (by omega)).2,(ahead x (k+1) z (by omega)).2,
        (ahead x k (z-1) (by omega)).2,(ahead x k (z+1) (by omega)).2,H.1]

/-- Restarting the comparison at any new leading site permits arbitrary
    replacement behind it, because only the lead and the reference are used. -/
theorem tail {q y : Int} (hq : 0 < q) (r s : Nat → State)
    (start : Lead 1 y (r 0) (s 0)) (N : Nat)
    (ch : ∀ i : Nat, i < N → Ready q 1 (y+i) (r i))
    (hr : ∀ i : Nat, i < N → r (i+1) = tick q (r i))
    (hs : ∀ i : Nat, i < N → s (i+1) = tick q (s i)) :
    Lead 1 (y+N) (r N) (s N) := by
  induction N with
  | zero => simpa using start
  | succ n ih =>
    have h := ih (fun i a => ch i (by omega)) (fun i a => hr i (by omega))
      (fun i a => hs i (by omega))
    rw [hr n (by omega),hs n (by omega),
      show y + (↑(n+1 : Nat) : Int) = y + n + 1 by omega]
    exact step hq (Or.inl rfl) h (ch n (by omega))

#print axioms step
#print axioms tail
end MovingAnswer

namespace MovingAnswer

/-- The receiver acts directly on the displaced trits. False program
    computes AND, true computes OR. -/
theorem receiver {q b y : Int} (lo : 1 ≤ b) (hi : b+1 < q)
    (s : State) (a c program : Bool)
    (left : s.2 1 (y-1) 0 = b - a.toInt)
    (right : s.2 1 (y+1) 0 = b - c.toInt)
    (choose : s.2 2 y 0 = b - program.toInt)
    (side : s.2 0 y 0 = b) (up : s.2 1 y 1 = b) (down : s.2 1 y (-1) = b)
    (old : s.1 1 y 0 = b-1) :
    (tick q s).2 1 y 0 = b+1 - (if program then (a || c) else (a && c)).toInt := by
  simp only [tick,total]
  rw [left,right,old]
  change ((s.2 0 y 0 + s.2 2 y 0 + _ + _ + s.2 1 y (-1) + s.2 1 y 1 + 1) / 3 - (b-1)) % q = _
  rw [side,choose,up,down]
  cases program <;> cases a <;> cases c <;>
    simp [Bool.toInt] <;>
    rw [Int.emod_eq_of_lt (by omega) (by omega)] <;> omega

#print axioms receiver
end MovingAnswer
