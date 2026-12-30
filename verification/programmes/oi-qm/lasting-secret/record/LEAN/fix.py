s=open('Note.lean').read()
def r(a,b):
    global s
    assert s.count(a)==1,(a,s.count(a)); s=s.replace(a,b)
r("""    simp only [copy, turn]
    cases d (g true z) <;> cases d (t (g true z)) <;> cases d (g false z) <;> cases d (t (g false z)) <;>
      cases s true z <;> cases s false z <;> norm_num [sgn]
""","""    exact cell (d (g true z)) (d (t (g true z))) (d (g false z)) (d (t (g false z))) (s true z) (s false z)
""")
r("/-- **S - 2 is at most twice","""theorem cell : ∀ b0 b1 c0 c1 s1 s0 : Bool, (0 : ℚ) ≤ 2
    + 2 * ((if xor (xor false b0) b1 = true then 1 else 0) - (if xor (xor false c0) c1 = true then 1 else 0))
    - (sgn s1 * sgn b0 - sgn s1 * sgn b1 + sgn s0 * sgn c0 + sgn s0 * sgn c1) := by decide +kernel

/-- **S - 2 is at most twice""")
r("    exact sum_congr rfl fun z _ => by simp only [mul_ite, mul_one, mul_zero]; rw [sum_ite_eq]; simp\n",
"    exact sum_congr rfl fun z _ => by rw [← mul_sum, sum_ite_eq, if_pos (mem_univ _), mul_one]\n")
open('Note.lean','w').write(s)
