import Mathlib

/-!
# What a finite observer can and cannot hold

* `known_le`, `hidden_ge` : a content set with at most `2^M` elements determines at most `M` of `N` independent bits.
* `exterior_keeps` : if the joint map is injective, the exterior distinguishes the words that the content does not.
* `choose` : for every choice of `M` of the `N` bits a permutation of the cells puts these into the observer's cells.
* `saturated`, `no_return` : if every fresh symbol can be read from the new content, whatever the old one, and there are no more
  inflow symbols than fresh symbols, two histories with equal content and equal later readings have equal contents for ever.
* `spare_bit` : with one more bit of inflow this fails.
-/

namespace HiddenShare
open Finset

/-- CAPACITY. If the content determines every bit of `K` for all words, then 2^|K| ≤ number of contents. -/
theorem known_le {N : ℕ} {C : Type*} [Fintype C] (enc : (Fin N → Bool) → C) (K : Finset (Fin N))
    (dec : C → Fin N → Bool) (h : ∀ w, ∀ i ∈ K, dec (enc w) i = w i) : 2 ^ K.card ≤ Fintype.card C := by
  classical
  let f : (K → Bool) → C := fun v => enc (fun i => if hi : i ∈ K then v ⟨i, hi⟩ else false)
  have inj : Function.Injective f := by
    intro v v' e
    funext ⟨i, hi⟩
    have a := h (fun i => if hi : i ∈ K then v ⟨i, hi⟩ else false) i hi
    have b := h (fun i => if hi : i ∈ K then v' ⟨i, hi⟩ else false) i hi
    simp only [hi, dite_true] at a b
    rw [← a, ← b]; exact congrArg (fun c => dec c i) e
  have := Fintype.card_le_of_injective f inj
  simpa using this

/-- at least N - M bits are hidden at that moment -/
theorem hidden_ge {N M : ℕ} {C : Type*} [Fintype C] (cap : Fintype.card C ≤ 2 ^ M)
    (enc : (Fin N → Bool) → C) (K : Finset (Fin N)) (dec : C → Fin N → Bool)
    (h : ∀ w, ∀ i ∈ K, dec (enc w) i = w i) : N - M ≤ (Finset.univ \ K).card := by
  have a := (known_le enc K dec h).trans cap
  have b : K.card ≤ M := (Nat.pow_le_pow_iff_right (by norm_num)).1 a
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ K)]; simp; omega

/-- nothing is destroyed: for some content the exterior still distinguishes 2^(N-M) words -/
theorem exterior_keeps {N M : ℕ} {C E : Type*} [Fintype C] [DecidableEq C] [Fintype E] [DecidableEq E]
    (hMN : M ≤ N) (cap : Fintype.card C ≤ 2 ^ M) (world : (Fin N → Bool) → C × E)
    (rev : Function.Injective world) :
    ∃ c, 2 ^ (N - M) ≤ ((Finset.univ.filter fun w => (world w).1 = c).image fun w => (world w).2).card := by
  by_contra hc
  push Not at hc
  have key : Fintype.card (Fin N → Bool) = ∑ c : C, (Finset.univ.filter fun w => (world w).1 = c).card := by
    rw [← Finset.card_univ]; exact Finset.card_eq_sum_card_fiberwise (fun _ _ => Finset.mem_univ _)
  have small : ∀ c, (Finset.univ.filter fun w => (world w).1 = c).card < 2 ^ (N - M) := by
    intro c
    have := hc c
    rwa [Finset.card_image_of_injOn] at this
    intro x hx y hy e
    simp at hx hy
    exact rev (Prod.ext (hx.trans hy.symm) e)
  have ne : Nonempty C := ⟨(world fun _ => false).1⟩
  have lt : ∑ c : C, (Finset.univ.filter fun w => (world w).1 = c).card < ∑ _c : C, 2 ^ (N - M) :=
    Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun c _ => small c)
  rw [← key] at lt
  simp at lt
  have : Fintype.card C * 2 ^ (N - M) ≤ 2 ^ M * 2 ^ (N - M) := Nat.mul_le_mul_right _ cap
  rw [← pow_add, Nat.add_sub_cancel' hMN] at this
  omega

/-- TRADE. A full observer (|K| = M) that calls back a bit outside K must lose one inside K. -/
theorem trade {N M : ℕ} (K K' : Finset (Fin N)) (full : K.card = M) (cap : K'.card ≤ M)
    (i : Fin N) (hi : i ∈ K') (out : i ∉ K) : ∃ j ∈ K, j ∉ K' := by
  by_contra h
  push Not at h
  have : insert i K ⊆ K' := by
    intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx
    · exact hi
    · exact h x hx
  have := Finset.card_le_card this
  rw [Finset.card_insert_of_notMem out] at this
  omega

/-- FREEDOM. Which bits are inside is up to the observer: for every choice `g` of M cells of a store of N cells
    some rearrangement of the cells (a reversible operation) shows exactly those bits in the observer's cells. -/
theorem choose {N M : ℕ} (at0 : Fin M → Fin N) (h0 : Function.Injective at0)
    (g : Fin M → Fin N) (hg : Function.Injective g) :
    ∃ p : Equiv.Perm (Fin N), ∀ (w : Fin N → Bool) (j : Fin M), (w ∘ p) (at0 j) = w (g j) := by
  classical
  refine ⟨((Equiv.ofInjective at0 h0).symm.trans (Equiv.ofInjective g hg)).extendSubtype, fun w j => ?_⟩
  have := Equiv.extendSubtype_apply_of_mem ((Equiv.ofInjective at0 h0).symm.trans (Equiv.ofInjective g hg))
    (at0 j) ⟨j, rfl⟩
  simp only [Function.comp, this, Equiv.trans_apply]
  congr 1
  have : (Equiv.ofInjective at0 h0).symm ⟨at0 j, ⟨j, rfl⟩⟩ = j := Equiv.ofInjective_symm_apply h0 j
  rw [this]; rfl

/-- SATURATED PORT. One round: new content F c u from the old content c and the inflow u.
    If for every old content every fresh symbol can be read off the new content, and there are no more inflow
    symbols than fresh symbols, then the new content is a function of the old content and the fresh symbol. -/
theorem saturated {C U B : Type*} [Fintype U] [Fintype B] (F : C → U → C) (r : C → B)
    (card : Fintype.card U ≤ Fintype.card B) (fresh : ∀ c, Function.Surjective fun u => r (F c u)) :
    ∃ G : C → B → C, ∀ c u, F c u = G c (r (F c u)) := by
  classical
  refine ⟨fun c b => F c (Function.surjInv (fresh c) b), fun c u => ?_⟩
  have e : Fintype.card U = Fintype.card B := le_antisymm card (Fintype.card_le_of_surjective _ (fresh c))
  have inj : Function.Injective fun u => r (F c u) :=
    ((Fintype.bijective_iff_surjective_and_card _).2 ⟨fresh c, e⟩).1
  have := inj (Function.surjInv_eq (fresh c) (r (F c u)))
  exact congrArg (F c) this.symm

/-- NO RETURN. With a saturated port, two histories with the same content at time s and the same fresh
    readings afterwards have the same content for ever, whatever differs outside. -/
theorem no_return {C U B : Type*} [Fintype U] [Fintype B] (F : C → U → C) (r : C → B)
    (card : Fintype.card U ≤ Fintype.card B) (fresh : ∀ c, Function.Surjective fun u => r (F c u))
    (c c' : ℕ → C) (u u' : ℕ → U) (hc : ∀ t, c (t+1) = F (c t) (u t)) (hc' : ∀ t, c' (t+1) = F (c' t) (u' t))
    (s : ℕ) (same : c s = c' s) (read : ∀ t, s ≤ t → r (c (t+1)) = r (c' (t+1))) :
    ∀ t, s ≤ t → c t = c' t := by
  obtain ⟨G, hG⟩ := saturated F r card fresh
  intro t ht
  induction t, ht using Nat.le_induction with
  | base => exact same
  | succ t ht ih =>
    have a := hG (c t) (u t); have b := hG (c' t) (u' t)
    rw [← hc] at a; rw [← hc'] at b
    rw [a, b, ih, read t ht]

/-- The bound is sharp: one spare inflow bit lets an old bit back in while every fresh bit is still read. -/
theorem spare_bit : ∃ F : Bool × Bool → Bool × Bool → Bool × Bool, (∀ c b, ∃ u, (F c u).1 = b) ∧
    ∀ c b old, ∃ u, F c u = (b, old) := ⟨fun _ u => u, by decide, by decide⟩

#print axioms known_le
#print axioms hidden_ge
#print axioms exterior_keeps
#print axioms trade
#print axioms choose
#print axioms saturated
#print axioms no_return
#print axioms spare_bit
end HiddenShare
