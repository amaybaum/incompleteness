import Within
/-!
Project the qualified ExactCode table at #2174 by deleting bit 0.
The masks of H have even low parity. The other seven transmitted bits
and one reliable flag can be joined with no ambiguity. Physical production
and probability and matrix arguments are separate.
-/
namespace Split

open Inside

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

def forget (x : Nat) := x &&& 254

def flag (x : Nat) := [1,2,4,7,8,11,13,14].contains (x &&& 15)

def merge (y : Nat) (f : Bool) : Nat :=
  if flag (forget y) == f then forget y else forget y ^^^ 1

def code : List Nat := [20,48,72,88,108,124,134,162,202,218,238,254]

def table : List Nat := [
  48,48,162,162,20,20,134,134,88,88,202,202,108,108,254,254,
  20,20,20,20,20,20,20,20,72,72,218,218,124,124,238,238,
  48,48,162,162,20,20,134,134,72,72,218,218,124,124,238,238,
  48,48,48,48,48,48,48,48,88,88,202,202,108,108,254,254,
  72,72,72,72,20,20,134,134,88,88,202,202,124,124,238,238,
  48,48,162,162,88,88,88,88,72,72,218,218,108,108,254,254,
  48,48,162,162,108,108,108,108,88,88,202,202,124,124,238,238,
  124,124,124,124,20,20,134,134,72,72,218,218,108,108,254,254,
  134,134,134,134,134,134,134,134,134,134,134,134,134,134,134,134,
  48,48,162,162,20,20,134,134,88,88,202,202,108,108,254,254,
  162,162,162,162,162,162,162,162,162,162,162,162,162,162,162,162,
  48,48,162,162,20,20,134,134,72,72,218,218,124,124,238,238,
  202,202,202,202,202,202,202,202,202,202,202,202,202,202,202,202,
  218,218,218,218,218,218,218,218,218,218,218,218,218,218,218,218,
  238,238,238,238,238,238,238,238,238,238,238,238,238,238,238,238,
  254,254,254,254,254,254,254,254,254,254,254,254,254,254,254,254]

def errors : List Nat :=
  List.zipWith (fun x y => forget x ^^^ y) (List.range 256) table

theorem admissible : code.Nodup ∧ code.length = 12 ∧ table.length = 256 ∧
    (∀ x ∈ code, x < 256) ∧ (∀ y ∈ table, y ∈ code) := by decide +kernel

theorem law : (h.map forget).Nodup ∧ errors.length = 256 ∧
    (∀ e ∈ h, errors.count (forget e) = 16) ∧
    (∀ d ∈ errors, d ∈ h.map forget) := by decide +kernel

theorem translation (x y t : Nat) :
    forget x ^^^ (y ^^^ forget t) = forget (x ^^^ t) ^^^ y := by
  unfold forget
  rw [Nat.xor_comm y, ← Nat.xor_assoc,
      Nat.and_comm x, Nat.and_comm t, Nat.and_comm (x ^^^ t), Nat.and_xor_distrib_left]

theorem unmask (x : Byte) (e : Nat) (he : e ∈ h) :
    merge (forget (x.val ^^^ e)) (flag x.val) = x.val ^^^ e := by
  have check : (List.range 256).all (fun z =>
      h.all (fun d => merge (forget (z ^^^ d)) (flag z) == z ^^^ d)) = true := by
    decide +kernel
  have good := List.all_eq_true.mp check x.val (List.mem_range.mpr x.isLt)
  exact eq_of_beq (List.all_eq_true.mp good e he)

end Split
