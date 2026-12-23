import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace DualReversal

variable {R : Type} [Field R]

def parallel (a b : R × R) : R × R := (a.1+b.1,a.2+b.2)
def series (a b : R × R) : R × R := (a.1*b.1,a.1*b.2+a.2*b.1)
def reversal (a : R × R) : R × R := (a.1,-a.2)
def weight (a : R × R) : R := a.1*a.1
def returnPair (a b : R × R) : R × R :=
  parallel (series a (reversal a)) (series b (reversal b))

theorem series_associative (a b c : R × R) :
    series (series a b) c = series a (series b c) := by
  apply Prod.ext <;> simp only [series] <;> grind

theorem series_distributive (a b c : R × R) :
    series a (parallel b c) = parallel (series a b) (series a c) ∧
    series (parallel a b) c = parallel (series a c) (series b c) := by
  constructor <;> apply Prod.ext <;> simp only [series,parallel] <;> grind

theorem reversal_additive (a b : R × R) :
    reversal (parallel a b) = parallel (reversal a) (reversal b) := by
  apply Prod.ext <;> simp only [reversal,parallel] <;> grind

theorem reversal_product (a b : R × R) :
    reversal (series a b) = series (reversal b) (reversal a) := by
  apply Prod.ext <;> simp only [reversal,series] <;> grind

theorem reversal_involutive (a : R × R) : reversal (reversal a) = a := by
  apply Prod.ext <;> simp only [reversal] <;> grind

theorem reversal_bijective :
    (∀ a b : R × R, reversal a = reversal b → a = b) ∧
    (∀ a : R × R, ∃ b : R × R, reversal b = a) := by
  constructor
  · intro a b h
    have hb := congrArg reversal h
    simpa only [reversal_involutive] using hb
  · intro a
    exact ⟨reversal a, reversal_involutive a⟩

theorem nilpotent_witness (nz : (0:R) ≠ 1) :
    ((0,1) : R × R) ≠ (0,0) ∧ series ((0,1) : R × R) (0,1) = (0,0) := by
  constructor
  · intro h
    exact nz (congrArg Prod.snd h).symm
  · apply Prod.ext <;> simp only [series] <;> grind

theorem weight_multiplicative (a b : R × R) :
    weight (series a b) = weight a * weight b := by
  simp only [weight,series]
  grind

theorem weight_reciprocal (a : R × R) : weight (reversal a) = weight a := by
  rfl

theorem return_square (a b : R × R) :
    weight (returnPair a b) = (weight a + weight b)*(weight a + weight b) := by
  rfl

theorem equal_weights_after_any_continuation (u y z : R) (c : R × R) :
    weight (series (u,y) c) = weight (series (u,z) c) ∧
    weight (series c (u,y)) = weight (series c (u,z)) := by
  exact ⟨rfl,rfl⟩

theorem distinct_indistinguishable_unit_weights (nz : (0:R) ≠ 1) :
    ∃ a b : R × R, a ≠ b ∧ weight a = 1 ∧ weight b = 1 ∧
      (∀ c, weight (series a c) = weight (series b c) ∧
            weight (series c a) = weight (series c b)) := by
  refine ⟨(1,0),(1,1),?_,?_,?_,?_⟩
  · intro h
    exact nz (congrArg Prod.snd h)
  · unfold weight
    grind
  · unfold weight
    grind
  · exact equal_weights_after_any_continuation 1 0 1

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem weight_nonnegative (a : R × R) : 0 ≤ weight a := by
  unfold weight
  rcases (le_total : 0 ≤ a.1 ∨ a.1 ≤ 0) with h|h
  · exact mul_nonneg h h
  · have p : 0 ≤ -a.1 := by grind
    have := mul_nonneg p p
    grind

theorem normalized_return (a b : R × R) (normal : weight a + weight b = 1) :
    (0 ≤ weight a ∧ weight a ≤ 1) ∧ (0 ≤ weight b ∧ weight b ≤ 1) ∧
    weight (returnPair a b) = 1 := by
  have pa := weight_nonnegative a
  have pb := weight_nonnegative b
  have result : weight (returnPair a b) = 1 := by
    rw [return_square,normal]
    grind
  exact ⟨⟨pa,by grind⟩,⟨pb,by grind⟩,result⟩

#check parallel
#print axioms parallel
#check series
#print axioms series
#check reversal
#print axioms reversal
#check weight
#print axioms weight
#check returnPair
#print axioms returnPair
#check series_associative
#print axioms series_associative
#check series_distributive
#print axioms series_distributive
#check reversal_additive
#print axioms reversal_additive
#check reversal_product
#print axioms reversal_product
#check reversal_involutive
#print axioms reversal_involutive
#check reversal_bijective
#print axioms reversal_bijective
#check nilpotent_witness
#print axioms nilpotent_witness
#check weight_multiplicative
#print axioms weight_multiplicative
#check weight_reciprocal
#print axioms weight_reciprocal
#check return_square
#print axioms return_square
#check equal_weights_after_any_continuation
#print axioms equal_weights_after_any_continuation
#check distinct_indistinguishable_unit_weights
#print axioms distinct_indistinguishable_unit_weights
#check weight_nonnegative
#print axioms weight_nonnegative
#check normalized_return
#print axioms normalized_return

end DualReversal
