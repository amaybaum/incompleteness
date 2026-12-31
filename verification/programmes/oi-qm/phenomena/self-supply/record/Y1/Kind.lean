/-! Y1, core Lean. Limits by kind; further hidden symmetries; a third of the stripe columns. -/
namespace Kind
/-- **One half-world completely unknown.** a : state of the known half; b : the other half, ANY state possible.  `T a` : what is found in the cells of the second half at the
time of reading (onto: every content occurs, as for a reversible law).  P, Q : two disjoint sets of cells.  Whatever quantity f of the second half both P and Q
determine (each may use everything about the first half) is constant: nothing about the second half can be copied. -/
theorem no_copy {A B I V O : Type} (T : A → B → I → V) (onto : ∀ a g, ∃ b, T a b = g) (P Q : I → Prop) [DecidablePred P] (dis : ∀ i, P i → ¬ Q i)
    (f : B → O) (a : A) (g1 g2 : (I → V) → O) (l1 : ∀ x y : I → V, (∀ i, P i → x i = y i) → g1 x = g1 y) (l2 : ∀ x y : I → V, (∀ i, Q i → x i = y i) → g2 x = g2 y)
    (r1 : ∀ b, g1 (T a b) = f b) (r2 : ∀ b, g2 (T a b) = f b) (b b' : B) : f b = f b' := by
  obtain ⟨c, hc⟩ := onto a fun i => if P i then T a b i else T a b' i
  have e1 : g1 (T a c) = g1 (T a b) := l1 _ _ fun i h => by rw [hc]; simp [h]
  have e2 : g2 (T a c) = g2 (T a b') := l2 _ _ fun i h => by rw [hc]; simp [show ¬ P i from fun p => dis i p h]
  rw [← r1 b, ← e1, r1, ← r2, e2, r2]

/-- **Two parts that never interact: the clocks cannot be compared by the rule.**  Running one part k steps ahead commutes with the law. -/
def pair {S S' : Type} (f : S → S) (g : S' → S') (s : S × S') : S × S' := (f s.1, g s.2)
def it {S : Type} (f : S → S) : Nat → S → S | 0, s => s | n+1, s => f (it f n s)
theorem it_comm {S : Type} (f : S → S) (n : Nat) (s : S) : it f n (f s) = f (it f n s) := by
  induction n with | zero => rfl | succ n ih => exact congrArg f ih
theorem clocks {S S' : Type} (f : S → S) (g : S' → S') (k : Nat) (s : S × S') : pair (it f k) id (pair f g s) = pair f g (pair (it f k) id s) := by
  unfold pair; simp [it_comm]

/-- a third of all columns: no two adjacent, at most two beside any other column (hypotheses of `World.columns`, `World.others_exact`, `World.self_reset`) -/
def third (x y : Int) : Bool := decide ((x + y) % 3 = 0)
theorem third_ok : (∀ x y, third x y = true → third (x+1) y = false ∧ third (x-1) y = false ∧ third x (y+1) = false ∧ third x (y-1) = false) ∧
    (∀ x y, (third (x+1) y).toNat + (third (x-1) y).toNat + (third x (y+1)).toNat + (third x (y-1)).toNat ≤ 2) := by
  constructor
  · intro x y; unfold third; simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega
  · intro x y; unfold third
    rcases (show (x+y) % 3 = 0 ∨ (x+y) % 3 = 1 ∨ (x+y) % 3 = 2 by omega) with h | h | h
    · simp [show (x+1+y)%3 = 1 by omega, show (x-1+y)%3 = 2 by omega, show (x+(y+1))%3 = 1 by omega, show (x+(y-1))%3 = 2 by omega]
    · simp [show (x+1+y)%3 = 2 by omega, show (x-1+y)%3 = 0 by omega, show (x+(y+1))%3 = 2 by omega, show (x+(y-1))%3 = 0 by omega]
    · simp [show (x+1+y)%3 = 0 by omega, show (x-1+y)%3 = 1 by omega, show (x+(y+1))%3 = 0 by omega, show (x+(y-1))%3 = 1 by omega]
end Kind
#print axioms Kind.no_copy
#print axioms Kind.clocks
#print axioms Kind.third_ok
