import OIBridge.CellsBasic

/-! # A blank start from notes that find everything

A contact that can be undone and records one sharp question perfectly from one sharp start has
another sharp start from which it records nothing, if joint readings of single cells tell the states
of the pair apart (`blank_of_local`). No roundness, turning or continuity is used. -/
open OIBridge.Cells OIBridge.Cells.World
namespace OIBridge.Cells.Blank
variable {W : World}

theorem push {y v : W.V} (hy : y ∈ W.K) (hn : ¬ W.Sharp y) (hv : W.u _ v = 0) :
    ∃ ε : ℝ, 0 < ε ∧ y + ε • v ∈ W.K := by
  have hdir : v ∈ (affineSpan ℝ W.K).direction := by
    rw [direction_affineSpan]
    have key : ∀ x ∈ Submodule.span ℝ W.K, x - W.u _ x • y ∈ vectorSpan ℝ W.K := by
      intro x hx
      induction hx using Submodule.span_induction with
      | mem x hx =>
        have := vsub_mem_vectorSpan ℝ hx hy
        rw [W.Ω_unit hx]; simpa using this
      | zero => simp
      | add a b _ _ ha hb =>
        have := add_mem ha hb
        convert this using 1; rw [map_add]; module
      | smul r a _ ha =>
        have := Submodule.smul_mem _ r ha
        convert this using 1; rw [map_smul, smul_eq_mul]; module
    have := key v (by rw [W.Ω_span]; trivial)
    simpa [hv] using this
  have hint : y ∈ intrinsicInterior ℝ W.K := by
    have h1 : y ∈ intrinsicInterior ℝ W.K ∪ intrinsicFrontier ℝ W.K := by
      rw [intrinsicInterior_union_intrinsicFrontier]; exact subset_intrinsicClosure hy
    rcases h1 with h | h
    · exact h
    · exact absurd ⟨hy, h⟩ hn
  obtain ⟨y', hy', rfl⟩ := mem_intrinsicInterior.1 hint
  let φ : ℝ → affineSpan ℝ W.K := fun t => ⟨(y' : W.V) + t • v, by
    have := AffineSubspace.vadd_mem_of_mem_direction (Submodule.smul_mem _ t hdir) y'.2
    simpa [add_comm] using this⟩
  have hφ : Continuous φ := by
    apply Continuous.subtype_mk; fun_prop
  have h0 : φ 0 = y' := by ext; simp [φ]
  have hU : φ ⁻¹' interior ((↑) ⁻¹' W.K) ∈ nhds (0 : ℝ) := by
    apply (isOpen_interior.preimage hφ).mem_nhds
    rw [Set.mem_preimage, h0]; exact hy'
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hU
  refine ⟨ε / 2, by positivity, ?_⟩
  have h2 : (ε / 2) ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]; linarith
  have h3 : φ (ε / 2) ∈ ((↑) ⁻¹' W.K : Set (affineSpan ℝ W.K)) := interior_subset (hb h2)
  exact h3

theorem half (X : W.Exact) {z : W.V} (hz : W.Sharp z) : W.val (X.e z) X.c = 1 / 2 := by
  have h1 := X.no hz
  rw [map_sub, map_smul, X.yes hz, smul_eq_mul] at h1; linarith

theorem c_mem (X : W.Exact) {a : W.V} (ha : W.Sharp a) : X.c ∈ W.K := by
  have := W.Ω_convex _ ha.1 (X.opp_sharp ha).1 (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)
  convert this using 1; module

theorem val_le (r : W.Read W.cell) {x : W.V} (hx : x ∈ W.K) : W.val r x ≤ 1 := by
  have := W.val_nonneg (W.compl r) hx
  rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx] at this; linarith

theorem ray (X : W.Exact) {a v : W.V} (ha : W.Sharp a) (h0 : v ≠ 0) (hv : W.u _ v = 0) :
    ∃ t : ℝ, 0 < t ∧ W.Sharp (X.c + t • v) := by
  have hc := c_mem X ha
  have hcn : ¬ W.Sharp X.c := by
    intro h
    have h1 := X.yes h
    rw [half X h] at h1; norm_num at h1
  let S : Set ℝ := {t | X.c + t • v ∈ W.K}
  have hcl : IsClosed S := (W.Ω_compact _).isClosed.preimage (by fun_prop : Continuous fun t : ℝ => X.c + t • v)
  obtain ⟨R, hR⟩ := (W.Ω_compact W.cell).isBounded.exists_norm_le
  have hbd : BddAbove S := by
    refine ⟨(R + ‖X.c‖) / ‖v‖, fun t ht => ?_⟩
    rw [le_div_iff₀ (norm_pos_iff.2 h0)]
    calc t * ‖v‖ ≤ ‖t • v‖ := by rw [norm_smul]; gcongr; exact le_abs_self t
      _ = ‖(X.c + t • v) - X.c‖ := by congr 1; module
      _ ≤ ‖X.c + t • v‖ + ‖X.c‖ := norm_sub_le _ _
      _ ≤ _ := by gcongr; exact hR _ ht
  obtain ⟨ε, hε, hεm⟩ := push hc hcn hv
  have hm : sSup S ∈ S := hcl.csSup_mem ⟨ε, hεm⟩ hbd
  refine ⟨sSup S, lt_of_lt_of_le hε (le_csSup hbd hεm), ?_⟩
  by_contra hn
  obtain ⟨δ, hδ, hd⟩ := push hm hn hv
  have : sSup S + δ ∈ S := by
    show X.c + (sSup S + δ) • v ∈ W.K
    convert hd using 1; module
  linarith [le_csSup hbd this]

theorem refl_mem (X : W.Exact) {a x : W.V} (ha : W.Sharp a) (hx : x ∈ W.K) : (2 : ℝ) • X.c - x ∈ W.K := by
  have hc := c_mem X ha
  by_cases h : x - X.c = 0
  · rw [sub_eq_zero.1 h]; convert hc using 1; module
  obtain ⟨t, ht, hs⟩ := ray X ha h (by rw [map_sub, W.Ω_unit hx, W.Ω_unit hc, sub_self])
  have h1 := X.yes hs
  have h2 := val_le (X.e (X.c + t • (x - X.c))) hx
  have h3 := half X hs
  generalize W.val (X.e (X.c + t • (x - X.c))) = L at h1 h2 h3
  rw [map_add, map_smul, map_sub, h3, smul_eq_mul] at h1
  have ht1 : 1 ≤ t := by nlinarith
  have := W.Ω_convex _ hc (X.opp_sharp hs).1 (by rw [sub_nonneg]; exact inv_le_one_of_one_le₀ ht1 : (0:ℝ) ≤ 1 - t⁻¹)
    (by positivity : (0:ℝ) ≤ t⁻¹) (by ring)
  convert this using 1
  have ht0 : t⁻¹ * t = 1 := inv_mul_cancel₀ ht.ne'
  have : t⁻¹ • ((2:ℝ) • X.c - (X.c + t • (x - X.c))) = t⁻¹ • X.c - (t⁻¹ * t) • (x - X.c) := by module
  rw [this, ht0]; module

/-- what is used of the contact, for one sharp state `b` with a certain answer to `h` -/
structure Good (W : World) (g : W.P ≃ₗ[ℝ] W.P) (h : W.Read W.cell) (b : W.V) : Prop where
  U : W.Unlinked
  gm : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _
  keep : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val h (W.condR (W.one _) (g x)) = W.val h (W.condR (W.one _) x)
  sh : W.Sharp b
  only : ∀ x ∈ W.K, W.val h x = W.val h b → x = b

noncomputable def A (g : W.P ≃ₗ[ℝ] W.P) (b y : W.V) : W.V := W.condL (W.one W.cell) (g (W.prod b y))

theorem mL {b y : W.V} (hb : b ∈ W.K) : W.condL (W.one W.cell) (W.prod b y) = y := by
  rw [W.condL_prod, W.val_one, W.Ω_unit hb, one_smul]
theorem mR {b y : W.V} (hy : y ∈ W.K) : W.condR (W.one W.cell) (W.prod b y) = b := by
  rw [W.condR_prod, W.val_one, W.Ω_unit hy, one_smul]

variable {g : W.P ≃ₗ[ℝ] W.P} {h : W.Read W.cell} {b : W.V}

theorem Good.symm (H : Good W g h b) : Good W g.symm h b where
  U := H.U
  gm x := by rw [← H.gm, g.apply_symm_apply]
  keep x hx := by
    have := H.keep (g.symm x) (by rw [← H.gm, g.apply_symm_apply]; exact hx)
    rw [g.apply_symm_apply] at this; exact this.symm
  sh := H.sh
  only := H.only

theorem Good.spec (H : Good W g h b) {y : W.V} (hy : y ∈ W.K) :
    A g b y ∈ W.K ∧ g (W.prod b y) = W.prod b (A g b y) := by
  have h0 := W.prod_mem H.sh.1 hy
  have hm := (H.gm _).2 h0
  obtain ⟨s, hs, e⟩ := H.U.left hm H.sh (H.only _ (W.condR_one_mem hm) (by rw [H.keep _ h0, mR hy]))
  have : A g b y = s := by rw [A, e, mL H.sh.1]
  rw [this]; exact ⟨hs, e⟩

theorem A_sub (c y : W.V) : A g b ((2:ℝ) • c - y) = (2:ℝ) • A g b c - A g b y := by
  simp only [A, map_sub, map_smul]

theorem Good.sharp (H : Good W g h b) (X : W.Exact) {y : W.V} (hy : W.Sharp y) : W.Sharp (A g b y) := by
  by_contra hn
  obtain ⟨h1, e1⟩ := H.spec hy.1
  obtain ⟨h2, e2⟩ := H.spec (X.opp_sharp hy).1
  obtain ⟨ε, hε, hq⟩ := push (v := A g b y - A g b ((2:ℝ) • X.c - y)) h1 hn
    (by rw [map_sub, W.Ω_unit h1, W.Ω_unit h2, sub_self])
  obtain ⟨h3, e3⟩ := H.symm.spec hq
  have e4 : W.prod b (A g b y + ε • (A g b y - A g b ((2:ℝ) • X.c - y)))
      = g (W.prod b (y + ε • (y - ((2:ℝ) • X.c - y)))) := by
    rw [map_add, map_smul, map_sub, ← e1, ← e2]
    simp only [← map_sub, ← map_smul, ← map_add]
  rw [e4, g.symm_apply_apply] at e3
  have e5 := congrArg (W.condL (W.one W.cell)) e3
  rw [mL H.sh.1, mL H.sh.1] at e5
  have h4 := val_le (X.e y) h3
  rw [← e5, map_add, map_smul, map_sub, X.yes hy, X.no hy, smul_eq_mul] at h4
  linarith

theorem Good.surj (H : Good W g h b) (X : W.Exact) {z : W.V} (hz : W.Sharp z) :
    ∃ y, W.Sharp y ∧ A g b y = z := by
  refine ⟨A g.symm b z, H.symm.sharp X hz, ?_⟩
  rw [A, ← (H.symm.spec hz.1).2, g.apply_symm_apply, mL H.sh.1]

theorem Good.centre (H : Good W g h b) (X : W.Exact) : A g b X.c = X.c := by
  by_contra hne
  have hc := c_mem X H.sh
  have hA := (H.spec hc).1
  obtain ⟨s, hs, hz⟩ := ray X (v := X.c - A g b X.c) H.sh (fun h => hne (sub_eq_zero.1 h).symm)
    (by rw [map_sub, W.Ω_unit hc, W.Ω_unit hA, sub_self])
  obtain ⟨y, hy, e⟩ := H.surj X hz
  have h1 := (H.spec (X.opp_sharp hy).1).1
  rw [A_sub, e] at h1
  have h2 := W.val_nonneg (X.e (X.c + s • (X.c - A g b X.c))) h1
  have h3 := X.yes hz
  have h4 := half X hz
  generalize W.val (X.e (X.c + s • (X.c - A g b X.c))) = L at h2 h3 h4
  rw [map_sub, h3, map_smul, smul_eq_mul] at h2
  rw [map_add, map_smul, map_sub, h4, smul_eq_mul] at h3
  nlinarith

theorem Good.opp (H : Good W g h b) (X : W.Exact) (y : W.V) :
    A g b ((2:ℝ) • X.c - y) = (2:ℝ) • X.c - A g b y := by rw [A_sub, H.centre X]

theorem zeroq (X : W.Exact) {a b1 b2 y : W.V} (ha : W.Sharp a) (gm : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (hb : b1 + b2 = (2:ℝ) • X.c) (hy : y ∈ W.K) (h f : W.Read W.cell)
    (H1 : W.val h (W.condR f (g (W.prod b1 y))) = 0) (H2 : W.val h (W.condR f (g (W.prod b2 y))) = 0)
    {x : W.V} (hx : x ∈ W.K) : W.val h (W.condR f (g (W.prod x y))) = 0 := by
  have nn : ∀ x ∈ W.K, 0 ≤ W.val h (W.condR f (g (W.prod x y))) := fun x hx => by
    rw [← W.val_joint]; exact W.val_nonneg _ ((gm _).2 (W.prod_mem hx hy))
  have h1 := nn x hx
  have h2 := nn _ (refl_mem X ha hx)
  rw [← hb] at h2
  simp only [map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply, H1, H2] at h2
  linarith

theorem colR {Y : W.P} (hY : Y ∈ W.Ω (W.comp W.cell W.cell)) (h f : W.Read W.cell) {b2 : W.V}
    (z : W.val h (W.condR f Y) = 0) (only : ∀ x ∈ W.K, W.val h x = 0 → x = b2) :
    W.condR f Y = W.val f (W.condL (W.one _) Y) • b2 := by
  obtain ⟨p, -, y, hy, e⟩ := W.condR_mem f hY
  rw [W.val_joint', W.val_one, e, map_smul, W.Ω_unit hy, smul_eq_mul, mul_one]
  rw [e, map_smul, smul_eq_mul] at z
  rcases mul_eq_zero.1 z with h0 | h0
  · rw [h0, zero_smul, zero_smul]
  · rw [only y hy h0]

theorem colL {Y : W.P} (hY : Y ∈ W.Ω (W.comp W.cell W.cell)) (h f : W.Read W.cell) {z : W.V}
    (z0 : W.val h (W.condR f Y) = 0) (only : ∀ x ∈ W.K, W.val f x = 0 → x = z) :
    W.condL h Y = W.val h (W.condR (W.one _) Y) • z := by
  obtain ⟨p, -, y, hy, e⟩ := W.condL_mem h hY
  rw [← W.val_joint', W.val_one, e, map_smul, W.Ω_unit hy, smul_eq_mul, mul_one]
  rw [← W.val_joint', e, map_smul, smul_eq_mul] at z0
  rcases mul_eq_zero.1 z0 with h0 | h0
  · rw [h0, zero_smul, zero_smul]
  · rw [only y hy h0]

theorem compl_zero (r : W.Read W.cell) {x : W.V} (hx : x ∈ W.K) :
    W.val (W.compl r) x = 1 - W.val r x := by
  rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]

/-- **Theorem B.** If the contact with an evenly mixed recorder leaves a trace in the joint one-cell
readings, some sharp start of the recorder is blank. -/
theorem blank_of_trace (X : W.Exact) (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a)
    (gm : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (keep : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x))
    {r : W.V} (hr : W.Sharp r) (f : W.Read W.cell)
    (ry : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1)
    (rn : W.val f (W.condL (W.one _) (g (W.prod ((2:ℝ) • X.c - a) r))) = 0)
    (tr : ∃ x ∈ W.K, ∃ e f' : W.Read W.cell, W.val e (W.condR f' (g (W.prod x X.c))) ≠
      W.val e (W.condR f' (g (W.prod
        (W.val (X.e a) x • a + (1 - W.val (X.e a) x) • ((2:ℝ) • X.c - a)) X.c)))) :
    ∃ w, W.Sharp w ∧ W.condL (W.one _) (g (W.prod a w)) =
      W.condL (W.one _) (g (W.prod ((2:ℝ) • X.c - a) w)) := by
  set a' := (2:ℝ) • X.c - a with ha'
  have hs' : W.Sharp a' := X.opp_sharp ha
  have G : Good W g (X.e a) a := ⟨hU, gm, keep, ha, fun x hx e => X.yes_only ha x hx (by rw [e, X.yes ha])⟩
  have G' : Good W g (X.e a) a' := ⟨hU, gm, keep, hs', fun x hx e => X.no_only ha x hx (by rw [e, X.no ha])⟩
  have sum1 : a + a' = (2:ℝ) • X.c := by rw [ha']; module
  have sum2 : a' + a = (2:ℝ) • X.c := by rw [ha']; module
  have ca : W.val (W.compl (X.e a)) a = 0 := by rw [compl_zero _ ha.1, X.yes ha, sub_self]
  have only' : ∀ x ∈ W.K, W.val (W.compl (X.e a)) x = 0 → x = a := fun x hx e =>
    X.yes_only ha x hx (by rw [compl_zero _ hx] at e; linarith)
  have ez : ∀ {z}, W.Sharp z → ∀ x ∈ W.K, W.val (W.compl (X.e z)) x = 0 → x = z := fun hz x hx e =>
    X.yes_only hz x hx (by rw [compl_zero _ hx] at e; linarith)
  have cz : ∀ {z}, W.Sharp z → W.val (W.compl (X.e z)) z = 0 := fun hz => by
    rw [compl_zero _ hz.1, X.yes hz, sub_self]
  -- the branch of `a` and the branch of `a'`
  have q1 : ∀ {y}, y ∈ W.K → ∀ k : W.Read W.cell, W.val k (A g a y) = 0 → ∀ x ∈ W.K,
      W.val (X.e a) (W.condR k (g (W.prod x y))) = 0 := fun hy k hk x hx =>
    zeroq X ha gm sum1 hy _ k (by rw [(G.spec hy).2, W.condR_prod, hk, zero_smul, map_zero])
      (by rw [(G'.spec hy).2, W.condR_prod, map_smul, X.no ha, smul_zero]) hx
  have q2 : ∀ {y}, y ∈ W.K → ∀ k : W.Read W.cell, W.val k (A g a' y) = 0 → ∀ x ∈ W.K,
      W.val (W.compl (X.e a)) (W.condR k (g (W.prod x y))) = 0 := fun hy k hk x hx =>
    zeroq X ha gm sum2 hy _ k (by rw [(G'.spec hy).2, W.condR_prod, hk, zero_smul, map_zero])
      (by rw [(G.spec hy).2, W.condR_prod, map_smul, ca, smul_zero]) hx
  have marg : ∀ {y}, W.Sharp y → ∀ x ∈ W.K, W.condL (W.one _) (g (W.prod x y)) =
      W.val (X.e a) x • A g a y + W.val (W.compl (X.e a)) x • A g a' y := by
    intro y hy x hx
    have m0 := W.prod_mem hx hy.1
    have m := (gm _).2 m0
    have h1 := colL m _ _ (q1 hy.1 _ (cz (G.sharp X hy)) x hx) (ez (G.sharp X hy))
    have h2 := colL m _ _ (q2 hy.1 _ (cz (G'.sharp X hy)) x hx) (ez (G'.sharp X hy))
    rw [keep _ m0, mR hy.1] at h1
    rw [compl_zero _ (W.condR_one_mem m), keep _ m0, mR hy.1, W.condL_compl, h1] at h2
    rw [compl_zero _ hx, ← h2]; module
  obtain ⟨x, hx, e, f', tr⟩ := tr
  set x2 := W.val (X.e a) x • a + (1 - W.val (X.e a) x) • a' with hx2d
  have hx2 : x2 ∈ W.K := W.Ω_convex _ ha.1 hs'.1 (W.val_nonneg _ hx) (by linarith [val_le (X.e a) hx]) (by ring)
  have ex : W.val (X.e a) x2 = W.val (X.e a) x := by
    rw [hx2d, map_add, map_smul, map_smul, X.yes ha, X.no ha]; simp
  have kill : ∀ {y}, W.Sharp y → ∀ k : W.Read W.cell, (W.val k (A g a y) = 0 ∨ W.val k (A g a' y) = 0) →
      W.condR k (g (W.prod (x - x2) y)) = 0 := by
    intro y hy k hk
    have mm : W.condL (W.one _) (g (W.prod x y)) = W.condL (W.one _) (g (W.prod x2 y)) := by
      rw [marg hy x hx, marg hy x2 hx2, compl_zero _ hx, compl_zero _ hx2, ex]
    have m1 := (gm _).2 (W.prod_mem hx hy.1)
    have m2 := (gm _).2 (W.prod_mem hx2 hy.1)
    rw [map_sub, LinearMap.sub_apply, map_sub, map_sub, sub_eq_zero]
    rcases hk with hk | hk
    · rw [colR m1 _ k (q1 hy.1 k hk x hx) (X.no_only ha), colR m2 _ k (q1 hy.1 k hk x2 hx2) (X.no_only ha), mm]
    · rw [colR m1 _ k (q2 hy.1 k hk x hx) only', colR m2 _ k (q2 hy.1 k hk x2 hx2) only', mm]
  have two : ∀ (k : W.Read W.cell) (y : W.V), (2:ℝ) • W.condR k (g (W.prod (x - x2) X.c)) =
      W.condR k (g (W.prod (x - x2) y)) + W.condR k (g (W.prod (x - x2) ((2:ℝ) • X.c - y))) := by
    intro k y
    rw [map_sub (W.prod (x - x2)), map_smul, map_sub g, map_smul, map_sub (W.condR k), map_smul]; module
  have tot : ∀ (k : W.Read W.cell) (Y : W.P), W.condR k Y = 0 → W.condR (W.compl k) Y = 0 →
      W.condR (W.one _) Y = 0 := by
    intro k Y h1 h2; rw [W.condR_compl, h1, sub_zero] at h2; exact h2
  -- nothing is left on the cell alone
  have marg0 : W.condR (W.one _) (g (W.prod (x - x2) X.c)) = 0 := by
    have hA := (G.spec hr.1).1
    have hA' := (G'.spec hr.1).1
    have ry' : W.val f (A g a r) = 1 := ry
    have rn' : W.val f (A g a' r) = 0 := rn
    have p1 := W.val_nonneg f (refl_mem X ha hA)
    have p2 := val_le f (refl_mem X ha hA')
    rw [map_sub, map_smul, smul_eq_mul, ry'] at p1
    rw [map_sub, map_smul, smul_eq_mul, rn'] at p2
    have hro := X.opp_sharp hr
    have o1 : W.val f (A g a ((2:ℝ) • X.c - r)) = 0 := by
      rw [G.opp X, map_sub, map_smul, smul_eq_mul, ry']; linarith
    have o2 : W.val f (A g a' ((2:ℝ) • X.c - r)) = 1 := by
      rw [G'.opp X, map_sub, map_smul, smul_eq_mul, rn']; linarith
    have t1 := tot f _ (kill hr f (.inr rn')) (kill hr (W.compl f) (.inl (by rw [compl_zero _ hA, ry', sub_self])))
    have t2 := tot f _ (kill hro f (.inl o1))
      (kill hro (W.compl f) (.inr (by rw [compl_zero _ (G'.spec hro.1).1, o2, sub_self])))
    have := two (W.one _) r
    rw [t1, t2, add_zero] at this
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero
  -- the direction of the trace
  set v := W.condL e (g (W.prod (x - x2) X.c)) with hvd
  have hv0 : v ≠ 0 := by
    intro h0
    apply tr
    have : W.val f' v = 0 := by rw [h0, map_zero]
    rw [hvd, W.val_joint', map_sub, LinearMap.sub_apply, map_sub, map_sub, map_sub, sub_eq_zero] at this
    exact this
  have hvu : W.u _ v = 0 := by rw [← W.val_one, hvd, W.val_joint', marg0, map_zero]
  obtain ⟨t, ht, hz⟩ := ray X ha hv0 hvu
  obtain ⟨y, hy, ey⟩ := G.surj X hz
  refine ⟨y, hy, ?_⟩
  change A g a y = A g a' y
  have hz2 := G'.sharp X hy
  have hyo := X.opp_sharp hy
  have k1 := kill hy _ (.inl (cz (G.sharp X hy)))
  have k2 := kill hy _ (.inr (cz hz2))
  have k3 := kill hyo (X.e (A g a y)) (.inl (by rw [G.opp X]; exact X.no (G.sharp X hy)))
  have k4 := kill hyo (X.e (A g a' y)) (.inr (by rw [G'.opp X]; exact X.no hz2))
  have s1 := two (X.e (A g a y)) y
  have s2 := two (X.e (A g a' y)) y
  rw [W.condR_compl, sub_eq_zero] at k1 k2
  rw [k3, ← k1, k2, add_zero] at s1
  rw [k4, add_zero, ← s1] at s2
  have s3 := smul_right_injective W.V (two_ne_zero (α := ℝ)) s2
  have s4 : W.val (X.e (A g a' y)) v = W.val (X.e (A g a y)) v := by
    rw [hvd, W.val_joint', W.val_joint']; exact congrArg _ s3
  have f1 := X.yes (G.sharp X hy)
  have f2 : W.val (X.e (A g a' y)) (A g a y) = W.val (X.e (A g a y)) (A g a y) := by
    conv_lhs => rw [ey]
    conv_rhs => arg 2; rw [ey]
    rw [map_add, map_add, map_smul, map_smul, s4, half X hz2, half X (G.sharp X hy)]
  exact X.yes_only hz2 _ (G.sharp X hy).1 (by rw [f2, f1])

/-- Corollary: if joint one-cell readings tell all pair states apart, a one-to-one recording contact
has a sharp blank start. The hypothesis `not_segment` is where the classical bit drops out. -/
theorem blank_of_local (X : W.Exact) (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a)
    (gm : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (keep : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x))
    {r : W.V} (hr : W.Sharp r) (f : W.Read W.cell)
    (ry : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1)
    (rn : W.val f (W.condL (W.one _) (g (W.prod ((2:ℝ) • X.c - a) r))) = 0)
    (LT : ∀ p ∈ W.Ω (W.comp W.cell W.cell), ∀ q ∈ W.Ω (W.comp W.cell W.cell),
      (∀ e f : W.Read W.cell, W.val e (W.condR f p) = W.val e (W.condR f q)) → p = q) :
    ∃ w, W.Sharp w ∧ W.condL (W.one _) (g (W.prod a w)) =
      W.condL (W.one _) (g (W.prod ((2:ℝ) • X.c - a) w)) := by
  apply blank_of_trace X hU ha gm keep hr f ry rn
  by_contra hno
  push Not at hno
  have hc := c_mem X ha
  have hseg : segment ℝ a ((2:ℝ) • X.c - a) ⊆ W.K :=
    (W.Ω_convex W.cell).segment_subset ha.1 (X.opp_sharp ha).1
  apply X.not_segment a ((2:ℝ) • X.c - a)
  refine Set.Subset.antisymm (fun x hx => ?_) hseg
  have h2 : W.val (X.e a) x • a + (1 - W.val (X.e a) x) • ((2:ℝ) • X.c - a) ∈ segment ℝ a ((2:ℝ) • X.c - a) :=
    ⟨_, _, W.val_nonneg _ hx, by linarith [val_le (X.e a) hx], by ring, rfl⟩
  have h3 := LT _ ((gm _).2 (W.prod_mem hx hc)) _ ((gm _).2 (W.prod_mem (hseg h2) hc)) (hno x hx)
  have h4 := congrArg (W.condR (W.one W.cell)) (g.injective h3)
  rw [mR hc, mR hc] at h4
  rw [h4]; exact h2

end OIBridge.Cells.Blank
#print axioms OIBridge.Cells.Blank.blank_of_trace
#print axioms OIBridge.Cells.Blank.blank_of_local
