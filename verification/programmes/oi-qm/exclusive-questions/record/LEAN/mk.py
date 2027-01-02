import json
c = json.load(open('cert_4_3_2.json')); n = 64
g = lambda v: "[" + ",".join(map(str, v)) + "]"
d = lambda name, a: f'def {name} : State (Box 4) (ZMod 3) := (tab {g(a[:n])},\n  tab {g(a[n:])})\n'
new = '''
/-! ## Control 3: the same for the additive rule itself (closed lattice 4 x 4 x 4, q = 3, two steps), inside the class "one digit known per cell"
In ONE run x is given by two regions without a common cell, and p is given by two regions without a common cell. The x-regions overlap the p-regions. -/
section overlap
variable (N : (V → K) →ₗ[K] (V → K)) (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : V → Option Bool) (t : ℕ)
include sym
/-- a start `a` whose later content lies in `R`, and which differs from `e` only by partners of known digits, is a way to read `pair e` in `R` -/
theorem reads_of (a e : State V K) (R : Set V) (off : ∀ n, n ∉ R → (run N t a).1 n = 0 ∧ (run N t a).2 n = 0) (at_o : a.1 o = e.1 o ∧ a.2 o = e.2 o)
    (out : ∀ n, n ≠ o → e.1 n = 0 ∧ e.2 n = 0 ∧ (a.1 n = 0 ∨ k n = some false) ∧ (a.2 n = 0 ∨ k n = some true)) :
    ∃ g : (R → K × K) → K, ∀ z ∈ (free o k : Submodule K (State V K)), g (look (run N t) R z) = pair e z := by
  classical
  refine ⟨fun y => ∑ n, if h : n ∈ R then (run N t a).1 n * (y ⟨n, h⟩).2 - (run N t a).2 n * (y ⟨n, h⟩).1 else 0, fun z hz => ?_⟩
  have e1 : pair (run N t a) (run N t z) = pair e z := by
    rw [run_keep N sym, pair_def, pair_def]
    refine sum_congr rfl fun n _ => ?_
    by_cases h : n = o
    · subst h; rw [at_o.1, at_o.2]
    · obtain ⟨h1, h2, h3, h4⟩ := out n h
      have h5 : a.1 n * z.2 n = 0 := h3.elim (fun f => by rw [f, zero_mul]) fun f => by rw [(hz n h).2 f, mul_zero]
      have h6 : a.2 n * z.1 n = 0 := h4.elim (fun f => by rw [f, zero_mul]) fun f => by rw [(hz n h).1 f, mul_zero]
      rw [h1, h2, h5, h6]; ring
  rw [← e1, pair_def]
  refine sum_congr rfl fun n _ => ?_
  by_cases h : n ∈ R
  · rw [dif_pos h]; rfl
  · rw [dif_neg h, (off n h).1, (off n h).2]; ring
end overlap
/-- a table of 64 digits -/
def tab (s : List ℕ) (n : Box 4) : ZMod 3 := ((s.getD (16 * n.1.val + 4 * n.2.1.val + n.2.2.val) 0 : ℕ) : ZMod 3)
'''
new += d('ax', c['x'][0]) + d('ax2', c['x'][1]) + d('ap', c['p'][0]) + d('ap2', c['p'][1])
new += '''/-- one known digit per cell: "now" where the table has 1, "before" elsewhere -/
def kk (n : Box 4) : Option Bool := some (decide (tab ''' + g(c['now']) + ''' n = 1))
/-- the cells in which something of `a` is left after two steps -/
def later (a : State (Box 4) (ZMod 3)) : Set (Box 4) := {n | (run (six 4 (ZMod 3)) 2 a).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 a).2 n ≠ 0}
theorem off_later (a : State (Box 4) (ZMod 3)) (n : Box 4) (h : n ∉ later a) : (run (six 4 (ZMod 3)) 2 a).1 n = 0 ∧ (run (six 4 (ZMod 3)) 2 a).2 n = 0 := by
  simpa [later, not_or] using h
def outside (a e : State (Box 4) (ZMod 3)) : Prop := (a.1 0 = e.1 0 ∧ a.2 0 = e.2 0) ∧
  ∀ n, n ≠ 0 → e.1 n = 0 ∧ e.2 n = 0 ∧ (a.1 n = 0 ∨ kk n = some false) ∧ (a.2 n = 0 ∨ kk n = some true)
theorem overlapping_facts : ∃ R R' S S' : Set (Box 4), Disjoint R R' ∧ Disjoint S S' ∧
    ∃ (g : (R → ZMod 3 × ZMod 3) → ZMod 3) (g' : (R' → ZMod 3 × ZMod 3) → ZMod 3) (f : (S → ZMod 3 × ZMod 3) → ZMod 3) (f' : (S' → ZMod 3 × ZMod 3) → ZMod 3),
      ∀ z ∈ (free 0 kk : Submodule (ZMod 3) (State (Box 4) (ZMod 3))),
        g (look (run (six 4 (ZMod 3)) 2) R z) = z.1 0 ∧ g' (look (run (six 4 (ZMod 3)) 2) R' z) = z.1 0 ∧
        f (look (run (six 4 (ZMod 3)) 2) S z) = z.2 0 ∧ f' (look (run (six 4 (ZMod 3)) 2) S' z) = z.2 0 := by
  have c1 : outside ax (-one2 0) := by unfold outside; decide +kernel
  have c2 : outside ax2 (-one2 0) := by unfold outside; decide +kernel
  have c3 : outside ap (one1 0) := by unfold outside; decide +kernel
  have c4 : outside ap2 (one1 0) := by unfold outside; decide +kernel
  have d1 : ∀ n, ¬ (((run (six 4 (ZMod 3)) 2 ax).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ax).2 n ≠ 0) ∧
    ((run (six 4 (ZMod 3)) 2 ax2).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ax2).2 n ≠ 0)) := by decide +kernel
  have d2 : ∀ n, ¬ (((run (six 4 (ZMod 3)) 2 ap).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ap).2 n ≠ 0) ∧
    ((run (six 4 (ZMod 3)) 2 ap2).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ap2).2 n ≠ 0)) := by decide +kernel
  have rd := fun a e (c : outside a e) => reads_of (six 4 (ZMod 3)) (six_sym 4) 0 kk 2 a e (later a) (off_later a) c.1 c.2
  obtain ⟨g, hg⟩ := rd _ _ c1; obtain ⟨g', hg'⟩ := rd _ _ c2; obtain ⟨f, hf⟩ := rd _ _ c3; obtain ⟨f', hf'⟩ := rd _ _ c4
  refine ⟨later ax, later ax2, later ap, later ap2, Set.disjoint_left.2 fun n a b => d1 n ⟨a, b⟩, Set.disjoint_left.2 fun n a b => d2 n ⟨a, b⟩,
    g, g', f, f', fun z hz => ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [hg z hz, map_neg, LinearMap.neg_apply, pair2, neg_neg]
  · rw [hg' z hz, map_neg, LinearMap.neg_apply, pair2, neg_neg]
  · rw [hf z hz, pair1]
  · rw [hf' z hz, pair1]
'''
s = open('Exclude.lean').read(); i = s.index("end Exclude\n#print")
open('Overlap.lean', 'w').write(s[:i] + new + s[i:] + "#print axioms Exclude.overlapping_facts\n")
