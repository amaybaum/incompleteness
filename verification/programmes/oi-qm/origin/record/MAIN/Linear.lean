import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.LinearCombination
/-! A closed store with a known LINEAR law protects nothing.
Store = vector space `V` over a field `F` with `N` digits, step `s ↦ A s + v t` (`v t` = what observers put in,
known to them), window digit = `c s`. There are fixed coefficients, depending on the law only, such that one running
digit, updated once per tick, foretells the window digit `N` ticks ahead, for EVERY start of the store. -/
namespace Linear
open Finset Polynomial
variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

/-- the store: start `s`, input `v t` at tick `t` -/
def store (A : V →ₗ[F] V) (v : ℕ → V) (s : V) : ℕ → V
  | 0 => s
  | t+1 => A (store A v s t) + v t

/-- two starts, same inputs: the difference moves by the pure law -/
theorem store_sub (A : V →ₗ[F] V) (v : ℕ → V) (s s' : V) :
    ∀ t, store A v s t - store A v s' t = (A ^ t) (s - s')
  | 0 => by simp [store]
  | t+1 => by
    have h := store_sub A v s s' t
    simp only [store, add_sub_add_right_eq_sub, ← map_sub, h, pow_succ', Module.End.mul_apply]

/-- Cayley and Hamilton for the window digit -/
theorem recurrence (A : V →ₗ[F] V) (c : V →ₗ[F] F) (x : V) (t : ℕ) :
    ∑ i ∈ range (Module.finrank F V + 1), A.charpoly.coeff i * c ((A ^ (t+i)) x) = 0 := by
  have h : aeval A A.charpoly = 0 := LinearMap.aeval_self_charpoly A
  rw [aeval_eq_sum_range, LinearMap.charpoly_natDegree] at h
  have h2 := congrArg (fun B : V →ₗ[F] V => c (B ((A ^ t) x))) h
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul, smul_eq_mul, LinearMap.zero_apply,
    map_zero] at h2
  rw [← h2]
  refine sum_congr rfl fun i _ => ?_
  rw [add_comm t i, pow_add, Module.End.mul_apply]

/-- the running digit after seeing `i` window digits from tick `t` on; `k` = the same window digits for the known start 0 -/
def running (p : ℕ → F) (w k : ℕ → F) (t : ℕ) : ℕ → F
  | 0 => 0
  | i+1 => running p w k t i - p i * (w (t+i) - k (t+i))

theorem running_eq (p w k : ℕ → F) (t : ℕ) : ∀ i, running p w k t i = - ∑ j ∈ range i, p j * (w (t+j) - k (t+j))
  | 0 => by simp [running]
  | i+1 => by rw [running, running_eq p w k t i, sum_range_succ]; ring

/-- **One running digit foretells the window digit**, for every start, every tick, every known input. -/
theorem one_digit (A : V →ₗ[F] V) (c : V →ₗ[F] F) (v : ℕ → V) (s : V) (t : ℕ) :
    let N := Module.finrank F V
    let w := fun t => c (store A v s t)
    let k := fun t => c (store A v 0 t)
    w (t + N) = k (t + N) + running (fun i => A.charpoly.coeff i) w k t N := by
  intro N w k
  have h := recurrence A c (s - 0) t
  have e : ∀ i, c ((A ^ (t+i)) (s - 0)) = w (t+i) - k (t+i) := fun i => by
    rw [← store_sub A v s 0 (t+i), map_sub]
  simp only [e] at h
  rw [sum_range_succ] at h
  have one : A.charpoly.coeff (Module.finrank F V) = 1 := by
    have := LinearMap.charpoly_monic A
    rw [Monic, leadingCoeff, LinearMap.charpoly_natDegree] at this
    exact this
  rw [running_eq]
  rw [one] at h
  linear_combination h
end Linear
#print axioms Linear.one_digit
#print axioms Linear.recurrence
#print axioms Linear.store_sub
