import StrengthBox
import Tilted

/-!
# Converse for the two-reader sharpness region

Only the scalar existence hypotheses of the upper proof are used.
Each setting of each leaf has twice its squared first length equal to Q.
The common-seed mixture has depth three and a single square source.
-/
namespace Sequential
namespace Converse
open Std Lean.Grind

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem zCoordinate (j : Four K) : zPart j = (axis j).x := by
  simp only [zPart,axis,comb]
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem xCoordinate (j : Four K) : xPart j = (axis j).y := by
  simp only [xPart,axis,comb]
  grind

theorem allCorners (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K) :
    Corners p r := by
  intro b t a c small aa cc
  obtain ⟨k,l,s,u,left,right,sa,ua,uc,sc⟩ := chooseFour rt iv p r small aa cc
  have h00 := jointComplete p k.device (lamp s)
  have h01 := jointComplete p k.device (lamp u)
  have h10 := jointComplete p l.device (lamp s)
  have h11 := jointComplete p l.device (lamp u)
  refine Fixed.trial k.device l.device (lamp s) (lamp u) _ _ _ ?_ ?_ ?_ ?_ ?_ ?_
  · exact ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
  · intro w
    simp only [sizeSq,left,dot]
    grind
  · intro w
    simp only [sizeSq,right,dot]
    grind
  · have e := squareRates r h01 h10 (a:=b)
      (by rw [zCoordinate,left]) (by rw [xCoordinate,right])
    rw [marg0 (squareSource r) p k.device (lamp s) (lamp u),
        marg1 (squareSource r) p l.device (lamp u) (lamp s)]
    grind
  · exact squareRates r (flipped _ h00) (flipped _ h11)
      ((zCoordinate _).trans sa) ((xCoordinate _).trans ua)
  · have e := squareRates r (flipped _ h10) (flipped _ h01)
      ((zCoordinate _).trans sc) ((xCoordinate _).trans uc)
    grind

/-- Arbitrary fixed choices of half and square-source setup work. -/
theorem fixedIff (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K)
    (B S X Q : K) : Fixed p r Q 3 B S X ↔ InRegion B S X Q := by
  exact ⟨fun h => sharpness rt iv h.measured, fromCorners rt iv (allCorners rt iv p r)⟩

end Converse

open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

/-- Every feasible point has a common-strength implementation with
a fixed square source and at most eight positive-weight leaves. -/
theorem commonStrength (rt : Roots K) (iv : Inverses K) (B S X Q : K) :
    (∃ p : Half K, ∃ r : Setup K, Converse.Fixed p r Q 3 B S X) ↔
    squared B+squared X ≤ 2 ∧ squared S ≤ 2 ∧
    squared B ≤ Q ∧ Q ≤ 2 ∧ squared S+squared X+Q ≤ 4 := by
  constructor
  · rintro ⟨p,r,h⟩
    exact sharpness rt iv h.measured
  intro h
  obtain ⟨p,r,_⟩ := baseExists rt iv
  exact ⟨p,r,(Converse.fixedIff rt iv p r B S X Q).2 h⟩

/-- Raw successes B,S,X and sum Q of squared first lengths, averaged
over the common seed. No circuit feasibility hypothesis is required. -/
theorem sharpnessIff (rt : Roots K) (iv : Inverses K) (B S X Q : K) :
    Measured K B S X Q ↔
    squared B+squared X ≤ 2 ∧ squared S ≤ 2 ∧
    squared B ≤ Q ∧ Q ≤ 2 ∧ squared S+squared X+Q ≤ 4 := by
  refine ⟨sharpness rt iv,?_⟩
  intro h
  obtain ⟨_,_,e⟩ := (commonStrength rt iv B S X Q).2 h
  exact e.measured

end Sequential

#print axioms Sequential.Converse.allCorners
#print axioms Sequential.Converse.fixedIff
#print axioms Sequential.commonStrength
#print axioms Sequential.sharpnessIff
