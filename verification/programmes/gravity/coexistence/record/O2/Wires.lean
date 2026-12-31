import Mathlib
import Freeze
/-! O2. Source II of Freeze.lean for signal lines of any shape. A wire is a sequence of cells r i (i ∈ ℤ). Two wires r, u run side by side,
r i next to u i. The hypotheses say how cells answer to errors that sit only on the two wires:
a wire cell flips iff more of its two wire neighbours are wrong than of its partner cells; no other cell flips. -/
namespace Wires
open Line Freeze Classical

/-- wrong cells: r i for `a i`, u i for `b i` -/
noncomputable def E (r u : ℤ → ℤ × ℤ × ℤ) (a b : ℤ → Prop) (x y z : ℤ) : Bool :=
  decide (∃ i, ((x, y, z) = r i ∧ a i) ∨ ((x, y, z) = u i ∧ b i))

/-- does cell (x,y,z) of the colouring f lose its balance under these errors? -/
noncomputable def loses (f : ℤ → ℤ → ℤ → Bool) (r u : ℤ → ℤ × ℤ × ℤ) (a b : ℤ → Prop) (x y z : ℤ) : Bool :=
  !bal (fun x y z => xor (f x y z) (E r u a b x y z)) x y z

structure Pair (f : ℤ → ℤ → ℤ → Bool) (r u : ℤ → ℤ × ℤ × ℤ) : Prop where
  onr : ∀ a b i x y z, (x, y, z) = r i → loses f r u a b x y z =
    decide ((decide (b i)).toNat < (decide (a (i-1))).toNat + (decide (a (i+1))).toNat)
  onu : ∀ a b i x y z, (x, y, z) = u i → loses f r u a b x y z =
    decide ((decide (a i)).toNat < (decide (b (i-1))).toNat + (decide (b (i+1))).toNat)
  off : ∀ a b x y z, (∀ i, (x, y, z) ≠ r i ∧ (x, y, z) ≠ u i) → loses f r u a b x y z = false

theorem two_law {s : ℕ → ℤ → ℤ → ℤ → Bool} {r u : ℤ → ℤ × ℤ × ℤ} (ir : Function.Injective r) (iu : Function.Injective u)
    (ru : ∀ i j, r i ≠ u j) (h : ∀ k, Pair (s k) r u) : Law s (fun n => E r u (s0 n) (s1 n)) := by
  intro t x y z
  have er : ∀ (a b : ℤ → Prop) i, (x, y, z) = r i → E r u a b x y z = decide (a i) := by
    intro a b i e; unfold E; rw [decide_eq_decide]; constructor
    · rintro ⟨j, ⟨q, w⟩ | ⟨q, _⟩⟩
      · rw [ir (e.symm.trans q)]; exact w
      · exact absurd (e.symm.trans q) (ru _ _)
    · intro w; exact ⟨i, Or.inl ⟨e, w⟩⟩
  have eu : ∀ (a b : ℤ → Prop) i, (x, y, z) = u i → E r u a b x y z = decide (b i) := by
    intro a b i e; unfold E; rw [decide_eq_decide]; constructor
    · rintro ⟨j, ⟨q, _⟩ | ⟨q, w⟩⟩
      · exact absurd (q.symm.trans e) (ru _ _)
      · rw [iu (e.symm.trans q)]; exact w
    · intro w; exact ⟨i, Or.inr ⟨e, w⟩⟩
  by_cases c : ∃ i, (x, y, z) = r i
  · obtain ⟨i, e⟩ := c
    have k := (h ((t+1)%2)).onr (s0 (t+1)) (s1 (t+1)) i x y z e
    unfold loses at k
    beta_reduce
    rw [k, er _ _ i e, er _ _ i e]; convert s0_step t i
  · by_cases c' : ∃ i, (x, y, z) = u i
    · obtain ⟨i, e⟩ := c'
      have k := (h ((t+1)%2)).onu (s0 (t+1)) (s1 (t+1)) i x y z e
      unfold loses at k
      beta_reduce
      rw [k, eu _ _ i e, eu _ _ i e]; convert s1_step t i
    · simp only [not_exists] at c c'
      have k := (h ((t+1)%2)).off (s0 (t+1)) (s1 (t+1)) x y z (fun i => ⟨c i, c' i⟩)
      unfold loses at k
      have z0 : ∀ n, E r u (s0 n) (s1 n) x y z = false := by
        intro n; unfold E; rw [decide_eq_false_iff_not]
        rintro ⟨i, ⟨q, _⟩ | ⟨q, _⟩⟩
        · exact c i q
        · exact c' i q
      beta_reduce
      rw [k, z0, z0]; rfl

/-- **Eternal source on two wires of any shape.** Start: a signal passes r 1 → r 2 and the partner u 1 is wrong. Then r 1 is wrong at every
even tick, u 1 at every odd tick, and every sixth tick a new wrong cell runs down wire r: at tick t all r (5+6j−t) with 5+6j ≤ t are wrong. -/
theorem two_wires_source {s : ℕ → ℤ → ℤ → ℤ → Bool} {X : ℕ → ℤ → ℤ → ℤ → ℤ} {r u : ℤ → ℤ × ℤ × ℤ} (ir : Function.Injective r)
    (iu : Function.Injective u) (ru : ∀ i j, r i ≠ u j) (h : ∀ k, Pair (s k) r u) (hX : Rule X)
    (h0 : X 0 = Freeze.field s (fun _ x y z => decide ((x, y, z) = r 1)) 0)
    (h1 : X 1 = Freeze.field s (fun _ x y z => decide ((x, y, z) = r 2 ∨ (x, y, z) = u 1)) 1) :
    (∀ t x y z, t % 2 = 0 → (x, y, z) = r 1 → X t x y z ≠ ti (bg s t x y z)) ∧
    (∀ t x y z, t % 2 = 1 → (x, y, z) = u 1 → X t x y z ≠ ti (bg s t x y z)) ∧
    ∀ (t j : ℕ) x y z, 6*j+5 ≤ t → (x, y, z) = r (6*j+5-t) → X t x y z ≠ ti (bg s t x y z) := by
  have F : ∀ t, X t = Freeze.field s (fun n => E r u (s0 n) (s1 n)) t := by
    intro t
    refine unique hX (law_rule (two_law ir iu ru h)) ?_ ?_ t
    · rw [h0]; funext x y z; unfold Freeze.field; congr 2; unfold E; rw [decide_eq_decide]; constructor
      · intro q; exact ⟨1, Or.inl ⟨q, by unfold s0; omega⟩⟩
      · rintro ⟨i, ⟨q, w⟩ | ⟨_, w⟩⟩
        · have : i = 1 := by unfold s0 at w; omega
          rw [q, this]
        · exfalso; unfold s1 at w; omega
    · rw [h1]; funext x y z; unfold Freeze.field; congr 2; unfold E; rw [decide_eq_decide]; constructor
      · rintro (q | q)
        · exact ⟨2, Or.inl ⟨q, by unfold s0; omega⟩⟩
        · exact ⟨1, Or.inr ⟨q, by unfold s1; omega⟩⟩
      · rintro ⟨i, ⟨q, w⟩ | ⟨q, w⟩⟩
        · have : i = 2 := by unfold s0 at w; omega
          left; rw [q, this]
        · have : i = 1 := by unfold s1 at w; omega
          right; rw [q, this]
  have ne : ∀ a : Bool, ti (xor a true) ≠ ti a := by decide
  have fin : ∀ t x y z, (∃ i, ((x, y, z) = r i ∧ s0 t i) ∨ ((x, y, z) = u i ∧ s1 t i)) → X t x y z ≠ ti (bg s t x y z) := by
    intro t x y z q
    rw [F t]; unfold Freeze.field
    have : E r u (s0 t) (s1 t) x y z = true := by unfold E; exact decide_eq_true q
    beta_reduce
    rw [this]; exact ne _
  refine ⟨fun t x y z ht e => fin _ _ _ _ ⟨1, Or.inl ⟨e, by unfold s0; omega⟩⟩, fun t x y z ht e => fin _ _ _ _ ⟨1, Or.inr ⟨e, by unfold s1; omega⟩⟩,
    fun t j x y z ht e => fin _ _ _ _ ⟨_, Or.inl ⟨e, by unfold s0; omega⟩⟩⟩
end Wires
#print axioms Wires.two_wires_source
