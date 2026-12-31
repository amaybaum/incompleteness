/- X2: rounded rule, q = 2, on Z^3. One thin incoming diagonal pulse reads whether anything is present in the top plane of an ARBITRARY half space
   x ≤ a (nothing at all is assumed there) and writes the answer, as a raw 1, on k+1 different cells at one tick, for every k. Core Lean. -/
namespace Sheet
abbrev Sl := Int → Int → Int → Bool
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
/-- X n is the slice of tick n-1; X 0 and X 1 are the two initial slices -/
def Rule (X : Nat → Sl) : Prop := ∀ n x y z, X (n+2) x y z = xor (X n x y z) (fire (cnt (X (n+1)) x y z))

/-- known apparatus: beyond the plane a everything is 0 except the plane a+2, which is 1 exactly on the diagonal x+y+z+n = s -/
def Ready (X : Nat → Sl) (a s : Int) : Prop :=
  ∀ n : Nat, n < 2 → ∀ x y z : Int, a < x → X n x y z = decide (x = a+2 ∧ x+y+z+n = s)

theorem before (X : Nat → Sl) (a s : Int) (r : Rule X) (h : Ready X a s) (n : Nat) :
    (∀ x y z : Int, a < x → (x+y+z+n < s ∨ (x+y+z+n = s ∧ a+1 < x)) → X n x y z = decide (x = a+2 ∧ x+y+z+n = s)) ∧
    (∀ x y z : Int, a < x → (x+y+z+(n+1 : Nat) < s ∨ (x+y+z+(n+1 : Nat) = s ∧ a+1 < x)) → X (n+1) x y z = decide (x = a+2 ∧ x+y+z+(n+1 : Nat) = s)) := by
  induction n with
  | zero => exact ⟨fun x y z hx _ => h 0 (by omega) x y z hx, fun x y z hx _ => h 1 (by omega) x y z hx⟩
  | succ n ih =>
    refine ⟨ih.2, fun x y z hx hs => ?_⟩
    have e : ∀ x' y' z' : Int, a < x' → (x'+y'+z'+(n+1 : Nat) < s ∨ (x'+y'+z'+(n+1 : Nat) = s ∧ a+1 < x')) →
        X (n+1) x' y' z' = decide (x' = a+2 ∧ x'+y'+z'+(n+1 : Nat) = s) := ih.2
    have o := ih.1 x y z hx (by omega)
    rw [show n+1+1 = n+2 from rfl, r n x y z, o]
    unfold cnt
    by_cases h1 : x = a+1
    · -- plane a+1, strictly before the pulse: at most the unknown neighbour below counts
      rw [e (x+1) y z (by omega) (by omega), e x (y+1) z (by omega) (by omega), e x (y-1) z (by omega) (by omega),
        e x y (z+1) (by omega) (by omega), e x y (z-1) (by omega) (by omega)]
      rw [decide_eq_false (show ¬(x = a+2 ∧ x+y+z+(n : Int) = s) by omega), decide_eq_false (show ¬(x = a+2 ∧ x+y+z+((n+1+1 : Nat) : Int) = s) by omega),
        decide_eq_false (show ¬(x+1 = a+2 ∧ x+1+y+z+((n+1 : Nat) : Int) = s) by omega),
        decide_eq_false (show ¬(x = a+2 ∧ x+(y+1)+z+((n+1 : Nat) : Int) = s) by omega), decide_eq_false (show ¬(x = a+2 ∧ x+(y-1)+z+((n+1 : Nat) : Int) = s) by omega),
        decide_eq_false (show ¬(x = a+2 ∧ x+y+(z+1)+((n+1 : Nat) : Int) = s) by omega), decide_eq_false (show ¬(x = a+2 ∧ x+y+(z-1)+((n+1 : Nat) : Int) = s) by omega)]
      cases X (n+1) (x-1) y z <;> rfl
    · rw [e (x+1) y z (by omega) (by omega), e (x-1) y z (by omega) (by omega), e x (y+1) z (by omega) (by omega), e x (y-1) z (by omega) (by omega),
        e x y (z+1) (by omega) (by omega), e x y (z-1) (by omega) (by omega)]
      rw [decide_eq_false (show ¬(x = a+2 ∧ x+y+z+(n : Int) = s) by omega),
        decide_eq_false (show ¬(x+1 = a+2 ∧ x+1+y+z+((n+1 : Nat) : Int) = s) by omega),
        decide_eq_false (show ¬(x-1 = a+2 ∧ x-1+y+z+((n+1 : Nat) : Int) = s) by omega),
        decide_eq_false (show ¬(x = a+2 ∧ x+(y-1)+z+((n+1 : Nat) : Int) = s) by omega), decide_eq_false (show ¬(x = a+2 ∧ x+y+(z-1)+((n+1 : Nat) : Int) = s) by omega)]
      by_cases h2 : x = a+2 ∧ x+y+z+((n+1+1 : Nat) : Int) = s
      · rw [decide_eq_true h2, decide_eq_true (show x = a+2 ∧ x+(y+1)+z+((n+1 : Nat) : Int) = s by omega), decide_eq_true (show x = a+2 ∧ x+y+(z+1)+((n+1 : Nat) : Int) = s by omega)]; rfl
      · rw [decide_eq_false h2, decide_eq_false (show ¬(x = a+2 ∧ x+(y+1)+z+((n+1 : Nat) : Int) = s) by omega), decide_eq_false (show ¬(x = a+2 ∧ x+y+(z+1)+((n+1 : Nat) : Int) = s) by omega)]; rfl

/-- on the pulse diagonal the plane a+1 obeys: 1 iff one of its two diagonal predecessors is 1 or the cell below it held a 1 one tick before -/
theorem front (X : Nat → Sl) (a s : Int) (r : Rule X) (h : Ready X a s) (n : Nat) (y z : Int) (hs : a+1+y+z+(n+2 : Nat) = s) :
    X (n+2) (a+1) y z = (X (n+1) (a+1) (y+1) z || X (n+1) (a+1) y (z+1) || X (n+1) a y z) := by
  have b := before X a s r h n
  rw [r n, b.1 (a+1) y z (by omega) (by omega)]
  unfold cnt
  rw [b.2 (a+1+1) y z (by omega) (by omega), b.2 (a+1) (y-1) z (by omega) (by omega), b.2 (a+1) y (z-1) (by omega) (by omega)]
  rw [decide_eq_false (show ¬(a+1 = a+2 ∧ a+1+y+z+(n : Int) = s) by omega), decide_eq_true (show a+1+1 = a+2 ∧ a+1+1+y+z+((n+1 : Nat) : Int) = s by omega),
    decide_eq_false (show ¬(a+1 = a+2 ∧ a+1+(y-1)+z+((n+1 : Nat) : Int) = s) by omega), decide_eq_false (show ¬(a+1 = a+2 ∧ a+1+y+(z-1)+((n+1 : Nat) : Int) = s) by omega),
    show a+1-1 = a by omega]
  cases X (n+1) (a+1) (y+1) z <;> cases X (n+1) (a+1) y (z+1) <;> cases X (n+1) a y z <;> rfl

/-- SEEN: a 1 at (a,y,z) one step before the pulse appears as a raw 1 on the k+1 cells (a+1, y-i, z-(k-i)), i ≤ k, all at the same tick, for every k -/
theorem seen (X : Nat → Sl) (a s : Int) (r : Rule X) (h : Ready X a s) (n : Nat) (y z : Int) (hs : a+1+y+z+(n+2 : Nat) = s) (one : X (n+1) a y z = true) :
    ∀ k i : Nat, i ≤ k → X (n+2+k) (a+1) (y-i) (z-(k-i : Nat)) = true := by
  intro k
  induction k with
  | zero =>
    intro i hi
    have : i = 0 := by omega
    subst this
    have f := front X a s r h n y z hs
    rw [one, Bool.or_true] at f
    simpa using f
  | succ k ih =>
    intro i hi
    have f := front X a s r h (n+1+k) (y-i) (z-(k+1-i : Nat)) (by omega)
    rw [show n+2+(k+1) = n+1+k+2 by omega, f]
    by_cases c : i = k+1
    · have g := ih k (by omega)
      rw [show n+1+k+1 = n+2+k by omega, show y-(i:Int)+1 = y-(k:Nat) by omega, show z-((k+1-i : Nat):Int) = z-((k-k : Nat):Int) by omega, g]; rfl
    · have g := ih i (by omega)
      rw [show n+1+k+1 = n+2+k by omega, show z-((k+1-i : Nat):Int)+1 = z-((k-i : Nat):Int) by omega, g, Bool.or_true]; rfl

/-- EMPTY: if the plane a shows no 1 on the diagonal just before the pulse, the plane a+1 stays 0 on the pulse, everywhere and for ever -/
theorem empty (X : Nat → Sl) (a s : Int) (r : Rule X) (h : Ready X a s)
    (none : ∀ (n : Nat) (y z : Int), a+y+z+(n+1 : Nat) = s-2 → X (n+1) a y z = false) :
    ∀ (n : Nat) (y z : Int), a+1+y+z+(n : Nat) = s → X n (a+1) y z = false := by
  intro n
  induction n with
  | zero => intro y z e; rw [h 0 (by omega) _ _ _ (by omega)]; exact decide_eq_false (by omega)
  | succ m ih =>
    intro y z e
    cases m with
    | zero => rw [h 1 (by omega) _ _ _ (by omega)]; exact decide_eq_false (by omega)
    | succ m =>
      have f := front X a s r h m y z (by omega)
      rw [show m+1+1 = m+2 from rfl, f, ih (y+1) z (by omega), ih y (z+1) (by omega), none m y z (by omega)]; rfl
end Sheet
#print axioms Sheet.seen
#print axioms Sheet.empty
