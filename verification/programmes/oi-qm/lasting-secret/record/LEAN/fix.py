s=open('Alike.lean').read()
def r(a,b,n=1):
    global s
    assert s.count(a)==n,(a,s.count(a)); s=s.replace(a,b)
r("deriving DecidableEq, Fintype\n","deriving DecidableEq\ninstance : Fintype Three := ⟨{.x, .p, .y}, by intro a; cases a <;> decide⟩\n")
r("(have := z _ _ (by decide +kernel : (_, _) ∉ _); unfold avg cell; rw [this]; simp; done)","(unfold avg; rw [z]; · simp [cell]\n       · decide)")
r("intro a; dsimp only; split_ifs","intro a; try dsimp only\n    split_ifs",2)
r("all_goals simp [Fintype.sum_prod_type, s]; norm_num","all_goals (simp [Fintype.sum_prod_type, s] <;> norm_num)")
r("  all_goals simp [s]\n","  all_goals simp [Fintype.sum_prod_type, s]\n")
r("def half (d","noncomputable def half (d")
open('Alike.lean','w').write(s)
