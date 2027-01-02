import Std

/-!
The overlap optimization for three test rows after symmetrizing the
first two. Integer masses and losses can be scaled independently.
B is the XY overlap, D each of XP and YP, E the triple overlap.
-/
namespace PulseLeak

def feasible (n S B D E : Int) : Prop :=
  0 ≤ B ∧ 0 ≤ D ∧ 0 ≤ E ∧ B+D+E ≤ n ∧ 2*D+E ≤ n ∧ B+2*D+2*E=S

def minimumPair (n S : Int) := max 0 (S-n)
def minimumAll (n S : Int) := max 0 (2*S-3*n)

theorem attained (n S : Int) (hs : 0 ≤ S) (hu : S ≤ 2*n) :
    let K := minimumPair n S
    let J := minimumAll n S
    feasible n S (S-2*K) (K-J) J := by
  unfold feasible minimumPair minimumAll
  omega

theorem forced {n S B D E : Int} (h : feasible n S B D E) :
    minimumPair n S ≤ D+E ∧ minimumAll n S ≤ E := by
  unfold feasible at h
  unfold minimumPair minimumAll
  omega

def loss (b d e B D E : Int) := b*B + 2*d*D + 2*e*E

theorem optimal {n S B D E : Int} (h : feasible n S B D E)
    (b d e : Int) (h₁ : b ≤ d) (h₂ : d ≤ e) :
    let K := minimumPair n S
    let J := minimumAll n S
    loss b d e (S-2*K) (K-J) J ≤ loss b d e B D E := by
  have ⟨p,q⟩ := forced h
  have a := Int.mul_nonneg (show 0 ≤ d-b by omega)
    (show 0 ≤ D+E-minimumPair n S by omega)
  have c := Int.mul_nonneg (show 0 ≤ e-d by omega)
    (show 0 ≤ E-minimumAll n S by omega)
  have eq : S=B+2*D+2*E := h.2.2.2.2.2.symm
  have identity : loss b d e B D E -
      loss b d e (S-2*minimumPair n S) (minimumPair n S-minimumAll n S)
        (minimumAll n S) =
      2*((d-b)*(D+E-minimumPair n S)) + 2*((e-d)*(E-minimumAll n S)) := by
    unfold loss
    grind
  dsimp only
  omega

theorem bit_optimal {n S B D E : Int} (h : feasible n S B D E)
    (b e : Int) (he : e ≤ b) :
    e*S ≤ loss b b e B D E := by
  have hb : 0 ≤ B+2*D := by unfold feasible at h; omega
  have := Int.mul_nonneg (show 0 ≤ b-e by omega) hb
  have eq : S=B+2*D+2*E := h.2.2.2.2.2.symm
  have identity : loss b b e B D E - e*S = (b-e)*(B+2*D) := by
    unfold loss
    grind
  omega

theorem bit_attained (n S : Int) (hs : 0 ≤ S) (hu : S ≤ 2*n) :
    feasible (2*n) (2*S) 0 0 S := by
  unfold feasible
  omega

end PulseLeak
#print axioms PulseLeak.attained
#print axioms PulseLeak.forced
#print axioms PulseLeak.optimal
#print axioms PulseLeak.bit_optimal
#print axioms PulseLeak.bit_attained
