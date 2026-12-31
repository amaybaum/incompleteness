import Mathlib
/-! Line B3. How many hidden states a group of n+1 carriers needs.
A start is written by phase contacts f; the question s is asked afterwards and answers a pair
{y, y+s} together with one bit, which is surely f y + f (y+s) (quantum rule, `sure_answer`).
Hidden states Λ: everything within reach of the question, contacts and surroundings included.
Any reaction, memory or later history is allowed: only the first answer is used. -/
namespace B3
open Finset

abbrev V (n : ℕ) := Fin (n+1) → ZMod 2

/-- quantum side: the answer with the wrong bit has amplitude 0 -/
theorem sure_answer (a b c : ZMod 2) (h : c ≠ a + b) :
    ((-1 : ℤ) ^ a.val + (-1) ^ c.val * (-1) ^ b.val) = 0 := by
  revert a b c; decide

lemma det_count {n : ℕ} (A : Finset (V n → ZMod 2)) (Z : Finset (V n))
    (h : ∀ f ∈ A, ∀ g ∈ A, (∀ x ∉ Z, f x = g x) → f = g) :
    A.card * 2 ^ Z.card ≤ 2 ^ Fintype.card (V n) := by
  classical
  have h1 : A.card ≤ Fintype.card ({x // x ∉ Z} → ZMod 2) := by
    rw [← Finset.card_univ]
    refine Finset.card_le_card_of_injOn (fun f x => f x.1) (by simp) ?_
    intro f hf g hg e
    exact h f hf g hg (fun x hx => congrFun e ⟨x, hx⟩)
  have h2 : Fintype.card ({x // x ∉ Z} → ZMod 2) = 2 ^ (Fintype.card (V n) - Z.card) := by
    rw [Fintype.card_fun, ZMod.card]; congr 1
    rw [Fintype.card_subtype_compl]; simp
  calc A.card * 2 ^ Z.card ≤ 2 ^ (Fintype.card (V n) - Z.card) * 2 ^ Z.card :=
        Nat.mul_le_mul_right _ (h2 ▸ h1)
    _ = 2 ^ Fintype.card (V n) := by
        rw [← pow_add, Nat.sub_add_cancel (Finset.card_le_univ Z)]

lemma one_state {n : ℕ} (A : Finset (V n → ZMod 2)) (y : V n → V n) (b : V n → ZMod 2)
    (hb : ∀ f ∈ A, ∀ s, s 0 = 1 → b s = f (y s) + f (y s + s)) (k : ℕ) (hk : k*k ≤ 2^n) :
    A.card * 2 ^ k ≤ 2 ^ Fintype.card (V n) := by
  classical
  let S : Finset (V n) := univ.filter (fun s => s 0 = 1)
  have hS : S.card = 2 ^ n := by
    let e : (Fin n → ZMod 2) → V n := fun t => Fin.cons 1 t
    have : S = univ.image e := by
      ext s; simp only [S, e, mem_filter, mem_univ, true_and, mem_image]
      constructor
      · intro h; exact ⟨Fin.tail s, by rw [← h]; exact Fin.cons_self_tail s⟩
      · rintro ⟨t, rfl⟩; simp
    rw [this, card_image_of_injective _ (Fin.cons_right_injective _)]
    simp
  have two : ∀ a : ZMod 2, a + a = 0 := by decide
  have twoV : ∀ a : V n, a + a = 0 := fun a => funext fun i => two _
  let z : V n → V n := fun s => if y s 0 = 1 then y s else y s + s
  let z' : V n → V n := fun s => z s + s
  have back : ∀ s, z' s + s = z s := fun s => by simp only [z', add_assoc, twoV, add_zero]
  have bits : ∀ a : ZMod 2, a ≠ 1 → a = 0 := by decide
  have z1 : ∀ s ∈ S, z s 0 = 1 := by
    intro s hs; have hs' : s 0 = 1 := by simpa [S] using hs
    by_cases h : y s 0 = 1
    · simp [z, h]
    · simp [z, bits _ h, hs']
  have z0 : ∀ s ∈ S, z' s 0 = 0 := by
    intro s hs; have hs' : s 0 = 1 := by simpa [S] using hs
    have := z1 s hs
    simp only [z', Pi.add_apply, this, hs']; decide
  have val : ∀ f ∈ A, ∀ s ∈ S, b s = f (z s) + f (z' s) := by
    intro f hf s hs; have hs' : s 0 = 1 := by simpa [S] using hs
    rw [hb f hf s hs']
    by_cases h : y s 0 = 1
    · simp [z, z', h]
    · have : y s + s + s = y s := by rw [add_assoc, twoV, add_zero]
      simp only [z', z, h, if_false, this]; ring
  have solve : ∀ a b c d e : ZMod 2, e = a + b → e = c + d → b = d → a = c := by decide
  have solve' : ∀ a b c d e : ZMod 2, e = a + b → e = c + d → a = c → b = d := by decide
  have c1 := det_count A (S.image z) (by
    intro f hf g hg e; funext x
    by_cases hx : x ∈ S.image z
    · obtain ⟨s, hs, rfl⟩ := mem_image.mp hx
      refine solve _ _ _ _ _ (val f hf s hs) (val g hg s hs) (e _ ?_)
      intro h; obtain ⟨t, ht, h⟩ := mem_image.mp h
      have := z1 t ht; rw [h, z0 s hs] at this; exact absurd this (by decide)
    · exact e x hx)
  have c2 := det_count A (S.image z') (by
    intro f hf g hg e; funext x
    by_cases hx : x ∈ S.image z'
    · obtain ⟨s, hs, rfl⟩ := mem_image.mp hx
      refine solve' _ _ _ _ _ (val f hf s hs) (val g hg s hs) (e _ ?_)
      intro h; obtain ⟨t, ht, h⟩ := mem_image.mp h
      have := z0 t ht; rw [h, z1 s hs] at this; exact absurd this (by decide)
    · exact e x hx)
  have prod : S.card ≤ (S.image z).card * (S.image z').card := by
    rw [← card_product]
    refine card_le_card_of_injOn (fun s => (z s, z' s)) ?_ ?_
    · intro s hs
      simp only [coe_product, Set.mem_prod, mem_coe]
      exact ⟨mem_image_of_mem z hs, mem_image_of_mem z' hs⟩
    · intro s _ t _ e
      simp only [Prod.mk.injEq] at e
      have h1 : z s + z' s = s := by simp only [z', ← add_assoc, twoV, zero_add]
      have h2 : z t + z' t = t := by simp only [z', ← add_assoc, twoV, zero_add]
      rw [← h1, ← h2, e.1, e.2]
  rw [hS] at prod
  rcases le_or_gt k (S.image z).card with h | h
  · exact le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) h)) c1
  rcases le_or_gt k (S.image z').card with h' | h'
  · exact le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) h')) c2
  · exact absurd (lt_of_lt_of_le (Nat.mul_lt_mul'' h h') hk) (not_lt.mpr prod)

/-- **Hidden states needed by n+1 carriers.** Every phase start f is possible, every question s
with s₀ = 1 may be asked afterwards and freely, and no answer occurs that is impossible for f.
Then |Λ| ≥ 2^k for every k with k² ≤ 2^n. -/
theorem hidden_states_needed {n : ℕ} {Λ : Type*} [Fintype Λ] (start : (V n → ZMod 2) → Set Λ)
    (possible : ∀ f, (start f).Nonempty)
    (answer : Λ → V n → Set (V n × ZMod 2)) (answers : ∀ l s, (answer l s).Nonempty)
    (sure : ∀ f, ∀ l ∈ start f, ∀ s, s 0 = 1 → ∀ r ∈ answer l s, r.2 = f r.1 + f (r.1 + s))
    (k : ℕ) (hk : k * k ≤ 2 ^ n) : 2 ^ k ≤ Fintype.card Λ := by
  classical
  let A : Λ → Finset (V n → ZMod 2) := fun l => univ.filter (fun f => l ∈ start f)
  have each : ∀ l, (A l).card * 2 ^ k ≤ 2 ^ Fintype.card (V n) := by
    intro l
    refine one_state (A l) (fun s => (answers l s).some.1) (fun s => (answers l s).some.2) ?_ k hk
    intro f hf s hs
    exact sure f l (by simpa [A] using hf) s hs _ (answers l s).some_mem
  have cover : (univ : Finset (V n → ZMod 2)) ⊆ univ.biUnion A := by
    intro f _; obtain ⟨l, hl⟩ := possible f
    exact mem_biUnion.mpr ⟨l, mem_univ _, by simpa [A] using hl⟩
  have tot : 2 ^ Fintype.card (V n) ≤ ∑ l, (A l).card := by
    have := (card_le_card cover).trans card_biUnion_le
    simpa [Fintype.card_fun, ZMod.card] using this
  have : 2 ^ Fintype.card (V n) * 2 ^ k ≤ Fintype.card Λ * 2 ^ Fintype.card (V n) := by
    calc _ ≤ (∑ l, (A l).card) * 2 ^ k := Nat.mul_le_mul_right _ tot
      _ = ∑ l, (A l).card * 2 ^ k := by rw [sum_mul]
      _ ≤ ∑ _l : Λ, 2 ^ Fintype.card (V n) := sum_le_sum (fun l _ => each l)
      _ = _ := by simp
  rw [mul_comm] at this
  exact Nat.le_of_mul_le_mul_right this (by positivity)

/-- The same for a region of finitely many cells with q values each. -/
theorem region_bound {n q : ℕ} {Cell : Type*} [Fintype Cell] [DecidableEq Cell]
    (start : (V n → ZMod 2) → Set (Cell → Fin q)) (possible : ∀ f, (start f).Nonempty)
    (answer : (Cell → Fin q) → V n → Set (V n × ZMod 2)) (answers : ∀ l s, (answer l s).Nonempty)
    (sure : ∀ f, ∀ l ∈ start f, ∀ s, s 0 = 1 → ∀ r ∈ answer l s, r.2 = f r.1 + f (r.1 + s))
    (k : ℕ) (hk : k * k ≤ 2 ^ n) : 2 ^ k ≤ q ^ Fintype.card Cell := by
  simpa using hidden_states_needed start possible answer answers sure k hk
end B3
#print axioms B3.hidden_states_needed
#print axioms B3.region_bound
