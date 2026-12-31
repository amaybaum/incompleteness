import Std

open Std Lean.Grind

namespace PhaseAndVolume

variable {R : Type} [Field R]

def add (a b : R × R) : R × R := (a.1+b.1,a.2+b.2)
def multiply (a b : R × R) : R × R := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def squaredNorm (a : R × R) : R := a.1*a.1+a.2*a.2
def amplitude : List (R × R) → R × R
  | [] => (0,0)
  | a::as => add a (amplitude as)
def recordedMass : List (List (R × R)) → R
  | [] => 0
  | as::st => squaredNorm (amplitude as) + recordedMass st
def shiftAll (phase : R × R) (st : List (List (R × R))) : List (List (R × R)) :=
  st.map (fun group => group.map (multiply phase))
def actionOffset (density volume : R) : R := -density*volume

theorem multiply_distributes (phase a b : R × R) :
    multiply phase (add a b) = add (multiply phase a) (multiply phase b) := by
  apply Prod.ext <;> simp only [multiply,add] <;> grind

theorem norm_multiply (a b : R × R) :
    squaredNorm (multiply a b) = squaredNorm a * squaredNorm b := by
  unfold multiply squaredNorm
  grind

theorem cross_term (a b : R × R) :
    squaredNorm (add a b) = squaredNorm a + squaredNorm b + 2*(a.1*b.1+a.2*b.2) := by
  unfold add squaredNorm
  grind

theorem sum_factor (phase : R × R) (group : List (R × R)) :
    amplitude (group.map (multiply phase)) = multiply phase (amplitude group) := by
  induction group with
  | nil =>
    apply Prod.ext <;> simp only [List.map_nil,amplitude,multiply] <;> grind
  | cons a as ih =>
    simp only [List.map_cons,amplitude,ih,multiply_distributes]

theorem phase_invariance (phase : R × R) (unit_norm : squaredNorm phase=1)
    (groups : List (List (R × R))) :
    recordedMass (shiftAll phase groups) = recordedMass groups := by
  unfold shiftAll
  induction groups with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons,recordedMass,sum_factor,norm_multiply,unit_norm,ih]
    grind

theorem marking_and_relative_phase :
    recordedMass [[(1/2,0),(1/2,0)]] = (1:Rat) ∧
    recordedMass [[(1/2,0),(-1/2,0)]] = (0:Rat) ∧
    recordedMass [[(1/2,0)],[(1/2,0)]] = (1/2:Rat) := by
  simp only [recordedMass,amplitude,add,squaredNorm]
  refine ⟨?_,?_,?_⟩ <;> grind

theorem volume_difference (density v0 v1 : R) :
    actionOffset density v1-actionOffset density v0= -density*(v1-v0) := by
  unfold actionOffset
  grind

theorem distinct_volumes_distinguish_offset (density v0 v1 : R)
    (source : density≠0) (varied : v1≠v0) :
    actionOffset density v1-actionOffset density v0 ≠
      actionOffset 0 v1-actionOffset 0 v0 := by
  intro same
  have z : density*(v1-v0)=0 := by unfold actionOffset at same; grind
  have inv : density*density⁻¹=1 := Field.mul_inv_cancel source
  have q := congrArg (fun x => density⁻¹*x) z
  grind

theorem phase_data_allow_distinct_volume_response (assignPhase : R → R × R)
    (unit_norm : ∀ action, squaredNorm (assignPhase action)=1)
    (density v0 v1 : R) (source : density≠0) (varied : v1≠v0) :
    (∀ v groups,
      recordedMass (shiftAll (assignPhase (actionOffset density v)) groups) =
      recordedMass (shiftAll (assignPhase (actionOffset 0 v)) groups)) ∧
    (actionOffset density v1-actionOffset density v0 ≠
      actionOffset 0 v1-actionOffset 0 v0) := by
  constructor
  · intro v groups
    rw [phase_invariance _ (unit_norm _) groups,phase_invariance _ (unit_norm _) groups]
  · exact distinct_volumes_distinguish_offset density v0 v1 source varied

#check add
#print axioms add
#check multiply
#print axioms multiply
#check squaredNorm
#print axioms squaredNorm
#check amplitude
#print axioms amplitude
#check recordedMass
#print axioms recordedMass
#check shiftAll
#print axioms shiftAll
#check actionOffset
#print axioms actionOffset
#check multiply_distributes
#print axioms multiply_distributes
#check norm_multiply
#print axioms norm_multiply
#check cross_term
#print axioms cross_term
#check sum_factor
#print axioms sum_factor
#check phase_invariance
#print axioms phase_invariance
#check marking_and_relative_phase
#print axioms marking_and_relative_phase
#check volume_difference
#print axioms volume_difference
#check distinct_volumes_distinguish_offset
#print axioms distinct_volumes_distinguish_offset
#check phase_data_allow_distinct_volume_response
#print axioms phase_data_allow_distinct_volume_response

end PhaseAndVolume
