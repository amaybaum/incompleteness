import Receive
/- One extra unit and the ordinary first request.
   k = axial position + 32. n = tick + 5 on the newer slice. -/
namespace Single
open Receive.Packed

def initial := 3*unit - atZ 32 (mark 10)
def mid := (3*unit + atZ 32 (7*mark 10)) &&& (7*unit)
theorem setup : initial = mid := by decide +kernel
def second := (3*unit) &&& (7*unit)
theorem blank : second = 3*unit := by decide +kernel

def narrow (x m : Nat) : Bool :=
  let rim := mask - inside ((11+m)/3)
  (x &&& rim) == (3*unit &&& rim)

def runK (a b : Bool) : Nat → Nat × Nat × Bool
  | 0 => (mid,second,narrow mid 0 && narrow second 0)
  | n+1 =>
    let v := runK a b n
    let y := tick v.1 v.2.1 (cmd a.toNat b.toNat n)
    (v.2.1, y, v.2.2 && narrow y (n+1))

theorem bound (a b : Bool) (n : Nat) :
    tight (runK a b n).1 ∧ tight (runK a b n).2.1 := by
  induction n with
  | zero => exact ⟨masked _,masked _⟩
  | succ n ih => exact ⟨ih.2,masked _⟩

theorem local_rule (a b : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) :
    let f := runK a b
    let old := (f n).1
    let r := readAt (f n).2.1
    let drive := readAt (cmd a.toNat b.toNat n) w i j
    let m := 1 + (r w i ((j+3)%4) + r w i ((j+1)%4)) +
      (r w ((i+3)%4) j + r w ((i+1)%4) j) +
      (r ((w+63)%64) i j + r ((w+1)%64) i j)
    readAt (f (n+1)).2.1 w i j = (m/3+8-readAt old w i j+drive)%8 := by
  have ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩ := grid w i j hw hi hj
  have ⟨hx,hy⟩ := bound a b n
  have hk : index w i j < 1024 := by unfold index; omega
  have e := tick_lanes _ _ _ hx hy (cmd_bound a b n) _ hk
  unfold countAt pairAt at e
  rw [h₁,h₂,h₃,h₄,h₅,h₆] at e
  exact e


def digit (a b : Bool) (t k i j : Nat) :=
  readAt (runK a b (t+5)).2.1 k i j
def probe (a b : Bool) (t : Nat) := digit a b t 29 1 3

theorem record : ∀ a b : Bool,
    digit a b 4 32 0 0 = 4 - a.toNat ∧
    digit a b 4 38 0 0 = 4 - b.toNat ∧
    probe a b 29 = 3 + b.toNat ∧
    probe a b 33 = 4 - (a ^^ b).toNat ∧
    probe a b 41 = 4 - a.toNat ∧
    (runK a b 48).2.2 = true := by
  decide +kernel

theorem no_contact (a b : Bool) (m w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) (hm : m ≤ 48)
    (h : 3*w+(11+m) < 96 ∨ 96+11+m < 3*w) :
    readAt (runK a b m).2.1 w i j = 3 := by
  have reach : ∀ k n, n ≤ k → (runK a b k).2.2 = true →
      narrow (runK a b n).2.1 n = true := by
    intro k
    induction k with
    | zero =>
      intro n l g
      have : n = 0 := by omega
      subst n
      exact (Bool.and_eq_true (narrow mid 0) (narrow second 0) |>.mp g).2
    | succ k ih =>
      intro n l g
      change ((runK a b k).2.2 && narrow (runK a b (k+1)).2.1 (k+1)) = true at g
      rcases Bool.and_eq_true _ _ |>.mp g with ⟨p,q⟩
      by_cases hh : n = k+1
      · subst n; exact q
      exact ih n (by omega) p
  have e := reach 48 m hm (record a b).2.2.2.2.2
  simp only [narrow,beq_iff_eq] at e
  have hk : index w i j < 1024 := by unfold index; omega
  apply masked_read hk e
  exact outside w i j _ hw hi hj (by omega) (by omega)
end Single
