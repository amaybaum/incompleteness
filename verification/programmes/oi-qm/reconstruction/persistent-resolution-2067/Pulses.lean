import Std

/- A fixed displacement of finite order cannot implement arbitrarily
   many distinguishable repeats of one translation on an unbounded ray.
   Equality at the level of stored preparations is essential here. -/
namespace PulseControl

def repeatOp {S : Type} (op : S → S) (s : S) : Nat → S
  | 0 => s
  | n+1 => op (repeatOp op s n)

theorem obstruction {S T : Type} (common : Nat → T)
    (a b : T → S) (op : S → S) (q : Nat) (hq : 0 < q)
    (period : ∀ s, repeatOp op s q = s)
    (difference : ∀ t, a t = op (b t))
    (law : Nat → S) (left : ∀ n, a (common n) = law (n+1))
    (right : ∀ n, b (common n) = law n)
    (visible : ∃ k, ∀ n, k ≤ n → law n ≠ law 0) : False := by
  have advance (n : Nat) : law (n+1) = op (law n) := by
    rw [← left, difference, right]
  have steps (n t : Nat) : law (n+t) = repeatOp op (law n) t := by
    induction t with
    | zero => rfl
    | succ t ih => rw [← Nat.add_assoc, advance, ih, repeatOp]
  have returns (j : Nat) : law (j*q) = law 0 := by
    induction j with
    | zero => simp
    | succ j ih => rw [Nat.succ_mul, steps, period, ih]
  obtain ⟨k, hk⟩ := visible
  apply hk (k*q) _ (returns k)
  exact Nat.le_mul_of_pos_right k hq

/-- On a two-slice binary field two choices of fixed additive
    pulse after the same update differ by an involution. The
    update and the site set need not have any special geometry. -/
def pulse {I : Type} (a : I → Bool) (s : (I → Bool) × (I → Bool)) :=
  (s.1, fun i => s.2 i ^^ a i)

theorem binary {I : Type} (a b : I → Bool) :
    let op := pulse (fun i => a i ^^ b i)
    (∀ s, pulse a s = op (pulse b s)) ∧ (∀ s, repeatOp op s 2 = s) := by
  intro op
  constructor
  · intro s
    refine Prod.ext rfl ?_
    funext i
    change (s.2 i ^^ a i) = ((s.2 i ^^ b i) ^^ (a i ^^ b i))
    cases s.2 i <;> cases a i <;> cases b i <;> rfl
  · intro s
    refine Prod.ext rfl ?_
    funext i
    change ((s.2 i ^^ (a i ^^ b i)) ^^ (a i ^^ b i)) = s.2 i
    cases s.2 i <;> cases a i <;> cases b i <;> rfl

#print axioms obstruction
#print axioms binary
end PulseControl
