import Region

/-!
# Connecting all table entries to the complex matrix Born rule

For the joint row r = (final measurement row) (Kraus matrix), explicitly
form r rho r* including both complex components. No pure source reduction.
-/
namespace Sequential
open Std Lean.Grind
variable {K : Type} [CommRing K]

def conjugateRow (r : Row K) : Row K := ⟨r.a,-r.b,r.c,-r.d⟩

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

def density (p : Half K) (s : V K) : Matrix2 K :=
  ⟨⟨p.h*(1+s.x), 0, p.h*s.y, -p.h*s.z⟩,
   ⟨p.h*s.y, p.h*s.z, p.h*(1-s.x), 0⟩⟩

def bornRow (p : Half K) (s : V K) (r : Row K) :=
  realP (back (density p s) r) (conjugateRow r)

theorem rowLaw (p : Half K) (s : V K) (r : Row K) :
    bornRow p s r = probability (rankOne p r) s ∧
    imagP (back (density p s) r) (conjugateRow r) = 0 := by
  have e := half p ((r.a*r.c+r.b*r.d)*s.y+(r.b*r.c-r.a*r.d)*s.z)
  simp only [bornRow, realP, imagP, conjugateRow, density, back, probability, rankOne, dot, norm2]
  grind

def born (p : Half K) (s : V K) (a : List (Matrix2 K)) (b : List (Row K)) :=
  ((wire a b).map (bornRow p s)).sum

theorem bornRows (p : Half K) (s : V K) (l : List (Row K)) :
    (l.map (bornRow p s)).sum = probability (effect p l) s := by
  induction l with
  | nil => simp only [effect, zeroE, probability, dot, List.map_nil, List.sum_nil]; grind
  | cons a l ih =>
    rw [List.map_cons, List.sum_cons, ih, effect, probAdd, (rowLaw p s a).1]

theorem operatorTable (p : Half K) (b : Device K) (c : Meter K) (s : V K) :
    probability (joint p b c).pp s = born p s b.plus c.plus ∧
    probability (joint p b c).pm s = born p s b.plus c.minus ∧
    probability (joint p b c).mp s = born p s b.minus c.plus ∧
    probability (joint p b c).mm s = born p s b.minus c.minus := by
  simp only [joint, effAt, born, bornRows, and_self]

theorem validProbability (e : Eff K) (s : V K) (hs : dot s s ≤ 1) :
    0 ≤ probability e s := by
  let a : Eff K := ⟨1,neg s,by grind,by
    simp only [neg, dot] at *
    grind⟩
  have t := cone e a
  unfold probability
  simp only [a, dot, neg] at t ⊢
  grind

theorem bornLaw (p : Half K) (b : Device K) (c : Meter K) {s : V K} (hs : dot s s ≤ 1) :
    0 ≤ born p s b.plus c.plus ∧ 0 ≤ born p s b.plus c.minus ∧
    0 ≤ born p s b.minus c.plus ∧ 0 ≤ born p s b.minus c.minus ∧
    born p s b.plus c.plus + born p s b.plus c.minus +
      (born p s b.minus c.plus + born p s b.minus c.minus) = 1 := by
  obtain ⟨a,d,e,f⟩ := operatorTable p b c s
  rw [← a,← d,← e,← f]
  exact ⟨validProbability _ s hs, validProbability _ s hs,
         validProbability _ s hs, validProbability _ s hs, jointComplete p b c s⟩

end Sequential

#print axioms Sequential.rowLaw
#print axioms Sequential.operatorTable
#print axioms Sequential.validProbability
#print axioms Sequential.bornLaw
