import L7Half
/-! The theorem: premises T, E, R and G (one joint question) give a self-dual and homogeneous cone. -/
open Set Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace L7
noncomputable section
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
variable {C : Set V} {u : V →ₗ[ℝ] ℝ}

/-- Premises E, R and G for the pure state `a`: a question `e` with 0 ≤ e ≤ u whose whole certain "yes" level is the
line of `a`, without corner, and such that "is the first yes and the second no?" on two alike carriers can be read
gently (`N` is the branch "no"). T is built in: `Test` means every functional that is never negative on C. -/
structure Question (C : Set V) (u : V →ₗ[ℝ] ℝ) (a : V) (e : V →ₗ[ℝ] ℝ)
    (N : V →ₗ[ℝ] V →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] V) : Prop where
  ea : e a = 1
  te : Test C e
  te' : Test C (u - e)
  whole : ∀ x ∈ C, (u - e) x = 0 → ∃ t : ℝ, x = t • a
  round : Round C e (u - e)
  gentle : Gentle C C e (u - e) (u - e) e N

variable {a : V} {e : V →ₗ[ℝ] ℝ} {N : V →ₗ[ℝ] V →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] V}

lemma Question.round' (h : Carrier C u) (q : Question C u a e N) (g : V →ₗ[ℝ] ℝ) (hg : Test C g) (ga : g a = 0)
    (g0 : ∀ x ∈ C, e x = 0 → g x = 0) : g = 0 :=
  h.test_zero (q.round g hg (fun x hx => by obtain ⟨t, rfl⟩ := q.whole x hx.1 hx.2; simp [ga]) fun x hx => g0 x hx.1 hx.2)

/-- no middle part: the cone is the line of a beside the "no" level -/
lemma filt_flat (h : Carrier C u) (ha : a ∈ C) (ua : u a = 1) (q : Question C u a e N)
    (hL : ∀ v, v ∈ Lev C e (u - e)) : Filt C u a e 0 := by
  have rest : ∀ x ∈ C, x - e x • a ∈ C := by
    intro x hx
    by_cases hy : ∃ y ∈ Sure C e, y ≠ 0
    · obtain ⟨y, hy, y0⟩ := hy
      have uy := h.pos y hy.1 y0
      let T : V →ₗ[ℝ] V := (N.flip y).flip u - u y • ((1 : Module.End ℝ V) - P a e)
      have T0 : T x = 0 := by
        refine kill_Lev (C := C) (e := e) (e' := u - e) (fun x hx => ?_) (fun x hx => ?_) x (hL x)
        · have := q.gentle.yes x hx y hy u
          obtain ⟨t, rfl⟩ := q.whole x hx.1 hx.2
          simp only [T, LinearMap.sub_apply, LinearMap.flip_apply, LinearMap.smul_apply, this]
          simp [q.ea]
        · have := q.gentle.leftNo x hx y u
          simp only [T, LinearMap.sub_apply, LinearMap.flip_apply, LinearMap.smul_apply, this]
          simp [hx.2]
      have e1 : N x y u = u y • (x - e x • a) := by
        simpa [T, sub_eq_zero] using T0
      have := h.smul (u y)⁻¹ (by positivity) _ (q.gentle.possible x hx y hy.1 u h.testu)
      rwa [e1, smul_smul, inv_mul_cancel₀ uy.ne', one_smul] at this
    · push Not at hy
      have T0 : ((1 : Module.End ℝ V) - P a e) x = 0 := by
        refine kill_Lev (C := C) (e := e) (e' := u - e) (fun x hx => ?_) (fun x hx => ?_) x (hL x)
        · obtain ⟨t, rfl⟩ := q.whole x hx.1 hx.2
          simp [q.ea]
        · rw [hy x hx, map_zero]
      have : x - e x • a = 0 := by simpa using T0
      rw [this]; exact h.zero
  refine ⟨ha, ua, q.ea, q.te, q.te', q.round' h, by simp, by simp, by simp, by simp, fun s hs x hx => ?_⟩
  rw [A_apply]
  simpa using h.add _ (h.smul (s ^ 2 * e x) (mul_nonneg (by positivity) (q.te x hx)) a ha) _ (rest x hx)

/-- from the tangent generator with factors (1, 1/2, 0) to the flow -/
lemma filt_half (h : Carrier C u) (ha : a ∈ C) (ua : u a = 1) (q : Question C u a e N) {S : V →ₗ[ℝ] V}
    (hS : S ∈ Tan C) (S1 : ∀ x ∈ Sure C (u - e), S x = x) (S0 : ∀ x ∈ Sure C e, S x = 0)
    (Sh : ∀ x, S x - (1/2 : ℝ) • x ∈ Lev C e (u - e)) : ∃ Z, Filt C u a e Z := by
  let Z : V →ₗ[ℝ] V := (4 : ℝ) • (S - S ∘ₗ S)
  have hZ : ∀ x, Z x = (4 : ℝ) • (S x - S (S x)) := fun x => rfl
  have Sa : S a = a := S1 a ⟨ha, by simp [ua, q.ea]⟩
  have Za : Z a = 0 := by simp [hZ, Sa]
  have Z0 : ∀ y ∈ C, e y = 0 → Z y = 0 := fun y hy h0 => by simp [hZ, S0 y ⟨hy, h0⟩]
  -- the parts of x : x = 2 r a + Z x - 2 w
  have dec : ∀ x, ∃ (r : ℝ) (w : V), S w = 0 ∧ e w = 0 ∧ S x = (1/2 : ℝ) • x + (r • a + w) := by
    intro x
    obtain ⟨p, hp, w, hw, hpw⟩ := Submodule.mem_sup.1 (Sh x)
    have pa : ∃ r : ℝ, p = r • a := by
      have : Submodule.span ℝ (Sure C (u - e)) ≤ Submodule.span ℝ {a} := Submodule.span_le.2 fun y hy => by
        obtain ⟨t, rfl⟩ := q.whole y hy.1 hy.2
        exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self a)
      obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.1 (this hp)
      exact ⟨r, hr.symm⟩
    obtain ⟨r, rfl⟩ := pa
    have w1 : Submodule.span ℝ (Sure C e) ≤ LinearMap.ker S := Submodule.span_le.2 fun y hy => S0 y hy
    have w2 : Submodule.span ℝ (Sure C e) ≤ LinearMap.ker e := Submodule.span_le.2 fun y hy => hy.2
    exact ⟨r, w, w1 hw, w2 hw, by rw [hpw]; abel⟩
  have Zx : ∀ (x : V) (r : ℝ) (w : V), S w = 0 → S x = (1/2 : ℝ) • x + (r • a + w) →
      Z x = x - (2 * r) • a + (2 : ℝ) • w ∧ S (Z x) = (1/2 : ℝ) • Z x := by
    intro x r w hw hx
    have e1 : Z x = x - (2 * r) • a + (2 : ℝ) • w := by
      rw [hZ, hx, map_add, map_add, map_smul, map_smul, hw, Sa, hx]; module
    refine ⟨e1, ?_⟩
    rw [e1, map_add, map_sub, map_smul, map_smul, hw, Sa, hx]; module
  have flow : ∀ x ∈ C, ∀ (r : ℝ) (w : V), S w = 0 → S x = (1/2 : ℝ) • x + (r • a + w) → ∀ s : ℝ, 0 < s →
      (s ^ 2 * (2 * r)) • a + s • Z x - (2 : ℝ) • w ∈ C := by
    intro x hx r w hw hSx s hs
    obtain ⟨z1, z2⟩ := Zx x r w hw hSx
    let y : ℝ → V := fun t => (Real.exp t * (2 * r)) • a + Real.exp (t / 2) • Z x - (2 : ℝ) • w
    have dy : ∀ t, HasDerivAt y (S (y t)) t := by
      intro t
      have a1 := ((Real.hasDerivAt_exp t).mul_const (2 * r)).smul_const a
      have a2 := (((hasDerivAt_id t).div_const 2).exp).smul_const (Z x)
      have := (a1.add a2).sub_const ((2 : ℝ) • w)
      have Sy : S (y t) = (Real.exp t * (2 * r)) • a + (Real.exp (id t / 2) * (1 / 2)) • Z x := by
        simp only [y, map_add, map_sub, map_smul, hw, Sa, z2, id]
        module
      rw [Sy]; exact this
    have y0 : y 0 = x := by simp only [y, z1, Real.exp_zero, zero_div]; module
    have all : ∀ t, y t ∈ C := by
      intro t
      rcases le_total 0 t with ht | ht
      · exact h.stay hS dy (by rwa [y0]) t ht
      · have := h.stay (X := -S) (y := fun t => y (-t)) ((Tan C).neg_mem hS)
          (fun t => by simpa [Function.comp_def] using (dy (-t)).scomp t (hasDerivAt_neg t)) (by simpa [y0] using hx)
          (-t) (by linarith)
        simpa using this
    have := all (2 * Real.log s)
    simp only [y] at this
    rwa [mul_div_cancel_left₀ _ (two_ne_zero), Real.exp_log hs, two_mul (Real.log s), Real.exp_add, Real.exp_log hs, ← sq] at this
  have eZ : ∀ x, e (Z x) = 0 := by
    have : e ∘ₗ Z = 0 := by
      refine q.round' h _ (fun x hx => ?_) (by simp [Za]) (fun y hy h0 => by simp [Z0 y hy h0])
      obtain ⟨r, w, w1, w2, hSx⟩ := dec x
      refine lim_small (p := 2 * r) fun s hs => ?_
      have := q.te _ (flow x hx r w w1 hSx s hs)
      simpa [q.ea, w2] using this
    exact fun x => LinearMap.congr_fun this x
  have parts : ∀ (x : V) (r : ℝ) (w : V), S w = 0 → e w = 0 → S x = (1/2 : ℝ) • x + (r • a + w) → e x = 2 * r := by
    intro x r w hw ew hSx
    have := congrArg e (Zx x r w hw hSx).1
    rw [eZ] at this
    simp [q.ea, ew] at this; linarith
  refine ⟨Z, ha, ua, q.ea, q.te, q.te', q.round' h, Za, fun x => ?_, eZ, Z0, fun s hs x hx => ?_⟩
  · obtain ⟨r, w, w1, w2, hSx⟩ := dec x
    obtain ⟨_, z2⟩ := Zx x r w w1 hSx
    rw [hZ (Z x), z2, map_smul, z2]; module
  · obtain ⟨r, w, w1, w2, hSx⟩ := dec x
    have f1 := flow x hx r w w1 hSx s hs
    obtain ⟨z1, _⟩ := Zx x r w w1 hSx
    rw [A_apply, parts x r w w1 w2 hSx]
    convert f1 using 1
    rw [z1]; module

/-- E, R and G at the pure state `a` give the flow `S_e = (1, 1/2, 0)` -/
theorem Question.filt (h : Carrier C u) (ha : a ∈ C) (ua : u a = 1) (q : Question C u a e N) : ∃ Z, Filt C u a e Z := by
  obtain ⟨n, z, x, Y⟩ := exists_sys C e (u - e)
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact ⟨0, filt_flat h ha ua q fun v => by simpa using Y.span v⟩
  · obtain ⟨S, s1, s2, s3, s4⟩ := half h q.te q.te' q.round q.gentle hn Y
    exact filt_half h ha ua q s1 s2 s3 s4

/-- **Theorem** (T, E, R, G with the one joint question "first yes, second no"): C is self-dual for a positive
definite symmetric form, and homogeneous. -/
theorem one_joint_question (h : Carrier C u)
    (H : ∀ a ∈ (Base C u).extremePoints ℝ, ∃ e N, Question C u a e N) : SelfDual C ∧ Homogeneous C :=
  selfdual_homogeneous h fun a ha => by
    obtain ⟨e, N, q⟩ := H a ha
    obtain ⟨Z, F⟩ := q.filt h ha.1.1 ha.1.2
    exact ⟨e, Z, F⟩

#print axioms one_joint_question
end
end L7
