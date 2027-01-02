import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination

/-! # What known digits of the supplies cost -/
namespace Known
open Finset Module

variable {K M A : Type*} [Field K] [AddCommGroup M] [Module K M] [AddCommGroup A] [Module K A]

/-- the pairing of message and supplies together: the sum of the two -/
def pair (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A) : LinearMap.BilinForm K (M × A) :=
  w.compl₁₂ (LinearMap.fst K M A) (LinearMap.fst K M A) +
    a.compl₁₂ (LinearMap.snd K M A) (LinearMap.snd K M A)

theorem pair_apply (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A) (v u : M × A) :
    pair w a v u = w v.1 u.1 + a v.2 u.2 := rfl

/-- all digits of `L` are compatible with each other -/
def Compatible {E : Type*} [AddCommGroup E] [Module K E] (w : LinearMap.BilinForm K E)
    (L : Submodule K E) : Prop := ∀ v ∈ L, ∀ u ∈ L, w v u = 0

/-- the message digits that follow from the read digits `L` and the known supply digits `X` -/
def known (L : Submodule K (M × A)) (X : Submodule K A) : Submodule K M :=
  (L ⊔ X.map (LinearMap.inr K M A)).comap (LinearMap.inl K M A)

theorem mem_known (L : Submodule K (M × A)) (X : Submodule K A) (m : M) :
    m ∈ known L X ↔ ∃ l ∈ L, ∃ x ∈ X, (m, (0 : A)) = l + (0, x) := by
  simp only [known, Submodule.mem_comap, Submodule.mem_sup, Submodule.mem_map, LinearMap.inl_apply]
  constructor
  · rintro ⟨l, hl, _, ⟨x, hx, rfl⟩, e⟩; exact ⟨l, hl, x, hx, e.symm⟩
  · rintro ⟨l, hl, x, hx, e⟩; exact ⟨l, hl, _, ⟨x, hx, rfl⟩, e.symm⟩

/-- **Statement 2.** Read digits compatible, known supply digits compatible. NOT needed: that the read
digits are compatible with the known supply digits. Then the known message digits are compatible. -/
theorem known_compatible (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A)
    (L : Submodule K (M × A)) (X : Submodule K A) (hL : Compatible (pair w a) L)
    (hX : Compatible a X) : Compatible w (known L X) := by
  intro m hm m' hm'
  obtain ⟨l, hl, x, hx, e⟩ := (mem_known _ _ _).1 hm
  obtain ⟨l', hl', x', hx', e'⟩ := (mem_known _ _ _).1 hm'
  have h := hL l hl l' hl'
  have g := hX x hx x' hx'
  have q := congrArg Prod.fst e; have r := congrArg Prod.snd e
  have q' := congrArg Prod.fst e'; have r' := congrArg Prod.snd e'
  simp only [Prod.fst_add, Prod.snd_add, add_zero] at q r q' r'
  have t : l.2 = -x := eq_neg_of_add_eq_zero_left r.symm
  have t' : l'.2 = -x' := eq_neg_of_add_eq_zero_left r'.symm
  rw [pair_apply, ← q, ← q', t, t'] at h
  simpa [g] using h

theorem half {n : ℕ} [FiniteDimensional K M] (w : LinearMap.BilinForm K M)
    (hn : w.Nondegenerate) (hd : finrank K M = 2 * n) (N : Submodule K M) (hN : Compatible w N) :
    finrank K N ≤ n := by
  have le : N ≤ w.orthogonal N := fun m hm u hu => hN u hu m hm
  have h1 := Submodule.finrank_mono le
  rw [LinearMap.BilinForm.finrank_orthogonal hn] at h1
  have := Submodule.finrank_le N
  omega

/-- **The limit in dimensions**: of the `2n` message digits at most `n` are known. -/
theorem known_half {n : ℕ} [FiniteDimensional K M] (w : LinearMap.BilinForm K M)
    (hn : w.Nondegenerate) (hd : finrank K M = 2 * n) (a : LinearMap.BilinForm K A)
    (L : Submodule K (M × A)) (X : Submodule K A) (hL : Compatible (pair w a) L)
    (hX : Compatible a X) : finrank K (known L X) ≤ n :=
  half w hn hd _ (known_compatible w a L X hL hX)

/-- **The bound with known digits.** `X`: the known supply digits, no longer compatible; `Y ⊆ X` any
compatible part (take the largest). Then `dim K_M ≤ n + (dim X - dim Y)`. -/
theorem known_price {n : ℕ} [FiniteDimensional K M] [FiniteDimensional K A] (w : LinearMap.BilinForm K M)
    (hn : w.Nondegenerate) (hd : finrank K M = 2 * n) (a : LinearMap.BilinForm K A)
    (L : Submodule K (M × A)) (X Y : Submodule K A) (hL : Compatible (pair w a) L) (hYX : Y ≤ X)
    (hY : Compatible a Y) : finrank K (known L X) + finrank K Y ≤ n + finrank K X := by
  have base := known_half w hn hd a L Y hL hY
  have dimK : ∀ Z : Submodule K A, finrank K (known L Z) = finrank K
      (LinearMap.range (LinearMap.inl K M A) ⊓ (L ⊔ Z.map (LinearMap.inr K M A)) : Submodule K (M × A)) := by
    intro Z
    rw [← Submodule.map_comap_eq]
    exact (Submodule.equivMapOfInjective _ LinearMap.inl_injective _).finrank_eq
  have dimZ : ∀ Z : Submodule K A, finrank K (Z.map (LinearMap.inr K M A)) = finrank K Z := fun Z =>
    (Submodule.equivMapOfInjective _ LinearMap.inr_injective _).finrank_eq.symm
  rw [dimK] at base ⊢
  set R := LinearMap.range (LinearMap.inl K M A)
  set X' := X.map (LinearMap.inr K M A) with hX'
  set Y' := Y.map (LinearMap.inr K M A) with hY'
  have hYX' : Y' ≤ X' := Submodule.map_mono hYX
  have dX : finrank K X' = finrank K X := dimZ X
  have dY : finrank K Y' = finrank K Y := dimZ Y
  -- `L + X` is at most `dim X - dim Y` larger than `L + Y`
  have g1 := Submodule.finrank_sup_add_finrank_inf_eq (L ⊔ Y') X'
  rw [sup_assoc, sup_eq_right.2 hYX'] at g1
  have g2 : finrank K Y' ≤ finrank K ((L ⊔ Y') ⊓ X' : Submodule K (M × A)) :=
    Submodule.finrank_mono (le_inf le_sup_right hYX')
  -- so is its part in the message
  have g3 := Submodule.finrank_sup_add_finrank_inf_eq (R ⊓ (L ⊔ X')) (L ⊔ Y')
  have le : L ⊔ Y' ≤ L ⊔ X' := sup_le_sup_left hYX' L
  rw [inf_assoc, inf_eq_right.2 le] at g3
  have g4 : finrank K (R ⊓ (L ⊔ X') ⊔ (L ⊔ Y') : Submodule K (M × A)) ≤ finrank K (L ⊔ X' : Submodule K (M × A)) :=
    Submodule.finrank_mono (sup_le inf_le_right le)
  omega

/-! ## Controls: one pair `(x, p)` as message, one pair as supply -/

/-- the usual pairing of `(x, p)` -/
def cell : LinearMap.BilinForm K (K × K) :=
  LinearMap.mk₂ K (fun v u => v.1 * u.2 - v.2 * u.1) (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

/-- `cell` meets the hypotheses of the limit, with `n = 1` -/
theorem cell_ok : (cell (K := K)).IsAlt ∧ (cell (K := K)).Nondegenerate ∧ finrank K (K × K) = 2 * 1 := by
  have alt : (cell (K := K)).IsAlt := fun v => by simp [cell]; ring
  refine ⟨alt, ?_, by simp⟩
  have l : ∀ v : K × K, (∀ u, cell v u = 0) → v = 0 := fun v h => by
    have h1 := h (0, 1); have h2 := h (1, 0)
    simp [cell] at h1 h2
    exact Prod.ext h1 h2
  exact ⟨l, fun u h => l u fun v => by rw [← alt.neg_eq, h, neg_zero]⟩

/-- the two combined digits `x + x'` and `p - p'` -/
def both : Submodule K ((K × K) × (K × K)) where
  carrier := {v | v.2 = (v.1.1, -v.1.2)}
  add_mem' := by
    intro v u hv hu
    simp only [Set.mem_ofPred_eq] at *
    simp [hv, hu, add_comm]
  zero_mem' := by simp; rfl
  smul_mem' := by
    intro c v hv
    simp only [Set.mem_ofPred_eq] at *
    simp [hv]

/-- **Control.** Read `x + x'` and `p - p'`; they are compatible. If the supply's pair is fully known
(`X` = everything, not compatible), the whole message is known: 2 of 2 digits, not 1. -/
theorem control_known_pair :
    Compatible (pair cell cell) (both (K := K)) ∧ known (both (K := K)) ⊤ = ⊤ := by
  constructor
  · intro v hv u hu
    change v.2 = _ at hv
    change u.2 = _ at hu
    rw [pair_apply, hv, hu]; simp [cell]
  · rw [eq_top_iff]
    intro m _
    rw [mem_known]
    exact ⟨(m, (m.1, -m.2)), rfl, -(m.1, -m.2), trivial, by simp; rfl⟩

/-- The bound is reached: here `n = 1`, `dim X = 2`, `dim Y = 1`, and `dim K_M = 2 = n + (2 - 1)`. -/
theorem price_reached : finrank K (known (both (K := K)) ⊤) = 1 + 1 ∧
    finrank K (⊤ : Submodule K (K × K)) = 2 ∧
    finrank K (Submodule.span K {((1, 0) : K × K)}) = 1 ∧
    Compatible cell (Submodule.span K {((1, 0) : K × K)}) := by
  refine ⟨by rw [control_known_pair.2]; simp, by simp, finrank_span_singleton (by simp), ?_⟩
  intro v hv u hu
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hv
  obtain ⟨d, rfl⟩ := Submodule.mem_span_singleton.1 hu
  simp [cell]

end Known

#print axioms Known.known_price
#print axioms Known.price_reached
