import AndSafe
/-! X568. "New bit AND previous bit" for every endless word in any world outside the rod already follows from the older repeated AND:
feed the word x from one side and the same word one place later from the other side.  No counter.  (Here the reading tick depends on the word.) -/
namespace Trivial
open Copies GateRod AndSafe
def prev (x : Nat → Bool) : Nat → Bool | 0 => false | j+1 => x j
theorem new_and_previous_without_counter {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (x : Nat → Bool) (X : Nat → Int → Int → Int → Int)
    (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) (law : ∀ t x y z, In x y → RuleAt X t x y z)
    (s0 : ∀ a b z, In a b → X 0 a b z = field (Endless.W p q x (prev x)) 0 a b z)
    (s1 : ∀ a b z, In a b → X 1 a b z = field (Endless.W p q x (prev x)) 1 a b z)
    (j n : Nat) (hn : (n:Int) = Endless.use p q x (prev x) (j+1)) :
    X (n+1) (-1) 1 0 ≠ bg (n+1) (-1) 1 ↔ (x (j+1) = true ∧ x j = true) :=
  and_in_any_world hq hp x (prev x) X bin law s0 s1 (j+1) n hn
end Trivial
#print axioms Trivial.new_and_previous_without_counter
