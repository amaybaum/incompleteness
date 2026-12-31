import Mathlib.Data.Finset.Max

/-!
# Two sites at one complete drive

Rows are jointly supported preparations. The order can include a greatest
score for an absent opportunity. Strictly smaller than the common tolerance
means eligible. The argument ends at eligibility.
-/

namespace ResonanceScreen
set_option autoImplicit false

variable {H K : Type*} [LinearOrder K]
variable (S : Finset H) (p q : H → K)

def screen (c : K) : Prop :=
  (∃ x ∈ S, p x < c ∧ c ≤ q x) ∧
  (∃ y ∈ S, c ≤ p y ∧ q y < c) ∧
  ∀ z ∈ S, ¬ (p z < c ∧ q z < c)

def best (hs : S.Nonempty) (f : H → K) : K :=
  (S.image f).min' (hs.image f)

private theorem best_row (hs : S.Nonempty) (f : H → K) :
    ∃ x ∈ S, f x = best S hs f :=
  Finset.mem_image.mp (Finset.min'_mem _ _)

private theorem best_le (hs : S.Nonempty) (f : H → K) {x : H} (hx : x ∈ S) :
    best S hs f ≤ f x :=
  Finset.min'_le _ _ (Finset.mem_image_of_mem f hx)

def lower (hs : S.Nonempty) : K := max (best S hs p) (best S hs q)
def upper (hs : S.Nonempty) : K := best S hs (fun z => max (p z) (q z))

theorem interval (hs : S.Nonempty) (c : K) :
    screen S p q c ↔ lower S p q hs < c ∧ c ≤ upper S p q hs := by
  constructor
  · rintro ⟨⟨x,hx,hp,_⟩,⟨y,hy,_,hq⟩,safe⟩
    refine ⟨max_lt (lt_of_le_of_lt (best_le S hs p hx) hp)
      (lt_of_le_of_lt (best_le S hs q hy) hq), ?_⟩
    obtain ⟨z,hz,h⟩ := best_row S hs (fun z => max (p z) (q z))
    apply le_of_not_gt
    intro bad
    exact safe z hz (max_lt_iff.mp (h.trans_lt bad))
  · rintro ⟨lo,hi⟩
    have safe : ∀ z ∈ S, ¬ (p z < c ∧ q z < c) := by
      rintro z hz ⟨hp,hq⟩
      exact (not_lt_of_ge (hi.trans (best_le S hs (fun t => max (p t) (q t)) hz)))
        (max_lt hp hq)
    obtain ⟨x,hx,ex⟩ := best_row S hs p
    obtain ⟨y,hy,ey⟩ := best_row S hs q
    have hp : p x < c := ex.trans_lt (max_lt_iff.mp lo).1
    have hq : q y < c := ey.trans_lt (max_lt_iff.mp lo).2
    exact ⟨⟨x,hx,hp,le_of_not_gt fun h => safe x hx ⟨hp,h⟩⟩,
      ⟨y,hy,le_of_not_gt fun h => safe y hy ⟨h,hq⟩,hq⟩,safe⟩

/-- Weaker than closure under independent recombination. A substitute
row need only attain the crossed bound on its worse score. -/
def coversCrosses : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∃ z ∈ S, max (p z) (q z) ≤ max (p x) (q y)

theorem possible (hs : S.Nonempty) :
    (∃ c, screen S p q c) ↔ ¬ coversCrosses S p q := by
  constructor
  · rintro ⟨c,⟨x,hx,hp,_⟩,⟨y,hy,_,hq⟩,safe⟩ cover
    obtain ⟨z,hz,h⟩ := cover x hx y hy
    exact safe z hz (max_lt_iff.mp (lt_of_le_of_lt h (max_lt hp hq)))
  · intro gap
    refine ⟨upper S p q hs, (interval S p q hs _).mpr ⟨lt_of_not_ge ?_, le_rfl⟩⟩
    intro h
    apply gap
    intro x hx y hy
    obtain ⟨z,hz,hz'⟩ := best_row S hs (fun t => max (p t) (q t))
    refine ⟨z,hz,hz'.trans_le ?_⟩
    exact h.trans (max_le_max (best_le S hs p hx) (best_le S hs q hy))

#print axioms interval
#print axioms possible

end ResonanceScreen
