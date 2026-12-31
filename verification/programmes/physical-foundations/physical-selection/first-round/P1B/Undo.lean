import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
Reading a carrier into a note, and undoing it.
`E` carrier (its state space spans it), `N` weights of note states, `C` the possible ones.
For a later test on the carrier with outcome `a`, `Φ a v` is the weight of the note
together with that outcome, when the carrier started in `v`. `Φ' a` is the other outcome.
`u` total weight, `e` weight of "the note shows +".
Plain note: only one note state (`p`) shows + for certain, only one (`q`) shows - for certain. -/

variable {E N A : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup N] [Module ℝ N]

structure Reading (E N A : Type*) [AddCommGroup E] [Module ℝ E]
    [AddCommGroup N] [Module ℝ N] where
  C : Set N
  u : N →ₗ[ℝ] ℝ
  e : N →ₗ[ℝ] ℝ
  p : N
  q : N
  up : u p = 1
  ep : e p = 1
  eq : e q = 0
  low : ∀ n ∈ C, 0 ≤ e n
  high : ∀ n ∈ C, e n ≤ u n
  plainP : ∀ n ∈ C, e n = u n → n = u n • p
  plainQ : ∀ n ∈ C, e n = 0 → n = u n • q
  Φ : A → E →ₗ[ℝ] N
  Φ' : A → E →ₗ[ℝ] N
  all : E →ₗ[ℝ] N
  split : ∀ a v, Φ a v + Φ' a v = all v

namespace Reading
variable (R : Reading E N A)

/-- possible start state: all weights are possible note weights -/
def Ok (v : E) : Prop := ∀ a, R.Φ a v ∈ R.C ∧ R.Φ' a v ∈ R.C

theorem plus_form {v : E} (h : R.Ok v) (s : R.e (R.all v) = R.u (R.all v)) (a : A) :
    R.Φ a v = R.u (R.Φ a v) • R.p := by
  have hs := R.split a v
  rw [← hs, map_add, map_add] at s
  have h1 := R.high _ (h a).1
  have h2 := R.high _ (h a).2
  exact R.plainP _ (h a).1 (by linarith)

theorem minus_form {v : E} (h : R.Ok v) (s : R.e (R.all v) = 0) (a : A) :
    R.Φ a v = R.u (R.Φ a v) • R.q := by
  have hs := R.split a v
  rw [← hs, map_add] at s
  have h1 := R.low _ (h a).1
  have h2 := R.low _ (h a).2
  exact R.plainQ _ (h a).1 (by linarith)

/-- Two starts `v v'` with answer + for certain, two starts `w w'` with answer - for certain,
differing in the same way: after the reading no joint test tells `v` from `v'`. -/
theorem difference_lost {v v' w w' : E} (hv : R.Ok v) (hv' : R.Ok v') (hw : R.Ok w)
    (hw' : R.Ok w') (sv : R.e (R.all v) = R.u (R.all v)) (sv' : R.e (R.all v') = R.u (R.all v'))
    (sw : R.e (R.all w) = 0) (sw' : R.e (R.all w') = 0) (same : v - v' = w - w') (a : A) :
    R.Φ a v = R.Φ a v' := by
  have e1 := R.plus_form hv sv a
  have e2 := R.plus_form hv' sv' a
  have e3 := R.minus_form hw sw a
  have e4 := R.minus_form hw' sw' a
  have d : R.Φ a v - R.Φ a v' = R.Φ a w - R.Φ a w' := by rw [← map_sub, ← map_sub, same]
  have d2 := congrArg R.e d
  rw [map_sub, map_sub, e1, e2, e3, e4] at d2
  simp only [map_smul, R.ep, R.eq, smul_eq_mul, mul_one, mul_zero, sub_zero] at d2
  rw [e1, e2, sub_eq_zero.1 d2]

/-- If the reading can be undone (joint tests still tell the starts apart), a carrier turned
round by `v ↦ -v` about a centre `c` has only one state with a certain answer. -/
theorem certain_state_unique (K : Set E) (ok : ∀ v ∈ K, R.Ok v) (c : E)
    (sym : ∀ v ∈ K, c + c - v ∈ K)
    (norm : ∀ v ∈ K, R.u (R.all v) = 1)
    (swap : ∀ v ∈ K, R.e (R.all v) = 1 → R.e (R.all (c + c - v)) = 0)
    (undo : ∀ v ∈ K, ∀ v' ∈ K, (∀ a, R.Φ a v = R.Φ a v') → v = v')
    {v v' : E} (hv : v ∈ K) (hv' : v' ∈ K) (sv : R.e (R.all v) = 1)
    (sv' : R.e (R.all v') = 1) : v = v' :=
  undo v hv v' hv' fun a =>
    R.difference_lost (ok v hv) (ok v' hv') (ok _ (sym v' hv')) (ok _ (sym v hv))
      (by rw [sv, norm v hv]) (by rw [sv', norm v' hv']) (swap v' hv' sv') (swap v hv sv)
      (by abel) a
end Reading
#print axioms Reading.difference_lost
#print axioms Reading.certain_state_unique
