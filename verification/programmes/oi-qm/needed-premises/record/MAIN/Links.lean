import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Prod
/-! Halves `k : I` lie apart and are asked at the same time. `y k = true`: half k is asked for x, otherwise for p.
In the state used here ("complete graph state") the sum of all answers is certain if an odd number of halves is asked for x:
it is c for one x and c + 1 for three. `sees k`: the halves whose questions can influence the answer of k in time.
Hidden state and chance are fixed; the statement holds for each value. -/
open Finset
namespace Links
variable {I : Type*} [Fintype I] [DecidableEq I]

def ask (S : Finset I) : I → Bool := fun k => decide (k ∈ S)

omit [Fintype I] in
/-- an answer that sees at most one of the three questions adds nothing over the four plans -/
theorem one_seen (o : (I → Bool) → ZMod 2) (D : Finset I) (h : ∀ y y', (∀ m ∈ D, y m = y' m) → o y = o y') (i j r : I)
    (few : ¬(i ∈ D ∧ j ∈ D) ∧ ¬(i ∈ D ∧ r ∈ D) ∧ ¬(j ∈ D ∧ r ∈ D)) :
    o (ask {i}) + o (ask {j}) + o (ask {r}) + o (ask {i, j, r}) = 0 := by
  have two : ∀ a b : ZMod 2, a + a + b + b = 0 := by decide
  have two' : ∀ a b : ZMod 2, a + b + a + b = 0 := by decide
  have two'' : ∀ a b : ZMod 2, a + b + b + a = 0 := by decide
  obtain ⟨n1, n2, n3⟩ := few
  by_cases hi : i ∈ D
  · have hj : j ∉ D := fun q => n1 ⟨hi, q⟩
    have hr : r ∉ D := fun q => n2 ⟨hi, q⟩
    have e1 : o (ask {i, j, r}) = o (ask {i}) := h _ _ fun m hm => by
      have a : m ≠ j := fun q => hj (q ▸ hm)
      have b : m ≠ r := fun q => hr (q ▸ hm)
      simp [ask, a, b]
    have e2 : o (ask {r}) = o (ask {j}) := h _ _ fun m hm => by
      have a : m ≠ j := fun q => hj (q ▸ hm)
      have b : m ≠ r := fun q => hr (q ▸ hm)
      simp [ask, a, b]
    rw [e1, e2]; exact two'' _ _
  · by_cases hj : j ∈ D
    · have hr : r ∉ D := fun q => n3 ⟨hj, q⟩
      have e1 : o (ask {i, j, r}) = o (ask {j}) := h _ _ fun m hm => by
        have a : m ≠ i := fun q => hi (q ▸ hm)
        have b : m ≠ r := fun q => hr (q ▸ hm)
        simp [ask, a, b]
      have e2 : o (ask {r}) = o (ask {i}) := h _ _ fun m hm => by
        have a : m ≠ i := fun q => hi (q ▸ hm)
        have b : m ≠ r := fun q => hr (q ▸ hm)
        simp [ask, a, b]
      rw [e1, e2]; exact two' _ _
    · have e1 : o (ask {i, j, r}) = o (ask {r}) := h _ _ fun m hm => by
        have a : m ≠ i := fun q => hi (q ▸ hm)
        have b : m ≠ j := fun q => hj (q ▸ hm)
        simp [ask, a, b]
      have e2 : o (ask {j}) = o (ask {i}) := h _ _ fun m hm => by
        have a : m ≠ i := fun q => hi (q ▸ hm)
        have b : m ≠ j := fun q => hj (q ▸ hm)
        simp [ask, a, b]
      rw [e1, e2]; exact two _ _

/-- **Three questions, no two of which are seen by one and the same half, contradict quantum mechanics.** -/
theorem some_half_sees_two (o : I → (I → Bool) → ZMod 2) (sees : I → Finset I)
    (h : ∀ k y y', (∀ m ∈ sees k, y m = y' m) → o k y = o k y') (i j r : I) (c : ZMod 2)
    (qi : ∑ k, o k (ask {i}) = c) (qj : ∑ k, o k (ask {j}) = c) (qr : ∑ k, o k (ask {r}) = c)
    (q3 : ∑ k, o k (ask {i, j, r}) = c + 1) :
    ∃ k, (i ∈ sees k ∧ j ∈ sees k) ∨ (i ∈ sees k ∧ r ∈ sees k) ∨ (j ∈ sees k ∧ r ∈ sees k) := by
  by_contra no
  push Not at no
  have z : ∑ k, (o k (ask {i}) + o k (ask {j}) + o k (ask {r}) + o k (ask {i, j, r})) = 0 :=
    sum_eq_zero fun k _ => one_seen (o k) (sees k) (h k) i j r
      ⟨fun q => (no k).1 q.1 q.2, fun q => (no k).2.1 q.1 q.2, fun q => (no k).2.2 q.1 q.2⟩
  rw [sum_add_distrib, sum_add_distrib, sum_add_distrib, qi, qj, qr, q3] at z
  have w : ∀ c : ZMod 2, c + c + c + (c + 1) ≠ 0 := by decide
  exact w c z

/-- **Reach must grow with the size of the group.** If every answer sees at most K questions, more than 3K² + 3 halves can't give the quantum answers. -/
theorem reach (o : I → (I → Bool) → ZMod 2) (sees : I → Finset I)
    (h : ∀ k y y', (∀ m ∈ sees k, y m = y' m) → o k y = o k y') (c : ZMod 2) (K : ℕ) (small : ∀ k, (sees k).card ≤ K)
    (one : ∀ i, ∑ k, o k (ask {i}) = c)
    (three : ∀ i j r, i ≠ j → i ≠ r → j ≠ r → ∑ k, o k (ask {i, j, r}) = c + 1) :
    Fintype.card I ≤ 3 * K ^ 2 + 3 := by
  by_contra big
  push Not at big
  set n := Fintype.card I with hn
  let B : Finset (I × I) := (univ.biUnion fun k => sees k ×ˢ sees k) ∪ univ.image fun i => (i, i)
  have cB : B.card ≤ n * K ^ 2 + n := by
    refine (card_union_le _ _).trans (Nat.add_le_add ?_ ?_)
    · refine (card_biUnion_le).trans ?_
      calc ∑ k : I, (sees k ×ˢ sees k).card ≤ ∑ _k : I, K ^ 2 := sum_le_sum fun k _ => by
            rw [card_product, pow_two]; exact Nat.mul_le_mul (small k) (small k)
        _ = n * K ^ 2 := by simp [hn]
    · exact card_image_le.trans (by simp [hn])
  have all : (univ : Finset (I × I × I)) ⊆ (univ.filter fun t => (t.1, t.2.1) ∈ B) ∪ (univ.filter fun t => (t.1, t.2.2) ∈ B)
      ∪ (univ.filter fun t => (t.2.1, t.2.2) ∈ B) := by
    rintro ⟨i, j, r⟩ -
    by_contra no
    simp only [mem_union, mem_filter, mem_univ, true_and, not_or] at no
    obtain ⟨⟨n1, n2⟩, n3⟩ := no
    have key : ∀ a b, (a, b) ∉ B → a ≠ b ∧ ∀ k, ¬(a ∈ sees k ∧ b ∈ sees k) := fun a b q => by
      refine ⟨fun e => q ?_, fun k e => q ?_⟩
      · subst e; exact mem_union_right _ (mem_image_of_mem _ (mem_univ _))
      · exact mem_union_left _ (mem_biUnion.2 ⟨k, mem_univ _, mem_product.2 e⟩)
    obtain ⟨k, q | q | q⟩ := some_half_sees_two o sees h i j r c (one i) (one j) (one r)
      (three i j r (key _ _ n1).1 (key _ _ n2).1 (key _ _ n3).1)
    exacts [(key _ _ n1).2 k q, (key _ _ n2).2 k q, (key _ _ n3).2 k q]
  have fib : ∀ f : I × I × I → (I × I) × I, Function.Injective f →
      (univ.filter fun t => (f t).1 ∈ B).card ≤ (n * K ^ 2 + n) * n := fun f hf => by
    calc _ ≤ (B ×ˢ (univ : Finset I)).card := card_le_card_of_injOn f (fun t ht => by simpa using ht) hf.injOn
      _ ≤ _ := by rw [card_product]; exact Nat.mul_le_mul cB (by simp [hn])
  have a := fib (fun t => ((t.1, t.2.1), t.2.2)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have b := fib (fun t => ((t.1, t.2.2), t.2.1)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have d := fib (fun t => ((t.2.1, t.2.2), t.1)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have tot : n * (n * n) ≤ 3 * ((n * K ^ 2 + n) * n) := by
    calc n * (n * n) = (univ : Finset (I × I × I)).card := by simp [hn]
      _ ≤ _ := (card_le_card all).trans ((card_union_le _ _).trans (Nat.add_le_add_right (card_union_le _ _) _))
      _ ≤ _ := by simp only at a b d; omega
  have np : 0 < n := lt_of_le_of_lt (Nat.zero_le _) big
  have pos : 0 < n * n := Nat.mul_pos np np
  nlinarith

/-- the smallest case: three halves whose answers see only their own question can't do it -/
theorem own_question_only (o : Fin 3 → Bool → ZMod 2) (c : ZMod 2)
    (a : o 0 true + o 1 false + o 2 false = c) (b : o 0 false + o 1 true + o 2 false = c)
    (d : o 0 false + o 1 false + o 2 true = c) : o 0 true + o 1 true + o 2 true ≠ c + 1 := by
  generalize o 0 true = u at *; generalize o 0 false = u' at *; generalize o 1 true = v at *; generalize o 1 false = v' at *
  generalize o 2 true = w at *; generalize o 2 false = w' at *
  revert a b d; revert u u' v v' w w' c; decide

/-- control: with one half that sees all questions it can be done (three halves) -/
theorem control : ∃ o : Fin 3 → (Fin 3 → Bool) → ZMod 2,
    (∑ k, o k (ask {0}) = 0) ∧ (∑ k, o k (ask {1}) = 0) ∧ (∑ k, o k (ask {2}) = 0) ∧ (∑ k, o k (ask {0, 1, 2}) = 1) :=
  ⟨fun k y => if k = 0 ∧ y 0 = true ∧ y 1 = true then 1 else 0, by decide, by decide, by decide, by decide⟩
end Links
#print axioms Links.some_half_sees_two
#print axioms Links.own_question_only
#print axioms Links.control
#print axioms Links.reach
