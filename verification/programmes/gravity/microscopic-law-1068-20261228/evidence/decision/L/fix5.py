p='SpreadsForever.lean'; s=open(p).read()
def r(a,b,n=1):
    global s
    assert s.count(a)==n,(a,s.count(a)); s=s.replace(a,b)
r("""  obtain ⟨m, hm⟩ : ∃ m, p = m + 1 := ⟨p - 1, by have := (Fact.out : p.Prime).pos; omega⟩
""","")
r("""    rw [hm, pow_succ, map_mul,""","""    have h4 : e ^ p = e ^ (p - 1) * e := by
      rw [← pow_succ, Nat.sub_add_cancel (Fact.out : p.Prime).one_le]
    rw [h4, map_mul,""")
r("  ne := by simpa using ne_at (child h.run r s) 0 hne","""  ne := by
    have h1 := ne_at (child h.run r s) 0 hne
    rw [zero_sub] at h1
    exact h1""")
r("""  rw [← Set.ncard_image_of_injective _ (inj hp s), ← Set.ncard_image_of_injective _ (inj hp s'),
""","""  rw [← Set.ncard_image_of_injective {n | ch p v r s t n ≠ 0} (inj hp s),
    ← Set.ncard_image_of_injective {n | ch p v r s' t n ≠ 0} (inj hp s'),
""")
r("∃ A' B', |B' - A'| ≤ 26 * C + 25 ∧","∃ A' B' : ℤ, |B' - A'| ≤ 26 * (C : ℤ) + 25 ∧")
r("rw [Int.abs_eq_natAbs]; push_cast; omega","rw [Int.abs_eq_natAbs]; omega")
r("val_finset_sum","val_finsetSum")
open(p,'w').write(s)
