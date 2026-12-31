import L7Dual
/-! Steps 1, 2 and 3: from the one joint question "first yes, second no", read gently, to the flow (1, 1/2, 0). -/
open Set Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace L7
noncomputable section

section gentle
variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W] [FiniteDimensional ℝ W]

/-- states certain for a question: the other answer `g` has chance 0 -/
def Sure (C : Set V) (g : V →ₗ[ℝ] ℝ) : Set V := {x | x ∈ C ∧ g x = 0}

/-- no corner (premise R): a test that vanishes on both certain levels is zero -/
def Round (C : Set V) (e e' : V →ₗ[ℝ] ℝ) : Prop :=
  ∀ g, Test C g → (∀ x ∈ Sure C e', g x = 0) → (∀ x ∈ Sure C e, g x = 0) → ∀ x ∈ C, g x = 0

/-- premise G for the branch "not (e and d)": `N x y f` is what is left on the first carrier if the second is
then tested with f. `Sure C e'`, `Sure D d'` are the levels of certain "yes". -/
structure Gentle (C : Set V) (D : Set W) (e e' : V →ₗ[ℝ] ℝ) (d d' : W →ₗ[ℝ] ℝ)
    (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) : Prop where
  possible : ∀ x ∈ C, ∀ y ∈ D, ∀ f, Test D f → N x y f ∈ C
  leftNo : ∀ x ∈ Sure C e, ∀ y f, N x y f = f y • x
  rightNo : ∀ y ∈ Sure D d, ∀ x f, N x y f = f y • x
  yes : ∀ x ∈ Sure C e', ∀ y ∈ Sure D d', ∀ f, N x y f = 0

variable {C : Set V} {D : Set W} {u : V →ₗ[ℝ] ℝ} {v : W →ₗ[ℝ] ℝ} {e e' : V →ₗ[ℝ] ℝ} {d d' : W →ₗ[ℝ] ℝ}
  {N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V}

lemma Round.symm (r : Round C e e') : Round C e' e := fun g h a b => r g h b a

lemma left_yes (he' : Test C e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ Sure C e') {y : W} (hy : y ∈ D) {f} (hf : Test D f) : N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx.1 y hy f hf, ?_⟩
  let g : W →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip (N x)) f)
  have := rD g (fun y hy => he' _ (G.possible x hx.1 y hy f hf))
    (fun y hy => by simp [g, G.yes x hx y hy f]) (fun y hy => by simp [g, G.rightNo y hy, hx.2]) y hy
  simpa [g] using this

lemma right_yes (he : Test C e) (rC : Round C e e') (G : Gentle C D e e' d d' N)
    {y : W} (hy : y ∈ Sure D d') {x : V} (hx : x ∈ C) {f} (hf : Test D f) : N x y f ∈ Sure C e := by
  refine ⟨G.possible x hx y hy.1 f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he _ (G.possible x hx y hy.1 f hf))
    (fun x hx => by simp [g, G.yes x hx y hy f]) (fun x hx => by simp [g, G.leftNo x hx, hx.2]) x hx
  simpa [g] using this

/-- step 1 -/
theorem tangent (he' : Test C e') (rC : Round C e e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {x : V} (hx : x ∈ C) {y : W} (hy : y ∈ D) {f} (hf : Test D f) (h0 : f y = 0) :
    N x y f ∈ Sure C e' := by
  refine ⟨G.possible x hx y hy f hf, ?_⟩
  let g : V →ₗ[ℝ] ℝ := e' ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
  have := rC g (fun x hx => he' _ (G.possible x hx y hy f hf))
    (fun x hx => by simpa [g] using (left_yes he' rD G hx hy hf).2)
    (fun x hx => by simp [g, G.leftNo x hx, h0]) x hx
  simpa [g] using this

/-- the same operation with the two carriers exchanged -/
def swap (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) : W →ₗ[ℝ] V →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] W :=
  LinearMap.mk₂ ℝ (fun y x => (Module.evalEquiv ℝ W).symm.toLinearMap ∘ₗ
      (LinearMap.lcomp ℝ ℝ (N x y) : (V →ₗ[ℝ] ℝ) →ₗ[ℝ] ((W →ₗ[ℝ] ℝ) →ₗ[ℝ] ℝ)))
    (by intro y y' x; rw [← LinearMap.comp_add]; congr 1; ext g f; simp)
    (by intro c y x; rw [← LinearMap.comp_smul]; congr 1; ext g f; simp)
    (by intro y x x'; rw [← LinearMap.comp_add]; congr 1; ext g f; simp)
    (by intro c y x; rw [← LinearMap.comp_smul]; congr 1; ext g f; simp)

lemma swap_apply (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) (y : W) (x : V) (g : V →ₗ[ℝ] ℝ) (f : W →ₗ[ℝ] ℝ) :
    f (swap N y x g) = g (N x y f) := by
  have : (Module.evalEquiv ℝ W) (swap N y x g) = g ∘ₗ N x y := (Module.evalEquiv ℝ W).apply_symm_apply _
  exact LinearMap.congr_fun this f

lemma dual_ext {p q : W} (h : ∀ f : W →ₗ[ℝ] ℝ, f p = f q) : p = q :=
  (Module.evalEquiv ℝ W).injective (LinearMap.ext h)

lemma Gentle.swap (hD : Carrier D v) (G : Gentle C D e e' d d' N) : Gentle D C d d' e e' (swap N) where
  possible y hy x hx g hg := hD.bipolar fun f hf => by
    rw [swap_apply]; exact hg _ (G.possible x hx y hy f hf)
  leftNo y hy x g := dual_ext fun f => by rw [swap_apply, G.rightNo y hy]; simp [mul_comm]
  rightNo x hx y g := dual_ext fun f => by rw [swap_apply, G.leftNo x hx]; simp [mul_comm]
  yes y hy x hx g := dual_ext fun f => by rw [swap_apply, G.yes x hx y hy]; simp

/-- the slices of step 2 -/
def slice (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) (z : V →ₗ[ℝ] ℝ) (x : V) : W →ₗ[ℝ] W :=
  ((swap N).flip x).flip z

lemma slice_apply (z : V →ₗ[ℝ] ℝ) (x : V) (y : W) (f : W →ₗ[ℝ] ℝ) : f (slice N z x y) = z (N x y f) :=
  swap_apply N y x z f

/-- z vanishes on both certain levels -/
def Mid (C : Set V) (e e' : V →ₗ[ℝ] ℝ) (z : V →ₗ[ℝ] ℝ) : Prop := (∀ x ∈ Sure C e', z x = 0) ∧ ∀ x ∈ Sure C e, z x = 0

/-- step 2: all slices are tangent, vanish on the "yes" level and are multiples of 1 on the "no" level -/
theorem slice_flow (hC : Carrier C u) (hD : Carrier D v) (he : Test C e) (he' : Test C e') (rC : Round C e e')
    (rD : Round D d d') (G : Gentle C D e e' d d' N) {z : V →ₗ[ℝ] ℝ} (hz : Mid C e e' z) (x : V) :
    slice N z x ∈ Tan D ∧ (∀ y ∈ Sure D d', slice N z x y = 0) ∧ ∀ y ∈ Sure D d, slice N z x y = z x • y := by
  refine ⟨?_, fun y hy => hD.sep fun f hf => ?_, fun y hy => dual_ext fun f => ?_⟩
  · intro y hy f hf h0
    rw [slice_apply]
    let g : V →ₗ[ℝ] ℝ := z ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
    have : g = 0 := hC.test_zero fun x hx => hz.1 _ (tangent he' rC rD G hx hy hf h0)
    exact LinearMap.congr_fun this x
  · rw [slice_apply]
    let g : V →ₗ[ℝ] ℝ := z ∘ₗ ((LinearMap.flip ((LinearMap.flip N) y)) f)
    have : g = 0 := hC.test_zero fun x hx => hz.2 _ (right_yes he rC G hy hx hf)
    exact LinearMap.congr_fun this x
  · rw [slice_apply, G.rightNo y hy]; simp [mul_comm]

/-- under R some mixture of the two certain levels is an inner point; so a tangent operator that vanishes on both
levels has trace 0 -/
theorem trace_kill (h : Carrier C u) (r : Round C e e') {K : V →ₗ[ℝ] V} (hK : K ∈ Tan C)
    (k1 : ∀ x ∈ Sure C e', K x = 0) (k0 : ∀ x ∈ Sure C e, K x = 0) : LinearMap.trace ℝ V K = 0 := by
  obtain ⟨p, hp, Kp⟩ : ∃ p ∈ interior C, K p = 0 := by
    by_contra hcon
    push Not at hcon
    let T : Set V := {x | x ∈ C ∧ ∃ a ∈ Sure C e', ∃ b ∈ Sure C e, x = a + b}
    have cT : Convex ℝ T := by
      rintro _ ⟨hx, a, ha, b, hb, rfl⟩ _ ⟨hy, a', ha', b', hb', rfl⟩ s t hs ht hst
      refine ⟨h.convex hx hy hs ht hst, s • a + t • a', ⟨h.convex ha.1 ha'.1 hs ht hst, by simp [ha.2, ha'.2]⟩,
        s • b + t • b', ⟨h.convex hb.1 hb'.1 hs ht hst, by simp [hb.2, hb'.2]⟩, by module⟩
    have dj : Disjoint (interior C) T := by
      rw [Set.disjoint_left]
      rintro x hx ⟨_, a, ha, b, hb, rfl⟩
      exact hcon _ hx (by rw [map_add, k1 a ha, k0 b hb, add_zero])
    obtain ⟨f, c, f1, f2⟩ := geometric_hahn_banach_open h.convex.interior isOpen_interior cT dj
    have z1 : (0 : V) ∈ Sure C e' := ⟨h.zero, map_zero _⟩
    have z0 : (0 : V) ∈ Sure C e := ⟨h.zero, map_zero _⟩
    have c0 : c ≤ 0 := by simpa using f2 0 ⟨h.zero, 0, z1, 0, z0, by simp⟩
    obtain ⟨p, hp⟩ := h.int_nonempty
    have nC : ∀ x ∈ C, f x ≤ 0 := by
      intro x hx
      have t1 : Tendsto (fun s : ℝ => f (x + s • p)) (𝓝[>] 0) (𝓝 (f x)) := by
        have : Continuous fun s : ℝ => f (x + s • p) := by fun_prop
        simpa using (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      exact le_of_tendsto t1 (eventually_nhdsWithin_of_forall fun s hs =>
        ((f1 _ (h.add_int hx (h.smul_int hp hs))).trans_le c0).le)
    have cone : ∀ x, (∀ s : ℝ, 0 < s → s • x ∈ T) → x ∈ C → f x = 0 := by
      intro x hs hx
      refine le_antisymm (nC x hx) (lim_big (q := -c) fun s s0 => ?_)
      have := f2 _ (hs s s0)
      rw [map_smul, smul_eq_mul] at this; linarith
    have := r (-(f : V →ₗ[ℝ] ℝ)) (fun x hx => by simpa using nC x hx)
      (fun x hx => by
        have := cone x (fun s hs => ⟨h.smul s hs.le x hx.1, s • x, ⟨h.smul s hs.le x hx.1, by simp [hx.2]⟩, 0, z0, by simp⟩) hx.1
        simp [this])
      (fun x hx => by
        have := cone x (fun s hs => ⟨h.smul s hs.le x hx.1, 0, z1, s • x, ⟨h.smul s hs.le x hx.1, by simp [hx.2]⟩, by simp⟩) hx.1
        simp [this]) p (interior_subset hp)
    have h2 := f1 p hp
    simp at this; linarith
  exact (h.bounded' hK hp Kp).trace_zero.1

/-- span of the two certain levels -/
def Lev (C : Set V) (e e' : V →ₗ[ℝ] ℝ) : Submodule ℝ V := Submodule.span ℝ (Sure C e') ⊔ Submodule.span ℝ (Sure C e)

/-- dual bases of the middle part -/
structure Sys (C : Set V) (e e' : V →ₗ[ℝ] ℝ) {n : ℕ} (z : Fin n → V →ₗ[ℝ] ℝ) (x : Fin n → V) : Prop where
  mid : ∀ i, Mid C e e' (z i)
  dual : ∀ i j, z i (x j) = if i = j then 1 else 0
  span : ∀ v, v - ∑ i, z i v • x i ∈ Lev C e e'

lemma exists_sys (C : Set V) (e e' : V →ₗ[ℝ] ℝ) : ∃ (n : ℕ) (z : Fin n → V →ₗ[ℝ] ℝ) (x : Fin n → V), Sys C e e' z x := by
  obtain ⟨U', hU⟩ := (Lev C e e').exists_isCompl
  let c := Module.finBasis ℝ U'
  let p : V →ₗ[ℝ] U' := U'.projectionOnto (Lev C e e') hU.symm
  have pU : ∀ v ∈ Lev C e e', p v = 0 := fun v hv => (Submodule.projectionOnto_apply_eq_zero_iff hU.symm).2 hv
  refine ⟨_, fun i => c.coord i ∘ₗ p, fun i => c i, ⟨fun i => ⟨fun x hx => ?_, fun x hx => ?_⟩, fun i j => ?_, fun v => ?_⟩⟩
  · simp [pU x ((le_sup_left : Submodule.span ℝ (Sure C e') ≤ _) (Submodule.subset_span hx))]
  · simp [pU x ((le_sup_right : Submodule.span ℝ (Sure C e) ≤ _) (Submodule.subset_span hx))]
  · have : p (c j) = c j := Submodule.projectionOnto_apply_left hU.symm (c j)
    simp [this, Finsupp.single_apply, eq_comm]
  · have e1 : ∑ i, (c.coord i ∘ₗ p) v • (c i : V) = p v := by
      have := congrArg (U'.subtype) (c.sum_repr (p v))
      rw [map_sum] at this
      simpa using this
    rw [e1, ← Submodule.projectionOnto_apply_eq_zero_iff hU.symm]
    have : p (p v) = p v := Submodule.projectionOnto_apply_left hU.symm (p v)
    change p (v - p v) = 0
    rw [map_sub, this, sub_self]

/-- an operator that vanishes on both levels vanishes on their span -/
lemma kill_Lev {X : Type*} [AddCommGroup X] [Module ℝ X] {T : V →ₗ[ℝ] X} (k1 : ∀ x ∈ Sure C e', T x = 0)
    (k0 : ∀ x ∈ Sure C e, T x = 0) : ∀ v ∈ Lev C e e', T v = 0 := by
  have : Lev C e e' ≤ LinearMap.ker T :=
    sup_le (Submodule.span_le.2 fun x hx => k1 x hx) (Submodule.span_le.2 fun x hx => k0 x hx)
  exact fun v hv => this hv

/-- trace over the middle part -/
lemma Sys.trace {n : ℕ} {z : Fin n → V →ₗ[ℝ] ℝ} {x : Fin n → V} (Y : Sys C e e' z x) {T : V →ₗ[ℝ] V}
    (k1 : ∀ x ∈ Sure C e', T x = 0) (k0 : ∀ x ∈ Sure C e, T x = 0) : LinearMap.trace ℝ V T = ∑ i, z i (T (x i)) := by
  have : T = ∑ i, (z i).smulRight (T (x i)) := by
    ext v
    have := kill_Lev k1 k0 _ (Y.span v)
    rw [map_sub, sub_eq_zero, map_sum] at this
    rw [this, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ => by simp
  conv_lhs => rw [this]
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => LinearMap.trace_smulRight _ _

/-- the normalised partial trace of the slices over the first carrier -/
def avg (N : V →ₗ[ℝ] W →ₗ[ℝ] (W →ₗ[ℝ] ℝ) →ₗ[ℝ] V) {n : ℕ} (z : Fin n → V →ₗ[ℝ] ℝ) (x : Fin n → V) : W →ₗ[ℝ] W :=
  (n : ℝ)⁻¹ • ∑ i, slice N (z i) (x i)

/-- step 3, first half: the partial trace is a flow with factors (0, k, 1) -/
theorem avg_flow (hC : Carrier C u) (hD : Carrier D v) (he : Test C e) (he' : Test C e') (hd : Test D d)
    (hd' : Test D d') (rC : Round C e e') (rD : Round D d d') (G : Gentle C D e e' d d' N)
    {n m : ℕ} (hn : 0 < n) {z : Fin n → V →ₗ[ℝ] ℝ} {x : Fin n → V} (Y : Sys C e e' z x)
    {w : Fin m → W →ₗ[ℝ] ℝ} {y : Fin m → W} (Y' : Sys D d d' w y) :
    avg N z x ∈ Tan D ∧ (∀ q ∈ Sure D d', avg N z x q = 0) ∧ (∀ q ∈ Sure D d, avg N z x q = q) ∧
      ∃ k : ℝ, ∀ j q, w j (avg N z x q) = k * w j q := by
  have n0 : (n : ℝ) ≠ 0 := by positivity
  have sf := fun i => slice_flow hC hD he he' rC rD G (Y.mid i) (x i)
  refine ⟨(Tan D).smul_mem _ ((Tan D).sum_mem fun i _ => (sf i).1), fun q hq => ?_, fun q hq => ?_, ?_⟩
  · simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply]
    rw [Finset.sum_eq_zero fun i _ => (sf i).2.1 q hq, smul_zero]
  · simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply]
    rw [Finset.sum_congr rfl fun i _ => (sf i).2.2 q hq]
    simp [Y.dual, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ n0]
  · have val : ∀ f, Mid D d d' f → ∀ q, f q = 0 → f (avg N z x q) = 0 := by
      intro f hf q hq
      have s := slice_flow hD hC hd hd' rD rC (G.swap hD) hf q
      have t0 := trace_kill hC rC s.1 s.2.1 (fun x hx => by rw [s.2.2 x hx, hq, zero_smul])
      rw [Y.trace s.2.1 (fun x hx => by rw [s.2.2 x hx, hq, zero_smul])] at t0
      simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply, map_smul, map_sum]
      have : ∀ i, f (slice N (z i) (x i) q) = z i (slice (L7.swap N) f q (x i)) := by
        intro i; rw [slice_apply, slice_apply, swap_apply]
      simp only [this, t0, smul_zero]
    have mul : ∀ f, Mid D d d' f → ∀ p, f p = 1 → ∀ q, f (avg N z x q) = f (avg N z x p) * f q := by
      intro f hf p hp q
      have := val f hf (q - f q • p) (by simp [hp])
      rw [map_sub, map_sub, map_smul, map_smul, smul_eq_mul, sub_eq_zero] at this
      rw [this, mul_comm]
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · exact ⟨0, fun j => j.elim0⟩
    · let j0 : Fin m := ⟨0, hm⟩
      have hk : ∀ j, w j (avg N z x (y j)) = w j0 (avg N z x (y j0)) := by
        intro j
        by_cases hj : j = j0
        · rw [hj]
        have a1 := mul _ (Y'.mid j) (y j) (by simp [Y'.dual])
        have a2 := mul _ (Y'.mid j0) (y j0) (by simp [Y'.dual])
        have md : Mid D d d' (w j + w j0) :=
          ⟨fun q hq => by simp [(Y'.mid j).1 q hq, (Y'.mid j0).1 q hq], fun q hq => by simp [(Y'.mid j).2 q hq, (Y'.mid j0).2 q hq]⟩
        have a3 := mul _ md (y j) (by simp [Y'.dual, Ne.symm hj]) (y j0)
        simp only [LinearMap.add_apply, a1 (y j0), a2 (y j)] at a3
        simp only [Y'.dual, hj, Ne.symm hj, if_true, if_false] at a3
        linarith
      exact ⟨_, fun j q => by rw [mul _ (Y'.mid j) (y j) (by simp [Y'.dual]) q, hk j]⟩

/-- both partial traces have the same factor k -/
lemma same_k {n m : ℕ} (hn : 0 < n) (hm : 0 < m) {z : Fin n → V →ₗ[ℝ] ℝ} {x : Fin n → V} (Y : Sys C e e' z x)
    {w : Fin m → W →ₗ[ℝ] ℝ} {y : Fin m → W} (Y' : Sys D d d' w y) {k l : ℝ}
    (hk : ∀ j q, w j (avg N z x q) = k * w j q) (hl : ∀ i q, z i (avg (swap N) w y q) = l * z i q) : k = l := by
  have n0 : (n : ℝ) ≠ 0 := by positivity
  have m0 : (m : ℝ) ≠ 0 := by positivity
  have a1 : ∑ j, w j (avg N z x (y j)) = m * k := by simp [hk, Y'.dual]
  have a2 : ∑ i, z i (avg (swap N) w y (x i)) = n * l := by simp [hl, Y.dual]
  have b1 : ∑ j, w j (avg N z x (y j)) = (n:ℝ)⁻¹ * ∑ j, ∑ i, z i (N (x i) (y j) (w j)) := by
    simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply, map_smul, map_sum, slice_apply, smul_eq_mul, Finset.mul_sum]
  have b2 : ∑ i, z i (avg (swap N) w y (x i)) = (m:ℝ)⁻¹ * ∑ j, ∑ i, z i (N (x i) (y j) (w j)) := by
    simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply, map_smul, map_sum, slice_apply, swap_apply, smul_eq_mul, Finset.mul_sum]
    exact Finset.sum_comm
  rw [a1] at b1; rw [a2] at b2
  have c1 : (m:ℝ) * n * k = m * n * l := by
    have : (n:ℝ) * (m * k) = m * (n * l) := by rw [b1, b2]; field_simp
    linarith
  exact mul_left_cancel₀ (mul_ne_zero m0 n0) c1
end gentle

section half
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
variable {C : Set V} {u : V →ₗ[ℝ] ℝ} {e e' : V →ₗ[ℝ] ℝ} {N : V →ₗ[ℝ] V →ₗ[ℝ] (V →ₗ[ℝ] ℝ) →ₗ[ℝ] V}

/-- **step 3**: two alike carriers, the same question on both, "first yes, second no" read gently: the generator
with factors (1, 1/2, 0) is tangent to the cone -/
theorem half (h : Carrier C u) (he : Test C e) (he' : Test C e') (r : Round C e e')
    (G : Gentle C C e e' e' e N) {n : ℕ} (hn : 0 < n) {z : Fin n → V →ₗ[ℝ] ℝ} {x : Fin n → V} (Y : Sys C e e' z x) :
    ∃ S : V →ₗ[ℝ] V, S ∈ Tan C ∧ (∀ q ∈ Sure C e', S q = q) ∧ (∀ q ∈ Sure C e, S q = 0) ∧
      ∀ q, S q - (1/2 : ℝ) • q ∈ Lev C e e' := by
  have Y' : Sys C e' e z x := ⟨fun i => ⟨(Y.mid i).2, (Y.mid i).1⟩, Y.dual, fun v => by
    have := Y.span v; rw [Lev, sup_comm] at this; exact this⟩
  obtain ⟨c1, c2, c3, k, c4⟩ := avg_flow h h he he' he' he r r.symm G hn Y Y'
  obtain ⟨d1, d2, d3, l, d4⟩ := avg_flow h h he' he he he' r.symm r (G.swap h) hn Y' Y
  have kl := same_k hn hn Y Y' c4 d4
  have n0 : (n : ℝ) ≠ 0 := by positivity
  have one : (1 : Module.End ℝ V) ∈ Tan C := fun x _ f _ h0 => h0
  have e2 : k + l = 1 := by
    have p1 : ∀ q ∈ Sure C e', (avg N z x + avg (swap N) z x - (1 : Module.End ℝ V)) q = 0 := fun q hq => by
      simp [d2 q hq, c3 q hq]
    have p0 : ∀ q ∈ Sure C e, (avg N z x + avg (swap N) z x - (1 : Module.End ℝ V)) q = 0 := fun q hq => by
      simp [d3 q hq, c2 q hq]
    have t1 := trace_kill h r ((Tan C).sub_mem ((Tan C).add_mem c1 d1) one) p1 p0
    rw [Y.trace p1 p0] at t1
    simp only [LinearMap.sub_apply, LinearMap.add_apply, map_add, map_sub, d4, c4, Y.dual, if_true, mul_one,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Module.End.one_apply] at t1
    have := (mul_eq_zero.1 t1).resolve_left n0
    linarith
  have k2 : k = 1/2 := by linarith
  refine ⟨avg N z x, c1, c3, c2, fun q => ?_⟩
  have := Y.span (avg N z x q - (1/2 : ℝ) • q)
  rwa [Finset.sum_eq_zero, sub_zero] at this
  intro i _
  have : z i (avg N z x q - (1/2 : ℝ) • q) = 0 := by
    simp only [map_sub, map_smul, c4, k2, smul_eq_mul]; ring
  rw [this, zero_smul]

#print axioms half
end half
end
end L7
