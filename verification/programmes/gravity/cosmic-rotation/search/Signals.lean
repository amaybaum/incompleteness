/- Arithmetic of the prepared front and the open stream. -/
namespace Signals

/-- Local blank data for sites with k nonzero coordinates.
    a is the older value and s the outward sum. -/
def Profile (k a s : Nat) : Prop :=
  a ≤ 1 ∧ ((k = 1 ∧ a = 0 ∧ s = 1) ∨
    (k = 2 ∧ s = 1+2*a) ∨ (k = 3 ∧ s = 3*a))

theorem localStep {k a s b q : Nat} (p : Profile k a s) (bit : b ≤ 1) (hq : 2 ≤ q) :
    ((s+k*b+1)/3 + q - a) % q = b := by
  have r : (s+k*b+1)/3 = a+b := by
    unfold Profile at p
    have : b = 0 ∨ b = 1 := by omega
    rcases this with (h|h) <;> rw [h] <;> simp <;> omega
  rw [r, show a+b+q-a = b+q by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

/-- Each shell can be of arbitrary size. The supply assumption describes
    the outward data and sum of k inward neighbours on that shell. -/
theorem broadcast {Site : Type} (dist out total old : Site → Nat) (b q : Nat)
    (bit : b ≤ 1) (hq : 2 ≤ q)
    (launch : ∀ x, dist x = 0 → out x = b)
    (update : ∀ x, 0 < dist x → out x = ((total x+1)/3 + q - old x) % q)
    (supply : ∀ n, (∀ z, dist z = n → out z = b) →
      ∀ x, dist x = n+1 → ∃ k s, Profile k (old x) s ∧ total x = s+k*b) :
    ∀ x, out x = b := by
  have shell : ∀ n, ∀ x, dist x = n → out x = b := by
    intro n
    induction n with
    | zero => exact launch
    | succ n h =>
      intro x hx
      obtain ⟨k,s,p,ht⟩ := supply n h x hx
      rw [update x (by omega), ht]
      exact localStep p bit hq
  exact fun x => shell (dist x) x rfl

/-- At a common periodic background neighbourhood at least one toggle fails. -/
theorem insensitive (s : Nat) (hs : s ≤ 6) :
    (s > 0 ∧ (s/3)%2 = ((s+1)/3)%2) ∨
    (s < 6 ∧ ((s+2)/3)%2 = ((s+1)/3)%2) := by omega

def lag (b : Bool) : Int := if b then 310 else 514

/-- Phase and separation of every pair crossing on either exterior ray.
    The doubled center time and sixfold position are used to avoid division. -/
theorem crossing (i j : Int) (h : i < j) (bi bj right : Bool) :
    let c := 1628*i + (if right then lag bi + 52 else 470) - 4*(j-i-1)
    let d := 1628*j + (if right then 310 else lag bj)
    (c-d)%6 = 2 ∧ 6*229 ≤ d-c+2 ∧
    2*(1628*i+1149) ≤ c+d-2 ∧ c+d-2 ≤ 2*(1628*j-323) := by
  cases right <;> cases bi <;> cases bj <;> simp [lag] <;> omega

def exitLag (n i : Int) (bit : Bool) := 1628*i + lag bit + 52 - 4*(n-1-i)

theorem separated (n i j : Int) (h : i < j) (x y : Bool) :
    exitLag n i x + 1428 ≤ exitLag n j y := by
  cases x <;> cases y <;> simp [exitLag,lag] <;> omega

theorem recover (n i : Int) (x y : Bool) :
    exitLag n i x = exitLag n i y → x = y := by
  cases x <;> cases y <;> simp [exitLag,lag] <;> omega

#print axioms broadcast
#print axioms insensitive
#print axioms crossing
#print axioms separated
#print axioms recover
end Signals
