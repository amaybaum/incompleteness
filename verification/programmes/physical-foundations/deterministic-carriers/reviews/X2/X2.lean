import Mathlib
open Finset
namespace X2

/-- a test: never a negative chance on the states C -/
def Test {V : Type*} [AddCommGroup V] [Module ℝ V] (C : Set V) (f : V →ₗ[ℝ] ℝ) : Prop := ∀ x ∈ C, 0 ≤ f x

/-- **Finitely many contents and "every test exists" (T) alone give finitely many pure states.** Certainty (E) is not used.
`T`: each test is realised by chances `xi` on the contents. `bip`: C is closed, convex, a cone (given in dual form).
`pure`: p i is on an extreme ray. `diff`: different indices are different states. Then at most N-choose-N/2 of them. -/
theorem few_pure_states_from_T {V Λ I : Type*} [AddCommGroup V] [Module ℝ V] [Fintype Λ] [DecidableEq Λ]
    (C : Set V) (p : I → V) (hp : ∀ i, p i ∈ C) (mu : I → Λ → ℝ) (m0 : ∀ i l, 0 ≤ mu i l)
    (T : ∀ f, Test C f → ∃ xi : Λ → ℝ, (∀ l, 0 ≤ xi l) ∧ ∀ i, f (p i) = ∑ l, mu i l * xi l)
    (bip : ∀ x, (∀ f, Test C f → 0 ≤ f x) → x ∈ C)
    (pure : ∀ i, ∀ x ∈ C, ∀ y ∈ C, p i = x + y → ∃ t : ℝ, y = t • p i)
    (diff : ∀ i j, (∃ t : ℝ, p j = t • p i) → i = j) :
    Finite I ∧ Nat.card I ≤ (Fintype.card Λ).choose (Fintype.card Λ / 2) := by
  classical
  let S : I → Finset Λ := fun i => univ.filter fun l => 0 < mu i l
  have key : ∀ i j, S j ⊆ S i → i = j := by
    intro i j sub
    let c : ℝ := 1 + ∑ l, mu j l / mu i l
    have q0 : ∀ l, 0 ≤ mu j l / mu i l := fun l => div_nonneg (m0 j l) (m0 i l)
    have cpos : 0 < c := by have := Finset.sum_nonneg fun l (_ : l ∈ univ) => q0 l; simp only [c]; linarith
    have le : ∀ l, mu j l ≤ c * mu i l := by
      intro l
      rcases (m0 j l).eq_or_lt with e | e
      · rw [← e]; exact mul_nonneg cpos.le (m0 i l)
      · have hi : 0 < mu i l := by
          have : l ∈ S i := sub (by simpa [S] using e)
          simpa [S] using this
        have h1 : mu j l / mu i l ≤ c := by
          have := Finset.single_le_sum (f := fun l => mu j l / mu i l) (fun l _ => q0 l) (mem_univ l)
          simp only [c]; linarith
        exact (div_le_iff₀ hi).1 h1
    have hx : p i - c⁻¹ • p j ∈ C := by
      apply bip; intro f hf
      obtain ⟨xi, x0, hxi⟩ := T f hf
      have h2 : f (p j) ≤ c * f (p i) := by
        rw [hxi, hxi, mul_sum]
        refine sum_le_sum fun l _ => ?_
        rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right (le l) (x0 l)
      simp only [map_sub, map_smul, smul_eq_mul]
      have : c⁻¹ * f (p j) ≤ f (p i) := by rw [inv_mul_le_iff₀ cpos]; exact h2
      linarith
    have hy : c⁻¹ • p j ∈ C := by
      apply bip; intro f hf
      simp only [map_smul, smul_eq_mul]
      exact mul_nonneg (inv_nonneg.2 cpos.le) (hf _ (hp j))
    obtain ⟨t, ht⟩ := pure i _ hx _ hy (by simp)
    refine diff i j ⟨c * t, ?_⟩
    rw [mul_smul, ← ht, smul_smul, mul_inv_cancel₀ cpos.ne', one_smul]
  have inj : Function.Injective S := fun i j h => key i j (h ▸ Subset.refl _)
  have fin : Finite I := Finite.of_injective S inj
  refine ⟨fin, ?_⟩
  have := Fintype.ofFinite I
  have A : IsAntichain (· ⊆ ·) ((univ.image S : Finset (Finset Λ)) : Set (Finset Λ)) := by
    intro a ha b hb hab s
    simp only [coe_image, coe_univ, Set.image_univ, Set.mem_range] at ha hb
    obtain ⟨i, rfl⟩ := ha; obtain ⟨j, rfl⟩ := hb
    exact hab (by rw [key j i s])
  have := A.sperner
  rwa [card_image_of_injective _ inj, card_univ, ← Nat.card_eq_fintype_card] at this

/-! Sign rule of B's mark may depend on A's question: the value 3 occurs, silently. Two hidden signs h, k (Bool: true = minus). -/
def sg (b : Bool) : ℤ := if b then -1 else 1
/-- A's mark -/
def a (_s : Bool) (h _k : Bool) : ℤ := sg h
/-- B's mark after question y when A asked s -/
def b (s y : Bool) (h k : Bool) : ℤ := if s && y then sg k else sg h
/-- four times the mean over the two fair signs -/
def av (f : Bool → Bool → ℤ) : ℤ := f false false + f false true + f true false + f true true

/-- every single mark is fair for all questions, each mark turns by a sign under each turn of h or k, and S = 12/4 = 3 -/
theorem three_is_possible :
    (∀ s, av (a s) = 0) ∧ (∀ s y, av (b s y) = 0) ∧
    (∀ s y, (∀ h k, b s y (!h) k = b s y h k) ∨ (∀ h k, b s y (!h) k = - b s y h k)) ∧
    (∀ s y, (∀ h k, b s y h (!k) = b s y h k) ∨ (∀ h k, b s y h (!k) = - b s y h k)) ∧
    av (fun h k => a false h k * b false false h k) + av (fun h k => a false h k * b false true h k)
      + av (fun h k => a true h k * b true false h k) - av (fun h k => a true h k * b true true h k) = 4 * 3 := by
  decide

/-- **Three wings.** If the only certain products are the four with an even number of second questions and no fixed marks fit,
the product of the four signs is -1; if it is +1, fixed marks fit. (e0 = 000, e1 = 011, e2 = 101, e3 = 110.) -/
theorem three_wings (e0 e1 e2 e3 : Bool) :
    (∃ a0 a1 b0 b1 c0 c1 : Bool, (a0 ^^ b0 ^^ c0) = e0 ∧ (a0 ^^ b1 ^^ c1) = e1 ∧ (a1 ^^ b0 ^^ c1) = e2 ∧ (a1 ^^ b1 ^^ c0) = e3)
      ↔ (e0 ^^ e1 ^^ e2 ^^ e3) = false := by
  revert e0 e1 e2 e3; decide
end X2
#print axioms X2.few_pure_states_from_T
#print axioms X2.three_is_possible
#print axioms X2.three_wings
