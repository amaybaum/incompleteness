def rep(s,a,b):
    assert s.count(a)==1,(a,s.count(a)); return s.replace(a,b)
p='CellsStrong.lean'; s=open(p).read()
s=rep(s,"import OIBridge.CellsDim\n","import OIBridge.CellsDim\nimport OIBridge.CellsBlank\n")
i=s.index("/-- a small step from the centre"); j=s.index("section\nvariable {g : W.P")
s=s[:i]+'''/-- a direction on which every sharp question gives nothing is zero -/
theorem sep (X : W.Exact) {v : W.V} (hu : W.u _ v = 0) (h : ∀ y, W.Sharp y → W.val (X.e y) v = 0) :
    v = 0 := by
  by_contra hne
  obtain ⟨a, ha⟩ := X.exists_sharp
  obtain ⟨t, -, hs⟩ := Blank.ray X ha hne hu
  have h1 := X.yes hs
  rw [map_add, map_smul, h _ hs, Blank.half X hs] at h1; norm_num at h1

/-- a reading that tells two sharp states apart with certainty: they are opposite -/
theorem opposite {f : W.Read W.cell} {p q : W.V} (hp : W.Sharp p) (hq : W.Sharp q)
    (h1 : W.val f p = 1) (h0 : W.val f q = 0) : q = X.opp p := by
  have hp' := (X.opp_sharp hp).1
  have hc : W.val f X.c = 1 / 2 := by
    have a1 := W.val_nonneg f hp'
    have a2 := val_le_one f (X.opp_sharp hq).1
    simp only [map_sub, map_smul, smul_eq_mul, h1, h0] at a1 a2
    linarith
  exact Exact.zero_unique (X := X) (fun x hx => W.val_nonneg f hx) (by rw [hc]; norm_num) hq.1 hp' h0
    (by simp only [map_sub, map_smul, smul_eq_mul, h1, hc]; norm_num)

'''+s[j:]
s=rep(s,"(by rw [show W.val (X.e a) _ = 0 from (never hy f f1 f0 x hx).1, sub_zero])","(sub_eq_self.2 (never hy f f1 f0 x hx).1)")
s=rep(s,'''(cu _ _).trans (by rw [show W.val (X.e y) _ = 0 from (W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).2, sub_zero])) n''','''(cu _ _).trans (sub_eq_self.2 ((W.val_joint' _ _ _).trans
        (never hy.1 _ (X.yes hy) (X.no hy) x hx).2))) n''')
s=rep(s,"⟨a, ha.1, p, ps.1, rfl⟩)\n      (subset_convexHull ℝ _ ⟨_, ha'.1, _, (X.opp_sharp ps).1, rfl⟩)","(show _ from ⟨a, ha.1, p, ps.1, rfl⟩))\n      (subset_convexHull ℝ _ (show _ from ⟨_, ha'.1, _, (X.opp_sharp ps).1, rfl⟩))")
s=rep(s,"  · exact (convex_convexHull ℝ _) (subset","  · have hull : ∀ {p q}, p ∈ W.K → q ∈ W.K → W.prod p q ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} :=\n      fun hp hq => subset_convexHull ℝ _ ⟨_, hp, _, hq, rfl⟩\n    exact convex_convexHull ℝ _ (subset")
i=s.index("    exact convex_convexHull ℝ _ (subset"); j=s.index("  · rw [key, map_add, W.val_joint e f",i)
s=s[:i]+"    exact convex_convexHull ℝ _ (hull ha.1 ps.1) (hull ha'.1 (X.opp_sharp ps).1) t0 (by linarith) (by ring)\n"+s[j:]
s=rep(s,"  · have hull : ∀ {p q}, p ∈ W.K → q ∈ W.K → W.prod p q ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} :=\n      fun","  · have hull : ∀ {p q}, p ∈ W.K → q ∈ W.K →\n        W.prod p q ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} := fun")
# laws and their inverses keep both ends
i=s.index("  have ky : ∀ x ∈ W.Ω _, margL x = a →"); j=s.index("  -- symmetries of a cell made by the contact")
s=s[:i]+'''  have Gs : ∀ x, G.g.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← G.g_mem]; simp
  have ends : ∀ {h : W.P ≃ₗ[ℝ] W.P}, (∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _) →
      (∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (h x)) = W.val (X.e a) (margL x)) →
      (∀ x ∈ W.Ω _, margL x = a → margL (h x) = a) ∧
        ∀ x ∈ W.Ω _, margL x = X.opp a → margL (h x) = X.opp a := fun hm hk =>
    ⟨fun x hx h => X.yes_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h, X.yes ha]),
      fun x hx h => X.no_only ha _ (W.condR_one_mem ((hm x).2 hx)) (by rw [hk x hx, h]; exact X.no ha)⟩
  obtain ⟨ky, kn⟩ := ends G.g_mem G.keeps
  obtain ⟨ky', kn'⟩ := ends Gs fun x hx => by have := G.keeps _ ((Gs x).2 hx); simpa using this.symm
'''+s[j:]
open(p,'w').write(s)
p='CellsTwo.lean'; s=open(p).read()
i=s.index("theorem beside_inj"); j=s.index("/-- **A reversing contact without a blank")
s=s[:i]+s[j:]
open(p,'w').write(s)
