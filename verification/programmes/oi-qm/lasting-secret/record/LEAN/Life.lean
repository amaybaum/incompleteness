import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! # Kept answers use up the start -/
namespace Life
open Finset
section core
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {Z : Type*} [Fintype Z]
def sgn (r : Bool) : R := if r then -1 else 1
/-- chance (weight) that two digits differ -/
def differ (μ : Z → R) (a b : Z → Bool) : R := ∑ z, if a z = b z then 0 else μ z
/-- Bell value of one run. `s x`: A result; `r y x`: B result for question y when A did x -/
def S (μ : Z → R) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) : R :=
  ∑ x, ∑ y, sgn (x && y) * ∑ z, μ z * (sgn (s x z) * sgn (r y x z))
theorem minus (m : R) (h : 0 ≤ m) (s b d k : Bool) : m * (sgn s * sgn b) - m * (sgn s * sgn d) ≤ 2 * (if b = k then 0 else m) + 2 * (if d = k then 0 else m) := by
  cases s <;> cases b <;> cases d <;> cases k <;> simp [sgn] <;> linarith
theorem plus (m : R) (h : 0 ≤ m) (s b d k : Bool) : m * (sgn s * sgn b) + m * (sgn s * sgn d) ≤ 2 * m - 2 * (if d = k then 0 else m) + 2 * (if b = k then 0 else m) := by
  cases s <;> cases b <;> cases d <;> cases k <;> simp [sgn] <;> linarith
theorem S_eq (μ : Z → R) (s r) : S μ s r = ∑ z, (μ z * (sgn (s true z) * sgn (r false true z)) - μ z * (sgn (s true z) * sgn (r true true z)))
    + ∑ z, (μ z * (sgn (s false z) * sgn (r false false z)) + μ z * (sgn (s false z) * sgn (r true false z))) := by
  simp only [S, Fintype.sum_bool, Bool.and_true, Bool.and_false, sgn, if_true, Bool.false_eq_true, if_false, sum_add_distrib, sum_sub_distrib]; ring
end core

section main
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R] {Z : Type*} [Fintype Z]
/-- One run, weights with any total `M`. If B's answer to 0 is `c` except for weight `q x`, then `S <= 2M + 2(signal in B's answer to 1) + 2(q0 + q1)`. -/
theorem known (μ : Z → R) (pos : ∀ z, 0 ≤ μ z) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) (c : Bool) :
    S μ s r ≤ 2 * ∑ z, μ z + 2 * (differ μ (r true true) (fun _ => c) - differ μ (r true false) fun _ => c) + 2 * (differ μ (r false false) (fun _ => c) + differ μ (r false true) fun _ => c) := by
  have h1 := sum_le_sum fun z (_ : z ∈ univ) => minus (μ z) (pos z) (s true z) (r false true z) (r true true z) c
  have h0 := sum_le_sum fun z (_ : z ∈ univ) => plus (μ z) (pos z) (s false z) (r false false z) (r true false z) c
  rw [S_eq]
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum] at h1 h0 ⊢
  unfold differ; linarith
/-- the form `S <= 2 + 4q + 2e` -/
theorem known' (μ : Z → R) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s : Bool → Z → Bool) (r : Bool → Bool → Z → Bool) (c : Bool) (q e : R)
    (hq : ∀ x, differ μ (r false x) (fun _ => c) ≤ q) (he : differ μ (r true true) (fun _ => c) - differ μ (r true false) (fun _ => c) ≤ e) :
    S μ s r ≤ 2 + 4 * q + 2 * e := by
  have := known μ pos s r c; rw [one] at this; linarith [hq false, hq true]

/-- **T runs, all of B's answers kept.** `r t y x z`: B's answer in run t to question y if A did x in this run (in all earlier runs both asked 0).
Suppose, after every record that can occur, the next run has S > 2 and shows no signal in single answers. Then all 2^T records occur, so there are at least 2^T hidden states. -/
theorem life {T : ℕ} (μ : Z → R) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (s : Fin T → Bool → Z → Bool) (r : Fin T → Bool → Bool → Z → Bool)
    (W : Fin T → (Fin T → Bool) → Z → R) (hW : ∀ t c z, W t c z = if ∀ u, u < t → r u false false z = c u then μ z else 0)
    (strong : ∀ t c, 0 < ∑ z, W t c z → 2 * ∑ z, W t c z < S (W t c) (s t) (r t))
    (ns : ∀ t c y k, 0 < ∑ z, W t c z → differ (W t c) (r t y true) (fun _ => k) = differ (W t c) (r t y false) fun _ => k) :
    2 ^ T ≤ Fintype.card Z := by
  classical
  -- weight of the states whose first n answers are those of c
  have key : ∀ (c : Fin T → Bool) (n : ℕ), n ≤ T → 0 < ∑ z, if ∀ u : Fin T, u.1 < n → r u false false z = c u then μ z else 0 := by
    intro c n; induction n with
    | zero => intro _; simp [one]
    | succ n ih =>
      intro hn
      let t : Fin T := ⟨n, hn⟩
      have p : 0 < ∑ z, W t c z := by
        have := ih (by omega); simp only [hW]; exact this
      have b := known (W t c) (fun z => by rw [hW]; split_ifs; exacts [pos z, le_rfl]) (s t) (r t) (!(c t))
      have g := strong t c p
      rw [ns t c true _ p, ns t c false _ p] at b
      have : 0 < differ (W t c) (r t false false) fun _ => !(c t) := by linarith
      convert this using 1
      refine sum_congr rfl fun z _ => ?_
      rw [hW]
      have e : (∀ u : Fin T, u.1 < n + 1 → r u false false z = c u) ↔ (∀ u : Fin T, u < t → r u false false z = c u) ∧ r t false false z = c t := by
        constructor
        · intro h; exact ⟨fun u hu => h u (Nat.lt_succ_of_lt hu), h t (Nat.lt_succ_self n)⟩
        · rintro ⟨h, h'⟩ u hu
          rcases Nat.lt_succ_iff_lt_or_eq.1 hu with q | q
          · exact h u q
          · have : u = t := Fin.ext q
            rw [this]; exact h'
      have k : (r t false false z = !(c t)) ↔ ¬ r t false false z = c t := by cases r t false false z <;> cases c t <;> simp
      rw [if_congr e rfl rfl, if_congr k rfl rfl]
      by_cases h2 : r t false false z = c t
      · simp [h2]
      · simp [h2]
  have surj : Function.Surjective fun z (t : Fin T) => r t false false z := by
    intro c
    by_contra h; push Not at h
    refine (key c T le_rfl).ne' (sum_eq_zero fun z _ => if_neg fun q => h z (funext fun u => q u u.2))
  simpa using Fintype.card_le_of_surjective _ surj
end main
/-- control: 2 runs with S = 4 after every record, no signals, and exactly 4 = 2^2 states -/
def W2 (t : Fin 2) (c : Fin 2 → Bool) (z : Bool × Bool) : ℚ := if ∀ u, u < t → (if u = 0 then z.1 else z.2) = c u then 1/4 else 0
theorem reached : ∀ t c, S (W2 t c) (fun _ z => if t = 0 then z.1 else z.2) (fun y x z => xor (if t = 0 then z.1 else z.2) (x && y)) = 4 * ∑ z, W2 t c z ∧ 0 < ∑ z, W2 t c z ∧
    ∀ y k x, differ (W2 t c) (fun z => xor (if t = 0 then z.1 else z.2) (x && y)) (fun _ => k) = (∑ z, W2 t c z) / 2 := by decide +kernel
/-- control: S = 2 needs nothing: one state, answers known for ever -/
theorem two_is_free : S (R := ℚ) (Z := Unit) (fun _ => 1) (fun _ _ => false) (fun _ _ _ => false) = 2 := by decide +kernel
end Life
#print axioms Life.known
#print axioms Life.known'
#print axioms Life.life
#print axioms Life.reached
#print axioms Life.two_is_free
