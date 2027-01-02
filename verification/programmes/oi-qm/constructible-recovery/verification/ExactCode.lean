import Std
/-! Table certificate complementary to ExactH.two_grids. See H24.md for
the identification with random translations and the competing message models. -/
set_option maxRecDepth 10000
set_option maxHeartbeats 1100000
namespace ExactCode

def allowed : List Nat := [0,3,5,6,9,10,12,15,16,48,80,96,128,160,192,240]
def words : List Nat := [48,163,21,134,89,73,202,218,108,124,255,239,49,162,20,135,88,72,203,219,109,125,254,238]
def table : List Nat := [
  48,49,162,163,20,21,134,135,88,89,202,203,108,109,254,255,
  21,20,20,21,20,21,21,20,72,73,218,219,124,125,238,239,
  48,49,162,163,20,21,134,135,72,73,218,219,124,125,238,239,
  48,49,49,48,49,48,48,49,88,89,202,203,108,109,254,255,
  73,72,72,73,20,21,134,135,88,89,202,203,124,125,238,239,
  48,49,162,163,88,89,89,88,72,73,218,219,108,109,254,255,
  48,49,162,163,109,108,108,109,88,89,202,203,124,125,238,239,
  124,125,125,124,20,21,134,135,72,73,218,219,108,109,254,255,
  134,135,135,134,135,134,134,135,135,134,134,135,134,135,135,134,
  48,49,162,163,20,21,134,135,88,89,202,203,108,109,254,255,
  163,162,162,163,162,163,163,162,162,163,163,162,163,162,162,163,
  48,49,162,163,20,21,134,135,72,73,218,219,124,125,238,239,
  202,203,203,202,203,202,202,203,203,202,202,203,202,203,203,202,
  218,219,219,218,219,218,218,219,219,218,218,219,218,219,219,218,
  239,238,238,239,238,239,239,238,238,239,239,238,239,238,238,239,
  255,254,254,255,254,255,255,254,254,255,255,254,255,254,254,255]
def errors : List Nat := List.zipWith (fun x y => x ^^^ y) (List.range 256) table

theorem sized : words.Nodup ∧ words.length = 24 ∧ table.length = 256 ∧
    ∀ y ∈ words, y < 256 := by decide +kernel

theorem feasible : ∀ y ∈ table, y ∈ words := by decide +kernel

theorem balanced : allowed.Nodup ∧ allowed.length = 16 ∧ errors.length = 256 ∧
    (∀ e ∈ allowed, errors.count e = 16) ∧ (∀ e ∈ errors, e ∈ allowed) := by
  decide +kernel

theorem translate (x y t : Nat) : x ^^^ (y ^^^ t) = (x ^^^ t) ^^^ y := by
  rw [Nat.xor_comm y t, Nat.xor_assoc]

theorem inside (x t : Fin 256) : x.val ^^^ t.val < 256 :=
  Nat.xor_lt_two_pow (n:=8) x.isLt t.isLt

theorem involution (x t : Nat) : x ^^^ (x ^^^ t) = t := by
  rw [← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]

end ExactCode
