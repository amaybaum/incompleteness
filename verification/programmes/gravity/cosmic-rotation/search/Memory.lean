/- The two-slice update keeps information even after a full local reset.
   Also, a divisibility requirement on exact lifts. -/
namespace Memory
variable {Site : Type}

def advance (q : Int) (rule : (Site → Int) → Site → Int)
    (a b : Site → Int) : Site → Int := fun i => (rule b i - a i) % q

theorem undo (q : Int) (rule : (Site → Int) → Site → Int) (a b : Site → Int)
    (rangeA : ∀ x, 0 ≤ a x ∧ a x < q) : advance q rule (advance q rule a b) b = a := by
  funext x
  unfold advance
  rw [Int.sub_emod, Int.emod_emod, ← Int.sub_emod]
  rw [show rule b x - (rule b x - a x) = a x by omega]
  exact Int.emod_eq_of_lt (rangeA x).1 (rangeA x).2

structure Orbit (q : Int) (rule : (Site → Int) → Site → Int) (x : Nat → Site → Int) : Prop where
  rng : ∀ n i, 0 ≤ x n i ∧ x n i < q
  step : ∀ n, x (n+2) = advance q rule (x n) (x (n+1))

theorem back {q : Int} {rule : (Site → Int) → Site → Int} {x y : Nat → Site → Int}
    (a : Orbit q rule x) (b : Orbit q rule y) (n : Nat) :
    x n = y n → x (n+1) = y (n+1) → x 0 = y 0 ∧ x 1 = y 1 := by
  induction n with
  | zero => exact fun h k => ⟨h,k⟩
  | succ n ih =>
    intro h k
    apply ih _ h
    have left := undo q rule (x n) (x (n+1)) (a.rng n)
    have right := undo q rule (y n) (y (n+1)) (b.rng n)
    rw [← a.step, h, k] at left
    rw [← b.step] at right
    exact left.symm.trans right

theorem exterior {q : Int} {rule : (Site → Int) → Site → Int} {x y : Nat → Site → Int}
    (a : Orbit q rule x) (b : Orbit q rule y) (n : Nat) (inside : Site → Prop)
    (distinct : ¬ (x 0 = y 0 ∧ x 1 = y 1))
    (reset : ∀ i, inside i → x n i = y n i ∧ x (n+1) i = y (n+1) i) :
    ∃ i, ¬ inside i ∧ (x n i ≠ y n i ∨ x (n+1) i ≠ y (n+1) i) := by
  apply Classical.byContradiction
  intro h
  have eq : ∀ i, x n i = y n i ∧ x (n+1) i = y (n+1) i := by
    intro i
    by_cases hit : inside i
    · exact reset i hit
    · have := fun f => h ⟨i, hit, f⟩
      grind
  exact distinct (back a b n (funext fun i => (eq i).1) (funext fun i => (eq i).2))

/-- For a finite pattern on the cubic lattice, reflection of divisibility
    follows by taking an extreme site where divisibility fails.
    This hypothesis need not hold for a periodic pattern. -/
theorem cost (T : Nat) (x sums : Nat → Site → Int) (zero : ∀ i, x 0 i = 0)
    (step : ∀ n, n < T → ∀ i, sums (n+1) i = 3*(x n i+x (n+2) i))
    (reflect : ∀ m n, (∀ i, m ∣ sums n i) → ∀ i, m ∣ x n i) :
    ∀ i, (3:Int)^T ∣ x 1 i := by
  have layers : ∀ k n, n+k ≤ T+1 → ∀ i, (3:Int)^k ∣ x n i := by
    intro k
    induction k with
    | zero => intro n h i; simp
    | succ k ih =>
      intro n bound
      cases n with
      | zero => intro i; rw [zero]; exact ⟨0, by simp⟩
      | succ n =>
        apply reflect
        intro i
        rw [step n (by omega), Int.pow_succ]
        obtain ⟨u,hu⟩ := ih n (by omega) i
        obtain ⟨v,hv⟩ := ih (n+2) (by omega) i
        exact ⟨u+v, by rw [hu,hv]; grind⟩
  exact layers T 1 (by omega)

#print axioms exterior
#print axioms cost
end Memory
