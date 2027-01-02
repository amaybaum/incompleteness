import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Ring.Finset
/-! MAIN/Links.lean for links that depend on the state: `R k y` = the halves whose questions are read, in the run with questions `y`, on the way to
the answer of k. Which ones are read may depend on what was read before. Only used: same questions on `R k y` give the same answer.
The signs `c i` chosen by B's notes may differ from half to half. -/
open Finset
namespace Adaptive
variable {I : Type*} [Fintype I] [DecidableEq I]
def ask (S : Finset I) : I → Bool := fun k => decide (k ∈ S)

/-- a and b are both met by the answer of k: both read when nobody is asked for x, or b read once a is asked for x -/
def Meets (R : (I → Bool) → Finset I) (a b : I) : Prop := a ∈ R (ask ∅) ∧ (b ∈ R (ask ∅) ∨ b ∈ R (ask {a}))

omit [Fintype I] in
theorem one_read (o : (I → Bool) → ZMod 2) (R : (I → Bool) → Finset I) (h : ∀ y y', (∀ m ∈ R y, y m = y' m) → o y = o y') (i j r : I)
    (n : ∀ a ∈ ({i, j, r} : Finset I), ∀ b ∈ ({i, j, r} : Finset I), a ≠ b → ¬ Meets R a b) (ij : i ≠ j) (ir : i ≠ r) (jr : j ≠ r) :
    o (ask {i}) + o (ask {j}) + o (ask {r}) + o (ask {i, j, r}) = 0 := by
  have two : ∀ a b : ZMod 2, a + b + b + a = 0 ∧ b + a + b + a = 0 ∧ b + b + a + a = 0 := by decide
  have out : ∀ S : Finset I, (∀ a ∈ S, a ∉ R (ask ∅)) → o (ask S) = o (ask ∅) := fun S q =>
    (h _ _ fun m hm => by
      have e : m ∉ S := fun e => q m e hm
      simp [ask, e]).symm
  have big : ∀ a ∈ ({i, j, r} : Finset I), a ∈ R (ask ∅) →
      o (ask {i, j, r}) = o (ask {a}) ∧ ∀ b ∈ ({i, j, r} : Finset I), a ≠ b → o (ask {b}) = o (ask ∅) := fun a ha q => by
    refine ⟨(h _ _ fun m hm => ?_).symm, fun b hb ab => out _ fun c hc => ?_⟩
    · by_cases e : m = a
      · subst e; simp only [ask, mem_singleton, ha]
      · have : m ∉ ({i, j, r} : Finset I) := fun w => n a ha m w (Ne.symm e) ⟨q, Or.inr hm⟩
        simp only [ask, mem_singleton, e, this]
    · rw [mem_singleton.1 hc]; exact fun w => n a ha b hb ab ⟨q, Or.inl w⟩
  have mi : i ∈ ({i, j, r} : Finset I) := by simp
  have mj : j ∈ ({i, j, r} : Finset I) := by simp
  have mr : r ∈ ({i, j, r} : Finset I) := by simp
  by_cases hi : i ∈ R (ask ∅)
  · obtain ⟨e, f⟩ := big i mi hi
    rw [e, f j mj ij, f r mr ir]; exact (two _ _).1
  by_cases hj : j ∈ R (ask ∅)
  · obtain ⟨e, f⟩ := big j mj hj
    rw [e, f i mi ij.symm, f r mr jr]; exact (two _ _).2.1
  by_cases hr : r ∈ R (ask ∅)
  · obtain ⟨e, f⟩ := big r mr hr
    rw [e, f i mi ir.symm, f j mj jr.symm]; exact (two _ _).2.2
  rw [out {i} (by simpa using hi), out {j} (by simpa using hj), out {r} (by simpa using hr),
    out {i, j, r} (by simp only [mem_insert, mem_singleton]; rintro a (rfl | rfl | rfl) <;> assumption)]
  exact (two _ _).1

/-- SEC, N26: edited copy of N22/NEED/Adaptive.lean. Only the answer-wise bounds K k enter, only through their mean square, and only for the runs in which nobody or one half is asked for x.
Bound with links that depend on the state. If answer k reads at most K k questions, the certain sums of the complete
graph state are possible for at most 12 (mean of K²) + 3 halves, whatever signs `c` B's notes gave. -/
theorem reach (o : I → (I → Bool) → ZMod 2) (R : I → (I → Bool) → Finset I)
    (h : ∀ k y y', (∀ m ∈ R k y, y m = y' m) → o k y = o k y') (c : I → ZMod 2) (K : I → ℕ) (small : ∀ k, (R k (ask ∅)).card ≤ K k ∧ ∀ a, (R k (ask {a})).card ≤ K k)
    (one : ∀ i, ∑ k, o k (ask {i}) = c i)
    (three : ∀ i j r, i ≠ j → i ≠ r → j ≠ r → ∑ k, o k (ask {i, j, r}) = c i + c j + c r + 1) :
    Fintype.card I * Fintype.card I ≤ 12 * ∑ k, K k ^ 2 + 3 * Fintype.card I := by
  by_contra big
  push Not at big
  set n := Fintype.card I with hn
  let F : I → Finset (I × I) := fun k => R k (ask ∅) ×ˢ R k (ask ∅) ∪ (R k (ask ∅)).biUnion fun a => ({a} : Finset I) ×ˢ R k (ask {a})
  let B : Finset (I × I) := univ.biUnion F
  let B' : Finset (I × I) := B ∪ B.image Prod.swap ∪ univ.image fun i => (i, i)
  set M := ∑ k, K k ^ 2 with hM
  have cF : ∀ k, (F k).card ≤ 2 * K k ^ 2 := fun k => by
    have a := (small k).1
    have b : (R k (ask ∅) ×ˢ R k (ask ∅)).card ≤ K k ^ 2 := by rw [card_product, pow_two]; exact Nat.mul_le_mul a a
    have d : ((R k (ask ∅)).biUnion fun a => ({a} : Finset I) ×ˢ R k (ask {a})).card ≤ K k ^ 2 := by
      refine (card_biUnion_le_card_mul _ _ (K k) fun x _ => ?_).trans ?_
      · rw [card_product, card_singleton, one_mul]; exact (small k).2 _
      · rw [pow_two]; exact Nat.mul_le_mul_right _ a
    exact (card_union_le _ _).trans (by omega)
  have cB : B.card ≤ 2 * M := by
    rw [hM, mul_sum]; exact card_biUnion_le.trans (sum_le_sum fun k _ => cF k)
  have cB' : B'.card ≤ 4 * M + n := by
    have a : (B.image Prod.swap).card ≤ B.card := card_image_le
    have b : (univ.image fun i : I => (i, i)).card ≤ n := card_image_le
    have d := card_union_le (B ∪ B.image Prod.swap) (univ.image fun i : I => (i, i))
    have e := card_union_le B (B.image Prod.swap)
    calc B'.card ≤ 2 * M + 2 * M + n := by
          refine d.trans (Nat.add_le_add (e.trans (Nat.add_le_add cB (a.trans cB))) b)
      _ = _ := by ring
  have key : ∀ a b, (a, b) ∉ B' → a ≠ b ∧ ∀ k, ¬ Meets (R k) a b ∧ ¬ Meets (R k) b a := fun a b q => by
    have m : ∀ k a b, Meets (R k) a b → (a, b) ∈ B := fun k a b w => by
      refine mem_biUnion.2 ⟨k, mem_univ _, ?_⟩
      rcases w with ⟨u, v | v⟩
      · exact mem_union_left _ (mem_product.2 ⟨u, v⟩)
      · exact mem_union_right _ (mem_biUnion.2 ⟨a, u, mem_product.2 ⟨mem_singleton_self _, v⟩⟩)
    refine ⟨fun e => q ?_, fun k => ⟨fun w => q ?_, fun w => q ?_⟩⟩
    · subst e; exact mem_union_right _ (mem_image_of_mem (fun i : I => (i, i)) (mem_univ a))
    · exact mem_union_left _ (mem_union_left _ (m k a b w))
    · exact mem_union_left _ (mem_union_right _ (mem_image.2 ⟨(b, a), m k b a w, rfl⟩))
  have all : (univ : Finset (I × I × I)) ⊆ (univ.filter fun t => (t.1, t.2.1) ∈ B') ∪ (univ.filter fun t => (t.1, t.2.2) ∈ B')
      ∪ (univ.filter fun t => (t.2.1, t.2.2) ∈ B') := by
    rintro ⟨i, j, r⟩ -
    by_contra no
    simp only [mem_union, mem_filter, mem_univ, true_and, not_or] at no
    obtain ⟨⟨n1, n2⟩, n3⟩ := no
    obtain ⟨ij, a1⟩ := key _ _ n1; obtain ⟨ir, a2⟩ := key _ _ n2; obtain ⟨jr, a3⟩ := key _ _ n3
    have z : ∑ k, (o k (ask {i}) + o k (ask {j}) + o k (ask {r}) + o k (ask {i, j, r})) = 0 :=
      sum_eq_zero fun k _ => one_read (o k) (R k) (h k) i j r (by
        intro a ha b hb ab
        simp only [mem_insert, mem_singleton] at ha hb
        rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
          first | exact absurd rfl ab | exact (a1 k).1 | exact (a1 k).2 | exact (a2 k).1 | exact (a2 k).2 | exact (a3 k).1 | exact (a3 k).2) ij ir jr
    rw [sum_add_distrib, sum_add_distrib, sum_add_distrib, one, one, one, three i j r ij ir jr] at z
    have w : ∀ a b d : ZMod 2, a + b + d + (a + b + d + 1) ≠ 0 := by decide
    exact w _ _ _ z
  have fib : ∀ f : I × I × I → (I × I) × I, Function.Injective f →
      (univ.filter fun t => (f t).1 ∈ B').card ≤ (4 * M + n) * n := fun f hf => by
    calc _ ≤ (B' ×ˢ (univ : Finset I)).card := card_le_card_of_injOn f (fun t ht => by simpa using ht) hf.injOn
      _ ≤ _ := by rw [card_product]; exact Nat.mul_le_mul cB' (by simp [hn])
  have a := fib (fun t => ((t.1, t.2.1), t.2.2)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have b := fib (fun t => ((t.1, t.2.2), t.2.1)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have d := fib (fun t => ((t.2.1, t.2.2), t.1)) (fun s t e => by simp only [Prod.mk.injEq] at e; ext <;> simp [e])
  have tot : n * (n * n) ≤ 3 * ((4 * M + n) * n) := by
    calc n * (n * n) = (univ : Finset (I × I × I)).card := by simp [hn]
      _ ≤ _ := (card_le_card all).trans ((card_union_le _ _).trans (Nat.add_le_add_right (card_union_le _ _) _))
      _ ≤ _ := by simp only at a b d; omega
  have np : 0 < n := Nat.pos_of_ne_zero fun e => by
    have : 12 * M + 3 * n < n * n := big
    rw [e] at this; exact absurd this (Nat.not_lt_zero _)
  have pos : 0 < n * n := Nat.mul_pos np np
  have q : n * n ≤ 3 * (4 * M + n) := by
    refine Nat.le_of_mul_le_mul_left ?_ np
    calc n * (n * n) ≤ _ := tot
      _ = n * (3 * (4 * M + n)) := by ring
  omega
end Adaptive
#print axioms Adaptive.reach
