import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
set_option linter.unusedVariables false

/-! # Both digits of one cell can be read (cubic lattice, additive and rounded rule)
Definitions of the laws are the same as in `Worlds.lean`. The record is the cell at the origin: `v` now, `w` one step before. -/
namespace Reads
abbrev State (V K : Type*) := (V → K) × (V → K)
def step {V K : Type*} [Sub K] (f : V → (V → K) → K) (z : State V K) : State V K := (fun n => f n z.1 - z.2 n, z.1)
def run {V K : Type*} [Sub K] (f : V → (V → K) → K) : ℕ → State V K → State V K
  | 0, z => z
  | t + 1, z => step f (run f t z)
abbrev Site := ℤ × ℤ × ℤ
def six {M : Type*} [Add M] (h : Site → M) (n : Site) : M :=
  h (n.1 + 1, n.2.1, n.2.2) + h (n.1 - 1, n.2.1, n.2.2) + h (n.1, n.2.1 + 1, n.2.2) + h (n.1, n.2.1 - 1, n.2.2)
    + h (n.1, n.2.1, n.2.2 + 1) + h (n.1, n.2.1, n.2.2 - 1)
def additive (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := six u n
/-- floor((sum + 1) / 3); the sum is taken with values 0..q-1 -/
def rounded (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := ((six (fun m => (u m).val) n + 1) / 3 : ℕ)

/-- the record at the origin holds `v` now and `w` before; everything else is as in `a` -/
def cell {K : Type*} (v w : K) (a : State Site K) : State Site K :=
  (fun n => if n = (0, 0, 0) then v else a.1 n, fun n => if n = (0, 0, 0) then w else a.2 n)

/-- the six neighbours of the origin -/
def ring6 : List Site := [(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)]

/-- **Additive rule, every q, EVERY definite surrounding `a`:** each single neighbour gives `v` after one step and `w` after two;
what must be subtracted is known (the same run with an empty record). -/
theorem additive_reads (q : ℕ) (a : State Site (ZMod q)) (v w : ZMod q) (e : Site) (he : e ∈ ring6) :
    v = (run (additive q) 1 (cell v w a)).1 e - (run (additive q) 1 (cell 0 0 a)).1 e ∧
    w = (run (additive q) 2 (cell 0 0 a)).1 e - (run (additive q) 2 (cell v w a)).1 e := by
  simp only [ring6, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;>
    constructor <;> simp [run, step, additive, six, cell]

/-! ## Rounded rule -/
/-- five sites around the record that hold 1, all others hold 0 -/
def ones (n : Site) : Prop := n = (0,2,0) ∨ n = (0,1,1) ∨ n = (0,0,2) ∨ n = (-2,0,0) ∨ n = (0,-2,0)
instance : DecidablePred ones := fun n => by unfold ones; infer_instance
/-- the surrounding: now 1 at the five sites, before -1 there, all other digits 0 -/
def around (q : ℕ) : State Site (ZMod q) := (fun n => if ones n then 1 else 0, fun n => if ones n then -1 else 0)

/-- how three neighbours are read: the sum of their values, minus one -/
def read3 {q : ℕ} (a b c : ZMod q) : ZMod q := ((a.val + b.val + c.val : ℕ) : ZMod q) - 1

theorem thirds {q : ℕ} (hq : 2 ≤ q) (v : ZMod q) :
    read3 (((v.val + 1) / 3 : ℕ) : ZMod q) (((v.val + 2) / 3 : ℕ) : ZMod q) (((v.val + 3) / 3 : ℕ) : ZMod q) = v := by
  have : NeZero q := ⟨by omega⟩
  have h := ZMod.val_lt v
  unfold read3
  rw [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega),
    show (v.val + 1) / 3 + (v.val + 2) / 3 + (v.val + 3) / 3 = v.val + 1 by omega]
  push_cast
  rw [ZMod.natCast_zmod_val]; ring

/-- the six neighbours of the record, when the sites around hold `ones` and the record holds `v` -/
theorem reading {q : ℕ} (hq : 2 ≤ q) (v : ZMod q) (u : Site → ZMod q)
    (hu : ∀ n : Site, (n.1 + n.2.1 + n.2.2) % 2 = 0 → u n = (cell v 0 (around q)).1 n) :
    read3 (rounded q (1,0,0) u) (rounded q (-1,0,0) u) (rounded q (0,1,0) u) = v ∧
    read3 (rounded q (0,0,-1) u) (rounded q (0,-1,0) u) (rounded q (0,0,1) u) = v := by
  have o : (1 : ZMod q).val = 1 := by have : Fact (1 < q) := ⟨hq⟩; exact ZMod.val_one q
  have k : rounded q (1,0,0) u = (((v.val + 1) / 3 : ℕ) : ZMod q) ∧ rounded q (-1,0,0) u = (((v.val + 2) / 3 : ℕ) : ZMod q) ∧
      rounded q (0,1,0) u = (((v.val + 3) / 3 : ℕ) : ZMod q) ∧ rounded q (0,0,-1) u = (((v.val + 1) / 3 : ℕ) : ZMod q) ∧
      rounded q (0,-1,0) u = (((v.val + 2) / 3 : ℕ) : ZMod q) ∧ rounded q (0,0,1) u = (((v.val + 3) / 3 : ℕ) : ZMod q) := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> unfold rounded six <;> simp only [] <;>
      rw [hu _ (by norm_num), hu _ (by norm_num), hu _ (by norm_num), hu _ (by norm_num), hu _ (by norm_num), hu _ (by norm_num)] <;>
      refine congrArg Nat.cast ?_ <;> simp [cell, around, ones, o] <;> omega
  obtain ⟨a, b, c, d, e, f⟩ := k
  rw [a, b, c, d, e, f]
  exact ⟨thirds hq v, thirds hq v⟩

/-- **Rounded rule, every q >= 2, one definite surrounding:** in ONE run, two triples of neighbours without a common cell each give
`v` after one step, and the same two triples each give `w` after two steps. Both digits are facts. -/
theorem rounded_reads {q : ℕ} (hq : 2 ≤ q) (v w : ZMod q) :
    let u1 := (run (rounded q) 1 (cell v w (around q))).1
    let u2 := (run (rounded q) 2 (cell v w (around q))).1
    (read3 (u1 (1,0,0)) (u1 (-1,0,0)) (u1 (0,1,0)) = v ∧ read3 (u1 (0,0,-1)) (u1 (0,-1,0)) (u1 (0,0,1)) = v) ∧
    (-read3 (u2 (1,0,0)) (u2 (-1,0,0)) (u2 (0,1,0)) = w ∧ -read3 (u2 (0,0,-1)) (u2 (0,-1,0)) (u2 (0,0,1)) = w) := by
  intro u1 u2
  -- digits of the other colour are 0
  have odd : ∀ n : Site, (n.1 + n.2.1 + n.2.2) % 2 = 1 → (cell v w (around q)).1 n = 0 ∧ (cell v w (around q)).2 n = 0 := by
    intro n hn
    have h0 : n ≠ (0,0,0) := by rintro rfl; revert hn; decide
    have h1 : ¬ ones n := by rintro (rfl | rfl | rfl | rfl | rfl) <;> revert hn <;> decide
    simp [cell, around, h0, h1]
  have e1 : ∀ n : Site, (n.1 + n.2.1 + n.2.2) % 2 = 1 → u1 n = rounded q n (cell v w (around q)).1 := by
    intro n hn; show rounded q n _ - _ = _; rw [show (run (rounded q) 0 (cell v w (around q))).2 n = 0 from (odd n hn).2, sub_zero]; rfl
  have e2 : ∀ n : Site, (n.1 + n.2.1 + n.2.2) % 2 = 1 → u2 n = rounded q n u1 := by
    intro n hn; show rounded q n _ - _ = _; rw [show (run (rounded q) 1 (cell v w (around q))).2 n = 0 from (odd n hn).1, sub_zero]
  -- after one step the sites of the record's colour hold the same pattern, with -w at the origin
  have ev : ∀ n : Site, (n.1 + n.2.1 + n.2.2) % 2 = 0 → u1 n = (cell (-w) 0 (around q)).1 n := by
    intro n hn
    have z : rounded q n (cell v w (around q)).1 = 0 := by
      unfold rounded six; simp only []
      rw [(odd (n.1 + 1, _, _) (by simp only []; omega)).1, (odd (n.1 - 1, _, _) (by simp only []; omega)).1, (odd (_, n.2.1 + 1, _) (by simp only []; omega)).1,
        (odd (_, n.2.1 - 1, _) (by simp only []; omega)).1, (odd (_, _, n.2.2 + 1) (by simp only []; omega)).1, (odd (_, _, n.2.2 - 1) (by simp only []; omega)).1]
      simp
    show rounded q n _ - _ = _
    rw [show rounded q n (run (rounded q) 0 (cell v w (around q))).1 = 0 from z, zero_sub]
    show -(if n = (0,0,0) then w else if ones n then -1 else 0) = if n = (0,0,0) then -w else if ones n then 1 else 0
    split_ifs <;> simp
  have A := reading hq v (cell v w (around q)).1 fun n _ => rfl
  have B := reading hq (-w) u1 ev
  rw [e1 _ (by decide), e1 _ (by decide), e1 _ (by decide), e1 _ (by decide), e1 _ (by decide), e1 _ (by decide),
    e2 _ (by decide), e2 _ (by decide), e2 _ (by decide), e2 _ (by decide), e2 _ (by decide), e2 _ (by decide), B.1, B.2, neg_neg]
  exact ⟨A, rfl, rfl⟩

/-- control: the rounding loses something: with this surrounding one neighbour alone doesn't tell v = 0 from v = 1 (q = 7) -/
example : rounded 7 (1,0,0) (cell 0 0 (around 7)).1 = rounded 7 (1,0,0) (cell 1 0 (around 7)).1 := by decide
end Reads
#print axioms Reads.additive_reads
#print axioms Reads.rounded_reads
