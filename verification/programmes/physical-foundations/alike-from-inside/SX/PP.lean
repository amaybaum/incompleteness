/- On C2's `from_records`: premise U, and P for own contents. Core Lean. -/
/-- If some couple with the same near spread has an unlinked partner (every question sorts trivially: it only gives splits in `Trivial`),
    U makes every couple with that near spread unlinked too. So U can't hold for all couples. -/
theorem unlinked_kills_U {K Q Spread Split : Type} (near : K → Spread) (sort : K → Q → Split) (Trivial : Split → Prop)
    (U : ∀ k k', near k = near k' → ∃ g : Q → Q, ∀ q, sort k' q = sort k (g q))
    (k0 : K) (lone : ∀ q, Trivial (sort k0 q)) : ∀ k, near k0 = near k → ∀ q, Trivial (sort k q) := by
  intro k h q; obtain ⟨g, hg⟩ := U k0 k h; rw [hg q]; exact lone _
/-- Own contents (any list of runs; p,q near answers along 0 and 120, a,b far answers): the combination is at most 2 per run. -/
theorem settled_couple (L : List (Bool × Bool × Bool × Bool)) :
    let s : Bool → Int := fun b => if b then -1 else 1
    (L.map fun r => s r.1 * s r.2.2.1 - s r.2.1 * s r.2.2.1 + s r.1 * s r.2.2.2 + s r.2.1 * s r.2.2.2).sum ≤ 2 * L.length := by
  intro s
  induction L with
  | nil => decide
  | cons r t ih =>
    have : ∀ p q a b : Bool, s p * s a - s q * s a + s p * s b + s q * s b ≤ 2 := by decide
    have := this r.1 r.2.1 r.2.2.1 r.2.2.2
    simp only [List.map_cons, List.sum_cons, List.length_cons] at ih ⊢; omega
#print axioms unlinked_kills_U
#print axioms settled_couple
