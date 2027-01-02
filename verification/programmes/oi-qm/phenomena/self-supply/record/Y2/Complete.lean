import Vote
/-! Y2. An observer that waits, on the stripes, q = 2, the raw rounded rule on ALL of Z^3, one initial state, nothing set by hand afterwards.
    Use k (k any integer) has its own gate at x = 5k, y = 0.  Its source is a moving cell in the column (5k+1, 0); that cell carries a COMPLETE state
    (older slot a' k, newer slot a k, both arbitrary, as deviation from the known stripes).  It arrives at height 0 at tick m k, chosen freely (>= 2).
    Two helpers per half-world come down the columns (5k, 1) and (5k, -1).
    `exact`   : the formula below solves the raw rule everywhere, for all ticks.
    `prepared`: on the first two slices only the source columns depend on the sources.
    `source`  : the source cell carries (a', a) at every tick, before and after.
    `clones`  : from tick m k + 1 on, for ever, two more cells carry exactly the same complete state. They leave upwards at one cell per tick. -/
namespace Complete
open Copies Vote
/-- one gate in its own coordinates u = x - 5k: half-world 1 with meeting tick m, half-world 2 with meeting tick m-1 -/
def G (a a' : Bool) (m t : Nat) (u y z : Int) : Bool :=
  if (u + y + z + t + m) % 2 = 1 then M a false true true m t u y z else M a' false true true (m-1) t u y z
theorem G_far (a a' : Bool) (m t : Nat) (u y z : Int) (h : u ≤ -2 ∨ 2 ≤ u) : G a a' m t u y z = false := by
  unfold G; split <;> exact far _ _ _ _ _ _ _ _ _ (by omega)
theorem G_law (a a' : Bool) (m t : Nat) (u y z : Int) : LawAt (G a a' m) t u y z := by
  by_cases h : (u + y + z + t + m) % 2 = 1
  · have e : ∀ s : Nat, ∀ u' y' z' : Int, (u' + y' + z' + s + m) % 2 = 1 → G a a' m s u' y' z' = M a false true true m s u' y' z' := fun s u' y' z' q => ite_eq_left q
    have l := law a false true true m t u y z
    unfold LawAt at l ⊢
    rw [e, e, e, e, e, e, e, e] <;> first | exact l | (push_cast; omega)
  · have e : ∀ s : Nat, ∀ u' y' z' : Int, ¬ (u' + y' + z' + s + m) % 2 = 1 → G a a' m s u' y' z' = M a' false true true (m-1) s u' y' z' := fun s u' y' z' q => ite_eq_right q
    have l := law a' false true true (m-1) t u y z
    unfold LawAt at l ⊢
    rw [e, e, e, e, e, e, e, e] <;> first | exact l | (push_cast; omega)
variable (a a' : Int → Bool) (m : Int → Nat)
/-- marks of the whole world: gate number (x+2)/5 -/
def W (t : Nat) (x y z : Int) : Bool := G (a ((x+2)/5)) (a' ((x+2)/5)) (m ((x+2)/5)) t (x - 5*((x+2)/5)) y z
theorem W_eq (t : Nat) (x y z k : Int) (h1 : -3 ≤ x - 5*k) (h2 : x - 5*k ≤ 3) : W a a' m t x y z = G (a k) (a' k) (m k) t (x - 5*k) y z := by
  by_cases h : (x+2)/5 = k
  · unfold W; rw [h]
  · unfold W; rw [G_far _ _ _ _ _ _ _ (by omega), G_far _ _ _ _ _ _ _ (by omega)]
/-- **Exact solution of the raw rule, every cell of Z^3, every tick.** -/
theorem exact : ∀ t x y z, RuleAt (field (W a a' m)) t x y z := fun t x y z => (law_iff ..).2 (by
  have l := G_law (a ((x+2)/5)) (a' ((x+2)/5)) (m ((x+2)/5)) t (x - 5*((x+2)/5)) y z
  unfold LawAt at l ⊢
  generalize hk : (x+2)/5 = k at l
  rw [W_eq a a' m _ (x-1) _ _ k (by omega) (by omega), W_eq a a' m _ (x+1) _ _ k (by omega) (by omega)]
  simp only [W_eq a a' m _ x _ _ k (by omega) (by omega)]
  rw [show x - 1 - 5*k = x - 5*k - 1 by omega, show x + 1 - 5*k = x - 5*k + 1 by omega]
  exact l)
/-- (older, newer) mark of a cell on the slices t, t+1 -/
def state (t : Nat) (x y z : Int) : Bool × Bool := (W a a' m t x y z, W a a' m (t+1) x y z)
/-- **Prepared.** On slices 0 and 1 nothing outside the source columns depends on the sources. -/
theorem prepared (b b' : Int → Bool) (hm : ∀ k, 2 ≤ m k) (t : Nat) (ht : t ≤ 1) (x y z : Int) (h : ¬ (x % 5 = 1 ∧ y = 0)) :
    W a a' m t x y z = W b b' m t x y z := by
  have hk := hm ((x+2)/5)
  unfold W G
  generalize m ((x+2)/5) = n at *
  have hu : ¬ (x - 5*((x+2)/5) = 1 ∧ y = 0) := by omega
  generalize x - 5*((x+2)/5) = u at *
  generalize a ((x+2)/5) = p; generalize a' ((x+2)/5) = p'; generalize b ((x+2)/5) = q; generalize b' ((x+2)/5) = q'
  have key : ∀ (p q : Bool) (n : Nat), 1 ≤ n → M p false true true n t u y z = M q false true true n t u y z := by
    intro p q n hn
    have h1 : ¬ (n + 2 ≤ t) := by omega
    have h2 : ¬ (t = n + 1) := by omega
    unfold M; simp [hu, h1, h2]
  split <;> exact key _ _ _ (by omega)
/-- **The source** cell carries its complete state at every tick. -/
theorem source (k : Int) (t : Nat) (hk : 1 ≤ m k) : state a a' m t (5*k+1) 0 (t + 1 - m k) = (a' k, a k) := by
  unfold state
  rw [W_eq a a' m _ _ _ _ k (by omega) (by omega), W_eq a a' m _ _ _ _ k (by omega) (by omega), show 5*k+1-5*k = 1 by omega]
  unfold G
  rw [ite_eq_right (by omega), ite_eq_left (by omega), cA, cA]
  have e1 : (t:Int) + 1 - m k = t - (m k - 1 : Nat) := by omega
  have e2 : (t:Int) + 1 - m k = (t+1 : Nat) - m k := by omega
  simp [e1.symm]
/-- **Two clones, for ever.** -/
theorem clones (k : Int) (t : Nat) (hk : 1 ≤ m k) (ht : m k + 1 ≤ t) :
    state a a' m t (5*k) 1 (t - 1 - m k) = (a' k, a k) ∧ state a a' m t (5*k) (-1) (t - 1 - m k) = (a' k, a k) := by
  have g := copy_gate (a k) (m k) (t+1) (by omega)
  have g' := copy_gate (a' k) (m k - 1) t (by omega)
  have e1 : (t:Int) - 1 - m k = t - (m k - 1 : Nat) - 2 := by omega
  have e2 : (t:Int) - 1 - m k = (t+1 : Nat) - m k - 2 := by omega
  unfold state
  rw [W_eq a a' m _ _ _ _ k (by omega) (by omega), W_eq a a' m _ _ _ _ k (by omega) (by omega),
    W_eq a a' m _ _ _ _ k (by omega) (by omega), W_eq a a' m _ _ _ _ k (by omega) (by omega), show 5*k-5*k = 0 by omega]
  unfold G
  rw [ite_eq_right (by omega), ite_eq_left (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
  refine ⟨Prod.ext ?_ ?_, Prod.ext ?_ ?_⟩ <;> dsimp only
  · rw [e1]; exact g'.1
  · rw [e2]; exact g.1
  · rw [e1]; exact g'.2.1
  · rw [e2]; exact g.2.1
end Complete
#print axioms Complete.exact
#print axioms Complete.prepared
#print axioms Complete.source
#print axioms Complete.clones
