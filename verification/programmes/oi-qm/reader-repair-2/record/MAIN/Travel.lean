import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-- Two values. `g` takes the box content at the start of a round to the content two rounds later, for one state of the surroundings.
If `g` keeps A and B, and puts right every single flip of either, then A and B differ in at least three cells. -/
theorem three_cells {ι : Type*} [Fintype ι] [DecidableEq ι] (g : (ι → Bool) → (ι → Bool)) (A B : ι → Bool) (hAB : A ≠ B)
    (a0 : g A = A) (b0 : g B = B)
    (a1 : ∀ i, g (Function.update A i (!A i)) = A) (b1 : ∀ i, g (Function.update B i (!B i)) = B) :
    3 ≤ (Finset.univ.filter fun i => A i ≠ B i).card := by
  by_contra h
  push_neg at h
  have hne : (Finset.univ.filter fun i => A i ≠ B i).Nonempty := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hAB
    exact ⟨i, by simpa using hi⟩
  have hpos := Finset.card_pos.mpr hne
  have key : ∀ i, (∀ k, A k ≠ B k → k = i) → A i ≠ B i → False := by
    intro i hi hd
    have : Function.update A i (!A i) = B := by
      funext k
      by_cases hk : k = i
      · subst hk; simp only [Function.update_self]; revert hd; cases A k <;> cases B k <;> simp
      · rw [Function.update_of_ne hk]; by_contra hc; exact hk (hi k hc)
    exact hAB (by rw [← a1 i, this, b0])
  interval_cases hc : (Finset.univ.filter fun i => A i ≠ B i).card
  · obtain ⟨i, hi⟩ := Finset.card_eq_one.mp hc
    refine key i (fun k hk => ?_) ?_
    · have : k ∈ Finset.univ.filter fun i => A i ≠ B i := by simpa using hk
      rw [hi] at this; simpa using this
    · have : i ∈ Finset.univ.filter fun i => A i ≠ B i := by rw [hi]; simp
      simpa using this
  · obtain ⟨i, j, hij, hs⟩ := Finset.card_eq_two.mp hc
    have mem : ∀ k, A k ≠ B k ↔ k = i ∨ k = j := by
      intro k
      have : k ∈ (Finset.univ.filter fun i => A i ≠ B i) ↔ k ∈ ({i, j} : Finset ι) := by rw [hs]
      simpa using this
    have hi : A i ≠ B i := (mem i).2 (Or.inl rfl)
    have hj : A j ≠ B j := (mem j).2 (Or.inr rfl)
    have : Function.update A i (!A i) = Function.update B j (!B j) := by
      funext k
      by_cases hk : k = i
      · subst hk; rw [Function.update_self, Function.update_of_ne hij]; revert hi; cases A k <;> cases B k <;> simp
      · rw [Function.update_of_ne hk]
        by_cases hk' : k = j
        · subst hk'; rw [Function.update_self]; revert hj; cases A k <;> cases B k <;> simp
        · rw [Function.update_of_ne hk']; by_contra hc'; rcases (mem k).1 hc' with h | h <;> contradiction
    exact hAB (by rw [← a1 i, this, b1 j])

/-- One round is a one-to-one map `f`. If the states met after a flip all lie in a finite set, the flipped state comes back exactly, again and again. -/
theorem comes_back {S : Type*} (f : S → S) (hf : Function.Injective f) (x : S) (F : Set S) (hF : F.Finite)
    (hx : ∀ n, f^[n] x ∈ F) : ∀ N, ∃ n, N ≤ n ∧ 0 < n ∧ f^[n] x = x := by
  have : ¬ Function.Injective fun n => f^[n] x := fun h =>
    Set.infinite_univ (hF.preimage (f := fun n : ℕ => f^[n] x) h.injOn |>.subset fun n _ => hx n)
  simp only [Function.Injective, not_forall] at this
  obtain ⟨m, n, he, hne⟩ := this
  have per : ∃ p, 0 < p ∧ f^[p] x = x := by
    rcases lt_or_gt_of_ne hne with h | h
    · refine ⟨n - m, by omega, (hf.iterate m) ?_⟩
      rw [← Function.iterate_add_apply, show m + (n - m) = n by omega]; exact he.symm
    · refine ⟨m - n, by omega, (hf.iterate n) ?_⟩
      rw [← Function.iterate_add_apply, show n + (m - n) = m by omega]; exact he
  obtain ⟨p, hp, h⟩ := per
  intro N
  refine ⟨p * (N + 1), by nlinarith, by positivity, ?_⟩
  rw [Function.iterate_mul]
  exact Function.iterate_fixed h _

/-- So a store that is wrong in the flipped state and right at every late round end needs damage that visits infinitely many states:
on an unlimited lattice it must reach arbitrarily far; in a finite world this is impossible. -/
theorem damage_must_travel {S : Type*} (f : S → S) (hf : Function.Injective f) (x : S) (right : S → Prop)
    (wrong : ¬ right x) (N : ℕ) (late : ∀ n, N ≤ n → right (f^[n] x)) : (Set.range fun n => f^[n] x).Infinite := by
  intro hfin
  obtain ⟨n, hn, _, he⟩ := comes_back f hf x _ hfin (fun n => ⟨n, rfl⟩) N
  exact wrong (he ▸ late n hn)

#print axioms three_cells
#print axioms comes_back
#print axioms damage_must_travel
