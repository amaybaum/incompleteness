import Mathlib.RingTheory.IntegralDomain
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
/-!
`G`: finite symmetry group of the law. It fixes equipment and questions, moves the hidden state `l : L`,
and acts on a two-valued mark by a sign (a character), because a permutation of two values is a sign.
`a s l`: A's mark after question `s`. `b s y l`: B's mark after question `y`, when A asked `s` (hidden influence allowed).
An "orbit preparation" fixes everything neutral about the start and nothing else: `l` is moved by a fair element of `G`.
-/
set_option linter.unusedSectionVars false
open Finset
namespace Sym
variable {G L L' : Type*} [Group G] [Fintype G] [MulAction G L] [MulAction G L']

/-- mean of `f` in the orbit preparation of `l` -/
noncomputable def av (f : L → ℝ) (l : L) : ℝ := (∑ g : G, f (g • l)) / Fintype.card G

theorem card_pos' : (0:ℝ) < Fintype.card G := by exact_mod_cast Fintype.card_pos

/-- a mark that turns with a character is certain if the character is trivial, and exactly fair otherwise -/
theorem certain_or_fair (f : L → ℝ) (c : G →* ℝ) (hf : ∀ g l, f (g • l) = c g * f l) (l : L) :
    (c = 1 ∧ av (G := G) f l = f l) ∨ (c ≠ 1 ∧ av (G := G) f l = 0) := by
  classical
  have h : (∑ g : G, f (g • l)) = (∑ g : G, c g) * f l := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun g _ => hf g l
  have hs := sum_hom_units c
  by_cases hc : c = 1
  · left; refine ⟨hc, ?_⟩
    rw [if_pos hc] at hs
    unfold av; rw [h, hs]; field_simp [ne_of_gt (card_pos' (G := G))]
  · right; refine ⟨hc, ?_⟩
    rw [if_neg hc] at hs
    unfold av; rw [h, hs]; simp

theorem char_sq (c : G →* ℝ) (hc : ∀ g, c g = 1 ∨ c g = -1) : c * c = 1 := by
  ext g; rcases hc g with h | h <;> simp [h]

theorem char_eq (c d : G →* ℝ) (hd : ∀ g, d g = 1 ∨ d g = -1) (h : c * d = 1) : c = d := by
  calc c = c * (d * d) := by rw [char_sq d hd, mul_one]
    _ = (c * d) * d := by rw [mul_assoc]
    _ = d := by rw [h, one_mul]

/-- value of Bell's experiment in the orbit preparation of `l` -/
noncomputable def S (a : Bool → L → ℝ) (b : Bool → Bool → L → ℝ) (l : L) : ℝ :=
  av (G := G) (fun k => a false k * b false false k) l + av (G := G) (fun k => a false k * b false true k) l
  + av (G := G) (fun k => a true k * b true false k) l - av (G := G) (fun k => a true k * b true true k) l

/-- **Two or four.** Characters may depend on the question. -/
theorem two_or_four (a : Bool → L → ℝ) (b : Bool → Bool → L → ℝ) (al ch : Bool → G →* ℝ)
    (sa : ∀ s l, a s l = 1 ∨ a s l = -1) (sb : ∀ s y l, b s y l = 1 ∨ b s y l = -1)
    (hch : ∀ y g, ch y g = 1 ∨ ch y g = -1)
    (ha : ∀ s g l, a s (g • l) = al s g * a s l) (hb : ∀ s y g l, b s y (g • l) = ch y g * b s y l) (l : L) :
    S (G := G) a b l ≤ 2 ∨ S (G := G) a b l = 4 := by
  have key : ∀ s y, (al s = ch y ∧ av (G := G) (fun k => a s k * b s y k) l = a s l * b s y l) ∨
      (al s ≠ ch y ∧ av (G := G) (fun k => a s k * b s y k) l = 0) := by
    intro s y
    rcases certain_or_fair (G := G) (fun k => a s k * b s y k) (al s * ch y)
      (by intro g k; simp only [ha, hb, MonoidHom.mul_apply]; ring) l with ⟨h, e⟩ | ⟨h, e⟩
    · exact Or.inl ⟨char_eq _ _ (hch y) h, e⟩
    · refine Or.inr ⟨fun q => h ?_, e⟩; rw [q]; exact char_sq _ (hch y)
  unfold S
  rcases key false false with ⟨h1, e1⟩ | ⟨h1, e1⟩ <;> rcases key false true with ⟨h2, e2⟩ | ⟨h2, e2⟩ <;>
  rcases key true false with ⟨h3, e3⟩ | ⟨h3, e3⟩ <;> rcases key true true with ⟨h4, e4⟩ | ⟨h4, e4⟩ <;>
  first
  | exact absurd (h3.trans (h1.symm.trans h2)) h4
  | exact absurd (h4.trans (h2.symm.trans h1)) h3
  | exact absurd (h1.trans (h3.symm.trans h4)) h2
  | exact absurd (h2.trans (h4.symm.trans h3)) h1
  | (rw [e1, e2, e3, e4]
     rcases sa false l with p | p <;> rcases sa true l with q | q <;>
     rcases sb false false l with r | r <;> rcases sb false true l with t | t <;>
     rcases sb true false l with u | u <;> rcases sb true true l with v | v <;>
     (try simp only [p, q, r, t, u, v]) <;> norm_num)

/-- With any joint questions that force the square of the value of two equal pairs to be at most 8 (#2118),
    the symmetric class falls back to 2, not to the quantum limit. -/
theorem two_with_comparisons {v : ℝ} (h : v ≤ 2 ∨ v = 4) (h8 : v * v ≤ 8) : v ≤ 2 := by
  rcases h with h | h
  · exact h
  · rw [h] at h8; norm_num at h8

/-- **Relative signs.** One symmetry acts on both pairs together. If B's product of two ordinary answers,
    one from each pair, never shows A's question in any joint orbit preparation, the near answer
    does not depend on the far question at all. -/
theorem no_dependence (b : Bool → L → ℝ) (b' : L' → ℝ) (ch : G →* ℝ)
    (hch : ∀ g, ch g = 1 ∨ ch g = -1) (sb' : ∀ l, b' l = 1 ∨ b' l = -1)
    (hb : ∀ s g l, b s (g • l) = ch g * b s l) (hb' : ∀ g l, b' (g • l) = ch g * b' l)
    (silent : ∀ (l : L) (l' : L'), av (G := G) (fun k : L × L' => b false k.1 * b' k.2) (l, l')
      = av (G := G) (fun k : L × L' => b true k.1 * b' k.2) (l, l')) (l' : L') (l : L) : b false l = b true l := by
  have e : ∀ s, av (G := G) (fun k : L × L' => b s k.1 * b' k.2) (l, l') = b s l * b' l' := by
    intro s
    rcases certain_or_fair (G := G) (fun k : L × L' => b s k.1 * b' k.2) (ch * ch)
      (by rintro g ⟨k, k'⟩; simp only [Prod.smul_mk, hb, hb', MonoidHom.mul_apply]; ring) (l, l') with ⟨_, e⟩ | ⟨h, _⟩
    · exact e
    · exact absurd (char_sq ch hch) h
  have h := silent l l'
  rw [e, e] at h
  rcases sb' l' with q | q <;> rw [q] at h <;> linarith

/-- then the ordinary limit holds for every start, whatever its chances `m` -/
theorem back_to_two {H : Type*} [Fintype H] (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1)
    (a : Bool → H → ℝ) (b : Bool → Bool → H → ℝ)
    (sa : ∀ s l, a s l = 1 ∨ a s l = -1) (sb : ∀ s y l, b s y l = 1 ∨ b s y l = -1)
    (h : ∀ y l, b false y l = b true y l) :
    ∑ l, m l * (a false l * b false false l + a false l * b false true l
      + a true l * b true false l - a true l * b true true l) ≤ 2 := by
  have : ∀ l, m l * (a false l * b false false l + a false l * b false true l
      + a true l * b true false l - a true l * b true true l) ≤ m l * 2 := by
    intro l
    refine mul_le_mul_of_nonneg_left ?_ (m0 l)
    rw [← h false l, ← h true l]
    rcases sa false l with p | p <;> rcases sa true l with q | q <;>
    rcases sb false false l with r | r <;> rcases sb false true l with t | t <;> rw [p, q, r, t] <;> norm_num
  calc _ ≤ ∑ l, m l * 2 := Finset.sum_le_sum fun l _ => this l
    _ = 2 := by rw [← Finset.sum_mul, m1, one_mul]

/-- **Certain products are quantum only if ordinary.** Unit vectors with all inner products ±1
    (what quantum theory demands of certain products of two-valued answers) come from fixed signs. -/
theorem certain_quantum_is_ordinary {V X Y : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (u : X → V) (v : Y → V) (hu : ∀ x, ‖u x‖ = 1) (hv : ∀ y, ‖v y‖ = 1) (y0 : Y)
    (h : ∀ x y, inner ℝ (u x) (v y) = (1:ℝ) ∨ inner ℝ (u x) (v y) = (-1:ℝ)) :
    ∀ x y x', inner ℝ (u x) (v y) * inner ℝ (u x') (v y) = (inner ℝ (u x) (v y0) * inner ℝ (u x') (v y0) : ℝ) := by
  have hp : ∀ x y, u x = v y ∨ u x = -v y := by
    intro x y
    rcases h x y with e | e
    · exact Or.inl ((inner_eq_one_iff_of_norm_eq_one (𝕜 := ℝ) (hu x) (hv y)).1 e)
    · refine Or.inr ((inner_eq_one_iff_of_norm_eq_one (𝕜 := ℝ) (hu x) (by rw [norm_neg]; exact hv y)).1 ?_)
      rw [inner_neg_right, e]; norm_num
  have n : ∀ y, (inner ℝ (v y) (v y) : ℝ) = 1 := fun y => by
    rw [real_inner_self_eq_norm_sq, hv y]; norm_num
  have f : ∀ x y x', inner ℝ (u x) (v y) * inner ℝ (u x') (v y) = (inner ℝ (u x) (u x') : ℝ) := by
    intro x y x'
    rcases hp x y with e | e <;> rcases hp x' y with e' | e' <;> rw [e, e'] <;>
      simp only [inner_neg_left, inner_neg_right, n] <;> norm_num
  intro x y x'; rw [f x y x', f x y0 x']

/-- **The permanent fair coin.** `d`: half the change of B's mark when A's question changes (values -1,0,1). If the
    accessible preparations are closed under sorting by a record `R` and none of them signals, the coin is
    exactly fair in every sorted class. -/
theorem fair_given_record {H R : Type*} [Fintype H] [DecidableEq R] (m d : H → ℝ) (r : H → R)
    (silent : ∀ c : R, ∑ h, (if r h = c then m h else 0) * d h = 0) (hd : ∀ h, d h = 0 ∨ d h = 1 ∨ d h = -1) (c : R) :
    ∑ h, (if r h = c ∧ d h = 1 then m h else 0) = ∑ h, (if r h = c ∧ d h = -1 then m h else 0) := by
  have h := silent c
  have e : ∑ h, (if r h = c then m h else 0) * d h =
      ∑ h, ((if r h = c ∧ d h = 1 then m h else 0) - (if r h = c ∧ d h = -1 then m h else 0)) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    rcases hd k with e | e | e <;> by_cases q : r k = c <;> simp [e, q] <;> norm_num
  rw [e, Finset.sum_sub_distrib] at h
  linarith
end Sym
#print axioms Sym.two_or_four
#print axioms Sym.no_dependence
#print axioms Sym.back_to_two
#print axioms Sym.certain_quantum_is_ordinary
#print axioms Sym.fair_given_record
#print axioms Sym.certain_or_fair
#print axioms Sym.two_with_comparisons
