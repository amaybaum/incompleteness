import E3
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The common additive history and its calibrated observables

True denotes B, 0 or the fresh positive sign. Each assignment carries an
arbitrary vector. Only measured cells have probabilities. The two copies
of the ambient space are separate blocks, combined by adding their scalar
products. No inner product of vectors from different guesses is used.
-/

open EarlyGuess EarlyGuess.Guess EarlyGuess.Setting
open scoped RealInnerProductSpace

deriving instance DecidableEq for EarlyGuess.Setting

instance : Fintype EarlyGuess.Setting where
  elems := {s0, s1, s2, s3, fresh}
  complete x := by cases x <;> decide

namespace Origin
noncomputable section
set_option autoImplicit false

abbrev Atom := (Setting → Bool) × (Setting → Bool)
abbrev D (E : Type*) := Guess → Atom → E
abbrev Old (x : Setting) : Prop := index x < 4

variable {E : Type*} [NormedAddCommGroup E]

def event (d : D E) (g : Guess) (P : Atom → Prop) : E := by
  classical
  exact ∑ ω : Atom, if P ω then d g ω else 0

def S (d : D E) (g : Guess) : E := event d g (fun _ => True)

def left (d : D E) (g : Guess) (x : Setting) (a : Bool) : E :=
  event d g (fun ω => ω.1 x = a)

def right (d : D E) (g : Guess) (y : Setting) (b : Bool) : E :=
  event d g (fun ω => ω.2 y = b)

abbrev A (d : D E) (g : Guess) (x : Setting) := left d g x true
abbrev B (d : D E) (g : Guess) (y : Setting) := right d g y true

def c (d : D E) (g : Guess) (x y : Setting) (a b : Bool) : E :=
  event d g (fun ω => ω.1 x = a ∧ ω.2 y = b)

theorem row (d : D E) (g : Guess) (x y : Setting) (a : Bool) :
    left d g x a = c d g x y a true + c d g x y a false := by
  unfold left c event
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ω _ => ?_
  cases h : ω.2 y <;> simp [h]

theorem col (d : D E) (g : Guess) (x y : Setting) (b : Bool) :
    right d g y b = c d g x y true b + c d g x y false b := by
  unfold right c event
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ω _ => ?_
  cases h : ω.1 x <;> simp [h]

theorem splitLeft (d : D E) (g : Guess) (x : Setting) :
    S d g = A d g x + left d g x false := by
  unfold S A left event
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ω _ => ?_
  cases h : ω.1 x <;> simp [h]

theorem splitRight (d : D E) (g : Guess) (y : Setting) :
    S d g = B d g y + right d g y false := by
  unfold S B right event
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun ω _ => ?_
  cases h : ω.2 y <;> simp [h]

theorem complement (d : D E) (g : Guess) (x : Setting) :
    S d g - A d g x = left d g x false := by
  rw [splitLeft d g x, add_sub_cancel_left]

/-- Mass including the guess, conditional only on the settings. -/
def p (d : D E) (g : Guess) (x y : Setting) (a b : Bool) : ℝ :=
  ‖c d g x y a b‖ ^ 2

def q (d : D E) (x y : Setting) (a b : Bool) : ℝ :=
  p d g3 x y a b + p d g1 x y a b

def blockMass (d : D E) (g : Guess) (x y : Setting) : ℝ :=
  (p d g x y true true + p d g x y true false) +
  (p d g x y false true + p d g x y false false)

/-- The fixed remote setting here is immaterial by N. -/
def G (d : D E) : ℝ :=
  (1/2) * ((p d g3 s3 s0 true true + p d g3 s3 s0 true false) / (2/5) +
           (p d g1 s1 s0 true true + p d g1 s1 s0 true false) / (2/5))

def aCount (x : Setting) : ℝ := if index x < 4 then 16 else 20
def bCount (y : Setting) : ℝ := if index y < 4 then 8 else 20

/-- The only table supplied as data. All four entries apply to the sum over guesses. -/
structure Cal (d : D E) : Prop where
  total : ∀ x y, q d x y true true + q d x y true false +
    q d x y false true + q d x y false false = 40/40
  alice : ∀ x y, q d x y true true + q d x y true false = aCount x / 40
  bob : ∀ x y, q d x y true true + q d x y false true = bCount y / 40
  joint : ∀ x y, q d x y true true = (target x y : ℝ) / 40

structure N (d : D E) : Prop where
  nonneg : ∀ g x y a b, 0 ≤ p d g x y a b
  total : ∀ x y, blockMass d g3 x y + blockMass d g1 x y = 1
  constant : ∀ g x y x' y', blockMass d g x y = blockMass d g x' y'
  alice : ∀ g x y y' a, p d g x y a true + p d g x y a false =
    p d g x y' a true + p d g x y' a false
  bob : ∀ g x x' y b, p d g x y true b + p d g x y false b =
    p d g x' y true b + p d g x' y false b

def Within (orth : E → E → Prop) (d : D E) : Prop :=
  ∀ g x y a b a' b', a ≠ a' ∨ b ≠ b' →
    orth (c d g x y a b) (c d g x y a' b')

structure Across (orth : E → E → Prop) (d : D E) : Prop where
  alice : ∀ g x y y' a b a' b', a ≠ a' →
    orth (c d g x y a b) (c d g x y' a' b')
  bob : ∀ g x x' y a b a' b', b ≠ b' →
    orth (c d g x y a b) (c d g x' y a' b')

section Real
variable [InnerProductSpace ℝ E]

abbrev H (d : D E) := Within (fun v w => ⟪v,w⟫ = 0) d
abbrev R (d : D E) := Across (fun v w => ⟪v,w⟫ = 0) d

def FreshA (d : D E) : Prop :=
  ∀ g y y' a b a' b', a ≠ a' →
    ⟪c d g fresh y a b, c d g fresh y' a' b'⟫ = 0

def FreshB (d : D E) : Prop :=
  ∀ g x x' a b a' b', b ≠ b' →
    ⟪c d g x fresh a b, c d g x' fresh a' b'⟫ = 0

def OldA (d : D E) : Prop :=
  ∀ g t j k, Old t → Old j → Old k → ∀ a b a' b', a ≠ a' →
    ⟪c d g t j a b, c d g t k a' b'⟫ = 0

def OldB (d : D E) : Prop :=
  ∀ g x x' j, Old j → ((Old x ∧ x' = fresh) ∨ (x = fresh ∧ Old x')) →
    ∀ a b a' b', b ≠ b' → ⟪c d g x j a b, c d g x' j a' b'⟫ = 0

/-- Six cross-context families. Equal remote settings already follow from H. -/
structure Reduced (d : D E) : Prop where
  freshA : FreshA d
  freshB : FreshB d
  oldA : OldA d
  oldB : OldB d

variable {d : D E}

theorem reduce (r : R d) : Reduced d where
  freshA g := r.alice g fresh
  freshB g x x' := r.bob g x x' fresh
  oldA g t j k _ _ _ := r.alice g t j k
  oldB g x x' j _ _ := r.bob g x x' j

theorem cellDot (h : H d) (g : Guess) (x y : Setting) (a b a' b' : Bool) :
    ⟪c d g x y a b, c d g x y a' b'⟫ = if a = a' ∧ b = b' then p d g x y a b else 0 := by
  by_cases ha : a = a'
  · subst a'
    by_cases hb : b = b'
    · subst b'
      rw [if_pos ⟨rfl, rfl⟩, real_inner_self_eq_norm_sq]
      rfl
    · rw [if_neg (fun e => hb e.2), h g x y a b a b' (.inr hb)]
  · rw [if_neg (fun e => ha e.1), h g x y a b a' b' (.inl ha)]

theorem cellTotal (h : H d) (g : Guess) (x y : Setting) (a b : Bool) :
    ⟪c d g x y a b, S d g⟫ = p d g x y a b := by
  rw [splitLeft d g x, A, row d g x y true, row d g x y false]
  cases a <;> cases b <;> simp [inner_add_right, cellDot h, p]

theorem rowMass (h : H d) (g : Guess) (x y : Setting) (a : Bool) :
    ‖left d g x a‖ ^ 2 = p d g x y a true + p d g x y a false := by
  rw [row d g x y a, norm_add_sq_real, h g x y a true a false (.inr (by decide)),
    mul_zero, add_zero]
  rfl

theorem colMass (h : H d) (g : Guess) (x y : Setting) (b : Bool) :
    ‖right d g y b‖ ^ 2 = p d g x y true b + p d g x y false b := by
  rw [col d g x y b, norm_add_sq_real, h g x y true b false b (.inl (by decide)),
    mul_zero, add_zero]
  rfl

theorem leftOrth (h : H d) (g : Guess) (x : Setting) :
    ⟪A d g x, left d g x false⟫ = 0 := by
  have hr : ∀ b b', ⟪c d g x s0 true b,c d g x s0 false b'⟫ = 0 :=
    fun b b' => h g x s0 true b false b' (.inl (by decide))
  rw [A, row d g x s0 true, row d g x s0 false]
  simp only [inner_add_left, inner_add_right, hr, add_zero]

theorem overlap (h : H d) (g : Guess) (x y : Setting) :
    ⟪A d g x,B d g y⟫ = p d g x y true true := by
  rw [A, B, row d g x y true, col d g x y true, inner_add_left, inner_add_right,
    inner_add_right, real_inner_self_eq_norm_sq, h g x y true true false true (.inl (by decide)),
    h g x y true false true true (.inr (by decide)),
    h g x y true false false true (.inr (by decide)), add_zero, add_zero, add_zero]
  rfl

theorem totalMass (h : H d) (g : Guess) (x y : Setting) :
    ‖S d g‖ ^ 2 = blockMass d g x y := by
  rw [splitLeft d g x, norm_add_sq_real, leftOrth h, mul_zero, add_zero,
    rowMass h g x y true, rowMass h g x y false]
  rfl

theorem noSignalling (h : H d) (l : Cal d) : N d where
  nonneg g x y a b := sq_nonneg _
  total x y := by
    have e := l.total x y
    unfold q at e
    unfold blockMass
    linarith only [e]
  constant g x y x' y' := by rw [← totalMass h, ← totalMass h]
  alice g x y y' a := by rw [← rowMass h, ← rowMass h]
  bob g x x' y b := by rw [← colMass h, ← colMass h]

theorem normTotal (h : H d) (l : Cal d) :
    ‖S d g3‖^2 + ‖S d g1‖^2 = 1 := by
  rw [totalMass h g3 s0 s0, totalMass h g1 s0 s0]
  exact (noSignalling h l).total _ _

theorem score (h : H d) :
    G d = (1/2) * (‖A d g3 s3‖^2 / (2/5) + ‖A d g1 s1‖^2 / (2/5)) := by
  rw [rowMass h g3 s3 s0 true, rowMass h g1 s1 s0 true]
  rfl

theorem nullBlock (h : H d) (g : Guess) (hz : S d g = 0)
    (x y : Setting) (a b : Bool) : c d g x y a b = 0 := by
  have ht := totalMass h g x y
  rw [hz, norm_zero, zero_pow (by decide : 2 ≠ 0)] at ht
  unfold blockMass p at ht
  apply norm_eq_zero.mp
  apply sq_eq_zero_iff.mp
  cases a <;> cases b <;> linarith only [ht,
    sq_nonneg ‖c d g x y true true‖, sq_nonneg ‖c d g x y true false‖,
    sq_nonneg ‖c d g x y false true‖, sq_nonneg ‖c d g x y false false‖]

end Real

section Laws
variable {d : D E}

/-- Reconstruction uses only the four supplied totals, including both zero branches. -/
theorem table (l : Cal d) (x y : Setting) :
    q d x y true true = (target x y : ℝ) / 40 ∧
    q d x y true false = (aCount x - target x y) / 40 ∧
    q d x y false true = (bCount y - target x y) / 40 ∧
    q d x y false false = (40 - aCount x - bCount y + target x y) / 40 := by
  refine ⟨l.joint _ _, ?_, ?_, ?_⟩ <;>
    linarith only [l.total x y, l.alice x y, l.bob x y, l.joint x y]

/-- The pair lists each member of J once. Its fresh value is never used. -/
def pair : Setting → Setting × Setting
  | s0 => (s0, s3)
  | s1 => (s2, s3)
  | s2 => (s1, s2)
  | s3 => (s0, s1)
  | fresh => (fresh, fresh)

theorem pairSpec (t : Setting) (ht : Old t) :
    Old (pair t).1 ∧ Old (pair t).2 ∧ (pair t).1 ≠ (pair t).2 ∧
    memberJ t (pair t).1 = 1 ∧ memberJ t (pair t).2 = 1 ∧
    ∀ j, Old j → (memberJ t j = 1 ↔ j = (pair t).1 ∨ j = (pair t).2) := by
  revert ht
  cases t <;> decide

theorem separates (j k : Setting) (hj : Old j) (hk : Old k) (hne : j ≠ k) :
    ∃ t, Old t ∧ memberJ t j = 1 ∧ memberJ t k = 0 := by
  revert hj hk hne
  cases j <;> cases k <;> decide

theorem oldJoint (l : Cal d) (t j : Setting) (ht : Old t) (hj : Old j) :
    q d t j true true = (memberJ t j : ℝ) / 5 := by
  have e : target t j = 8 * memberJ t j := by
    revert ht hj
    cases t <;> cases j <;> decide
  rw [l.joint, e, Int.cast_mul]
  norm_num
  ring

def dj (j : Setting) : ℝ := if index j < 2 then 1/2 else -(1/2)

def sumD (t : Setting) : ℝ := dj (pair t).1 + dj (pair t).2

theorem mixedX (l : Cal d) (j : Setting) (hj : Old j) :
    5 * (q d fresh j true true - q d fresh j false true) = dj j := by
  have ht : (target fresh j : ℝ) = 4 + 4 * dj j := by
    cases j <;> norm_num [Old, index, target, dj] at *
  have hb := l.bob fresh j
  rw [bCount, if_pos hj] at hb
  linarith only [l.joint fresh j, hb, ht]

theorem mixedY (l : Cal d) (t : Setting) (ht : Old t) :
    5 * (q d t fresh true true - q d t fresh true false) = -sumD t := by
  have hv : (target t fresh : ℝ) = 8 - 4 * sumD t := by
    cases t <;> norm_num [Old, index, target, memberJ, sumD, pair, dj] at *
  have ha := l.alice t fresh
  rw [aCount, if_pos ht] at ha
  linarith only [l.joint t fresh, ha, hv]

theorem freshMeans (l : Cal d) (x y : Setting) :
    (q d fresh y true true + q d fresh y true false) -
      (q d fresh y false true + q d fresh y false false) = 0 ∧
    (q d x fresh true true + q d x fresh false true) -
      (q d x fresh true false + q d x fresh false false) = 0 := by
  have ha := l.alice fresh y
  have hb := l.bob x fresh
  norm_num [aCount, bCount, index] at ha hb
  constructor
  · linarith only [ha, l.total fresh y]
  · linarith only [hb, l.total x fresh]

theorem freshCorrelation (l : Cal d) :
    (q d fresh fresh true true + q d fresh fresh false false) -
      (q d fresh fresh true false + q d fresh fresh false true) = 2/5 := by
  obtain ⟨e,f,g,k⟩ := table l fresh fresh
  rw [e, f, g, k]
  norm_num [target, aCount, bCount, index]

theorem agreeMass (l : Cal d) :
    q d fresh fresh true true + q d fresh fresh false false = 7/10 := by
  linarith only [l.total fresh fresh, freshCorrelation l]

theorem blocksZero (f : Guess → E) (hz : ‖f g3‖^2 + ‖f g1‖^2 = 0) (g : Guess) :
    f g = 0 := by
  apply norm_eq_zero.mp
  apply sq_eq_zero_iff.mp
  cases g <;> linarith only [hz, sq_nonneg ‖f g3‖, sq_nonneg ‖f g1‖]

theorem forbiddenLeft (l : Cal d) (t j : Setting) (ht : Old t) (hj : Old j)
    (e : memberJ t j = 1) (g : Guess) : c d g t j false true = 0 := by
  have hq := oldJoint l t j ht hj
  rw [e, Int.cast_one] at hq
  have hb := l.bob t j
  rw [bCount, if_pos hj] at hb
  have hz : q d t j false true = 0 := by linarith only [hq, hb]
  exact blocksZero (fun i => c d i t j false true) hz g

theorem forbiddenRight (l : Cal d) (t j : Setting) (ht : Old t) (hj : Old j)
    (e : memberJ t j = 0) (g : Guess) : c d g t j true true = 0 := by
  have hz := oldJoint l t j ht hj
  rw [e, Int.cast_zero, zero_div] at hz
  exact blocksZero (fun i => c d i t j true true) hz g

end Laws

section OldVectors
variable [InnerProductSpace ℝ E] {d : D E}

theorem aliceNorm (h : H d) (l : Cal d) (t : Setting) (ht : Old t) :
    ‖A d g3 t‖^2 + ‖A d g1 t‖^2 = 2/5 := by
  have e := l.alice t s0
  rw [aCount, if_pos ht] at e
  unfold q at e
  rw [rowMass h g3 t s0 true, rowMass h g1 t s0 true]
  linarith only [e]

theorem bobNorm (h : H d) (l : Cal d) (j : Setting) (hj : Old j) :
    ‖B d g3 j‖^2 + ‖B d g1 j‖^2 = 1/5 := by
  have e := l.bob s0 j
  rw [bCount, if_pos hj] at e
  unfold q at e
  rw [colMass h g3 s0 j true, colMass h g1 s0 j true]
  linarith only [e]

theorem oldOverlap (h : H d) (l : Cal d) (t j : Setting) (ht : Old t) (hj : Old j) :
    ⟪A d g3 t, B d g3 j⟫ + ⟪A d g1 t, B d g1 j⟫ = (memberJ t j : ℝ)/5 := by
  rw [overlap h, overlap h]
  exact oldJoint l t j ht hj

theorem oldOrth (r : OldA d) (l : Cal d) (g : Guess) (j k : Setting)
    (hj : Old j) (hk : Old k) (hne : j ≠ k) : ⟪B d g j, B d g k⟫ = 0 := by
  obtain ⟨t, ht, ej, ek⟩ := separates j k hj hk hne
  rw [B, B, col d g t j true, col d g t k true, forbiddenLeft l t j ht hj ej g,
    forbiddenRight l t k ht hk ek g, add_zero, zero_add]
  exact r g t j k ht hj hk true true false true (by decide)

/-- Each component of the difference has zero squared norm. We never
divide by a guess mass or identify the whole preparation with old B. -/
theorem decompose (h : H d) (r : OldA d) (l : Cal d) (t : Setting) (ht : Old t)
    (g : Guess) : A d g t = B d g (pair t).1 + B d g (pair t).2 := by
  obtain ⟨hj, hk, hne, ej, ek, _⟩ := pairSpec t ht
  have oj := oldOverlap h l t (pair t).1 ht hj
  have ok := oldOverlap h l t (pair t).2 ht hk
  rw [ej, Int.cast_one] at oj
  rw [ek, Int.cast_one] at ok
  apply sub_eq_zero.mp
  refine blocksZero (fun i => A d i t - (B d i (pair t).1 + B d i (pair t).2)) ?_ g
  simp only [norm_sub_sq_real, norm_add_sq_real, inner_add_right,
    oldOrth r l g3 _ _ hj hk hne, oldOrth r l g1 _ _ hj hk hne]
  linarith only [oj, ok, aliceNorm h l t ht, bobNorm h l _ hj, bobNorm h l _ hk]

end OldVectors

section Complex
variable [InnerProductSpace ℂ E] {d : D E}

abbrev ComplexH (d : D E) := Within (fun v w => inner ℂ v w = 0) d
abbrev ComplexR (d : D E) := Across (fun v w => inner ℂ v w = 0) d

local instance : InnerProductSpace ℝ E := InnerProductSpace.complexToReal

/-- Restriction changes neither the event sums nor the norm. -/
theorem realEvent (d : D E) (g : Guess) (P Q : Atom → Prop) :
    ⟪event d g P,event d g Q⟫ = (inner ℂ (event d g P) (event d g Q)).re ∧
    (inner ℂ (event d g P) (event d g P)).re = ‖event d g P‖^2 :=
  ⟨rfl, real_inner_self_eq_norm_sq (event d g P)⟩

theorem complexRestriction (h : ComplexH d) (r : ComplexR d) : H d ∧ R d := by
  have re : ∀ v w : E, inner ℂ v w = 0 → ⟪v,w⟫ = 0 := by
    intro v w e
    change (inner ℂ v w).re = 0
    rw [e, Complex.zero_re]
  exact ⟨fun g x y a b a' b' e => re _ _ (h g x y a b a' b' e),
    ⟨fun g x y y' a b a' b' e => re _ _ (r.alice g x y y' a b a' b' e),
      fun g x x' y a b a' b' e => re _ _ (r.bob g x x' y a b a' b' e)⟩⟩

end Complex

#print axioms noSignalling
#print axioms nullBlock
#print axioms table
#print axioms freshMeans
#print axioms freshCorrelation
#print axioms mixedX
#print axioms mixedY
#print axioms decompose
#print axioms realEvent
#print axioms complexRestriction

end
end Origin
