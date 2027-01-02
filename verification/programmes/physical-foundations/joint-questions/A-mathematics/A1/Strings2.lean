import Strings
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Complex.BigOperators
/-! Converse, examples, and the quantum reading of `all_copies`. -/
open Finset Strings Complex
namespace Strings
variable {B : Type}
/-- The conclusion of `all_copies` is the existence of unit vectors with the table as inner products (Tsirelson's form of "quantum"). -/
theorem vectors {c : Bool → B → ℝ} {g : ℝ} (h1 : ∀ a b, c a b ^ 2 ≤ 1) (g1 : g ^ 2 ≤ 1)
    (h : ∀ b, c false b ^ 2 + c true b ^ 2 + g ^ 2 - 2 * g * c false b * c true b ≤ 1) :
    ∃ (X Z : ℝ × ℝ × ℝ) (F : B → ℝ × ℝ × ℝ), let dot := fun (u v : ℝ × ℝ × ℝ) => u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2
      dot X X = 1 ∧ dot Z Z = 1 ∧ ∀ b, dot (F b) (F b) = 1 ∧ dot X (F b) = c false b ∧ dot Z (F b) = c true b := by
  rcases g1.lt_or_eq with g1 | g1
  · have r : 0 < 1 - g ^ 2 := by linarith
    have q := Real.sq_sqrt r.le; have q0 := (Real.sqrt_pos.2 r).ne'
    have k : ∀ b, 0 ≤ 1 - c false b ^ 2 - ((c true b - g * c false b) / √(1 - g ^ 2)) ^ 2 := fun b => by
      rw [div_pow, q, sub_nonneg, div_le_iff₀ r]; nlinarith [h b]
    refine ⟨(1, 0, 0), (g, √(1 - g ^ 2), 0), fun b => (c false b, (c true b - g * c false b) / √(1 - g ^ 2), √(1 - c false b ^ 2 - ((c true b - g * c false b) / √(1 - g ^ 2)) ^ 2)), ?_, ?_, fun b => ⟨?_, ?_, ?_⟩⟩
    · norm_num
    · show g * g + √(1 - g ^ 2) * √(1 - g ^ 2) + 0 * 0 = 1; nlinarith
    · have := Real.sq_sqrt (k b)
      show c false b * c false b + _ * _ + _ * _ = 1; nlinarith
    · show 1 * c false b + 0 * _ + 0 * _ = _; ring
    · show g * c false b + √(1 - g ^ 2) * ((c true b - g * c false b) / √(1 - g ^ 2)) + 0 * _ = _; rw [mul_div_cancel₀ _ q0]; ring
  · have e : ∀ b, c true b = g * c false b := fun b => by
      have := h b; have : (c true b - g * c false b) ^ 2 ≤ 0 := by nlinarith
      linarith [pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm this (sq_nonneg _))]
    refine ⟨(1, 0, 0), (g, 0, 0), fun b => (c false b, 0, √(1 - c false b ^ 2)), by norm_num, ?_, fun b => ⟨?_, ?_, ?_⟩⟩
    · show g * g + 0 * 0 + 0 * 0 = 1; nlinarith
    · have := Real.sq_sqrt (sub_nonneg.2 (h1 false b)); show c false b * c false b + 0 * 0 + _ * _ = 1; nlinarith
    · show 1 * c false b + 0 * 0 + 0 * _ = _; ring
    · show g * c false b + 0 * 0 + 0 * _ = _; rw [e]; ring

/-- **Right angle suffices.**  If x² + y² ≤ 1 in every far column, the joint question exists for every number of copies.  Explicit law:
record (t, r), chance (1 + r·W·Re ∏(x_i + i t_i y_i)) / 2^(n+2); the disc is exactly what keeps it non-negative. -/
theorem right_angle {c : Bool → B → ℝ} (h : ∀ b, c false b ^ 2 + c true b ^ 2 ≤ 1) (n : ℕ) : Nonempty (Joint c n) := by
  classical
  let z : (Fin n → B) → (Fin n → Bool) → ℂ := fun b t => ∏ i, ((c false (b i) : ℂ) + sg (t i) * c true (b i) * I)
  have zn : ∀ b t, |(z b t).re| ≤ 1 := fun b t => (abs_re_le_norm _).trans (by
    simp only [z]; rw [Complex.norm_prod]; refine prod_le_one (fun _ _ => norm_nonneg _) fun i _ => ?_
    have : ((c false (b i) : ℂ) + sg (t i) * c true (b i) * I) = (⟨c false (b i), sg (t i) * c true (b i)⟩ : ℂ) := by
      apply Complex.ext <;> simp
    rw [this, ← sq_le_one_iff₀ (norm_nonneg _), Complex.sq_norm, normSq_apply]
    have := h (b i); cases t i <;> simp <;> nlinarith)
  let η : (Fin n → Bool) → (Fin n → Bool) → ℂ := fun s t => ∏ i, (if s i then -(sg (t i) : ℂ) * I else 1)
  have ηs : ∀ s, Even' s → ∀ t, η s t = 1 ∨ η s t = -1 := fun s hs t => by
    have : η s t * η s t = 1 := by
      simp only [η]; rw [← prod_mul_distrib]
      have e : ((∏ i, sg (s i) : ℝ) : ℂ) = 1 := by rw [hs]; simp
      refine Eq.trans ?_ e; push_cast; refine prod_congr rfl fun i _ => ?_
      cases s i <;> cases t i <;> simp
    exact mul_self_eq_one_iff.1 this
  let N : ℝ := 2 * 2 ^ n
  have N0 : 0 < N := by positivity
  refine ⟨⟨(Fin n → Bool) × Bool, inferInstance, fun _ => 1 / N, fun b o w => (1 + sg o.2 * sg w * (z b o.1).re) / (2 * N), ?_, ?_, ?_,
    fun s o => if η s o.1 = 1 then o.2 else !o.2, ?_⟩⟩
  · intro b o w; refine div_nonneg ?_ (by linarith)
    have := abs_le.1 (zn b o.1); cases o.2 <;> cases w <;> simp <;> linarith
  · intro b o; simp only [sgf, sgt]; field_simp; ring
  · simp [N, Fintype.card_prod]; field_simp
  · intro s hs b
    have e1 : ∀ t, sg (if η s t = 1 then false else true) = (η s t).re := fun t => by
      rcases ηs s hs t with e | e <;> rw [e] <;> norm_num
    have e2 : ∀ t, (η s t).re * (z b t).re = (η s t * z b t).re := fun t => by
      rcases ηs s hs t with e | e <;> rw [e] <;> simp
    have e3 : ∑ t, η s t * z b t = ((2 ^ n * ∏ i, c (s i) (b i) : ℝ) : ℂ) := by
      simp only [η, z, ← prod_mul_distrib]
      rw [prodsumC (fun i τ => (if s i then -(sg τ : ℂ) * I else 1) * ((c false (b i) : ℂ) + sg τ * c true (b i) * I))]
      push_cast
      have two : (2 : ℂ) ^ n = ∏ _i : Fin n, (2 : ℂ) := by simp
      rw [two, ← prod_mul_distrib]
      refine prod_congr rfl fun i _ => ?_
      cases hsi : s i <;> simp
      · ring
      · ring_nf; simp [I_sq]
    rw [Fintype.sum_prod_type]
    have e4 : ∀ t, ∑ r : Bool, sg (if η s t = 1 then r else !r) * ((1 + sg r * sg false * (z b t).re) / (2 * N) - (1 + sg r * sg true * (z b t).re) / (2 * N))
        = (η s t * z b t).re / 2 ^ n := fun t => by
      rw [← e2, ← e1]; simp only [Fintype.sum_bool, sgf, sgt, N]
      split_ifs <;> simp <;> field_simp <;> ring
    simp_rw [e4]; rw [← sum_div, ← re_sum, e3, ofReal_re]; field_simp

/-- two copies: the joint question exists as soon as one number e serves all far pairs -/
theorem two_pass {c : Bool → B → ℝ} (e : ℝ) (h : ∀ b b', |c false b * c false b' + c true b * c true b'| ≤ 1 + e ∧ |c false b * c false b' - c true b * c true b'| ≤ 1 - e) :
    Nonempty (Joint c 2) := by
  refine ⟨⟨Bool × Bool, inferInstance, fun o => (1 + sg o.1 * sg o.2 * e) / 4,
    fun b o w => (1 + sg o.1 * sg o.2 * e + sg w * (sg o.1 * (c false (b 0) * c false (b 1)) + sg o.2 * (c true (b 0) * c true (b 1)))) / 8, ?_, ?_, ?_,
    fun s o => if s 0 then o.2 else o.1, ?_⟩⟩
  · rintro b ⟨x, y⟩ w; have p := abs_le.1 (h (b 0) (b 1)).1; have q := abs_le.1 (h (b 0) (b 1)).2
    cases x <;> cases y <;> cases w <;> simp <;> linarith
  · rintro b ⟨x, y⟩; simp; ring
  · simp [Fintype.sum_prod_type]; ring
  · intro s hs b; simp only [Even', Fin.prod_univ_two] at hs ⊢
    cases h0 : s 0 <;> cases h' : s 1 <;> rw [h0, h'] at hs <;> simp at hs <;> simp [Fintype.sum_prod_type]
    · ring
    · norm_num at hs
    · norm_num at hs
    · ring
/-- two copies: what the joint question forces -/
theorem two_need {c : Bool → B → ℝ} (Q : Joint c 2) (b₁ b₂ b₃ b₄ : B) :
    (c false b₁ * c false b₂ + c true b₁ * c true b₂) + (c false b₃ * c false b₄ - c true b₃ * c true b₄) ≤ 2 := by
  let _ := Q.fin
  have s0 := Q.sum (fun _ => false) (by simp [Even']); have s1 := Q.sum (fun _ => true) (by simp [Even'])
  have a := s0 ![b₁, b₂]; have a' := s1 ![b₁, b₂]; have d := s0 ![b₃, b₄]; have d' := s1 ![b₃, b₄]
  simp only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at a a' d d'
  rw [← a, ← a', ← d, ← d', ← sum_add_distrib, ← sum_sub_distrib, ← sum_add_distrib]
  have : (2 : ℝ) = ∑ o, 2 * Q.p o := by rw [← mul_sum, Q.one]; norm_num
  rw [this]; refine sum_le_sum fun o _ => ?_
  have q1 := Q.silent ![b₁, b₂] o; have q2 := Q.silent ![b₃, b₄] o
  have := Q.nn ![b₁, b₂] o false; have := Q.nn ![b₁, b₂] o true; have := Q.nn ![b₃, b₄] o false; have := Q.nn ![b₃, b₄] o true
  cases Q.u (fun _ => false) o <;> cases Q.u (fun _ => true) o <;> simp <;> linarith
/-- Table A = (1, 2/5; 2/5, −1), S = 2.8 -/
noncomputable def A (a b : Bool) : ℝ := if a then (if b then -1 else 2/5) else (if b then 2/5 else 1)
/-- Table Q = (4/5, 3/5; 4/5, −3/5), S = 2.8 -/
noncomputable def Qt (a b : Bool) : ℝ := if b then (if a then -(3/5) else 3/5) else 4/5
/-- **Two copies don't give the quantum set.**  A (symmetric, so either side may compare) passes with two copies, and has no vectors;
so it fails for some number of copies. -/
theorem A_passes_two : Nonempty (Joint A 2) ∧ (∀ a b, A a b = A b a) ∧ (¬ ∃ g : ℝ, g ^ 2 ≤ 1 ∧ ∀ b, A false b ^ 2 + A true b ^ 2 + g ^ 2 - 2 * g * A false b * A true b ≤ 1) ∧ ∃ n, ¬ Nonempty (Joint A n) := by
  have no : ¬ ∃ g : ℝ, g ^ 2 ≤ 1 ∧ ∀ b, A false b ^ 2 + A true b ^ 2 + g ^ 2 - 2 * g * A false b * A true b ≤ 1 := by
    rintro ⟨g, -, h⟩; have a := h false; have b := h true; norm_num [A] at a b; nlinarith [sq_nonneg (g - 2/5), sq_nonneg (g + 2/5)]
  refine ⟨two_pass (4/25) ?_, ?_, no, ?_⟩
  · intro b b'; cases b <;> cases b' <;> norm_num [A, abs_le]
  · intro a b; cases a <;> cases b <;> rfl
  · by_contra k; push Not at k; exact no (all_copies (by intro a b; cases a <;> cases b <;> norm_num [A]) k)
/-- **The premise isn't a law of quantum theory for all pairs of questions.**  Q has vectors (g = 7/25) and no silent joint question with the sum rule. -/
theorem quantum_fails : (∀ b, Qt false b ^ 2 + Qt true b ^ 2 + (7/25 : ℝ) ^ 2 - 2 * (7/25) * Qt false b * Qt true b ≤ 1) ∧ ¬ Nonempty (Joint Qt 2) := by
  refine ⟨fun b => by cases b <;> norm_num [Qt], ?_⟩
  rintro ⟨J⟩; have := two_need J false false false true; norm_num [Qt] at this
end Strings
#print axioms vectors
#print axioms right_angle
#print axioms A_passes_two
#print axioms quantum_fails
