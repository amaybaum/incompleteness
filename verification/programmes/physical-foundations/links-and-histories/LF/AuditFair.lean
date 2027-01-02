/-! LF: audit of FH/First (core Lean). The first three definitions and `stock_eq` are copied unchanged from FH/First.lean. -/
namespace First
def stock (a : Int) (j : Int) : List Bool → Int → Int
  | [], q => q
  | o :: l, q => stock a j l (q + a - (if o then j else -j))
def ans (j : Int) : List Bool → Int | [] => 0 | o :: l => (if o then j else -j) + ans j l
theorem stock_eq (a j : Int) : ∀ l q, stock a j l q = q + a * l.length - ans j l := by
  intro l; induction l with
  | nil => intro q; simp [stock, ans]
  | cons o l ih => intro q; simp only [stock, ans, ih, List.length_cons, Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one]; omega
/-- Without the bound at the end the conclusion fails. -/
theorem end_needed : (-1 ≤ (0:Int) ∧ (0:Int) ≤ 1) ∧ ¬ (-(2*1) ≤ 0 * ([true,true,true].length : Int) - ans 1 [true,true,true]) := by decide
/-- Without the bound at the start it fails too. -/
theorem start_needed : (-1 ≤ stock 0 1 [true,true,true] 3 ∧ stock 0 1 [true,true,true] 3 ≤ 1) ∧ ¬ (-(2*1) ≤ 0 * ([true,true,true].length : Int) - ans 1 [true,true,true]) := by decide
/-- The hypotheses can be met, and 2B is reached. -/
theorem met : (-1 ≤ stock 0 1 [true,true] 1 ∧ stock 0 1 [true,true] 1 ≤ 1) ∧ ans 1 [true,true] = 2*1 := by decide
theorem ans_all (j : Int) : ∀ n : Nat, ans j (List.replicate n true) = j * n := by
  intro n; induction n with
  | zero => simp [ans]
  | succ n ih => simp only [List.replicate_succ, ans, ih, ite_true, Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one]; omega
/-- **What the hypothesis costs.** A device whose stock stays bounded can't say yes n times in a row once n·(j - a) > 2B.
So its answers aren't independent: independent answers of chance above 0 allow every row of yes. -/
theorem no_long_row (a j B : Int) (n : Nat) (q : Int) (h0 : -B ≤ q ∧ q ≤ B) (h1 : -B ≤ stock a j (List.replicate n true) q) :
    (j - a) * n ≤ 2*B := by
  rw [stock_eq, ans_all, List.length_replicate] at h1; rw [Int.sub_mul]; omega
/-- Equal bodies aren't needed: each body may bring its own amount. -/
def stock' (j : Int) : List (Int × Bool) → Int → Int
  | [], q => q
  | p :: l, q => stock' j l (q + p.1 - (if p.2 then j else -j))
def gap (j : Int) : List (Int × Bool) → Int | [] => 0 | p :: l => p.1 - (if p.2 then j else -j) + gap j l
theorem fair_any (j : Int) : ∀ (l : List (Int × Bool)) (q : Int), stock' j l q = q + gap j l := by
  intro l; induction l with
  | nil => intro q; simp [stock', gap]
  | cons o l ih => intro q; simp only [stock', gap, ih]; omega
end First
#print axioms First.end_needed
#print axioms First.start_needed
#print axioms First.met
#print axioms First.no_long_row
#print axioms First.fair_any
