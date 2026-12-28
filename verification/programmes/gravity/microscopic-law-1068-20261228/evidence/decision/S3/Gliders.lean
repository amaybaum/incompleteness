import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
open Function
variable {M G : Type*} [AddCommGroup G] [AddAction G M]

theorem iter_vadd (Φ : M → M) (hc : ∀ (r : G) m, Φ (r +ᵥ m) = r +ᵥ Φ m) (n : ℕ) (r : G) (m : M) :
    Φ^[n] (r +ᵥ m) = r +ᵥ Φ^[n] m := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', ih, hc]

/-- Either no shifted copy of a member of S occurs after some time, or χ slides exactly. -/
theorem escape_or_slide (Φ : M → M) (hi : Injective Φ)
    (hc : ∀ (r : G) m, Φ (r +ᵥ m) = r +ᵥ Φ m) (S : Set M) (hS : S.Finite) (χ : M) :
    (∃ T, ∀ t ≥ T, ∀ r : G, ∀ ψ ∈ S, Φ^[t] χ ≠ r +ᵥ ψ) ∨
      ∃ N ≥ 1, ∃ s : G, Φ^[N] χ = s +ᵥ χ := by
  classical
  by_cases h : ∃ T, ∀ t ≥ T, ∀ r : G, ∀ ψ ∈ S, Φ^[t] χ ≠ r +ᵥ ψ
  · exact Or.inl h
  right
  push Not at h
  choose τ hτ ρ ψ hψ he using h
  have hinf : (Set.range τ).Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨B, hB⟩
    have := hB ⟨B + 1, rfl⟩
    have := hτ (B + 1)
    omega
  have key : ∀ t ∈ Set.range τ, ∃ p : M, p ∈ S ∧ ∃ r : G, Φ^[t] χ = r +ᵥ p := by
    rintro t ⟨T, rfl⟩; exact ⟨ψ T, hψ T, ρ T, he T⟩
  haveI : Nonempty M := ⟨χ⟩
  haveI : Nonempty G := ⟨0⟩
  choose! p hp hr using key
  obtain ⟨a, ha, b, hb, hab, hpp⟩ :=
    hinf.exists_ne_map_eq_of_mapsTo (f := p) (t := S) (fun t ht => hp t ht) hS
  wlog hlt : a < b generalizing a b
  · exact this b hb a ha hab.symm hpp.symm (by omega)
  obtain ⟨r, h1⟩ := hr a ha
  obtain ⟨r', h2⟩ := hr b hb
  refine ⟨b - a, by omega, r' - r, ?_⟩
  apply hi.iterate a
  rw [← iterate_add_apply, show a + (b - a) = b by omega, h2, iter_vadd Φ hc, h1, ← hpp,
    vadd_vadd]
  congr 1; abel

/-- If χ slides by s in N ticks, all its returns lie within a fixed finite set of m•s. -/
theorem returns_on_line (Φ : M → M) (hc : ∀ (r : G) m, Φ (r +ᵥ m) = r +ᵥ Φ m)
    (S : Set M) (hS : S.Finite) (hfree : ∀ ψ ∈ S, ∀ r r' : G, r +ᵥ ψ = r' +ᵥ ψ → r = r')
    (χ : M) (N : ℕ) (hN : 1 ≤ N) (s : G) (hs : Φ^[N] χ = s +ᵥ χ) :
    ∃ B : Set G, B.Finite ∧ ∀ t : ℕ, ∀ r : G, ∀ ψ ∈ S, Φ^[t] χ = r +ᵥ ψ → r - (t / N) • s ∈ B := by
  classical
  have hm : ∀ m : ℕ, ∀ j, Φ^[m * N + j] χ = (m • s) +ᵥ Φ^[j] χ := by
    intro m; induction m with
    | zero => intro j; simp
    | succ m ih =>
      intro j
      rw [show (m + 1) * N + j = m * N + j + N by ring, iterate_add_apply, hs,
        iter_vadd Φ hc, ih, vadd_vadd, succ_nsmul']
  refine ⟨⋃ j ∈ Set.Iio N, ⋃ ψ ∈ S, {r | Φ^[j] χ = r +ᵥ ψ}, ?_, ?_⟩
  · refine (Set.finite_Iio N).biUnion fun j _ => hS.biUnion fun ψ hψ => ?_
    apply Set.Subsingleton.finite
    intro r hr r' hr'
    exact hfree ψ hψ r r' (hr.symm.trans hr')
  · intro t r ψ hψ h
    simp only [Set.mem_iUnion]
    refine ⟨t % N, Nat.mod_lt _ hN, ψ, hψ, ?_⟩
    have h3 := hm (t / N) (t % N)
    rw [Nat.div_add_mod' t N, h] at h3
    change Φ^[t % N] χ = _
    rw [sub_eq_neg_add, add_vadd, h3, vadd_vadd, neg_add_cancel, zero_vadd]
#print axioms escape_or_slide
#print axioms returns_on_line
