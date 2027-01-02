import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Three alike cells: if any two can be made into a pair that answers opposite to x, p and y, there is a reversal.
(Idea: PRICE card 3 and ALT, three-cell formula.) Questions of three two-valued cells: `(x, p)` in `Z2 x Z2` for each cell.
A law gives for jointly askable `u, v` a fixed sign: result(u)·result(v) = (-1)^(b u v)·result(u+v). -/
namespace Three
abbrev K := ZMod 2
abbrev C1 := K × K
abbrev Q3 := C1 × C1 × C1
def om1 (a c : C1) : K := a.1 * c.2 + a.2 * c.1
/-- 0 = can be asked together -/
def om (u v : Q3) : K := om1 u.1 v.1 + om1 u.2.1 v.2.1 + om1 u.2.2 v.2.2
/-- **The contact rule up to a sign**, for three cells -/
structure Law (b : Q3 → Q3 → K) : Prop where
  comm : ∀ u v, om u v = 0 → b u v = b v u
  zero : ∀ v, b 0 v = 0
  self : ∀ v, b v v = 0
  /-- three questions that go together two by two: the order of combining doesn't matter -/
  assoc : ∀ u v w, om u v = 0 → om v w = 0 → om u w = 0 → b u v + b (u + v) w = b v w + b u (v + w)

theorem two : (2 : K) = 0 := by decide
def bit (n i : ℕ) : K := if n.testBit i then 1 else 0
def pt (n : ℕ) : Q3 := ((bit n 0, bit n 1), (bit n 2, bit n 3), (bit n 4, bit n 5))
theorem cc : ∀ c : Q3, c + c = 0 := by decide +kernel
theorem om_comm : ∀ u v : Q3, om u v = om v u := by intro u v; simp only [om, om1]; ring
theorem om_add (u v w : Q3) : om u (v + w) = om u v + om u w := by simp only [om, om1, Prod.fst_add, Prod.snd_add]; ring
theorem om_self (u : Q3) : om u u = 0 := by simp only [om, om1]; linear_combination (u.1.1 * u.1.2 + u.2.1.1 * u.2.1.2 + u.2.2.1 * u.2.2.2) * two

theorem again {b : Q3 → Q3 → K} (L : Law b) (u v : Q3) (h : om u v = 0) : b u (u + v) = b u v := by
  have a := L.assoc u u v (om_self u) h h
  rw [cc, L.zero, L.self] at a; linear_combination -a - (b u v) * two
def ords (a c : Q3) : List (Q3 × Q3) := [(a, c), (c, a), (a, a + c), (c, c + a), (a + c, a), (c + a, c)]
theorem on_line {b : Q3 → Q3 → K} (L : Law b) (a c u v : Q3) (h : om a c = 0) (m : (u, v) ∈ ords a c) : b a c = b u v := by
  have h' : om c a = 0 := by rw [om_comm, h]
  have k : om a (a + c) = 0 := by rw [om_add, om_self, h, add_zero]
  have k' : om c (c + a) = 0 := by rw [om_add, om_self, h', add_zero]
  simp only [ords, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at m
  rcases m with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact L.comm _ _ h
  · exact (again L _ _ h).symm
  · exact ((again L _ _ h').trans (L.comm _ _ h')).symm
  · exact ((L.comm _ _ k).symm.trans (again L _ _ h)).symm
  · exact ((L.comm _ _ k').symm.trans ((again L _ _ h').trans (L.comm _ _ h'))).symm

instance eqQ : DecidableEq Q3 := inferInstance
instance eqP : DecidableEq (Q3 × Q3) := inferInstance
def chk (u v w : Q3) (l1 l2 l3 l4 : Q3 × Q3) : Bool := decide (om u v = 0) && decide (om v w = 0) && decide (om u w = 0) &&
  decide (l1 ∈ ords u v) && decide (l2 ∈ ords (u + v) w) && decide (l3 ∈ ords v w) && decide (l4 ∈ ords u (v + w))
/-- the rule for three questions, with every triple written in a standard way -/
theorem asc {b : Q3 → Q3 → K} (L : Law b) (u v w : Q3) (l1 l2 l3 l4 : Q3 × Q3) (h : chk u v w l1 l2 l3 l4 = true) :
    b l1.1 l1.2 + b l2.1 l2.2 + b l3.1 l3.2 + b l4.1 l4.2 = 0 := by
  simp only [chk, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, m1⟩, m2⟩, m3⟩, m4⟩ := h
  have h4 : om (u + v) w = 0 := by rw [om_comm, om_add, om_comm w u, om_comm w v, h2, h3, add_zero]
  have h5 : om u (v + w) = 0 := by rw [om_add, h1, h3, add_zero]
  rw [← on_line L u v _ _ h1 m1, ← on_line L (u + v) w _ _ h4 m2, ← on_line L v w _ _ h2 m3, ← on_line L u (v + w) _ _ h5 m4]
  linear_combination L.assoc u v w h1 h2 h3 + (b v w + b u (v + w)) * two

/-- question `c` of cell `i` -/
def at' (i : Fin 3) (c : C1) : Q3 := (if i = 0 then c else 0, if i = 1 then c else 0, if i = 2 then c else 0)
def x (i : Fin 3) : Q3 := at' i (1, 0)
def p (i : Fin 3) : Q3 := at' i (0, 1)
def y (i : Fin 3) : Q3 := at' i (1, 1)
/-- sign of the square of nine questions on cells `i`, `j`; it doesn't depend on names of answers -/
def reversal (b : Q3 → Q3 → K) (i j : Fin 3) : K :=
  b (x i + x j) (p i + p j) + b (x i + p j) (p i + x j) + b (x i) (x j) + b (p i) (p j) + b (x i) (p j) + b (p i) (x j)
def opp (b : Q3 → Q3 → K) (i j : Fin 3) : K := b (x i) (x j) + b (p i) (p j) + b (y i) (y j) + b (x i + x j) (p i + p j)
/-- **A pair that answers opposite to x, p and y with certainty is allowed by the law**: in some state the combined questions have the
sure results `r` = "opposite" (the two single results add up to 1), and xx, pp, yy, asked together, obey the contact rule -/
def Opposite (b : Q3 → Q3 → K) (i j : Fin 3) : Prop := ∃ r : Q3 → K,
  1 = b (x i) (x j) + r (x i + x j) ∧ 1 = b (p i) (p j) + r (p i + p j) ∧ 1 = b (y i) (y j) + r (y i + y j) ∧
  r (x i + x j) + r (p i + p j) = b (x i + x j) (p i + p j) + r (y i + y j)
theorem opposite (b : Q3 → Q3 → K) {i j : Fin 3} (h : Opposite b i j) : opp b i j = 1 := by
  obtain ⟨r, h1, h2, h3, h4⟩ := h; unfold opp
  linear_combination -h1 - h2 + h3 - h4 + (b (y i) (y j)) * two

theorem e_x0 : x 0 = pt 1 := by decide +kernel
theorem e_p0 : p 0 = pt 2 := by decide +kernel
theorem e_y0 : y 0 = pt 3 := by decide +kernel
theorem e_x1 : x 1 = pt 4 := by decide +kernel
theorem e_p1 : p 1 = pt 8 := by decide +kernel
theorem e_y1 : y 1 = pt 12 := by decide +kernel
theorem e_x2 : x 2 = pt 16 := by decide +kernel
theorem e_p2 : p 2 = pt 32 := by decide +kernel
theorem e_y2 : y 2 = pt 48 := by decide +kernel
theorem add_lit : pt 1 + pt 4 = pt 5 ∧
    pt 1 + pt 8 = pt 9 ∧
    pt 1 + pt 16 = pt 17 ∧
    pt 1 + pt 32 = pt 33 ∧
    pt 2 + pt 4 = pt 6 ∧
    pt 2 + pt 8 = pt 10 ∧
    pt 2 + pt 16 = pt 18 ∧
    pt 2 + pt 32 = pt 34 ∧
    pt 4 + pt 16 = pt 20 ∧
    pt 4 + pt 32 = pt 36 ∧
    pt 8 + pt 16 = pt 24 ∧
    pt 8 + pt 32 = pt 40 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-! ## Three-cell formula: the three pair numbers add up to the reversal, whichever pair it is read from -/
theorem formula01 {b : Q3 → Q3 → K} (L : Law b) : opp b 0 1 + opp b 0 2 + opp b 1 2 = reversal b 0 1 := by
  have h0 := asc L (pt 1) (pt 8) (pt 25) (pt 1, pt 8) (pt 9, pt 16) (pt 8, pt 17) (pt 1, pt 16) (by decide +kernel)
  have h1 := asc L (pt 2) (pt 4) (pt 16) (pt 2, pt 4) (pt 6, pt 16) (pt 4, pt 16) (pt 2, pt 20) (by decide +kernel)
  have h2 := asc L (pt 2) (pt 20) (pt 60) (pt 2, pt 20) (pt 22, pt 42) (pt 20, pt 40) (pt 2, pt 40) (by decide +kernel)
  have h3 := asc L (pt 2) (pt 32) (pt 8) (pt 2, pt 32) (pt 8, pt 34) (pt 8, pt 32) (pt 2, pt 40) (by decide +kernel)
  have h4 := asc L (pt 3) (pt 12) (pt 60) (pt 3, pt 12) (pt 15, pt 51) (pt 12, pt 48) (pt 3, pt 48) (by decide +kernel)
  have h5 := asc L (pt 6) (pt 9) (pt 25) (pt 9, pt 6) (pt 15, pt 22) (pt 9, pt 16) (pt 6, pt 16) (by decide +kernel)
  have h6 := asc L (pt 8) (pt 17) (pt 51) (pt 8, pt 17) (pt 25, pt 42) (pt 17, pt 34) (pt 8, pt 34) (by decide +kernel)
  have h7 := asc L (pt 15) (pt 22) (pt 42) (pt 15, pt 22) (pt 25, pt 42) (pt 22, pt 42) (pt 15, pt 51) (by decide +kernel)
  simp only [opp, reversal, e_x0, e_x1, e_x2, e_p0, e_p1, e_p2, e_y0, e_y1, e_y2, add_lit]
  linear_combination h0 + h1 + h2 + h3 + h4 + h5 + h6 + h7 + ((-1) * b (pt 9) (pt 6) + (-1) * b (pt 1) (pt 8) + (-1) * b (pt 2) (pt 4) + (-1) * b (pt 9) (pt 16) + (-1) * b (pt 8) (pt 17) + (-1) * b (pt 6) (pt 16) + (-1) * b (pt 2) (pt 20) + (-1) * b (pt 22) (pt 42) + (-1) * b (pt 2) (pt 40) + (-1) * b (pt 8) (pt 34) + (-1) * b (pt 15) (pt 51) + (-1) * b (pt 15) (pt 22) + (-1) * b (pt 25) (pt 42)) * two
theorem formula02 {b : Q3 → Q3 → K} (L : Law b) : opp b 0 1 + opp b 0 2 + opp b 1 2 = reversal b 0 2 := by
  have h0 := asc L (pt 1) (pt 4) (pt 37) (pt 1, pt 4) (pt 5, pt 32) (pt 4, pt 33) (pt 1, pt 32) (by decide +kernel)
  have h1 := asc L (pt 2) (pt 8) (pt 32) (pt 2, pt 8) (pt 10, pt 32) (pt 8, pt 32) (pt 2, pt 40) (by decide +kernel)
  have h2 := asc L (pt 2) (pt 16) (pt 4) (pt 2, pt 16) (pt 4, pt 18) (pt 4, pt 16) (pt 2, pt 20) (by decide +kernel)
  have h3 := asc L (pt 2) (pt 20) (pt 60) (pt 2, pt 20) (pt 22, pt 42) (pt 20, pt 40) (pt 2, pt 40) (by decide +kernel)
  have h4 := asc L (pt 3) (pt 12) (pt 60) (pt 3, pt 12) (pt 15, pt 51) (pt 12, pt 48) (pt 3, pt 48) (by decide +kernel)
  have h5 := asc L (pt 4) (pt 18) (pt 51) (pt 4, pt 18) (pt 22, pt 37) (pt 33, pt 18) (pt 4, pt 33) (by decide +kernel)
  have h6 := asc L (pt 5) (pt 10) (pt 42) (pt 5, pt 10) (pt 15, pt 37) (pt 10, pt 32) (pt 5, pt 32) (by decide +kernel)
  have h7 := asc L (pt 15) (pt 37) (pt 22) (pt 15, pt 37) (pt 22, pt 42) (pt 22, pt 37) (pt 15, pt 51) (by decide +kernel)
  simp only [opp, reversal, e_x0, e_x1, e_x2, e_p0, e_p1, e_p2, e_y0, e_y1, e_y2, add_lit]
  linear_combination h0 + h1 + h2 + h3 + h4 + h5 + h6 + h7 + ((-1) * b (pt 33) (pt 18) + (-1) * b (pt 1) (pt 32) + (-1) * b (pt 2) (pt 16) + (-1) * b (pt 5) (pt 32) + (-1) * b (pt 4) (pt 33) + (-1) * b (pt 10) (pt 32) + (-1) * b (pt 2) (pt 40) + (-1) * b (pt 4) (pt 18) + (-1) * b (pt 2) (pt 20) + (-1) * b (pt 22) (pt 42) + (-1) * b (pt 15) (pt 51) + (-1) * b (pt 22) (pt 37) + (-1) * b (pt 15) (pt 37)) * two
theorem formula12 {b : Q3 → Q3 → K} (L : Law b) : opp b 0 1 + opp b 0 2 + opp b 1 2 = reversal b 1 2 := by
  have h0 := asc L (pt 1) (pt 4) (pt 21) (pt 1, pt 4) (pt 5, pt 16) (pt 4, pt 17) (pt 1, pt 16) (by decide +kernel)
  have h1 := asc L (pt 2) (pt 8) (pt 16) (pt 2, pt 8) (pt 10, pt 16) (pt 8, pt 16) (pt 2, pt 24) (by decide +kernel)
  have h2 := asc L (pt 2) (pt 24) (pt 60) (pt 2, pt 24) (pt 26, pt 38) (pt 36, pt 24) (pt 2, pt 36) (by decide +kernel)
  have h3 := asc L (pt 2) (pt 32) (pt 4) (pt 2, pt 32) (pt 4, pt 34) (pt 4, pt 32) (pt 2, pt 36) (by decide +kernel)
  have h4 := asc L (pt 3) (pt 12) (pt 60) (pt 3, pt 12) (pt 15, pt 51) (pt 12, pt 48) (pt 3, pt 48) (by decide +kernel)
  have h5 := asc L (pt 4) (pt 17) (pt 51) (pt 4, pt 17) (pt 21, pt 38) (pt 17, pt 34) (pt 4, pt 34) (by decide +kernel)
  have h6 := asc L (pt 5) (pt 10) (pt 26) (pt 5, pt 10) (pt 15, pt 21) (pt 10, pt 16) (pt 5, pt 16) (by decide +kernel)
  have h7 := asc L (pt 15) (pt 21) (pt 38) (pt 15, pt 21) (pt 26, pt 38) (pt 21, pt 38) (pt 15, pt 51) (by decide +kernel)
  simp only [opp, reversal, e_x0, e_x1, e_x2, e_p0, e_p1, e_p2, e_y0, e_y1, e_y2, add_lit]
  linear_combination h0 + h1 + h2 + h3 + h4 + h5 + h6 + h7 + ((-1) * b (pt 36) (pt 24) + (-1) * b (pt 4) (pt 32) + (-1) * b (pt 8) (pt 16) + (-1) * b (pt 5) (pt 16) + (-1) * b (pt 4) (pt 17) + (-1) * b (pt 10) (pt 16) + (-1) * b (pt 2) (pt 24) + (-1) * b (pt 26) (pt 38) + (-1) * b (pt 2) (pt 36) + (-1) * b (pt 4) (pt 34) + (-1) * b (pt 15) (pt 51) + (-1) * b (pt 21) (pt 38) + (-1) * b (pt 15) (pt 21)) * two

/-- **Three alike cells.** Contact rule up to a sign, and every two of three cells can be an opposite pair: then every pair has the reversal. -/
theorem three_alike {b : Q3 → Q3 → K} (L : Law b) (AB : Opposite b 0 1) (AC : Opposite b 0 2) (BC : Opposite b 1 2) :
    reversal b 0 1 = 1 ∧ reversal b 0 2 = 1 ∧ reversal b 1 2 = 1 := by
  have h1 := opposite b AB; have h2 := opposite b AC; have h3 := opposite b BC
  have o : (1 : K) + 1 + 1 = 1 := by decide
  exact ⟨by rw [← formula01 L, h1, h2, h3, o], by rw [← formula02 L, h1, h2, h3, o], by rw [← formula12 L, h1, h2, h3, o]⟩

/-- ordinary digits: all questions have definite results `r` that multiply correctly -/
def Definite (b : Q3 → Q3 → K) : Prop := ∃ r : Q3 → K, ∀ u v, om u v = 0 → r u + r v = b u v + r (u + v)
theorem definite_no_reversal {b : Q3 → Q3 → K} (D : Definite b) : reversal b 0 1 = 0 := by
  obtain ⟨r, h⟩ := D
  have k : ∀ n m l, om (pt n) (pt m) = 0 → pt n + pt m = pt l → b (pt n) (pt m) = r (pt n) + r (pt m) + r (pt l) := by
    intro n m l a e; have := h _ _ a; rw [e] at this; linear_combination -this - (r (pt l)) * two
  simp only [reversal, e_x0, e_x1, e_p0, e_p1, add_lit]
  rw [k 5 10 15 (by decide +kernel) (by decide +kernel), k 9 6 15 (by decide +kernel) (by decide +kernel), k 1 4 5 (by decide +kernel) (by decide +kernel),
    k 2 8 10 (by decide +kernel) (by decide +kernel), k 1 8 9 (by decide +kernel) (by decide +kernel), k 2 4 6 (by decide +kernel) (by decide +kernel)]
  linear_combination (r (pt 5) + r (pt 10) + r (pt 15) + r (pt 9) + r (pt 6) + r (pt 1) + r (pt 4) + r (pt 2) + r (pt 8)) * two
/-- with ordinary digits three cells can't be opposite two by two -/
theorem ordinary_impossible {b : Q3 → Q3 → K} (L : Law b) (D : Definite b) : ¬ (Opposite b 0 1 ∧ Opposite b 0 2 ∧ Opposite b 1 2) := by
  rintro ⟨h1, h2, h3⟩
  have := (three_alike L h1 h2 h3).1
  rw [definite_no_reversal D] at this; exact absurd this (by decide)

/-! ## Control 1: one opposite pair alone is possible with ordinary digits: cell B's answer y carries the other name -/
def other (u : Q3) : K := u.2.1.1 * u.2.1.2
def hand (u v : Q3) : K := other u + other v + other (u + v)
theorem control_one_pair : Law hand ∧ Definite hand ∧ Opposite hand 0 1 ∧ Opposite hand 1 2 ∧ ¬ Opposite hand 0 2 ∧ reversal hand 0 1 = 0 := by
  have z : other 0 = 0 := by decide +kernel
  refine ⟨⟨fun u v _ => ?_, fun v => ?_, fun v => ?_, fun u v w _ _ _ => ?_⟩, ⟨other, fun u v _ => ?_⟩, ?_, ?_, ?_, by decide +kernel⟩
  · unfold hand; rw [add_comm v u]; ring
  · unfold hand; rw [z, zero_add, zero_add]; linear_combination (other v) * two
  · unfold hand; rw [cc, z, add_zero]; linear_combination (other v) * two
  · unfold hand; rw [add_assoc u v w]; linear_combination (other (u + v) - other (v + w)) * two
  · unfold hand; linear_combination (-other (u + v)) * two
  · exact ⟨fun _ => 1, by decide +kernel⟩
  · exact ⟨fun _ => 1, by decide +kernel⟩
  · intro h; have := opposite _ h; revert this; decide +kernel

/-! ## Control 2: the quantum law, result(x,p) = i^(xp) X^x Z^p on each cell, meets every premise -/
def lift (a : K) : ZMod 4 := if a = 1 then 1 else 0
/-- power of i on one cell -/
def pw (a c : C1) : ZMod 4 := lift a.1 * lift a.2 + lift c.1 * lift c.2 + 2 * lift a.2 * lift c.1 - lift (a.1 + c.1) * lift (a.2 + c.2)
def pow (u v : Q3) : ZMod 4 := pw u.1 v.1 + pw u.2.1 v.2.1 + pw u.2.2 v.2.2
/-- i^2 = -1 -/
def sign (a : ZMod 4) : K := if a = 2 then 1 else 0
def quantum (u v : Q3) : K := sign (pow u v)
theorem pw_assoc : ∀ a c d : C1, pw a c + pw (a + c) d = pw c d + pw a (c + d) := by decide +kernel
theorem pw_even : ∀ a c : C1, 2 * pw a c = 2 * lift (om1 a c) ∧ (om1 a c = 0 → pw a c = pw c a) ∧ pw 0 c = 0 ∧ pw c c = 0 := by decide +kernel
theorem lift_sum : ∀ a c d : K, a + c + d = 0 → 2 * lift a + 2 * lift c + 2 * lift d = 0 := by decide +kernel
theorem sign_add : ∀ a c : ZMod 4, 2 * a = 0 → 2 * c = 0 → sign (a + c) = sign a + sign c := by decide +kernel
theorem pow_even (u v : Q3) (h : om u v = 0) : 2 * pow u v = 0 := by
  unfold pow; rw [mul_add, mul_add, (pw_even _ _).1, (pw_even _ _).1, (pw_even _ _).1]; exact lift_sum _ _ _ h
theorem pow_comm (u v : Q3) : pow u v - pow v u = 2 * pow u v := by
  have : ∀ a c : C1, pw a c - pw c a = 2 * pw a c := by decide +kernel
  unfold pow; linear_combination this u.1 v.1 + this u.2.1 v.2.1 + this u.2.2 v.2.2
theorem quantum_law : Law quantum where
  comm := fun u v h => by
    have := pow_comm u v; rw [pow_even u v h] at this; unfold quantum; rw [sub_eq_zero.1 this]
  zero := fun v => by
    have : pow 0 v = 0 := by
      show pw 0 v.1 + pw 0 v.2.1 + pw 0 v.2.2 = 0
      rw [(pw_even 0 _).2.2.1, (pw_even 0 _).2.2.1, (pw_even 0 _).2.2.1]; rfl
    unfold quantum; rw [this]; decide
  self := fun v => by
    have : pow v v = 0 := by unfold pow; rw [(pw_even 0 _).2.2.2, (pw_even 0 _).2.2.2, (pw_even 0 _).2.2.2]; rfl
    unfold quantum; rw [this]; decide
  assoc := fun u v w h1 h2 h3 => by
    have h4 : om (u + v) w = 0 := by rw [om_comm, om_add, om_comm w u, om_comm w v, h2, h3, add_zero]
    have h5 : om u (v + w) = 0 := by rw [om_add, h1, h3, add_zero]
    unfold quantum
    rw [← sign_add _ _ (pow_even _ _ h1) (pow_even _ _ h4), ← sign_add _ _ (pow_even _ _ h2) (pow_even _ _ h5)]
    congr 1; unfold pow
    linear_combination pw_assoc u.1 v.1 w.1 + pw_assoc u.2.1 v.2.1 w.2.1 + pw_assoc u.2.2 v.2.2 w.2.2
theorem control_quantum : Law quantum ∧ Opposite quantum 0 1 ∧ Opposite quantum 0 2 ∧ Opposite quantum 1 2 ∧ reversal quantum 0 1 = 1 :=
  ⟨quantum_law, ⟨fun _ => 1, by decide +kernel⟩, ⟨fun _ => 1, by decide +kernel⟩, ⟨fun _ => 1, by decide +kernel⟩, by decide +kernel⟩
end Three
#print axioms Three.formula01
#print axioms Three.three_alike
#print axioms Three.ordinary_impossible
#print axioms Three.control_one_pair
#print axioms Three.control_quantum
