import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! F2's `Closure.lean` with its second condition on the witness REMOVED (by FX). `Dark` now only says:
Re D(A,A') < 0 for two exclusive events. New: `lead` (averages over t), `differences_core`, `differences`. -/
open Finset Complex Filter Topology
namespace ClosureFull

/-- D(u,v) for real combinations of histories -/
def B {ι : Type} [Fintype ι] (D : ι → ι → ℂ) (u v : ι → ℝ) : ℂ := ∑ i, ∑ j, (u i : ℂ) * D i j * v j
def ind {ι : Type} [DecidableEq ι] (E : Finset ι) (i : ι) : ℝ := if i ∈ E then 1 else 0
def tens {ι κ : Type} (D : ι → ι → ℂ) (W : κ → κ → ℂ) (p q : ι × κ) : ℂ := D p.1 q.1 * W p.2 q.2

section basics
variable {ι κ : Type} [Fintype ι] [Fintype κ]
lemma B_tens (D : ι → ι → ℂ) (W : κ → κ → ℂ) (x y : ι → ℝ) (f g : κ → ℝ) :
    B (tens D W) (fun p => x p.1 * f p.2) (fun p => y p.1 * g p.2) = B D x y * B W f g := by
  simp only [B, tens, Fintype.sum_prod_type, sum_mul]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  simp only [mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by push_cast; ring
lemma B_add (D : ι → ι → ℂ) (x y u v : ι → ℝ) :
    B D (x + y) (u + v) = B D x u + B D x v + B D y u + B D y v := by
  simp only [B, ← sum_add_distrib]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by simp; ring
lemma B_smul (D : ι → ι → ℂ) (c d : ℝ) (u v : ι → ℝ) :
    B D (c • u) (d • v) = (c * d : ℝ) * B D u v := by
  simp only [B, mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by simp; ring
lemma B_conj {D : ι → ι → ℂ} (h : ∀ i j, star (D i j) = D j i) (u v : ι → ℝ) :
    star (B D u v) = B D v u := by
  simp only [B, star_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [star_mul', star_mul', h]; simp; ring
lemma B_im {D : ι → ι → ℂ} (h : ∀ i j, star (D i j) = D j i) (u : ι → ℝ) : (B D u u).im = 0 := by
  have := congrArg Complex.im (B_conj h u u); simp at this; linarith
lemma B_swap {D : ι → ι → ℂ} (h : ∀ i j, star (D i j) = D j i) (u v : ι → ℝ) :
    (B D v u).re = (B D u v).re := by rw [← B_conj h u v]; simp
end basics

/-- A class of functionals in which every two members may be put side by side. -/
structure Closed (𝒞 : ∀ (ι : Type) [Fintype ι], (ι → ι → ℂ) → Prop) : Prop where
  herm : ∀ {ι} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D → ∀ i j, star (D i j) = D j i
  pos : ∀ {ι} [Fintype ι] [DecidableEq ι] {D : ι → ι → ℂ}, 𝒞 ι D →
    ∀ E : Finset ι, 0 ≤ (B D (ind E) (ind E)).re
  comp : ∀ {ι κ} [Fintype ι] [Fintype κ] {D : ι → ι → ℂ} {W : κ → κ → ℂ}, 𝒞 ι D → 𝒞 κ W →
    𝒞 (ι × κ) (tens D W)

/-- exponentials, by averaging over t: the terms that turn or shrink average to 0 -/
lemma lead {α X Z γ : ℝ} {β y : ℂ} (hα : 0 < α) (hβ : ‖β‖ ≤ α) (hne : β ≠ α) (hγ0 : 0 ≤ γ) (hγ : γ < α)
    (h : ∀ t : ℕ, 0 ≤ α ^ t * X + 2 * (β ^ t * y).re + γ ^ t * Z) : 0 ≤ X := by
  have hα' : (α : ℂ) ≠ 0 := by exact_mod_cast hα.ne'
  set u : ℂ := β / α with hu
  set g : ℝ := γ / α with hg
  have u1 : u ≠ 1 := by rw [hu, Ne, div_eq_one_iff_eq hα']; exact hne
  have un : ‖u‖ ≤ 1 := by
    rw [hu, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hα]; exact (div_le_one hα).2 hβ
  have g0 : 0 ≤ g := div_nonneg hγ0 hα.le
  have g1 : g < 1 := (div_lt_one hα).2 hγ
  have step : ∀ t : ℕ, 0 ≤ X + 2 * (u ^ t * y).re + g ^ t * Z := by
    intro t
    have hp : 0 < α ^ t := pow_pos hα t
    have e1 : (β ^ t * y).re = α ^ t * (u ^ t * y).re := by
      have : β ^ t * y = ((α ^ t : ℝ) : ℂ) * (u ^ t * y) := by
        rw [hu, div_pow]; push_cast; field_simp
      rw [this, re_ofReal_mul]
    have e2 : γ ^ t = α ^ t * g ^ t := by rw [hg, div_pow]; field_simp
    have := h t
    rw [e1, e2] at this
    have : 0 ≤ α ^ t * (X + 2 * (u ^ t * y).re + g ^ t * Z) := by linarith
    exact nonneg_of_mul_nonneg_right this hp
  have nu : 0 < ‖u - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 u1)
  have bound : ∀ n : ℕ, 0 ≤ n * X + (2 * (2 / ‖u - 1‖ * ‖y‖) + 1 / (1 - g) * |Z|) := by
    intro n
    have s := sum_nonneg fun t (_ : t ∈ range n) => step t
    rw [sum_add_distrib, sum_add_distrib, sum_const, card_range, nsmul_eq_mul, ← mul_sum, ← sum_mul,
      ← Complex.re_sum, ← sum_mul, geom_sum_eq u1, geom_sum_eq g1.ne] at s
    have a1 : ((u ^ n - 1) / (u - 1) * y).re ≤ 2 / ‖u - 1‖ * ‖y‖ := by
      refine (Complex.re_le_norm _).trans ?_
      rw [norm_mul, norm_div]
      gcongr
      calc ‖u ^ n - 1‖ ≤ ‖u ^ n‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
        _ ≤ 2 := by rw [norm_pow, norm_one]; linarith [pow_le_one₀ (n := n) (norm_nonneg u) un]
    have a2 : (g ^ n - 1) / (g - 1) * Z ≤ 1 / (1 - g) * |Z| := by
      have e : (g ^ n - 1) / (g - 1) = (1 - g ^ n) / (1 - g) := by rw [← neg_div_neg_eq]; ring
      have p0 : 0 ≤ g ^ n := pow_nonneg g0 n
      have p1 : g ^ n ≤ 1 := pow_le_one₀ g0 g1.le
      have q : 0 < 1 - g := by linarith
      rw [e]
      calc (1 - g ^ n) / (1 - g) * Z ≤ (1 - g ^ n) / (1 - g) * |Z| :=
            mul_le_mul_of_nonneg_left (le_abs_self Z) (div_nonneg (by linarith) q.le)
        _ ≤ 1 / (1 - g) * |Z| := by gcongr; linarith
    linarith
  by_contra hc
  rw [not_le] at hc
  obtain ⟨n, hn⟩ := exists_nat_gt ((2 * (2 / ‖u - 1‖ * ‖y‖) + 1 / (1 - g) * |Z|) / (-X))
  rw [div_lt_iff₀ (by linarith)] at hn
  linarith [bound n]

section main
variable {𝒞 : ∀ (ι : Type) [Fintype ι], (ι → ι → ℂ) → Prop} (C : Closed 𝒞)
  {κ : Type} [Fintype κ] [DecidableEq κ] {W : κ → κ → ℂ} (hW : 𝒞 κ W)
  {A A' : Finset κ} (dis : Disjoint A A')
include C hW dis

/-- t dark pairs beside D, by induction on t with D changing -/
lemma tower (p : ℝ → Prop) (p0 : p 0)
    (good : ∀ {ι} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D → ∀ v : ι → ℝ, (∀ i, p (v i)) → 0 ≤ (B D v v).re)
    (t : ℕ) : ∀ {ι : Type} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D → ∀ v w : ι → ℝ,
      (∀ i, p (v i)) → (∀ i, p (w i)) →
      0 ≤ (B W (ind A - ind A') (ind A - ind A')).re ^ t * (B D (v - w) (v - w)).re
        + 2 * ((B W (ind A - ind A') (ind A + ind A')) ^ t * B D (v - w) (v + w)).re
        + (B W (ind A + ind A') (ind A + ind A')).re ^ t * (B D (v + w) (v + w)).re := by
  induction t with
  | zero =>
    intro ι _ D hD v w hv hw
    have e : (v - w) + (v + w) = (2 : ℝ) • v := by funext i; simp; ring
    have h1 := congrArg Complex.re (B_add D (v - w) (v + w) (v - w) (v + w))
    rw [e, B_smul] at h1
    have h2 := B_swap (C.herm hD) (v - w) (v + w)
    have h3 := good hD v hv
    simp only [Complex.add_re, re_ofReal_mul] at h1
    simp only [pow_zero, one_mul]; nlinarith
  | succ t ih =>
    intro ι _ D hD v w hv hw
    have h := ih (C.comp hD hW) (fun q => v q.1 * ind A q.2 + w q.1 * ind A' q.2)
      (fun q => w q.1 * ind A q.2 + v q.1 * ind A' q.2)
      (by rintro ⟨i, k⟩; by_cases h1 : k ∈ A
          · have h2 := Finset.disjoint_left.1 dis h1; simpa [ind, h1, h2] using hv i
          · by_cases h2 : k ∈ A' <;> simp [ind, h1, h2, hw i, p0])
      (by rintro ⟨i, k⟩; by_cases h1 : k ∈ A
          · have h2 := Finset.disjoint_left.1 dis h1; simpa [ind, h1, h2] using hw i
          · by_cases h2 : k ∈ A' <;> simp [ind, h1, h2, hv i, p0])
    have e1 : ((fun q : ι × κ => v q.1 * ind A q.2 + w q.1 * ind A' q.2)
        - fun q => w q.1 * ind A q.2 + v q.1 * ind A' q.2)
        = fun q => (v - w) q.1 * (ind A - ind A') q.2 := by funext q; simp; ring
    have e2 : ((fun q : ι × κ => v q.1 * ind A q.2 + w q.1 * ind A' q.2)
        + fun q => w q.1 * ind A q.2 + v q.1 * ind A' q.2)
        = fun q => (v + w) q.1 * (ind A + ind A') q.2 := by funext q; simp; ring
    rw [e1, e2, B_tens, B_tens, B_tens, Complex.mul_re (B D (v - w) (v - w)),
      Complex.mul_re (B D (v + w) (v + w)), B_im (C.herm hD), B_im (C.herm hD)] at h
    have e3 : (B W (ind A - ind A') (ind A + ind A')) ^ t *
        (B D (v - w) (v + w) * B W (ind A - ind A') (ind A + ind A')) =
        (B W (ind A - ind A') (ind A + ind A')) ^ (t + 1) * B D (v - w) (v + w) := by ring
    rw [e3] at h
    convert h using 2
    · ring
    · ring

/-- destructive interference of two exclusive events; nothing else is asked -/
def Dark (W : κ → κ → ℂ) (A A' : Finset κ) : Prop := (B W (ind A) (ind A')).re < 0

omit [Fintype κ] C hW in
lemma ind_union : ind (A ∪ A') = ind A + ind A' := by
  funext k; by_cases h1 : k ∈ A
  · have h2 := Finset.disjoint_left.1 dis h1; simp [ind, h1, h2]
  · by_cases h2 : k ∈ A' <;> simp [ind, h1, h2]

/-- a dark pair turns "good" numbers into all their differences -/
lemma differences_core (d1 : (B W (ind A) (ind A')).re < 0)
    (d2 : (B W (ind A) (ind A')).im ^ 2 ≤ (B W (ind A) (ind A)).re * (B W (ind A') (ind A')).re
      - (B W (ind A) (ind A')).re * ((B W (ind A) (ind A)).re + (B W (ind A') (ind A')).re)
      + (B W (ind A) (ind A')).re ^ 2) (p : ℝ → Prop) (p0 : p 0)
    (good : ∀ {ι} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D → ∀ v : ι → ℝ, (∀ i, p (v i)) → 0 ≤ (B D v v).re)
    {ι : Type} [Fintype ι] {D : ι → ι → ℂ} (hD : 𝒞 ι D) (v w : ι → ℝ)
    (hv : ∀ i, p (v i)) (hw : ∀ i, p (w i)) : 0 ≤ (B D (v - w) (v - w)).re := by
  have hA := C.pos hW A
  have hA' := C.pos hW A'
  have hU := C.pos hW (A ∪ A')
  rw [ind_union dis] at hU
  have sw := B_conj (C.herm hW) (ind A) (ind A')
  have ia := B_im (C.herm hW) (ind A)
  have ib := B_im (C.herm hW) (ind A')
  have neg : ind A - ind A' = ind A + (-1 : ℝ) • ind A' := by funext k; simp; ring
  have x1 : B W (ind A - ind A') (ind A - ind A') = B W (ind A) (ind A) + B W (ind A') (ind A')
      - B W (ind A) (ind A') - B W (ind A') (ind A) := by
    simp only [B, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by simp; ring
  have x2 : B W (ind A - ind A') (ind A + ind A') = B W (ind A) (ind A) - B W (ind A') (ind A')
      + B W (ind A) (ind A') - B W (ind A') (ind A) := by
    simp only [B, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by simp; ring
  have x3 := B_add W (ind A) (ind A') (ind A) (ind A')
  have t := fun t => tower C hW dis p p0 good t hD v w hv hw
  set a := B W (ind A) (ind A)
  set b := B W (ind A') (ind A')
  set z := B W (ind A) (ind A')
  rw [← sw] at x1 x2 x3
  have r1 : (B W (ind A - ind A') (ind A - ind A')).re = a.re + b.re - 2 * z.re := by rw [x1]; simp; ring
  have r3 : (B W (ind A + ind A') (ind A + ind A')).re = a.re + b.re + 2 * z.re := by rw [x3]; simp; ring
  have r2 : normSq (B W (ind A - ind A') (ind A + ind A')) = (a.re - b.re) ^ 2 + 4 * z.im ^ 2 := by
    rw [x2, normSq_apply]; simp [ia, ib]; ring
  rw [r3] at hU
  refine lead (by rw [r1]; linarith) ?_ ?_ (by rw [r3]; exact hU) (by rw [r1, r3]; linarith) t
  · have n2 : ‖B W (ind A - ind A') (ind A + ind A')‖ ^ 2
        ≤ (B W (ind A - ind A') (ind A - ind A')).re ^ 2 := by
      rw [← normSq_eq_norm_sq, r2, r1]; nlinarith
    exact le_of_sq_le_sq n2 (by rw [r1]; linarith)
  · intro e
    have := congrArg Complex.re e
    rw [x2, ofReal_re, r1] at this
    simp at this
    linarith

lemma ind_prod {κ' : Type} [DecidableEq κ'] (E : Finset κ') :
    ind (E ×ˢ E) = fun q : κ' × κ' => ind E q.1 * ind E q.2 := by
  funext q; by_cases h1 : q.1 ∈ E <;> by_cases h2 : q.2 ∈ E <;> simp [ind, mem_product, h1, h2]

/-- the same for EVERY case of destructive interference: if the imaginary part is too large, two copies of
the witness are a witness with an admissible one -/
lemma differences (dk : Dark W A A') (p : ℝ → Prop) (p0 : p 0)
    (good : ∀ {ι} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D → ∀ v : ι → ℝ, (∀ i, p (v i)) → 0 ≤ (B D v v).re)
    {ι : Type} [Fintype ι] {D : ι → ι → ℂ} (hD : 𝒞 ι D) (v w : ι → ℝ)
    (hv : ∀ i, p (v i)) (hw : ∀ i, p (w i)) : 0 ≤ (B D (v - w) (v - w)).re := by
  by_cases d2 : (B W (ind A) (ind A')).im ^ 2 ≤ (B W (ind A) (ind A)).re * (B W (ind A') (ind A')).re
      - (B W (ind A) (ind A')).re * ((B W (ind A) (ind A)).re + (B W (ind A') (ind A')).re)
      + (B W (ind A) (ind A')).re ^ 2
  · exact differences_core C hW dis dk d2 p p0 good hD v w hv hw
  rw [not_le] at d2
  have hA := C.pos hW A
  have hA' := C.pos hW A'
  have hU := C.pos hW (A ∪ A')
  have ia := B_im (C.herm hW) (ind A)
  have ib := B_im (C.herm hW) (ind A')
  have sw := B_swap (C.herm hW) (ind A) (ind A')
  rw [ind_union dis, B_add] at hU
  simp only [Complex.add_re] at hU
  have dis2 : Disjoint (A ×ˢ A) (A' ×ˢ A') := by
    rw [Finset.disjoint_left]; intro q h1 h2
    exact Finset.disjoint_left.1 dis (mem_product.1 h1).1 (mem_product.1 h2).1
  unfold Dark at dk
  have e1 : B (tens W W) (ind (A ×ˢ A)) (ind (A ×ˢ A)) = B W (ind A) (ind A) * B W (ind A) (ind A) := by
    rw [ind_prod C hW dis, B_tens]
  have e2 : B (tens W W) (ind (A' ×ˢ A')) (ind (A' ×ˢ A')) = B W (ind A') (ind A') * B W (ind A') (ind A') := by
    rw [ind_prod C hW dis, B_tens]
  have e3 : B (tens W W) (ind (A ×ˢ A)) (ind (A' ×ˢ A')) = B W (ind A) (ind A') * B W (ind A) (ind A') := by
    rw [ind_prod C hW dis, ind_prod C hW dis, B_tens]
  refine differences_core C (C.comp hW hW) dis2 ?_ ?_ p p0 good hD v w hv hw
  all_goals
    simp only [e1, e2, e3, Complex.mul_re, Complex.mul_im, ia, ib]
    generalize (B W (ind A) (ind A)).re = a at *
    generalize (B W (ind A') (ind A')).re = b at *
    generalize (B W (ind A) (ind A')).re = x at *
    generalize (B W (ind A) (ind A')).im = y at *
    rw [sw] at hU
  · nlinarith [mul_nonneg hA hA']
  · have k1 : 0 ≤ a * b := mul_nonneg hA hA'
    have k2 : 2 * x ^ 2 ≤ y ^ 2 - x ^ 2 - a * b := by nlinarith
    have k3 : 4 * x ^ 2 ≤ (a + b) ^ 2 := by nlinarith
    have k4 : 0 ≤ y ^ 2 - x ^ 2 := by nlinarith [sq_nonneg x]
    have k5 := mul_nonneg k4 (sub_nonneg.2 k3)
    have k6 : (2 * x ^ 2) ^ 2 ≤ (y ^ 2 - x ^ 2 - a * b) ^ 2 := by gcongr
    nlinarith

lemma integers (dk : Dark W A A') (N : ℕ) : ∀ {ι : Type} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D →
    ∀ v : ι → ℝ, (∀ i, ∃ z : ℤ, v i = z ∧ |z| ≤ N + 1) → 0 ≤ (B D v v).re := by
  have base : ∀ {ι : Type} [Fintype ι] {D : ι → ι → ℂ}, 𝒞 ι D →
      ∀ v : ι → ℝ, (∀ i, v i = 0 ∨ v i = 1) → 0 ≤ (B D v v).re := by
    classical
    intro ι _ D hD v hv
    have : v = ind (univ.filter fun i => v i = 1) := by
      funext i; rcases hv i with h | h <;> simp [ind, h]
    rw [this]; exact C.pos hD _
  induction N with
  | zero =>
    intro ι _ D hD v hv
    have := differences C hW dis dk (fun x => x = 0 ∨ x = 1) (Or.inl rfl) base hD
      (fun i => if v i = 1 then 1 else 0) (fun i => if v i = -1 then 1 else 0)
      (fun i => by split_ifs <;> simp) (fun i => by split_ifs <;> simp)
    convert this using 3 <;>
    · funext i
      obtain ⟨z, h, hz⟩ := hv i
      have : z = -1 ∨ z = 0 ∨ z = 1 := by rw [abs_le] at hz; push_cast at hz; omega
      rcases this with rfl | rfl | rfl <;> simp [h] <;> norm_num
  | succ N ih =>
    intro ι _ D hD v hv
    choose z hz hb using hv
    have := differences C hW dis dk (fun x => ∃ z : ℤ, x = z ∧ |z| ≤ N + 1) ⟨0, by simp, by simp; omega⟩ ih hD
      (fun i => ((z i - (z i).sign : ℤ) : ℝ)) (fun i => ((-(z i).sign : ℤ) : ℝ))
      (fun i => ⟨_, rfl, by
        have := hb i; push_cast at this
        rcases lt_trichotomy (z i) 0 with h | h | h
        · rw [Int.sign_eq_neg_one_of_neg h]; rw [abs_le] at *; constructor <;> omega
        · simp [h]; omega
        · rw [Int.sign_eq_one_of_pos h]; rw [abs_le] at *; constructor <;> omega⟩)
      (fun i => ⟨_, rfl, by
        rcases lt_trichotomy (z i) 0 with h | h | h
        · rw [Int.sign_eq_neg_one_of_neg h]; simp
        · simp [h]; omega
        · rw [Int.sign_eq_one_of_pos h]; simp⟩)
    convert this using 3 <;> (funext i; simp [hz i])

/-- no real combination of histories has negative weight -/
theorem real_pos (dk : Dark W A A') {ι : Type} [Fintype ι] {D : ι → ι → ℂ} (hD : 𝒞 ι D) (v : ι → ℝ) :
    0 ≤ (B D v v).re := by
  have cont : Continuous fun u : ι → ℝ => (B D u u).re := by unfold B; fun_prop
  have lim : Tendsto (fun n : ℕ => (((n : ℝ) + 1)⁻¹ • fun i => ((⌊((n : ℝ) + 1) * v i⌋ : ℤ) : ℝ)))
      atTop (𝓝 v) := by
    rw [tendsto_pi_nhds]; intro i
    have h0 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 : Tendsto (fun n : ℕ => v i - 1 / ((n : ℝ) + 1)) atTop (𝓝 (v i)) := by
      simpa using tendsto_const_nhds.sub h0
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le h1 tendsto_const_nhds ?_ ?_ <;> intro n <;>
      have hn : (0 : ℝ) < n + 1 := by positivity
    · have := Int.lt_floor_add_one (((n : ℝ) + 1) * v i)
      simp only [Pi.smul_apply, smul_eq_mul]
      rw [inv_mul_eq_div, le_div_iff₀ hn]
      have : (v i - 1 / ((n : ℝ) + 1)) * (n + 1) = (n + 1) * v i - 1 := by field_simp
      linarith
    · have := Int.floor_le (((n : ℝ) + 1) * v i)
      simp only [Pi.smul_apply, smul_eq_mul]
      rw [inv_mul_eq_div, div_le_iff₀ hn]; linarith
  refine ge_of_tendsto' ((cont.tendsto v).comp lim) fun n => ?_
  simp only [Function.comp, B_smul, re_ofReal_mul]
  refine mul_nonneg (by positivity) (integers C hW dis dk
    (∑ i, (⌊((n : ℝ) + 1) * v i⌋).natAbs) hD _ fun i => ⟨_, rfl, ?_⟩)
  have := single_le_sum (f := fun i => (⌊((n : ℝ) + 1) * v i⌋).natAbs) (fun _ _ => Nat.zero_le _) (mem_univ i)
  rw [Int.abs_eq_natAbs]; exact_mod_cast Nat.le_succ_of_le this

/-- Cauchy-Schwarz, from two copies of D -/
theorem cauchy (dk : Dark W A A') {ι : Type} [Fintype ι] {D : ι → ι → ℂ} (hD : 𝒞 ι D) (x y : ι → ℝ) :
    normSq (B D x y) ≤ (B D x x).re * (B D y y).re := by
  have h := real_pos C hW dis dk (C.comp hD hD) (fun q => x q.1 * y q.2 - y q.1 * x q.2)
  have e : B (tens D D) (fun q => x q.1 * y q.2 - y q.1 * x q.2) (fun q => x q.1 * y q.2 - y q.1 * x q.2)
      = B D x x * B D y y - B D x y * B D y x - B D y x * B D x y + B D y y * B D x x := by
    rw [← B_tens, ← B_tens, ← B_tens, ← B_tens]
    simp only [B, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by simp; ring
  rw [e, ← B_conj (C.herm hD) x y] at h
  have i1 := B_im (C.herm hD) x
  have i2 := B_im (C.herm hD) y
  simp [Complex.mul_re, i1, i2] at h
  rw [normSq_apply]; nlinarith

/-- **Strong positivity.** If a class contains one case of destructive interference, every two members
may be put side by side and no event ever has negative weight, every member is strongly positive. -/
theorem strong (dk : Dark W A A') {ι : Type} [Fintype ι] {D : ι → ι → ℂ} (hD : 𝒞 ι D) (z : ι → ℂ) :
    0 ≤ (∑ i, ∑ j, star (z i) * D i j * z j).re := by
  have h1 := real_pos C hW dis dk hD fun i => (z i).re
  have h2 := real_pos C hW dis dk hD fun i => (z i).im
  have h3 := cauchy C hW dis dk hD (fun i => (z i).re) (fun i => (z i).im)
  have e : ∑ i, ∑ j, star (z i) * D i j * z j = B D (fun i => (z i).re) (fun i => (z i).re)
      + B D (fun i => (z i).im) (fun i => (z i).im)
      + I * (B D (fun i => (z i).re) (fun i => (z i).im) - B D (fun i => (z i).im) (fun i => (z i).re)) := by
    simp only [B, mul_sub, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    have hi : star (z i) = (z i).re - (z i).im * I := by apply Complex.ext <;> simp
    have hj : z j = (z j).re + (z j).im * I := (re_add_im _).symm
    rw [hi]; conv_lhs => rw [hj]
    linear_combination (-((z i).im : ℂ) * D i j * (z j).im) * I_sq
  have s := congrArg Complex.im (B_conj (C.herm hD) (fun i => (z i).re) (fun i => (z i).im))
  rw [normSq_apply] at h3
  rw [e]
  simp at s ⊢
  rw [← s]
  set a := (B D (fun i => (z i).re) (fun i => (z i).re)).re
  set b := (B D (fun i => (z i).im) (fun i => (z i).im)).re
  set r := (B D (fun i => (z i).re) (fun i => (z i).im)).re
  set m := (B D (fun i => (z i).re) (fun i => (z i).im)).im
  have := abs_le_of_sq_le_sq (a := 2 * m) (b := a + b)
    (by nlinarith [sq_nonneg (a - b), sq_nonneg r]) (by linarith)
  linarith [(abs_le.1 this).1, (abs_le.1 this).2]
end main
end ClosureFull
#print axioms ClosureFull.strong
