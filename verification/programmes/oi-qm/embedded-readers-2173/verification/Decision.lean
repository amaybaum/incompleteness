import Combined

/-!
Latest possible point decision for the exact joint installation.
Additional local apparatus may have arbitrary states and edges, provided
each causal step changes the chosen spatial coordinate by at most one.
The differing outputs are computed from the author's actual driven fields.
-/
namespace Decision
open Unified StripeWake

variable {V : Type} (height : V → Int) (diff : Nat → V → Prop)
  (start : Nat) (seed : V)

def single : Prop :=
  ∀ t x, diff t x → (t = start ∧ x = seed) ∨
    ∃ n y, t = n+1 ∧ diff n y ∧ height y - 1 ≤ height x ∧ height x ≤ height y + 1

theorem propagation (h : single height diff start seed) (t : Nat) (x : V)
    (d : diff t x) :
    (start : Int) + height seed - height x ≤ t ∧
    (start : Int) + height x - height seed ≤ t := by
  induction t generalizing x with
  | zero =>
    rcases h _ _ d with ⟨rfl,rfl⟩ | ⟨n,_,e,_⟩ <;> omega
  | succ t ih =>
    rcases h _ _ d with ⟨rfl,rfl⟩ | ⟨n,y,e,dy,lo,hi⟩
    · omega
    · have eq : t = n := by omega
      subst n
      have p := ih y dy
      omega

theorem twoSites (h : single height diff start seed) (t : Nat) (x y : V)
    (dx : diff t x) (dy : diff t y) :
    2 * (start : Int) + height y - height x ≤ 2 * t := by
  have p := propagation height diff start seed h t x dx
  have q := propagation height diff start seed h t y dy
  omega

/- Use directed axial coordinate w. Height on the sites is w plus the
two transverse distances from (0,0) on the four-cycle. At (0,0) and
(2,2) the offsets are 0 and 4. Time in witness has offset six. -/
def pairAt (k l : K) (a b r : Bool) (t : Nat) (z u : Int) : Prop :=
  witness k a b r (t+6) 0 0 (sign r z) ≠ witness l a b r (t+6) 0 0 (sign r z) ∧
  witness k a b r (t+6) 2 2 (sign r u) ≠ witness l a b r (t+6) 2 2 (sign r u)

theorem data : ∀ a b r : Bool,
    pairAt 0 2 a b r 11 1 1 ∧ pairAt 1 2 a b r 11 1 1 ∧ pairAt 0 1 a b r 13 (-1) 3 := by
  unfold pairAt
  decide +kernel

theorem latest (h : single height diff start seed)
    (a b r : Bool) (k l : K) (opts : (k=0 ∧ l=2) ∨ (k=1 ∧ l=2) ∨ (k=0 ∧ l=1))
    (site : Int → Int → Int → V)
    (h0 : ∀ z, height (site 0 0 (sign r z)) = z)
    (h2 : ∀ z, height (site 2 2 (sign r z)) = z+4)
    (realizes : ∀ t i j w, witness k a b r (t+6) i j w ≠ witness l a b r (t+6) i j w →
        diff t (site i j w)) : start ≤ 9 := by
  have f (t : Nat) (z u : Int) (delta : pairAt k l a b r t z u) :
      2 * (start : Int) + (u+4) - z ≤ 2 * t := by
    have p := twoSites height diff start seed h t _ _
      (realizes _ _ _ _ delta.1) (realizes _ _ _ _ delta.2)
    rw [h0,h2] at p
    exact p
  rcases opts with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · have p := f 11 1 1 (data a b r).1
    omega
  · have p := f 11 1 1 (data a b r).2.1
    omega
  · have p := f 13 (-1) 3 (data a b r).2.2
    omega

#print axioms latest
end Decision
