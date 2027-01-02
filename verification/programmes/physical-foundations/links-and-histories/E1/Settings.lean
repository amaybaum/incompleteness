import Limit
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
/-! Where one functional for all settings can come from: one count function for the ways at the cut, and one act
per question on each side, whichever question is asked on the other side. -/
namespace E1L
open Finset
variable {G : Type*} [AddCommGroup G] {w : G → ℝ}
abbrev Hist := Bool × Bool × Bool × Bool
def sg (a : Bool) : ℤ := if a then 1 else -1
/-- amount kept at the exit a of an act (times two) -/
def ex (A : G →+ G) (a : Bool) (x : G) : G := x + sg a • A x
def amount (A0 A1 B0 B1 : G →+ G) (s : G) (h : Hist) : G := ex A1 h.2.1 (ex A0 h.1 (ex B1 h.2.2.2 (ex B0 h.2.2.1 s)))
def cellS (x y a b : Bool) : Finset Hist :=
  univ.filter fun h => (if x then h.2.1 else h.1) = a ∧ (if y then h.2.2.2 else h.2.2.1) = b
/-- the functional on events of the 16 histories -/
noncomputable def DD (w : G → ℝ) (A0 A1 B0 B1 : G →+ G) (s : G) (E F : Finset Hist) : ℝ :=
  D w (∑ h ∈ E, amount A0 A1 B0 B1 s h) (∑ h ∈ F, amount A0 A1 B0 B1 s h) / 256

theorem cell_amount (A0 A1 B0 B1 : G →+ G) (s : G) (x y a b : Bool) :
    ∑ h ∈ cellS x y a b, amount A0 A1 B0 B1 s h =
      (4:ℤ) • ex (if x then A1 else A0) a (ex (if y then B1 else B0) b s) := by
  unfold cellS
  rw [sum_filter]
  simp only [Fintype.sum_prod_type, Fintype.sum_bool]
  cases x <;> cases y <;> cases a <;> cases b <;>
    simp [amount, ex, sg, map_add, map_neg] <;> abel

theorem split_zero (h : NoLoss w) (A : G →+ G) (hA : Act w A) (a a' : Bool) (n : a ≠ a') (x y : G) :
    D w (ex A a x) (ex A a' y) = 0 := by
  have kA : ∀ x y, D w (A x) (A y) = D w x y := by
    intro x y; unfold D; rw [← map_add, hA.keeps, hA.keeps, hA.keeps]
  have sA : D w (A x) y = D w x (A y) := by rw [← kA, hA.twice]
  have neg : ∀ x y, D w (-x) y = - D w x y := by intro x y; have := smul h (-1) x y; simpa using this
  have neg' : ∀ x y, D w x (-y) = - D w x y := by intro x y; rw [symm, neg, symm]
  have ad : ∀ x y z, D w x (y+z) = D w x y + D w x z := by intro x y z; rw [symm, add h, symm y, symm z]
  cases a <;> cases a' <;> simp_all [ex, sg, add h] <;> ring

theorem one_functional (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (A0 A1 B0 B1 : G →+ G)
    (a0 : Act w A0) (a1 : Act w A1) (b0 : Act w B0) (b1 : Act w B1)
    (f00 : ∀ x, A0 (B0 x) = B0 (A0 x)) (f01 : ∀ x, A0 (B1 x) = B1 (A0 x))
    (f10 : ∀ x, A1 (B0 x) = B0 (A1 x)) (f11 : ∀ x, A1 (B1 x) = B1 (A1 x)) :
    let Δ := DD w A0 A1 B0 B1 s
    (∀ E F, Δ E F = Δ F E) ∧
    (∀ E F K, Disjoint E F → Δ (E ∪ F) K = Δ E K + Δ F K) ∧
    (∀ (ι : Type) (I : Finset ι) (c : ι → ℤ) (E : ι → Finset Hist), 0 ≤ ∑ i ∈ I, ∑ j ∈ I, (c i * c j : ℝ) * Δ (E i) (E j)) ∧
    (∀ x y a b, Δ (cellS x y a b) (cellS x y a b) = port w s (if x then A1 else A0) (if y then B1 else B0) (sg a) (sg b)) ∧
    (∀ x y a b a' b', (a, b) ≠ (a', b') → Δ (cellS x y a b) (cellS x y a' b') = 0) := by
  intro Δ
  have ad : ∀ x y z, D w x (y+z) = D w x y + D w x z := by intro x y z; rw [symm, add h, symm y, symm z]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro E F; show DD _ _ _ _ _ _ _ _ = DD _ _ _ _ _ _ _ _; unfold DD; rw [symm]
  · intro E F K d; show DD _ _ _ _ _ _ _ _ = DD _ _ _ _ _ _ _ _ + DD _ _ _ _ _ _ _ _
    unfold DD; rw [sum_union d, add h]; ring
  · intro ι I c E
    let g := fun i => ∑ k ∈ E i, amount A0 A1 B0 B1 s k
    have e : ∑ i ∈ I, ∑ j ∈ I, (c i * c j : ℝ) * Δ (E i) (E j) = w (∑ i ∈ I, c i • g i) / 256 := by
      have l : ∀ y, D w (∑ i ∈ I, c i • g i) y = ∑ i ∈ I, (c i:ℝ) * D w (g i) y := by
        intro y
        have := map_sum (hom h y) (fun i => c i • g i) I
        simp only [hom, AddMonoidHom.mk'_apply] at this
        rw [this]; exact sum_congr rfl fun i _ => smul h _ _ _
      rw [← self h, l, sum_div]
      refine sum_congr rfl fun i _ => ?_
      rw [symm, l, mul_sum, sum_div]
      refine sum_congr rfl fun j _ => ?_
      show _ * DD _ _ _ _ _ _ _ _ = _
      unfold DD; rw [symm]; ring
    rw [e]; exact div_nonneg (pos _) (by norm_num)
  · intro x y a b; show DD _ _ _ _ _ _ _ _ = _
    unfold DD; rw [cell_amount, smul h, symm, smul h, self h]
    unfold port ex
    rw [show ∀ (A B : G →+ G), s + sg b • B s + sg a • A (s + sg b • B s)
        = s + sg a • A s + sg b • B s + (sg a * sg b) • A (B s) from ?_]
    · push_cast; ring
    · intro A B; rw [map_add, map_zsmul, smul_add, smul_smul]; abel
  · intro x y a b a' b' n; show DD _ _ _ _ _ _ _ _ = _
    unfold DD; rw [cell_amount, cell_amount, smul h, symm, smul h, symm]
    have hA : Act w (if x then A1 else A0) := by cases x <;> simpa
    have hB : Act w (if y then B1 else B0) := by cases y <;> simpa
    have far : ∀ z, (if x then A1 else A0) ((if y then B1 else B0) z) = (if y then B1 else B0) ((if x then A1 else A0) z) := by
      cases x <;> cases y <;> simpa
    have sw : ∀ c d, ex (if x then A1 else A0) c (ex (if y then B1 else B0) d s)
        = ex (if y then B1 else B0) d (ex (if x then A1 else A0) c s) := by
      intro c d; unfold ex; rw [map_add, map_add, map_zsmul, map_zsmul, far, smul_add, smul_add, smul_comm (sg c)]; abel
    by_cases q : a = a'
    · have q' : b ≠ b' := by rintro rfl; exact n (by rw [q])
      rw [sw, sw, split_zero h _ hB _ _ q']; simp
    · rw [split_zero h _ hA _ _ q]; simp
end E1L
#print axioms E1L.one_functional
