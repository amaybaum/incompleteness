import Mathlib.Data.Fintype.Card
import Mathlib.Data.Set.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
/-! Growth of the number of cells at a fixed finite alphabet, and reversibility.
`homogeneous`: a map of whole configurations of Z³ that turns a shift by one cell into a shift by k ≥ 2 cells
(every gap is refined in the same way) is never a bijection. Locality is not used.
`box`: M new cells whose contents are fixed by N old cells and b entering symbols take at most q^(N+b) contents.
`forget`: if the patch content at the end is fixed by m old cells, at most q^m contents occur. -/
namespace Expand
abbrev Site := Fin 3 → ℤ
abbrev Conf (A : Type*) := Site → A
def shift {A : Type*} (v : Site) (x : Conf A) : Conf A := fun r => x (r + v)

theorem homogeneous {A : Type*} [Fintype A] (two : 2 ≤ Fintype.card A) {k : ℕ} (hk : 2 ≤ k)
    (f : Conf A → Conf A) (cov : ∀ v x, f (shift v x) = shift ((k:ℤ) • v) (f x)) : ¬ Function.Bijective f := by
  rintro ⟨inj, sur⟩
  -- configurations with period k in every direction, two free values each
  let y : A × A → Conf A := fun p r => if (k:ℤ) ∣ r 0 then p.1 else p.2
  have per : ∀ p v, shift ((k:ℤ) • v) (y p) = y p := by
    intro p v; funext r
    have : (k:ℤ) ∣ r 0 + (k:ℤ) * v 0 ↔ (k:ℤ) ∣ r 0 := by
      constructor
      · intro h; simpa using dvd_sub h (dvd_mul_right (k:ℤ) (v 0))
      · intro h; exact dvd_add h (dvd_mul_right _ _)
    simp only [shift, y, Pi.add_apply, Pi.smul_apply, smul_eq_mul, this]
  choose g hg using sur
  -- their sources are constant
  have const : ∀ p r, g (y p) r = g (y p) 0 := by
    intro p r
    have : shift r (g (y p)) = g (y p) := inj (by rw [cov, hg, per])
    simpa [shift] using congrFun this 0
  have injy : Function.Injective fun p : A × A => g (y p) 0 := by
    intro p p' h
    have e : g (y p) = g (y p') := by funext r; rw [const, const p']; exact h
    have e2 : y p = y p' := by rw [← hg (y p), ← hg (y p'), e]
    have a := congrFun e2 0
    have b := congrFun e2 (fun _ => 1)
    have nd : ¬ (k:ℤ) ∣ 1 := fun h => by
      have := Int.le_of_dvd one_pos h; omega
    simp only [y, Pi.zero_apply, dvd_zero, if_true] at a
    simp only [y, nd, if_false] at b
    exact Prod.ext a b
  have c := Fintype.card_le_of_injective _ injy
  rw [Fintype.card_prod] at c
  nlinarith

theorem box {A : Type*} [Fintype A] (N b M : ℕ) (F : (Fin N → A) × (Fin b → A) → (Fin M → A)) :
    (Set.range F).ncard ≤ Fintype.card A ^ (N+b) := by
  classical
  rw [← Set.image_univ]
  refine (Set.ncard_image_le (Set.toFinite _)).trans ?_
  rw [Set.ncard_univ, Nat.card_eq_fintype_card]
  simp [pow_add]

theorem box_not_onto {A : Type*} [Fintype A] (two : 2 ≤ Fintype.card A) {N b M : ℕ} (h : N + b < M)
    (F : (Fin N → A) × (Fin b → A) → (Fin M → A)) : ¬ Function.Surjective F := by
  classical
  intro s
  have c := Fintype.card_le_of_surjective F s
  simp only [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, ← pow_add] at c
  exact absurd c (not_le.2 (Nat.pow_lt_pow_right (by omega) h))

/-- a patch whose final content is fixed by the values on m old cells -/
theorem forget {A X C : Type*} [Fintype A] (m : ℕ) (old : X → Fin m → A) (final : X → C) (G : (Fin m → A) → C)
    (h : ∀ x, final x = G (old x)) : (Set.range final).ncard ≤ Fintype.card A ^ m := by
  classical
  have sub : Set.range final ⊆ Set.range G := by rintro _ ⟨x, rfl⟩; exact ⟨old x, (h x).symm⟩
  refine (Set.ncard_le_ncard sub (Set.toFinite _)).trans ?_
  rw [← Set.image_univ]
  refine (Set.ncard_image_le (Set.toFinite _)).trans ?_
  rw [Set.ncard_univ, Nat.card_eq_fintype_card]; simp
end Expand
#print axioms Expand.homogeneous
#print axioms Expand.box
#print axioms Expand.box_not_onto
#print axioms Expand.forget
