p='CellsDim.lean'; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1,(a,s.count(a)); s=s.replace(a,b)
rep("simp only [map_add, W.condL_prod, rd s hs] at h7","simp only [map_add, W.condL_prod, rd s hs, Fin.reduceEq, reduceIte] at h7")
rep("    simpa [inner_sub_left, real_inner_smul_left, he] using congrArg (inner ℝ · (e 1)) h\n",
"    have h1 := congrArg (inner ℝ · (e 1)) h\n    simp only [inner_sub_left, real_inner_smul_left, he, inner_zero_left] at h1\n    simpa using h1\n")
i=s.index("  have h3 : L (W.prod (C.pt 1 (e 0)) X.c) = (1/2"); j=s.index("  rw [Lc, out hq, out (X.opp_sharp hq)] at h3")
s=s[:i]+'''  have cT : X.c = (1/2 : ℝ) • T q + (1/2 : ℝ) • T (X.opp q) := by
    conv_lhs => rw [← Tc, show X.c = (1/2 : ℝ) • q + (1/2 : ℝ) • X.opp q by module]
    rw [map_add, map_smul, map_smul]
  have h3 : L (W.prod (C.pt 1 (e 0)) X.c) = (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T q)) +
      (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T (X.opp q))) := by
    conv_lhs => rw [cT]
    rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul]
'''+s[j:]
i=s.index("  have h5 : C.pt 1 (e 0) = R"); j=s.index("include Gs hU in\n/-- **Two or three numbers.** -/")
s=s[:i]+'''  have h6 := congrArg (fun t => inner ℝ (C.vec t) (e 0)) h4
  simp only [map_add, map_sub, map_smul, inner_add_left, inner_sub_left, real_inner_smul_left, R0, C.vec_pt, he,
    reduceIte] at h6
  linarith

'''+s[j:]
open(p,'w').write(s)
