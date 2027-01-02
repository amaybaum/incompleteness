import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Data.Real.Basic
/-! A2.  The knots with chances (any space, any probability measure, no measurability needed for the sums) and with other answers than yes/no. -/
open MeasureTheory
namespace KnotsM
variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
theorem cover {ι : Type*} [Fintype ι] (F : ι → Set Ω) (h : ∀ ω, ∃ i, ω ∈ F i) : 1 ≤ ∑ i, μ (F i) := by
  have : (⋃ i, F i) = Set.univ := Set.eq_univ_of_forall fun ω => Set.mem_iUnion.2 (h ω)
  calc (1 : ENNReal) = μ (⋃ i, F i) := by rw [this, measure_univ]
    _ ≤ _ := measure_iUnion_fintype_le μ F
/-- **Partners, with chances.**  ω: all contents of four bodies, and every digit of every device.  p Q ω, q Q ω: answers of bodies 2 and 4 to Q (0 = X, 1 = Y, 2 = Z; true = −); they depend on ω and Q only.
c: full comparison of bodies 1 and 3; t: the same after a quarter turn of body 1.  Both have constant product s.  The chances of the six disagreements add up to at least 1. -/
theorem partners_chance (p q c t : Fin 3 → Ω → Bool) (s : Bool) (hc : ∀ ω, (c 0 ω ^^ c 1 ω ^^ c 2 ω) = s) (ht : ∀ ω, (t 0 ω ^^ t 1 ω ^^ t 2 ω) = s) :
    1 ≤ ∑ i : Fin 6, μ (![{ω | c 0 ω ≠ (p 0 ω ^^ q 0 ω)}, {ω | c 1 ω ≠ (p 1 ω ^^ q 1 ω)}, {ω | c 2 ω ≠ (p 2 ω ^^ q 2 ω)},
      {ω | t 0 ω ≠ (p 1 ω ^^ q 0 ω)}, {ω | t 1 ω ≠ ((!p 0 ω) ^^ q 1 ω)}, {ω | t 2 ω ≠ (p 2 ω ^^ q 2 ω)}] i) := by
  refine cover μ _ fun ω => ?_
  by_contra n; push Not at n
  have n0 := n 0; have n1 := n 1; have n2 := n 2; have n3 := n 3; have n4 := n 4; have n5 := n 5
  simp only [Matrix.cons_val, Set.mem_ofPred_eq, not_not] at n0 n1 n2 n3 n4 n5
  have a := hc ω; have b := ht ω; rw [n0, n1, n2] at a; rw [n3, n4, n5] at b
  revert a b; cases p 0 ω <;> cases p 1 ω <;> cases p 2 ω <;> cases q 0 ω <;> cases q 1 ω <;> cases q 2 ω <;> cases s <;> simp
/-- **Common core, with chances** (see `Joint.lean`).  Runs c with questions `run c`, products judged by `bad c`; every list of answers is bad in some run.  Each single case ω is given any list v ω.
The chances that run c departs from the list or shows a bad product, added up over the runs, are at least 1.  All runs use the same spread μ of cases. -/
theorem common {Q ι : Type*} [Fintype ι] (run : ι → List Q) (bad : ι → List Bool → Prop) (n : ∀ v : Q → Bool, ∃ c, bad c ((run c).map v))
    (v : Ω → Q → Bool) (shown : ι → Ω → List Bool) : 1 ≤ ∑ c, μ {ω | shown c ω ≠ (run c).map (v ω) ∨ bad c (shown c ω)} := by
  refine cover μ _ fun ω => ?_
  obtain ⟨c, h⟩ := n (v ω)
  refine ⟨c, ?_⟩
  by_cases e : shown c ω = (run c).map (v ω)
  · exact Or.inr (by rw [e]; exact h)
  · exact Or.inl e
/-- **Carried answers, with chances.**  x, x': answers carried by two bodies, linked or not.  Straight and turned full comparison, both of product s: the chances that what is shown isn't the product of what was carried add up to at least 1. -/
theorem carried_chance (x x' c t : Fin 3 → Ω → Bool) (s : Bool) (hc : ∀ ω, (c 0 ω ^^ c 1 ω ^^ c 2 ω) = s) (ht : ∀ ω, (t 0 ω ^^ t 1 ω ^^ t 2 ω) = s) :
    1 ≤ ∑ i : Fin 2, μ (![{ω | ¬ ∀ j, c j ω = (x j ω ^^ x' j ω)}, {ω | ¬ (t 0 ω = (x 1 ω ^^ x' 0 ω) ∧ t 1 ω = ((!x 0 ω) ^^ x' 1 ω) ∧ t 2 ω = (x 2 ω ^^ x' 2 ω))}] i) := by
  refine cover μ _ fun ω => ?_
  by_contra n
  have n0 : ∀ j, c j ω = (x j ω ^^ x' j ω) := by_contra fun k => n ⟨0, k⟩
  have n1 := by_contra fun k => n ⟨1, k⟩
  obtain ⟨e0, e1, e2⟩ := n1
  have a := hc ω; have b := ht ω; rw [n0 0, n0 1, n0 2] at a; rw [e0, e1, e2] at b
  revert a b; cases x 0 ω <;> cases x 1 ω <;> cases x 2 ω <;> cases x' 0 ω <;> cases x' 1 ω <;> cases x' 2 ω <;> cases s <;> simp
/-- **Like independent bodies.**  Contents from any probability space; S: the contents whose three carried answers have product +1.  Two bodies drawn independently from the same preparation have the even product in at least half of the runs. -/
theorem like_half {S : Set Ω} (hS : MeasurableSet S) : 1 / 2 ≤ ((μ.prod μ) (S ×ˢ S ∪ Sᶜ ×ˢ Sᶜ)).toReal := by
  have dis : Disjoint (S ×ˢ S) (Sᶜ ×ˢ Sᶜ) := Set.disjoint_left.2 fun a h k => k.1 h.1
  rw [measure_union dis (hS.compl.prod hS.compl), Measure.prod_prod, Measure.prod_prod,
    ENNReal.toReal_add (by finiteness) (by finiteness), ENNReal.toReal_mul, ENNReal.toReal_mul]
  have e : (μ Sᶜ).toReal = 1 - (μ S).toReal := by
    rw [measure_compl hS (by finiteness), measure_univ, ENNReal.toReal_sub_of_le prob_le_one (by finiteness), ENNReal.toReal_one]
  rw [e]; nlinarith [sq_nonneg (2 * (μ S).toReal - 1)]
omit [IsProbabilityMeasure μ] in
/-- **Odd sign beside partners.**  p, q: answers of the partners; the comparison has the odd product.  If the partners' triples have equal products in at least half of the runs (like independent pairs, `like_half`), the three straight tests fail with total chance at least 1/2. -/
theorem odd_partners (p q c : Fin 3 → Ω → Bool) (odd : ∀ ω, (c 0 ω ^^ c 1 ω ^^ c 2 ω) = true)
    (half : 1 / 2 ≤ μ {ω | (p 0 ω ^^ p 1 ω ^^ p 2 ω) = (q 0 ω ^^ q 1 ω ^^ q 2 ω)}) : 1 / 2 ≤ ∑ i, μ {ω | c i ω ≠ (p i ω ^^ q i ω)} := by
  refine half.trans ((measure_mono ?_).trans (measure_iUnion_fintype_le μ _))
  intro ω h; rw [Set.mem_iUnion]; by_contra n; push Not at n
  have n0 : ∀ i, c i ω = (p i ω ^^ q i ω) := fun i => by_contra fun k => n i k
  have a := odd ω; rw [n0 0, n0 1, n0 2] at a; rw [Set.mem_ofPred_eq] at h
  revert a h; cases p 0 ω <;> cases p 1 ω <;> cases p 2 ω <;> cases q 0 ω <;> cases q 1 ω <;> cases q 2 ω <;> simp
/-- **Half a kick, with chances.**  f, g: average answer of a body with given contents, between -1 and 1 (the device may supply the chance).  H f, K g: the same after one kick, averaged over the kick's own chances (kicks of the two bodies with independent chances).
If the average of the comparison is left alone for all contents, and some contents are certain on each side, then two kicks leave the single average alone.
Of the kick only this is used: it respects a constant factor and keeps averages between -1 and 1. -/
theorem half_kick_chance {A B : Type*} (f : A → ℝ) (g : B → ℝ) (H : (A → ℝ) → A → ℝ) (K : (B → ℝ) → B → ℝ) (hom : ∀ (c : ℝ) u, H (fun x => c * u x) = fun x => c * H u x)
    (bH : ∀ a, |H f a| ≤ 1) (bK : ∀ b, |K g b| ≤ 1) (gentle : ∀ a b, H f a * K g b = f a * g b) {a₀ : A} {b₀ : B} (sa : |f a₀| = 1) (sb : |g b₀| = 1) : H (H f) = f := by
  have e := congrArg abs (gentle a₀ b₀); rw [abs_mul, abs_mul, sa, sb, one_mul] at e
  have k1 : |K g b₀| = 1 := le_antisymm (bK b₀) (by nlinarith [bH a₀, abs_nonneg (H f a₀), abs_nonneg (K g b₀), bK b₀])
  have q : K g b₀ * K g b₀ = 1 := by rw [← abs_mul_abs_self, k1, one_mul]
  have r : g b₀ * g b₀ = 1 := by rw [← abs_mul_abs_self, sb, one_mul]
  have s : H f = fun x => (g b₀ * K g b₀) * f x := by
    funext a; have := gentle a b₀
    calc H f a = H f a * K g b₀ * K g b₀ := by rw [mul_assoc, q, mul_one]
      _ = _ := by rw [this]; ring
  rw [s, hom, s]; funext x
  calc g b₀ * K g b₀ * (g b₀ * K g b₀ * f x) = (g b₀ * g b₀) * (K g b₀ * K g b₀) * f x := by ring
    _ = f x := by rw [q, r]; ring
/-! ### Any answers that can be added -/
variable {G : Type*} [AddCommGroup G]
/-- Comparisons add the answers.  Contents give x y z and x' y' z'; the full comparison has the constant sum k, also after the turn X→Y, Y→−X, Z→Z of body 1.  Then every X answer is its own opposite.
(Yes/no answers as signs have no such answer; real numbers only 0.) -/
theorem own_opposite (x y z x' y' z' k : G) (h : (x + x') + (y + y') + (z + z') = k) (t : (y + x') + (-x + y') + (z + z') = k) : x = -x := by
  have : (x + x') + (y + y') + (z + z') - ((y + x') + (-x + y') + (z + z')) = 0 := by rw [h, t, sub_self]
  have e : x + x = 0 := by rw [← this]; abel
  exact eq_neg_of_add_eq_zero_left e
/-- **Part of a kick, any answers.**  If the kick h leaves the sum of the two answers alone for all contents, then it shifts the single answer by the same amount for every content; n such kicks shift it by n times that amount.
So where n times any answer is 0 (finitely many answers), a kick made of n equal parts never changes a single answer.  With real numbers it may. -/
theorem part_kick {A B : Type*} (f : A → G) (g : B → G) (h : A → A) (h' : B → B) (b : B) (gentle : ∀ a b, f (h a) + g (h' b) = f a + g b) (n : ℕ) (a : A) :
    f (h^[n] a) = f a + n • (g b - g (h' b)) := by
  have step : ∀ a, f (h a) = f a + (g b - g (h' b)) := fun a => by
    have := gentle a b; rw [← add_sub_assoc, ← this]; abel
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', step, ih, succ_nsmul]; abel
theorem part_kick_finite {A B : Type*} (f : A → G) (g : B → G) (h : A → A) (h' : B → B) (b : B) (gentle : ∀ a b, f (h a) + g (h' b) = f a + g b)
    (n : ℕ) (fin : ∀ u : G, n • u = 0) (a : A) : f (h^[n] a) = f a := by rw [part_kick f g h h' b gentle, fin, add_zero]
end KnotsM
open KnotsM
#print axioms partners_chance
#print axioms carried_chance
#print axioms like_half
#print axioms own_opposite
#print axioms part_kick
#print axioms part_kick_finite
#print axioms odd_partners
#print axioms half_kick_chance
#print axioms common
