import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # What two separate regions can both know about one cell is at most one digit
A state is `(now, before)`, digits in any field `K`. -/
namespace Shared
open Finset
variable {V K : Type*} [Fintype V] [DecidableEq V] [Field K]
abbrev State (V K : Type*) := (V → K) × (V → K)
def pair : LinearMap.BilinForm K (State V K) :=
  LinearMap.mk₂ K (fun z z' => ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n))
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
theorem pair_def (z z' : State V K) : pair z z' = ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n) := rfl
theorem pair_swap (z z' : State V K) : pair z z' = - pair z' z := by
  rw [pair_def, pair_def, ← sum_neg_distrib]; exact sum_congr rfl fun n _ => by ring
theorem pair_refl : (pair : LinearMap.BilinForm K (State V K)).IsRefl := fun a b h => by rw [pair_swap, h, neg_zero]
def one1 (n : V) : State V K := (Pi.single n 1, 0)
def one2 (n : V) : State V K := (0, Pi.single n 1)
theorem pair1 (n : V) (z : State V K) : pair (one1 n) z = z.2 n := by simp [pair_def, one1, Pi.single_apply]
theorem pair2 (n : V) (z : State V K) : pair (one2 n) z = - z.1 n := by simp [pair_def, one2, Pi.single_apply]
theorem pair_nondeg : (pair : LinearMap.BilinForm K (State V K)).Nondegenerate := by
  have l : ∀ z : State V K, (∀ y, pair y z = 0) → z = 0 := fun z h => by
    refine Prod.ext (funext fun n => ?_) (funext fun n => ?_)
    · have := h (one2 n); rw [pair2] at this; simpa using this
    · have := h (one1 n); rwa [pair1] at this
  exact ⟨fun z h => l z fun y => by rw [pair_swap, h, neg_zero], fun z h => l z h⟩

/-- **Key.** If every direction in `W` that is invisible in the cells `L` leaves `pair e` unchanged, then `e` = (known quantity) + (vector inside `L`). -/
theorem split {W : Submodule K (State V K)} {L : Set V} {e : State V K}
    (det : ∀ z ∈ W, (∀ n ∈ L, z.1 n = 0 ∧ z.2 n = 0) → pair e z = 0) :
    ∃ l ∈ pair.orthogonal W, ∃ a : State V K, (∀ n, n ∉ L → a.1 n = 0 ∧ a.2 n = 0) ∧ e = l + a := by
  let U : Submodule K (State V K) :=
    { carrier := {a | ∀ n, n ∉ L → a.1 n = 0 ∧ a.2 n = 0}
      zero_mem' := fun n _ => by simp
      add_mem' := fun ha hb n hn => by simp [ha n hn, hb n hn]
      smul_mem' := fun k a ha n hn => by simp [ha n hn] }
  have mem : e ∈ pair.orthogonal (pair.orthogonal (pair.orthogonal W ⊔ U)) := by
    intro z hz
    have z1 : z ∈ W := by
      rw [← LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl W]
      exact fun l hl => hz l (Submodule.mem_sup_left hl)
    rw [pair_swap, det z z1 fun n hn => ?_, neg_zero]
    have off : ∀ m, m ∉ L → m ≠ n := fun m hm f => hm (f ▸ hn)
    constructor
    · have := hz (one2 n) (Submodule.mem_sup_right fun m hm => by simp [one2, off m hm])
      rw [pair2] at this; simpa using this
    · have := hz (one1 n) (Submodule.mem_sup_right fun m hm => by simp [one1, off m hm])
      rwa [pair1] at this
  rw [LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl] at mem
  obtain ⟨l, hl, a, ha, rfl⟩ := Submodule.mem_sup.1 mem
  exact ⟨l, hl, a, ha, rfl⟩

/-- what region `R` holds after the motion `M`: both digits of all its cells -/
def look (M : State V K →ₗ[K] State V K) (R : Set V) (z : State V K) : R → K × K := fun n => ((M z).1 n, (M z).2 n)

section general
variable (M : State V K →ₗ[K] State V K) (keep : ∀ z z', pair (M z) (M z') = pair z z') (onto : Function.Surjective M)
  {W : Submodule K (State V K)} (null : pair.orthogonal W ≤ W) (r : V) (rec1 : one1 r ∈ W) (rec2 : one2 r ∈ W)
include keep onto null rec1 rec2

/-- one of two separate regions misses some direction of the record altogether -/
theorem blind_direction {R S : Set V} (dis : Disjoint R S) :
    ∃ d ∈ W, (d.1 r ≠ 0 ∨ d.2 r ≠ 0) ∧ ((∀ n ∈ R, (M d).1 n = 0 ∧ (M d).2 n = 0) ∨ (∀ n ∈ S, (M d).1 n = 0 ∧ (M d).2 n = 0)) := by
  by_contra no
  push Not at no
  have nR : ∀ d ∈ W, (∀ n ∈ R, (M d).1 n = 0 ∧ (M d).2 n = 0) → d.1 r = 0 ∧ d.2 r = 0 := fun d hd i => by
    by_contra h
    exact (no d hd (by by_contra k; rw [not_or, not_not, not_not] at k; exact h k)).1.elim fun n hn => (hn.2 (i n hn.1).1) (i n hn.1).2
  have nS : ∀ d ∈ W, (∀ n ∈ S, (M d).1 n = 0 ∧ (M d).2 n = 0) → d.1 r = 0 ∧ d.2 r = 0 := fun d hd i => by
    by_contra h
    exact (no d hd (by by_contra k; rw [not_or, not_not, not_not] at k; exact h k)).2.elim fun n hn => (hn.2 (i n hn.1).1) (i n hn.1).2
  have back : ∀ l ∈ pair.orthogonal (W.map M), ∃ k ∈ pair.orthogonal W, M k = l := fun l hl => by
    obtain ⟨k, rfl⟩ := onto l
    exact ⟨k, fun z hz => by have := hl (M z) ⟨z, hz, rfl⟩; rwa [keep] at this, rfl⟩
  obtain ⟨l, hl, a, ha, e1⟩ := split (W := W.map M) (L := R) (e := M (one2 r)) (by
    rintro _ ⟨z, hz, rfl⟩ i; rw [keep, pair2, (nR z hz i).1, neg_zero])
  obtain ⟨l', hl', b, hb, e2⟩ := split (W := W.map M) (L := S) (e := M (one1 r)) (by
    rintro _ ⟨z, hz, rfl⟩ i; rw [keep, pair1, (nS z hz i).2])
  obtain ⟨k, hk, rfl⟩ := back l hl
  obtain ⟨k', hk', rfl⟩ := back l' hl'
  have p1 : pair a b = 0 := sum_eq_zero fun n _ => by
    by_cases hn : n ∈ R
    · have := hb n (Set.disjoint_left.1 dis hn); simp [this]
    · simp [ha n hn]
  have ka : a = M (one2 r) - M k := eq_sub_of_add_eq' e1.symm
  have kb : b = M (one1 r) - M k' := eq_sub_of_add_eq' e2.symm
  have q1 : pair (one2 r) k' = 0 := hk' _ rec2
  have q2 : pair k (one1 r) = 0 := by rw [pair_swap, hk _ rec1, neg_zero]
  have q3 : pair k k' = 0 := hk' _ (null hk)
  rw [ka, kb] at p1
  simp only [map_sub, LinearMap.sub_apply, keep] at p1
  rw [q1, q2, q3, pair2] at p1
  simp [one1] at p1

/-- **Shared knowledge about one cell is at most one digit.** `f` any function of (x, p), `g`, `g'` any readouts. If two regions without a common cell
both give f(x, p), at one moment, for every start in `z0 + W`, then f depends on ONE combination a x + b p only, with a, b not both zero. -/
theorem shared {R S : Set V} (dis : Disjoint R S) {O : Type*} (f : K → K → O) (g : (R → K × K) → O) (g' : (S → K × K) → O) (z0 : State V K)
    (hR : ∀ z, z - z0 ∈ W → g (look M R z) = f (z.1 r) (z.2 r)) (hS : ∀ z, z - z0 ∈ W → g' (look M S z) = f (z.1 r) (z.2 r)) :
    ∃ a b : K, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ x p x' p', a * x + b * p = a * x' + b * p' → f x p = f x' p' := by
  obtain ⟨d, dW, ne, inv⟩ := blind_direction M keep onto null r rec1 rec2 dis
  have move : ∀ x p c, f (x + c * d.1 r) (p + c * d.2 r) = f x p := fun x p c => by
    let z : State V K := z0 + ((x - z0.1 r) • one1 r + (p - z0.2 r) • one2 r)
    have zW : z - z0 ∈ W := by
      show z0 + _ - z0 ∈ W
      rw [add_sub_cancel_left]; exact W.add_mem (W.smul_mem _ rec1) (W.smul_mem _ rec2)
    have zW' : z + c • d - z0 ∈ W := by rw [add_sub_right_comm]; exact W.add_mem zW (W.smul_mem _ dW)
    have z1 : z.1 r = x := by simp [z, one1, one2]
    have z2 : z.2 r = p := by simp [z, one1, one2]
    have y1 : (z + c • d).1 r = x + c * d.1 r := by simp [z1]
    have y2 : (z + c • d).2 r = p + c * d.2 r := by simp [z2]
    rcases inv with i | i
    · have s : look M R (z + c • d) = look M R z := funext fun n => by simp [look, i n.1 n.2]
      have := hR _ zW'
      rw [s, hR _ zW, y1, y2, z1, z2] at this; exact this.symm
    · have s : look M S (z + c • d) = look M S z := funext fun n => by simp [look, i n.1 n.2]
      have := hS _ zW'
      rw [s, hS _ zW, y1, y2, z1, z2] at this; exact this.symm
  refine ⟨d.2 r, - d.1 r, ?_, fun x p x' p' h => ?_⟩
  · rcases ne with h | h
    · exact .inr (neg_ne_zero.2 h)
    · exact .inl h
  · by_cases h1 : d.1 r = 0
    · have h2 : d.2 r ≠ 0 := ne.resolve_left (not_not.2 h1)
      have hx : x = x' := by
        rw [h1] at h; simp only [neg_zero, zero_mul, add_zero] at h; exact mul_left_cancel₀ h2 h
      have := move x' p' ((p - p') / d.2 r)
      rw [h1, mul_zero, add_zero, div_mul_cancel₀ _ h2, add_sub_cancel] at this
      rw [hx]; exact this
    · have := move x' p' ((x - x') / d.1 r)
      have e : p' + (x - x') / d.1 r * d.2 r = p := by field_simp; linear_combination h
      rwa [div_mul_cancel₀ _ h1, add_sub_cancel, e] at this
end general

/-! ## The additive rule on any finite graph with symmetric links -/
section law
variable (N : (V → K) →ₗ[K] (V → K))
/-- next = (sum over the neighbours, `N`) - before -/
def step : State V K →ₗ[K] State V K := (N ∘ₗ LinearMap.fst K _ _ - LinearMap.snd K _ _).prod (LinearMap.fst K _ _)
theorem step_apply (z : State V K) : step N z = (N z.1 - z.2, z.1) := rfl
def run : ℕ → State V K →ₗ[K] State V K
  | 0 => LinearMap.id
  | t + 1 => step N ∘ₗ run t

theorem run_keep (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (t : ℕ) (z z' : State V K) :
    pair (run N t z) (run N t z') = pair z z' := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [← ih]
    show pair (step N _) (step N _) = _
    generalize run N t z = a; generalize run N t z' = b
    rw [pair_def, pair_def, step_apply, step_apply]
    have := sym a.1 b.1
    simp only [Pi.sub_apply, sum_sub_distrib, sub_mul, mul_sub] at this ⊢
    linear_combination this
theorem run_onto (t : ℕ) : Function.Surjective (run N t) := by
  induction t with
  | zero => exact fun z => ⟨z, rfl⟩
  | succ t ih =>
    intro z
    obtain ⟨a, ha⟩ := ih (z.2, N z.2 - z.1)
    exact ⟨a, by show step N (run N t a) = z; rw [ha, step_apply]; simp⟩

/-- which digit of an outside cell is known: `some true`: now, `some false`: before, `none`: neither -/
def free (o : V) (k : V → Option Bool) : Submodule K (State V K) where
  carrier := {z | ∀ n, n ≠ o → (k n = some true → z.1 n = 0) ∧ (k n = some false → z.2 n = 0)}
  zero_mem' := fun n _ => by simp
  add_mem' := fun ha hb n hn => ⟨fun h => by simp [(ha n hn).1 h, (hb n hn).1 h], fun h => by simp [(ha n hn).2 h, (hb n hn).2 h]⟩
  smul_mem' := fun c a ha n hn => ⟨fun h => by simp [(ha n hn).1 h], fun h => by simp [(ha n hn).2 h]⟩


variable (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : V → Option Bool) (z0 : State V K) (t : ℕ)
include sym
theorem free_null : pair.orthogonal (free o k : Submodule K (State V K)) ≤ free o k := by
  intro l hl n hn
  constructor <;> intro h
  · have := hl (one2 n) fun m hm => ⟨fun _ => rfl, fun f => by
      have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
      simp [one2, this]⟩
    rw [pair2] at this; simpa using this
  · have := hl (one1 n) fun m hm => ⟨fun f => by
      have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
      simp [one1, this], fun _ => rfl⟩
    rwa [pair1] at this
/-- **The additive rule**, any finite graph with symmetric links, at most one digit known per other cell, any time t. -/
theorem additive_shared {R S : Set V} (dis : Disjoint R S) {O : Type*} (f : K → K → O) (g g' : _ → O)
    (hR : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g (look (run N t) R z) = f (z.1 o) (z.2 o))
    (hS : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g' (look (run N t) S z) = f (z.1 o) (z.2 o)) :
    ∃ a b : K, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ x p x' p', a * x + b * p = a * x' + b * p' → f x p = f x' p' :=
  shared (run N t) (run_keep N sym t) (run_onto N t) (free_null N sym o k) o (fun m hm => by simp [one1, hm]) (fun m hm => by simp [one2, hm]) dis f g g' z0 hR hS
end law
end Shared
#print axioms Shared.blind_direction
#print axioms Shared.shared
#print axioms Shared.additive_shared
