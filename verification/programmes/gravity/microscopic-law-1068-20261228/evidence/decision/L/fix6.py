p='RandomStarts.lean'; s=open(p).read()
def r(a,b,n=1):
    global s
    assert s.count(a)==n,(a,s.count(a)); s=s.replace(a,b)
r("""      rw [← finprod_comp_equiv (Equiv.addRight (hop l))]
      refine finprod_congr fun n => ?_""","""      refine Eq.trans ?_ (finprod_comp_equiv (Equiv.addRight (hop l))
        (f := fun n => w n (y (n + hop (l.1, !l.2)))))
      refine finprod_congr fun n => ?_""")
r("def pairing","noncomputable def pairing")
r("""      rw [add_sub_cancel_right, hw s n, hy s n, sub_eq_add_neg, AddChar.add_apply, AddChar.neg_apply,
        AddChar.sum_apply, neg_sub, sub_eq_add_neg, ← Finset.sum_neg_distrib,
        AddChar.map_add_eq_mul, ac_sum]
      ring""","""      have e1 : (∑ l, w s (n + hop l) - w (s - 1) n) (y s n) =
          (∏ l, w s (n + hop l) (y s n)) * w (s - 1) n (-y s n) := by
        rw [sub_eq_add_neg (∑ l, w s (n + hop l)), AddChar.add_apply, AddChar.neg_apply,
          AddChar.sum_apply]
      have e2 : w s n (-(∑ l, y s (n + hop l) - y (s - 1) n)) =
          w s n (y (s - 1) n) * ∏ l, w s n (-y s (n + hop l)) := by
        rw [neg_sub, sub_eq_add_neg (y (s - 1) n), ← Finset.sum_neg_distrib,
          AddChar.map_add_eq_mul, ac_sum]
      rw [add_sub_cancel_right, hw s n, hy s n, e1, e2]
      ring""")
r("(f := fun i => g i)","(f := fun i : (hS (-T)).toFinset => g i)")
r("empty => simpa using tendsto_const_nhds","empty => simp")
open(p,'w').write(s)
