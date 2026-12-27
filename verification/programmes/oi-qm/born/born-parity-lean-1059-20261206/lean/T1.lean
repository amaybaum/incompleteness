import Mathlib

/-!
# BORN-PARITY-LEAN, target 1: T1 (no-go under the Weil-covariant identification)

Two kernel statements.

* `readable_pair`: for the second-order update `(p, c) ↦ (c, F c - p)` with any drive `F` and any
  period `P > 0`, the current slice read `P - 1` steps later is the previous slice, so on every
  preparation that fixes site `j` both `c_j` (at `t = 0`) and `p_j` (at `t = P - 1`) are read
  deterministically.
* `no_common_eigenvector`: injective endomorphisms `Z`, `X` of a vector space with
  `Z X = ζ X Z`, `ζ ≠ 1`, have no common eigenvector.

Under HW the readouts of `c_j` and `p_j` are the eigenprojections of `W(c_j)` and `W(p_j)`, which
satisfy that relation; a state with both outcomes deterministic would be supported on a common
eigenvector. That link is the paper step of T1.
-/

namespace BornParity

variable {ι Q : Type*} [AddCommGroup Q]

/-- One step of the second-order update: `(p, c) ↦ (c, F c - p)` at every site. -/
def step (F : (ι → Q) → (ι → Q)) (x : ι → Q × Q) : ι → Q × Q :=
  fun i => ((x i).2, F (fun j => (x j).2) i - (x i).1)

/-- Current slice. -/
def cur (x : ι → Q × Q) : ι → Q := fun i => (x i).2

/-- Previous slice. -/
def prev (x : ι → Q × Q) : ι → Q := fun i => (x i).1

theorem cur_eq_prev_of_step (F : (ι → Q) → (ι → Q)) (x y : ι → Q × Q) (h : step F y = x) :
    cur y = prev x := by
  subst h; rfl

/-- With period `P`, the current slice at time `P - 1` is the previous slice at time `0`. -/
theorem cur_iterate_pred (F : (ι → Q) → (ι → Q)) (P : ℕ) (hP : 0 < P)
    (hper : ∀ x, (step F)^[P] x = x) (x : ι → Q × Q) :
    cur ((step F)^[P - 1] x) = prev x := by
  obtain ⟨k, rfl⟩ : ∃ k, P = k + 1 := ⟨P - 1, by omega⟩
  apply cur_eq_prev_of_step F
  have h := hper x
  rw [Function.iterate_succ_apply'] at h
  simpa using h

/-- T1, readable pair: on two configurations that agree at site `j`, the readout of component
`j` agrees at `t = 0` (it is `c_j`) and at `t = P - 1` (it is `p_j`). -/
theorem readable_pair (F : (ι → Q) → (ι → Q)) (P : ℕ) (hP : 0 < P)
    (hper : ∀ x, (step F)^[P] x = x) (x x' : ι → Q × Q) (j : ι) (hj : x j = x' j) :
    cur x j = cur x' j ∧ cur ((step F)^[P - 1] x) j = cur ((step F)^[P - 1] x') j := by
  refine ⟨by simp [cur, hj], ?_⟩
  rw [cur_iterate_pred F P hP hper, cur_iterate_pred F P hP hper]
  simp [prev, hj]

/-- T1, Weyl step: no common eigenvector for a pair with `Z X = ζ X Z`, `ζ ≠ 1`. -/
theorem no_common_eigenvector {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    (Z X : Module.End K V) (ζ : K) (hζ : ζ ≠ 1) (hZX : Z * X = ζ • (X * Z))
    (hZ : Function.Injective Z) (hX : Function.Injective X)
    (v : V) (hv : v ≠ 0) (a b : K) (hZv : Z v = a • v) (hXv : X v = b • v) : False := by
  have h1 : (Z * X) v = (b * a) • v := by
    simp [Module.End.mul_apply, hXv, hZv, smul_smul]
  have h2 : (ζ • (X * Z)) v = (ζ * (a * b)) • v := by
    simp [Module.End.mul_apply, hXv, hZv, smul_smul]
  rw [hZX] at h1
  rw [h1] at h2
  have h3 : ((b * a) - ζ * (a * b)) • v = 0 := by rw [sub_smul, h2, sub_self]
  rcases smul_eq_zero.mp h3 with h4 | h4
  · have h5 : (a * b) * (1 - ζ) = 0 := by linear_combination h4
    rcases mul_eq_zero.mp h5 with h6 | h6
    · rcases mul_eq_zero.mp h6 with h7 | h7
      · exact hv (hZ (by rw [hZv, h7, zero_smul, map_zero]))
      · exact hv (hX (by rw [hXv, h7, zero_smul, map_zero]))
    · exact hζ (by linear_combination -h6)
  · exact hv h4

end BornParity

#print axioms BornParity.readable_pair
#print axioms BornParity.no_common_eigenvector
