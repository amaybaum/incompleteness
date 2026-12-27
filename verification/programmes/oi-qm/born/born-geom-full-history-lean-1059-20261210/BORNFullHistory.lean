import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Logic.Function.Iterate

/-! # Preparation equivalence for periodic passive records

The finite record laws are pushforwards of preparation weights. A full-period word suffices
for every fixed schedule when the update has the specified period on the carrier. Mutual
linear recovery of the word law and the preparation signature then identifies their fibres.
-/

open scoped Matrix

namespace BORNFullHistory

section Linear

variable {R X Y Z : Type*} [Field R]
  [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y] [AddCommGroup Z] [Module R Z]

/-- A linear record law factors through the realized signatures exactly when it vanishes on
    their kernel. The range formulation needs no extension onto unattained signatures. -/
theorem factorsThroughRange_iff (M : X →ₗ[R] Y) (H : X →ₗ[R] Z) :
    (∃ K : M.range →ₗ[R] Z, K.comp M.rangeRestrict = H) ↔ M.ker ≤ H.ker := by
  constructor
  · rintro ⟨K, hK⟩ x hx
    have hz : M.rangeRestrict x = 0 := Subtype.ext (LinearMap.mem_ker.mp hx)
    apply LinearMap.mem_ker.mpr
    rw [← hK, LinearMap.comp_apply, hz, map_zero]
  · intro h
    refine ⟨(M.ker.liftQ H h).comp M.quotKerEquivRange.symm.toLinearMap, ?_⟩
    apply LinearMap.ext
    intro x
    change M.ker.liftQ H h (M.quotKerEquivRange.symm
      ⟨M x, LinearMap.mem_range_self M x⟩) = H x
    rw [LinearMap.quotKerEquivRange_symm_apply_image]
    rfl

/-- Two mutually recoverable linear signatures have the same kernel. -/
theorem ker_eq_of_mutual_factorization {M : X →ₗ[R] Y} {H : X →ₗ[R] Z}
    {K : Y →ₗ[R] Z} {L : Z →ₗ[R] Y}
    (hH : H = K.comp M) (hM : M = L.comp H) : M.ker = H.ker := by
  apply le_antisymm
  · intro x hx
    apply LinearMap.mem_ker.mpr
    rw [hH, LinearMap.comp_apply, LinearMap.mem_ker.mp hx, map_zero]
  · intro x hx
    apply LinearMap.mem_ker.mpr
    rw [hM, LinearMap.comp_apply, LinearMap.mem_ker.mp hx, map_zero]

/-- Equality of the two kernels identifies the fibres on arbitrary preparation weights. -/
theorem apply_eq_iff_of_mutual_factorization {M : X →ₗ[R] Y} {H : X →ₗ[R] Z}
    {K : Y →ₗ[R] Z} {L : Z →ₗ[R] Y}
    (hH : H = K.comp M) (hM : M = L.comp H) (x y : X) :
    M x = M y ↔ H x = H y := by
  calc
    M x = M y ↔ x - y ∈ M.ker := by rw [LinearMap.mem_ker, map_sub, sub_eq_zero]
    _ ↔ x - y ∈ H.ker := by rw [ker_eq_of_mutual_factorization hH hM]
    _ ↔ H x = H y := by rw [LinearMap.mem_ker, map_sub, sub_eq_zero]

end Linear

section Matrices

variable {R : Type*} [Field R]

/-- A deterministic record map sends each source weight to its unique record. -/
def recordMatrix {S T : Type*} [DecidableEq T] (f : S → T) : Matrix T S R :=
  Matrix.of fun t s => if f s = t then 1 else 0

/-- Applying a deterministic map to records composes their finite pushforwards. -/
theorem recordMatrix_comp {S T U : Type*} [Fintype T] [DecidableEq T] [DecidableEq U]
    (g : S → T) (h : T → U) :
    (recordMatrix (R := R) (h ∘ g)) = recordMatrix h * recordMatrix g := by
  ext u s
  rw [Matrix.mul_apply]
  simp only [recordMatrix, Matrix.of_apply, Function.comp_apply]
  rw [Finset.sum_eq_single (g s)]
  · simp
  · intro b _ hne
    simp [Ne.symm hne]
  · simp

/-- Finite matrices inherit the kernel and fibre result from their linear maps. -/
theorem matrix_ker_eq {I Mrow Hrow : Type*} [Fintype I] [Fintype Mrow] [Fintype Hrow]
    {M : Matrix Mrow I R} {H : Matrix Hrow I R} {K : Matrix Hrow Mrow R}
    {L : Matrix Mrow Hrow R} (hH : H = K * M) (hM : M = L * H) :
    M.mulVecLin.ker = H.mulVecLin.ker := by
  apply ker_eq_of_mutual_factorization (K := K.mulVecLin) (L := L.mulVecLin)
  · exact (congrArg Matrix.mulVecLin hH).trans (Matrix.mulVecLin_mul K M)
  · exact (congrArg Matrix.mulVecLin hM).trans (Matrix.mulVecLin_mul L H)

/-- Mutual recovery identifies the weights with the same matrix output. -/
theorem matrix_apply_eq_iff {I Mrow Hrow : Type*} [Fintype I] [Fintype Mrow] [Fintype Hrow]
    {M : Matrix Mrow I R} {H : Matrix Hrow I R} {K : Matrix Hrow Mrow R}
    {L : Matrix Mrow Hrow R} (hH : H = K * M) (hM : M = L * H) (x y : I → R) :
    M.mulVec x = M.mulVec y ↔ H.mulVec x = H.mulVec y := by
  exact apply_eq_iff_of_mutual_factorization
    ((congrArg Matrix.mulVecLin hH).trans (Matrix.mulVecLin_mul K M))
    ((congrArg Matrix.mulVecLin hM).trans (Matrix.mulVecLin_mul L H)) x y

end Matrices

section Schedules

variable {S A : Type*}

/-- A fixed list of times reads an unmodified trajectory from its common start. -/
def scheduleRecord (F : S → S) (vis : S → A) {n : ℕ} (times : Fin n → ℕ)
    (s : S) : Fin n → A :=
  fun i => vis ((F^[times i]) s)

/-- The index projection that reads a fixed schedule from an ordered period word. -/
def periodProjection {p n : ℕ} (hp : 0 < p) (times : Fin n → ℕ)
    (word : Fin p → A) : Fin n → A :=
  fun i => word ⟨times i % p, Nat.mod_lt _ hp⟩

private theorem iterate_eq_mod (F : S → S) {p : ℕ} (hperiod : F^[p] = id) (n : ℕ) :
    F^[n] = F^[n % p] := by
  calc
    F^[n] = F^[n % p + p * (n / p)] := congrArg (fun k => F^[k]) (Nat.mod_add_div n p).symm
    _ = F^[n % p] := by
      rw [Function.iterate_add, Function.iterate_mul, hperiod]
      simp

/-- Every fixed schedule record is a projection of one period word. -/
theorem scheduleRecord_factor (F : S → S) (vis : S → A) {p n : ℕ}
    (hp : 0 < p) (hperiod : F^[p] = id) (times : Fin n → ℕ) :
    scheduleRecord F vis times =
      periodProjection hp times ∘ scheduleRecord F vis (fun i : Fin p => (i : ℕ)) := by
  funext s i
  change vis ((F^[times i]) s) = vis ((F^[times i % p]) s)
  rw [iterate_eq_mod F hperiod]

variable [Fintype S] [Fintype A] [DecidableEq A]
variable {R I Q : Type*} [Field R] [Fintype I] [Fintype Q]

omit [Fintype I] in
/-- A scheduled record law is the pushforward of the complete period law. The columns of
    `inputs` are weights on carrier states, one column per preparation. -/
theorem scheduleLaw_factor (F : S → S) (vis : S → A) {p n : ℕ}
    (hp : 0 < p) (hperiod : F^[p] = id) (times : Fin n → ℕ) (inputs : Matrix S I R) :
    recordMatrix (scheduleRecord F vis times) * inputs =
      recordMatrix (periodProjection hp times) *
        (recordMatrix (scheduleRecord F vis (fun i : Fin p => (i : ℕ))) * inputs) := by
  rw [scheduleRecord_factor F vis hp hperiod times, recordMatrix_comp, Matrix.mul_assoc]

/-- The signature distinguishes exactly the preparation weights distinguishable by all
    finite fixed passive schedules when it and the period law recover each other. -/
theorem fixed_schedule_equivalence (F : S → S) (vis : S → A) {p : ℕ}
    (hp : 0 < p) (hperiod : F^[p] = id) (inputs : Matrix S I R)
    (M : Matrix Q I R) (K : Matrix (Fin p → A) Q R) (L : Matrix Q (Fin p → A) R)
    (hH : recordMatrix (scheduleRecord F vis (fun i : Fin p => (i : ℕ))) * inputs = K * M)
    (hM : M = L * (recordMatrix (scheduleRecord F vis (fun i : Fin p => (i : ℕ))) * inputs))
    (x y : I → R) :
    M.mulVec x = M.mulVec y ↔ ∀ n (times : Fin n → ℕ),
      (recordMatrix (scheduleRecord F vis times) * inputs).mulVec x =
        (recordMatrix (scheduleRecord F vis times) * inputs).mulVec y := by
  constructor
  · intro hxy n times
    have hword := (matrix_apply_eq_iff hH hM x y).mp hxy
    simp only [scheduleLaw_factor F vis hp hperiod times inputs, ← Matrix.mulVec_mulVec, hword]
  · intro hxy
    exact (matrix_apply_eq_iff hH hM x y).mpr (hxy p (fun i : Fin p => (i : ℕ)))

end Schedules

end BORNFullHistory

#print axioms BORNFullHistory.factorsThroughRange_iff
#print axioms BORNFullHistory.ker_eq_of_mutual_factorization
#print axioms BORNFullHistory.fixed_schedule_equivalence
