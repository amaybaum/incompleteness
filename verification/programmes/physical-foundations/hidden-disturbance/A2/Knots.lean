/-! A2.  Three knots, pointwise, for arbitrary sets of contents.  Core Lean.  An answer is a Bool (true = −); a product of answers is their xor `^^`. -/
namespace Knots
/-- **Halfway.** A yes/no label f; the product of two labels depends only on a relation.  If h lies halfway between a and b (a to h is the same relation as h to b), a and b get the same label. -/
theorem halfway {A Rel : Type _} (f : A → Bool) (rel : A → A → Rel) (g : Rel → Bool) (k : ∀ a b, (f a ^^ f b) = g (rel a b))
    {a h b : A} (mid : rel a h = rel h b) : f a = f b := by
  have e₁ := k a h; have e₂ := k h b; rw [mid, ← e₂] at e₁
  revert e₁; cases f a <;> cases f b <;> cases f h <;> decide
/-- If a label's products depend only on the relation, and the relation of a to 0 is that of 0 to its opposite a', then a and a' get the same label.  (So a half turn about an allowed middle content never reverses an answer.) -/
theorem opposite_same {A Rel : Type _} (f : A → Bool) (rel : A → A → Rel) (g : Rel → Bool) (k : ∀ a b, (f a ^^ f b) = g (rel a b))
    {zero a a' : A} (mid : rel a zero = rel zero a') : f a = f a' := halfway f rel g k mid
/-- **Half a kick.** Two bodies, contents A and B (any sets), yes/no labels f and g.  A contact kicks them by h and h'.
If the kick leaves the product of the labels alone for every pair of contents, then twice the kick leaves the single label f alone. -/
theorem half_kick {A B : Type _} (f : A → Bool) (g : B → Bool) (h : A → A) (h' : B → B) (b : B)
    (gentle : ∀ a b, (f (h a) ^^ g (h' b)) = (f a ^^ g b)) (a : A) : f (h (h a)) = f a := by
  have e₁ := gentle a b; have e₂ := gentle (h a) b
  revert e₁ e₂; cases f (h (h a)) <;> cases f (h a) <;> cases f a <;> cases g b <;> cases g (h' b) <;> decide
/-- **Carried answers.**  Contents l, m of two bodies give answers x y z and x' y' z'.  c: a full comparison; t: one after a quarter turn of body 1 (X→Y, Y→−X, Z kept).  Both have product s.
Then in at least one of the two the answers shown are not the products of the carried answers. -/
theorem carried (x y z x' y' z' s c₁ c₂ c₃ t₁ t₂ t₃ : Bool) (hc : (c₁ ^^ c₂ ^^ c₃) = s) (ht : (t₁ ^^ t₂ ^^ t₃) = s) :
    ¬ (c₁ = (x ^^ x') ∧ c₂ = (y ^^ y') ∧ c₃ = (z ^^ z')) ∨ ¬ (t₁ = (y ^^ x') ∧ t₂ = ((!x) ^^ y') ∧ t₃ = (z ^^ z')) := by
  revert hc ht; revert x y z x' y' z' s c₁ c₂ c₃ t₁ t₂ t₃; decide
/-- **Partners.**  Body 2 is linked with body 1, body 4 with body 3; only 1 and 3 are compared, straight (c) or after a quarter turn of 1 (t); both full comparisons have product s.
p Q, q Q: what bodies 2 and 4 would answer to Q, whatever is done to 1 and 3, named so that linked partners agree.  Six tests ask whether the comparison agrees with the partners' answers.  No contents pass all six.
Nothing is assumed about answers of bodies 1 and 3, about kicks or gentleness. -/
theorem partners (p₁ p₂ p₃ q₁ q₂ q₃ s c₁ c₂ c₃ t₁ t₂ t₃ : Bool) (hc : (c₁ ^^ c₂ ^^ c₃) = s) (ht : (t₁ ^^ t₂ ^^ t₃) = s) :
    ¬ (c₁ = (p₁ ^^ q₁) ∧ c₂ = (p₂ ^^ q₂) ∧ c₃ = (p₃ ^^ q₃) ∧ t₁ = (p₂ ^^ q₁) ∧ t₂ = ((!p₁) ^^ q₂) ∧ t₃ = (p₃ ^^ q₃)) := by
  rintro ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩; rw [← hc] at ht; clear hc
  revert ht; revert p₁ p₂ p₃ q₁ q₂ q₃; decide
/-- **Which turns.**  Carried answers with a constant product: an act that permutes the three questions and reverses some of them (e: true = reversed) must reverse an even number. -/
theorem even_reversals {A : Type _} (x : Fin 3 → A → Bool) (s : Bool) (const : ∀ a, (x 0 a ^^ x 1 a ^^ x 2 a) = s) (R : A → A) (π : Fin 3 → Fin 3) (e : Fin 3 → Bool)
    (perm : ∀ a, (x (π 0) a ^^ x (π 1) a ^^ x (π 2) a) = (x 0 a ^^ x 1 a ^^ x 2 a)) (act : ∀ i a, x i (R a) = (x (π i) a ^^ e i)) (a : A) : (e 0 ^^ e 1 ^^ e 2) = false := by
  have k := const (R a); rw [act, act, act] at k; have l := perm a; rw [const a] at l
  revert k l; cases x (π 0) a <;> cases x (π 1) a <;> cases x (π 2) a <;> cases e 0 <;> cases e 1 <;> cases e 2 <;> cases s <;> decide
/-- three like bodies with carried answers f = product of the three: two of the three have the same f, so some couple has the even product -/
theorem three (f₁ f₂ f₃ : Bool) : (f₁ ^^ f₂) = false ∨ (f₁ ^^ f₃) = false ∨ (f₂ ^^ f₃) = false := by revert f₁ f₂ f₃; decide
/-! Controls: where the premise fails, the conclusion fails. -/
/-- contents in steps (no halfway point): alternating labels depend only on the difference and aren't constant -/
theorem steps : (∀ a b : Fin 2, ((a == 1) ^^ (b == 1)) = (a - b == 1)) ∧ ((0 : Fin 2) == 1) ≠ ((1 : Fin 2) == 1) := by decide
/-- one unsplittable kick: harmless for the product, harmful for the single answer -/
theorem whole_kick : (∀ a b : Bool, ((!a) ^^ (!b)) = (a ^^ b)) ∧ ∀ a : Bool, (!a) ≠ a := by decide
end Knots
open Knots
#print axioms halfway
#print axioms opposite_same
#print axioms half_kick
#print axioms carried
#print axioms partners
#print axioms even_reversals
#print axioms three
#print axioms steps
#print axioms whole_kick
