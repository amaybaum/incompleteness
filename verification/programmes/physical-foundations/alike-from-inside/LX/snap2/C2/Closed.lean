/-! WHEN IS AN INHABITANT'S DESCRIPTION COMPLETE?  Core Lean.
`step a o s`: what is left of preparation s after basic contact a with answer o; `mass`: its chance. τ: the description (for instance the table of all single answers). -/
namespace Closed
structure Law (S A O V : Type) where
  step : A → O → S → S
  mass : S → V
variable {S A O V D : Type} (L : Law S A O V) (τ : S → D)
def run : List (A × O) → S → S | [], s => s | (a, o) :: w, s => run w (L.step a o s)
/-- no plan, of any length and with any decisions, tells s from t -/
def Alike (s t : S) : Prop := ∀ w, L.mass (run L w s) = L.mass (run L w t)
/-- τ is complete: equal descriptions mean equal chances for every plan -/
def Complete : Prop := ∀ s t, τ s = τ t → Alike L s t
/-- a basic contact sees only τ: chance and description afterwards depend on τ alone -/
def Sees (a : A) : Prop := ∀ s t, τ s = τ t → ∀ o, L.mass (L.step a o s) = L.mass (L.step a o t) ∧ τ (L.step a o s) = τ (L.step a o t)
/-- **Enough**: a test of the basic contacts one by one, no plan needed -/
theorem complete_of_basic (m : ∀ s t, τ s = τ t → L.mass s = L.mass t) (h : ∀ a, Sees L τ a) : Complete L τ := by
  intro s t e w; induction w generalizing s t with
  | nil => exact m s t e
  | cons x w ih => exact ih _ _ (h x.1 s t e x.2).2
/-- **Needed**: if τ itself can be counted (`c`: alike preparations have the same τ), completeness forces every basic contact to see only τ -/
theorem basic_of_complete (c : ∀ s t, Alike L s t → τ s = τ t) (h : Complete L τ) : ∀ a, Sees L τ a :=
  fun a s t e o => ⟨h s t e [(a, o)], c _ _ fun w => h s t e ((a, o) :: w)⟩
/-- a complete description always exists, whatever lies underneath: the class of everything alike. Completeness costs nothing; being quantum does. -/
theorem always : ∃ τ : S → (S → Prop), Complete L τ ∧ ∀ s t, Alike L s t → τ s = τ t := by
  refine ⟨fun s t => Alike L s t, fun s t e => ?_, fun s t h => ?_⟩
  · have : Alike L t t := fun _ => rfl
    exact cast (congrFun e t).symm this
  · funext u; exact propext ⟨fun k w => (h w).symm.trans (k w), fun k w => (h w).trans (k w)⟩
#print axioms complete_of_basic
#print axioms basic_of_complete
#print axioms always
end Closed
