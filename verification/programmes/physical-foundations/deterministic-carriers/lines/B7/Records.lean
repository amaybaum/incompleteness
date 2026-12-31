import Mathlib
open Finset
namespace B7
variable {Ω : Type*} [Fintype Ω]

/-- Answers in {-1,0,1}; 0 = no click. -/
def Ans (f : Ω → ℝ) : Prop := ∀ o, f o = 1 ∨ f o = -1 ∨ f o = 0

/-- All runs counted, silence written as 0: at most 2. -/
theorem all_runs (w A0 A1 B0 B1 : Ω → ℝ) (hw : ∀ o, 0 ≤ w o)
    (a0 : Ans A0) (a1 : Ans A1) (b0 : Ans B0) (b1 : Ans B1) :
    ∑ o, w o * (A0 o * B0 o + A0 o * B1 o + A1 o * B0 o - A1 o * B1 o) ≤ 2 * ∑ o, w o := by
  rw [mul_sum]
  refine sum_le_sum fun o _ => ?_
  have h : A0 o * B0 o + A0 o * B1 o + A1 o * B0 o - A1 o * B1 o ≤ 2 := by
    rcases a0 o with h | h | h <;> rcases a1 o with h' | h' | h' <;>
    rcases b0 o with k | k | k <;> rcases b1 o with k' | k' | k' <;>
    rw [h, h', k, k'] <;> norm_num
  nlinarith [hw o]

/-- Weight of the runs recorded on both sides; agreement minus disagreement; singles; all four. -/
noncomputable def both (w A B : Ω → ℝ) : ℝ := ∑ o, w o * (|A o| * |B o|)
noncomputable def corr (w A B : Ω → ℝ) : ℝ := ∑ o, w o * (A o * B o)
noncomputable def one (w A : Ω → ℝ) : ℝ := ∑ o, w o * |A o|
noncomputable def allc (w A0 A1 B0 B1 : Ω → ℝ) : ℝ := ∑ o, w o * (|A0 o| * |A1 o| * |B0 o| * |B1 o|)

lemma ab {f : Ω → ℝ} (h : Ans f) (o : Ω) : |f o| = 1 ∨ |f o| = 0 := by
  rcases h o with h | h | h <;> simp [h]

/-- The four-fold recorded weight is large if few clicks lack a partner. -/
lemma four (w A A' B B' : Ω → ℝ) (hw : ∀ o, 0 ≤ w o)
    (a : Ans A) (a' : Ans A') (b : Ans B) (b' : Ans B') :
    both w A' B + both w A B' + both w A B - one w B - one w A ≤ allc w A A' B B' := by
  unfold both one allc
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_le_sum fun o _ => ?_
  rcases ab a o with h | h <;> rcases ab a' o with h' | h' <;>
  rcases ab b o with k | k <;> rcases ab b' o with k' | k' <;>
  rw [h, h', k, k'] <;> nlinarith [hw o]

lemma key (w A B : Ω → ℝ) (hw : ∀ o, 0 ≤ w o) (hA : Ans A) (hB : Ans B) (c : ℝ)
    (h0 : 0 < both w A B) (h1 : both w A B ≤ c) (s : ℝ) (hs : s = 1 ∨ s = -1) :
    s * (corr w A B / both w A B) ≤ 1 - (both w A B - s * corr w A B) / c := by
  have hn : 0 ≤ both w A B - s * corr w A B := by
    unfold both corr; rw [mul_sum, ← sum_sub_distrib]
    refine sum_nonneg fun o _ => ?_
    rcases hs with rfl | rfl <;> rcases hA o with h | h | h <;> rcases hB o with k | k | k <;>
    rw [h, k] <;> norm_num <;> linarith [hw o]
  have : (both w A B - s * corr w A B) / c ≤ (both w A B - s * corr w A B) / both w A B :=
    div_le_div_of_nonneg_left hn h0 h1
  have e : (both w A B - s * corr w A B) / both w A B = 1 - s * (corr w A B / both w A B) := by
    field_simp
  linarith

lemma wrong (w A0 A1 B0 B1 : Ω → ℝ) (hw : ∀ o, 0 ≤ w o)
    (a0 : Ans A0) (a1 : Ans A1) (b0 : Ans B0) (b1 : Ans B1) :
    2 * allc w A0 A1 B0 B1 ≤ (both w A0 B0 - 1 * corr w A0 B0) + (both w A0 B1 - 1 * corr w A0 B1)
      + (both w A1 B0 - 1 * corr w A1 B0) + (both w A1 B1 - (-1) * corr w A1 B1) := by
  unfold both corr allc
  simp only [mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
  refine sum_le_sum fun o _ => ?_
  have := hw o
  rcases a0 o with h | h | h <;> rcases a1 o with h' | h' | h' <;>
  rcases b0 o with k | k | k <;> rcases b1 o with k' | k' | k' <;>
  rw [h, h', k, k'] <;> norm_num <;> linarith

lemma share (η Z x yA yB z1 z2 : ℝ) (h0 : 0 < η) (h : z1 + z2 + x - yB - yA ≤ Z)
    (h1 : η * yB ≤ x) (h2 : η * yA ≤ x) (h3 : η * yB ≤ z1) (h4 : η * yA ≤ z2) (h5 : η ≤ 1) :
    (3 - 2/η) * x ≤ Z := by
  have e1 : yB ≤ x/η := by rw [le_div_iff₀ h0]; linarith
  have e2 : yA ≤ x/η := by rw [le_div_iff₀ h0]; linarith
  have e3 : (1 - η) * yB ≤ (1-η) * (x/η) := mul_le_mul_of_nonneg_left e1 (by linarith)
  have e4 : (1 - η) * yA ≤ (1-η) * (x/η) := mul_le_mul_of_nonneg_left e2 (by linarith)
  have e5 : (1-η) * (x/η) = x/η - x := by field_simp
  have e6 : (3 - 2/η) * x = 3*x - 2*(x/η) := by ring
  linarith

lemma mono (w A B : Ω → ℝ) (hw : ∀ o, 0 ≤ w o) (ha : Ans A) (hb : Ans B) : both w A B ≤ one w A := by
  unfold both one
  refine sum_le_sum fun o _ => ?_
  rcases ab ha o with h | h <;> rcases ab hb o with k | k <;> rw [h, k] <;> nlinarith [hw o]

/-- Limit for recorded runs: if every kind of click has a partner with share at least η,
the recorded runs obey S ≤ 4/η - 2. -/
theorem recorded (w A0 A1 B0 B1 : Ω → ℝ) (hw : ∀ o, 0 ≤ w o)
    (a0 : Ans A0) (a1 : Ans A1) (b0 : Ans B0) (b1 : Ans B1) (η : ℝ) (h0 : 0 < η)
    (h00 : 0 < both w A0 B0 ∧ η * one w A0 ≤ both w A0 B0 ∧ η * one w B0 ≤ both w A0 B0)
    (h01 : 0 < both w A0 B1 ∧ η * one w A0 ≤ both w A0 B1 ∧ η * one w B1 ≤ both w A0 B1)
    (h10 : 0 < both w A1 B0 ∧ η * one w A1 ≤ both w A1 B0 ∧ η * one w B0 ≤ both w A1 B0)
    (h11 : 0 < both w A1 B1 ∧ η * one w A1 ≤ both w A1 B1 ∧ η * one w B1 ≤ both w A1 B1) :
    corr w A0 B0 / both w A0 B0 + corr w A0 B1 / both w A0 B1 + corr w A1 B0 / both w A1 B0
      - corr w A1 B1 / both w A1 B1 ≤ 4 / η - 2 := by
  obtain ⟨p00, u00, v00⟩ := h00
  obtain ⟨p01, u01, v01⟩ := h01
  obtain ⟨p10, u10, v10⟩ := h10
  obtain ⟨p11, u11, v11⟩ := h11
  have η1 : η ≤ 1 := by
    have := mono w A0 B0 hw a0 b0
    by_contra hh
    have hh := not_le.mp hh
    nlinarith
  have f00 := four w A0 A1 B0 B1 hw a0 a1 b0 b1
  have f01 := four w A0 A1 B1 B0 hw a0 a1 b1 b0
  have f10 := four w A1 A0 B0 B1 hw a1 a0 b0 b1
  have f11 := four w A1 A0 B1 B0 hw a1 a0 b1 b0
  have s01 : allc w A0 A1 B1 B0 = allc w A0 A1 B0 B1 := by
    unfold allc; exact sum_congr rfl fun o _ => by ring
  have s10 : allc w A1 A0 B0 B1 = allc w A0 A1 B0 B1 := by
    unfold allc; exact sum_congr rfl fun o _ => by ring
  have s11 : allc w A1 A0 B1 B0 = allc w A0 A1 B0 B1 := by
    unfold allc; exact sum_congr rfl fun o _ => by ring
  rw [s01] at f01; rw [s10] at f10; rw [s11] at f11
  have r00 := share η _ _ _ _ _ _ h0 f00 v00 u00 v10 u01 η1
  have r01 := share η _ _ _ _ _ _ h0 f01 v01 u01 v11 u00 η1
  have r10 := share η _ _ _ _ _ _ h0 f10 v10 u10 v00 u11 η1
  have r11 := share η _ _ _ _ _ _ h0 f11 v11 u11 v01 u10 η1
  obtain ⟨c, l00, l01, l10, l11, big⟩ : ∃ c, both w A0 B0 ≤ c ∧ both w A0 B1 ≤ c ∧ both w A1 B0 ≤ c ∧
      both w A1 B1 ≤ c ∧ (3 - 2/η) * c ≤ allc w A0 A1 B0 B1 := by
    refine ⟨max (max (both w A0 B0) (both w A0 B1)) (max (both w A1 B0) (both w A1 B1)),
      by simp, by simp, by simp, by simp, ?_⟩
    rcases max_choice (max (both w A0 B0) (both w A0 B1)) (max (both w A1 B0) (both w A1 B1)) with h | h
    · rcases max_choice (both w A0 B0) (both w A0 B1) with h' | h' <;> rw [h, h'] <;> assumption
    · rcases max_choice (both w A1 B0) (both w A1 B1) with h' | h' <;> rw [h, h'] <;> assumption
  have cp : 0 < c := lt_of_lt_of_le p00 l00
  have k00 := key w A0 B0 hw a0 b0 c p00 l00 1 (.inl rfl)
  have k01 := key w A0 B1 hw a0 b1 c p01 l01 1 (.inl rfl)
  have k10 := key w A1 B0 hw a1 b0 c p10 l10 1 (.inl rfl)
  have k11 := key w A1 B1 hw a1 b1 c p11 l11 (-1) (.inr rfl)
  have m := div_le_div_of_nonneg_right (wrong w A0 A1 B0 B1 hw a0 a1 b0 b1) cp.le
  rw [add_div, add_div, add_div] at m
  have z : 3 - 2/η ≤ allc w A0 A1 B0 B1 / c := by rw [le_div_iff₀ cp]; exact big
  have t : 2 * allc w A0 A1 B0 B1 / c = 2 * (allc w A0 A1 B0 B1 / c) := by ring
  have t2 : 4/η = 2 * (2/η) := by ring
  rw [t] at m; rw [t2]; linarith

/-- No click without a partner, in any setting: the recorded runs obey S ≤ 2. -/
theorem no_unmatched (w A0 A1 B0 B1 : Ω → ℝ) (hw : ∀ o, 0 ≤ w o)
    (a0 : Ans A0) (a1 : Ans A1) (b0 : Ans B0) (b1 : Ans B1)
    (h00 : 0 < both w A0 B0 ∧ one w A0 = both w A0 B0 ∧ one w B0 = both w A0 B0)
    (h01 : 0 < both w A0 B1 ∧ one w A0 = both w A0 B1 ∧ one w B1 = both w A0 B1)
    (h10 : 0 < both w A1 B0 ∧ one w A1 = both w A1 B0 ∧ one w B0 = both w A1 B0)
    (h11 : 0 < both w A1 B1 ∧ one w A1 = both w A1 B1 ∧ one w B1 = both w A1 B1) :
    corr w A0 B0 / both w A0 B0 + corr w A0 B1 / both w A0 B1 + corr w A1 B0 / both w A1 B0
      - corr w A1 B1 / both w A1 B1 ≤ 2 := by
  have := recorded w A0 A1 B0 B1 hw a0 a1 b0 b1 1 one_pos
    ⟨h00.1, by linarith [h00.2.1], by linarith [h00.2.2]⟩ ⟨h01.1, by linarith [h01.2.1], by linarith [h01.2.2]⟩
    ⟨h10.1, by linarith [h10.2.1], by linarith [h10.2.2]⟩ ⟨h11.1, by linarith [h11.2.1], by linarith [h11.2.2]⟩
  linarith

/-- Equal wave parts on two detectors that click independently given the wave:
double clicks are at least as frequent as for unrelated clicks. -/
theorem waves_bunch (w p : Ω → ℝ) (hw : ∀ o, 0 ≤ w o) (h1 : ∑ o, w o = 1) :
    (∑ o, w o * p o)^2 ≤ ∑ o, w o * (p o * p o) := by
  obtain ⟨m, hm⟩ : ∃ m, m = ∑ o, w o * p o := ⟨_, rfl⟩
  have h : 0 ≤ ∑ o, w o * (p o - m)^2 := sum_nonneg fun o _ => mul_nonneg (hw o) (sq_nonneg _)
  have e : ∑ o, w o * (p o - m)^2 = ∑ o, w o * (p o * p o) - 2*m*(∑ o, w o * p o) + m^2 * ∑ o, w o := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    exact sum_congr rfl fun o _ => by ring
  rw [e, h1, ← hm] at h; rw [← hm]; nlinarith

/-- The sign behind the capacity theorem. -/
theorem square_sign {R : Type*} [Ring R] (A1 A2 B1 B2 : R) (h1 : A2 * B2 = -(B2 * A2))
    (h2 : B1 * B2 = B2 * B1) : (A1 * A2) * (B1 * B2) = -((A1 * B2) * (A2 * B1)) := by
  have e : A1 * A2 * (B1 * B2) = A1 * (A2 * B2) * B1 := by rw [h2]; simp only [mul_assoc]
  rw [e, h1]; simp only [mul_neg, neg_mul, mul_assoc]

/-- Clock with 12 directions, sign of the projection, tie = no click. -/
def side (l d : Fin 12) : Int :=
  let r := (l.val + 12 - d.val) % 12
  if r = 3 ∨ r = 9 then 0 else if r < 3 ∨ 9 < r then 1 else -1
def num (a b : Fin 12) : Int := ((List.finRange 12).map fun l => side l a * side l b).sum
def cnt (a b : Fin 12) : Int := ((List.finRange 12).map fun l => (side l a * side l b)^2).sum
/-- Recorded correlations 1, 1, 1, 1/2: the control table. -/
theorem control_table : num 0 1 = cnt 0 1 ∧ num 2 1 = cnt 2 1 ∧ num 2 2 = cnt 2 2 ∧ 2 * num 0 2 = cnt 0 2
    ∧ 0 < cnt 0 1 ∧ 0 < cnt 2 1 ∧ 0 < cnt 2 2 ∧ 0 < cnt 0 2 := by decide
end B7
#print axioms B7.all_runs
#print axioms B7.recorded
#print axioms B7.no_unmatched
#print axioms B7.waves_bunch
#print axioms B7.square_sign
#print axioms B7.control_table
