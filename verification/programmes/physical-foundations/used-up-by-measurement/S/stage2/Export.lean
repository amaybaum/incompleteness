import Mathlib.Data.Finite.Defs
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finite.Prod
/- Loss or export? and the conjecture for known instruments. -/
namespace X2
open Function

/-- Observing a one-to-one finite system through classes that the step respects: the step is one-to-one on classes. -/
theorem quotient_inj {P Q : Type} [Finite P] (F : P → P) (hF : Injective F) (c : P → Q) (hc : Surjective c)
    (G : Q → Q) (h : ∀ p, c (F p) = G (c p)) : Injective G := by
  haveI : Finite Q := Finite.of_surjective c hc
  have sF : Surjective F := Finite.injective_iff_surjective.mp hF
  refine Finite.injective_iff_surjective.mpr fun q => ?_
  obtain ⟨p, rfl⟩ := hc q
  obtain ⟨p', rfl⟩ := sF p
  exact ⟨c p', (h p').symm⟩

/-! ### 1. A sector that never acts on ordinary matter can't take anything away from it. -/
theorem untouched_means_no_loss {M E : Type} [Finite M] [Nonempty E] (F : M × E → M × E) (sF : Surjective F)
    (f : M → M) (never : ∀ m e, (F (m, e)).1 = f m) : Injective f := by
  refine Finite.injective_iff_surjective.mpr fun m => ?_
  obtain ⟨⟨m', e⟩, h⟩ := sF (m, Classical.arbitrary E)
  exact ⟨m', by rw [← never m' e, h]⟩

/-! ### 2. What is exported can be caught by a row of stations prepared in advance.
A = contents of the ordinary matter taking part in a contact, E = contents of the thing that flies off.
`F` = the contact, one-to-one. A station is ordinary matter with content a on the path, where the same contact
takes place. `row l e` = what the stations of the row l show after something with content e has passed them all. -/
def row {A E : Type} (F : A × E → A × E) : List A → E → List A
  | [], _ => []
  | a :: l, e => (F (a, e)).1 :: row F l (F (a, e)).2
theorem caught {A E : Type} [Finite A] [Finite E] (F : A × E → A × E) (hF : Injective F)
    (a a' : A) (e : E) (ne : a ≠ a') (lost : (F (a, e)).1 = (F (a', e)).1) :
    ∃ l, row F l (F (a, e)).2 ≠ row F l (F (a', e)).2 := by
  let S : Setoid E := ⟨fun x y => ∀ l, row F l x = row F l y, ⟨fun _ _ => rfl, fun h l => (h l).symm,
    fun h k l => (h l).trans (k l)⟩⟩
  have step : ∀ b x y, S.r x y → (F (b, x)).1 = (F (b, y)).1 ∧ S.r (F (b, x)).2 (F (b, y)).2 := by
    intro b x y h
    refine ⟨?_, fun l => ?_⟩
    · have := h [b]; simpa [row] using this
    · have := h (b :: l); simp only [row, List.cons.injEq] at this; exact this.2
  let c : A × E → A × Quotient S := fun p => (p.1, Quotient.mk S p.2)
  let G : A × Quotient S → A × Quotient S := fun p =>
    Quotient.liftOn p.2 (fun x => c (F (p.1, x))) fun x y h => by
      have := step p.1 x y h; exact Prod.ext this.1 (Quotient.sound this.2)
  have hc : Surjective c := by rintro ⟨b, q⟩; obtain ⟨x, rfl⟩ := Quotient.exists_rep q; exact ⟨(b, x), rfl⟩
  have inj := quotient_inj F hF c hc G (fun _ => rfl)
  by_contra no
  have all : S.r (F (a, e)).2 (F (a', e)).2 := fun l => by
    by_contra h; exact no ⟨l, h⟩
  have : G (c (a, e)) = G (c (a', e)) := Prod.ext lost (Quotient.sound all)
  exact ne (congrArg Prod.fst (inj this))

/-! ### 3. The conjecture when the instruments' contents are known. X = contents of a carrier (finite, any).
T = the tests inhabitants have for one carrier, closed under "first let it meet a carrier of known content m, in
either role, then test either of the two". If K is one-to-one and a test tells h from h', then after the contact
with m a test of ONE of the two carriers alone still does. K copies the mark, so the other one is the note. -/
theorem one_of_two_shows {X R : Type} [Finite X] (K : X × X → X × X) (hK : Injective K) (T : Set (X → R))
    (c1 : ∀ t ∈ T, ∀ m, (fun x => t (K (x, m)).1) ∈ T) (c2 : ∀ t ∈ T, ∀ m, (fun x => t (K (x, m)).2) ∈ T)
    (c3 : ∀ t ∈ T, ∀ m, (fun x => t (K (m, x)).1) ∈ T) (c4 : ∀ t ∈ T, ∀ m, (fun x => t (K (m, x)).2) ∈ T)
    (h h' m : X) (sep : ∃ t ∈ T, t h ≠ t h') :
    (∃ t ∈ T, t (K (h, m)).1 ≠ t (K (h', m)).1) ∨ (∃ t ∈ T, t (K (h, m)).2 ≠ t (K (h', m)).2) := by
  let S : Setoid X := ⟨fun x y => ∀ t ∈ T, t x = t y, ⟨fun _ _ _ => rfl, fun h t ht => (h t ht).symm,
    fun h k t ht => (h t ht).trans (k t ht)⟩⟩
  let c : X × X → Quotient S × Quotient S := fun p => (Quotient.mk S p.1, Quotient.mk S p.2)
  have hc : Surjective c := by
    rintro ⟨p, q⟩; obtain ⟨x, rfl⟩ := Quotient.exists_rep p; obtain ⟨y, rfl⟩ := Quotient.exists_rep q
    exact ⟨(x, y), rfl⟩
  have resp : ∀ x y x' y', S.r x x' → S.r y y' → c (K (x, y)) = c (K (x', y')) := by
    intro x y x' y' hx hy
    refine Prod.ext (Quotient.sound fun t ht => ?_) (Quotient.sound fun t ht => ?_)
    · exact (hx _ (c1 t ht y)).trans (hy _ (c3 t ht x'))
    · exact (hx _ (c2 t ht y)).trans (hy _ (c4 t ht x'))
  let G : Quotient S × Quotient S → Quotient S × Quotient S := fun p =>
    Quotient.liftOn₂ p.1 p.2 (fun x y => c (K (x, y))) (fun x y x' y' hx hy => resp x y x' y' hx hy)
  have inj := quotient_inj K hK c hc G (fun _ => rfl)
  by_contra no
  rw [not_or] at no
  have e1 : S.r (K (h, m)).1 (K (h', m)).1 := fun t ht => by by_contra x; exact no.1 ⟨t, ht, x⟩
  have e2 : S.r (K (h, m)).2 (K (h', m)).2 := fun t ht => by by_contra x; exact no.2 ⟨t, ht, x⟩
  have : G (c (h, m)) = G (c (h', m)) := Prod.ext (Quotient.sound e1) (Quotient.sound e2)
  have r : S.r h h' := Quotient.exact (congrArg Prod.fst (inj this))
  obtain ⟨t, ht, x⟩ := sep
  exact x (r t ht)
end X2
#print axioms X2.untouched_means_no_loss
#print axioms X2.caught
#print axioms X2.one_of_two_shows
