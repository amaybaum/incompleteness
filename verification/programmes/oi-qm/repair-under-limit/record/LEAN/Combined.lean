import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-! # Readings that lose the partner, spread over several cells

Digits are vectors; a state `s` is a linear function giving every digit its value.
Contact with reading `S` and carried-off partner `c`: `v ↦ v - w(S,v) c`, with `w(S,c) = 1`. -/
namespace Combined
open Finset

variable {K : Type*} [Field K]

section OneSpace
variable {V : Type*} [AddCommGroup V] [Module K V] (w : LinearMap.BilinForm K V)

/-- what the digit `v` read after the contact was before it -/
def contact (S c : V) : V →ₗ[K] V := LinearMap.id - (w S).smulRight c

theorem contact_apply (S c v : V) : contact w S c v = v - w S v • c := rfl

/-- **The sign.** For any `S`, `c`: nothing is lost exactly if `w(S,c) ≠ 1`. -/
theorem injective_iff (S c : V) : Function.Injective (contact w S c) ↔ w S c ≠ 1 := by
  constructor
  · intro h e
    have : c = 0 := h (by simp [contact_apply, e])
    rw [this, map_zero] at e
    exact zero_ne_one e
  · intro h
    rw [injective_iff_map_eq_zero]
    intro v hv
    rw [contact_apply, sub_eq_zero] at hv
    have e : w S v = w S v * w S c := by
      conv_lhs => rw [hv]
      simp
    have z : w S v = 0 := by
      by_contra n
      exact h (mul_left_cancel₀ n (by rw [← e, mul_one]))
    rw [hv, z, zero_smul]

/-- if `w(S,c) = 1`, exactly the multiples of `c` are lost -/
theorem lost_iff (S c : V) (h : w S c = 1) (v : V) :
    contact w S c v = 0 ↔ ∃ a : K, v = a • c := by
  rw [contact_apply, sub_eq_zero]
  constructor
  · exact fun e => ⟨_, e⟩
  · rintro ⟨a, rfl⟩; simp [h]

end OneSpace

/-! ## Several cells -/
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {V : ι → Type*} [∀ i, AddCommGroup (V i)]
  [∀ i, Module K (V i)] (w : ∀ i, LinearMap.BilinForm K (V i))

/-- the pairing of all cells: the sum of the cells' pairings -/
def pairing : LinearMap.BilinForm K (∀ i, V i) :=
  ∑ i, (w i).compl₁₂ (LinearMap.proj i) (LinearMap.proj i)

omit [DecidableEq ι] in
theorem pairing_apply (v u : ∀ i, V i) : pairing w v u = ∑ i, w i (v i) (u i) := by
  simp [pairing, LinearMap.sum_apply]

/-- the part of a digit on the cells of `U` -/
def part (U : Finset ι) (v : ∀ i, V i) : ∀ i, V i := fun i => if i ∈ U then v i else 0

theorem pairing_part (U : Finset ι) (v u : ∀ i, V i) :
    pairing w (part U v) (part U u) = ∑ i ∈ U, w i (v i) (u i) := by
  rw [pairing_apply, ← Finset.sum_filter_add_sum_filter_not univ (· ∈ U)]
  rw [Finset.sum_eq_zero (s := univ.filter (· ∉ U)), add_zero, Finset.filter_mem_eq_inter, univ_inter]
  · exact Finset.sum_congr rfl fun i hi => by simp [part, hi]
  · intro i hi
    simp [part, (Finset.mem_filter.1 hi).2]

/-- **The contact seen from `U`.** For digits `v` on `U`, the part on `U` of the whole contact is the
contact with the parts `S_U`, `c_U`. -/
theorem seen_from (U : Finset ι) (S c v : ∀ i, V i) (hv : part U v = v) :
    part U (contact (pairing w) S c v) = contact (pairing w) (part U S) (part U c) v := by
  have e : pairing w S v = pairing w (part U S) v := by
    rw [pairing_apply, pairing_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : i ∈ U
    · simp [part, hi]
    · have : v i = 0 := by rw [← hv]; simp [part, hi]
      simp [this]
  rw [contact_apply, contact_apply, ← e]
  funext i
  by_cases hi : i ∈ U
  · simp [part, hi]
  · have : v i = 0 := by rw [← hv]; simp [part, hi]
    simp [part, hi, this]

/-- "nothing is lost on `U`": two states that agree on all digits outside `U` (known there) and after
the contact on all digits of `U` were the same state. -/
def KeepsAll (S c : ∀ i, V i) (U : Finset ι) : Prop :=
  ∀ s s' : (∀ i, V i) →ₗ[K] K, (∀ v, part U v = 0 → s v = s' v) →
    (∀ v, part U v = v → s (contact (pairing w) S c v) = s' (contact (pairing w) S c v)) → s = s'

omit [Fintype ι] in
theorem split_part (U : Finset ι) (v : ∀ i, V i) : part U (v - part U v) = 0 := by
  funext i; by_cases hi : i ∈ U <;> simp [part, hi]

omit [Fintype ι] in
theorem part_part (U : Finset ι) (v : ∀ i, V i) : part U (part U v) = part U v := by
  funext i; by_cases hi : i ∈ U <;> simp [part, hi]

/-- **Statement 1, in terms of states**: nothing is lost on `U` iff `w(S_U, c_U) ≠ 1`. -/
theorem keepsAll_iff (S c : ∀ i, V i) (U : Finset ι) :
    KeepsAll w S c U ↔ pairing w (part U S) (part U c) ≠ 1 := by
  have same : ∀ v, pairing w (part U S) v = pairing w (part U S) (part U v) := by
    intro v
    rw [pairing_apply, pairing_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : i ∈ U <;> simp [part, hi]
  constructor
  · intro h e
    -- the two states differ by the function `w(S_U, ·)`
    have z : (0 : (∀ i, V i) →ₗ[K] K) = pairing w (part U S) := by
      refine h _ _ (fun v hv => ?_) fun v hv => ?_
      · rw [same, hv, map_zero]; rfl
      · rw [LinearMap.zero_apply, same, seen_from w U S c v hv, contact_apply]
        simp [e]
    rw [← z] at e
    exact zero_ne_one e
  · intro h s s' h1 h2
    have onU : ∀ v, part U v = v → (s - s') v = 0 := by
      intro v hv
      have key : ∀ u, part U u = u → (s - s') u = pairing w (part U S) u * (s - s') (part U c) := by
        intro u hu
        have a := h2 u hu
        have b := h1 (contact (pairing w) S c u - part U (contact (pairing w) S c u)) (split_part U _)
        rw [map_sub, map_sub, a] at b
        have d : s (part U (contact (pairing w) S c u)) = s' (part U (contact (pairing w) S c u)) :=
          sub_right_injective b
        rw [seen_from w U S c u hu, contact_apply] at d
        simp only [map_sub, map_smul, smul_eq_mul, LinearMap.sub_apply] at d ⊢
        linear_combination d
      have c0 : (s - s') (part U c) = 0 := by
        have := key _ (part_part U c)
        by_contra n
        exact h (mul_right_cancel₀ n (by rw [one_mul]; exact this.symm))
      rw [key v hv, c0, mul_zero]
    refine LinearMap.ext fun v => ?_
    have a := h1 _ (split_part U (v : ∀ i, V i))
    have b := onU _ (part_part U v)
    simp only [map_sub, LinearMap.sub_apply] at a b
    linear_combination a + b

/-- **No free lunch.** A reading that touches two cells `i ≠ j` (`S i ≠ 0`, `S j ≠ 0`; it may touch
more), with ANY partner `c` whatever. Then for one of the sets `{i}`, `{j}`, `{i,j}` the reading takes
something from the set (`S_U ≠ 0`) and nothing is lost there. -/
theorem no_free_lunch (S c : ∀ i, V i) (i j : ι) (hij : i ≠ j) (hi : S i ≠ 0) (hj : S j ≠ 0) :
    ∃ U ∈ ({{i}, {j}, {i, j}} : Finset (Finset ι)), part U S ≠ 0 ∧ KeepsAll w S c U := by
  have nz : ∀ (U : Finset ι) (k : ι), k ∈ U → S k ≠ 0 → part U S ≠ 0 := by
    intro U k hk h e
    exact h (by simpa [part, hk] using congrFun e k)
  simp only [keepsAll_iff, pairing_part]
  by_cases h1 : w i (S i) (c i) = 1
  · by_cases h2 : w j (S j) (c j) = 1
    · refine ⟨{i, j}, by simp, nz _ i (by simp) hi, ?_⟩
      rw [Finset.sum_pair hij, h1, h2]
      intro e
      exact one_ne_zero (α := K) (by linear_combination e)
    · exact ⟨{j}, by simp, nz _ j (by simp) hj, by simpa using h2⟩
  · exact ⟨{i}, by simp, nz _ i (by simp) hi, by simpa using h1⟩

/-- Control: a reading inside one cell loses its partner on every set that contains the cell, and takes
nothing from the other sets. So the theorem needs two touched cells. -/
theorem control_one_cell (S c : ∀ i, V i) (i : ι) (hS : ∀ k, k ≠ i → S k = 0)
    (h : pairing w S c = 1) (U : Finset ι) (hU : part U S ≠ 0) : ¬ KeepsAll w S c U := by
  have hi : i ∈ U := by
    by_contra n
    refine hU (funext fun k => ?_)
    by_cases hk : k ∈ U
    · simp [part, hk, hS k (fun e => n (e ▸ hk))]
    · simp [part, hk]
  rw [keepsAll_iff, not_not, pairing_part, ← h, pairing_apply]
  refine Finset.sum_subset (Finset.subset_univ U) fun k _ hk => ?_
  rw [hS k (fun e => hk (e ▸ hi))]; simp

/-! ## Do later readings stay compatible? -/
section Later
variable {E : Type*} [AddCommGroup E] [Module K E] (b : LinearMap.BilinForm K E)

/-- every later reading is compatible with `S` -/
theorem later_with_S (S c v : E) (h : b S c = 1) : b S (contact b S c v) = 0 := by
  simp [contact_apply, h]

/-- but two later readings that are compatible with each other needn't come from compatible digits:
the exact defect -/
theorem later_defect (hb : b.IsAlt) (S c v u : E) :
    b (contact b S c v) (contact b S c u) = b v u - b S u * b v c - b S v * b c u := by
  simp only [contact_apply, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul,
    hb.self_eq_zero c]
  ring

/-- **The exact exchange**: the pair `(S, c)` changes places with a token's pair `(g, f)`. -/
def exchange (S c g f : E) (v : E) : E :=
  v + (b v c - b v f) • (g - S) + (b S v - b g v) • (f - c)

/-- With a token whose pair is orthogonal to `(S, c)`, the exchange keeps the pairing exactly. So
readings after it that are compatible come from compatible digits; the token's `f`, which stands in the
place of `c`, is then one of the digits the supplies bring in. -/
theorem exchange_keeps (hb : b.IsAlt) (S c g f : E) (h1 : b S c = 1) (h2 : b g f = 1)
    (h3 : b S g = 0) (h4 : b S f = 0) (h5 : b c g = 0) (h6 : b c f = 0) (v u : E) :
    b (exchange b S c g f v) (exchange b S c g f u) = b v u := by
  have n := fun x y => (hb.neg_eq x y)
  have e1 := n S c; have e2 := n g f; have e3 := n S g; have e4 := n S f; have e5 := n c g
  have e6 := n c f
  have a1 := n v S; have a2 := n v g; have a3 := n v c; have a4 := n v f
  simp only [exchange, map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, smul_eq_mul, hb.self_eq_zero, ← e1, ← e2, ← e3, ← e4, ← e5, ← e6,
    h1, h2, h3, h4, h5, h6, ← a1, ← a2, ← n u c, ← n u f]
  ring

/-- after the exchange the place of `S` shows the token's `g`, the place of `c` its `f`, and back -/
theorem exchange_moves (hb : b.IsAlt) (S c g f : E) (h1 : b S c = 1) (h2 : b g f = 1)
    (h3 : b S g = 0) (h4 : b S f = 0) (h5 : b c g = 0) (h6 : b c f = 0) :
    exchange b S c g f S = g ∧ exchange b S c g f c = f ∧ exchange b S c g f g = S ∧
      exchange b S c g f f = c := by
  have z1 : b c S = -1 := by rw [← hb.neg_eq, h1]
  have z2 : b f g = -1 := by rw [← hb.neg_eq, h2]
  have z3 : b g S = 0 := by rw [← hb.neg_eq, h3, neg_zero]
  have z5 : b g c = 0 := by rw [← hb.neg_eq, h5, neg_zero]
  have z6 : b f c = 0 := by rw [← hb.neg_eq, h6, neg_zero]
  simp [exchange, hb.self_eq_zero, h1, h2, h3, h4, h6, z3, z5, z6]

end Later

/-- two cells `(x, p)` with the usual pairing -/
def cell : LinearMap.BilinForm K (Fin 2 → K) :=
  LinearMap.mk₂ K (fun v u => v 0 * u 1 - v 1 * u 0) (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

/-- **Control: the bare contact of the card isn't enough for a limit.** Two cells, `S = x₁`,
`c = p₁ + x₂`. Then `w(S,c) = 1` and on both cells together exactly `c` is lost. Afterwards `p₁` and `p₂`
are compatible, but they show `-x₂` and `p₂` of the old state: both digits of cell 2, as if `c` were
replaced by a fully known digit. -/
theorem control_bare_contact :
    let w : LinearMap.BilinForm K (Fin 2 → Fin 2 → K) := pairing fun _ => cell
    let S : Fin 2 → Fin 2 → K := ![![1, 0], ![0, 0]]
    let c : Fin 2 → Fin 2 → K := ![![0, 1], ![1, 0]]
    let p1 : Fin 2 → Fin 2 → K := ![![0, 1], ![0, 0]]
    let p2 : Fin 2 → Fin 2 → K := ![![0, 0], ![0, 1]]
    let x2 : Fin 2 → Fin 2 → K := ![![0, 0], ![1, 0]]
    w S c = 1 ∧ w p1 p2 = 0 ∧ contact w S c p1 = -x2 ∧ contact w S c p2 = p2 ∧ w x2 p2 = 1 := by
  intro w S c p1 p2 x2
  have a1 : w S c = 1 := by simp [w, S, c, pairing_apply, cell, Fin.sum_univ_two]
  have a2 : w S p1 = 1 := by simp [w, S, p1, pairing_apply, cell, Fin.sum_univ_two]
  have a3 : w S p2 = 0 := by simp [w, S, p2, pairing_apply, cell, Fin.sum_univ_two]
  refine ⟨a1, by simp [w, p1, p2, pairing_apply, cell, Fin.sum_univ_two], ?_, by simp [contact_apply, a3],
    by simp [w, x2, p2, pairing_apply, cell, Fin.sum_univ_two]⟩
  rw [contact_apply, a2]
  funext i k
  fin_cases i <;> fin_cases k <;> simp [p1, c, x2]

/-- **The same with an ordinary one-cell reading**, `S = x₁`, `c = p₁`. Afterwards the two combined
digits `p₁ + x₂` and `x₁ + p₂` are compatible, but show `x₂` and `x₁ + p₂` of the old state: with `x₁`
read before, three of the four digits. -/
theorem control_bare_contact_one_cell :
    let w : LinearMap.BilinForm K (Fin 2 → Fin 2 → K) := pairing fun _ => cell
    let S : Fin 2 → Fin 2 → K := ![![1, 0], ![0, 0]]
    let c : Fin 2 → Fin 2 → K := ![![0, 1], ![0, 0]]
    let u : Fin 2 → Fin 2 → K := ![![0, 1], ![1, 0]]
    let v : Fin 2 → Fin 2 → K := ![![1, 0], ![0, 1]]
    let x2 : Fin 2 → Fin 2 → K := ![![0, 0], ![1, 0]]
    w S c = 1 ∧ w u v = 0 ∧ contact w S c u = x2 ∧ contact w S c v = v ∧ w x2 v = 1 := by
  intro w S c u v x2
  have a2 : w S u = 1 := by simp [w, S, u, pairing_apply, cell, Fin.sum_univ_two]
  have a3 : w S v = 0 := by simp [w, S, v, pairing_apply, cell, Fin.sum_univ_two]
  refine ⟨by simp [w, S, c, pairing_apply, cell, Fin.sum_univ_two],
    by simp [w, u, v, pairing_apply, cell, Fin.sum_univ_two], ?_, by simp [contact_apply, a3],
    by simp [w, x2, v, pairing_apply, cell, Fin.sum_univ_two]⟩
  rw [contact_apply, a2]
  funext i k
  fin_cases i <;> fin_cases k <;> simp [u, c, x2]

end Combined

#print axioms Combined.injective_iff
#print axioms Combined.lost_iff
#print axioms Combined.seen_from
#print axioms Combined.keepsAll_iff
#print axioms Combined.no_free_lunch
#print axioms Combined.control_one_cell
#print axioms Combined.exchange_keeps
#print axioms Combined.exchange_moves
#print axioms Combined.control_bare_contact
#print axioms Combined.control_bare_contact_one_cell
