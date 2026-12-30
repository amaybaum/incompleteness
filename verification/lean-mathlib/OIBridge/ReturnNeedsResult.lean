import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Returning a laboratory to its initial state

`Ω` : microstates of everything.  At an intermediate time the laboratory is in the state `lab ω`, and a result `y ω` is held there:
`y ω = d (lab ω)`.  `c ω` : everything that acts on the laboratory from outside afterwards (feedback of a retained copy, signals,
random draws) together with the initial state to be reached.  For each value `c` the laboratory evolves by an injective map `ψ c`,
and `goal c` is the state to be reached.  Injectivity for each `c` excludes a laboratory that passes its record on to degrees of
freedom not counted in `L`.

* `result_of_return` : on the runs that return, the result is one fixed function of `c ω`.  No finiteness is used.
* `return_le_guess` : the probability of return is at most the best chance of naming the result from `c`.
* `return_le_of_independent` : if `c` is independent of the result, it is at most the largest probability of a result.
* `exact_return_iff` : for a fixed goal, bijections `ψ c` that return the laboratory in every run exist if and only if `lab ω` is a
  function of `c ω`.
* `three_quarters` : an example that reaches the bound 3/4 without feedback; with the result fed back, return is certain.
-/
namespace ReturnNeedsResult
open Finset
variable {Ω L C Y : Type*}

theorem result_of_return [Nonempty Y] (ψ : C → L → L) (inj : ∀ c, Function.Injective (ψ c)) (goal : C → L) (d : L → Y) :
    ∃ g : C → Y, ∀ (lab : Ω → L) (c : Ω → C) (ω : Ω), ψ (c ω) (lab ω) = goal (c ω) → d (lab ω) = g (c ω) := by
  classical
  refine ⟨fun k => if h : ∃ l, ψ k l = goal k then d h.choose else Classical.arbitrary Y, fun lab c ω h => ?_⟩
  have ex : ∃ l, ψ (c ω) l = goal (c ω) := ⟨_, h⟩
  simp only [dif_pos ex]
  exact congrArg d (inj (c ω) (h.trans ex.choose_spec.symm))

section finite
variable [Fintype Ω] [Fintype C] [DecidableEq C] [DecidableEq Y] [DecidableEq L] [Nonempty Y]

/-- `M k` bounds the joint weight of `c = k` with any single result. -/
theorem return_le_guess (μ : Ω → ℝ) (pos : ∀ ω, 0 ≤ μ ω) (ψ : C → L → L) (inj : ∀ c, Function.Injective (ψ c)) (goal : C → L)
    (d : L → Y) (lab : Ω → L) (c : Ω → C) (M : C → ℝ)
    (cap : ∀ k y, (∑ ω, if c ω = k ∧ d (lab ω) = y then μ ω else 0) ≤ M k) :
    (∑ ω, if ψ (c ω) (lab ω) = goal (c ω) then μ ω else 0) ≤ ∑ k, M k := by
  classical
  obtain ⟨g, hg⟩ := result_of_return (Ω := Ω) ψ inj goal d
  calc (∑ ω, if ψ (c ω) (lab ω) = goal (c ω) then μ ω else 0)
      ≤ ∑ ω, ∑ k, if c ω = k ∧ d (lab ω) = g k then μ ω else 0 := by
        refine sum_le_sum fun ω _ => ?_
        have nn : ∀ k ∈ (univ : Finset C), (0 : ℝ) ≤ if c ω = k ∧ d (lab ω) = g k then μ ω else 0 := fun k _ => by
          split_ifs <;> simp [pos ω]
        split_ifs with h
        · refine le_trans (le_of_eq ?_) (single_le_sum nn (mem_univ (c ω)))
          rw [if_pos ⟨rfl, hg lab c ω h⟩]
        · exact sum_nonneg nn
    _ = ∑ k, ∑ ω, if c ω = k ∧ d (lab ω) = g k then μ ω else 0 := sum_comm
    _ ≤ ∑ k, M k := sum_le_sum fun k _ => cap k (g k)

/-- `c` independent of the result: no result has a probability above `m`, so return has at most the probability `m`. -/
theorem return_le_of_independent (μ : Ω → ℝ) (pos : ∀ ω, 0 ≤ μ ω) (one : ∑ ω, μ ω = 1) (ψ : C → L → L)
    (inj : ∀ c, Function.Injective (ψ c)) (goal : C → L) (d : L → Y) (lab : Ω → L) (c : Ω → C) (m : ℝ)
    (ind : ∀ k y, (∑ ω, if c ω = k ∧ d (lab ω) = y then μ ω else 0) =
      (∑ ω, if c ω = k then μ ω else 0) * ∑ ω, if d (lab ω) = y then μ ω else 0)
    (cap : ∀ y, (∑ ω, if d (lab ω) = y then μ ω else 0) ≤ m) :
    (∑ ω, if ψ (c ω) (lab ω) = goal (c ω) then μ ω else 0) ≤ m := by
  refine (return_le_guess μ pos ψ inj goal d lab c (fun k => (∑ ω, if c ω = k then μ ω else 0) * m) fun k y => ?_).trans (le_of_eq ?_)
  · rw [ind]
    exact mul_le_mul_of_nonneg_left (cap y) (sum_nonneg fun ω _ => by split_ifs <;> simp [pos ω])
  · rw [← sum_mul, sum_comm]
    simp [one]
end finite

/-- **Return in every run.**  Necessary (`mp`) and sufficient (`mpr`): the state to be cleared is a function of the incoming data. -/
theorem exact_return_iff (goal : L) (lab : Ω → L) (c : Ω → C) :
    (∃ ψ : C → L ≃ L, ∀ ω, ψ (c ω) (lab ω) = goal) ↔ ∃ h : C → L, ∀ ω, lab ω = h (c ω) := by
  classical
  constructor
  · rintro ⟨ψ, h⟩
    exact ⟨fun k => (ψ k).symm goal, fun ω => ((ψ (c ω)).symm_apply_eq.mpr (h ω).symm).symm⟩
  · rintro ⟨h, e⟩
    exact ⟨fun k => Equiv.swap (h k) goal, fun ω => by rw [e ω, Equiv.swap_apply_left]⟩

/-- A pointer that holds 1 with probability 1/4 and is to return to 0.  Without incoming data the identity returns it with
probability 3/4; if the pointer value is fed back, return is certain. -/
theorem three_quarters : (∑ ω : Bool, if (id : Bool → Bool) ω = false then (if ω then (1 / 4 : ℝ) else 3 / 4) else 0) = 3 / 4 ∧
    ∀ ω : Bool, Equiv.swap ω false ω = false := by
  constructor
  · simp
  · intro ω; simp
end ReturnNeedsResult
#print axioms ReturnNeedsResult.result_of_return
#print axioms ReturnNeedsResult.return_le_guess
#print axioms ReturnNeedsResult.return_le_of_independent
#print axioms ReturnNeedsResult.exact_return_iff
#print axioms ReturnNeedsResult.three_quarters
