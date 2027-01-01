import Std
/- Algebraic lower bound for a retained source and two additional records.
   All arguments about actual apparatus, row spaces and supports are external.
   Characters b₀,b₁ mean which of the original two labels the row reads. -/
namespace PC.Calibration

abbrev Pair := Bool × Bool
def sym (x y : Pair) := (x.1 && y.2) ^^ (x.2 && y.1)

/-- A proposed resource model in which all fixed-row brackets factor
    through the projection onto just one calibrated conjugate pair. -/
structure SinglePair (V : Type) (br : V → V → Bool) (fixed : V → Prop) where
  proj : V → Pair
  preserves : ∀ a b, fixed a → fixed b → br a b = sym (proj a) (proj b)

theorem four_rows (a b c d : Pair)
    (h₁ : sym a b = false) (h₂ : sym a c = false)
    (h₃ : sym a d = true) (h₄ : sym b c = true) : False := by
  have e : ∀ i j k : Pair, sym i j = false → sym i k = false →
      sym j k = true → i = (false,false) := by
    rintro ⟨x,y⟩ ⟨u,v⟩ ⟨r,s⟩
    revert x y u v r s
    decide
  rw [e a b c h₁ h₂ h₄] at h₃
  simp [sym] at h₃

/-- For any fixed-row bracket receiving these entries the one-pair
    factorization is impossible, even if more isotropic directions are free. -/
theorem resource_lower {V : Type} (br : V → V → Bool) (fixed : V → Prop)
    (a b c d : V) (pa : fixed a) (pb : fixed b) (pc : fixed c) (pd : fixed d)
    (h₁ : br a b = false) (h₂ : br a c = false)
    (h₃ : br a d = true) (h₄ : br b c = true) :
    SinglePair V br fixed → False := by
  intro s
  rw [s.preserves _ _ pa pb] at h₁
  rw [s.preserves _ _ pa pc] at h₂
  rw [s.preserves _ _ pa pd] at h₃
  rw [s.preserves _ _ pb pc] at h₄
  exact four_rows _ _ _ _ h₁ h₂ h₃ h₄

/-- The rank-four Gram minor in row order source-X, source-Y, copy-X,
    copy-Y. Only zero coefficients annihilate all four columns. -/
theorem independent (a b c d : Bool)
    (col₁ : d = false) (col₂ : c = false)
    (col₃ : (b ^^ d) = false) (col₄ : (a ^^ c) = false) :
    a = false ∧ b = false ∧ c = false ∧ d = false := by
  simp_all

#print axioms four_rows
#print axioms resource_lower
#print axioms independent
end PC.Calibration
