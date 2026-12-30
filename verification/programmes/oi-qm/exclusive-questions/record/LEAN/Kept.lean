import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # The additive rule neither makes nor removes mutual pairing among known quantities
Digits in any commutative ring `K` (for example Z/q, every q). A state is `(now, before)`. A known quantity is `pair a`, given by a vector `a`:
if `pair a` is known of the state at time s, then `pair (run t a)` is known of the state at time s + t (`known_moves`). -/
namespace Kept
open Finset
variable {V K : Type*} [Fintype V] [DecidableEq V] [CommRing K]
abbrev State (V K : Type*) := (V → K) × (V → K)
def pair : LinearMap.BilinForm K (State V K) :=
  LinearMap.mk₂ K (fun z z' => ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n))
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
theorem pair_def (z z' : State V K) : pair z z' = ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n) := rfl

/-- all quantities in `A` have zero mutual pairing ("half-known") -/
def Null (A : Set (State V K)) : Prop := ∀ a ∈ A, ∀ b ∈ A, pair a b = 0

/-! ## Any bijective linear motion that keeps the pairing -/
section general
variable (F : State V K ≃ₗ[K] State V K) (keep : ∀ a b, pair (F a) (F b) = pair a b)
include keep
theorem known_moves (a z : State V K) (y : K) : pair a z = y ↔ pair (F a) (F z) = y := by rw [keep]
/-- **the image is null if and only if the original is**, for every set of known quantities -/
theorem null_iff (A : Set (State V K)) : Null (F '' A) ↔ Null A :=
  ⟨fun h a ha b hb => by rw [← keep]; exact h _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩,
   by rintro h _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩; rw [keep]; exact h a ha b hb⟩
/-- the number of independent known quantities stays -/
theorem same_dim (A : Submodule K (State V K)) : Module.finrank K (A.map F.toLinearMap) = Module.finrank K A :=
  LinearEquiv.finrank_map_eq F A
/-- the quantities in `A` paired to zero with all of `A` move along; so their number, and with `same_dim` the rank of the pairing on `A`, stays -/
theorem same_centre (A : Submodule K (State V K)) :
    (A.map F.toLinearMap) ⊓ pair.orthogonal (A.map F.toLinearMap) = (A ⊓ pair.orthogonal A).map F.toLinearMap := by
  ext z
  constructor
  · rintro ⟨⟨a, ha, rfl⟩, h⟩
    exact ⟨a, ⟨ha, fun b hb => by have := h (F b) ⟨b, hb, rfl⟩; rwa [← keep]⟩, rfl⟩
  · rintro ⟨a, ⟨ha, h⟩, rfl⟩
    refine ⟨⟨a, ha, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    show pair (F b) (F a) = 0
    rw [keep]; exact h b hb
theorem same_centre_dim (A : Submodule K (State V K)) :
    Module.finrank K ↥((A.map F.toLinearMap) ⊓ pair.orthogonal (A.map F.toLinearMap)) = Module.finrank K ↥(A ⊓ pair.orthogonal A) := by
  rw [same_centre F keep]; exact LinearEquiv.finrank_map_eq F _
end general

/-! ## The additive rule on any finite graph with symmetric links -/
section law
variable (N : (V → K) →ₗ[K] (V → K))
/-- next = (sum over the neighbours, `N`) - before; the inverse runs backwards -/
def step : State V K ≃ₗ[K] State V K where
  toFun z := (N z.1 - z.2, z.1)
  invFun z := (z.2, N z.2 - z.1)
  map_add' a b := by ext <;> simp <;> ring
  map_smul' c a := by ext <;> simp; ring
  left_inv z := by ext <;> simp
  right_inv z := by ext <;> simp
def run : ℕ → State V K ≃ₗ[K] State V K
  | 0 => LinearEquiv.refl K _
  | t + 1 => (run t).trans (step N)
variable (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n)
include sym
theorem run_keep (t : ℕ) (a b : State V K) : pair (run N t a) (run N t b) = pair a b := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [← ih]
    show pair (step N _) (step N _) = _
    generalize run N t a = a; generalize run N t b = b
    show ∑ n, ((N a.1 - a.2) n * b.1 n - a.1 n * (N b.1 - b.2) n) = ∑ n, (a.1 n * b.2 n - a.2 n * b.1 n)
    have := sym a.1 b.1
    simp only [Pi.sub_apply, sum_sub_distrib, sub_mul, mul_sub] at this ⊢
    linear_combination this
/-- **(a) Half-known at time t exactly if half-known at the start**, every t. -/
theorem half_known_iff (A : Set (State V K)) (t : ℕ) : Null (run N t '' A) ↔ Null A := null_iff _ (run_keep N sym t) A
def now (o : V) : State V K := (0, -Pi.single o 1)
def before (o : V) : State V K := (Pi.single o 1, 0)
omit sym in
theorem now_reads (o : V) (z : State V K) : pair (now o) z = z.1 o := by simp [pair_def, now, Pi.single_apply]
omit sym in
theorem before_reads (o : V) (z : State V K) : pair (before o) z = z.2 o := by simp [pair_def, before, Pi.single_apply]
/-- **(b) One cell known in both digits: never half-known again**, whatever else is known. -/
theorem never_half_known [Nontrivial K] (A : Set (State V K)) (o : V) (h1 : now o ∈ A) (h2 : before o ∈ A) (t : ℕ) : ¬ Null (run N t '' A) := fun h => by
  have := (half_known_iff N sym A t).1 h _ h2 _ h1
  rw [before_reads] at this; simp [now] at this
/-- number of known quantities, and of those paired to zero with all known ones, at time t -/
theorem numbers (A : Submodule K (State V K)) (t : ℕ) :
    Module.finrank K (A.map (run N t).toLinearMap) = Module.finrank K A ∧
    Module.finrank K ↥((A.map (run N t).toLinearMap) ⊓ pair.orthogonal (A.map (run N t).toLinearMap)) = Module.finrank K ↥(A ⊓ pair.orthogonal A) :=
  ⟨same_dim _ (run_keep N sym t) A, same_centre_dim _ (run_keep N sym t) A⟩
end law
/-- control: links in one direction only (cell 1 hears cell 0, not back): a half-known start doesn't stay half-known -/
example : ∃ (N : (Fin 2 → ZMod 3) →ₗ[ZMod 3] (Fin 2 → ZMod 3)) (A : Set (State (Fin 2) (ZMod 3))), Null A ∧ ¬ Null (run N 1 '' A) := by
  let N : (Fin 2 → ZMod 3) →ₗ[ZMod 3] (Fin 2 → ZMod 3) :=
    { toFun := fun u => ![0, u 0], map_add' := fun a b => by ext i; fin_cases i <;> simp, map_smul' := fun c a => by ext i; fin_cases i <;> simp }
  refine ⟨N, {(![1, 0], 0), (![0, 1], 0)}, ?_, fun h => ?_⟩
  · rintro a (rfl | rfl) b (rfl | rfl) <;> decide
  · have := h _ ⟨_, .inl rfl, rfl⟩ _ ⟨_, .inr rfl, rfl⟩
    revert this
    show ¬ (∑ n : Fin 2, ((![0, 1] - 0 : Fin 2 → ZMod 3) n * (![0, 1] : Fin 2 → ZMod 3) n - (![1, 0] : Fin 2 → ZMod 3) n * (![0, 0] - 0 : Fin 2 → ZMod 3) n) = 0)
    decide
end Kept
#print axioms Kept.null_iff
#print axioms Kept.half_known_iff
#print axioms Kept.never_half_known
#print axioms Kept.numbers
