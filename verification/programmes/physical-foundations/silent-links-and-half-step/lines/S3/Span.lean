import Mathlib
/-! Which hidden contents can answer differently to a far setting, if the attainable preparations span `V`. -/
open Finset
set_option linter.unusedSectionVars false
namespace Span
variable {Λ : Type*} [Fintype Λ] [DecidableEq Λ]

/-- silence under everything attainable forces D = 0 on every content that lies in the span of the attainable preparations
(prepared, sorted, mixed, or got as a difference of preparations) -/
theorem visible_is_zero (V : Submodule ℝ (Λ → ℝ)) (D : Λ → ℝ) (s : ∀ p ∈ V, ∑ l, p l * D l = 0) (l : Λ)
    (h : (Pi.single l 1 : Λ → ℝ) ∈ V) : D l = 0 := by
  have := s _ h; simpa [Pi.single_apply, ite_mul] using this

theorem full_span (D : Λ → ℝ) (s : ∀ p ∈ (⊤ : Submodule ℝ (Λ → ℝ)), ∑ l, p l * D l = 0) : D = 0 :=
  funext fun l => visible_is_zero ⊤ D s l trivial

def SG (x : ℝ) : Prop := x = 1 ∨ x = -1
def Sv (A B : Bool → Bool → Λ → ℝ) (l : Λ) : ℝ :=
  A false false l * B false false l + A false true l * B false true l + A true false l * B true false l - A true true l * B true true l

/-- **Bound.** A x y, B x y = answers (±1), either may depend on the far setting. If both sides are silent for all of V, then for each
attained p: S ≤ 2 + 2 · chance of contents that are not in the span. -/
theorem bound (V : Submodule ℝ (Λ → ℝ)) (A B : Bool → Bool → Λ → ℝ) (hA : ∀ x y l, SG (A x y l)) (hB : ∀ x y l, SG (B x y l))
    (sA : ∀ x, ∀ p ∈ V, ∑ l, p l * (A x false l - A x true l) = 0) (sB : ∀ y, ∀ p ∈ V, ∑ l, p l * (B false y l - B true y l) = 0)
    (p : Λ → ℝ) (p0 : ∀ l, 0 ≤ p l) (p1 : ∑ l, p l = 1) [DecidablePred fun l => (Pi.single l 1 : Λ → ℝ) ∈ V] :
    ∑ l, p l * Sv A B l ≤ 2 + 2 * ∑ l, if (Pi.single l 1 : Λ → ℝ) ∈ V then 0 else p l := by
  have e : ∀ l, p l * Sv A B l ≤ p l * 2 + 2 * (if (Pi.single l 1 : Λ → ℝ) ∈ V then 0 else p l) := by
    intro l
    by_cases h : (Pi.single l 1 : Λ → ℝ) ∈ V
    · have a0 := visible_is_zero V _ (sA false) l h; have a1 := visible_is_zero V _ (sA true) l h
      have b0 := visible_is_zero V _ (sB false) l h; have b1 := visible_is_zero V _ (sB true) l h
      simp only [h, if_true, mul_zero, add_zero]
      refine mul_le_mul_of_nonneg_left ?_ (p0 l)
      unfold Sv
      rw [show A false true l = A false false l by linarith, show A true true l = A true false l by linarith,
        show B true false l = B false false l by linarith, show B true true l = B false true l by linarith]
      rcases hA false false l with x | x <;> rcases hA true false l with y | y <;> rcases hB false false l with z | z <;>
        rcases hB false true l with w | w <;> rw [x, y, z, w] <;> norm_num
    · simp only [h, if_false]
      have : Sv A B l ≤ 4 := by
        unfold Sv
        have t : ∀ x y : ℝ, SG x → SG y → x * y ≤ 1 ∧ -1 ≤ x * y := by
          rintro x y (rfl | rfl) (rfl | rfl) <;> norm_num
        have := t _ _ (hA false false l) (hB false false l); have := t _ _ (hA false true l) (hB false true l)
        have := t _ _ (hA true false l) (hB true false l); have := t _ _ (hA true true l) (hB true true l)
        linarith
      nlinarith [p0 l]
  calc _ ≤ ∑ l, (p l * 2 + 2 * (if (Pi.single l 1 : Λ → ℝ) ∈ V then 0 else p l)) := sum_le_sum fun l _ => e l
    _ = _ := by rw [sum_add_distrib, ← sum_mul, p1, one_mul, ← mul_sum]

/-- **Reached.** Every invisible vector d with entries 0, 1, -1 gives answers that are silent for all of V with
S = 2 + 2 · chance(d ≠ 0) for every p. One invisible direction with full support is enough for S = 4. -/
theorem reached (V : Submodule ℝ (Λ → ℝ)) (d : Λ → ℝ) (hd : ∀ l, d l = 0 ∨ d l = 1 ∨ d l = -1) (inv : ∀ p ∈ V, ∑ l, p l * d l = 0) :
    ∃ A B : Bool → Bool → Λ → ℝ, (∀ x y l, SG (A x y l)) ∧ (∀ x y l, SG (B x y l)) ∧
      (∀ x, ∀ p ∈ V, ∑ l, p l * (A x false l - A x true l) = 0) ∧ (∀ y l, B false y l = B true y l) ∧
      ∀ p : Λ → ℝ, ∑ l, p l = 1 → ∑ l, p l * Sv A B l = 2 + 2 * ∑ l, if d l = 0 then 0 else p l := by
  classical
  let s : Λ → ℝ := fun l => if d l = 0 then 1 else d l
  have hs : ∀ l, SG (s l) := by
    intro l; simp only [s]; rcases hd l with h | h | h <;> simp [h, SG]
  refine ⟨fun x y l => if x && y then (if d l = 0 then 1 else -s l) else s l, fun _ _ l => s l, ?_, fun _ _ l => hs l, ?_, fun _ _ => rfl, ?_⟩
  · intro x y l
    rcases hs l with h | h <;> cases x <;> cases y <;> by_cases q : d l = 0 <;> simp [h, q, SG]
  · intro x p hp
    cases x
    · simp
    · have : ∀ l, p l * ((if (true && false) = true then (if d l = 0 then (1:ℝ) else -s l) else s l)
          - (if (true && true) = true then (if d l = 0 then (1:ℝ) else -s l) else s l)) = 2 * (p l * d l) := by
        intro l; by_cases q : d l = 0
        · simp [s, q]
        · simp [s, q]; ring
      rw [sum_congr rfl fun l _ => this l, ← mul_sum, inv p hp, mul_zero]
  · intro p p1
    have : ∀ l, p l * Sv (fun x y l => if x && y then (if d l = 0 then (1:ℝ) else -s l) else s l) (fun _ _ l => s l) l
        = p l * 2 + 2 * (if d l = 0 then 0 else p l) := by
      intro l; by_cases q : d l = 0
      · simp [Sv, s, q]; left; norm_num
      · rcases hs l with h | h <;> simp [Sv, h, q] <;> ring
    rw [sum_congr rfl fun l _ => this l, sum_add_distrib, ← sum_mul, p1, one_mul, ← mul_sum]

/-- **At most even odds.** Whatever the readers know, a content that answers to the far setting is never known better than 1/2. -/
theorem even_odds (β D : Λ → ℝ) (b0 : ∀ l, 0 ≤ β l) (b1 : ∑ l, β l = 1) (hD : ∀ l, D l = 0 ∨ D l = 1 ∨ D l = -1)
    (s : ∑ l, β l * D l = 0) (l : Λ) (h : D l ≠ 0) : β l ≤ 1 / 2 := by
  have key : ∀ σ : ℝ, (σ = 1 ∨ σ = -1) → D l = σ → β l ≤ 1/2 := by
    intro σ hσ e
    have t : 2 * β l ≤ ∑ k, (β k + σ * (β k * D k)) := by
      have : 2 * β l = β l + σ * (β l * D l) := by rw [e]; rcases hσ with r | r <;> rw [r] <;> ring
      rw [this]
      refine single_le_sum (f := fun k => β k + σ * (β k * D k)) (fun k _ => ?_) (mem_univ l)
      have := b0 k
      rcases hσ with r | r <;> rcases hD k with q | q | q <;> rw [r, q] <;> simp <;> linarith
    rw [sum_add_distrib, b1, ← mul_sum, s] at t; linarith
  rcases hD l with q | q | q
  · exact absurd q h
  · exact key 1 (.inl rfl) q
  · exact key (-1) (.inr rfl) q

/-- **Closing under everything the readers can do.** `T i` = act i with visible result (unnormalised new belief). Silence for all plans
from the start b is the same as D ⟂ the span of all reachable beliefs. -/
theorem all_plans {I : Type*} (T : I → (Λ → ℝ) →ₗ[ℝ] (Λ → ℝ)) (b D : Λ → ℝ) :
    (∀ w : List I, ∑ l, (w.foldl (fun q i => T i q) b) l * D l = 0) ↔
      ∀ p ∈ Submodule.span ℝ (Set.range fun w : List I => w.foldl (fun q i => T i q) b), ∑ l, p l * D l = 0 := by
  constructor
  · intro h p hp
    induction hp using Submodule.span_induction with
    | mem x hx => obtain ⟨w, rfl⟩ := hx; exact h w
    | zero => simp
    | add x y _ _ a c => simp only [Pi.add_apply, add_mul, sum_add_distrib, a, c, add_zero]
    | smul r x _ a => simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, ← mul_sum, a, mul_zero]
  · intro h w; exact h _ (Submodule.subset_span ⟨w, rfl⟩)

/-- two pairs with separate preparations: whatever is invisible for one stays invisible, with any function of the other -/
theorem two_pairs {M : Type*} [Fintype M] (p D : Λ → ℝ) (s : ∑ l, p l * D l = 0) (q g : M → ℝ) :
    ∑ w : Λ × M, (p w.1 * q w.2) * (D w.1 * g w.2) = 0 := by
  rw [Fintype.sum_prod_type]
  have : ∀ l, ∑ m, (p l * q m) * (D l * g m) = (p l * D l) * ∑ m, q m * g m := by
    intro l; rw [mul_sum]; exact sum_congr rfl fun m _ => by ring
  simp_rw [this]; rw [← sum_mul, s, zero_mul]
end Span
#print axioms Span.bound
#print axioms Span.reached
#print axioms Span.even_odds
#print axioms Span.all_plans
#print axioms Span.two_pairs
#print axioms Span.full_span
