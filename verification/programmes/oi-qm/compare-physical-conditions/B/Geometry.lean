import Std

/- A row-dominance test, over any linearly ordered commutative ring.
   All variables and assumptions are local to these theorems. -/
namespace Geometry
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def Row (d p q : R) : Prop :=
  ∃ a b : R, -a ≤ p ∧ p ≤ a ∧ -b ≤ q ∧ q ≤ b ∧ a+b < d

def Top (x y z : R) : Prop :=
  0 < x ∧ y ≤ x ∧ -y ≤ x ∧ z ≤ x ∧ -z ≤ x

omit [LT R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem magnitude (x : R) : ∃ a : R, (a = x ∨ a = -x) ∧ x ≤ a ∧ -x ≤ a := by
  rcases Std.le_total (a := x) (b := -x) with h | h
  · exact ⟨-x, Or.inr rfl, h, Std.le_refl _⟩
  · exact ⟨x, Or.inl rfl, Std.le_refl _, h⟩

theorem top_cases (x y z : R) (h : ¬(x = 0 ∧ y = 0 ∧ z = 0)) :
    Top x y z ∨ Top (-x) y z ∨ Top y x z ∨ Top (-y) x z ∨
    Top z x y ∨ Top (-z) x y := by
  obtain ⟨a,ha,ax,an⟩ := magnitude x
  obtain ⟨b,hb,by',bn⟩ := magnitude y
  obtain ⟨c,hc,cz,cn⟩ := magnitude z
  have hmax : (b ≤ a ∧ c ≤ a) ∨ (a ≤ b ∧ c ≤ b) ∨ (a ≤ c ∧ b ≤ c) := by grind
  rcases hmax with h1 | h2 | h3
  · have ht : Top a y z := by unfold Top; grind
    grind
  · have ht : Top b x z := by unfold Top; grind
    grind
  · have ht : Top c x y := by unfold Top; grind
    grind

theorem boundedTerm {p a x y : R} (hl : -a ≤ p) (hu : p ≤ a)
    (hy : y ≤ x) (hn : -y ≤ x) : -(a*x) ≤ p*y ∧ p*y ≤ a*x := by
  have ha : 0 ≤ a := by grind
  rcases Std.le_total (a := 0) (b := y) with h | h
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right hl h
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hu h
    have h3 := OrderedRing.mul_le_mul_of_nonneg_left hy ha
    grind
  · have hp : 0 ≤ -y := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hl hp
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hu hp
    have h3 := OrderedRing.mul_le_mul_of_nonneg_left hn ha
    grind

theorem row_test {d p q x y z : R} (hr : Row d p q)
    (ht : Top x y z ∨ Top (-x) y z) : d*x + p*y + q*z ≠ 0 := by
  obtain ⟨a,b,h1,h2,h3,h4,h5⟩ := hr
  rcases ht with ⟨hx,hy,hn,hz,hm⟩ | ⟨hx,hy,hn,hz,hm⟩ <;>
    have h6 := boundedTerm h1 h2 hy hn <;>
    have h7 := boundedTerm h3 h4 hz hm <;>
    have h8 := OrderedRing.mul_lt_mul_of_pos_right h5 hx <;>
    grind

theorem injective_table {d p q r e s t u f x y z : R}
    (h₁ : Row d p q) (h₂ : Row e r s) (h₃ : Row f t u)
    (eq₁ : d*x + p*y + q*z = 0) (eq₂ : r*x + e*y + s*z = 0)
    (eq₃ : t*x + u*y + f*z = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  apply Classical.byContradiction
  intro h
  have hA : ¬(Top x y z ∨ Top (-x) y z) := fun ht => row_test h₁ ht eq₁
  have hB : ¬(Top y x z ∨ Top (-y) x z) := fun ht => row_test h₂ ht (by grind)
  have hC : ¬(Top z x y ∨ Top (-z) x y) := fun ht => row_test h₃ ht (by grind)
  have hc := top_cases x y z h
  grind

/-- The same uniform error budget is used for each centered entry.
    d, p, q are true entries, D, P, Q measured entries and a,b the
    respective upper bounds on absolute measured off-diagonal entries. -/
theorem noisyRow {d p q D P Q a b δ : R}
    (hd : D - δ ≤ d)
    (hp : P - δ ≤ p ∧ p ≤ P + δ)
    (hq : Q - δ ≤ q ∧ q ≤ Q + δ)
    (hP : -a ≤ P ∧ P ≤ a) (hQ : -b ≤ Q ∧ Q ≤ b)
    (gap : a + b + δ + δ + δ < D) : Row d p q := by
  exact ⟨a+δ,b+δ, by grind⟩

/-- Here two times the actual off-diagonal magnitude is strictly
    below the common diagonal. No division is needed. -/
theorem balancedRow {d p q : R}
    (hp : -d < p+p ∧ p+p < d) (hq : -d < q+q ∧ q+q < d) :
    Row d p q := by
  obtain ⟨a,ha,ap,an⟩ := magnitude p
  obtain ⟨b,hb,bq,bn⟩ := magnitude q
  exact ⟨a,b, by grind⟩

#print axioms noisyRow
#print axioms balancedRow
#print axioms injective_table
end Geometry
