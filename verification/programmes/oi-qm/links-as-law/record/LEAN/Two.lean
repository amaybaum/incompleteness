import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
set_option linter.unusedSectionVars false

/-! # Two-valued cells: the contact rule leaves exactly two product laws.
A question of a cell is `(x, p)` in `Z2 x Z2`: (1,0) = x, (0,1) = p, (1,1) = y. A law gives for jointly askable questions `u, v`
a sign: result(u) * result(v) = (-1)^(b u v) * result(u+v). -/
namespace Two
open Finset
abbrev K := ZMod 2
abbrev C1 := K × K
/-! ## Laws on any set of questions with a joint-askability form -/
section
variable {Q R : Type*} [AddCommGroup Q] [AddCommGroup R] (ω : Q → Q → K) (ω' : R → R → K)
structure Law (b : Q → Q → K) : Prop where
  comm : ∀ u v, ω u v = 0 → b u v = b v u
  /-- result(u) * result(u) = 1 -/
  again : ∀ u v, ω u v = 0 → b u (u + v) = b u v
  zero : ∀ v, b 0 v = 0
/-- equal up to renaming "yes" and "no" of single questions -/
def Same (b c : Q → Q → K) : Prop := ∃ f : Q → K, ∀ u v, ω u v = 0 → b u v = c u v + (f u + f v + f (u + v))
/-- the contact `T` obeys the contact rule: products are kept, up to renaming -/
def Sym (b : Q → Q → K) (T : Q → Q) : Prop := Same ω (fun u v => b (T u) (T v)) b
/-- all questions have definite results that multiply correctly -/
def Definite (b : Q → Q → K) : Prop := ∃ r : Q → K, ∀ u v, ω u v = 0 → r u + r v = b u v + r (u + v)

theorem two : (2 : K) = 0 := by decide
theorem self (a : K) : a + a = 0 := by revert a; decide
variable {ω ω'}
theorem definite_iff (b : Q → Q → K) : Definite ω b ↔ Same ω b fun _ _ => 0 := by
  constructor
  · rintro ⟨r, h⟩; exact ⟨r, fun u v a => by linear_combination -h u v a - (r (u + v)) * two⟩
  · rintro ⟨r, h⟩; exact ⟨r, fun u v a => by linear_combination -h u v a - (r (u + v)) * two + (r (u + v)) * two - (r (u + v)) * two⟩
theorem Same.symm {b c : Q → Q → K} (h : Same ω b c) : Same ω c b := by
  obtain ⟨f, h⟩ := h; exact ⟨f, fun u v a => by linear_combination -h u v a - (f u + f v + f (u + v)) * two⟩
theorem Same.trans {b c d : Q → Q → K} (h : Same ω b c) (k : Same ω c d) : Same ω b d := by
  obtain ⟨f, h⟩ := h; obtain ⟨g, k⟩ := k
  exact ⟨fun u => f u + g u, fun u v a => by linear_combination h u v a + k u v a⟩
theorem Same.pull {b c : R → R → K} (h : Same ω' b c) (T : Q → R) (add : ∀ u v, T (u + v) = T u + T v)
    (ask : ∀ u v, ω u v = 0 → ω' (T u) (T v) = 0) : Same ω (fun u v => b (T u) (T v)) fun u v => c (T u) (T v) := by
  obtain ⟨f, h⟩ := h; exact ⟨fun u => f (T u), fun u v a => by simp only [add]; exact h _ _ (ask u v a)⟩
theorem Law.pull {b : R → R → K} (h : Law ω' b) (T : Q → R) (add : ∀ u v, T (u + v) = T u + T v)
    (ask : ∀ u v, ω u v = 0 → ω' (T u) (T v) = 0) (z : T 0 = 0) : Law ω fun u v => b (T u) (T v) where
  comm := fun u v a => h.comm _ _ (ask u v a)
  again := fun u v a => by simp only [add]; exact h.again _ _ (ask u v a)
  zero := fun v => by simp only [z]; exact h.zero _
end

/-! ## Two cells -/
abbrev Q2 := C1 × C1
def om (u v : Q2) : K := u.1.1 * v.1.2 + u.1.2 * v.1.1 + (u.2.1 * v.2.2 + u.2.2 * v.2.1)
def turn1 (u : Q2) : Q2 := ((u.1.2, u.1.1), u.2)
def turn2 (u : Q2) : Q2 := (u.1, (u.2.2, u.2.1))
/-- pairing contact: x2 += x1, p1 += p2 -/
def contact (u : Q2) : Q2 := ((u.1.1, u.1.2 + u.2.2), (u.2.1 + u.1.1, u.2.2))
/-- quantum signs: result(x,p) = i^(xp) X^x Z^p on each cell -/
def quantum (u v : Q2) : K :=
  let e := fun a b : C1 => a.1.val * a.2.val + b.1.val * b.2.val + 2 * a.2.val * b.1.val + 3 * ((a.1 + b.1).val * (a.2 + b.2).val)
  if (e u.1 v.1 + e u.2 v.2) % 4 = 2 then 1 else 0

def bit (l : List ℕ) (i j : ℕ) : K := if (l.getD i 0).testBit j then 1 else 0
def pt (n : ℕ) : Q2 := ((bit [n] 0 0, bit [n] 0 1), (bit [n] 0 2, bit [n] 0 3))
def num (q : Q2) : ℕ := q.1.1.val + 2 * q.1.2.val + 4 * q.2.1.val + 8 * q.2.2.val
/-- the 15 triples of jointly askable questions: two members, the third is their sum -/
def la (i : Fin 15) : Q2 := pt (List.getD [1, 1, 1, 2, 2, 2, 3, 3, 3, 5, 5, 6, 6, 7, 7] i 0)
def lb (i : Fin 15) : Q2 := pt (List.getD [4, 8, 12, 4, 8, 12, 4, 8, 12, 10, 11, 9, 11, 9, 10] i 0)
/-- the 10 squares of nine questions, each six triples (bit pattern) -/
def sq (g : Fin 10) (l : Fin 15) : K := bit [2587, 5165, 9411, 17221, 24630, 6534, 20696, 10600, 1968, 32256] g l
def NN (q : Q2) (l : Fin 15) : K := bit [0, 4, 32, 256, 949, 944, 925, 757, 384, 390, 432, 0, 0, 0, 0, 0] (num q) l
def CC (l : Fin 15) (g : Fin 10) : K := bit [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 1, 30, 24, 8] l g
def inc (l : Fin 15) (q : Q2) : K := (if la l = q then 1 else 0) + (if lb l = q then 1 else 0) + (if la l + lb l = q then 1 else 0)
def sg (b : Q2 → Q2 → K) (l : Fin 15) : K := b (la l) (lb l)
/-- sign of a square; 1 = reversal. Square 0 is the usual one: x1,x2,xx; p2,p1,pp; xp,px,yy -/
def rev (b : Q2 → Q2 → K) (g : Fin 10) : K := ∑ l, sq g l * sg b l
def ords (l : Fin 15) : List (Q2 × Q2) :=
  [(la l, lb l), (lb l, la l), (la l, la l + lb l), (lb l, lb l + la l), (la l + lb l, la l), (lb l + la l, lb l)]

theorem ask_line : ∀ l, om (la l) (lb l) = 0 := by decide +kernel
def chk (u v : Q2) : Bool :=
  !decide (om u v = 0) || (decide (u = 0) || (decide (v = 0) || (decide (u = v) || (List.finRange 15).any fun l => decide ((u, v) ∈ ords l))))
theorem table_check : ∀ u v : Q2, chk u v = true := by decide +kernel
theorem table_complete (u v : Q2) (h : om u v = 0) : u = 0 ∨ v = 0 ∨ u = v ∨ ∃ l, (u, v) ∈ ords l := by
  have c := table_check u v
  simp only [chk, h, decide_true, Bool.not_true, Bool.false_or, Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true] at c
  rcases c with c | c | c | ⟨l, _, c⟩
  · exact Or.inl c
  · exact Or.inr (Or.inl c)
  · exact Or.inr (Or.inr (Or.inl c))
  · exact Or.inr (Or.inr (Or.inr ⟨l, c⟩))
theorem ask_zero : ∀ u : Q2, om u 0 = 0 := by decide +kernel
theorem square_points : ∀ g q, ∑ l, sq g l * inc l q = 0 := by decide +kernel
theorem solve_table : ∀ i j : Fin 15, (if i = j then 1 else 0) + ∑ q, inc i q * NN q j = ∑ g, CC i g * sq g j := by decide +kernel
theorem ask_sum : ∀ u v : Q2, om u v = 0 → om v u = 0 ∧ om u (u + v) = 0 := by decide +kernel

theorem on_line {b : Q2 → Q2 → K} (L : Law om b) (l : Fin 15) (u v : Q2) (h : (u, v) ∈ ords l) : b u v = sg b l := by
  have a := ask_line l
  have a' := (ask_sum _ _ a).1
  simp only [ords, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h
  unfold sg
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact L.comm _ _ a'
  · exact L.again _ _ a
  · exact (L.again _ _ a').trans (L.comm _ _ a')
  · exact (L.comm _ _ (ask_sum _ _ a).2).symm.trans (L.again _ _ a)
  · exact (L.comm _ _ (ask_sum _ _ a').2).symm.trans ((L.again _ _ a').trans (L.comm _ _ a'))

theorem inc_sum (f : Q2 → K) (l : Fin 15) : ∑ q, inc l q * f q = f (la l) + f (lb l) + f (la l + lb l) := by
  simp only [inc, add_mul, sum_add_distrib, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]

/-- the sign of a square doesn't depend on names -/
theorem rev_same {b c : Q2 → Q2 → K} (h : Same om b c) (g : Fin 10) : rev b g = rev c g := by
  obtain ⟨f, h⟩ := h
  have e : ∀ l, sq g l * sg b l = sq g l * sg c l + ∑ q, (sq g l * inc l q) * f q := fun l => by
    simp only [mul_assoc]; rw [← mul_sum, inc_sum, ← mul_add]; congr 1; exact h _ _ (ask_line l)
  simp only [rev, e, sum_add_distrib]
  rw [sum_comm]; simp only [← sum_mul, square_points, zero_mul, sum_const_zero, add_zero]

/-- a law without reversal in any square is ordinary -/
theorem solve {b : Q2 → Q2 → K} (L : Law om b) (h : ∀ g, rev b g = 0) : Same om b fun _ _ => 0 := by
  have line : ∀ i, sg b i = ∑ q, inc i q * ∑ j, NN q j * sg b j := fun i => by
    have e : ∑ j, ((if i = j then 1 else 0) + ∑ q, inc i q * NN q j) * sg b j = 0 := by
      simp only [solve_table, sum_mul, mul_assoc]; rw [sum_comm]
      simp only [← mul_sum]; exact sum_eq_zero fun g _ => by rw [show ∑ l, sq g l * sg b l = 0 from h g, mul_zero]
    simp only [add_mul, sum_add_distrib, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true] at e
    have e2 : ∑ j, (∑ q, inc i q * NN q j) * sg b j = ∑ q, inc i q * ∑ j, NN q j * sg b j := by
      simp only [sum_mul, mul_sum, mul_assoc]; rw [sum_comm]
    rw [e2] at e; linear_combination e - (∑ q, inc i q * ∑ j, NN q j * sg b j) * two
  let f : Q2 → K := fun q => ∑ j, NN q j * sg b j
  have f0 : f 0 = 0 := sum_eq_zero fun j _ => by rw [show NN 0 j = 0 by revert j; decide +kernel, zero_mul]
  have cc : ∀ c : Q2, c + c = 0 := by decide +kernel
  refine ⟨f, fun u v a => ?_⟩
  rw [zero_add]
  rcases table_complete u v a with rfl | rfl | rfl | ⟨l, hl⟩
  · rw [L.zero, f0, zero_add, zero_add, self]
  · rw [L.comm _ _ a, L.zero, f0, add_zero, add_zero, self]
  · have : b u u = 0 := by
      have k := L.again u 0 (ask_zero u)
      rw [add_zero] at k; rw [k, L.comm u 0 (ask_zero u), L.zero]
    rw [this, cc, f0, self, add_zero]
  · rw [on_line L l u v hl, line, inc_sum]
    have key : f u + f v + f (u + v) = f (la l) + f (lb l) + f (la l + lb l) := by
      have k1 : la l + (la l + lb l) = lb l := by rw [← add_assoc, cc, zero_add]
      have k2 : lb l + (lb l + la l) = la l := by rw [← add_assoc, cc, zero_add]
      simp only [ords, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hl
      rcases hl with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rfl
      · rw [add_comm (lb l) (la l)]; ring
      · rw [k1]; ring
      · rw [k2, add_comm (lb l) (la l)]; ring
      · rw [add_comm (la l + lb l) (la l), k1]; ring
      · rw [add_comm (lb l + la l) (lb l), k2, add_comm (lb l) (la l)]; ring
    exact key.symm

theorem quantum_law : Law om quantum := ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩
theorem quantum_rev : ∀ g, rev quantum g = 1 := by decide +kernel
theorem same_of_rev {b c : Q2 → Q2 → K} (L : Law om b) (M : Law om c) (h : ∀ g, rev b g = rev c g) : Same om b c := by
  have := solve (b := fun u v => b u v + c u v) ⟨fun u v a => by rw [L.comm u v a, M.comm u v a],
    fun u v a => by rw [L.again u v a, M.again u v a], fun v => by rw [L.zero, M.zero, zero_add]⟩ fun g => by
      have : rev (fun u v => b u v + c u v) g = rev b g + rev c g := by simp only [rev, sg, mul_add, sum_add_distrib]
      rw [this, h, self]
  obtain ⟨f, k⟩ := this
  exact ⟨f, fun u v a => by linear_combination k u v a - (c u v) * two⟩

/-- where a contact sends triples and squares -/
theorem move {b : Q2 → Q2 → K} (L : Law om b) (T : Q2 → Q2) (tl : Fin 15 ≃ Fin 15) (tg : Fin 10 → Fin 10)
    (h1 : ∀ l, (T (la l), T (lb l)) ∈ ords (tl l)) (h2 : ∀ g l, sq (tg g) (tl l) = sq g l) (g : Fin 10) :
    rev (fun u v => b (T u) (T v)) g = rev b (tg g) := by
  unfold rev; rw [← Equiv.sum_comp tl fun l => sq (tg g) l * sg b l]
  exact sum_congr rfl fun l _ => by rw [h2, ← on_line L _ _ _ (h1 l)]; rfl

def lk (l : List ℕ) (n : ℕ) [NeZero n] (i : Fin n) : Fin n := Fin.ofNat n (l.getD i 0)
def l1 : Fin 15 ≃ Fin 15 := ⟨lk [3, 4, 5, 0, 1, 2, 6, 7, 8, 11, 12, 9, 10, 14, 13] 15, lk [3, 4, 5, 0, 1, 2, 6, 7, 8, 11, 12, 9, 10, 14, 13] 15, by decide +kernel, by decide +kernel⟩
def l2 : Fin 15 ≃ Fin 15 := ⟨lk [1, 0, 2, 4, 3, 5, 7, 6, 8, 11, 13, 9, 14, 10, 12] 15, lk [1, 0, 2, 4, 3, 5, 7, 6, 8, 11, 13, 9, 14, 10, 12] 15, by decide +kernel, by decide +kernel⟩
def l3 : Fin 15 ≃ Fin 15 := ⟨lk [0, 9, 10, 3, 4, 5, 6, 14, 13, 1, 2, 11, 12, 8, 7] 15, lk [0, 9, 10, 3, 4, 5, 6, 14, 13, 1, 2, 11, 12, 8, 7] 15, by decide +kernel, by decide +kernel⟩
def g1 : Fin 10 → Fin 10 := lk [0, 1, 6, 7, 4, 8, 2, 3, 5, 9] 10
def g2 : Fin 10 → Fin 10 := lk [0, 4, 2, 5, 1, 3, 6, 8, 7, 9] 10
def g3 : Fin 10 → Fin 10 := lk [0, 1, 3, 2, 8, 9, 6, 7, 4, 5] 10
theorem move1 {b : Q2 → Q2 → K} (L : Law om b) (g : Fin 10) : rev (fun u v => b (turn1 u) (turn1 v)) g = rev b (g1 g) :=
  move L turn1 l1 g1 (by decide +kernel) (by decide +kernel) g
theorem move2 {b : Q2 → Q2 → K} (L : Law om b) (g : Fin 10) : rev (fun u v => b (turn2 u) (turn2 v)) g = rev b (g2 g) :=
  move L turn2 l2 g2 (by decide +kernel) (by decide +kernel) g
theorem move3 {b : Q2 → Q2 → K} (L : Law om b) (g : Fin 10) : rev (fun u v => b (contact u) (contact v)) g = rev b (g3 g) :=
  move L contact l3 g3 (by decide +kernel) (by decide +kernel) g

/-- the squares aren't independent -/
theorem relation (b : Q2 → Q2 → K) : rev b 0 + rev b 1 + rev b 4 + rev b 9 = 0 := by
  simp only [rev, ← sum_add_distrib, ← add_mul]
  exact sum_eq_zero fun l _ => by
    rw [show sq 0 l + sq 1 l + sq 4 l + sq 9 l = 0 by revert l; decide +kernel, zero_mul]

/-- **All ten squares have the same sign** if both turns and the contact obey the contact rule -/
theorem one_sign {b : Q2 → Q2 → K} (L : Law om b) (h1 : Sym om b turn1) (h2 : Sym om b turn2) (h3 : Sym om b contact) :
    ∀ g, rev b g = rev b 0 := by
  have a1 : ∀ g, rev b (g1 g) = rev b g := fun g => (move1 L g).symm.trans (rev_same h1 g)
  have a2 : ∀ g, rev b (g2 g) = rev b g := fun g => (move2 L g).symm.trans (rev_same h2 g)
  have a3 : ∀ g, rev b (g3 g) = rev b g := fun g => (move3 L g).symm.trans (rev_same h3 g)
  have e2 : rev b 6 = rev b 2 := a1 2
  have e3 : rev b 3 = rev b 2 := a3 2
  have e7 : rev b 7 = rev b 2 := (a1 3).trans e3
  have e5 : rev b 5 = rev b 2 := (a2 3).trans e3
  have e8 : rev b 8 = rev b 2 := (a1 5).trans e5
  have e4 : rev b 4 = rev b 2 := (a3 8).trans e8
  have e1 : rev b 1 = rev b 2 := (a2 4).trans e4
  have e9 : rev b 9 = rev b 2 := (a3 5).trans e5
  have r := relation b
  have e0 : rev b 0 = rev b 2 := by
    simp only [e9, e1, e4] at r
    linear_combination r - 2 * rev b 2 * two
  intro g; rw [e0]; fin_cases g
  exacts [e0, e1, rfl, e3, e4, e5, e2, e7, e8, e9]

/-- **Exactly two laws, 1.** Every law that obeys the contact rule is the ordinary or the quantum one, up to names. -/
theorem two_classes {b : Q2 → Q2 → K} (L : Law om b) (h1 : Sym om b turn1) (h2 : Sym om b turn2) (h3 : Sym om b contact) :
    (rev b 0 = 0 ∧ Same om b fun _ _ => 0) ∨ (rev b 0 = 1 ∧ Same om b quantum) := by
  have o := one_sign L h1 h2 h3
  rcases (by decide : ∀ a : K, a = 0 ∨ a = 1) (rev b 0) with h | h
  · exact Or.inl ⟨h, solve L fun g => (o g).trans h⟩
  · exact Or.inr ⟨h, same_of_rev L quantum_law fun g => (o g).trans (h.trans (quantum_rev g).symm)⟩
theorem rev_zero (g : Fin 10) : rev (fun _ _ => 0) g = 0 := by simp [rev, sg]
/-- **2.** Both obey it, and they are different. -/
theorem both_occur : (Sym om quantum turn1 ∧ Sym om quantum turn2 ∧ Sym om quantum contact) ∧
    (∀ T, Sym om (fun _ _ => 0) T) ∧ ¬ Same om quantum fun _ _ => 0 := by
  have s : ∀ T : Q2 → Q2, (∀ u v, T (u + v) = T u + T v) → (∀ u v, om u v = 0 → om (T u) (T v) = 0) → T 0 = 0 →
      (∃ tg : Fin 10 → Fin 10, ∀ g, rev (fun u v => quantum (T u) (T v)) g = rev quantum (tg g)) → Sym om quantum T := by
    rintro T a b c ⟨tg, h⟩
    exact same_of_rev (quantum_law.pull T a b c) quantum_law fun g => by rw [h, quantum_rev, quantum_rev]
  refine ⟨⟨s _ (by decide +kernel) (by decide +kernel) (by decide +kernel) ⟨_, move1 quantum_law⟩,
    s _ (by decide +kernel) (by decide +kernel) (by decide +kernel) ⟨_, move2 quantum_law⟩,
    s _ (by decide +kernel) (by decide +kernel) (by decide +kernel) ⟨_, move3 quantum_law⟩⟩, fun T => ⟨fun _ => 0, fun _ _ _ => by simp⟩, fun h => ?_⟩
  have := rev_same h 0
  rw [quantum_rev, rev_zero] at this; exact absurd this (by decide)
/-- definite results for all questions exist exactly in the ordinary law -/
theorem definite_iff_no_reversal {b : Q2 → Q2 → K} (L : Law om b) (h1 : Sym om b turn1) (h2 : Sym om b turn2) (h3 : Sym om b contact) :
    Definite om b ↔ rev b 0 = 0 := by
  rw [definite_iff]; constructor
  · intro h; rw [rev_same h, rev_zero]
  · intro h; rcases two_classes L h1 h2 h3 with k | k
    · exact k.2
    · rw [k.1] at h; exact absurd h (by decide)

/-- control: without the contact rule there are more laws. Here only the triple x1, x2, xx has the sign. -/
def third (u v : Q2) : K := if (u, v) ∈ ords 0 then 1 else 0
theorem control_third : Law om third ∧ ¬ Same om third (fun _ _ => 0) ∧ ¬ Same om third quantum := by
  refine ⟨⟨by decide +kernel, by decide +kernel, by decide +kernel⟩, fun h => ?_, fun h => ?_⟩
  · have := rev_same h 0; revert this; decide +kernel
  · have := rev_same h 9; revert this; decide +kernel

/-! ## Any number of cells -/
section
variable {n : ℕ}
abbrev Qn (n : ℕ) := Fin n → C1
def omn (u v : Qn n) : K := ∑ i, ((u i).1 * (v i).2 + (u i).2 * (v i).1)
def turnN (i : Fin n) (u : Qn n) : Qn n := fun k => if k = i then ((u k).2, (u k).1) else u k
def contactN (i j : Fin n) (u : Qn n) : Qn n :=
  fun k => if k = i then ((u i).1, (u i).2 + (u j).2) else if k = j then ((u j).1 + (u i).1, (u j).2) else u k
/-- questions of cells `i`, `j` alone -/
def emb (i j : Fin n) (u : Q2) : Qn n := fun k => if k = i then u.1 else if k = j then u.2 else 0

theorem emb_add (i j : Fin n) (u v : Q2) : emb i j (u + v) = emb i j u + emb i j v := by
  funext k; simp only [emb, Pi.add_apply]; split_ifs <;> simp
theorem emb_zero (i j : Fin n) : emb i j 0 = 0 := by funext k; simp only [emb]; split_ifs <;> rfl
theorem emb_ask {i j : Fin n} (h : i ≠ j) (u v : Q2) : omn (emb i j u) (emb i j v) = om u v := by
  have e : ∀ k, ((emb i j u k).1 * (emb i j v k).2 + (emb i j u k).2 * (emb i j v k).1) =
      (if k = i then u.1.1 * v.1.2 + u.1.2 * v.1.1 else 0) + if k = j then u.2.1 * v.2.2 + u.2.2 * v.2.1 else 0 := by
    intro k; simp only [emb]
    by_cases a : k = i
    · subst a; simp [h]
    · by_cases c : k = j
      · subst c; simp [h.symm]
      · simp [a, c]
  simp only [omn, e, sum_add_distrib, sum_ite_eq', mem_univ, if_true, om]
theorem contactN_add (i j : Fin n) (u v : Qn n) : contactN i j (u + v) = contactN i j u + contactN i j v := by
  funext k; simp only [contactN, Pi.add_apply]; split_ifs <;> ext <;> simp <;> ring
theorem contactN_ask {i j : Fin n} (h : i ≠ j) (u v : Qn n) : omn (contactN i j u) (contactN i j v) = omn u v := by
  have e : ∀ k, ((contactN i j u k).1 * (contactN i j v k).2 + (contactN i j u k).2 * (contactN i j v k).1) =
      ((u k).1 * (v k).2 + (u k).2 * (v k).1) + ((if k = i then (u i).1 * (v j).2 + (u j).2 * (v i).1 else 0) +
        if k = j then (u i).1 * (v j).2 + (u j).2 * (v i).1 else 0) := by
    intro k; simp only [contactN]
    by_cases a : k = i
    · subst a; simp [h]; ring
    · by_cases c : k = j
      · subst c; simp [a]; ring
      · simp [a, c]
  simp only [omn, e, sum_add_distrib, sum_ite_eq', mem_univ, if_true, self, add_zero]
/-- three contacts exchange two cells -/
theorem three_contacts {i j : Fin n} (h : i ≠ j) (u : Qn n) :
    contactN i j (contactN j i (contactN i j u)) = fun k => u (Equiv.swap i j k) := by
  have r : ∀ a b : K, a + (b + a) = b ∧ a + b + a = b ∧ b + (b + a) = a ∧ b + a + a = b ∧ a + (a + b) = b := by decide
  funext k
  by_cases a : k = i
  · subst a; simp [contactN, h, h.symm, Equiv.swap_apply_left, r]
  · by_cases c : k = j
    · subst c; simp [contactN, h, h.symm, Equiv.swap_apply_right, r]
    · simp [contactN, a, c, Equiv.swap_apply_of_ne_of_ne a c]

variable {b : Qn n → Qn n → K}
/-- the law seen by the cells `i`, `j` alone -/
def pair (b : Qn n → Qn n → K) (i j : Fin n) (u v : Q2) : K := b (emb i j u) (emb i j v)
theorem pair_law (L : Law omn b) {i j : Fin n} (h : i ≠ j) : Law om (pair b i j) :=
  L.pull (emb i j) (emb_add i j) (fun u v a => (emb_ask h u v).trans a) (emb_zero i j)
theorem pair_sym {T : Qn n → Qn n} {S : Q2 → Q2} (s : Sym omn b T) {i j : Fin n} (h : i ≠ j) (e : ∀ u, T (emb i j u) = emb i j (S u)) :
    Sym om (pair b i j) S := by
  have := Same.pull s (emb i j) (emb_add i j) fun u v a => (emb_ask h u v).trans a
  simp only [e] at this; exact this
theorem swap_sym (hc : ∀ i j, i ≠ j → Sym omn b (contactN i j)) {i j : Fin n} (h : i ≠ j) :
    Sym omn b fun u k => u (Equiv.swap i j k) := by
  have s1 := hc i j h
  have s2 := Same.pull (hc j i h.symm) (contactN i j) (contactN_add i j) fun u v a => (contactN_ask h u v).trans a
  have s3 := Same.pull (hc i j h) (fun u => contactN j i (contactN i j u)) (fun u v => by simp only [contactN_add])
    fun u v a => ((contactN_ask h.symm _ _).trans (contactN_ask h u v)).trans a
  have := (s3.trans s2).trans s1
  simp only [three_contacts h] at this; exact this
theorem rev_swap (hc : ∀ i j, i ≠ j → Sym omn b (contactN i j)) (a c : Fin n) {i j : Fin n} (h : i ≠ j) :
    rev (pair b (Equiv.swap a c i) (Equiv.swap a c j)) 0 = rev (pair b i j) 0 := by
  by_cases ac : a = c
  · subst ac; simp
  have := Same.pull (swap_sym hc ac) (emb i j) (emb_add i j) fun u v x => (emb_ask h u v).trans x
  have e : ∀ u, (fun k => emb i j u (Equiv.swap a c k)) = emb (Equiv.swap a c i) (Equiv.swap a c j) u := by
    intro u; funext k; simp only [emb]
    have q : ∀ i, (Equiv.swap a c k = i) = (k = Equiv.swap a c i) := fun i => by
      rw [Equiv.swap_apply_eq_iff]
    simp only [q]
  simp only [e] at this
  exact rev_same this 0

/-- **Any number of cells.** If all turns and all pairing contacts obey the contact rule, then either every pair of cells is
ordinary or every pair is quantum. No mixture. -/
theorem all_pairs_alike (L : Law omn b) (ht : ∀ i, Sym omn b (turnN i)) (hc : ∀ i j, i ≠ j → Sym omn b (contactN i j)) :
    (∀ i j, i ≠ j → Same om (pair b i j) fun _ _ => 0) ∨ (∀ i j, i ≠ j → Same om (pair b i j) quantum) := by
  have cl : ∀ i j, i ≠ j → _ := fun i j h => two_classes (pair_law L h)
    (pair_sym (ht i) h fun u => by
      funext k; by_cases a : k = i <;> simp [turnN, emb, turn1, a])
    (pair_sym (ht j) h fun u => by
      funext k; by_cases a : k = i
      · subst a; simp [turnN, emb, turn2, h]
      · by_cases c : k = j
        · subst c; simp [turnN, emb, turn2, h.symm]
        · simp [turnN, emb, a, c])
    (pair_sym (hc i j h) h fun u => by
      funext k; by_cases a : k = i
      · subst a; simp [contactN, emb, contact, h.symm]
      · by_cases c : k = j
        · subst c; simp [contactN, emb, contact, a]
        · simp [contactN, emb, a, c])
  have const : ∀ i j k l : Fin n, i ≠ j → k ≠ l → rev (pair b k l) 0 = rev (pair b i j) 0 := by
    intro i j k l h g
    have s1 := rev_swap hc i k h
    rw [Equiv.swap_apply_left] at s1
    have ne : k ≠ Equiv.swap i k j := by
      intro e; have := congrArg (Equiv.swap i k) e; simp at this; exact h this
    have s2 := rev_swap hc (Equiv.swap i k j) l ne
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne ne g] at s2
    exact s2.trans s1
  by_cases q : ∃ i j, i ≠ j ∧ rev (pair b i j) 0 = 1
  · obtain ⟨i, j, h, e⟩ := q
    refine Or.inr fun k l g => ?_
    rcases cl k l g with x | x
    · rw [const i j k l h g, e] at x; exact absurd x.1 (by decide)
    · exact x.2
  · refine Or.inl fun k l g => ?_
    rcases cl k l g with x | x
    · exact x.2
    · exact absurd ⟨k, l, g, x.1⟩ q
end

end Two
#print axioms Two.table_complete
#print axioms Two.one_sign
#print axioms Two.two_classes
#print axioms Two.both_occur
#print axioms Two.definite_iff_no_reversal
#print axioms Two.control_third
#print axioms Two.all_pairs_alike
