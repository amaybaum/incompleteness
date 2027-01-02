import Mathlib
/-!
Two carriers with cones C (first) and D (second). e, e' = 1 - e are the two answers of a question on the first,
d, d' on the second. `N x y f` is what is left on the first carrier in the runs "not both yes" when the starts were
x, y and the second is then tested with f (not normalised). Only separate starts and separate tests occur. -/
open Set

section flow
variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

/-- a possible test: never a negative chance -/
def Test (C : Set V) (f : V →ₗ[ℝ] ℝ) : Prop := ∀ x ∈ C, 0 ≤ f x

/-- states certain for a question: the other answer `g` has chance 0 -/
def Sure (C : Set V) (g : V →ₗ[ℝ] ℝ) : Set V := {x | x ∈ C ∧ g x = 0}

/-- no corner: a possible test that is surely "no" at both certain levels is always "no" -/
def Round (C : Set V) (e e' : V →ₗ[ℝ] ℝ) : Prop :=
  ∀ g, Test C g → (∀ x ∈ Sure C e', g x = 0) → (∀ x ∈ Sure C e, g x = 0) → ∀ x ∈ C, g x = 0

structure Gentle (C : Set V) (D : Set W) (e e' : V →ₗ[ℝ] ℝ) (d d' : W →ₗ[ℝ] ℝ)
    (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) : Prop where
  possible : ∀ x ∈ C, ∀ y ∈ D, ∀ f, Test D f → N x y f ∈ C
  /-- first surely "no": left alone -/
  leftNo : ∀ x ∈ Sure C e, ∀ y f, N x y f = f y • x
  /-- second surely "no": left alone -/
  rightNo : ∀ y ∈ Sure D d, ∀ x f, N x y f = f y • x
  /-- both surely "yes": this branch does not occur -/
  yes : ∀ x ∈ Sure C e', ∀ y ∈ Sure D d', ∀ f, N x y f = 0

variable {C : Set V} {D : Set W} {e e' : V →ₗ[ℝ] ℝ} {d d' : W →ₗ[ℝ] ℝ}
  {N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V}

/-- first surely "yes": what is left is surely "yes" -/
lemma left_yes (he' : Test C e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ Sure C e') {y : W} (hy : y ∈ D) {f} (hf : Test D f) : N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx.1 y hy f hf, ?_⟩
  let g : W →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip (N x)) f)
  have := rD g (fun y hy => he' _ (G.possible x hx.1 y hy f hf))
    (fun y hy => by simp [g, G.yes x hx y hy f]) (fun y hy => by simp [g, G.rightNo y hy, hx.2]) y hy
  simpa [g] using this

/-- second surely "yes": what is left on the first is surely "no" -/
theorem right_yes (he : Test C e) (rC : Round C e e') (G : Gentle C D e e' d d' N)
    {y : W} (hy : y ∈ Sure D d') {x : V} (hx : x ∈ C) {f} (hf : Test D f) : N x y f ∈ Sure C e := by
  refine ⟨G.possible x hx y hy.1 f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he _ (G.possible x hx y hy.1 f hf))
    (fun x hx => by simp [g, G.yes x hx y hy f]) (fun x hx => by simp [g, G.leftNo x hx, hx.2]) x hx
  simpa [g] using this

/-- **the tangent step**: if the test f excludes the start y, what is left on the first is surely "yes" -/
theorem tangent (he' : Test C e') (rC : Round C e e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ C) {y : W} (hy : y ∈ D) {f} (hf : Test D f) (h0 : f y = 0) :
    N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx y hy f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he' _ (G.possible x hx y hy f hf))
    (fun x hx => by simpa [g] using (left_yes he' rD G hx hy hf).2)
    (fun x hx => by simp [g, G.leftNo x hx, h0]) x hx
  simpa [g] using this

/-- **the flow** on the second carrier. z = any average of the first that vanishes at both certain levels, x any
start with z x = 1. Then L y := (f ↦ z (N x y f)) kills the "yes" level, keeps the "no" level, and is tangent to
the cone at every boundary point, in both directions. -/
theorem flow (he : Test C e) (he' : Test C e') (rC : Round C e e') (rD : Round D d d')
    (G : Gentle C D e e' d d' N) (z : V →ₗ[ℝ] ℝ) (z1 : ∀ x ∈ Sure C e', z x = 0)
    (z0 : ∀ x ∈ Sure C e, z x = 0) {x : V} (hx : x ∈ C) (zx : z x = 1) :
    (∀ y ∈ Sure D d', ∀ f, Test D f → z (N x y f) = 0) ∧
    (∀ y ∈ Sure D d, ∀ f, z (N x y f) = f y) ∧
    (∀ y ∈ D, ∀ f, Test D f → f y = 0 → z (N x y f) = 0) :=
  ⟨fun _ hy _ hf => z0 _ (right_yes he rC G hy hx hf),
   fun y hy f => by simp [G.rightNo y hy, zx],
   fun _ hy _ hf h0 => z1 _ (tangent he' rC rD G hx hy hf h0)⟩

/-- the two certain levels have no common direction (kills box and stadium) -/
theorem no_overlap (G : Gentle C D e e' d d' N) {y : W} (hy : y ∈ Sure D d') {f : W →ₗ[ℝ] ℝ} (hf : f y ≠ 0)
    {v : V} (h1 : v ∈ Submodule.span ℝ (Sure C e')) (h0 : v ∈ Submodule.span ℝ (Sure C e)) : v = 0 := by
  let A : V →ₗ[ℝ] V := (LinearMap.flip ((LinearMap.flip N) y)) f
  have a1 : A v = 0 := by
    have : Submodule.span ℝ (Sure C e') ≤ LinearMap.ker A :=
      Submodule.span_le.2 fun x hx => by simp [A, G.yes x hx y hy f]
    exact this h1
  have a0 : (A - f y • (LinearMap.id : V →ₗ[ℝ] V)) v = 0 := by
    have : Submodule.span ℝ (Sure C e) ≤ LinearMap.ker (A - f y • (LinearMap.id : V →ₗ[ℝ] V)) :=
      Submodule.span_le.2 fun x hx => by simp [A, G.leftNo x hx]
    exact this h0
  have : f y • v = 0 := by simpa [a1] using a0
  exact (smul_eq_zero.1 this).resolve_left hf
end flow

/-- "not both yes" with the factor 1/2 has no negative chance on separate starts and tests. G, F = overlaps of the
yes part (1), the no part (0) and the mixed part (g, h) of start and test. Holds in every Jordan cell, the
octonionic one included, because there g² ≤ 4 G0 G1. -/
theorem every_jordan_cell {G0 G1 g F0 F1 h : ℝ} (a : 0 ≤ G0) (b : 0 ≤ G1) (c : 0 ≤ F0) (d : 0 ≤ F1)
    (hg : g ^ 2 ≤ 4 * G0 * G1) (hh : h ^ 2 ≤ 4 * F0 * F1) :
    0 ≤ G0 * (F0 + h + F1) + g * (F0 + h / 2) + G1 * F0 := by
  rcases a.eq_or_lt with rfl | a
  · have : g = 0 := by nlinarith [sq_nonneg g]
    subst this; nlinarith [mul_nonneg b c]
  rcases c.eq_or_lt with rfl | c
  · have : h = 0 := by nlinarith [sq_nonneg h]
    subst this; nlinarith [mul_nonneg a.le d]
  have k : 0 ≤ (G0 * F0) * (G0 * (F0 + h + F1) + g * (F0 + h / 2) + G1 * F0) := by
    have e : (G0 * F0) * (G0 * (F0 + h + F1) + g * (F0 + h / 2) + G1 * F0)
      = (G0 * F0 + g * F0 / 2 + h * G0 / 2) ^ 2 + F0 ^ 2 * (4 * G0 * G1 - g ^ 2) / 4
        + G0 ^ 2 * (4 * F0 * F1 - h ^ 2) / 4 := by ring
    rw [e]; have := mul_nonneg (sq_nonneg F0) (sub_nonneg.2 hg)
    have := mul_nonneg (sq_nonneg G0) (sub_nonneg.2 hh); positivity
  exact nonneg_of_mul_nonneg_right k (mul_pos a c)

/-- last step of S ≤ 2√2: r = chances of the eigenvalues c of the product A0∘A1 -/
theorem last_step {ι : Type*} (s : Finset ι) (r c : ι → ℝ) (hr : ∀ i ∈ s, 0 ≤ r i) (h1 : ∑ i ∈ s, r i = 1)
    (hc : ∀ i ∈ s, |c i| ≤ 1) :
    ∑ i ∈ s, r i * (√(2 + 2 * c i) + √(2 - 2 * c i)) ≤ 2 * √2 := by
  have k : ∀ i ∈ s, √(2 + 2 * c i) + √(2 - 2 * c i) ≤ 2 * √2 := by
    intro i hi
    obtain ⟨l, u⟩ := abs_le.1 (hc i hi)
    have p := Real.sq_sqrt (show (0:ℝ) ≤ 2 + 2 * c i by linarith)
    have q := Real.sq_sqrt (show (0:ℝ) ≤ 2 - 2 * c i by linarith)
    have t := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
    apply abs_le_of_sq_le_sq' _ (by positivity) |>.2
    nlinarith [sq_nonneg (√(2 + 2 * c i) - √(2 - 2 * c i))]
  calc _ ≤ ∑ i ∈ s, r i * (2 * √2) := Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (k i hi) (hr i hi)
    _ = 2 * √2 := by rw [← Finset.sum_mul, h1, one_mul]

#print axioms flow
#print axioms no_overlap
#print axioms every_jordan_cell
#print axioms last_step
