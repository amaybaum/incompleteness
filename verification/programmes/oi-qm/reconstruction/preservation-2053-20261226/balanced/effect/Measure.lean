import TritReadout
/-! Gram-positive real-linear readout of an arbitrary disjoint mask. -/
open Lean.Grind Std Join T9Mask Quantum Scope Contraction TritReadout
open T9 (Layout Vec)
namespace Measure
variable {R J : Type} [Field R]

def selectX (i : Z) (M : Mat R (Z × J)) : Mat R J :=
  pullback (fun j => (i,j)) M

theorem goodX (i : Z) : Good (selectX (R:=R) (J:=J) i) :=
  pullback_good (fun j => (i,j))

theorem selectX_tens (r h : R) (i x y : Z) (B : Mat R J) :
    selectX i (tens (atom r h x y) B) = scale (keep ((Mark.x i).pass x y) 1) B := by
  funext u v
  simp only [selectX,pullback,tens,readX,mul,scale]
  congr 1 <;> grind

theorem scale_keep (a b : Bool) (M : Mat R J) :
    scale (keep a 1) (scale (keep b 1) M) = scale (keep (a && b) 1) M := by
  funext i j
  cases a <;> cases b <;> simp [scale,keep] <;> grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem normalization (r : R) (hr : r*r=3) : 3*(r⁻¹*r⁻¹)=1 := by
  have hn : r ≠ 0 := by grind
  have e := congrArg (fun x : R => x*x) (Field.mul_inv_cancel hn)
  rw [← hr]
  grind

theorem leaf (r h : R) (hr : r*r=3) (hh : h+h=1) (m : Mark) (J : Type) :
    ∃ F : Mat R (Z × J) → Mat R J, Good F ∧
      ∀ x y B, F (tens (atom r h x y) B) = scale (keep (m.pass x y) 1) B := by
  cases m with
  | x i => exact ⟨_, goodX i, selectX_tens r h i⟩
  | skip =>
    refine ⟨_, ((goodX 0).sum (goodX 1)).sum (goodX 2), ?_⟩
    intro x y B
    simp only [selectX_tens]
    funext i j
    simp only [plus,add,scale,keep_x]
    rcases cases3 x with rfl | rfl | rfl <;> simp [Mark.pass,keep] <;> grind
  | y j =>
    refine ⟨_, contract_good [0,1,2] (bra r h r⁻¹ j), ?_⟩
    intro x y B
    funext u v
    rw [contract_tens,readY r h _ hr hh (normalization r hr)]
    simp only [mul,scale]
    congr 1 <;> grind

/-- The other tensor factor can be arbitrary. This permits iterating the maps
    on dependent products of layouts without assuming a separable input. -/
theorem act (r h : R) (hr : r*r=3) (hh : h+h=1) (a : Layout) (m : Mask a) (J : Type) :
    ∃ F : Mat R (Vec a × J) → Mat R J, Good F ∧
      ∀ x y B, F (tens (base r h a x y) B) = scale (keep (meets a m x y) 1) B := by
  induction a generalizing J with
  | empty =>
    refine ⟨_, pullback_good (fun i : J => ((),i)), ?_⟩
    intro x y B
    funext i j
    simp only [pullback,tens,base,meets,keep,↓reduceIte,mul,scale]
    congr 1 <;> grind
  | single => exact leaf r h hr hh m J
  | fork a b ih jh =>
    obtain ⟨F,hf,eqf⟩ := ih m.1 (Vec b × J)
    obtain ⟨G,hg,eqg⟩ := jh m.2 J
    refine ⟨_, (hg.comp hf).comp
      (pullback_good (fun p : Vec a × Vec b × J => ((p.1,p.2.1),p.2.2))), ?_⟩
    intro x y B
    rw [base,Contraction.assoc,eqf,hg.mapsScale,eqg,scale_keep,meets]

theorem detect (r h : R) (hr : r*r=3) (hh : h+h=1) (a : Layout) (m : Mask a) :
    ∃ f : Mat R (Vec a) → R, Lin f ∧ (∀ M, Gram M → 0 ≤ f M) ∧
      (∀ x y, f (base r h a x y) = keep (meets a m x y) 1) := by
  obtain ⟨F,hf,eqf⟩ := act r h hr hh a m Unit
  let G := fun M : Mat R (Vec a) => F (pullback Prod.fst M)
  have hg : Good G := hf.comp (pullback_good Prod.fst)
  refine ⟨fun M => (G M () ()).1, ⟨?_, ?_⟩, fun M p => diagonal (hg.mapsGram M p) (), ?_⟩
  · intro M N
    rw [hg.mapsPlus]
    rfl
  · intro c M
    rw [hg.mapsScale]
    rfl
  · intro x y
    have unit (M : Mat R (Vec a)) :
        pullback (J:=Vec a × Unit) Prod.fst M = tens M (fun _ _ => (1,0)) := by
      funext i j
      simp only [pullback,tens,mul]
      congr 1 <;> grind
    simp only [G,unit,eqf,scale,Semiring.mul_one]

#print axioms detect
end Measure
