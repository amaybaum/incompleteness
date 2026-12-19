import Sphere

/-!
# The input obstruction for two complete joint laws

The tilt varies with a proposed strict excess. The theorem neither
interchanges limits and integrals nor restricts controller continuity.
-/
namespace Records
open Std Lean.Grind Classical Setting
noncomputable section

variable {X K : Type}

def sign (K : Type) [CommRing K] (b : Bool) : K := if b then 1 else -1

section Ring
variable [CommRing K] [LE K] [LT K]

/-- Four times the required cell probability. -/
def target (D V : K) (s : Vec K) (j : Setting) (b t : Bool) : K :=
  match j with
  | .path => (1 + sign K t * s.z)*(1 + sign K b * sign K t * D)
  | .cross => 1 + sign K b * D * s.z + sign K t * V * s.x

def Matches (S : Source X K) (k : Kernel S.m) (D V : K) : Prop :=
  ∀ s, UnitVec s → ∀ j b t, 4*S.prob s (k.p j b t) = target D V s j b t

omit [LE K] [LT K] in
theorem fourTargets (D V c d : K) :
    c*target D V south path true false - target D V (tilted c d) cross true true -
      c*target D V south cross true false - d*target D V east path true false =
    c-1+d*(D+V-1) := by
  simp only [target, sign, south, east, tilted, ↓reduceIte, Bool.false_eq_true]
  grind

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem Matches.test {S : Source X K} {k : Kernel S.m} {D V c d : K}
    (fit : Matches S k D V) (hc : 0 ≤ c) (hd : 0 ≤ d) (circle : c*c+d*d=1) :
    c-1+d*(D+V-1) ≤ 0 := by
  rw [← fourTargets]
  rw [← fit _ south_unit, ← fit _ (tilt_unit circle), ← fit _ south_unit, ← fit _ east_unit]
  have h := S.three k hc hd
  unfold Kernel.q Kernel.u Kernel.w at h
  grind

end Ring

variable [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem numerator (a : K) {b : K} (h : 0 < b) : b*(a/b) = a := by
  rw [Field.div_eq_mul_inv]
  have := Field.mul_inv_cancel (Preorder.ne_of_gt h)
  grind

theorem cancel {a b p : K} (hp : 0 < p) (h : p*a = p*b) : a=b := by
  have h₁ := Field.inv_mul_cancel (Preorder.ne_of_gt hp)
  grind

theorem cancelNonneg {x p : K} (hp : 0 < p) (h : 0 ≤ p*x) : 0 ≤ x := by
  by_cases hx : x < 0
  · have := OrderedRing.mul_lt_mul_of_pos_left hx hp
    grind
  grind

theorem cancelPos {x p : K} (hp : 0 < p) (h : 0 < p*x) : 0 < x := by
  by_cases hx : x ≤ 0
  · have := OrderedRing.mul_le_mul_of_nonneg_left hx (Preorder.le_of_lt hp)
    grind
  grind

theorem tiltWitness {e : K} (he : 0 < e) (bound : e ≤ 1) :
    ∃ c d : K, 0 ≤ c ∧ 0 ≤ d ∧ c*c+d*d=1 ∧ 0 < c-1+d*e := by
  let h := e/2
  have eh : 2*h=e := numerator e (by grind)
  have ph : 0 < h := by grind
  have lt : h < 1 := by grind
  have small : h*h < 1 := by
    have := OrderedRing.mul_lt_mul_of_pos_left lt ph
    grind
  let den := 1 + h*h
  have pos : 0 < den := by unfold den; have := squareNonneg h; grind
  let c := (1-h*h)/den
  let d := (2*h)/den
  have hc : den*c = 1-h*h := numerator _ pos
  have hd : den*d = 2*h := numerator _ pos
  have pc : 0 ≤ c := cancelNonneg pos (by rw [hc]; grind)
  have pd : 0 < d := cancelPos pos (by rw [hd]; grind)
  refine ⟨c,d,pc,Preorder.le_of_lt pd,?_,?_⟩
  · have dd : 0 < den*den := by
      have := OrderedRing.mul_lt_mul_of_pos_left pos pos
      grind
    apply cancel dd
    calc
      _ = (den*c)*(den*c) + (den*d)*(den*d) := by grind
      _ = _ := by rw [hc,hd]; unfold den; grind
  · have h₁ : c - 1 + d*e = d*h := by
      apply cancel pos
      calc
        _ = den*c - den + (den*d)*e := by grind
        _ = (den*d)*h := by rw [hc,hd,← eh]; unfold den; grind
        _ = _ := by grind
    rw [h₁]
    have := OrderedRing.mul_lt_mul_of_pos_left ph pd
    grind

/-- Calibration of the hemisphere device is absent from this direction. -/
theorem necessary {S : Source X K} {k : Kernel S.m} {D V : K}
    (fit : Matches S k D V) (hd : D ≤ 1) (hv : V ≤ 1) : D+V ≤ 1 := by
  by_cases h : 1 < D+V
  · obtain ⟨c,d,hc,hd',circle,bad⟩ := tiltWitness (e := D+V-1) (by grind) (by grind)
    have := fit.test hc hd' circle
    grind
  grind
end
end Records

#print axioms Records.fourTargets
#print axioms Records.Matches.test
#print axioms Records.tiltWitness
#print axioms Records.necessary
