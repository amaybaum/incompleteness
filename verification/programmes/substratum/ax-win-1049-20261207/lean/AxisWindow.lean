import Mathlib

/-!
# AX-WIN: projection on the lowest ring mode

Finite statements behind the projection theorem P-AX and the sharpness statement P-SHARP
(#1049, unit AX-WIN). The ring is `ZMod N`, values are real.

* `proj_lap` (W1): for an eigenvector `c` of the ring Laplacian, `⟨Δ₁ y, c⟩ = μ ⟨y, c⟩`.
* `cmode_eigen`: `c n = cos (2π n / N)` is such an eigenvector, `μ = 2 cos (2π / N) - 2`.
* `proj_recursion` (W2): a trajectory written as `2 y + κ Δ₁ y + r` has a projection obeying
  the scalar recursion `a (t+2) = (2 + κ μ) a (t+1) - a t + ⟨r (t+1), c⟩`.
* `Uc_bound`, `scalar_duhamel`, `scalar_duhamel_bound` (W3): `|U_m (x)| ≤ m` for `|x| ≤ 1`,
  and the forced scalar recursion differs from the unforced one by at most
  `Σ_{1 ≤ s < t} (t - s) |g s|`.
* `proj_lower`: the finite lower bound on `‖y t - φ t‖₂ ‖c‖₂` that W1 to W3 give.
* `nc_split`, `nc_gap` (W4): the projected residual splits into a chamber part, at most `N C`,
  and the non-chamber sum; at a non-chamber site `2 min-gap ≤ |Δ₁ y|`, so AX-CH's
  `extremum_bound` (K2) gives `|r| ≤ C + 2 min-gap ≤ C + |Δ₁ y|` there.
* `cP_pos`, `cP_zero` (W5): the mismatch constant vanishes exactly at `κ = 1/3`.
* `sharp_mode` (W6): the single-mode forcing makes the forced κ-scheme carry the target's
  projection at every time.
-/

namespace AxWin

open Finset

variable {N : ℕ} [NeZero N]

/-- Ring Laplacian. -/
def lap (y : ZMod N → ℝ) (n : ZMod N) : ℝ := y (n + 1) + y (n - 1) - 2 * y n

/-- Ring inner product. -/
def ip (u v : ZMod N → ℝ) : ℝ := ∑ n, u n * v n

theorem sum_shift (f : ZMod N → ℝ) (c : ZMod N) : ∑ j, f (j + c) = ∑ j, f j :=
  Fintype.sum_equiv (Equiv.addRight c) _ _ (fun _ => rfl)

/-! ### W1 and W2 -/

/-- W1: projection of the Laplacian on an eigenvector. -/
theorem proj_lap (y c : ZMod N → ℝ) (μ : ℝ) (hc : ∀ n, c (n + 1) + c (n - 1) = (2 + μ) * c n) :
    ip (lap y) c = μ * ip y c := by
  unfold ip lap
  have h1 : ∑ n, y (n + 1) * c n = ∑ n, y n * c (n - 1) := by
    rw [← sum_shift (fun n => y n * c (n - 1)) 1]; simp
  have h2 : ∑ n, y (n - 1) * c n = ∑ n, y n * c (n + 1) := by
    rw [← sum_shift (fun n => y n * c (n + 1)) (-1)]; simp [sub_eq_add_neg]
  have h3 : ∑ n, (y (n + 1) + y (n - 1) - 2 * y n) * c n
      = ∑ n, y (n + 1) * c n + ∑ n, y (n - 1) * c n - 2 * ∑ n, y n * c n := by
    rw [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun n _ => by ring
  rw [h3, h1, h2, mul_sum, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun n _ => by
    have := hc n
    linear_combination y n * this

/-- W2: projected recursion of a trajectory written as `2 y + κ Δ₁ y + r`. -/
theorem proj_recursion (y r : ℕ → ZMod N → ℝ) (c : ZMod N → ℝ) (κ μ : ℝ)
    (hc : ∀ n, c (n + 1) + c (n - 1) = (2 + μ) * c n)
    (hy : ∀ t n, y (t + 2) n = 2 * y (t + 1) n + κ * lap (y (t + 1)) n + r (t + 1) n - y t n)
    (t : ℕ) :
    ip (y (t + 2)) c = (2 + κ * μ) * ip (y (t + 1)) c - ip (y t) c + ip (r (t + 1)) c := by
  have hl := proj_lap (y (t + 1)) c μ hc
  have e : ip (y (t + 2)) c = 2 * ip (y (t + 1)) c + κ * ip (lap (y (t + 1))) c
      + ip (r (t + 1)) c - ip (y t) c := by
    unfold ip
    simp only [hy, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun n _ => by ring
  rw [e, hl]; ring

omit [NeZero N] in
/-- A member step `y' = f (neighbours) - y_prev` is of the form of W2 with its residual. -/
theorem member_form (f : ℝ → ℝ → ℝ → ℝ) (κ : ℝ) (y : ℕ → ZMod N → ℝ)
    (hy : ∀ t n, y (t + 2) n = f (y (t + 1) (n + 1)) (y (t + 1) n) (y (t + 1) (n - 1)) - y t n)
    (t : ℕ) (n : ZMod N) :
    y (t + 2) n = 2 * y (t + 1) n + κ * lap (y (t + 1)) n
      + (f (y (t + 1) (n + 1)) (y (t + 1) n) (y (t + 1) (n - 1))
          - 2 * y (t + 1) n - κ * lap (y (t + 1)) n) - y t n := by
  rw [hy]; ring

/-- The lowest ring mode. -/
noncomputable def cmode (N : ℕ) (n : ZMod N) : ℝ := Real.cos (2 * Real.pi * (n.val : ℝ) / N)

theorem cmode_int (m : ℤ) : cmode N (m : ZMod N) = Real.cos (2 * Real.pi * m / N) := by
  have hN : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)
  have hv : (((m : ZMod N).val : ℕ) : ℤ) = m % (N : ℤ) := ZMod.val_intCast m
  have hm : m = m % (N : ℤ) + (N : ℤ) * (m / (N : ℤ)) := (Int.emod_add_mul_ediv m N).symm
  unfold cmode
  have : 2 * Real.pi * (m : ℝ) / N
      = 2 * Real.pi * (((m : ZMod N).val : ℕ) : ℝ) / N + ((m / (N : ℤ) : ℤ) : ℝ) * (2 * Real.pi) := by
    have h1 : ((((m : ZMod N).val : ℕ) : ℤ) : ℝ) = ((m % (N : ℤ) : ℤ) : ℝ) := by rw [hv]
    push_cast at h1
    conv_lhs => rw [hm]
    push_cast
    rw [h1]; field_simp
  rw [this, Real.cos_add_int_mul_two_pi]

/-- `cos (2π n / N)` is an eigenvector of the ring Laplacian with `μ = 2 cos (2π / N) - 2`. -/
theorem cmode_eigen (n : ZMod N) :
    cmode N (n + 1) + cmode N (n - 1) = (2 + (2 * Real.cos (2 * Real.pi / N) - 2)) * cmode N n := by
  have e1 : n + 1 = (((n.val : ℤ) + 1 : ℤ) : ZMod N) := by simp
  have e2 : n - 1 = (((n.val : ℤ) - 1 : ℤ) : ZMod N) := by simp
  have e0 : cmode N n = Real.cos (2 * Real.pi * ((n.val : ℤ) : ℝ) / N) := by
    unfold cmode; push_cast; rfl
  rw [e1, e2, cmode_int, cmode_int, e0]
  set a := 2 * Real.pi * ((n.val : ℤ) : ℝ) / N
  set h := 2 * Real.pi / N
  have ha : 2 * Real.pi * (((n.val : ℤ) + 1 : ℤ) : ℝ) / N = a + h := by
    simp only [a, h]; push_cast; ring
  have hb : 2 * Real.pi * (((n.val : ℤ) - 1 : ℤ) : ℝ) / N = a - h := by
    simp only [a, h]; push_cast; ring
  rw [ha, hb, Real.cos_add, Real.cos_sub]; ring

/-! ### W3: Chebyshev bound and scalar Duhamel -/

/-- Shifted Chebyshev polynomials of the second kind: `Uc x m = U_{m-1} (x)`. -/
def Uc (x : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | (m + 2) => 2 * x * Uc x (m + 1) - Uc x m

/-- Chebyshev polynomials of the first kind. -/
def Tc (x : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => x
  | (m + 2) => 2 * x * Tc x (m + 1) - Tc x m

theorem Tc_cos (θ : ℝ) : ∀ m : ℕ, Tc (Real.cos θ) m = Real.cos (m * θ)
  | 0 => by simp [Tc]
  | 1 => by simp [Tc]
  | (m + 2) => by
    rw [Tc, Tc_cos θ (m + 1), Tc_cos θ m]
    have e1 : ((m + 2 : ℕ) : ℝ) * θ = ((m + 1 : ℕ) : ℝ) * θ + θ := by push_cast; ring
    have e2 : (m : ℝ) * θ = ((m + 1 : ℕ) : ℝ) * θ - θ := by push_cast; ring
    rw [e1, e2, Real.cos_add, Real.cos_sub]; ring

theorem Tc_bound (x : ℝ) (hx : |x| ≤ 1) (m : ℕ) : |Tc x m| ≤ 1 := by
  rw [abs_le] at hx
  rw [← Real.cos_arccos hx.1 hx.2, Tc_cos]
  exact Real.abs_cos_le_one _

theorem Uc_succ (x : ℝ) : ∀ m : ℕ, Uc x (m + 1) = x * Uc x m + Tc x m
  | 0 => by simp [Uc, Tc]
  | 1 => by simp [Uc, Tc]; ring
  | (m + 2) => by
    have h1 := Uc_succ x (m + 1)
    have h0 := Uc_succ x m
    show 2 * x * Uc x (m + 2) - Uc x (m + 1) = x * Uc x (m + 2) + (2 * x * Tc x (m + 1) - Tc x m)
    rw [show Uc x (m + 2) = 2 * x * Uc x (m + 1) - Uc x m from rfl] at h1 ⊢
    linear_combination 2 * x * h1 - h0 - x * h1 + x * h1

/-- W3, Chebyshev part: `|U_{m-1} (x)| ≤ m` for `|x| ≤ 1`. -/
theorem Uc_bound (x : ℝ) (hx : |x| ≤ 1) : ∀ m : ℕ, |Uc x m| ≤ m
  | 0 => by simp [Uc]
  | (m + 1) => by
    rw [Uc_succ]
    have ih := Uc_bound x hx m
    have hT := Tc_bound x hx m
    calc |x * Uc x m + Tc x m| ≤ |x| * |Uc x m| + |Tc x m| := by
          rw [← abs_mul]; exact abs_add_le _ _
      _ ≤ 1 * m + 1 := by gcongr
      _ = ((m + 1 : ℕ) : ℝ) := by push_cast; ring

/-- W3, Duhamel part: a forced scalar recursion with zero initial values is the Duhamel sum. -/
theorem scalar_duhamel (x : ℝ) (g d : ℕ → ℝ) (h0 : d 0 = 0) (h1 : d 1 = 0)
    (hrec : ∀ t, d (t + 2) = 2 * x * d (t + 1) - d t + g (t + 1)) :
    ∀ t, d t = ∑ s ∈ Ico 1 t, Uc x (t - s) * g s ∧
      d (t + 1) = ∑ s ∈ Ico 1 (t + 1), Uc x (t + 1 - s) * g s := by
  intro t
  induction t with
  | zero => exact ⟨by simp [h0], by simp [h1]⟩
  | succ t ih =>
    refine ⟨ih.2, ?_⟩
    rw [hrec, ih.1, ih.2, sum_Ico_succ_top (by omega : 1 ≤ t + 1)]
    have hsplit : ∑ s ∈ Ico 1 (t + 1), Uc x (t + 2 - s) * g s
        = 2 * x * ∑ s ∈ Ico 1 (t + 1), Uc x (t + 1 - s) * g s
          - ∑ s ∈ Ico 1 t, Uc x (t - s) * g s := by
      have hlast : ∑ s ∈ Ico 1 (t + 1), Uc x (t - s) * g s = ∑ s ∈ Ico 1 t, Uc x (t - s) * g s := by
        rcases Nat.eq_zero_or_pos t with ht | ht
        · subst ht; simp
        rw [sum_Ico_succ_top (by omega)]; simp [Uc]
      rw [← hlast, mul_sum, ← sum_sub_distrib]
      refine sum_congr rfl fun s hs => ?_
      rw [mem_Ico] at hs
      rw [show t + 2 - s = (t - s) + 2 by omega, show t + 1 - s = (t - s) + 1 by omega, Uc]; ring
    rw [show t + 1 + 1 = t + 2 by omega, hsplit]
    simp [Uc]

/-- W3: forced and unforced scalar recursions from the same data differ by at most
`Σ_{1 ≤ s < t} (t - s) |g s|`. -/
theorem scalar_duhamel_bound (x : ℝ) (hx : |x| ≤ 1) (g a b : ℕ → ℝ) (h0 : a 0 = b 0)
    (h1 : a 1 = b 1) (ha : ∀ t, a (t + 2) = 2 * x * a (t + 1) - a t + g (t + 1))
    (hb : ∀ t, b (t + 2) = 2 * x * b (t + 1) - b t) (t : ℕ) :
    |a t - b t| ≤ ∑ s ∈ Ico 1 t, ((t - s : ℕ) : ℝ) * |g s| := by
  have hd := (scalar_duhamel x g (fun t => a t - b t) (by simp [h0]) (by simp [h1])
    (fun t => by simp only [ha, hb]; ring) t).1
  rw [hd]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun s _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right (Uc_bound x hx _) (abs_nonneg _)

/-! ### The finite projection lower bound -/

/-- Unforced scalar recursion with unit data. -/
def S (x : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => 1
  | (t + 2) => 2 * x * S x (t + 1) - S x t

/-- Finite projection lower bound: for a trajectory `y` with residual `r` against the κ-scheme
and the `1/3`-scheme `φ`, both from the data `Y`,
`(|⟨Y, c⟩| |S_κ t - S_{1/3} t| - Σ_{s<t} (t - s) |⟨r s, c⟩|)² ≤ ‖y t - φ t‖² ‖c‖²`
whenever the base is nonnegative. -/
theorem proj_lower (y φ r : ℕ → ZMod N → ℝ) (c : ZMod N → ℝ) (κ μ : ℝ)
    (hc : ∀ n, c (n + 1) + c (n - 1) = (2 + μ) * c n) (hx : |1 + κ * μ / 2| ≤ 1)
    (hy : ∀ t n, y (t + 2) n = 2 * y (t + 1) n + κ * lap (y (t + 1)) n + r (t + 1) n - y t n)
    (hφ : ∀ t n, φ (t + 2) n = 2 * φ (t + 1) n + 1 / 3 * lap (φ (t + 1)) n - φ t n)
    (hy0 : y 0 = φ 0) (hy1 : y 1 = y 0) (hφ1 : φ 1 = φ 0) (t : ℕ)
    (hL : 0 ≤ |ip (y 0) c| * |S (1 + κ * μ / 2) t - S (1 + μ / 6) t|
      - ∑ s ∈ Ico 1 t, ((t - s : ℕ) : ℝ) * |ip (r s) c|) :
    (|ip (y 0) c| * |S (1 + κ * μ / 2) t - S (1 + μ / 6) t|
      - ∑ s ∈ Ico 1 t, ((t - s : ℕ) : ℝ) * |ip (r s) c|) ^ 2
      ≤ (∑ n, (y t n - φ t n) ^ 2) * ∑ n, c n ^ 2 := by
  set a0 := ip (y 0) c
  -- the target's projection is `a0 S_{1/3}`
  have hφS : ∀ t, ip (φ t) c = a0 * S (1 + μ / 6) t ∧ ip (φ (t + 1)) c = a0 * S (1 + μ / 6) (t + 1) := by
    intro t
    induction t with
    | zero => exact ⟨by simp [S, a0, hy0], by simp [S, a0, hy0, hφ1]⟩
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      have := proj_recursion φ (fun _ _ => 0) c (1 / 3) μ hc (fun t n => by rw [hφ]; ring) t
      simp only [ip, zero_mul, sum_const_zero, add_zero] at this
      unfold ip at ih
      rw [show t + 1 + 1 = t + 2 by omega]
      unfold ip; rw [this, ih.1, ih.2, S]; ring
  -- the member's projection against `a0 S_κ`
  have hb := scalar_duhamel_bound (1 + κ * μ / 2) hx (fun s => ip (r s) c)
    (fun t => ip (y t) c) (fun t => a0 * S (1 + κ * μ / 2) t) (by simp [S, a0])
    (by simp [S, a0, hy1]) (fun t => by rw [proj_recursion y r c κ μ hc hy t]; ring)
    (fun t => by simp only [S]; ring) t
  have hφt := (hφS t).1
  have he : ip (y t) c - ip (φ t) c
      = a0 * (S (1 + κ * μ / 2) t - S (1 + μ / 6) t) + (ip (y t) c - a0 * S (1 + κ * μ / 2) t) := by
    rw [hφt]; ring
  have hlow : |a0| * |S (1 + κ * μ / 2) t - S (1 + μ / 6) t|
      - ∑ s ∈ Ico 1 t, ((t - s : ℕ) : ℝ) * |ip (r s) c| ≤ |ip (y t) c - ip (φ t) c| := by
    rw [he, ← abs_mul]
    have := abs_add_le (a0 * (S (1 + κ * μ / 2) t - S (1 + μ / 6) t) + (ip (y t) c - a0 * S (1 + κ * μ / 2) t))
      (-(ip (y t) c - a0 * S (1 + κ * μ / 2) t))
    rw [abs_neg] at this
    have h2 : a0 * (S (1 + κ * μ / 2) t - S (1 + μ / 6) t) + (ip (y t) c - a0 * S (1 + κ * μ / 2) t)
        + -(ip (y t) c - a0 * S (1 + κ * μ / 2) t) = a0 * (S (1 + κ * μ / 2) t - S (1 + μ / 6) t) := by ring
    rw [h2] at this
    linarith
  have hcs : (ip (y t) c - ip (φ t) c) ^ 2 ≤ (∑ n, (y t n - φ t n) ^ 2) * ∑ n, c n ^ 2 := by
    have : ip (y t) c - ip (φ t) c = ∑ n, (y t n - φ t n) * c n := by
      unfold ip; rw [← sum_sub_distrib]; exact sum_congr rfl fun n _ => by ring
    rw [this]; exact sum_mul_sq_le_sq_mul_sq _ _ _
  calc _ ≤ |ip (y t) c - ip (φ t) c| ^ 2 := pow_le_pow_left₀ hL hlow 2
    _ = (ip (y t) c - ip (φ t) c) ^ 2 := sq_abs _
    _ ≤ _ := hcs

/-! ### W4: chamber / non-chamber split -/

/-- W4, first clause: the projected residual splits into a chamber part, at most `N C`, and the
non-chamber sum. -/
theorem nc_split (r c : ZMod N → ℝ) (ch : ZMod N → Prop) [DecidablePred ch] (C B : ℝ)
    (hC : 0 ≤ C) (hch : ∀ n, ch n → |r n| ≤ C) (hc : ∀ n, |c n| ≤ B) :
    |ip r c| ≤ B * (N * C + ∑ n ∈ univ.filter (fun n => ¬ ch n), |r n|) := by
  have hB : 0 ≤ B := (abs_nonneg _).trans (hc 0)
  unfold ip
  refine (abs_sum_le_sum_abs _ _).trans ?_
  have h1 : ∑ n, |r n * c n| ≤ ∑ n, B * |r n| :=
    sum_le_sum fun n _ => by rw [abs_mul, mul_comm B]; exact mul_le_mul_of_nonneg_left (hc n) (abs_nonneg _)
  refine h1.trans ?_
  rw [← mul_sum, ← sum_filter_add_sum_filter_not univ ch]
  apply mul_le_mul_of_nonneg_left _ hB
  have h2 : ∑ n ∈ univ.filter ch, |r n| ≤ ∑ n ∈ univ.filter ch, C :=
    sum_le_sum fun n hn => hch n (mem_filter.mp hn).2
  have h3 : ∑ n ∈ univ.filter ch, C ≤ N * C := by
    rw [sum_const, nsmul_eq_mul]
    have : ((univ.filter ch).card : ℝ) ≤ N := by
      have := card_filter_le (univ : Finset (ZMod N)) ch
      rw [card_univ, ZMod.card] at this; exact_mod_cast this
    exact mul_le_mul_of_nonneg_right this hC
  linarith

/-- At a site that is not weakly between its axial neighbours, `2 min-gap ≤ |Δ₁ y|`. -/
theorem nc_gap (a y b : ℝ) (h : ¬ ((a ≤ y ∧ y ≤ b) ∨ (b ≤ y ∧ y ≤ a))) :
    2 * min |a - y| |b - y| ≤ |a + b - 2 * y| := by
  push Not at h
  have hm1 := min_le_left |a - y| |b - y|
  have hm2 := min_le_right |a - y| |b - y|
  rcases lt_or_ge y a with hya | hya
  · have hyb : y < b := by
      by_contra hb; push Not at hb; exact absurd (h.2 hb) (not_lt.mpr hya.le)
    rw [abs_of_pos (by linarith : (0 : ℝ) < a - y), abs_of_pos (by linarith : (0 : ℝ) < b - y)] at *
    rw [abs_of_pos (by linarith : (0 : ℝ) < a + b - 2 * y)]; linarith
  · have hyb : b < y := h.1 hya
    have hya' : a < y := h.2 hyb.le
    rw [abs_of_neg (by linarith : a - y < 0), abs_of_neg (by linarith : b - y < 0)] at *
    rw [abs_of_neg (by linarith : a + b - 2 * y < 0)]; linarith

/-! ### W5: the mismatch constant -/

/-- `c_P (κ) = 2^{-1/2} sup_{0 ≤ u ≤ √3} |cos (√κ u) - cos (u / √3)|`. -/
noncomputable def cP (κ : ℝ) : ℝ :=
  sSup ((fun u => |Real.cos (Real.sqrt κ * u) - Real.cos (u / Real.sqrt 3)|) ''
    Set.Icc 0 (Real.sqrt 3)) / Real.sqrt 2

/-- W5: `κ = 1/3` gives `c_P = 0`. -/
theorem cP_zero : cP (1 / 3) = 0 := by
  unfold cP
  have hs : Real.sqrt (1 / 3) = 1 / Real.sqrt 3 := by
    rw [Real.sqrt_div (by norm_num : (0 : ℝ) ≤ 1), Real.sqrt_one]
  have hf : (fun u => |Real.cos (Real.sqrt (1 / 3) * u) - Real.cos (u / Real.sqrt 3)|)
      = fun _ => (0 : ℝ) := by
    funext u; rw [hs, show 1 / Real.sqrt 3 * u = u / Real.sqrt 3 by ring]; simp
  rw [hf, Set.Nonempty.image_const (Set.nonempty_Icc.mpr (Real.sqrt_nonneg 3)), csSup_singleton]; simp

/-- W5: for `0 ≤ κ ≤ 1`, `κ ≠ 1/3` gives `c_P > 0`. -/
theorem cP_pos (κ : ℝ) (h0 : 0 ≤ κ) (h1 : κ ≤ 1) (h : κ ≠ 1 / 3) : 0 < cP κ := by
  unfold cP
  apply div_pos _ (Real.sqrt_pos.mpr (by norm_num))
  set F := fun u => |Real.cos (Real.sqrt κ * u) - Real.cos (u / Real.sqrt 3)|
  have h3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hbdd : BddAbove (F '' Set.Icc 0 (Real.sqrt 3)) := by
    refine ⟨2, ?_⟩
    rintro _ ⟨u, -, rfl⟩
    simp only [F]
    refine (abs_sub _ _).trans ?_
    linarith [Real.abs_cos_le_one (Real.sqrt κ * u), Real.abs_cos_le_one (u / Real.sqrt 3)]
  have hmem : F (Real.sqrt 3) ∈ F '' Set.Icc 0 (Real.sqrt 3) := ⟨_, ⟨h3.le, le_rfl⟩, rfl⟩
  refine lt_of_lt_of_le ?_ (le_csSup hbdd hmem)
  simp only [F]
  rw [div_self h3.ne', abs_pos, sub_ne_zero]
  intro he
  have hsq3 : Real.sqrt 3 ≤ Real.pi := by
    have : Real.sqrt 3 < 2 := by
      rw [show (2 : ℝ) = Real.sqrt 4 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    linarith [Real.pi_gt_three]
  have hk : Real.sqrt κ ≤ 1 := by rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt h1
  have hA : Real.sqrt κ * Real.sqrt 3 ∈ Set.Icc 0 Real.pi :=
    ⟨mul_nonneg (Real.sqrt_nonneg _) h3.le, by nlinarith [Real.sqrt_nonneg κ]⟩
  have hB : (1 : ℝ) ∈ Set.Icc 0 Real.pi := ⟨by norm_num, by linarith [Real.pi_gt_three]⟩
  have := Real.injOn_cos hA hB he
  apply h
  have hsq : (Real.sqrt κ * Real.sqrt 3) ^ 2 = 3 * κ := by
    rw [mul_pow, Real.sq_sqrt h0, Real.sq_sqrt (by norm_num)]; ring
  rw [this] at hsq; linarith

/-- W5, both directions together on `0 ≤ κ ≤ 1`. -/
theorem cP_eq_zero_iff (κ : ℝ) (h0 : 0 ≤ κ) (h1 : κ ≤ 1) : cP κ = 0 ↔ κ = 1 / 3 := by
  constructor
  · intro hz; by_contra hne; exact (cP_pos κ h0 h1 hne).ne' hz
  · rintro rfl; exact cP_zero

/-! ### W6: the single-mode forcing -/

theorem ip_smul (K : ℝ) (c : ZMod N → ℝ) : ip (fun n => K * c n) c = K * ip c c := by
  unfold ip; rw [mul_sum]; exact sum_congr rfl fun i _ => by ring

/-- W6: the κ-scheme forced by `(1/3 - κ) μ ⟨φ, c⟩ c / ⟨c, c⟩` carries the projection of the
`1/3`-scheme `φ` at every time. -/
theorem sharp_mode (z φ : ℕ → ZMod N → ℝ) (c : ZMod N → ℝ) (κ μ : ℝ)
    (hc : ∀ n, c (n + 1) + c (n - 1) = (2 + μ) * c n) (hcc : ip c c ≠ 0)
    (hφ : ∀ t n, φ (t + 2) n = 2 * φ (t + 1) n + 1 / 3 * lap (φ (t + 1)) n - φ t n)
    (hz : ∀ t n, z (t + 2) n = 2 * z (t + 1) n + κ * lap (z (t + 1)) n
      + (1 / 3 - κ) * μ * ip (φ (t + 1)) c / ip c c * c n - z t n)
    (h0 : ip (z 0) c = ip (φ 0) c) (h1 : ip (z 1) c = ip (φ 1) c) :
    ∀ t, ip (z t) c = ip (φ t) c := by
  have key : ∀ t, ip (z t) c = ip (φ t) c ∧ ip (z (t + 1)) c = ip (φ (t + 1)) c := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      have hzr := proj_recursion z (fun s n => (1 / 3 - κ) * μ * ip (φ s) c / ip c c * c n) c κ μ hc
        (fun t n => by rw [hz]) t
      have hφr := proj_recursion φ (fun _ _ => 0) c (1 / 3) μ hc (fun t n => by rw [hφ]; ring) t
      have hr : ip (fun n => (1 / 3 - κ) * μ * ip (φ (t + 1)) c / ip c c * c n) c
          = (1 / 3 - κ) * μ * ip (φ (t + 1)) c := by
        rw [ip_smul]; field_simp
      have h0' : ip (fun _ => (0 : ℝ)) c = 0 := by simp [ip]
      rw [show t + 1 + 1 = t + 2 by omega, hzr, hφr, hr, h0', ih.1, ih.2]; ring
  exact fun t => (key t).1

end AxWin

#print axioms AxWin.sum_shift
#print axioms AxWin.proj_lap
#print axioms AxWin.proj_recursion
#print axioms AxWin.member_form
#print axioms AxWin.cmode_int
#print axioms AxWin.cmode_eigen
#print axioms AxWin.Tc_cos
#print axioms AxWin.Tc_bound
#print axioms AxWin.Uc_succ
#print axioms AxWin.Uc_bound
#print axioms AxWin.scalar_duhamel
#print axioms AxWin.scalar_duhamel_bound
#print axioms AxWin.proj_lower
#print axioms AxWin.nc_split
#print axioms AxWin.nc_gap
#print axioms AxWin.cP_zero
#print axioms AxWin.cP_pos
#print axioms AxWin.cP_eq_zero_iff
#print axioms AxWin.ip_smul
#print axioms AxWin.sharp_mode
