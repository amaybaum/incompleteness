import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
/-! THE UNCOPIED TEST AND RECOMBINATION, FROM THE MATRICES.  Written by F1.
Numbers: any field K of characteristic 0 with an element s, s*s = 3 (the real numbers with s = √3; the complex numbers).
Carriers: ((body A, device B), further body D).  This file USES the quantum rules: states are matrices, averages are traces. -/
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Bridge
open Matrix Kronecker
variable {K : Type} [Field K] [CharZero K]
abbrev M (K : Type) := Matrix (Fin 2) (Fin 2) K
abbrev MM (K : Type) := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K
/-- "yes" along 0°, 60°, 120°: the squares of the waves (1,0), (s/2,1/2), (1/2,s/2). -/
def P0 : M K := !![1, 0; 0, 0]
def P60 (s : K) : M K := !![3/4, s/4; s/4, 1/4]
def P120 (s : K) : M K := !![1/4, s/4; s/4, 3/4]
/-- "no" along 60°. -/
def N60 (s : K) : M K := !![1/4, -(s/4); -(s/4), 3/4]
def X : M K := !![0, 1; 1, 0]
def Z : M K := !![1, 0; 0, -1]
/-- answers +1 (yes) and -1 (no) -/
def Q0 : M K := !![1, 0; 0, -1]
def Q120 (s : K) : M K := !![-(1/2), s/2; s/2, 1/2]
theorem Q0_eq : (Q0 : M K) = P0 + P0 - 1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q0, P0]
theorem Q120_eq (s : K) : Q120 s = P120 s + P120 s - 1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q120, P120] <;> ring
theorem N60_eq (s : K) : N60 s = 1 - P60 s := by ext i j; fin_cases i <;> fin_cases j <;> simp [N60, P60] <;> ring
/-- The contact of a body with a device along 60°: yes: nothing; no: the pointer flips. -/
def C (s : K) : MM K := P60 s ⊗ₖ 1 + N60 s ⊗ₖ X
/-- Body A yes along 0°, device blank; then the contact. -/
def after (s : K) : MM K := C s * (P0 ⊗ₖ P0) * C s
/-- Loss of coherence between the two pointer alternatives. -/
def deph (v : K) (r : MM K) : MM K := ((1+v)/2) • r + ((1-v)/2) • (((1 : M K) ⊗ₖ Z) * r * ((1 : M K) ⊗ₖ Z))
/-- The used device meets a further body D along 60°. -/
def D (s : K) : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) K :=
  (1 : MM K) ⊗ₖ P60 s + ((1 : M K) ⊗ₖ X) ⊗ₖ N60 s
/-- average of (answer A on the body) x (pointer) -/
def EZ (r : MM K) (A : M K) : K := trace (r * (A ⊗ₖ Z))
/-- average of (answer A on the body) x (answer along 0° of D, prepared yes along 0°, after D met the device) -/
def EH (s : K) (r : MM K) (A : M K) : K := trace (D s * (r ⊗ₖ P0) * D s * ((A ⊗ₖ 1) ⊗ₖ Q0))
/-- average answer along 0° of the body after the contact is run backwards -/
def back (s : K) (r : MM K) : K := trace (C s * r * C s * (Q0 ⊗ₖ 1))

theorem XX : (X : M K) * X = 1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [X]
theorem p60 (s : K) (h : s*s = 3) : P60 s * P60 s = P60 s := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [P60] <;> first | linear_combination 0 * h | linear_combination (1/16) * h
theorem n60 (s : K) (h : s*s = 3) : N60 s * N60 s = N60 s := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [N60] <;> first | linear_combination 0 * h | linear_combination (1/16) * h
theorem pn (s : K) (h : s*s = 3) : P60 s * N60 s = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [N60, P60] <;> first | linear_combination 0 * h | linear_combination (-1/16) * h
theorem np (s : K) (h : s*s = 3) : N60 s * P60 s = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [N60, P60] <;> first | linear_combination 0 * h | linear_combination (-1/16) * h
/-- The contact is its own reverse. -/
theorem contact_back (s : K) (h : s*s = 3) : C s * C s = 1 := by
  have e : P60 s + N60 s = 1 := by rw [N60_eq]; abel
  simp only [C, add_mul, mul_add, ← mul_kronecker_mul, p60 s h, n60 s h, pn s h, np s h, XX, zero_kronecker, Matrix.one_mul, add_zero, zero_add]
  rw [← add_kronecker, e, one_kronecker_one]
/-- The device side of the test, for EVERY state of the pair: the second body turns it into 1/4 + (3/4) X. -/
theorem H_effect (s : K) (h : s*s = 3) (r : MM K) (A : M K) :
    EH s r A = 1/4 * trace (r * (A ⊗ₖ 1)) + 3/4 * trace (r * (A ⊗ₖ X)) := by
  have t1 : trace (P60 s * P0 * P60 s * Q0) = 3/8 := by simp [P60, P0, Q0, trace_fin_two]; linear_combination (-1/16) * h
  have t2 : trace (P60 s * P0 * N60 s * Q0) = 3/8 := by simp [P60, N60, P0, Q0, trace_fin_two]; linear_combination (1/16) * h
  have t3 : trace (N60 s * P0 * P60 s * Q0) = 3/8 := by simp [P60, N60, P0, Q0, trace_fin_two]; linear_combination (1/16) * h
  have t4 : trace (N60 s * P0 * N60 s * Q0) = -(1/8) := by simp [N60, P0, Q0, trace_fin_two]; linear_combination (-1/16) * h
  have u2 : trace (r * ((1 : M K) ⊗ₖ X) * (A ⊗ₖ 1)) = trace (r * (A ⊗ₖ X)) := by
    rw [Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one]
  have u3 : trace (((1 : M K) ⊗ₖ X) * r * (A ⊗ₖ 1)) = trace (r * (A ⊗ₖ X)) := by
    rw [Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one]
  have u4 : trace (((1 : M K) ⊗ₖ X) * r * ((1 : M K) ⊗ₖ X) * (A ⊗ₖ 1)) = trace (r * (A ⊗ₖ 1)) := by
    rw [Matrix.mul_assoc, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, ← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, Matrix.one_mul, XX]
  simp only [EH, D, add_mul, mul_add, ← mul_kronecker_mul, trace_add, trace_kronecker, Matrix.one_mul, Matrix.mul_one, t1, t2, t3, t4, u2, u3, u4]
  ring
/-- What the reading of the body after the reverse contact asks of the pair before it. -/
theorem back_split (s : K) (h : s*s = 3) : C s * (Q0 ⊗ₖ 1) * C s =
    !![1/4, s/4; s/4, -(1/4)] ⊗ₖ (1 : M K) + !![3/4, -(s/4); -(s/4), -(3/4)] ⊗ₖ X := by
  have a1 : P60 s * Q0 * P60 s + N60 s * Q0 * N60 s = !![1/4, s/4; s/4, -(1/4)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [P60, N60, Q0] <;> first | linear_combination 0 * h | linear_combination (1/8) * h | linear_combination (-1/8) * h 
  have a2 : P60 s * Q0 * N60 s + N60 s * Q0 * P60 s = !![3/4, -(s/4); -(s/4), -(3/4)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [P60, N60, Q0] <;> first | linear_combination 0 * h | linear_combination (1/8) * h | linear_combination (-1/8) * h
  rw [← a1, ← a2]; simp only [C, add_mul, mul_add, ← mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul, XX, add_kronecker]; abel
/-- Recombination is fixed by separate looks, for EVERY state of the pair. -/
theorem back_op (s : K) (h : s*s = 3) : C s * (Q0 ⊗ₖ 1) * C s =
    (1/3 : K) • (Q0 ⊗ₖ (1 : M K)) + (2/3 : K) • (Q120 s ⊗ₖ (1 : M K)) + (2/3 : K) • (Q0 ⊗ₖ ((1/4 : K) • 1 + (3/4 : K) • X))
      + (-(2/3) : K) • (Q120 s ⊗ₖ ((1/4 : K) • 1 + (3/4 : K) • X)) := by
  rw [back_split s h]
  ext ⟨i, k⟩ ⟨j, l⟩; fin_cases i <;> fin_cases j <;>
    simp only [Matrix.add_apply, Matrix.smul_apply, kroneckerMap_apply, smul_eq_mul, Q0, Q120] <;> simp <;> ring
theorem back_eq (s : K) (h : s*s = 3) (r : MM K) :
    back s r = 1/3 * trace (r * (Q0 ⊗ₖ 1)) + 2/3 * trace (r * (Q120 s ⊗ₖ 1)) + 2/3 * (EH s r Q0 - EH s r (Q120 s)) := by
  have : back s r = trace (r * (C s * (Q0 ⊗ₖ 1) * C s)) := by
    rw [back, Matrix.mul_assoc, Matrix.mul_assoc, trace_mul_comm]; simp only [Matrix.mul_assoc]
  rw [this, back_op s h, H_effect s h, H_effect s h]
  simp only [mul_add, Matrix.mul_smul, trace_add, trace_smul, smul_eq_mul, kronecker_add, kronecker_smul]; ring
/-- All averages of the pair after the contact and a loss v, for any reading A of the body and B of the device. -/
theorem pair_avg (s v : K) (h : s*s = 3) (a b d e f f' g : K) :
    trace (deph v (after s) * (!![a, b; b, d] ⊗ₖ !![e, f; f', g])) =
      (9/16*a + 6/16*s*b + 3/16*d) * e + (1/16*a - 2/16*s*b + 3/16*d) * g + v * (3/8*a - 3/8*d - 1/4*s*b) * ((f+f')/2) := by
  simp only [deph, after, C, add_mul, mul_add, Matrix.smul_mul, smul_add, ← mul_kronecker_mul, trace_add, trace_smul, trace_kronecker, Matrix.mul_one, Matrix.one_mul, smul_eq_mul]
  simp [P60, N60, P0, X, Z, trace_fin_two]
  ring_nf
  have h2 : s^2 = 3 := by rw [pow_two]; exact h
  have h3 : s^3 = 3*s := by rw [pow_succ, h2]
  have h4 : s^4 = 9 := by rw [show s^4 = s^2*s^2 by ring, h2]; norm_num
  simp only [h2, h3, h4]; ring
theorem one_eq : (1 : M K) = !![1, 0; 0, 1] := by ext i j; fin_cases i <;> fin_cases j <;> simp
theorem EZ0 (s v : K) (h : s*s = 3) : EZ (deph v (after s)) Q0 = 1/2 := by
  have := pair_avg s v h 1 0 (-1) 1 0 0 (-1); rw [EZ, Q0, Z, this]; ring
theorem EZ120 (s v : K) (h : s*s = 3) : EZ (deph v (after s)) (Q120 s) = 1/2 := by
  have := pair_avg s v h (-(1/2)) (s/2) (1/2) 1 0 0 (-1); rw [EZ, Q120, Z, this]; linear_combination (1/4) * h
theorem m0 (s v : K) (h : s*s = 3) : trace (deph v (after s) * (Q0 ⊗ₖ 1)) = 1/4 := by
  have := pair_avg s v h 1 0 (-1) 1 0 0 1; rw [Q0, one_eq, this]; ring
theorem m120 (s v : K) (h : s*s = 3) : trace (deph v (after s) * (Q120 s ⊗ₖ 1)) = 1/4 := by
  have := pair_avg s v h (-(1/2)) (s/2) (1/2) 1 0 0 1; rw [Q120, one_eq, this]; linear_combination (1/8) * h
theorem total (s v : K) (h : s*s = 3) : trace (deph v (after s)) = 1 := by
  have := pair_avg s v h 1 0 1 1 0 0 1; rw [← one_eq, one_kronecker_one, Matrix.mul_one] at this; rw [this]; ring
theorem EH0 (s v : K) (h : s*s = 3) : EH s (deph v (after s)) Q0 = (1+9*v)/16 := by
  have := pair_avg s v h 1 0 (-1) 0 1 1 0; rw [H_effect s h, m0 s v h, Q0, X, this]; ring
theorem EH120 (s v : K) (h : s*s = 3) : EH s (deph v (after s)) (Q120 s) = (1-9*v)/16 := by
  have := pair_avg s v h (-(1/2)) (s/2) (1/2) 0 1 1 0; rw [H_effect s h, m120 s v h, Q120, X, this]; linear_combination (-(3/32)*v) * h
def S (s : K) (r : MM K) : K := EZ r Q0 + EZ r (Q120 s) + EH s r Q0 - EH s r (Q120 s)
theorem S_v (s v : K) (h : s*s = 3) : S s (deph v (after s)) = 1 + 9/8*v := by
  rw [S, EZ0 s v h, EZ120 s v h, EH0 s v h, EH120 s v h]; ring
theorem back_v (s v : K) (h : s*s = 3) : back s (deph v (after s)) = 1/4 + 3/4*v := by
  rw [back_eq s h, m0 s v h, m120 s v h, EH0 s v h, EH120 s v h]; ring
/-- Every state of the pair at all, whatever was done to it: S and recombination are tied. -/
theorem tie (s : K) (h : s*s = 3) (r : MM K) :
    S s r = EZ r Q0 + EZ r (Q120 s) + 3/2 * back s r - 1/2 * trace (r * (Q0 ⊗ₖ 1)) - trace (r * (Q120 s ⊗ₖ 1)) := by
  rw [S, back_eq s h]; ring
/-- Turn of the device by a phase z (z' its reverse) before the contact is run backwards. -/
theorem back_phase (s v z z' : K) (h : s*s = 3) (hz : z*z' = 1) :
    back s (((1 : M K) ⊗ₖ !![1, 0; 0, z]) * deph v (after s) * ((1 : M K) ⊗ₖ !![1, 0; 0, z'])) = 1/4 + 3/4*v*((z+z')/2) := by
  have g1 : !![1, 0; 0, z'] * !![1, 0; 0, z] = (!![1, 0; 0, 1] : M K) := by
    ext i j; fin_cases i <;> fin_cases j <;> simp; linear_combination hz
  have q : !![1, 0; 0, z'] * (X : M K) * !![1, 0; 0, z] = !![0, z; z', 0] := by ext i j; fin_cases i <;> fin_cases j <;> simp [X]
  have cyc : ∀ F r G c o : MM K, trace (c * (F * r * G) * c * o) = trace (r * (G * (c * o * c) * F)) := by
    intro F r G c o
    rw [show c * (F * r * G) * c * o = (c * F) * (r * (G * c * o)) by simp only [Matrix.mul_assoc], trace_mul_comm]; simp only [Matrix.mul_assoc]
  rw [back, cyc, back_split s h]
  simp only [mul_add, add_mul, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, trace_add]
  rw [g1, q, pair_avg s v h, pair_avg s v h]
  linear_combination (1/16 + v*(z+z')/32) * h
/-- Partial copying onto a blank marker: if the pointer says "no", the marker turns; c is what is left of its blank state.
For every state and every later reading of the pair this is a loss of coherence with v = c. -/
theorem marker (c t : K) (h : c*c + t*t = 1) (r A : MM K) :
    trace ((((1 : M K) ⊗ₖ !![1, 0; 0, 0]) ⊗ₖ (1 : M K) + ((1 : M K) ⊗ₖ !![0, 0; 0, 1]) ⊗ₖ !![c, -t; t, c]) * (r ⊗ₖ P0) *
      (((1 : M K) ⊗ₖ !![1, 0; 0, 0]) ⊗ₖ (1 : M K) + ((1 : M K) ⊗ₖ !![0, 0; 0, 1]) ⊗ₖ !![c, t; -t, c]) * (A ⊗ₖ 1)) = trace (deph c r * A) := by
  have hu : (1 : MM K) = (1 : M K) ⊗ₖ !![1, 0; 0, 0] + (1 : M K) ⊗ₖ !![0, 0; 0, 1] := by
    rw [← kronecker_add, ← one_kronecker_one]; congr 1; ext i j; fin_cases i <;> fin_cases j <;> simp
  have hz : (1 : M K) ⊗ₖ Z = (1 : M K) ⊗ₖ !![1, 0; 0, 0] + (-1 : K) • ((1 : M K) ⊗ₖ !![0, 0; 0, 1]) := by
    rw [← kronecker_smul, ← kronecker_add]; congr 1; ext i j; fin_cases i <;> fin_cases j <;> simp [Z]
  generalize (1 : M K) ⊗ₖ !![1, 0; 0, 0] = u at hu hz ⊢
  generalize (1 : M K) ⊗ₖ !![0, 0; 0, 1] = w at hu hz ⊢
  have hr : r = (u + w) * r * (u + w) := by rw [← hu, Matrix.one_mul, Matrix.mul_one]
  have R : deph c r = ((1+c)/2) • ((u + w) * r * (u + w)) + ((1-c)/2) • ((u + (-1 : K) • w) * r * (u + (-1 : K) • w)) := by
    rw [deph, hz, ← hr]
  rw [R]
  have t1 : trace (!![c, -t; t, c] * P0 : M K) = c := by simp [P0, trace_fin_two]
  have t2 : trace (P0 * !![c, t; -t, c] : M K) = c := by simp [P0, trace_fin_two]
  have t3 : trace (!![c, -t; t, c] * P0 * !![c, t; -t, c] : M K) = 1 := by simp [P0, trace_fin_two]; linear_combination h
  have t4 : trace (P0 : M K) = 1 := by simp [P0, trace_fin_two]
  simp only [add_mul, mul_add, ← mul_kronecker_mul, trace_add, trace_kronecker, Matrix.mul_one, Matrix.one_mul, t1, t2, t3, t4, Matrix.smul_mul, Matrix.mul_smul, smul_add, trace_smul, smul_eq_mul]
  ring
#print axioms contact_back
#print axioms H_effect
#print axioms tie
#print axioms S_v
#print axioms back_v
#print axioms back_phase
#print axioms marker
end Bridge
