"""Writes Weak.lean: C1's Chain.lean with the second face asked only as a count on one body and the helper.
Removed: half turns T, `st`, `xt`, and the three laws `nothing`, `half`, `turned` (two of them equations between whole preparations). Added: `face2`. Only the proof of `g_fit` changes."""
import re
s=open('../C1/Chain.lean').read()
def cut(s,a,b): i=s.index(a); j=s.index(b,i); return s[:i]+s[j:]
s=s.replace("namespace Chain","namespace Weak").replace("end Chain","end Weak")
s=s.replace("/-- half turn of body b about letter A; quarter turn of body 1 about Z -/\n  T : Body → Ax → V → V\n","/-- quarter turn of body 1 about Z -/\n")
s=cut(s,"  st : ∀ b b'","  sf :"); s=cut(s,"  xt :","  -- a fresh helper")
i=s.index("  /-- second face:"); j=s.index("  /-- the quarter turn, for body 1 alone")
s=s[:i]+'''  /-- second face, first half: reading the helper's second letter shows no order with the contact -/
  xk : ∀ b A e v, HX e (K b A v) = K b A (HX e v)
  /-- second face, second half, as a **count on one body and the helper**: helper settled "+" in its second letter, the other letters of the body answer as before; settled "−", reversed -/
  face2 : ∀ b A B, B ≠ A → ∀ e a v, N (S b B a (K b A (HX e v))) = N (S b B (a ^^ e) (HX e v))
'''+s[j:]
i=s.index("    have hf : B.K"); j=s.index("    simp only [two, G, Helper.Kit.cmp, kit]",i)
s=s[:i]+'''    have st (e a b w) : N (B.S (i1 p) C a (B.S (i2 p) C b (B.K (i2 p) A (B.K (i1 p) A (B.HX e w))))) = N (B.HX e (B.S (i1 p) C (a ^^ e) (B.S (i2 p) C (b ^^ e) w))) := by
      rw [B.ss _ _ (n12 p), B.sk _ _ (n12 p), ← B.xk, B.sx, B.face2 _ _ _ h, B.sx, B.ss _ _ (n12 p).symm, B.sk _ _ (n12 p).symm, ← B.sx, B.xk, B.face2 _ _ _ h, B.sx]
'''+s[j:]
s=s.replace("    simp only [← B.sx, B.xk]\n    rw [hf, ht, tt]\n","    simp only [← B.sx, B.xk]\n    rw [st, st]; simp [B.sx]\n")
open('Weak.lean','w').write(s)
