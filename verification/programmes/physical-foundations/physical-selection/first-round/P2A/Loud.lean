import Mathlib
/-! Two-slice laws x(t+2,r) = F t (neighbours at t+1)(x(t,r)), also changing in time (needed for deviations from a ticking
uniform background), on any commutative group, any alphabet (also infinite),
any finite or infinite family of neighbour vectors `e`. `h` is a height, `i₀` the unique highest neighbour vector. -/
namespace Loud
variable {G A ι : Type*} [AddCommGroup G] [Zero A] [DecidableEq ι]
variable (e : ι → G) (F : ℕ → (ι → A) → A → A) (x : ℕ → G → A)

def Orbit : Prop := ∀ t r, x (t+2) r = F t (fun i => x (t+1) (r - e i)) (x t r)

/-- `p` is a highest non-zero cell and the slice before does not reach beyond the next front. -/
def Front (h : G →+ ℤ) (i₀ : ι) (t : ℕ) (p : G) : Prop :=
  x (t+1) p ≠ 0 ∧ (∀ r, h p < h r → x (t+1) r = 0) ∧ ∀ r, h p + h (e i₀) ≤ h r → x t r = 0

variable {e F x}

/-- A lone highest cell that is loud pushes the front one neighbour step further, at every tick. -/
theorem front_step (hx : Orbit e F x) (quiet : ∀ t, F t 0 0 = 0) (h : G →+ ℤ) (i₀ : ι)
    (top : ∀ i, i ≠ i₀ → h (e i) < h (e i₀)) (pos : 0 < h (e i₀))
    (loud : ∀ t a, a ≠ 0 → F t (Pi.single i₀ a) 0 ≠ 0) {t p} (f : Front e x h i₀ t p) :
    Front e x h i₀ (t+1) (p + e i₀) := by
  obtain ⟨f1, f2, f3⟩ := f
  refine ⟨?_, ?_, ?_⟩
  · rw [hx t (p + e i₀), f3 (p + e i₀) (by simp)]
    have : (fun i => x (t+1) (p + e i₀ - e i)) = Pi.single i₀ (x (t+1) p) := by
      funext i; by_cases hi : i = i₀
      · subst hi; simp
      · rw [Pi.single_eq_of_ne hi]; apply f2; have := top i hi; simp; linarith
    rw [this]; exact loud _ _ f1
  · intro r hr
    have hr' : h p + h (e i₀) < h r := by simpa using hr
    rw [hx t r, f3 r hr'.le]
    have : (fun i => x (t+1) (r - e i)) = (0 : ι → A) := by
      funext i; apply f2
      by_cases hi : i = i₀
      · subst hi; simp; linarith
      · have := top i hi; simp; linarith
    rw [this]; exact quiet _
  · intro r hr
    have hr' : h p + h (e i₀) + h (e i₀) ≤ h r := by simpa using hr
    exact f2 r (by linarith)

theorem front_iter (hx : Orbit e F x) (quiet : ∀ t, F t 0 0 = 0) (h : G →+ ℤ) (i₀ : ι)
    (top : ∀ i, i ≠ i₀ → h (e i) < h (e i₀)) (pos : 0 < h (e i₀))
    (loud : ∀ t a, a ≠ 0 → F t (Pi.single i₀ a) 0 ≠ 0) {t p} (f : Front e x h i₀ t p) (n : ℕ) :
    Front e x h i₀ (t+n) (p + n • e i₀) := by
  induction n with
  | zero => simpa using f
  | succ n ih =>
    have := front_step hx quiet h i₀ top pos loud ih
    rwa [add_assoc p, ← succ_nsmul] at this

theorem exists_top (h : G →+ ℤ) (y : G → A) (b : ∃ B, ∀ r, y r ≠ 0 → h r ≤ B) {r₀} (hr : y r₀ ≠ 0) :
    ∃ p, y p ≠ 0 ∧ (∀ r, h p < h r → y r = 0) ∧ h r₀ ≤ h p := by
  obtain ⟨B, hB⟩ := b
  obtain ⟨m, ⟨p, hp, rfl⟩, hm⟩ := Int.exists_greatest_of_bdd (P := fun m => ∃ p, y p ≠ 0 ∧ h p = m)
    ⟨B, by rintro z ⟨p, hp, rfl⟩; exact hB p hp⟩ ⟨_, r₀, hr, rfl⟩
  refine ⟨p, hp, fun r hr' => ?_, hm _ ⟨r₀, hr, rfl⟩⟩
  by_contra hne; exact absurd (hm _ ⟨r, hne, rfl⟩) (not_le.mpr hr')

/-- **No body, resting or moving.** In a law that is loud in direction `i₀`, no non-empty history with finite
height recurs shifted by `w` after `m` ticks, if the shift is slower than the front in the direction of `h`. -/
theorem no_body (hx : Orbit e F x) (quiet : ∀ t, F t 0 0 = 0) (h : G →+ ℤ) (i₀ : ι)
    (top : ∀ i, i ≠ i₀ → h (e i) < h (e i₀)) (pos : 0 < h (e i₀))
    (loud : ∀ t a, a ≠ 0 → F t (Pi.single i₀ a) 0 ≠ 0)
    (fin : ∀ t, ∃ B, ∀ r, x t r ≠ 0 → h r ≤ B) (m : ℕ) (w : G)
    (per : ∀ t r, x (t+m) (r+w) = x t r)
    (slow : h w < m * h (e i₀)) (slow' : -(m * h (e i₀)) < h w) : ∀ t r, x t r = 0 := by
  by_contra hne; push Not at hne; obtain ⟨t₀, r₀, h0⟩ := hne
  have noF : ∀ t p, ¬ Front e x h i₀ t p := by
    intro t p f
    have g := (front_iter hx quiet h i₀ top pos loud f m).1
    have e1 := per (t+1) (p + m • e i₀ - w)
    rw [sub_add_cancel, show t+1+m = t+m+1 by ring] at e1
    rw [e1] at g
    exact g (f.2.1 _ (by simp; linarith))
  have h1 : x (t₀+m) (r₀+w) ≠ 0 := by rw [per]; exact h0
  obtain ⟨p, hp, htop, -⟩ := exists_top h _ (fin _) h1
  have down : ∀ k, k ≤ m → ∃ r, x (t₀+m-k) r ≠ 0 ∧ h p + k * h (e i₀) ≤ h r := by
    intro k; induction k with
    | zero => intro _; exact ⟨p, by simpa using hp, by simp⟩
    | succ k ih =>
      intro hk; obtain ⟨r, hr, hle⟩ := ih (by omega)
      obtain ⟨s, hs, hst, hrs⟩ := exists_top h _ (fin _) hr
      have ee : t₀+m-k = (t₀+m-(k+1))+1 := by omega
      by_contra hc; push Not at hc
      apply noF (t₀+m-(k+1)) s
      refine ⟨by rwa [ee] at hs, fun r' hr' => by have := hst r' hr'; rwa [ee] at this, fun r' hr' => ?_⟩
      by_contra hz; have := hc r' hz; push_cast at this; linarith
  obtain ⟨r, hr, hle⟩ := down m le_rfl
  rw [Nat.add_sub_cancel] at hr
  have := htop (r+w) (by rw [map_add]; linarith)
  rw [per] at this; exact hr this

/-- **Silent laws confine.** If one lone neighbour never excites a resting cell, no history crosses a face. -/
theorem confined (hx : Orbit e F x) (h : G →+ ℤ) (i₀ : ι) (side : ∀ i, i ≠ i₀ → h (e i) ≤ 0)
    (silent : ∀ t a, F t (Pi.single i₀ a) 0 = 0) (B : ℤ)
    (h0 : ∀ r, B < h r → x 0 r = 0) (h1 : ∀ r, B < h r → x 1 r = 0) :
    ∀ t r, B < h r → x t r = 0 := by
  have : ∀ t, (∀ r, B < h r → x t r = 0) ∧ ∀ r, B < h r → x (t+1) r = 0 := by
    intro t; induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, fun r hr => ?_⟩
      rw [hx t r, ih.1 r hr]
      have : (fun i => x (t+1) (r - e i)) = Pi.single i₀ (x (t+1) (r - e i₀)) := by
        funext i; by_cases hi : i = i₀
        · subst hi; simp
        · rw [Pi.single_eq_of_ne hi]; apply ih.2; have := side i hi; simp; linarith
      rw [this]; exact silent _ _
  exact fun t => (this t).1
#print axioms no_body
#print axioms confined
#print axioms front_iter
end Loud
