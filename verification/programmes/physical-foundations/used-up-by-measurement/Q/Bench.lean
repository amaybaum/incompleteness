/-!
The two-use test of #2171 (core Lean).  r = first sign, a x = second sign for signal setting x, b y = marker sign for question y (false = Z, true = X).
A trial is won if a·b = +1 for question Z, and if r·a·b = −1 (x = false, the plus phase) or +1 (x = true, the minus phase) for question X.
-/
def win (r a b : Bool) (x y : Bool) : Bool := (a ^^ b ^^ (y && r)) == (y && !x)
def score (r : Bool → Bool → Bool) (a : Bool → Bool → Bool) (b : Bool → Bool → Bool) : Nat :=
  ([false, true].map fun x => ([false, true].map fun y => if win (r x y) (a x y) (b x y) x y then 1 else 0).sum).sum
/-- first sign fixed before the settings, each later answer from its own setting: at most 3 of the 4 equally frequent settings are won -/
theorem benchmark : ∀ r a0 a1 b0 b1 : Bool, score (fun _ _ => r) (fun x _ => if x then a1 else a0) (fun _ y => if y then b1 else b0) ≤ 3 := by decide
theorem reached : score (fun _ _ => false) (fun _ _ => false) (fun _ _ => false) = 3 := by decide
/-- the first sign may still change after the setting is known: all 4 -/
theorem late_record : ∃ r0 r1 : Bool, score (fun x _ => if x then r1 else r0) (fun _ _ => false) (fun _ _ => false) = 4 := by decide
/-- the marker reader hears the signal setting: all 4 -/
theorem message : score (fun _ _ => false) (fun _ _ => false) (fun x y => y && !x) = 4 := by decide
/-- mixtures of ordinary courses: with weights w over courses that do not depend on the settings, the mean number won is at most 3 -/
theorem mixture (n : Nat) (w : Fin n → Nat) (c : Fin n → Nat) (h : ∀ i, c i ≤ 3) :
    ((List.finRange n).map fun i => w i * c i).sum ≤ 3 * ((List.finRange n).map w).sum := by
  generalize List.finRange n = l
  induction l with
  | nil => simp
  | cons i l ih => simp only [List.map_cons, List.sum_cons]; have := Nat.mul_le_mul_left (w i) (h i); omega
#print axioms benchmark
#print axioms mixture
