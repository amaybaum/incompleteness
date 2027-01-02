import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Logic.Equiv.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith

/-!
Definite digits: every carrier has a first digit x and a second digit p; nobody is to know both.
`Ω`: complete states of carriers 1, 2, 3 and of any helpers. `S`: prepared starts, p1 = p2 = 0, the pairs
(x1,x2) evenly spread (m starts each). `T`: any undoable AND, it puts x1·x2 on carrier 3 and keeps x1, x2;
second digits and helpers may change in any way. Then carrier 3 is copied into a fresh note with first
digit 0. If the note's second digit is 0, this does nothing to Ω; if it is 1, it does `K` to Ω.
Then T is undone. The note's second digit is even: starts are counted once with 0, once with 1.
The note's first digit is then x1·x2. -/

variable {Ω : Type*}

def back (T K : Equiv.Perm Ω) (ω : Ω) : Ω := T.symm (K (T ω))

open Finset

/-- If knowing the note and x2 = 1 (so x1) never gives p1 = 0 better than evenly, and the same with 1 and 2
exchanged, then the starts that end with p1 = p2 = 0 have a note with BOTH digits 0 with chance ≥ 3/5. -/
theorem and_breaks (S : Finset Ω) (x1 x2 p1 p2 : Ω → Bool) (T K : Equiv.Perm Ω) (m : ℕ)
    (hT1 : ∀ ω, x1 (T ω) = x1 ω) (hT2 : ∀ ω, x2 (T ω) = x2 ω)
    (hK1 : ∀ ω, x1 (K ω) = x1 ω) (hK2 : ∀ ω, x2 (K ω) = x2 ω)
    (start : ∀ ω ∈ S, p1 ω = false ∧ p2 ω = false)
    (even : ∀ a b, #{ω ∈ S | x1 ω = a ∧ x2 ω = b} = m)
    (ex1 : ∀ a, 2 * (#{ω ∈ S | (x1 ω = a ∧ x2 ω = true) ∧ p1 ω = false} +
        #{ω ∈ S | (x1 (back T K ω) = a ∧ x2 (back T K ω) = true) ∧ p1 (back T K ω) = false}) ≤ 2 * m)
    (ex2 : ∀ a, 2 * (#{ω ∈ S | (x1 ω = true ∧ x2 ω = a) ∧ p2 ω = false} +
        #{ω ∈ S | (x1 (back T K ω) = true ∧ x2 (back T K ω) = a) ∧ p2 (back T K ω) = false}) ≤ 2 * m) :
    3 * (#{ω ∈ S | p1 ω = false ∧ p2 ω = false} +
        #{ω ∈ S | p1 (back T K ω) = false ∧ p2 (back T K ω) = false}) ≤
      5 * #{ω ∈ S | (x1 ω && x2 ω) = false ∧ p1 ω = false ∧ p2 ω = false} := by
  classical
  have s1 : ∀ ω, x1 (T.symm ω) = x1 ω := fun ω => by rw [← hT1, Equiv.apply_symm_apply]
  have s2 : ∀ ω, x2 (T.symm ω) = x2 ω := fun ω => by rw [← hT2, Equiv.apply_symm_apply]
  have b1 : ∀ ω, x1 (back T K ω) = x1 ω := fun ω => by rw [back, s1, hK1, hT1]
  have b2 : ∀ ω, x2 (back T K ω) = x2 ω := fun ω => by rw [back, s2, hK2, hT2]
  simp only [b1, b2] at ex1 ex2
  have f1 : ∀ a, #{ω ∈ S | (x1 ω = a ∧ x2 ω = true) ∧ p1 ω = false} = m := fun a => by
    rw [← even a true]; congr 1; ext ω; simp only [mem_filter]
    exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, (start ω h.1).1⟩⟩
  have f2 : ∀ a, #{ω ∈ S | (x1 ω = true ∧ x2 ω = a) ∧ p2 ω = false} = m := fun a => by
    rw [← even true a]; congr 1; ext ω; simp only [mem_filter]
    exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, (start ω h.1).2⟩⟩
  have z1 : ∀ a, #{ω ∈ S | (x1 ω = a ∧ x2 ω = true) ∧ p1 (back T K ω) = false} = 0 := fun a => by
    have := ex1 a; rw [f1 a] at this; omega
  have z2 : ∀ a, #{ω ∈ S | (x1 ω = true ∧ x2 ω = a) ∧ p2 (back T K ω) = false} = 0 := fun a => by
    have := ex2 a; rw [f2 a] at this; omega
  have few : #{ω ∈ S | p1 (back T K ω) = false ∧ p2 (back T K ω) = false} ≤ m := by
    rw [← even false false]
    refine card_le_card fun ω h => ?_
    simp only [mem_filter] at h ⊢
    refine ⟨h.1, ?_, ?_⟩
    · by_contra c
      have c : x1 ω = true := by simpa using c
      have := z2 (x2 ω)
      rw [card_eq_zero, filter_eq_empty_iff] at this
      exact this h.1 ⟨⟨c, rfl⟩, h.2.2⟩
    · by_contra c
      have c : x2 ω = true := by simpa using c
      have := z1 (x1 ω)
      rw [card_eq_zero, filter_eq_empty_iff] at this
      exact this h.1 ⟨⟨rfl, c⟩, h.2.1⟩
  have all : #{ω ∈ S | p1 ω = false ∧ p2 ω = false} ≤
      #{ω ∈ S | (x1 ω && x2 ω) = false ∧ p1 ω = false ∧ p2 ω = false} + m := by
    rw [← even true true, ← card_union_of_disjoint]
    · refine card_le_card fun ω h => ?_
      simp only [mem_union, mem_filter] at h ⊢
      cases h1 : x1 ω <;> cases h2 : x2 ω <;> simp_all
    · rw [disjoint_left]; intro ω h h'
      simp only [mem_filter] at h h'
      simp [h'.2.1, h'.2.2] at h
  have three : 3 * m ≤ #{ω ∈ S | (x1 ω && x2 ω) = false ∧ p1 ω = false ∧ p2 ω = false} := by
    have d : #{ω ∈ S | x1 ω = false ∧ x2 ω = false} + #{ω ∈ S | x1 ω = false ∧ x2 ω = true} +
        #{ω ∈ S | x1 ω = true ∧ x2 ω = false} ≤
        #{ω ∈ S | (x1 ω && x2 ω) = false ∧ p1 ω = false ∧ p2 ω = false} := by
      rw [← card_union_of_disjoint, ← card_union_of_disjoint]
      · refine card_le_card fun ω h => ?_
        have : ω ∈ S := by simp only [mem_union, mem_filter] at h; tauto
        have q := start ω this
        simp only [mem_union, mem_filter] at h ⊢
        refine ⟨this, ?_, q⟩
        rcases h with (h | h) | h <;> simp [h.2.1, h.2.2]
      · rw [disjoint_left]; intro ω h h'
        simp only [mem_union, mem_filter] at h h'
        rcases h with h | h <;> simp [h'.2.1] at h
      · rw [disjoint_left]; intro ω h h'
        simp only [mem_filter] at h h'
        simp [h'.2.2] at h
    rw [even, even, even] at d; omega
  omega

#print axioms and_breaks
