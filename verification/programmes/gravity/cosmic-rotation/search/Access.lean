/- Operational tests for an event that includes one specified first outcome.
   The order and ring assumptions permit real probabilities. -/
namespace Access
open Lean.Grind Std
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
variable {S : Type}

/-- For every b, the circle supplies a point near the null direction.
    Coordinates p=(1+cos u)/2 and y=sin u. -/
def Rich (p y : S → K) : Prop :=
  ∀ b : K, ∃ s, (1+b*b)*p s = b*b ∧ (1+b*b)*y s = 2*b

/-- The common partner in the two mixture comparisons cancels.
    The ideal difference of the sums is y times the contrast b. -/
theorem localBound (p y : S → K) (rich : Rich p y) (b ε : K)
    (test : ∀ s, y s*b ≤ p s + 4*ε) :
    b*b ≤ 4*ε*(1+b*b) := by
  obtain ⟨s,hp,hy⟩ := rich b
  have nn : 0 ≤ b*b := by rw [← Semiring.pow_two]; exact OrderedRing.sq_nonneg
  have pos : 0 < 1 + b*b := by grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left (test s) (Std.le_of_lt pos)
  have prod : (1+b*b)*(y s*b) = 2*b*b := by
    rw [← Semiring.mul_assoc, hy]
  have side : (1+b*b)*(p s + 4*ε) = b*b + 4*ε*(1+b*b) := by
    rw [Semiring.left_distrib, hp, CommSemiring.mul_comm (1+b*b) (4*ε)]
  rw [prod, side] at h
  grind
/-- f, g, h are probabilities of the same joint event at u, -u, pi-u.
    A and b are its sum and difference at the two quadrature inputs. -/
structure Probes (p y f g h : S → K) (A b ε : K) : Prop where
  upper : ∀ s, f s ≤ p s
  lower : ∀ s, 0 ≤ g s
  mirror : ∀ s, A + y s*b ≤ f s + h s + 2*ε
  opposite : ∀ s, g s + h s ≤ A + 2*ε

theorem robust {p y f g h : S → K} {A b ε : K} (rich : Rich p y)
    (t : Probes p y f g h A b ε) : b*b ≤ 4*ε*(1+b*b) := by
  apply localBound p y rich
  intro s
  have := t.upper s
  have := t.lower s
  have := t.mirror s
  have := t.opposite s
  grind

theorem zero {p y f g h : S → K} {A b : K} (rich : Rich p y)
    (t : Probes p y f g h A b 0) : b = 0 := by
  have z := robust rich t
  by_cases hb : b = 0
  · exact hb
  have pos := OrderedRing.sq_pos hb
  rw [Semiring.pow_two] at pos
  grind

/-- Sum over the two possible first answers. Their contrasts must both vanish.
    The untouched second probabilities for the quadrature inputs are 1 and 0. -/
theorem half {p q y f g h i j k : S → K} {A B b c hi lo d : K}
    (rp : Rich p y) (rq : Rich q y)
    (t : Probes p y f g h A b 0) (u : Probes q y i j k B c 0)
    (partition : hi - lo = b + c) (left : 1-d ≤ hi) (right : lo ≤ d) :
    1 ≤ 2*d := by
  have := zero rp t
  have := zero rq u
  grind

/-- Factorization for a later event, including cases of zero first probability. -/
theorem exhaust {p y f g h : S → K} {A b aligned : K}
    (rich : Rich p y) (t : Probes p y f g h A b 0)
    (mirror : ∀ s, f s + h s = A + y s*b)
    (opposite : ∀ s, g s + h s = A)
    (along : ∀ s, f s + g s = 2*p s*aligned) :
    ∀ s, f s = p s*aligned := by
  intro s
  have hb := zero rich t
  have := mirror s
  have := opposite s
  have := along s
  grind

#print axioms robust
#print axioms half
#print axioms exhaust
end Access
