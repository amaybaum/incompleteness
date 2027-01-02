/-! Core Lean. FH. -/
namespace First
/-- One run with a device that holds a conserved stock q along the asked direction: bodies bring a each, and leave with the answer ±1. Stock after the runs. -/
def stock (a : Int) (j : Int) : List Bool → Int → Int
  | [], q => q
  | o :: l, q => stock a j l (q + a - (if o then j else -j))
def ans (j : Int) : List Bool → Int | [] => 0 | o :: l => (if o then j else -j) + ans j l
theorem stock_eq (a j : Int) : ∀ l q, stock a j l q = q + a * l.length - ans j l := by
  intro l; induction l with
  | nil => intro q; simp [stock, ans]
  | cons o l ih => intro q; simp only [stock, ans, ih, List.length_cons, Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one]; omega
/-- **Used for ever without supply ⇒ linear.** If the stock stays between -B and B, the sum of the answers over N equal bodies differs from N·(component a) by at most 2B, in every run, however long. -/
theorem fair (a j B : Int) (l : List Bool) (q : Int) (h0 : -B ≤ q ∧ q ≤ B) (h1 : -B ≤ stock a j l q ∧ stock a j l q ≤ B) :
    a * l.length - ans j l ≤ 2*B ∧ -(2*B) ≤ a * l.length - ans j l := by
  rw [stock_eq] at h1; omega
end First
#print axioms First.fair
