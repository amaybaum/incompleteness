import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Pi
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-! # Law KICK repairs for as long as fresh tokens last, and answers late questions exactly

Section 1 is, word for word, section 1 of Kick.lean. All fields `K`. -/
namespace Cycle
open Finset

/-! ## 1. The law -/
section Law
variable {K J T : Type*} [Field K] [DecidableEq J] [DecidableEq T]

/-- What is there: pairs `(x, p)` in the slots `J` (record cells and probes, one kind only) and the one
digit in every token of `T`. -/
abbrev Now (K J T : Type*) := (J → K × K) × (T → K)

/-- gate on two pairs: `x_a += α x_b + β p_b`, `x_b += β p_a`, `p_b -= α p_a` -/
def gate (a b : J) (α β : K) (z : J → K × K) : J → K × K := fun j =>
  ((z j).1 + (if j = a then α * (z b).1 + β * (z b).2 else 0) + (if j = b then β * (z a).2 else 0),
   (z j).2 - if j = b then α * (z a).2 else 0)

/-- turn of one pair: `x -> p`, `p -> -x` -/
def turn (a : J) (z : J → K × K) : J → K × K := fun j => if j = a then ((z j).2, -(z j).1) else z j

/-- shift of one pair by given amounts -/
def shift (a : J) (c : K × K) (z : J → K × K) : J → K × K := fun j => if j = a then z j + c else z j

/-- the exchange in a showing: `p` of the pair and the token's digit change places; `x` stays -/
def swapIn (i : J) (k : T) (z : Now K J T) : Now K J T :=
  (fun j => if j = i then ((z.1 j).1, z.2 k) else z.1 j, fun l => if l = k then (z.1 i).2 else z.2 l)

/-- A plan of the insiders: what happens next may depend in any way on all digits shown before.
Nothing is asked of the plan; it may also try to use a token twice. -/
inductive Plan (K J T : Type*)
  | stop
  | gate (a b : J) (ne : a ≠ b) (α β : K) (next : Plan K J T)
  | turn (a : J) (next : Plan K J T)
  | shift (a : J) (c : K × K) (next : Plan K J T)
  | shows (i : J) (k : T) (next : K → Plan K J T)

/-- **The history of facts.** `used`: the tokens with count not 0. A showing with a fresh token makes
`x` a fact and exchanges `p` with the token's digit; a used token does nothing, for ever. -/
def run : Plan K J T → Finset T → Now K J T → List K
  | .stop, _, _ => []
  | .gate a b _ α β next, used, z => run next used (gate a b α β z.1, z.2)
  | .turn a next, used, z => run next used (turn a z.1, z.2)
  | .shift a c next, used, z => run next used (shift a c z.1, z.2)
  | .shows i k next, used, z =>
    if k ∈ used then run (next 0) used z
    else (z.1 i).1 :: run (next (z.1 i).1) (insert k used) (swapIn i k z)

end Law

variable {K : Type*} [Field K]

/-! ## 6. The code: five cells, for every field -/

/-- digit `k` of the four combined digits adds `al k j * x_j + be k j * p_j` over the cells `j` -/
def al : Fin 4 → Fin 5 → K :=
  ![![0, -1, 1, 0, 0], ![0, 0, -1, 1, 0], ![0, 0, 0, -1, 1], ![1, 0, 0, 0, -1]]
def be : Fin 4 → Fin 5 → K :=
  ![![1, 0, 0, -1, 0], ![0, 1, 0, 0, -1], ![-1, 0, 1, 0, 0], ![0, -1, 0, 1, 0]]

abbrev Block (K : Type*) := Fin 5 → K × K

/-- the four combined digits, and the protected pair `X = Σ x_j`, `P = Σ p_j` -/
def S (k : Fin 4) (c : Block K) : K := ∑ j, (al k j * (c j).1 + be k j * (c j).2)
def X (c : Block K) : K := ∑ j, (c j).1
def P (c : Block K) : K := ∑ j, (c j).2

/-- what a gate pass of kind `k` with a probe `(0, p)` does to the cells -/
def kick (k : Fin 4) (p : K) (c : Block K) : Block K := fun j =>
  ((c j).1 + be k j * p, (c j).2 - al k j * p)

/-- one cell shifted -/
def hit (i : Fin 5) (e : K × K) (c : Block K) : Block K := fun j => if j = i then c j + e else c j

/-- the four combined digits of a single shift `e` of cell `i` -/
def syn (i : Fin 5) (e : K × K) : Fin 4 → K := fun k => al k i * e.1 + be k i * e.2

/-- **The combined digits pair to zero with each other and with `X`, `P`; `X` and `P` pair to 5.** -/
theorem code_pairs :
    (∀ k l, ∑ j, ((al k j : K) * be l j - be k j * al l j) = 0) ∧
    (∀ k, ∑ j, (al k j : K) = 0) ∧ (∀ k, ∑ j, (be k j : K) = 0) ∧
    ∑ j : Fin 5, ((1 : K) * 1 - 0 * 0) = 5 := by
  refine ⟨fun k l => ?_, fun k => ?_, fun k => ?_, by simp⟩
  · fin_cases k <;> fin_cases l <;> simp [Fin.sum_univ_five, al, be]
  · fin_cases k <;> simp [Fin.sum_univ_five, al]
  · fin_cases k <;> simp [Fin.sum_univ_five, be]

/-- Different single shifts have different combined digits. Kept as a condition on the field `K`;
`names_all` proves it for every field. -/
def Names (K : Type*) [Field K] : Prop := ∀ (i i' : Fin 5) (e e' : K × K), syn i e = syn i' e' →
    e = e' ∧ (e = 0 ∨ i = i')

theorem s00 (e : K × K) : syn 0 e 0 = (0 : K) * e.1 + (1 : K) * e.2 := rfl
theorem s01 (e : K × K) : syn 0 e 1 = (0 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s02 (e : K × K) : syn 0 e 2 = (0 : K) * e.1 + (-1 : K) * e.2 := rfl
theorem s03 (e : K × K) : syn 0 e 3 = (1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s10 (e : K × K) : syn 1 e 0 = (-1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s11 (e : K × K) : syn 1 e 1 = (0 : K) * e.1 + (1 : K) * e.2 := rfl
theorem s12 (e : K × K) : syn 1 e 2 = (0 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s13 (e : K × K) : syn 1 e 3 = (0 : K) * e.1 + (-1 : K) * e.2 := rfl
theorem s20 (e : K × K) : syn 2 e 0 = (1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s21 (e : K × K) : syn 2 e 1 = (-1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s22 (e : K × K) : syn 2 e 2 = (0 : K) * e.1 + (1 : K) * e.2 := rfl
theorem s23 (e : K × K) : syn 2 e 3 = (0 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s30 (e : K × K) : syn 3 e 0 = (0 : K) * e.1 + (-1 : K) * e.2 := rfl
theorem s31 (e : K × K) : syn 3 e 1 = (1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s32 (e : K × K) : syn 3 e 2 = (-1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s33 (e : K × K) : syn 3 e 3 = (0 : K) * e.1 + (1 : K) * e.2 := rfl
theorem s40 (e : K × K) : syn 4 e 0 = (0 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s41 (e : K × K) : syn 4 e 1 = (0 : K) * e.1 + (-1 : K) * e.2 := rfl
theorem s42 (e : K × K) : syn 4 e 2 = (1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem s43 (e : K × K) : syn 4 e 3 = (-1 : K) * e.1 + (0 : K) * e.2 := rfl
theorem names_all : Names K := by
  intro i i' e e' h
  have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2; have h3 := congrFun h 3
  clear h
  match i, i' with
  | 0, 0 =>
    rw [s00, s00] at h0; rw [s01, s01] at h1; rw [s02, s02] at h2; rw [s03, s03] at h3
    exact ⟨Prod.ext (by linear_combination (1 : K) * h3) (by linear_combination (-1 : K) * h2), Or.inr rfl⟩
  | 0, 1 =>
    rw [s00, s10] at h0; rw [s01, s11] at h1; rw [s02, s12] at h2; rw [s03, s13] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h2
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h1
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 0, 2 =>
    rw [s00, s20] at h0; rw [s01, s21] at h1; rw [s02, s22] at h2; rw [s03, s23] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h1
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 0, 3 =>
    rw [s00, s30] at h0; rw [s01, s31] at h1; rw [s02, s32] at h2; rw [s03, s33] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h1
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 0, 4 =>
    rw [s00, s40] at h0; rw [s01, s41] at h1; rw [s02, s42] at h2; rw [s03, s43] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h2 + (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h0
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h2
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h1
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 1, 0 =>
    rw [s10, s00] at h0; rw [s11, s01] at h1; rw [s12, s02] at h2; rw [s13, s03] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h2
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h1
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 1, 1 =>
    rw [s10, s10] at h0; rw [s11, s11] at h1; rw [s12, s12] at h2; rw [s13, s13] at h3
    exact ⟨Prod.ext (by linear_combination (-1 : K) * h0) (by linear_combination (-1 : K) * h3), Or.inr rfl⟩
  | 1, 2 =>
    rw [s10, s20] at h0; rw [s11, s21] at h1; rw [s12, s22] at h2; rw [s13, s23] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 1, 3 =>
    rw [s10, s30] at h0; rw [s11, s31] at h1; rw [s12, s32] at h2; rw [s13, s33] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h2
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 1, 4 =>
    rw [s10, s40] at h0; rw [s11, s41] at h1; rw [s12, s42] at h2; rw [s13, s43] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h2 + (-1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h2
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 2, 0 =>
    rw [s20, s00] at h0; rw [s21, s01] at h1; rw [s22, s02] at h2; rw [s23, s03] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h1
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 2, 1 =>
    rw [s20, s10] at h0; rw [s21, s11] at h1; rw [s22, s12] at h2; rw [s23, s13] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 2, 2 =>
    rw [s20, s20] at h0; rw [s21, s21] at h1; rw [s22, s22] at h2; rw [s23, s23] at h3
    exact ⟨Prod.ext (by linear_combination (-1 : K) * h1) (by linear_combination (1 : K) * h2), Or.inr rfl⟩
  | 2, 3 =>
    rw [s20, s30] at h0; rw [s21, s31] at h1; rw [s22, s32] at h2; rw [s23, s33] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 2, 4 =>
    rw [s20, s40] at h0; rw [s21, s41] at h1; rw [s22, s42] at h2; rw [s23, s43] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h2 + (1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 3, 0 =>
    rw [s30, s00] at h0; rw [s31, s01] at h1; rw [s32, s02] at h2; rw [s33, s03] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h1
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 3, 1 =>
    rw [s30, s10] at h0; rw [s31, s11] at h1; rw [s32, s12] at h2; rw [s33, s13] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h2
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h2
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 3, 2 =>
    rw [s30, s20] at h0; rw [s31, s21] at h1; rw [s32, s22] at h2; rw [s33, s23] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 3, 3 =>
    rw [s30, s30] at h0; rw [s31, s31] at h1; rw [s32, s32] at h2; rw [s33, s33] at h3
    exact ⟨Prod.ext (by linear_combination (-1 : K) * h2) (by linear_combination (1 : K) * h3), Or.inr rfl⟩
  | 3, 4 =>
    rw [s30, s40] at h0; rw [s31, s41] at h1; rw [s32, s42] at h2; rw [s33, s43] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h2 + (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h0
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h1 + (1 : K) * h2 + (1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 4, 0 =>
    rw [s40, s00] at h0; rw [s41, s01] at h1; rw [s42, s02] at h2; rw [s43, s03] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h2
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h1
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h2 + (-1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h0
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 4, 1 =>
    rw [s40, s10] at h0; rw [s41, s11] at h1; rw [s42, s12] at h2; rw [s43, s13] at h3
    have a1 : e.1 = 0 := by linear_combination (1 : K) * h2
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h2 + (1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 4, 2 =>
    rw [s40, s20] at h0; rw [s41, s21] at h1; rw [s42, s22] at h2; rw [s43, s23] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1
    have a3 : e'.1 = 0 := by linear_combination (-1 : K) * h0
    have a4 : e'.2 = 0 := by linear_combination (-1 : K) * h2 + (-1 : K) * h3
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 4, 3 =>
    rw [s40, s30] at h0; rw [s41, s31] at h1; rw [s42, s32] at h2; rw [s43, s33] at h3
    have a1 : e.1 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h3
    have a2 : e.2 = 0 := by linear_combination (-1 : K) * h0 + (-1 : K) * h1 + (-1 : K) * h2 + (-1 : K) * h3
    have a3 : e'.1 = 0 := by linear_combination (1 : K) * h0 + (1 : K) * h2 + (1 : K) * h3
    have a4 : e'.2 = 0 := by linear_combination (1 : K) * h0
    exact ⟨Prod.ext (a1.trans a3.symm) (a2.trans a4.symm), Or.inl (Prod.ext a1 a2)⟩
  | 4, 4 =>
    rw [s40, s40] at h0; rw [s41, s41] at h1; rw [s42, s42] at h2; rw [s43, s43] at h3
    exact ⟨Prod.ext (by linear_combination (-1 : K) * h3) (by linear_combination (-1 : K) * h1), Or.inr rfl⟩

theorem kick_keeps (k : Fin 4) (p : K) (c : Block K) :
    (∀ l, S l (kick k p c) = S l c) ∧ X (kick k p c) = X c ∧ P (kick k p c) = P c := by
  have e := code_pairs (K := K)
  refine ⟨fun l => ?_, ?_, ?_⟩
  · have : S l (kick k p c) = S l c + (∑ j, ((al l j : K) * be k j - be l j * al k j)) * p := by
      rw [S, S, Finset.sum_mul, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by simp only [kick]; ring
    rw [this, e.1, zero_mul, add_zero]
  · have : X (kick k p c) = X c + (∑ j, (be k j : K)) * p := by
      rw [X, X, Finset.sum_mul, ← Finset.sum_add_distrib]; rfl
    rw [this, e.2.2.1, zero_mul, add_zero]
  · have : P (kick k p c) = P c - (∑ j, (al k j : K)) * p := by
      rw [P, P, Finset.sum_mul, ← Finset.sum_sub_distrib]; rfl
    rw [this, e.2.1, zero_mul, sub_zero]

theorem hit_changes (i : Fin 5) (e : K × K) (c : Block K) :
    (∀ k, S k (hit i e c) = S k c + syn i e k) ∧ X (hit i e c) = X c + e.1 ∧ P (hit i e c) = P c + e.2 := by
  refine ⟨fun k => ?_, ?_, ?_⟩
  · have : ∀ j, (al k j * (hit i e c j).1 + be k j * (hit i e c j).2 : K)
        = (al k j * (c j).1 + be k j * (c j).2) + if j = i then syn i e k else 0 := by
      intro j; by_cases h : j = i
      · subst h; simp [hit, syn]; ring
      · simp [hit, h]
    simp only [S, this, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  · have : ∀ j, (hit i e c j).1 = (c j).1 + if j = i then e.1 else 0 := by
      intro j; by_cases h : j = i <;> simp [hit, h]
    simp only [X, this, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  · have : ∀ j, (hit i e c j).2 = (c j).2 + if j = i then e.2 else 0 := by
      intro j; by_cases h : j = i <;> simp [hit, h]
    simp only [P, this, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]

open Classical in
/-- the look-up: which single shift the four facts stand for (nothing, if none) -/
noncomputable def look (f : Fin 4 → K) : Fin 5 × (K × K) :=
  if h : ∃ w : Fin 5 × (K × K), syn w.1 w.2 = f then h.choose else (0, 0)

theorem look_syn (hN : Names K) (i : Fin 5) (e : K × K) : (look (syn i e)).2 = e ∧
    syn (look (syn i e)).1 (look (syn i e)).2 = syn i e := by
  have h : ∃ w : Fin 5 × (K × K), syn w.1 w.2 = syn i e := ⟨(i, e), rfl⟩
  have := h.choose_spec
  simp only [look, dif_pos h]
  exact ⟨(hN _ _ _ _ this).1, this⟩

/-! ## 7. The cycle, with the contacts of section 1 only -/
section Repair
variable {J T : Type*} [DecidableEq J] [DecidableEq T]

/-- the places: five slots for the cells, one for the probe -/
structure Seats (J : Type*) where
  cell : Fin 5 → J
  probe : J
  inj : Function.Injective cell
  ne : ∀ i, cell i ≠ probe

variable (A : Seats J)

/-- one pass: five gates between probe and cells, showing the probe, setting its `x` back by the fact -/
def pass (k : Fin 4) (t : T) (next : K → Plan K J T) : Plan K J T :=
  .gate A.probe (A.cell 0) (A.ne 0).symm (al k 0) (be k 0) <|
  .gate A.probe (A.cell 1) (A.ne 1).symm (al k 1) (be k 1) <|
  .gate A.probe (A.cell 2) (A.ne 2).symm (al k 2) (be k 2) <|
  .gate A.probe (A.cell 3) (A.ne 3).symm (al k 3) (be k 3) <|
  .gate A.probe (A.cell 4) (A.ne 4).symm (al k 4) (be k 4) <|
  .shows A.probe t fun f => .shift A.probe (-f, 0) (next f)

/-- one cycle: four passes with four tokens, look-up, take-out -/
noncomputable def cycle (t : Fin 4 → T) (next : Plan K J T) : Plan K J T :=
  pass A 0 (t 0) fun f0 => pass A 1 (t 1) fun f1 => pass A 2 (t 2) fun f2 => pass A 3 (t 3) fun f3 =>
    .shift (A.cell (look ![f0, f1, f2, f3]).1) (-(look ![f0, f1, f2, f3]).2) next

def block (z : Now K J T) : Block K := fun j => z.1 (A.cell j)

theorem run_pass (k : Fin 4) (t : T) (next : K → Plan K J T) (used : Finset T) (ht : t ∉ used)
    (z : Now K J T) (hz : (z.1 A.probe).1 = 0) :
    ∃ z' : Now K J T, run (pass A k t next) used z
        = S k (block A z) :: run (next (S k (block A z))) (insert t used) z' ∧
      (z'.1 A.probe).1 = 0 ∧ block A z' = kick k (z.1 A.probe).2 (block A z) := by
  have n1 := A.ne; have n2 := fun i => (A.ne i).symm
  have n3 : ∀ i j, A.cell i = A.cell j ↔ i = j := fun i j => A.inj.eq_iff
  let y : J → K × K := gate A.probe (A.cell 4) (al k 4) (be k 4) <|
    gate A.probe (A.cell 3) (al k 3) (be k 3) <| gate A.probe (A.cell 2) (al k 2) (be k 2) <|
    gate A.probe (A.cell 1) (al k 1) (be k 1) <| gate A.probe (A.cell 0) (al k 0) (be k 0) z.1
  have yp : (y A.probe).1 = S k (block A z) := by
    simp [y, gate, n1, n2, n3, hz, S, Fin.sum_univ_five, block]
  have yc : ∀ j, y (A.cell j) = kick k (z.1 A.probe).2 (block A z) j := by
    intro j
    fin_cases j <;> simp [y, gate, n1, n2, n3, kick, block]
  refine ⟨(shift A.probe (-(S k (block A z)), 0) (swapIn A.probe t (y, z.2)).1,
    (swapIn A.probe t (y, z.2)).2), ?_, ?_, funext fun j => ?_⟩
  · simp only [pass, run, if_neg ht]
    change (y A.probe).1 :: _ = _
    rw [yp]
  · simp [shift, swapIn, yp]
  · simp only [block, shift, swapIn, if_neg (n1 j)]; exact yc j

/-- a good block with the protected values `x`, `p`; the probe is clean -/
def Good (x p : K) (z : Now K J T) : Prop :=
  (z.1 A.probe).1 = 0 ∧ (∀ k, S k (block A z) = 0) ∧ X (block A z) = x ∧ P (block A z) = p

theorem block_shift (i : Fin 5) (e : K × K) (z : Now K J T) :
    block A (shift (A.cell i) e z.1, z.2) = hit i e (block A z) ∧
      (shift (A.cell i) e z.1 A.probe) = z.1 A.probe := by
  refine ⟨funext fun j => ?_, by simp [shift, (A.ne i).symm]⟩
  by_cases h : j = i <;> simp [block, shift, hit, h, A.inj.eq_iff]

/-- **One cycle repairs any one shift of any one cell**, whatever the content, the probe's partner digit
and the token digits. Exactly the shift becomes a fact. -/
theorem cycle_repairs (hN : Names K) (x p : K) (i : Fin 5) (e : K × K) (t : Fin 4 → T) (ht : Function.Injective t)
    (used : Finset T) (hu : ∀ k, t k ∉ used) (next : Plan K J T) (z : Now K J T) (hz : Good A x p z) :
    ∃ z' : Now K J T, run (.shift (A.cell i) e (cycle A t next)) used z
        = List.ofFn (syn i e) ++ run next (used ∪ Finset.univ.image t) z' ∧ Good A x p z' := by
  obtain ⟨g1, g2, g3, g4⟩ := hz
  obtain ⟨b0, q0⟩ := block_shift A i e z
  set z0 : Now K J T := (shift (A.cell i) e z.1, z.2) with hz0
  obtain ⟨h1, h2, h3⟩ := hit_changes i e (block A z)
  have s0 : ∀ k, S k (block A z0) = syn i e k := fun k => by rw [b0, h1, g2, zero_add]
  have x0 : X (block A z0) = x + e.1 := by rw [b0, h2, g3]
  have p0 : P (block A z0) = p + e.2 := by rw [b0, h3, g4]
  have t10 : t 1 ≠ t 0 := fun h => absurd (ht h) (by decide)
  have t20 : t 2 ≠ t 0 := fun h => absurd (ht h) (by decide)
  have t21 : t 2 ≠ t 1 := fun h => absurd (ht h) (by decide)
  have t30 : t 3 ≠ t 0 := fun h => absurd (ht h) (by decide)
  have t31 : t 3 ≠ t 1 := fun h => absurd (ht h) (by decide)
  have t32 : t 3 ≠ t 2 := fun h => absurd (ht h) (by decide)
  have stp : ∀ (k : Fin 4) (l : T) (nx : K → Plan K J T) (us : Finset T) (z : Now K J T), l ∉ us →
      (z.1 A.probe).1 = 0 → (∀ k, S k (block A z) = syn i e k) → X (block A z) = x + e.1 →
      P (block A z) = p + e.2 → ∃ z' : Now K J T, run (pass A k l nx) us z
        = syn i e k :: run (nx (syn i e k)) (insert l us) z' ∧ (z'.1 A.probe).1 = 0 ∧
        (∀ k, S k (block A z') = syn i e k) ∧ X (block A z') = x + e.1 ∧ P (block A z') = p + e.2 := by
    intro k l nx us z a1 a2 a3 a4 a5
    obtain ⟨z', r, c1, c2⟩ := run_pass A k l nx us a1 z a2
    obtain ⟨k1, k2, k3⟩ := kick_keeps k (z.1 A.probe).2 (block A z)
    rw [a3] at r
    exact ⟨z', r, c1, fun k' => by rw [c2, k1, a3], by rw [c2, k2, a4], by rw [c2, k3, a5]⟩
  obtain ⟨z1, r1, a1, a2, a3, a4⟩ := stp 0 (t 0) (fun f0 => pass A 1 (t 1) fun f1 => pass A 2 (t 2) fun f2 =>
    pass A 3 (t 3) fun f3 => .shift (A.cell (look ![f0, f1, f2, f3]).1) (-(look ![f0, f1, f2, f3]).2) next)
    used z0 (hu 0) ((congrArg Prod.fst q0).trans g1) s0 x0 p0
  obtain ⟨z2, r2, b1, b2, b3, b4⟩ := stp 1 (t 1) (fun f1 => pass A 2 (t 2) fun f2 =>
    pass A 3 (t 3) fun f3 => .shift (A.cell (look ![syn i e 0, f1, f2, f3]).1)
      (-(look ![syn i e 0, f1, f2, f3]).2) next) (insert (t 0) used) z1 (by simp [t10, hu 1]) a1 a2 a3 a4
  obtain ⟨z3, r3, c1, c2, c3, c4⟩ := stp 2 (t 2) (fun f2 =>
    pass A 3 (t 3) fun f3 => .shift (A.cell (look ![syn i e 0, syn i e 1, f2, f3]).1)
      (-(look ![syn i e 0, syn i e 1, f2, f3]).2) next) (insert (t 1) (insert (t 0) used)) z2
      (by simp [t20, t21, hu 2]) b1 b2 b3 b4
  obtain ⟨z4, r4, d1, d2, d3, d4⟩ := stp 3 (t 3) (fun f3 =>
    .shift (A.cell (look ![syn i e 0, syn i e 1, syn i e 2, f3]).1)
      (-(look ![syn i e 0, syn i e 1, syn i e 2, f3]).2) next)
      (insert (t 2) (insert (t 1) (insert (t 0) used))) z3 (by simp [t30, t31, t32, hu 3]) c1 c2 c3 c4
  have fs : ![syn i e 0, syn i e 1, syn i e 2, syn i e 3] = syn i e := by
    funext k; fin_cases k <;> rfl
  have us : insert (t 3) (insert (t 2) (insert (t 1) (insert (t 0) used))) = used ∪ Finset.univ.image t := by
    ext l; simp [Fin.exists_fin_succ, eq_comm]; tauto
  rw [us, fs] at r4
  obtain ⟨l1, l2⟩ := look_syn hN i e
  obtain ⟨w, hw⟩ : ∃ w, w = look (syn i e) := ⟨_, rfl⟩
  rw [← hw] at r4 l1 l2
  obtain ⟨m1, m2⟩ := block_shift A w.1 (-w.2) z4
  obtain ⟨n1, n2, n3⟩ := hit_changes w.1 (-w.2) (block A z4)
  refine ⟨(shift (A.cell w.1) (-w.2) z4.1, z4.2), ?_, ?_, fun k => ?_, ?_, ?_⟩
  · change run (cycle A t next) used z0 = _
    rw [cycle, r1, r2, r3, r4]
    first | rfl | simp [run, List.ofFn_succ]
  · exact (congrArg Prod.fst m2).trans d1
  · have l3 := congrFun l2 k
    rw [m1, n1, d2]
    simp only [syn, Prod.fst_neg, Prod.snd_neg] at l3 ⊢
    linear_combination (-1 : K) * l3
  · rw [m1, n2, d3, l1]; simp
  · rw [m1, n3, d4, l1]; simp

/-- many cycles, each after one arbitrary shift; cycle `m` uses the tokens `t m` -/
noncomputable def cycles (t : ℕ → Fin 4 → T) : List (Fin 5 × (K × K)) → ℕ → Plan K J T → Plan K J T
  | [], _, next => next
  | w :: l, m, next => .shift (A.cell w.1) w.2 (cycle A (t m) (cycles t l (m + 1) next))

/-- **Any number of cycles**, as long as there are fresh tokens. -/
theorem cycles_repair (hN : Names K) (x p : K) (t : ℕ → Fin 4 → T) (next : Plan K J T) (l : List (Fin 5 × (K × K))) :
    ∀ (m : ℕ) (used : Finset T) (z : Now K J T),
      (∀ a b k k', m ≤ a → a < m + l.length → m ≤ b → b < m + l.length → t a k = t b k' → a = b ∧ k = k') →
      (∀ a k, m ≤ a → a < m + l.length → t a k ∉ used) → Good A x p z →
      ∃ (z' : Now K J T) (used' : Finset T), run (cycles A t l m next) used z
        = (l.flatMap fun w => List.ofFn (syn w.1 w.2)) ++ run next used' z' ∧ Good A x p z' ∧
        ∀ s ∈ used', s ∈ used ∨ ∃ a k, m ≤ a ∧ a < m + l.length ∧ t a k = s := by
  induction l with
  | nil => intro m used z _ _ g; exact ⟨z, used, rfl, g, fun s h => Or.inl h⟩
  | cons w l ih =>
    intro m used z inj hu g
    simp only [List.length_cons] at inj hu
    obtain ⟨z1, r1, g1⟩ := cycle_repairs A hN x p w.1 w.2 (t m)
      (fun k k' h => (inj m m k k' le_rfl (by omega) le_rfl (by omega) h).2) used
      (fun k => hu m k le_rfl (by omega)) (cycles A t l (m + 1) next) z g
    obtain ⟨z2, u2, r2, g2, h2⟩ := ih (m + 1) (used ∪ Finset.univ.image (t m)) z1
      (fun a b k k' h1 h2 h3 h4 => inj a b k k' (by omega) (by omega) (by omega) (by omega))
      (fun a k h1 h2 h => by
        simp only [Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at h
        rcases h with h | ⟨k', h⟩
        · exact hu a k (by omega) (by omega) h
        · have := (inj m a k' k le_rfl (by omega) (by omega) (by omega) h).1; omega) g1
    refine ⟨z2, u2, ?_, g2, fun s h => ?_⟩
    · rw [cycles, r1, r2, List.flatMap_cons, List.append_assoc]
    · rcases h2 s h with h | ⟨a, k, a1, a2, a3⟩
      · simp only [Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at h
        rcases h with h | ⟨k, h⟩
        · exact Or.inl h
        · exact Or.inr ⟨m, k, le_rfl, by simp, h⟩
      · exact Or.inr ⟨a, k, by omega, by simp only [List.length_cons]; omega, a3⟩

/-- the question: `none` asks for `P`, `some s` for `X - 2 s P` (mod 3 that is `X + s P`) -/
abbrev Question (K : Type*) := Option K

def aimed : Question K → K × K → K
  | none, v => v.2
  | some s, v => v.1 - 2 * s * v.2

def aimAt (Q : Question K) (a : J) (z : J → K × K) : J → K × K := fun l =>
  if l = a then (aimed Q (z l), if Q = none then -(z l).1 else (z l).2) else z l

/-- turning one cell towards the question: one turn, or four gates with the probe, which is as before
afterwards -/
def aim (Q : Question K) (j : Fin 5) (next : Plan K J T) : Plan K J T :=
  match Q with
  | none => .turn (A.cell j) next
  | some s => .gate (A.cell j) A.probe (A.ne j) s 0 <| .gate (A.cell j) A.probe (A.ne j) 0 1 <|
      .gate (A.cell j) A.probe (A.ne j) (-s) 0 <| .gate (A.cell j) A.probe (A.ne j) 0 (-1) next

theorem run_aim (Q : Question K) (j : Fin 5) (next : Plan K J T) (used : Finset T) (z : Now K J T) :
    run (aim A Q j next) used z = run next used (aimAt Q (A.cell j) z.1, z.2) := by
  cases Q with
  | none => rfl
  | some s =>
    have n := A.ne j; have n' := n.symm
    have e : gate (A.cell j) A.probe 0 (-1) (gate (A.cell j) A.probe (-s) 0
        (gate (A.cell j) A.probe 0 1 (gate (A.cell j) A.probe s 0 z.1))) = aimAt (some s) (A.cell j) z.1 := by
      funext l
      by_cases la : l = A.cell j
      · subst la
        refine Prod.ext ?_ ?_ <;> simp [gate, aimAt, aimed, n, n'] <;> ring
      · by_cases lb : l = A.probe
        · subst lb
          refine Prod.ext ?_ ?_ <;> simp [gate, aimAt, n, n'] <;> ring
        · simp [gate, aimAt, la, lb]
    simp only [aim, run, e]

/-- the late question: every cell is turned and shown, with five fresh tokens -/
def ask (Q : Question K) (t : Fin 5 → T) : Plan K J T :=
  aim A Q 0 <| .shows (A.cell 0) (t 0) fun _ => aim A Q 1 <| .shows (A.cell 1) (t 1) fun _ =>
  aim A Q 2 <| .shows (A.cell 2) (t 2) fun _ => aim A Q 3 <| .shows (A.cell 3) (t 3) fun _ =>
  aim A Q 4 <| .shows (A.cell 4) (t 4) fun _ => .stop

theorem run_ask (Q : Question K) (t : Fin 5 → T) (ht : Function.Injective t) (used : Finset T)
    (hu : ∀ k, t k ∉ used) (z : Now K J T) :
    run (ask A Q t) used z = List.ofFn fun j => aimed Q (block A z j) := by
  have n3 : ∀ i j, A.cell i = A.cell j ↔ i = j := fun i j => A.inj.eq_iff
  have t3 : ∀ i j, t i = t j ↔ i = j := fun i j => ht.eq_iff
  simp [ask, run_aim, run, hu, t3, n3, aimAt, swapIn, block, List.ofFn_succ]

theorem ask_sum (Q : Question K) (z : Now K J T) (x p : K) (h : Good A x p z) :
    (List.ofFn fun j => aimed Q (block A z j)).sum = aimed Q (x, p) := by
  obtain ⟨-, -, h3, h4⟩ := h
  rw [List.sum_ofFn, ← h3, ← h4]
  cases Q with
  | none => rfl
  | some s => simp only [aimed, X, P, Finset.sum_sub_distrib, Finset.mul_sum]

/-- **Many cycles, then a late question.** `l`: any list of single shifts, one before each cycle; `Q`:
any of the directions. The facts are the values that name the shifts, and then five digits whose sum is
exactly the digit asked, `P` or `X - 2 s P`, of the block as it was at the start. -/
theorem repairs_and_answers (hN : Names K) (x p : K) (t : ℕ → Fin 4 → T) (u : Fin 5 → T) (l : List (Fin 5 × (K × K)))
    (Q : Question K) (z : Now K J T) (hz : Good A x p z)
    (inj : ∀ a b k k', a < l.length → b < l.length → t a k = t b k' → a = b ∧ k = k')
    (hu : Function.Injective u) (htu : ∀ a k j, a < l.length → t a k ≠ u j) :
    ∃ v : List K, run (cycles A t l 0 (ask A Q u)) ∅ z
        = (l.flatMap fun w => List.ofFn (syn w.1 w.2)) ++ v ∧ v.length = 5 ∧ v.sum = aimed Q (x, p) := by
  obtain ⟨z', us, r, g, h⟩ := cycles_repair A hN x p t (ask A Q u) l 0 ∅ z
    (fun a b k k' _ h2 _ h4 => inj a b k k' (by omega) (by omega)) (by simp) hz
  refine ⟨_, r, ?_, ?_⟩
  · rw [run_ask A Q u hu]
    · simp
    · intro k hk
      rcases h _ hk with h | ⟨a, k', -, h2, h3⟩
      · simp at h
      · exact htu a k' k (by omega) h3
  · rw [run_ask A Q u hu]
    · exact ask_sum A Q z' x p g
    · intro k hk
      rcases h _ hk with h | ⟨a, k', -, h2, h3⟩
      · simp at h
      · exact htu a k' k (by omega) h3

end Repair

end Cycle

#print axioms Cycle.names_all
#print axioms Cycle.code_pairs
#print axioms Cycle.cycle_repairs
#print axioms Cycle.cycles_repair
#print axioms Cycle.repairs_and_answers
