import L7Bounded
/-! Step 4: from the flows `S_e = (1, 1/2, 0)` every average is a sum of sharp answers. -/
open Set Filter Topology
set_option linter.unusedSectionVars false

namespace L7
noncomputable section
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
variable {C : Set V} {u : V →ₗ[ℝ] ℝ}

/-- projection on the "yes" level (the line of the pure state a) -/
def P (a : V) (e : V →ₗ[ℝ] ℝ) : Module.End ℝ V := e.smulRight a
/-- projection on the span of the "no" level -/
def Q (a : V) (e : V →ₗ[ℝ] ℝ) (Z : Module.End ℝ V) : Module.End ℝ V := 1 - P a e - Z
/-- the flow of `S_e` with `s = exp (t/2)` -/
def A (a : V) (e : V →ₗ[ℝ] ℝ) (Z : Module.End ℝ V) (s : ℝ) : Module.End ℝ V := s ^ 2 • P a e + s • Z + Q a e Z
/-- the generator, factors (1, 1/2, 0) -/
def S (a : V) (e : V →ₗ[ℝ] ℝ) (Z : Module.End ℝ V) : Module.End ℝ V := P a e + (1 / 2 : ℝ) • Z

/-- Data for steps 4 and 5: the question `e` belonging to the pure state `a`, no corner, and the flow of
`S_e = (1, 1/2, 0)`, which keeps the cone. `Z` is the projection on the middle part. -/
structure Filt (C : Set V) (u : V →ₗ[ℝ] ℝ) (a : V) (e : V →ₗ[ℝ] ℝ) (Z : Module.End ℝ V) : Prop where
  ha : a ∈ C
  ua : u a = 1
  ea : e a = 1
  te : Test C e
  te' : Test C (u - e)
  round : ∀ g, Test C g → g a = 0 → (∀ x ∈ C, e x = 0 → g x = 0) → g = 0
  Za : Z a = 0
  ZZ : ∀ x, Z (Z x) = Z x
  eZ : ∀ x, e (Z x) = 0
  Z0 : ∀ y ∈ C, e y = 0 → Z y = 0
  flow : ∀ s : ℝ, 0 < s → ∀ x ∈ C, A a e Z s x ∈ C

lemma lim_big {p q : ℝ} (h : ∀ s : ℝ, 0 < s → 0 ≤ s * p + q) : 0 ≤ p := by
  by_contra hp
  push Not at hp
  have := h ((|q| + 1) / (-p)) (by have := neg_pos.2 hp; positivity)
  have e : (|q| + 1) / (-p) * p = -(|q| + 1) := by field_simp [hp.ne]
  rw [e] at this; linarith [le_abs_self q]

lemma lim_small {p q : ℝ} (h : ∀ s : ℝ, 0 < s → 0 ≤ s ^ 2 * p + s * q) : 0 ≤ q := by
  refine lim_big (q := p) fun s hs => ?_
  have := h s⁻¹ (inv_pos.2 hs)
  have e : s * q + p = s ^ 2 * ((s⁻¹) ^ 2 * p + s⁻¹ * q) := by field_simp; ring
  rw [e]; positivity

variable {a : V} {e : V →ₗ[ℝ] ℝ} {Z : Module.End ℝ V}

@[simp] lemma P_apply (x : V) : P a e x = e x • a := rfl
@[simp] lemma Q_apply (x : V) : Q a e Z x = x - e x • a - Z x := rfl
@[simp] lemma A_apply (s : ℝ) (x : V) : A a e Z s x = (s ^ 2 * e x) • a + s • Z x + (x - e x • a - Z x) := by
  simp [A, smul_smul]
@[simp] lemma S_apply (x : V) : S a e Z x = e x • a + (1 / 2 : ℝ) • Z x := by simp [S]

namespace Filt

lemma Q_mem (h : Carrier C u) (F : Filt C u a e Z) {x : V} (hx : x ∈ C) : Q a e Z x ∈ C := by
  have t1 : Tendsto (fun s : ℝ => A a e Z s x) (𝓝[>] 0) (𝓝 (Q a e Z x)) := by
    have : Continuous fun s : ℝ => A a e Z s x := by simp only [A_apply]; fun_prop
    simpa using (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
  exact h.closed.mem_of_tendsto t1 (eventually_nhdsWithin_of_forall fun s hs => F.flow s hs x hx)

lemma eQ (F : Filt C u a e Z) (x : V) : e (Q a e Z x) = 0 := by simp [F.ea, F.eZ]

/-- the remark of step 3, test vanishing on the "yes" level -/
lemma rem1 (_h : Carrier C u) (F : Filt C u a e Z) {f : V →ₗ[ℝ] ℝ} (hf : Test C f) (fa : f a = 0) (x : V) :
    f (Z x) = 0 := by
  have : f ∘ₗ Z = 0 := by
    refine F.round _ (fun x hx => ?_) (by simp [F.Za]) (fun y hy h0 => by simp [F.Z0 y hy h0])
    refine lim_big (q := f (Q a e Z x)) fun s hs => ?_
    have := hf _ (F.flow s hs x hx)
    simpa [fa] using this
  exact LinearMap.congr_fun this x

/-- the remark of step 3, test vanishing on the "no" level -/
lemma rem0 (h : Carrier C u) (F : Filt C u a e Z) {f : V →ₗ[ℝ] ℝ} (hf : Test C f)
    (f0 : ∀ y ∈ C, e y = 0 → f y = 0) (x : V) : f (Z x) = 0 := by
  have : f ∘ₗ Z = 0 := by
    refine F.round _ (fun x hx => ?_) (by simp [F.Za]) (fun y hy h0 => by simp [F.Z0 y hy h0])
    refine lim_small (p := e x * f a) fun s hs => ?_
    have h1 := hf _ (F.flow s hs x hx)
    have h2 := f0 _ (F.Q_mem h hx) (F.eQ x)
    rw [Q_apply] at h2
    rw [A_apply, map_add, h2, add_zero, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_assoc] at h1
    exact h1
  exact LinearMap.congr_fun this x

lemma uZ (h : Carrier C u) (F : Filt C u a e Z) (x : V) : u (Z x) = 0 := by
  have := F.rem1 h F.te' (by simp [F.ua, F.ea]) x
  simpa [F.eZ] using this

lemma uQ (h : Carrier C u) (F : Filt C u a e Z) (x : V) : u (Q a e Z x) = u x - e x := by
  simp [F.uZ h, F.ua]

/-- if an average has its largest value at a, it splits into a multiple of e and a part on the "no" level -/
lemma split (h : Carrier C u) (F : Filt C u a e Z) {f : V →ₗ[ℝ] ℝ} (hf : ∀ x ∈ C, f x ≤ f a * u x) (x : V) :
    f x = f a * e x + f (Q a e Z x) := by
  have : -(f ∘ₗ Z) = 0 := by
    refine F.round _ (fun x hx => ?_) (by simp [F.Za]) (fun y hy h0 => by simp [F.Z0 y hy h0])
    refine lim_big (q := f a * u (Q a e Z x) - f (Q a e Z x)) fun s hs => ?_
    have := hf _ (F.flow s hs x hx)
    have r : A a e Z s x = (s ^ 2 * e x) • a + s • Z x + Q a e Z x := by simp
    rw [r] at this
    simp only [map_add, map_smul, smul_eq_mul, F.ua, F.uZ h] at this
    simp only [LinearMap.neg_apply, LinearMap.comp_apply]
    nlinarith
  have := LinearMap.congr_fun this x
  simp at this
  simp [this]; ring

/-- a test that vanishes at a does not see the parts on a and in the middle -/
lemma absorb (h : Carrier C u) (F : Filt C u a e Z) {f : V →ₗ[ℝ] ℝ} (hf : Test C f) (fa : f a = 0) (x : V) :
    f (Q a e Z x) = f x := by simp [fa, F.rem1 h hf fa]

end Filt

/-- mutually exclusive sharp answers -/
structure Frame (C : Set V) (u : V →ₗ[ℝ] ℝ) {ι : Type} [Fintype ι] (a : ι → V) (e : ι → V →ₗ[ℝ] ℝ)
    (Z : ι → Module.End ℝ V) : Prop where
  filt : ∀ i, Filt C u (a i) (e i) (Z i)
  orth : ∀ i j, i ≠ j → e i (a j) = 0
  rest : Test C (u - ∑ i, e i)

lemma Frame.card_le {ι : Type} [Fintype ι] {a : ι → V} {e : ι → V →ₗ[ℝ] ℝ} {Z : ι → Module.End ℝ V}
    (F : Frame C u a e Z) : Fintype.card ι ≤ Module.finrank ℝ V := by
  have : LinearIndependent ℝ a := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have := congrArg (e i) hg
    rw [map_sum, Finset.sum_eq_single i] at this
    · simpa [(F.filt i).ea] using this
    · intro j _ hj; simp [F.orth i j hj.symm]
    · simp
  exact this.fintype_card_le_finrank

/-- E with the flow: every pure state has its question and its flow -/
def Avail (C : Set V) (u : V →ₗ[ℝ] ℝ) : Prop := ∀ a ∈ (Base C u).extremePoints ℝ, ∃ e Z, Filt C u a e Z

lemma Carrier.test_zero (h : Carrier C u) {f : V →ₗ[ℝ] ℝ} (hf : ∀ x ∈ C, f x = 0) : f = 0 :=
  h.ext (Y := 0) (by simpa using hf)

/-- the next sharp answer -/
lemma Frame.next (h : Carrier C u) (av : Avail C u) {ι : Type} [Fintype ι] {a : ι → V} {e : ι → V →ₗ[ℝ] ℝ}
    {Z : ι → Module.End ℝ V} (F : Frame C u a e Z) {r : V →ₗ[ℝ] ℝ} (hr : Test C r) (r0 : r ≠ 0)
    (ra : ∀ i, r (a i) = 0) : ∃ b f Y, Filt C u b f Y ∧ (∀ x ∈ C, r x ≤ r b * u x) ∧ 0 < r b ∧
      (∀ i, e i b = 0) ∧ ∀ i, f (a i) = 0 := by
  obtain ⟨x, hx, rx⟩ : ∃ x ∈ C, r x ≠ 0 := by
    by_contra hc; push Not at hc; exact r0 (h.test_zero hc)
  have x0 : x ≠ 0 := by rintro rfl; simp at rx
  obtain ⟨b, hb, hmax⟩ := h.max_pure ⟨_, (h.scale hx x0).1⟩ r
  obtain ⟨f, Y, G⟩ := av b hb
  have rb : 0 < r b := by
    have := hmax x hx
    have h1 := h.pos x hx x0
    have h2 := (hr x hx).lt_of_ne rx.symm
    by_contra hc; push Not at hc
    nlinarith
  refine ⟨b, f, Y, G, hmax, rb, fun i => ?_, fun i => ?_⟩
  · have h1 := hmax _ ((F.filt i).Q_mem h G.ha)
    rw [(F.filt i).absorb h hr (ra i), (F.filt i).uQ h, G.ua] at h1
    have := (F.filt i).te b G.ha
    nlinarith
  · have h1 := G.split h hmax (a i)
    have h2 := hr _ (G.Q_mem h (F.filt i).ha)
    have := G.te _ (F.filt i).ha
    rw [ra i] at h1
    nlinarith

lemma Frame.extend (h : Carrier C u) {ι : Type} [Fintype ι] {a : ι → V} {e : ι → V →ₗ[ℝ] ℝ}
    {Z : ι → Module.End ℝ V} (F : Frame C u a e Z) {b f Y} (G : Filt C u b f Y) (eb : ∀ i, e i b = 0)
    (fa : ∀ i, f (a i) = 0) :
    Frame C u (fun o : Option ι => o.elim b a) (fun o => o.elim f e) (fun o => o.elim Y Z) where
  filt := by rintro (_ | i); exacts [G, F.filt i]
  orth := by
    rintro (_ | i) (_ | j) hij
    · exact absurd rfl hij
    · exact fa j
    · exact eb i
    · exact F.orth i j (fun h => hij (by rw [h]))
  rest := by
    set w := u - ∑ i, e i with hw
    have wb : w b = 1 := by simp [hw, G.ua, eb]
    have wu : ∀ x ∈ C, w x ≤ w b * u x := by
      intro x hx
      have : 0 ≤ ∑ i, e i x := Finset.sum_nonneg fun i _ => (F.filt i).te x hx
      rw [wb]; simp [hw]; linarith
    intro x hx
    have h1 := G.split h wu x
    have h2 := F.rest _ (G.Q_mem h hx)
    rw [← hw] at h2
    have : (u - ∑ o : Option ι, o.elim f e) x = w x - f x := by
      simp [Fintype.sum_option, hw]; ring
    rw [this]; rw [wb] at h1; linarith

/-- step 4 with the remainder carried along -/
lemma spectral_aux (h : Carrier C u) (av : Avail C u) (g : V →ₗ[ℝ] ℝ) : ∀ (k : ℕ) (ι : Type) [Fintype ι]
    (a : ι → V) (e : ι → V →ₗ[ℝ] ℝ) (Z : ι → Module.End ℝ V) (l : ι → ℝ) (r : V →ₗ[ℝ] ℝ),
    Frame C u a e Z → Test C r → (∀ i, r (a i) = 0) → g = ∑ i, l i • e i + r →
    Module.finrank ℝ V < Fintype.card ι + k →
    ∃ (κ : Type) (_ : Fintype κ) (a : κ → V) (e : κ → V →ₗ[ℝ] ℝ) (Z : κ → Module.End ℝ V) (l : κ → ℝ),
      Frame C u a e Z ∧ g = ∑ i, l i • e i ∧ ∑ i, e i = u := by
  intro k
  induction k with
  | zero => intro ι _ a e Z l r F _ _ _ hc; exact absurd F.card_le (by omega)
  | succ k ih =>
    intro ι _ a e Z l r F hr ra hg hc
    have hc' : Module.finrank ℝ V < Fintype.card (Option ι) + k := by rw [Fintype.card_option]; omega
    by_cases r0 : r = 0
    · by_cases w0 : u - ∑ i, e i = 0
      · exact ⟨ι, _, a, e, Z, l, F, by rw [hg, r0, add_zero], (sub_eq_zero.1 w0).symm⟩
      · have wa : ∀ i, (u - ∑ i, e i) (a i) = 0 := by
          intro i
          have : ∑ j, e j (a i) = 1 := by
            rw [Finset.sum_eq_single i, (F.filt i).ea]
            · intro j _ hj; exact F.orth j i hj
            · simp
          simp [(F.filt i).ua, this]
        obtain ⟨b, f, Y, G, _, _, eb, fa⟩ := F.next h av F.rest w0 wa
        refine ih (Option ι) _ _ _ (fun o => o.elim 0 l) 0 (F.extend h G eb fa) (fun x _ => by simp) (by simp) ?_ hc'
        simp [Fintype.sum_option, hg, r0]
    · obtain ⟨b, f, Y, G, hmax, _, eb, fa⟩ := F.next h av hr r0 ra
      refine ih (Option ι) _ _ _ (fun o => o.elim (r b) l) (r - r b • f) (F.extend h G eb fa) ?_ ?_ ?_ hc'
      · intro x hx
        have h1 := G.split h hmax x
        have h2 := hr _ (G.Q_mem h hx)
        simp only [LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]; linarith
      · rintro (_ | i)
        · simp [G.ea]
        · simp [ra, fa]
      · rw [Fintype.sum_option]
        change g = (r b • f + ∑ i, l i • e i) + (r - r b • f)
        rw [hg]; abel

/-- **step 4**: every average is a sum of exclusive sharp answers, whose sum is the total chance -/
theorem spectral (h : Carrier C u) (av : Avail C u) (g : V →ₗ[ℝ] ℝ) :
    ∃ (κ : Type) (_ : Fintype κ) (a : κ → V) (e : κ → V →ₗ[ℝ] ℝ) (Z : κ → Module.End ℝ V),
      Frame C u a e Z ∧ g = ∑ i, g (a i) • e i ∧ ∑ i, e i = u := by
  obtain ⟨c, hc⟩ : ∃ c : ℝ, Test C (g + c • u) := by
    by_cases ne : (Base C u).Nonempty
    · obtain ⟨a, _, ha⟩ := h.max_pure ne (-g)
      refine ⟨(-g) a, fun x hx => ?_⟩
      have := ha x hx
      simp at this ⊢; linarith
    · refine ⟨0, fun x hx => ?_⟩
      have : x = 0 := by
        by_contra x0; exact ne ⟨_, (h.scale hx x0).1⟩
      simp [this]
  obtain ⟨κ, i1, a, e, Z, l, F, h1, h2⟩ := spectral_aux h av (g + c • u) (Module.finrank ℝ V + 1) Empty
    (fun i => i.elim) (fun i => i.elim) (fun i => i.elim) (fun i => i.elim) (g + c • u)
    ⟨fun i => i.elim, fun i => i.elim, by simpa using h.testu⟩ hc (fun i => i.elim) (by simp) (by omega)
  have g1 : g = ∑ i, (l i - c) • e i := by
    have e1 : ∑ i, (l i - c) • e i = ∑ i, l i • e i - c • ∑ i, e i := by
      rw [Finset.smul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => by ext x; simp only [LinearMap.smul_apply, LinearMap.sub_apply, smul_eq_mul]; ring
    rw [e1, h2, ← h1]; abel
  have ev : ∀ j, g (a j) = l j - c := by
    intro j
    conv_lhs => rw [g1]
    rw [LinearMap.sum_apply, Finset.sum_eq_single j]
    · simp [(F.filt j).ea]
    · intro i _ hi; simp [F.orth i j hi]
    · simp
  exact ⟨κ, i1, a, e, Z, F, by simp only [ev]; exact g1, h2⟩

#print axioms spectral
end
end L7
