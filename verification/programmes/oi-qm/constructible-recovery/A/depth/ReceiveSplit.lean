import Receive

/-!
One stationary unit. The two auxiliary sources now send zero for both
entries. The first two packed slices are at physical times -6 and -5.
Only the ordinary drive acts in the checked interval.
-/
namespace Receive.Split
open Receive.Packed

def initial : Nat :=
  (3*unit + atZ 32 (7*mark 8) + both 6 (aux 6) + both 12 (aux 6)) &&& (7*unit)

def second : Nat :=
  (3*unit + both 5 (aux 7) + both 7 (aux 1) + both 11 (aux 7) + both 13 (aux 1))
    &&& (7*unit)

def path (a b : Bool) : Nat → Nat × Nat × Bool
| 0 => (initial, second, good initial 0 && good second 0)
| n+1 =>
  let v := path a b n
  let y := tick v.1 v.2.1 (cmd a.toNat b.toNat n)
  (v.2.1, y, v.2.2 && good y (n+1))

theorem bound (a b : Bool) (n : Nat) :
    tight (path a b n).1 ∧ tight (path a b n).2.1 := by
  induction n with
  | zero => exact ⟨masked _,masked _⟩
  | succ n ih => exact ⟨ih.2,masked _⟩

theorem local_rule (a b : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) :
    let f := path a b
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

/-- Read the axial digit at physical time t, with w offset by 32. -/
def axis (a b : Bool) (t w : Nat) : Nat := readAt (path a b (t+5)).2.1 w 0 0

theorem both_visits : ∀ a b : Bool,
    axis a b 4 32 = 4-a.toNat ∧
    axis a b 4 38 = 4-b.toNat ∧
    axis a b 22 38 = 4-a.toNat ∧
    axis a b 38 32 = (if a || b then 2 else 1) ∧
    axis a b 42 32 = 4-2*a.toNat-b.toNat ∧
    axis a b 43 31 = 4-2*a.toNat ∧
    axis a b 43 33 = 1+b.toNat ∧
    (path a b 48).2.2 = true := by
  decide +kernel

theorem replace : ∀ a b : Bool,
    let state := path a b 47
    let x := (state.2.1 &&& (mask-atZ 32 7)) + atZ 32 3
    let z := tick state.1 x 0
    readAt z 31 0 0 = 4-2*a.toNat+a.toNat*b.toNat ∧
    readAt z 33 0 0 = 1+b.toNat+a.toNat*b.toNat := by
  decide +kernel

end Receive.Split
