import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Bias
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def unit (t : R) := -1 ≤ t ∧ t ≤ 1
def act (s : Bool) (t : R) := if s then t else -t

-- Normalized projection ranks give singleton and pair bounds on either orientation.
-- The remaining triple has combined rank at least one full dimension.
theorem pair_rank (p q a b c : R)
    (sum : 2*(p+q+a+b+c)=5)
    (span : 1 ≤ a+b+c) (complement : 1 ≤ (1-a)+(1-b)+(1-c)) :
    unit ((2*p-1)+(2*q-1)) := by
  unfold unit
  grind

set_option maxHeartbeats 2000000 in
theorem zero (a b c d e : R)
    (h : a+b+c+d+e=0)
    (ha : unit a) (hb : unit b) (hc : unit c) (hd : unit d) (he : unit e)
    (hab : unit (a+b)) (hac : unit (a+c)) (had : unit (a+d)) (hae : unit (a+e))
    (hbc : unit (b+c)) (hbd : unit (b+d)) (hbe : unit (b+e))
    (hcd : unit (c+d)) (hce : unit (c+e)) (hde : unit (d+e))
    (p q r s t : Bool) :
    act p a + act q b + act r c + act s d + act t e ≤ 2 := by
  unfold unit at *
  unfold act
  grind (splits := 40)

-- The three proofs of the spectral cases enter explicitly, not by an
-- assumed bound on the overall mean. L is normalized and positive linear.
theorem blend {I : Type} (L : (I → R) → R)
    (mono : ∀ f g, (∀ i, f i ≤ g i) → L f ≤ L g)
    (aff : ∀ a b f, L (fun i => a+b*f i) = a+b*L f)
    (g m : I → R) (avg : 11*L m=3)
    (sector : ∀ i, (m i = 0 ∧ 10*g i ≤ 7) ∨
        (0 < m i ∧ m i < 1 ∧ 2*g i = 1) ∨ (m i = 1 ∧ g i ≤ 1)) :
    55*L g ≤ 43 := by
  have hi : L (fun i => 0+10*g i) ≤ L (fun i => 7+3*m i) := by
    apply mono
    intro i
    have := sector i
    grind
  rw [aff,aff] at hi
  grind

theorem mixture : (3:Rat)/11 + 8/11 * (7/10) = 43/55 := by grind
#print axioms pair_rank
#print axioms zero
#print axioms blend
#print axioms mixture
end Bias
