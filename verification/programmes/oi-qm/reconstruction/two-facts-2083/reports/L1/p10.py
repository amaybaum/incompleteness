p='L1/body.txt'
s=open(p).read()
def r(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a); s=s.replace(a,b)
r("""lim_through U (W.val (X.e a) ∘ₗ W.condR (s := W.cell) (t := W.cell) (W.one _) ∘ₗ
        W.condR (s := Tree.two.sys W) (t := W.cell) (W.one _)) (n1 z)
""","""((W.val (X.e a)).continuous_of_finiteDimensional.tendsto _).comp (lim_through U
        (W.condR (s := W.cell) (t := W.cell) (W.one _) ∘ₗ W.condR (s := Tree.two.sys W) (t := W.cell) (W.one _)) (n1 z))
""")
r("variable (X : W.Exact) (hU : W.Unlinked)\ninclude X hU\n\n/-- If the contact leaves","variable (X : W.Exact) (hU : W.Unlinked)\ninclude hU\n\n/-- If the contact leaves")
r("omit X hU in\n/-- a law of one","omit hU in\n/-- a law of one")
r("theorem c2_L0","include X\ntheorem c2_L0")
s=s.replace("Law.act X hU C","Law.act hU C")
open(p,'w').write(s)
