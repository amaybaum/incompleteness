import Std

/-!
# What can the rest of the team do after the first contact?

Fix the address and write u, v in selected, other order. The outgoing
packet and even the complete post-contact specimen enter the visible
argument below. Further shared observations have arbitrary type Z.
A guess may be any function of this enhanced view or may decline.

The fibre weights are integer masses of the first disturbance and z.
The two equiprobable values of v receive these same masses. This requires
the side information to be generated independently of the old input.
Physical factorization through the stated view is a separate hypothesis.
-/

namespace FirstContact

structure View where
  selected : Bool
  other : Bool
  payload : Bool
  flag : Bool
  deriving DecidableEq

def hit (u v m w r : Bool) : View :=
  ⟨!u, (v ^^ r) ^^ m, m ^^ u, !w⟩

theorem kick_pair : ∀ u v m w r,
    hit u v m w r = hit u (!v) m w (!r) := by
  decide +kernel

theorem bilateral : ∀ u v m w r,
    (hit u v m w r).payload ≠ (hit (!u) v m w r).payload ∧
    (hit u v m w r).other ≠ (hit u v (!m) w r).other ∧
    (hit u v m w r).selected ≠ u ∧
    (hit u v m w r).flag ≠ w := by
  decide +kernel

variable {Z T : Type}

theorem same_trace (run : View → Z → T) (z : Z) (u v m w r : Bool) :
    run (hit u v m w r) z = run (hit u (!v) m w (!r)) z := by
  rw [kick_pair u v m w r]

def miss (v : Bool) (g : Option Bool) : Nat :=
  if g = some v then 0 else 1

theorem loss_pair (a b : Nat) (v : Bool) (g : Option Bool) :
    min a b ≤ a * miss v g + b * miss (!v) g := by
  cases v <;> cases g with
  | none => simp [miss] <;> omega
  | some x => cases x <;> simp [miss] <;> omega

abbrev Guess (Z : Type) := View → Z → Option Bool
abbrev Mass (Z : Type) := Z → Bool → Nat

def cost (p : Mass Z) (g : Guess Z) (u m w : Bool) (z : Z) : Nat :=
  let pay := fun v r => p z r * miss v (g (hit u v m w r) z)
  (pay false false + pay true true) + (pay true false + pay false true)

def floorCost (p : Mass Z) (z : Z) : Nat :=
  min (p z false) (p z true) + min (p z false) (p z true)

theorem fibre_lower (p : Mass Z) (g : Guess Z) (u m w : Bool) (z : Z) :
    floorCost p z ≤ cost p g u m w z := by
  have h₀ := loss_pair (p z false) (p z true) false (g (hit u false m w false) z)
  have h₁ := loss_pair (p z false) (p z true) true (g (hit u true m w false) z)
  have e₀ : hit u false m w false = hit u true m w true := kick_pair u false m w false
  have e₁ : hit u true m w false = hit u false m w true := kick_pair u true m w false
  simp only [cost]
  rw [← e₀, ← e₁]
  exact Nat.add_le_add h₀ h₁

def likely (p : Mass Z) (z : Z) : Bool :=
  if p z false ≤ p z true then true else false

def best (p : Mass Z) (m : Bool) : Guess Z :=
  fun h z => some ((h.other ^^ m) ^^ likely p z)

theorem corrected (p : Mass Z) (z : Z) (u v m w r : Bool) :
    best p m (hit u v m w r) z = some ((v ^^ r) ^^ likely p z) := by
  cases v <;> cases m <;> cases r <;> rfl

theorem fibre_attained (p : Mass Z) (u m w : Bool) (z : Z) :
    cost p (best p m) u m w z = floorCost p z := by
  simp only [cost, corrected]
  by_cases h : p z false ≤ p z true
  · simp [likely, h, miss, floorCost, Nat.min_eq_left h]
  · have l : p z true ≤ p z false := by omega
    simp [likely, h, miss, floorCost, Nat.min_eq_right l]

def sumOver (zs : List Z) (f : Z → Nat) : Nat := (zs.map f).sum

theorem finite_optimum (zs : List Z) (p : Mass Z) (u m w : Bool) (g : Guess Z) :
    sumOver zs (cost p (best p m) u m w) = sumOver zs (floorCost p) ∧
    sumOver zs (floorCost p) ≤ sumOver zs (cost p g u m w) := by
  induction zs with
  | nil => exact ⟨rfl, Nat.le_refl _⟩
  | cons z zs ih =>
    simp only [sumOver, List.map_cons, List.sum_cons] at *
    exact ⟨by rw [fibre_attained, ih.1],
      Nat.add_le_add (fibre_lower p g u m w z) ih.2⟩

/- The protected setting in the three-switch example.
A mark records an optional clean copy and the single corrupted result. -/

abbrev Mark := Option Bool × Bool

def mark (r flag a b : Bool) : Mark :=
  (if flag then some r else none, r ^^ (a && b))

def trials : List (Bool × Bool × Bool) :=
  [(false, false, false), (false, false, true), (false, true, false),
    (false, true, true), (true, false, false), (true, false, true),
    (true, true, false), (true, true, true)]

def marks : List Mark :=
  [(none, false), (none, true), (some false, false), (some false, true),
    (some true, false), (some true, true)]

def shot : Mass Mark := fun z r =>
  (trials.filter (fun p => mark r p.1 p.2.1 p.2.2 == z)).length

theorem shot_counts :
    sumOver marks (fun z => 2 * (shot z false + shot z true)) = 32 ∧
    sumOver marks (floorCost shot) = 4 := by
  decide +kernel

theorem protected_loss (g : Guess Mark) (u m w : Bool) :
    sumOver marks (cost shot (best shot m) u m w) = 4 ∧
    4 ≤ sumOver marks (cost shot g u m w) := by
  have h := finite_optimum marks shot u m w g
  rw [shot_counts.2] at h
  exact h

/-- After reading a and starting with other digit b, return all later
readings. The list gives the kicks through the penultimate contact.
Each packet has zero incoming payload. Swap the address each time. -/
def later (a b : Bool) : List Bool → List Bool
  | [] => []
  | r :: rs => (b ^^ r) :: later (b ^^ r) (!a) rs

def recover (a b : Bool) : List Bool → List Bool
  | [] => []
  | c :: cs => ((!a) ^^ c) :: recover b c cs

theorem undo : ∀ a r : Bool, ((!a) ^^ ((!a) ^^ r)) = r := by
  decide +kernel

theorem recover_tail (a b : Bool) (rs : List Bool) :
    recover a b (later b (!a) rs) = rs := by
  induction rs generalizing a b with
  | nil => rfl
  | cons r rs ih =>
    simp only [later, recover, ih]
    rw [undo a r]

def extract : List Bool → List Bool
  | a :: b :: cs => recover a b cs
  | _ => []

theorem alternating (u v r : Bool) (rs : List Bool) :
    extract (u :: later u v (r :: rs)) = rs := by
  exact recover_tail u (v ^^ r) rs

/- The finite affinity estimates after scaling weights to integers.
The lower estimate permits integer lower approximations to square roots.
The two-sided version assumes exact square roots in the scaled table. -/

theorem twice_product (a b : Nat) : a*b + a*b ≤ a*a + b*b := by
  have ordered : ∀ x y : Nat, x ≤ y → x*y + x*y ≤ x*x + y*y := by
    intro x y h
    have grow := Nat.mul_le_mul_right (y - x) h
    rw [Nat.mul_sub, Nat.mul_sub, Nat.mul_comm y x] at grow
    have low := Nat.mul_le_mul_left x h
    have high := Nat.mul_le_mul_right y h
    omega
  rcases Nat.le_total a b with h | h
  · exact ordered a b h
  · have reverse := ordered b a h
    rw [Nat.mul_comm b a] at reverse
    omega

theorem twice_root (t a b : Nat) (h : t*t ≤ a*b) : t+t ≤ a+b := by
  apply Nat.mul_self_le_mul_self_iff.mp
  have prod := twice_product a b
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm b a]
  omega

theorem combine (a b c d x y : Nat) (h : x*x ≤ a*b) (k : y*y ≤ c*d) :
    (x+y)*(x+y) ≤ (a+c)*(b+d) := by
  have cross : (x*y)*(x*y) ≤ (a*d)*(c*b) := by
    calc
      _ = (x*x)*(y*y) := by ac_rfl
      _ ≤ (a*b)*(c*d) := Nat.mul_le_mul h k
      _ = _ := by ac_rfl
  have bound := twice_root _ _ _ cross
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm y x]
  omega

theorem list_estimates (zs : List Z) (a b k : Z → Nat)
    (h : ∀ z, a z ≤ k z) (f : ∀ z, k z * k z ≤ a z * b z) :
    sumOver zs a ≤ sumOver zs k ∧
    sumOver zs k * sumOver zs k ≤ sumOver zs a * sumOver zs b := by
  induction zs with
  | nil => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | cons z zs ih =>
    simp only [sumOver, List.map_cons, List.sum_cons] at *
    exact ⟨Nat.add_le_add (h z) ih.1, combine _ _ _ _ _ _ (f z) ih.2⟩

def low (p : Mass Z) (z : Z) : Nat := min (p z false) (p z true)
def high (p : Mass Z) (z : Z) : Nat := max (p z false) (p z true)

theorem affinity_bounds (zs : List Z) (p : Mass Z) (k : Z → Nat)
    (h : ∀ z, k z * k z = p z false * p z true) :
    sumOver zs (low p) ≤ sumOver zs k ∧
    sumOver zs k * sumOver zs k ≤ sumOver zs (low p) * sumOver zs (high p) := by
  apply list_estimates
  · intro z
    apply Nat.mul_self_le_mul_self_iff.mp
    rw [h]
    exact Nat.mul_le_mul (Nat.min_le_left _ _) (Nat.min_le_right _ _)
  · intro z
    rw [h]
    rcases Nat.le_total (p z false) (p z true) with h | h
    · simp [low, high, Nat.min_eq_left h, Nat.max_eq_right h]
    · simp [low, high, Nat.min_eq_right h, Nat.max_eq_left h, Nat.mul_comm]

end FirstContact

#print axioms FirstContact.kick_pair
#print axioms FirstContact.bilateral
#print axioms FirstContact.same_trace
#print axioms FirstContact.loss_pair
#print axioms FirstContact.fibre_lower
#print axioms FirstContact.corrected
#print axioms FirstContact.fibre_attained
#print axioms FirstContact.finite_optimum
#print axioms FirstContact.shot_counts
#print axioms FirstContact.protected_loss
#print axioms FirstContact.undo
#print axioms FirstContact.recover_tail
#print axioms FirstContact.alternating
#print axioms FirstContact.twice_product
#print axioms FirstContact.twice_root
#print axioms FirstContact.combine
#print axioms FirstContact.list_estimates
#print axioms FirstContact.affinity_bounds
