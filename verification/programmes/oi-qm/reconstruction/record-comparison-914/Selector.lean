import Incoming

/-!
# The constructive direction

The three routes are sampled before the choice. On the first route,
store a sharp axial answer. On the second, keep the signal after a fair
first sign. On the third, keep its path response after a fair first sign.
Fresh fair late answers are used for the cross reads on routes one and
three. Neither zero selector weights nor empty first rows require division.
-/
namespace Records
open Std Lean.Grind Classical Setting
noncomputable section
variable {X K : Type}

namespace Source
section Sharp
variable [CommRing K] [LE K] [LT K] (S : Source X K)

def read (n : Vec K) (b : Bool) (i : X) :=
  if b then S.H n i else 1 - S.H n i

theorem read_ok (n : Vec K) (b : Bool) : S.m.ok (S.read n b) := by
  cases b
  · exact S.m.sub (S.m.const 1) (S.hok n)
  · exact S.hok n

theorem read_sum (n : Vec K) (i : X) : S.read n true i + S.read n false i = 1 := by
  simp only [read, Bool.false_eq_true, ↓reduceIte]
  grind

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem read_nonneg (n : Vec K) (b : Bool) (i : X) : 0 ≤ S.read n b i := by
  unfold read H
  have := hit_binary (dot n (S.dir i))
  grind

theorem read_value (cal : S.Calibrated) {s n : Vec K}
    (hs : UnitVec s) (hn : UnitVec n) (b : Bool) :
    2*S.prob s (S.read n b) = 1+sign K b * dot s n := by
  have p := cal s n hs hn
  cases b
  · change 2*S.prob s (fun i => 1-S.H n i) = _
    rw [S.prob_sub _ (S.m.const 1) (S.hok n), S.mass hs]
    simp only [sign, Bool.false_eq_true, ↓reduceIte]
    grind
  · change 2*S.prob s (S.H n) = _
    simp only [sign, ↓reduceIte]
    grind

end Sharp

variable [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
  (S : Source X K)

def sameBit (K : Type) [Field K] (b t : Bool) : K := if b = t then 1 else 0

/-- The path expression combines two identical fair-first routes. -/
def cells (D V : K) (j : Setting) (b t : Bool) (i : X) : K :=
  match j with
  | .path => (D*sameBit K b t + (1-D)*(1/2)) * S.read axial t i
  | .cross => (D*(1/2))*S.read axial b i + (V*(1/2))*S.read east t i +
      (1-D-V)*(1/2)*(1/2)

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem routes (D V : K) (b t : Bool) (i : X) :
    S.cells D V path b t i =
      D*(S.read axial b i * sameBit K b t) + V*((1/2)*S.read axial t i) +
      (1-D-V)*((1/2)*S.read axial t i) ∧
    S.cells D V cross b t i =
      D*(S.read axial b i*(1/2)) + V*((1/2)*S.read east t i) +
      (1-D-V)*((1/2)*(1/2)) := by
  simp only [cells, sameBit]
  by_cases h : b=t
  · subst t
    grind
  · grind

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem cells_ok (D V : K) (j : Setting) (b t : Bool) : S.m.ok (S.cells D V j b t) := by
  cases j
  · exact S.m.smul _ (S.read_ok axial t)
  · exact S.m.add (S.m.add (S.m.smul _ (S.read_ok axial b))
      (S.m.smul _ (S.read_ok east t))) (S.m.const _)

theorem cells_pos {D V : K} (hd : 0 ≤ D) (hv : 0 ≤ V) (h : D+V ≤ 1)
    (j : Setting) (b t : Bool) (i : X) : 0 ≤ S.cells D V j b t i := by
  have half : 0 ≤ (1/2 : K) := by have := numerator (1:K) (b := 2) (by grind); grind
  have rem : 0 ≤ 1-D-V := by grind
  cases j
  · rw [(S.routes D V b t i).1]
    have p := nonnegMul half (S.read_nonneg axial t i)
    have := nonnegMul hd (nonnegMul (S.read_nonneg axial b i)
      (show 0 ≤ sameBit K b t by grind [sameBit]))
    have := nonnegMul hv p
    have := nonnegMul rem p
    grind
  · rw [(S.routes D V b t i).2]
    have := nonnegMul hd (nonnegMul (S.read_nonneg axial b i) half)
    have := nonnegMul hv (nonnegMul half (S.read_nonneg east t i))
    have := nonnegMul rem (nonnegMul half half)
    grind

theorem cells_row (D V : K) (j : Setting) (b : Bool) (i : X) :
    S.cells D V j b true i + S.cells D V j b false i =
      D*S.read axial b i + (1-D)*(1/2) := by
  have := S.read_sum axial i
  have := S.read_sum east i
  have := numerator (1:K) (b := 2) (by grind)
  cases j <;> cases b <;> simp only [cells, sameBit, Bool.false_eq_true,
    Bool.true_eq_false, ↓reduceIte] <;> grind

def selector {D V : K} (hd : 0 ≤ D) (hv : 0 ≤ V) (h : D+V ≤ 1) : Kernel S.m where
  p := S.cells D V
  ok := S.cells_ok D V
  pos := S.cells_pos hd hv h
  full := by
    intro j i
    rw [S.cells_row, S.cells_row]
    have := S.read_sum axial i
    have := numerator (1:K) (b := 2) (by grind)
    grind
  committed := by
    intro b i
    rw [S.cells_row, S.cells_row]

theorem selector_exact (cal : S.Calibrated) {D V : K}
    (hd : 0 ≤ D) (hv : 0 ≤ V) (h : D+V ≤ 1) :
    Matches S (S.selector hd hv h) D V := by
  intro s hs j b t
  change 4*S.prob s (S.cells D V j b t) = _
  have half := numerator (1:K) (b := 2) (by grind)
  cases j
  · unfold cells
    rw [S.prob_scale s _ (S.read_ok axial t)]
    have ht := S.read_value cal hs axial_unit t
    cases b <;> cases t <;>
      simp only [target, dot, axial, sign, sameBit, Bool.false_eq_true,
        Bool.true_eq_false, ↓reduceIte] at * <;> grind
  · unfold cells
    rw [S.prob_add _ (S.m.add (S.m.smul _ (S.read_ok axial b))
          (S.m.smul _ (S.read_ok east t))) (S.m.const _),
        S.prob_add _ (S.m.smul _ (S.read_ok axial b)) (S.m.smul _ (S.read_ok east t)),
        S.prob_scale _ _ (S.read_ok axial b), S.prob_scale _ _ (S.read_ok east t),
        S.prob_const hs]
    have hb := S.read_value cal hs axial_unit b
    have ht := S.read_value cal hs east_unit t
    simp only [dot, axial, east, target] at hb ht ⊢
    grind

theorem region (cal : S.Calibrated) {D V : K} (hd : 0 ≤ D) (hv : 0 ≤ V)
    (d1 : D ≤ 1) (v1 : V ≤ 1) :
    (∃ k : Kernel S.m, Matches S k D V) ↔ D+V ≤ 1 := by
  constructor
  · rintro ⟨k, fit⟩
    exact necessary fit d1 v1
  · intro h
    exact ⟨S.selector hd hv h, S.selector_exact cal hd hv h⟩
end Source
end
end Records

#print axioms Records.Source.routes
#print axioms Records.Source.cells_row
#print axioms Records.Source.selector
#print axioms Records.Source.selector_exact
#print axioms Records.Source.region
