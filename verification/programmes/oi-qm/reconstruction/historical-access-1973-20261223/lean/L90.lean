import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace RetainedSplit

def resetBySwap (pair : Bool × Bool) : Bool × Bool := (pair.2,pair.1)

theorem swap_involutive (pair : Bool × Bool) : resetBySwap (resetBySwap pair)=pair := by
  cases pair
  rfl

theorem reset_preserves_copy (x : Bool) : resetBySwap (x,false)=(false,x) := by
  rfl

theorem cleared_slot_distinct_records :
    (resetBySwap (false,false)).1 = (resetBySwap (true,false)).1 ∧
    resetBySwap (false,false) ≠ resetBySwap (true,false) := by
  decide

theorem injective_reset_preserves_distinction {S : Type} {f : S → S}
    (inj : ∀ a b, f a=f b → a=b) {a b : S} (different : a≠b) : f a≠f b := by
  exact fun eq => different (inj a b eq)

variable {R : Type} [Field R]

def pooled (lower upper : R) : R := (lower+upper)/2
def clockGain (scale near far : R) : R := scale*(near⁻¹-far⁻¹)
def readClock (gain left right residual : R) : R := gain*(right-left)+residual
def reference (gain k : R) : R := 2*gain*k

theorem half_contrast_attained : pooled (1:R) 0=1/2 := by
  unfold pooled
  grind

theorem mirror (gain l r e : R) :
    readClock gain r l (-e) = -readClock gain l r e := by
  unfold readClock
  grind

theorem equal_distance_null (scale distance l r : R) :
    readClock (clockGain scale distance distance) l r 0=0 := by
  unfold clockGain readClock
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def band (amplitude signal : R) : Prop := -amplitude/2 < signal ∧ signal < amplitude/2
def residualBound (amplitude e : R) : Prop := -amplitude/4 ≤ e ∧ e ≤ amplitude/4

theorem retained_sign_half_contrast {lower upper : R}
    (lower_bound : -1≤lower) (upper_bound : lower≤1) (orthogonal : upper=0) :
    -(1/2:R) ≤ pooled lower upper ∧ pooled lower upper ≤ 1/2 := by
  unfold pooled
  grind

theorem equal_total_distinct_signal (gain k : R) (hg : 0 < gain) (hk : 0 < k) :
    k+k = 0+2*k ∧ readClock gain k k 0 = 0 ∧
    readClock gain 0 (2*k) 0 = reference gain k ∧ 0 < reference gain k := by
  have positive := mul_pos hg hk
  unfold readClock reference
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem bounded_residual_separates {amplitude eMid ePlus eMinus : R}
    (ha : 0 < amplitude)
    (hm : residualBound amplitude eMid) (hp : residualBound amplitude ePlus)
    (hn : residualBound amplitude eMinus) :
    band amplitude eMid ∧ ¬band amplitude (amplitude+ePlus) ∧
    ¬band amplitude (-amplitude+eMinus) := by
  unfold residualBound at hm hp hn
  unfold band
  grind

theorem clock_classifies_named_split (gain k eMid ePlus eMinus : R)
    (hg : 0 < gain) (hk : 0 < k)
    (hm : residualBound (reference gain k) eMid)
    (hp : residualBound (reference gain k) ePlus)
    (hn : residualBound (reference gain k) eMinus) :
    band (reference gain k) (readClock gain k k eMid) ∧
    ¬band (reference gain k) (readClock gain 0 (2*k) ePlus) ∧
    ¬band (reference gain k) (readClock gain (2*k) 0 eMinus) := by
  have pos := (equal_total_distinct_signal gain k hg hk).2.2.2
  have bounds := bounded_residual_separates pos hm hp hn
  have m : readClock gain k k eMid=eMid := by unfold readClock; grind
  have p : readClock gain 0 (2*k) ePlus=reference gain k+ePlus := by unfold readClock reference; grind
  have n : readClock gain (2*k) 0 eMinus= -reference gain k+eMinus := by unfold readClock reference; grind
  rw [m,p,n]
  exact bounds

theorem unconstrained_residual_masks_split (gain k : R) (hg : 0 < gain) (hk : 0 < k) :
    readClock gain 0 (2*k) (-reference gain k)=readClock gain k k 0 ∧
    ¬residualBound (reference gain k) (-reference gain k) := by
  have pos := (equal_total_distinct_signal gain k hg hk).2.2.2
  unfold reference at pos
  unfold readClock reference residualBound
  grind

#check resetBySwap
#print axioms resetBySwap
#check swap_involutive
#print axioms swap_involutive
#check reset_preserves_copy
#print axioms reset_preserves_copy
#check cleared_slot_distinct_records
#print axioms cleared_slot_distinct_records
#check injective_reset_preserves_distinction
#print axioms injective_reset_preserves_distinction
#check pooled
#print axioms pooled
#check clockGain
#print axioms clockGain
#check readClock
#print axioms readClock
#check reference
#print axioms reference
#check half_contrast_attained
#print axioms half_contrast_attained
#check mirror
#print axioms mirror
#check equal_distance_null
#print axioms equal_distance_null
#check band
#print axioms band
#check residualBound
#print axioms residualBound
#check retained_sign_half_contrast
#print axioms retained_sign_half_contrast
#check equal_total_distinct_signal
#print axioms equal_total_distinct_signal
#check bounded_residual_separates
#print axioms bounded_residual_separates
#check clock_classifies_named_split
#print axioms clock_classifies_named_split
#check unconstrained_residual_masks_split
#print axioms unconstrained_residual_masks_split

end RetainedSplit
