import Mathlib
/-! S4. World W: 30 directions (unit 1/5), 24 relations; everything here is integer arithmetic checked by the kernel. -/
namespace S4W
abbrev V := Int × Int × Int
abbrev M := V × V × V
def dot (a b : V) : Int := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2
def app (m : M) (v : V) : V := (dot m.1 v, dot m.2.1 v, dot m.2.2 v)
def tr (m : M) : M := ((m.1.1, m.2.1.1, m.2.2.1), (m.1.2.1, m.2.1.2.1, m.2.2.2.1), (m.1.2.2, m.2.1.2.2, m.2.2.2.2))
def mul (a b : M) : M := let c := tr b
  ((dot a.1 c.1, dot a.1 c.2.1, dot a.1 c.2.2), (dot a.2.1 c.1, dot a.2.1 c.2.1, dot a.2.1 c.2.2),
   (dot a.2.2 c.1, dot a.2.2 c.2.1, dot a.2.2 c.2.2))
def neg (v : V) : V := (-v.1, -v.2.1, -v.2.2)
def perms (v : V) : List V := [v, (v.1, v.2.2, v.2.1), (v.2.1, v.1, v.2.2), (v.2.1, v.2.2, v.1), (v.2.2, v.1, v.2.1), (v.2.2, v.2.1, v.1)]
def sg : List Int := [1, -1]
/-- 24 tilted directions and 6 axes -/
def L : List V := (([(3,4,0), (-3,4,0), (3,-4,0), (-3,-4,0)] : List V).flatMap perms) ++
  [(5,0,0), (-5,0,0), (0,5,0), (0,-5,0), (0,0,5), (0,0,-5)]
def det (m : M) : Int := m.1.1*(m.2.1.2.1*m.2.2.2.2 - m.2.1.2.2*m.2.2.2.1)
  - m.1.2.1*(m.2.1.1*m.2.2.2.2 - m.2.1.2.2*m.2.2.1) + m.1.2.2*(m.2.1.1*m.2.2.2.1 - m.2.1.2.1*m.2.2.1)
def REL : List M := ((sg.flatMap fun a => sg.flatMap fun b => sg.flatMap fun c =>
  ([((a,0,0),(0,b,0),(0,0,c)), ((a,0,0),(0,0,b),(0,c,0)), ((0,a,0),(b,0,0),(0,0,c)),
    ((0,a,0),(0,0,b),(c,0,0)), ((0,0,a),(b,0,0),(0,c,0)), ((0,0,a),(0,b,0),(c,0,0))] : List M))).filter (det · = -1)
def T0 : M := ((1,0,0),(0,-1,0),(0,0,1))
def Four : List M := [((1,0,0),(0,1,0),(0,0,1)), ((1,0,0),(0,-1,0),(0,0,-1)), ((-1,0,0),(0,1,0),(0,0,-1)), ((-1,0,0),(0,-1,0),(0,0,1))]

theorem sizes : L.length = 30 ∧ REL.length = 24 ∧ L.Nodup ∧ REL.Nodup := by decide +kernel
/-- far acts and tests never leave the finite lists -/
theorem closed_dir : ∀ t ∈ REL, ∀ d ∈ L, app t d ∈ L := by decide +kernel
theorem closed_neg : (∀ d ∈ L, neg d ∈ L) ∧ (∀ t ∈ REL, tr t ∈ REL) := by constructor <;> decide +kernel
theorem closed_rel : ∀ a ∈ REL, ∀ b ∈ REL, mul (mul a T0) b ∈ REL := by decide +kernel
theorem closed_four : ∀ a ∈ REL, ∀ v ∈ Four, mul a v ∈ REL := by decide +kernel
/-- numbers of digits (of 100) for a question and for a comparison: never negative, right totals -/
theorem counts_question : ∀ a ∈ L, ∀ b ∈ L, 0 ≤ 50 + 2 * dot a b ∧ (50 + 2 * dot a b) + (50 + 2 * dot (neg a) b) = 100 := by
  decide +kernel
theorem counts_comparison : ∀ a ∈ L, ∀ t ∈ REL, ∀ b ∈ L, 0 ≤ 25 + dot a (app t b) := by decide +kernel
theorem totals_comparison : ∀ a ∈ L, ∀ t ∈ REL, ∀ b ∈ L,
    (Four.map fun v => 25 + dot a (app (mul t v) b)).sum = 100 := by decide +kernel
/-- S of a pair with relation T0: 14/5 (in units 1/25) -/
theorem S_pair : dot (0,0,5) (app T0 (3,0,4)) + dot (0,0,5) (app T0 (-3,0,4)) + dot (5,0,0) (app T0 (3,0,4))
    - dot (5,0,0) (app T0 (-3,0,4)) = 70 ∧ (70 : ℚ) / 25 = 14 / 5 := by constructor <;> norm_num [dot, app, T0]
/-- after crossing two such pairs, for each of the four records, with the questions relabelled by the record -/
theorem S_crossed : ∀ v ∈ Four, ∃ p ∈ L, ∃ q ∈ L,
    let T := mul (mul T0 (mul T0 v)) T0
    dot (0,0,5) (app T p) + dot (0,0,5) (app T q) + dot (5,0,0) (app T p) - dot (5,0,0) (app T q) = 70 := by decide +kernel
/-- the control 1, 1, 1, 1/2 is not among the tables of W -/
theorem no_control : ∀ a ∈ L, ∀ b ∈ L, dot a b = 25 → ∀ c ∈ L, dot a c = 25 → ∀ d ∈ L, dot d b = 25 → dot d c = 25 := by
  decide +kernel

/-! Exchange of tests, for every relation matrix (weights with common factors removed). -/
open Matrix
variable {R : Type*} [CommRing R] (T T1 T2 : Matrix (Fin 3) (Fin 3) R) (a b : Fin 3 → R)
/-- question here first (far half turned to Tᵀa) = question there first (near half turned to T b) -/
theorem exch_qq : (Tᵀ *ᵥ a) ⬝ᵥ b = a ⬝ᵥ (T *ᵥ b) := by
  rw [Matrix.mulVec_transpose, ← Matrix.dotProduct_mulVec]
/-- questions on the outer halves first, then the comparison T of the inner ones = comparison first -/
theorem exch_crossing : (T1ᵀ *ᵥ a) ⬝ᵥ (T *ᵥ (T2 *ᵥ b)) = a ⬝ᵥ ((T1 * T * T2) *ᵥ b) := by
  rw [Matrix.mulVec_transpose, ← Matrix.dotProduct_mulVec]; simp [Matrix.mulVec_mulVec, Matrix.mul_assoc]
/-- two comparisons T, U closing a ring of two pairs T1, T2: same chance table in both orders -/
theorem exch_ring (U : Matrix (Fin 3) (Fin 3) R) :
    ((T1ᵀ * T * T2)ᵀ * U).trace = ((T1 * U * T2ᵀ)ᵀ * T).trace := by
  have r : ((T1 * U * T2ᵀ)ᵀ * T).trace = (Tᵀ * T1 * U * T2ᵀ).trace := by
    rw [← Matrix.trace_transpose]; simp [Matrix.transpose_mul, Matrix.mul_assoc]
  have l : ((T1ᵀ * T * T2)ᵀ * U).trace = (T2ᵀ * (Tᵀ * T1 * U)).trace := by
    simp [Matrix.transpose_mul, Matrix.mul_assoc]
  rw [r, l, Matrix.trace_mul_comm]

#print axioms closed_dir
#print axioms closed_neg
#print axioms closed_rel
#print axioms closed_four
#print axioms counts_question
#print axioms counts_comparison
#print axioms totals_comparison
#print axioms S_pair
#print axioms S_crossed
#print axioms no_control
#print axioms exch_qq
#print axioms exch_crossing
#print axioms exch_ring
end S4W
