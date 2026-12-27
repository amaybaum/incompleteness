import Join
/- A redundant test for ordinary inputs: det(I - rho) is three times the
   sum of all noncollinear triangle products. No eigenvalue upper bound needed. -/
open Lean.Grind Std Distill Join
namespace Edge
variable {R : Type} [Field R]
def pairs (r : Z → R) := r 0*r 1 + r 0*r 2 + r 1*r 2
def across (w : Tab R) (a b : Z) :=
  w 0 a * w 1 b * (w 2 (1-a-b) + w 2 (2-a-b))
def triangles (w : Tab R) :=
  pairs (w 0)*(sum3 (w 1)+sum3 (w 2)) +
  pairs (w 1)*(sum3 (w 0)+sum3 (w 2)) +
  pairs (w 2)*(sum3 (w 0)+sum3 (w 1)) + sigma (across w)
set_option maxHeartbeats 800000 in
theorem triangle_identity (w : Tab R) :
    sigma w * sigma w * sigma w - 3*square w * sigma w =
    2*(3*lines w - cube w) + 6*triangles w := by
  simp only [triangles,pairs,square,cube,lines,sigma,sum3,across,minus3,plus3]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
open OrderedRing
theorem triangle_nn (w : Tab R) (h : ∀ i j, 0 ≤ w i j) : 0 ≤ triangles w := by
  have p (i : Z) : 0 ≤ pairs (w i) := by
    have := mul_nonneg (h i 0) (h i 1)
    have := mul_nonneg (h i 0) (h i 2)
    have := mul_nonneg (h i 1) (h i 2)
    unfold pairs; grind
  have z (i : Z) : 0 ≤ sum3 (w i) := by
    have := h i 0; have := h i 1; have := h i 2
    unfold sum3; grind
  have u := z 0; have v := z 1; have t := z 2
  have a := mul_nonneg (p 0) (show 0 ≤ sum3 (w 1)+sum3 (w 2) by grind)
  have b := mul_nonneg (p 1) (show 0 ≤ sum3 (w 0)+sum3 (w 2) by grind)
  have c := mul_nonneg (p 2) (show 0 ≤ sum3 (w 0)+sum3 (w 1) by grind)
  have d : 0 ≤ sigma (across w) := by
    apply nn
    intro i j
    unfold across
    apply mul_nonneg (mul_nonneg (h 0 i) (h 1 j))
    have := h 2 (1-i-j); have := h 2 (2-i-j)
    grind
  unfold triangles; grind

theorem determinant_only (w : Tab R) (h : ∀ i j, 0 ≤ w i j) (norm : sigma w=1) :
    (3*square w ≤ 1 ∧ cube w ≤ 3*lines w) ↔ cube w ≤ 3*lines w := by
  have e := triangle_identity w
  rw [norm] at e
  have := triangle_nn w h
  grind

/-- Direct construction T followed by X_N then Y_M, for every outside table. -/
theorem triple_suffices (arch : Arch R) (w : Tab R) (ordinary : ∀ i j, 0 ≤ w i j)
    (norm : sigma w = 1) (outside : ¬(3*square w ≤ 1 ∧ cube w ≤ 3*lines w))
    (K : R) (hk : 3 ≤ K) : grows (mk (triple w)) K := by
  rw [determinant_only w ordinary norm] at outside
  obtain ⟨pt,bt,et,tt⟩ := triple_id w
  have good : ∀ i j, 0 ≤ triple w i j := fun _ _ =>
    nn fun _ _ => mul_nonneg (mul_nonneg (ordinary _ _) (ordinary _ _)) (ordinary _ _)
  apply ready arch (nnGrid good) bt et _ hk
  unfold total at tt
  rw [← et] at tt
  unfold mass at tt ⊢; grind

/-- The pure strange state gives a negative point. This limits every other
    member by a single pair test if the full quantum family is supplied. -/
theorem strange_test (p z : R) (h : 0 ≤ -2*p+z) : 3*p ≤ p+z := by grind

/-- At fixed finite level, the extremal-zero support argument. The affine
    combination -v-w is used, without assuming any particular phase. -/
theorem support_unique {I : Type} (S : (I → Z) → Prop)
    (closed : ∀ v w, S v → S w → S (fun i => -(v i) - w i))
    (v : I → Z) (hv : S v)
    (maximal : ∀ w, S w → (∀ i, v i=0 → w i=0) → ∀ i, w i=0 → v i=0)
    (w : I → Z) (hw : S w) (same : ∀ i, v i=0 → w i=0) : v=w := by
  have h0 : ∀ a b : Z, a=0 → b=0 → -a-b=0 := by decide
  have h1 : ∀ a b : Z, a ≠ 0 → b ≠ 0 → a ≠ b → -a-b=0 := by decide
  have t := maximal _ (closed _ _ hv hw) (fun i hi => h0 _ _ hi (same i hi))
  funext i
  by_cases hi : v i=0
  · exact hi.trans (same i hi).symm
  · have he : w i ≠ 0 := fun h => hi (maximal _ hw same i h)
    exact Classical.byContradiction fun ne => hi (t i (h1 _ _ hi he ne))
#print axioms triangle_identity
#print axioms determinant_only
#print axioms triple_suffices
#print axioms support_unique
end Edge
