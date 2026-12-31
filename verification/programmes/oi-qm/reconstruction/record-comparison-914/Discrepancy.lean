import Sectors

/-! # Three different finite comparisons at D = 4/5, V = 3/5 -/
namespace Records
open Std Lean.Grind Classical Setting
noncomputable section
variable {X K : Type} [Field K]

def required (c d : K) : Five K :=
  ⟨target (4/5) (3/5) (tilted c d) cross true true / 4,
   target (4/5) (3/5) (tilted c (-d)) cross true false / 4,
   target (4/5) (3/5) east path true false / 4,
   target (4/5) (3/5) west path true false / 4,
   target (4/5) (3/5) south path true false / 4⟩

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem reference :
    required (12/13:K) (5/13) = ⟨1/130,1/130,1/20,1/20,1/10⟩ := by
  simp only [required, target, sign, south, east, west, tilted, Bool.false_eq_true, ↓reduceIte]
  congr 1 <;> grind

theorem coefficients :
    (required (12/13:K) (5/13)).gap (12/13) (5/13) = 1/26 ∧
    (2+2*(5/13)+12/13:K) = 48/13 ∧
    (required (35/37:K) (12/37)).gap (35/37) (12/37) = 7/185 ∧
    (2+2*(12/37)+35/37:K) = 133/37 := by
  rw [reference]
  simp only [required, target, sign, south, east, west, tilted, Bool.false_eq_true,
    ↓reduceIte, Five.gap]
  grind

theorem directions :
    UnitVec (tilted (12/13:K) (5/13)) ∧ UnitVec (tilted (12/13:K) (-(5/13))) ∧
    UnitVec (tilted (35/37:K) (12/37)) ∧ UnitVec (tilted (35/37:K) (-(12/37))) := by
  refine ⟨tilt_unit ?_,tilt_unit ?_,tilt_unit ?_,tilt_unit ?_⟩ <;> grind

namespace Source
variable (S : Source X K) (k : Kernel S.m) {e : K}

theorem lower96
    (err : (S.five k (12/13) (5/13)).within (required (12/13) (5/13)) e) :
    1/96 ≤ e := by
  have h := Five.bound (by grind) (by grind) (S.five_le k (by grind)) err
  rw [(coefficients (K := K)).1, (coefficients (K := K)).2.1] at h
  grind

theorem changed95
    (err : (S.five k (35/37) (12/37)).within (required (35/37) (12/37)) e) :
    1/95 ≤ e := by
  have h := Five.bound (by grind) (by grind) (S.five_le k (by grind)) err
  rw [(coefficients (K := K)).2.2.1, (coefficients (K := K)).2.2.2] at h
  grind

theorem three168
    (u : magnitude (S.prob (tilted (12/13) (5/13)) k.u -
      (required (12/13) (5/13)).u) ≤ e)
    (w : magnitude (S.prob south k.w - target (4/5) (3/5) south cross true false/4) ≤ e)
    (x : magnitude (S.prob east k.q - (required (12/13) (5/13)).east) ≤ e)
    (q : magnitude (S.prob south k.q - (required (12/13) (5/13)).south) ≤ e) :
    1/168 ≤ e := by
  have h := S.three k (c := 12/13) (d := 5/13) (by grind) (by grind)
  rw [reference] at u x q
  have eq : target (4/5:K) (3/5) south cross true false / 4 = 1/20 := by
    simp only [target, south, sign, Bool.false_eq_true, ↓reduceIte]
    grind
  rw [eq] at w
  grind [magnitude]

end Source
end
end Records

#print axioms Records.reference
#print axioms Records.coefficients
#print axioms Records.directions
#print axioms Records.Source.lower96
#print axioms Records.Source.changed95
#print axioms Records.Source.three168
