import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Data.Fintype.Card

/-!
The arranged ring supplies local residues and a trit sum. The physical map
from these variables to release, transport and gaps is conditional.
-/

namespace RingEncounter

abbrev Trit := Fin 3
abbrev Detail := Trit × Trit

/-- At centre value one, left readiness and right silence agree. -/
theorem one_value (x y : Trit) (h : x + y = 1) : x ≠ 1 ↔ y ≠ 0 := by
  have e : x = 1 ↔ y = 0 := by
    constructor
    · intro a
      apply add_left_cancel (a := x)
      rw [add_zero, h, a]
    · intro b
      simpa [b] using h
  exact not_congr e

/-- On full word support, agreement for two distinct centre values
forces one left decision throughout, even with arbitrary stock and inner sum. -/
theorem two_values (c d : Trit) (cd : c ≠ d)
    (left silent : Trit → Detail → Bool)
    (agree : ∀ x y, x + y = c ∨ x + y = d →
      ∀ a b, left x a = silent y b)
    (x z : Trit) (u v : Detail) : left x u = left z v := by
  let sites (t : Trit) : Finset Trit := {c - t, d - t}
  have size (t : Trit) : (sites t).card = 2 := by
    apply Finset.card_pair_eq_two_iff.mpr
    intro e
    apply cd
    simpa using congrArg (fun w => w + t) e
  have cap := Finset.card_le_univ (sites x ∪ sites z)
  have whole : Fintype.card Trit = 3 := Fintype.card_fin 3
  have bound := Finset.card_union_add_card_inter (sites x) (sites z)
  rw [size, size] at bound
  have common : (sites x ∩ sites z).Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨y, hy⟩ := common
  have accepts (t : Trit) (p : y ∈ sites t) : t + y = c ∨ t + y = d := by
    simp only [sites, Finset.mem_insert, Finset.mem_singleton] at p
    rcases p with e | e
    · left
      rw [e, add_comm, sub_add_cancel]
    · right
      rw [e, add_comm, sub_add_cancel]
  obtain ⟨px, pz⟩ := Finset.mem_inter.mp hy
  exact (agree x y (accepts x px) u (0, 0)).trans
    (agree z y (accepts z pz) v (0, 0)).symm

/-- A score on the left and right stocks, with donor data fixed. -/
abbrev Score := Trit → Trit → ℕ

def row (f : Score) (k : Trit) : ℕ := ∑ z, f k z

/-- Counts of left stocks zero, one and two are a, b, m per right stock. -/
def count (a b m : ℕ) (f : Score) : ℕ :=
  a * row f 0 + b * row f 1 + m * row f 2

/-- Left residue zero. Pair a row of right residue one with an equally
weighted row of right residue two. Only the former is released. -/
def pair (a b m : ℕ) (f g : Score) : ℕ := count a b m f + count b a m g

/-- The trit sum keeps the entire centre log unchanged at fixed donor data. -/
theorem centre (a b m : ℕ) (f : Trit → ℕ) :
    count a b m (fun k z => f (k + z)) = (a + b + m) * ∑ z, f z := by
  have shift (k : Trit) :
      row (fun x z => f (x + z)) k = ∑ z, f z := Equiv.sum_comp (Equiv.addLeft k) f
  simp only [count, shift, Nat.add_mul]

/-- A complete score on one such pair can be tested for invariance. -/
theorem same_iff {a b : ℕ} (ab : a < b) (m : ℕ) (f g : Score) :
    pair a b m f g = pair b a m f g ↔
    row f 0 + row g 1 = row f 1 + row g 0 := by
  let d := b - a
  have he : b = a + d := by omega
  have hp : 0 < d := by omega
  rw [he]
  simp only [pair, count, Nat.add_mul]
  constructor
  · intro h
    apply Nat.eq_of_mul_eq_mul_left hp
    rw [Nat.mul_add, Nat.mul_add]
    omega
  · intro h
    have eq := congrArg (fun t => d * t) h
    simp only [Nat.mul_add] at eq
    omega

/-- Left records and paired elapsed stocks insensitive to the right residue. -/
theorem pooled (a b m : ℕ) (f : Score) : pair a b m f f = pair b a m f f :=
  Nat.add_comm _ _

/-- Right records may depend on their own donor data and stock. -/
theorem right_record (a b m : ℕ) (f : Trit → ℕ) :
    count a b m (fun _ z => f z) = (a + b + m) * ∑ z, f z := by
  simp only [count, row, Nat.add_mul]

/-- Total count including refusals. -/
theorem total (a b m : ℕ) :
    pair a b m (fun _ _ => 1) (fun _ _ => 1) = 6 * (a + b + m) := by
  rw [pair, right_record, right_record]
  have three : (∑ _ : Trit, (1 : ℕ)) = 3 := by
    simp [Trit, Finset.sum_const]
  rw [three]
  omega

/-- Left stock zero and the live centre value, with every refusal kept. -/
theorem release_cell (a b m : ℕ) :
    pair a b m (fun k _ => if k = 0 then 1 else 0) (fun _ _ => 0) = 3 * a := by
  simp [pair, count, row, Trit, Finset.sum_const, Nat.mul_comm]

#print axioms one_value
#print axioms two_values
#print axioms centre
#print axioms same_iff
#print axioms pooled
#print axioms right_record
#print axioms total
#print axioms release_cell

end RingEncounter
