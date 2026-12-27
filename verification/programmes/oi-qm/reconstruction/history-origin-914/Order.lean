import E2
import E3
import Mathlib.Analysis.InnerProductSpace.Basic

/-!
# One Bob-first partition is impossible for the E2 guess-3 table

Use E3's setting names and E2's count units. Each vector is scaled by
sqrt 40 from joint probabilities, including the private guess. All
conditions below concern a single schedule. No other order is an input.
-/

noncomputable section
namespace HistoryOrder

open EarlyGuess
open scoped RealInnerProductSpace
set_option autoImplicit false

/-- E2 guess 3. The positive events are B, zero and the fresh plus signs. -/
def leftCount : Setting → ℝ
  | .s0 | .s2 => 8
  | .s1 => 0
  | .s3 => 16
  | .fresh => 13

def rightCount : Setting → ℝ
  | .s0 | .s1 => 8
  | .fresh => 7
  | _ => 0

def bothCount : Setting → Setting → ℝ
  | .s0, .s0 | .s2, .s1 | .s3, .s0 | .s3, .s1 => 8
  | .fresh, .s0 | .fresh, .s1 => 6
  | .s0, .fresh | .s2, .fresh => 2
  | .s3, .fresh => 4
  | .fresh, .fresh => 7
  | _, _ => 0

def count (x y : Setting) (a b : Bool) : ℝ :=
  match a, b with
  | true, true => bothCount x y
  | true, false => leftCount x - bothCount x y
  | false, true => rightCount y - bothCount x y
  | false, false => 20 - leftCount x - rightCount y + bothCount x y

abbrev Cells (E : Type*) := Setting → Setting → Bool → Bool → E

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def row (v : Cells E) (x y : Setting) (a : Bool) : E := v x y a true + v x y a false
def col (v : Cells E) (x y : Setting) (b : Bool) : E := v x y true b + v x y false b

/-- Necessary within-order conditions from additivity, fixed cell lengths
and orthogonality of different answers in a fixed context. -/
structure Fixed (v : Cells E) : Prop where
  rows : ∀ x y z a, row v x y a = row v x z a
  cols : ∀ x y z b, col v x y b = col v z y b
  gram : ∀ x y a b c d, ⟪v x y a b, v x y c d⟫ =
    if (a,b) = (c,d) then count x y a b else 0

def alicePlus (v : Cells E) (x : Setting) : E := row v x .fresh true
def bobPlus (v : Cells E) (y : Setting) : E := col v .fresh y true

private theorem singles {v : Cells E} (hv : Fixed v) (x y : Setting) :
    ⟪alicePlus v x,alicePlus v x⟫ = leftCount x ∧
    ⟪bobPlus v y,bobPlus v y⟫ = rightCount y ∧
    ⟪alicePlus v x,bobPlus v y⟫ = bothCount x y := by
  unfold alicePlus bobPlus
  rw [hv.rows x .fresh y true, hv.cols .fresh y x true]
  simp only [row, col, inner_add_left, inner_add_right, hv.gram]
  simp [count]

private theorem oldSum {v : Cells E} (hv : Fixed v) :
    alicePlus v .s3 = bobPlus v .s0 + bobPlus v .s1 := by
  have eq0 : alicePlus v .s0 = bobPlus v .s0 := by
    apply sub_eq_zero.mp
    apply (inner_self_eq_zero (𝕜 := ℝ)).mp
    obtain ⟨u,w,r⟩ := singles hv .s0 .s0
    rw [inner_sub_left, inner_sub_right, inner_sub_right, real_inner_comm (alicePlus v .s0) (bobPlus v .s0),
        u, w, r]
    norm_num [leftCount, rightCount, bothCount]
  have hz : ⟪bobPlus v .s0,bobPlus v .s1⟫ = 0 := by
    rw [← eq0, (singles hv .s0 .s1).2.2]
    rfl
  obtain ⟨u,w,r⟩ := singles hv .s3 .s0
  obtain ⟨_,z,s⟩ := singles hv .s3 .s1
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℝ)).mp
  simp only [inner_sub_left, inner_sub_right, inner_add_left, inner_add_right,
    real_inner_comm (alicePlus v .s3) (bobPlus v .s0),
    real_inner_comm (alicePlus v .s3) (bobPlus v .s1),
    real_inner_comm (bobPlus v .s0) (bobPlus v .s1), hz, u, w, r, z, s]
  norm_num [leftCount, rightCount, bothCount]

/-- Bob measures the fresh setting first. Plus requests 3 and minus
requests the fresh setting on Alice. -/
def request (b : Bool) : Setting := if b then .s3 else .fresh

def leaf (v : Cells E) (f : Bool → Setting) (b a : Bool) : E :=
  v (f b) .fresh a b

/-- Even this one pair of leaves with opposite first answers cannot be
orthogonal. The second answers are B at setting 3 and X+ at the fresh setting. -/
theorem bob_first_obstruction {v : Cells E} (hv : Fixed v) :
    ⟪leaf v request true true, leaf v request false true⟫ ≠ 0 := by
  intro h
  let C := v .s3 .fresh true true
  let D := v .s3 .fresh true false
  let T := v .fresh .fresh true false
  let N := col v .fresh .fresh false
  change ⟪C,T⟫ = 0 at h
  have hp : ⟪alicePlus v .s3,alicePlus v .fresh⟫ = 12 := by
    rw [oldSum hv, inner_add_left, real_inner_comm (alicePlus v .fresh) (bobPlus v .s0),
        real_inner_comm (alicePlus v .fresh) (bobPlus v .s1),
        (singles hv .fresh .s0).2.2, (singles hv .fresh .s1).2.2]
    norm_num [bothCount]
  have hz : v .fresh .fresh false true = 0 := by
    apply (inner_self_eq_zero (𝕜 := ℝ)).mp
    rw [hv.gram]
    simp [count, rightCount, bothCount]
  have hsplit : alicePlus v .fresh = bobPlus v .fresh + T := by
    simp [alicePlus, bobPlus, row, col, hz, T]
  have ht : ⟪D,T⟫ = 8 := by
    have hq : ⟪alicePlus v .s3,bobPlus v .fresh⟫ = 4 :=
      (singles hv .s3 .fresh).2.2
    rw [hsplit, inner_add_right, hq] at hp
    change 4 + ⟪C + D,T⟫ = 12 at hp
    rw [inner_add_left, h] at hp
    linarith only [hp]
  have hd : ⟪D,D⟫ = 12 := by
    simp only [D, hv.gram]
    norm_num [count, leftCount, bothCount]
  have hu : ⟪T,T⟫ = 6 := by
    simp only [T, hv.gram]
    norm_num [count, leftCount, bothCount]
  have hn : ⟪N,N⟫ = 13 := by
    simp only [N, col, inner_add_left, inner_add_right, hv.gram]
    norm_num [count, leftCount, rightCount, bothCount]
  have hdn : ⟪D,N⟫ = 12 := by
    unfold N
    rw [hv.cols .fresh .fresh .s3 false]
    simp only [D, col, inner_add_right, hv.gram]
    norm_num [count, leftCount, bothCount]
  have htn : ⟪T,N⟫ = 6 := by
    simp only [T, N, col, inner_add_right, hv.gram]
    norm_num [count, leftCount, bothCount]
  have bad := real_inner_self_nonneg (x := (3:ℝ) • (D - T) - N)
  simp only [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
    real_inner_comm D T, real_inner_comm D N, real_inner_comm T N,
    hd, hu, hn, ht, hdn, htn] at bad
  norm_num at bad

#print axioms bob_first_obstruction

end HistoryOrder
