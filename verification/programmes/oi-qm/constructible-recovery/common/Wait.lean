import Receive
/-!
A fixed pair of auxiliary programs (0,1). Coordinates and 16-bit packing
as in Receive. No receiver steering. Index n starts with the pair -5,-4.
-/
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
namespace Wait
open Receive.Packed

def raw (x : Nat) := x &&& (7*unit)
def prev5 := raw (3*unit + both 3 (aux 6) + both 9 (aux 6) + atZ 32 (mark 6))

def wave (center : Nat) (right d : Bool) : Nat :=
  let l := if right then d.toNat else 6+d.toNat
  let r := if right then 6+d.toNat else d.toNat
  atZ (center-1) (aux l) + atZ (center+1) (aux r)

def prev4 (p q : Bool) := raw (3*unit + wave 29 true false + wave 35 false true +
  wave 23 true p + wave 41 false q + atZ 32 (mark 7) + both 2 (stripe 1) + both 4 (stripe 1))

def feed (x y : Bool) (n : Nat) :=
  if n = 0 then cmd x.toNat y.toNat 1 else 0

def runAt (x y p q : Bool) : Nat → Nat × Nat × Bool
  | 0 => (prev5,prev4 p q,good prev5 0 && good (prev4 p q) 0)
  | n+1 =>
    let a := runAt x y p q n
    let z := tick a.1 a.2.1 (feed x y n)
    (a.2.1,z,a.2.2 && good z (n+1))

theorem fitsAt (x y p q : Bool) (n : Nat) :
    tight (runAt x y p q n).1 ∧ tight (runAt x y p q n).2.1 := by
  induction n with
  | zero => exact ⟨masked _,masked _⟩
  | succ _ ih => exact ⟨ih.2,masked _⟩

theorem step (x y p q : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) :
    let f := runAt x y p q
    let old := (f n).1
    let r := readAt (f n).2.1
    let drive := readAt (feed x y n) w i j
    let m := 1 + (r w i ((j+3)%4) + r w i ((j+1)%4)) +
      (r w ((i+3)%4) j + r w ((i+1)%4) j) +
      (r ((w+63)%64) i j + r ((w+1)%64) i j)
    readAt (f (n+1)).2.1 w i j = (m/3+8-readAt old w i j+drive)%8 := by
  have ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩ := grid w i j hw hi hj
  have ⟨hx,hy⟩ := fitsAt x y p q n
  have hk : index w i j < 1024 := by unfold index; omega
  have hd : tight (feed x y n) := by
    unfold feed
    split
    · exact cmd_bound x y 1
    · simp [tight]
  have e := tick_lanes _ _ _ hx hy hd _ hk
  unfold countAt pairAt at e
  rw [h₁,h₂,h₃,h₄,h₅,h₆] at e
  exact e

def port (x y p q : Bool) (t : Nat) :=
  readAt (runAt x y p q (t+4)).2.1 32 0 0

def test (x y p q : Bool) :=
  (runAt x y p q 20).2.2 &&
  (port x y p q 4 == 4-x.toNat) &&
  (port x y p q 6 == 3-y.toNat) &&
  (port x y p q 10 == if y then 2 else 4-x.toNat) &&
  (port x y p q 12 == 6-x.toNat-2*y.toNat) &&
  (port x y p q 16 == 6-2*(x.toNat+y.toNat))

theorem all : ∀ x y p q, test x y p q = true := by decide +kernel

theorem outputs (x y p q : Bool) :
    port x y p q 4 = 4-x.toNat ∧
    port x y p q 6 = 3-y.toNat ∧
    port x y p q 12 = 6-x.toNat-2*y.toNat ∧
    port x y p q 16 = 6-2*(x.toNat+y.toNat) := by
  have h := all x y p q
  simp only [test,Bool.and_eq_true,beq_iff_eq] at h
  exact ⟨h.1.1.1.1.2,h.1.1.1.2,h.1.2,h.2⟩

theorem same_reader (x y p q : Bool) :
    (port x y p q 4 = 3 ↔ x = true) ∧
    (port x y p q 6 = 3 ↔ y = false) ∧
    (port x y p q 10 = 3 ↔ x = true ∧ y = false) ∧
    (port x y p q 16 = 4 ↔ x ≠ y) := by
  have h := all x y p q
  simp only [test,Bool.and_eq_true,beq_iff_eq] at h
  rw [h.1.1.1.1.2,h.1.1.1.2,h.1.1.2,h.2]
  cases x <;> cases y <;> decide

theorem both_bits {x y p q X Y P Q : Bool}
    (h : port x y p q 12 = port X Y P Q 12) : x=X ∧ y=Y := by
  rw [(outputs _ _ _ _).2.2.1,(outputs _ _ _ _).2.2.1] at h
  cases x <;> cases y <;> cases X <;> cases Y <;> simp_all [Bool.toNat]

theorem bound (x y p q : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) (hn : n ≤ 20)
    (h : (w+30 < 32 ∨ 62 < w) ∨
      ((i+j)%4 ≠ 2 ∧ (3*w+(20+n) < 96 ∨ 96+20+n < 3*w))) :
    readAt (runAt x y p q n).2.1 w i j = 3 := by
  have allGood : ∀ k m, m ≤ k → (runAt x y p q k).2.2 = true →
        good (runAt x y p q m).2.1 m = true := by
    intro k
    induction k with
    | zero =>
      intro m le z
      have : m = 0 := by omega
      subst m; exact (Bool.and_eq_true (good prev5 0) (good (prev4 p q) 0) |>.mp z).2
    | succ k ih =>
      intro m le z
      change ((runAt x y p q k).2.2 && good (runAt x y p q (k+1)).2.1 (k+1)) = true at z
      have ⟨u,v⟩ := (Bool.and_eq_true _ _ |>.mp z)
      by_cases e : m = k+1
      · rw [e]; exact v
      exact ih m (by omega) u
  have a := all x y p q
  simp only [test,Bool.and_eq_true] at a
  exact silent _ _ _ _ _ (allGood 20 n hn a.1.1.1.1.1) hw hi hj (by omega) h

end Wait
