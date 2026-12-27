import Mathlib

/-!
# AX-CH: axis reduction, chamber identity and extremum bound

Finite statements for the axis-profile analysis of class T (#1049, unit AX-CH).

* `step_axis`: on a configuration constant in the transverse directions, the (xiii) step
  `u ↦ F (neighbours of v) - u` gives a configuration constant in the transverse directions,
  computed by the one-dimensional axis map `F (axisCfg a y b)`. No property of `F` is used.
* `wos_chamber`: a weighted order statistic with symmetric weights summing to 2 equals
  `2 y + w₀ (a + b - 2 y)` on every axial configuration with `y` weakly between `a` and `b`
  (ties included); `F25_chamber` adds the rounding residual bound `2/5` for `F_{2/5}`.
* `wos_axis_max`, `wos_axis_min`: the exact deviation `∓ (w₁ - w₀) · min` at axial extrema.
* `extremum_bound`: for any monotone, translation-covariant axis map whose chamber deviation
  is at most `C`, the deviation at every axial configuration is at most `C + 2 · min`.
  `axis_mono`, `axis_cov` derive its hypotheses from monotonicity and covariance of `F`.
* `grad_symbol`: the symbol inequality behind `‖∇U_m‖₂² ≤ 1/(κ(1-κ))` for the
  one-dimensional κ-propagator.
* `traj_cone`: finite propagation speed of the one-dimensional (xiii) dynamics, for every
  axis map.
* `U_mass`, `duhamel`, `duhamel_sup`, `duhamel_grad`: on a torus `ZMod N`, for every κ, the
  propagator has total mass `m`; an error obeying the κ-scheme with forcing `r` is the Duhamel
  sum; with `U ≥ 0` (K3, a hypothesis here) and `|r| ≤ C` it is at most `C Σ (t - s)`; its
  spatial difference is at most `C Σ_s ‖∇U_{t-s}‖₁` without any positivity.
-/

namespace AxCh

open Finset

/-- Lattice sites of the cubic lattice. -/
abbrev Site := ℤ × ℤ × ℤ

/-- The six neighbour values, slots `+e₁, +e₂, +e₃, -e₁, -e₂, -e₃`. -/
def nbrs (v : Site → ℤ) (p : Site) : Fin 6 → ℤ := fun i =>
  if i.val = 0 then v (p.1 + 1, p.2.1, p.2.2)
  else if i.val = 1 then v (p.1, p.2.1 + 1, p.2.2)
  else if i.val = 2 then v (p.1, p.2.1, p.2.2 + 1)
  else if i.val = 3 then v (p.1 - 1, p.2.1, p.2.2)
  else if i.val = 4 then v (p.1, p.2.1 - 1, p.2.2)
  else v (p.1, p.2.1, p.2.2 - 1)

/-- The (xiii) step: next slice from the previous slice `u` and the current slice `v`. -/
def step (F : (Fin 6 → ℤ) → ℤ) (u v : Site → ℤ) : Site → ℤ := fun p => F (nbrs v p) - u p

/-- Axial configuration: `+e₁` neighbour `a`, `-e₁` neighbour `b`, transverse neighbours `y`. -/
def axisCfg (a y b : ℤ) : Fin 6 → ℤ := fun i =>
  if i.val = 0 then a else if i.val = 3 then b else y

/-- K1 (first part): transverse constancy is preserved by the step, for every `F`. -/
theorem step_axis (F : (Fin 6 → ℤ) → ℤ) (U V : ℤ → ℤ) (u v : Site → ℤ)
    (hu : ∀ p, u p = U p.1) (hv : ∀ p, v p = V p.1) (p : Site) :
    step F u v p = F (axisCfg (V (p.1 + 1)) (V p.1) (V (p.1 - 1))) - U p.1 := by
  unfold step
  rw [hu]
  congr 2
  funext i
  fin_cases i <;> simp [nbrs, axisCfg, hv]

theorem step_transverse (F : (Fin 6 → ℤ) → ℤ) (U V : ℤ → ℤ) (u v : Site → ℤ)
    (hu : ∀ p, u p = U p.1) (hv : ∀ p, v p = V p.1) (p q : Site) (h : p.1 = q.1) :
    step F u v p = step F u v q := by
  rw [step_axis F U V u v hu hv p, step_axis F U V u v hu hv q, h]

/-! ### Weighted order statistics -/

/-- Ascending order statistics of six values. -/
def osort (x : Fin 6 → ℤ) : List ℤ := (List.ofFn x).mergeSort (fun a b => decide (a ≤ b))

/-- Weighted sum over a list (entries beyond its length read as 0). -/
def wsumL (w : Fin 6 → ℚ) (l : List ℤ) : ℚ := ∑ i : Fin 6, w i * ((l.getD i.val 0 : ℤ) : ℚ)

/-- Weighted order statistic `Σ_r w_r x_(r)`. -/
def wos (w : Fin 6 → ℚ) (x : Fin 6 → ℤ) : ℚ := wsumL w (osort x)

theorem osort_eq (x : Fin 6 → ℤ) (l : List ℤ) (hl : l.Pairwise (· ≤ ·))
    (hp : List.Perm (List.ofFn x) l) : osort x = l :=
  ((List.mergeSort_perm _ _).trans hp).eq_of_pairwise'
    (List.pairwise_mergeSort' (· ≤ ·) _) hl

theorem ofFn_axis (a y b : ℤ) : List.ofFn (axisCfg a y b) = [a, y, y, b, y, y] := by
  simp [List.ofFn_succ, axisCfg]

/-- Weights symmetric under `r ↦ 7 - r` and summing to 2. -/
structure Admissible (w : Fin 6 → ℚ) : Prop where
  s0 : w 5 = w 0
  s1 : w 4 = w 1
  s2 : w 3 = w 2
  sum : w 0 + w 1 + w 2 + w 3 + w 4 + w 5 = 2

theorem wsumL_six (w : Fin 6 → ℚ) (l0 l1 l2 l3 l4 l5 : ℤ) :
    wsumL w [l0, l1, l2, l3, l4, l5] =
      w 0 * l0 + w 1 * l1 + w 2 * l2 + w 3 * l3 + w 4 * l4 + w 5 * l5 := by
  simp [wsumL, Fin.sum_univ_six]

/-- K1 (second part): the chamber identity, both orientations, ties included. -/
theorem wos_chamber (w : Fin 6 → ℚ) (hw : Admissible w) (a y b : ℤ)
    (h : (a ≤ y ∧ y ≤ b) ∨ (b ≤ y ∧ y ≤ a)) :
    wos w (axisCfg a y b) = 2 * y + w 0 * (a + b - 2 * y) := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have hs : osort (axisCfg a y b) = [a, y, y, y, y, b] := by
      apply osort_eq
      · simp [List.pairwise_cons]; omega
      · rw [ofFn_axis]
        exact List.Perm.cons a (List.Perm.cons y (List.Perm.cons y
          (List.perm_append_comm (l₁ := [b]) (l₂ := [y, y]))))
    unfold wos; rw [hs, wsumL_six]
    have := hw.sum; rw [hw.s0, hw.s1, hw.s2] at this ⊢; linear_combination
      (y : ℚ) * this
  · have hs : osort (axisCfg a y b) = [b, y, y, y, y, a] := by
      apply osort_eq
      · simp [List.pairwise_cons]; omega
      · rw [ofFn_axis]
        refine (List.perm_middle (l₁ := [a, y, y]) (l₂ := [y, y]) (a := b)).trans ?_
        exact List.Perm.cons b (List.perm_append_comm (l₁ := [a]) (l₂ := [y, y, y, y]))
    unfold wos; rw [hs, wsumL_six]
    have := hw.sum; rw [hw.s0, hw.s1, hw.s2] at this ⊢; linear_combination
      (y : ℚ) * this

/-- K2 (weighted order statistics), axial maximum `a ≤ b ≤ y`: deviation `-(w₁ - w₀)(y - b)`. -/
theorem wos_axis_max (w : Fin 6 → ℚ) (hw : Admissible w) (a y b : ℤ) (h1 : a ≤ b) (h2 : b ≤ y) :
    wos w (axisCfg a y b) = 2 * y + w 0 * (a + b - 2 * y) - (w 1 - w 0) * (y - b) := by
  have hs : osort (axisCfg a y b) = [a, b, y, y, y, y] := by
    apply osort_eq
    · simp [List.pairwise_cons]; omega
    · rw [ofFn_axis]
      exact List.Perm.cons a (List.perm_middle (l₁ := [y, y]) (l₂ := [y, y]) (a := b))
  unfold wos; rw [hs, wsumL_six]
  have := hw.sum; rw [hw.s0, hw.s1, hw.s2] at this ⊢; linear_combination
    (y : ℚ) * this

/-- K2 (weighted order statistics), axial minimum `y ≤ a ≤ b`: deviation `+(w₁ - w₀)(a - y)`. -/
theorem wos_axis_min (w : Fin 6 → ℚ) (hw : Admissible w) (a y b : ℤ) (h1 : y ≤ a) (h2 : a ≤ b) :
    wos w (axisCfg a y b) = 2 * y + w 0 * (a + b - 2 * y) + (w 1 - w 0) * (a - y) := by
  have hs : osort (axisCfg a y b) = [y, y, y, y, a, b] := by
    apply osort_eq
    · simp [List.pairwise_cons]; omega
    · rw [ofFn_axis]
      refine (List.perm_middle (l₁ := [a, y, y]) (l₂ := [y, y]) (a := b)).trans ?_
      refine (List.Perm.cons b (List.perm_append_comm (l₁ := [a]) (l₂ := [y, y, y, y]))).trans ?_
      exact List.perm_append_comm (l₁ := [b]) (l₂ := [y, y, y, y, a])
  unfold wos; rw [hs, wsumL_six]
  have := hw.sum; rw [hw.s0, hw.s1, hw.s2] at this ⊢; linear_combination
    (y : ℚ) * this

/-! ### `F_{2/5}` with its rounding residual -/

/-- The weights of `F_{2/5}`: `(3,1,1,1,1,3)/5`. -/
def w25 : Fin 6 → ℚ := fun i => if i.val = 0 ∨ i.val = 5 then 3 / 5 else 1 / 5

theorem w25_admissible : Admissible w25 := by
  constructor <;> simp [w25] <;> norm_num

/-- `F_{2/5} = nint(Σ_r w_r x_(r))`; the sum lies in `(1/5)ℤ`, so there is no tie. -/
def F25 (x : Fin 6 → ℤ) : ℤ := round (wos w25 x)

theorem round_fifth (m : ℤ) : |((round ((m : ℚ) / 5) : ℤ) : ℚ) - (m : ℚ) / 5| ≤ 2 / 5 := by
  have h := abs_sub_round ((m : ℚ) / 5)
  set r := round ((m : ℚ) / 5)
  have h' : |((5 * r - m : ℤ) : ℚ)| ≤ 5 / 2 := by
    push_cast
    have : (5 * (r : ℚ) - m) = -5 * ((m : ℚ) / 5 - r) := by ring
    rw [this, abs_mul]; norm_num; linarith
  have hk : |5 * r - m| ≤ 2 := by
    have : ((|5 * r - m| : ℤ) : ℚ) ≤ 5 / 2 := by rw [Int.cast_abs]; exact h'
    have : |5 * r - m| < 3 := by exact_mod_cast (by linarith : ((|5 * r - m| : ℤ) : ℚ) < 3)
    omega
  have : |(r : ℚ) - m / 5| = |((5 * r - m : ℤ) : ℚ)| / 5 := by
    push_cast
    rw [show (r : ℚ) - m / 5 = (5 * r - m) / 5 by ring, abs_div]; norm_num
  rw [this, div_le_iff₀ (by norm_num : (0 : ℚ) < 5)]
  have : ((|5 * r - m| : ℤ) : ℚ) ≤ 2 := by exact_mod_cast hk
  rw [Int.cast_abs] at this; linarith

/-- K1 for `F_{2/5}`: chamber response `2y + (3/5)Δ₁y` with residual at most `2/5`. -/
theorem F25_chamber (a y b : ℤ) (h : (a ≤ y ∧ y ≤ b) ∨ (b ≤ y ∧ y ≤ a)) :
    |(F25 (axisCfg a y b) : ℚ) - (2 * y + 3 / 5 * (a + b - 2 * y))| ≤ 2 / 5 := by
  have hc := wos_chamber w25 w25_admissible a y b h
  have hw0 : w25 0 = 3 / 5 := by simp [w25]
  rw [hw0] at hc
  have hm : (2 * (y : ℚ) + 3 / 5 * (a + b - 2 * y)) = ((4 * y + 3 * a + 3 * b : ℤ) : ℚ) / 5 := by
    push_cast; ring
  unfold F25; rw [hc, hm]
  exact round_fifth _

/-! ### K2: extremum bound for monotone, covariant axis maps -/

/-- K2: chamber deviation at most `C` implies deviation at most `C + 2 · min` everywhere. -/
theorem extremum_bound (f : ℤ → ℤ → ℤ → ℤ) (κ C : ℚ) (hκ0 : 0 ≤ κ) (hκ2 : κ ≤ 2)
    (hmono : ∀ a y b a' y' b', a ≤ a' → y ≤ y' → b ≤ b' → f a y b ≤ f a' y' b')
    (hcov : ∀ a y b c, f (a + c) (y + c) (b + c) = f a y b + 2 * c)
    (hch : ∀ a y b, ((a ≤ y ∧ y ≤ b) ∨ (b ≤ y ∧ y ≤ a)) →
      |(f a y b : ℚ) - (2 * y + κ * (a + b - 2 * y))| ≤ C)
    (a y b : ℤ) :
    |(f a y b : ℚ) - (2 * y + κ * (a + b - 2 * y))|
      ≤ C + 2 * min (|(a : ℚ) - y|) (|(b : ℚ) - y|) := by
  have hC : 0 ≤ C := le_trans (abs_nonneg _) (hch y y y (Or.inl ⟨le_rfl, le_rfl⟩))
  by_cases hab : (a ≤ y ∧ y ≤ b) ∨ (b ≤ y ∧ y ≤ a)
  · have := hch a y b hab
    have : 0 ≤ min (|(a : ℚ) - y|) (|(b : ℚ) - y|) := le_min (abs_nonneg _) (abs_nonneg _)
    linarith
  simp only [not_or, not_and, not_le] at hab
  have mn : ∀ u v : ℚ, u ≤ v → min u v = u := fun u v h => min_eq_left h
  have mx : ∀ u v : ℚ, v ≤ u → min u v = v := fun u v h => min_eq_right h
  rcases le_or_gt y a with hya | hya <;> rcases le_or_gt y b with hyb | hyb
  · -- axial minimum: y ≤ a, y ≤ b
    have hyaQ : (y : ℚ) ≤ a := by exact_mod_cast hya
    have hybQ : (y : ℚ) ≤ b := by exact_mod_cast hyb
    have e1 : |(a : ℚ) - y| = a - y := abs_of_nonneg (by linarith)
    have e2 : |(b : ℚ) - y| = b - y := abs_of_nonneg (by linarith)
    rw [e1, e2]
    rcases le_total a b with h | h
    · -- y ≤ a ≤ b: compare with (y, y, b)
      have hQ : (a : ℚ) ≤ b := by exact_mod_cast h
      have h1 : f y y b ≤ f a y b := hmono _ _ _ _ _ _ hya le_rfl le_rfl
      have h2 : f a y b ≤ f (y + (a - y)) (y + (a - y)) (b + (a - y)) :=
        hmono _ _ _ _ _ _ (by omega) (by omega) (by omega)
      rw [hcov] at h2
      have hc := hch y y b (Or.inl ⟨le_rfl, hyb⟩)
      rw [mn _ _ (by linarith)]
      have h1' : (f y y b : ℚ) ≤ f a y b := by exact_mod_cast h1
      have h2' : (f a y b : ℚ) ≤ f y y b + 2 * (a - y) := by exact_mod_cast h2
      rw [abs_le] at hc ⊢
      constructor <;> nlinarith [hc.1, hc.2]
    · -- y ≤ b ≤ a: compare with (a, y, y)
      have hQ : (b : ℚ) ≤ a := by exact_mod_cast h
      have h1 : f a y y ≤ f a y b := hmono _ _ _ _ _ _ le_rfl le_rfl hyb
      have h2 : f a y b ≤ f (a + (b - y)) (y + (b - y)) (y + (b - y)) :=
        hmono _ _ _ _ _ _ (by omega) (by omega) (by omega)
      rw [hcov] at h2
      have hc := hch a y y (Or.inr ⟨le_rfl, hya⟩)
      rw [mx _ _ (by linarith)]
      have h1' : (f a y y : ℚ) ≤ f a y b := by exact_mod_cast h1
      have h2' : (f a y b : ℚ) ≤ f a y y + 2 * (b - y) := by exact_mod_cast h2
      rw [abs_le] at hc ⊢
      constructor <;> nlinarith [hc.1, hc.2]
  · exact absurd (hab.2 hyb.le) (not_lt.mpr hya)
  · exact absurd (hab.1 hya.le) (not_lt.mpr hyb)
  · -- axial maximum: a < y, b < y
    have hyaQ : (a : ℚ) ≤ y := by exact_mod_cast hya.le
    have hybQ : (b : ℚ) ≤ y := by exact_mod_cast hyb.le
    have e1 : |(a : ℚ) - y| = y - a := by rw [abs_of_nonpos (by linarith)]; ring
    have e2 : |(b : ℚ) - y| = y - b := by rw [abs_of_nonpos (by linarith)]; ring
    rw [e1, e2]
    rcases le_total a b with h | h
    · -- a ≤ b < y: compare with (a, y, y)
      have hQ : (a : ℚ) ≤ b := by exact_mod_cast h
      have h1 : f a y b ≤ f a y y := hmono _ _ _ _ _ _ le_rfl le_rfl hyb.le
      have h2 : f a y y ≤ f (a + (y - b)) (y + (y - b)) (b + (y - b)) :=
        hmono _ _ _ _ _ _ (by omega) (by omega) (by omega)
      rw [hcov] at h2
      have hc := hch a y y (Or.inl ⟨hya.le, le_rfl⟩)
      rw [mx _ _ (by linarith)]
      have h1' : (f a y b : ℚ) ≤ f a y y := by exact_mod_cast h1
      have h2' : (f a y y : ℚ) ≤ f a y b + 2 * (y - b) := by exact_mod_cast h2
      rw [abs_le] at hc ⊢
      constructor <;> nlinarith [hc.1, hc.2]
    · -- b ≤ a < y: compare with (y, y, b)
      have hQ : (b : ℚ) ≤ a := by exact_mod_cast h
      have h1 : f a y b ≤ f y y b := hmono _ _ _ _ _ _ hya.le le_rfl le_rfl
      have h2 : f y y b ≤ f (a + (y - a)) (y + (y - a)) (b + (y - a)) :=
        hmono _ _ _ _ _ _ (by omega) (by omega) (by omega)
      rw [hcov] at h2
      have hc := hch y y b (Or.inr ⟨hyb.le, le_rfl⟩)
      rw [mn _ _ (by linarith)]
      have h1' : (f a y b : ℚ) ≤ f y y b := by exact_mod_cast h1
      have h2' : (f y y b : ℚ) ≤ f a y b + 2 * (y - a) := by exact_mod_cast h2
      rw [abs_le] at hc ⊢
      constructor <;> nlinarith [hc.1, hc.2]

/-- The axis map of a monotone rule is monotone in each argument. -/
theorem axis_mono (F : (Fin 6 → ℤ) → ℤ) (hF : Monotone F) (a y b a' y' b' : ℤ)
    (ha : a ≤ a') (hy : y ≤ y') (hb : b ≤ b') : F (axisCfg a y b) ≤ F (axisCfg a' y' b') := by
  apply hF
  intro i
  simp only [axisCfg]
  split_ifs <;> assumption

/-- The axis map of a translation-covariant rule is covariant. -/
theorem axis_cov (F : (Fin 6 → ℤ) → ℤ)
    (hcov : ∀ (x : Fin 6 → ℤ) (c : ℤ), F (x + fun _ => c) = F x + 2 * c) (a y b c : ℤ) :
    F (axisCfg (a + c) (y + c) (b + c)) = F (axisCfg a y b) + 2 * c := by
  rw [← hcov]
  congr 1
  funext i
  simp only [axisCfg, Pi.add_apply]
  split_ifs <;> rfl

/-! ### Symbol inequality for the gradient of the κ-propagator -/

/-- With `cos ω = 1 - 2κσ`, `σ = sin²(k/2)`: `4σ · κ(1-κ) ≤ sin² ω`, so
`|e^{ik} - 1|² / sin² ω ≤ 1/(κ(1-κ))` for `0 < κ < 1`. -/
theorem grad_symbol (κ σ : ℝ) (hκ0 : 0 ≤ κ) (hσ0 : 0 ≤ σ) (hσ1 : σ ≤ 1) :
    4 * σ * (κ * (1 - κ)) ≤ 1 - (1 - 2 * κ * σ) ^ 2 := by
  have : 1 - (1 - 2 * κ * σ) ^ 2 = 4 * κ * σ * (1 - κ * σ) := by ring
  rw [this]
  have h1 : κ * σ ≤ κ := by nlinarith
  nlinarith [mul_nonneg hκ0 hσ0]

/-! ### Step 2: finite propagation speed, for every axis rule -/

/-- One-dimensional (xiii) trajectory of an axis map `g` from slices `y0`, `y1`. -/
def traj (g : ℤ → ℤ → ℤ → ℤ) (y0 y1 : ℤ → ℤ) : ℕ → ℤ → ℤ
  | 0 => y0
  | 1 => y1
  | (t + 2) => fun n => g (traj g y0 y1 (t + 1) (n + 1)) (traj g y0 y1 (t + 1) n)
      (traj g y0 y1 (t + 1) (n - 1)) - traj g y0 y1 t n

/-- Dependence cone: data agreeing on `[lo, hi]` give trajectories agreeing at time `t` and
`t + 1` on `[lo + t, hi - t]`. No property of `g` is used. -/
theorem traj_cone (g : ℤ → ℤ → ℤ → ℤ) (y0 y1 z0 z1 : ℤ → ℤ) (lo hi : ℤ)
    (h0 : ∀ n, lo ≤ n → n ≤ hi → y0 n = z0 n) (h1 : ∀ n, lo ≤ n → n ≤ hi → y1 n = z1 n) :
    ∀ t : ℕ, ∀ n, lo + t ≤ n → n ≤ hi - t →
      traj g y0 y1 t n = traj g z0 z1 t n ∧ traj g y0 y1 (t + 1) n = traj g z0 z1 (t + 1) n := by
  intro t
  induction t with
  | zero => intro n h₁ h₂; simp only [traj]; exact ⟨h0 n (by omega) (by omega), h1 n (by omega) (by omega)⟩
  | succ t ih =>
    intro n h₁ h₂
    refine ⟨(ih n (by push_cast at h₁ h₂ ⊢; omega) (by push_cast at h₁ h₂ ⊢; omega)).2, ?_⟩
    show g _ _ _ - _ = g _ _ _ - _
    push_cast at h₁ h₂
    rw [(ih (n + 1) (by omega) (by omega)).2, (ih n (by omega) (by omega)).2,
      (ih (n - 1) (by omega) (by omega)).2, (ih n (by omega) (by omega)).1]

/-! ### Step 3: Duhamel representation and bounds for the κ-scheme on a torus -/

section Torus

variable {N : ℕ} [NeZero N]

/-- The κ-propagator on `ZMod N`: `U 0 = 0`, `U 1 = δ`, `U (m+2) = L_κ U (m+1) - U m`. -/
def U (κ : ℚ) : ℕ → ZMod N → ℚ
  | 0 => fun _ => 0
  | 1 => fun j => if j = 0 then 1 else 0
  | (m + 2) => fun j => (2 - 2 * κ) * U κ (m + 1) j
      + κ * (U κ (m + 1) (j - 1) + U κ (m + 1) (j + 1)) - U κ m j

/-- The κ-stencil `L_κ v = (2 - 2κ) v + κ (shifts)`. -/
def Lk (κ : ℚ) (v : ZMod N → ℚ) (n : ZMod N) : ℚ := (2 - 2 * κ) * v n + κ * (v (n - 1) + v (n + 1))

theorem sum_shift (f : ZMod N → ℚ) (c : ZMod N) : ∑ j, f (j + c) = ∑ j, f j :=
  Fintype.sum_equiv (Equiv.addRight c) _ _ (fun _ => rfl)

/-- Total mass: `Σ_j U_m(j) = m`, for every κ. -/
theorem U_mass (κ : ℚ) : ∀ m, ∑ j, U (N := N) κ m j = m
  | 0 => by simp [U]
  | 1 => by simp [U]
  | (m + 2) => by
    have h1 : ∑ j, U (N := N) κ (m + 1) j = ((m + 1 : ℕ) : ℚ) := U_mass κ (m + 1)
    have h0 : ∑ j, U (N := N) κ m j = (m : ℚ) := U_mass κ m
    have s1 : ∑ j, U (N := N) κ (m + 1) (j - 1) = ∑ j, U (N := N) κ (m + 1) j := by
      simpa [sub_eq_add_neg] using sum_shift (U κ (m + 1)) (-1)
    have s2 : ∑ j, U (N := N) κ (m + 1) (j + 1) = ∑ j, U (N := N) κ (m + 1) j := sum_shift _ 1
    simp only [U, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, s1, s2, h1, h0]
    push_cast; ring

/-- Duhamel sum `D t n = Σ_{1 ≤ s < t} Σ_j U_{t-s}(j) r_s(n - j)`. -/
def D (κ : ℚ) (r : ℕ → ZMod N → ℚ) (t : ℕ) (n : ZMod N) : ℚ :=
  ∑ s ∈ Finset.Ico 1 t, ∑ j, U κ (t - s) j * r s (n - j)

theorem conv_shift (f g : ZMod N → ℚ) (n c : ZMod N) :
    ∑ j, f (j + c) * g (n - j) = ∑ j, f j * g (n + c - j) := by
  rw [← sum_shift (fun j => f j * g (n + c - j)) c]
  congr 1; funext j; congr 2; ring

theorem D_rec (κ : ℚ) (r : ℕ → ZMod N → ℚ) (t : ℕ) (n : ZMod N) :
    D κ r (t + 2) n = Lk κ (D κ r (t + 1)) n - D κ r t n + r (t + 1) n := by
  have hsplit : D κ r (t + 2) n = ∑ s ∈ Finset.Ico 1 (t + 1), ∑ j, U κ (t + 2 - s) j * r s (n - j)
      + r (t + 1) n := by
    unfold D
    rw [Finset.sum_Ico_succ_top (by omega)]
    congr 1
    simp [show t + 2 - (t + 1) = 1 by omega, U]
  have hterm : ∀ s ∈ Finset.Ico 1 (t + 1), ∑ j, U κ (t + 2 - s) j * r s (n - j)
      = (2 - 2 * κ) * ∑ j, U κ (t + 1 - s) j * r s (n - j)
        + κ * (∑ j, U κ (t + 1 - s) j * r s (n - 1 - j) + ∑ j, U κ (t + 1 - s) j * r s (n + 1 - j))
        - ∑ j, U κ (t - s) j * r s (n - j) := by
    intro s hs
    rw [Finset.mem_Ico] at hs
    have e2 : t + 2 - s = (t - s) + 2 := by omega
    have e1 : t + 1 - s = (t - s) + 1 := by omega
    rw [e2, e1]
    have a1 := conv_shift (U κ (t - s + 1)) (r s) n (-1)
    have a2 := conv_shift (U κ (t - s + 1)) (r s) n 1
    simp only [sub_eq_add_neg] at a1 a2 ⊢
    simp only [U, sub_eq_add_neg, add_mul, neg_mul, Finset.sum_add_distrib, Finset.sum_neg_distrib,
      mul_assoc, ← Finset.mul_sum, mul_add, a1, a2]
  have hlast : ∑ s ∈ Finset.Ico 1 (t + 1), ∑ j, U κ (t - s) j * r s (n - j) = D κ r t n := by
    unfold D
    rcases Nat.eq_zero_or_pos t with ht | ht
    · subst ht; simp
    rw [Finset.sum_Ico_succ_top (by omega)]
    simp [U]
  rw [hsplit, Finset.sum_congr rfl hterm]
  simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hlast]
  unfold Lk D
  rfl

/-- Duhamel: an error obeying the κ-scheme with forcing `r` and zero initial slices is `D`. -/
theorem duhamel (κ : ℚ) (r : ℕ → ZMod N → ℚ) (e : ℕ → ZMod N → ℚ) (he0 : e 0 = 0) (he1 : e 1 = 0)
    (hrec : ∀ t n, e (t + 2) n = Lk κ (e (t + 1)) n - e t n + r (t + 1) n) :
    ∀ t, e t = D κ r t ∧ e (t + 1) = D κ r (t + 1) := by
  intro t
  induction t with
  | zero => exact ⟨by rw [he0]; funext n; simp [D], by rw [he1]; funext n; simp [D]⟩
  | succ t ih =>
    refine ⟨ih.2, ?_⟩
    funext n
    rw [hrec, D_rec, ih.1, ih.2]

/-- Step 3, sup bound: with `U ≥ 0` (K3) and `|r| ≤ C`, `|e t n| ≤ C Σ_{1≤s<t} (t - s)`. -/
theorem duhamel_sup (κ C : ℚ) (r : ℕ → ZMod N → ℚ) (hpos : ∀ m j, 0 ≤ U (N := N) κ m j)
    (hr : ∀ s n, |r s n| ≤ C) (t : ℕ) (n : ZMod N) :
    |D κ r t n| ≤ C * ∑ s ∈ Finset.Ico 1 t, ((t - s : ℕ) : ℚ) := by
  unfold D
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun s _ => ?_)
  rw [← U_mass (N := N) κ (t - s), Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_of_nonneg (hpos _ _), mul_comm C]
  exact mul_le_mul_of_nonneg_left (hr _ _) (hpos _ _)

/-- Step 3, gradient bound (no positivity needed):
`|e t (n+1) - e t n| ≤ C Σ_{1≤s<t} Σ_j |U_{t-s}(j+1) - U_{t-s}(j)|`. -/
theorem duhamel_grad (κ C : ℚ) (r : ℕ → ZMod N → ℚ) (hr : ∀ s n, |r s n| ≤ C) (t : ℕ)
    (n : ZMod N) :
    |D κ r t (n + 1) - D κ r t n|
      ≤ C * ∑ s ∈ Finset.Ico 1 t, ∑ j, |U (N := N) κ (t - s) (j + 1) - U κ (t - s) j| := by
  unfold D
  rw [← Finset.sum_sub_distrib, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun s _ => ?_)
  have hs : ∑ j, U κ (t - s) j * r s (n + 1 - j) = ∑ j, U κ (t - s) (j + 1) * r s (n - j) :=
    (conv_shift _ _ n 1).symm
  rw [hs, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [← sub_mul, abs_mul, mul_comm C]
  exact mul_le_mul_of_nonneg_left (hr _ _) (abs_nonneg _)

end Torus

end AxCh

#print axioms AxCh.step_axis
#print axioms AxCh.step_transverse
#print axioms AxCh.wos_chamber
#print axioms AxCh.wos_axis_max
#print axioms AxCh.wos_axis_min
#print axioms AxCh.F25_chamber
#print axioms AxCh.extremum_bound
#print axioms AxCh.axis_mono
#print axioms AxCh.axis_cov
#print axioms AxCh.grad_symbol
#print axioms AxCh.traj_cone
#print axioms AxCh.U_mass
#print axioms AxCh.D_rec
#print axioms AxCh.duhamel
#print axioms AxCh.duhamel_sup
#print axioms AxCh.duhamel_grad
