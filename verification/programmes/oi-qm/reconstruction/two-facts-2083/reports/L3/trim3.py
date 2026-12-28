def rep(s,a,b):
    assert s.count(a)==1,(a,s.count(a)); return s.replace(a,b)
p='CellsCounting.lean'; s=open(p).read()
s=rep(s,"(W.prod (dr C e) X.c), B (W.prod X.c (dr C e)) (W.prod X.c (dr C e)), _, rfl,\n    fun","(W.prod (dr C e) X.c),\n    B (W.prod X.c (dr C e)) (W.prod X.c (dr C e)), _, rfl, fun")
s=rep(s,"  have h1 := iso_form C (B.compl₁₂ ((W.prod (s := W.cell) (t := W.cell)).flip y) (","  have h1 := iso_form C (B.compl₁₂ ((W.prod (s := W.cell) (t := W.cell)).flip y)\n    (")
s=rep(s,"(by simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply])","(by simp [map_add, map_smul])")
i=s.index("    have w1 : W.u _ (Ta K.r - X.c) = 0"); j=s.index("    have q4 := C.vec_opp a")
s=s[:i]+'''    have dir : ∀ {y}, W.Sharp y → W.u _ (y - X.c) = 0 ∧ C.vec (y - X.c) = C.vec y := fun h =>
      ⟨by rw [map_sub, W.Ω_unit h.1, X.u_c, sub_self], by rw [map_sub, C.vec_c, sub_zero]⟩
    obtain ⟨⟨w1, q1⟩, ⟨w2, q2⟩, w3, q3⟩ := And.intro (dir sa) (And.intro (dir sb) (dir K.r_sharp))
'''+s[j:]
s=rep(s,"gr, w1, w2, w3, q1, q2, q3, q4, X.u_c, C.vec_c,\n      ua,","gr, w1, w2, w3, q1, q2, q3,\n      q4, X.u_c, C.vec_c, ua,")
s=rep(s,"    have u3 := W.Ω_unit K.r_sharp.1\n","")
s=rep(s,"LinearMap.smul_apply, gr, u_dr, vec_dr, uz, uz',\n      X.u_c,","LinearMap.smul_apply,\n      gr, u_dr, vec_dr, uz, uz', X.u_c,")
s=rep(s,"      l * (inner ℝ (C.vec A0) (C.vec A0') + ∑ j, (W.u _ (A j) * W.u _ (A' j) + inner","      l * (inner ℝ (C.vec A0) (C.vec A0') +\n        ∑ j, (W.u _ (A j) * W.u _ (A' j) + inner")
s=rep(s,"  have r1 : ∀ i j, inner ℝ (C.vec (A j)) (rho (n i) (C.vec (A j))) = t j * t j * (2 * (if j = i then 1 else 0) - 1) := by\n    intro i j\n","  have r1 : ∀ i j, inner ℝ (C.vec (A j)) (rho (n i) (C.vec (A j))) =\n      t j * t j * (2 * (if j = i then 1 else 0) - 1) := fun i j => by\n")
s=rep(s,"  have k0 : l0 + 3 * l = l0 + l * (inner ℝ (C.vec A0) (C.vec A0) + ∑ j,","  have k0 : l0 + 3 * l = l0 + l * (inner ℝ (C.vec A0) (C.vec A0) +\n      ∑ j,")
open(p,'w').write(s)
p='CellsHiddenPair.lean'; s=open(p).read()
s=rep(s,"∧ ∀ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) → ∀ x y,","∧\n    ∀ L : W.E s ≃ₗ[ℝ] W.E s, (∀ x, L x ∈ W.Ω s ↔ x ∈ W.Ω s) → ∀ x y,")
s=rep(s,"fun x y => ?_, fun x => ?_, fun x h => ?_, fun L hL x y => ?_⟩\n","fun x y => ?_,\n    fun x => ?_, fun x h => ?_, fun L hL x y => ?_⟩\n")
s=rep(s,"      have : 2 * (‖v + e‖⁻¹ * inner ℝ v (v + e)) * ‖v + e‖⁻¹ = 1 := by\n        have : 2 * (‖v + e‖⁻¹ * inner ℝ v (v + e)) * ‖v + e‖⁻¹ = (2 * inner ℝ v (v + e)) * (‖v + e‖⁻¹ * ‖v + e‖⁻¹) := by ring\n        rw [this, ← h2]; field_simp\n","      have : 2 * (‖v + e‖⁻¹ * inner ℝ v (v + e)) * ‖v + e‖⁻¹ = 1 := by\n        field_simp; linarith\n")
i=s.index("  have a1' : ∀ v, f (dr C v) X.c = 0"); j=s.index("  have a2 : ∀ α v")
assert "  have a1 : ∀ v, f X.c (dr C v) = 0" in s
open(p,'w').write(s)
p='CellsLinksModel.lean'; s=open(p).read()
for k in ("k0","pl"):
    s=rep(s,"pair (ι := Fin 2) %s p := congrArg"%k,"pair (ι := Fin 2) %s p :=\n  congrArg"%k)
open(p,'w').write(s)
