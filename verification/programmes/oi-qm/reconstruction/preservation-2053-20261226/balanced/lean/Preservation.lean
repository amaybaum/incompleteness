import Averages
open Lean.Grind Std Lean.Grind.OrderedRing Forecast
namespace Exclusion
variable {R A S I : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def total (f : A → R) : List A → R
  | [] => 0
  | x :: l => f x + total f l

def count : List A → R
  | [] => 0
  | _ :: l => count l + 1

def cost (δ : R) : List A → R
  | [] => 0
  | _ :: l => (count l:R)*δ + cost δ l

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem triangular (δ : R) (l : List A) :
    2 * cost δ l = (count l:R)*((count l:R)-1)*δ := by
  induction l with
  | nil => simp only [cost,count]; grind
  | cons x l ih =>
    simp only [cost,count]
    grind

-- Only along the no-prefixes actually reached.
def keep (mass : S → R) (yes : S → A → R) (no : S → A → S) (δ : R) :
    S → List A → Prop
  | s, [] => 0 ≤ mass s
  | s, x::l =>
      yes s x + mass (no s x) ≤ mass s ∧
      (∀ y ∈ l, yes s y ≤ yes (no s x) y + δ) ∧
      keep mass yes no δ (no s x) l

theorem extend (u v : A → R) (δ : R) (l : List A)
    (h : ∀ y ∈ l, u y ≤ v y + δ) : total u l ≤ total v l + (count l:R)*δ := by
  induction l with
  | nil => simp only [total,count]; grind
  | cons x l ih =>
    have hx := h x (by simp)
    have ho := ih (fun y hy => h y (by simp [hy]))
    simp only [total,count]
    grind

theorem prefixBound (mass : S → R) (yes : S → A → R) (no : S → A → S)
    (δ : R) (s : S) (l : List A) (h : keep mass yes no δ s l) :
    total (yes s) l ≤ mass s + cost δ l := by
  induction l generalizing s with
  | nil =>
    unfold keep at h
    simp only [total,cost]
    grind
  | cons x l ih =>
    rw [keep] at h
    obtain ⟨a,b,c⟩ := h
    have d := ih _ c
    have e := extend _ _ _ _ b
    rw [total,cost]
    grind

theorem threshold (mass : S → R) (yes : S → A → R) (no : S → A → S)
    (s : S) (l : List A) (h : keep mass yes no 0 s l) (start : mass s = 1)
    (L B score : R) (z : 0 < L+B)
    (transfer : (L+B) * total (yes s) l = L+score) : score ≤ B := by
  have d := prefixBound mass yes no _ s l h
  have c := triangular (0:R) l
  have e : total (yes s) l ≤ 1 := by grind
  have := mul_le_mul_of_nonneg_left e (show 0 ≤ L+B by grind)
  grind

-- Same finite transcript measure applied to two densities modelling the
-- saturating and white laws with a common remainder rule.
theorem support (p : Avg I R) (f g event : I → R) (d ε r : R)
    (dom : ∀ i, g i ≤ d*f i) (nn : ∀ i, 0 ≤ event i)
    (sat : p.E (fun i => f i * event i) ≤ ε)
    (noise : r-ε ≤ p.E (fun i => g i * event i)) (h : 0 ≤ d) :
    r ≤ (1+d)*ε := by
  have e := p.mono (fun i => g i*event i) (fun i => d*(f i*event i)) (by
    intro i
    have := mul_le_mul_of_nonneg_right (dom i) (nn i)
    grind)
  rw [p.mul] at e
  have := mul_le_mul_of_nonneg_left sat h
  grind
end Exclusion
