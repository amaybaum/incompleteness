import Mathlib.Data.ZMod.Basic
set_option linter.unusedVariables false
set_option maxRecDepth 100000

/-! # The rounded contact of #2117, round 8 (q = 2, infinite cubic lattice), replayed in Lean's kernel
Law: next n = floor((sum of the six neighbours now + 1) / 3) - before n. Layout copied from `replay.py` of that round. -/
namespace Contact
abbrev Site := ℤ × ℤ × ℤ
abbrev State := (Site → ZMod 2) × (Site → ZMod 2)
def rounded (u : Site → ZMod 2) (n : Site) : ZMod 2 :=
  (((u (n.1 + 1, n.2.1, n.2.2)).val + (u (n.1 - 1, n.2.1, n.2.2)).val + (u (n.1, n.2.1 + 1, n.2.2)).val + (u (n.1, n.2.1 - 1, n.2.2)).val
    + (u (n.1, n.2.1, n.2.2 + 1)).val + (u (n.1, n.2.1, n.2.2 - 1)).val + 1) / 3 : ℕ)
/-- a state is (now, before) -/
def step (z : State) : State := (fun n => rounded z.1 n - z.2 n, z.1)
def run : ℕ → State → State
  | 0, z => z
  | t + 1, z => step (run t z)
def table (l : List (Site × ZMod 2)) (n : Site) : ZMod 2 := (l.lookup n).getD 0
def fixedNow : List (Site × ZMod 2) := [((-2,2,0), 1), ((2,-1,1), 1)]
def contact : List (Site × ZMod 2) := [((-2,2,1), 1), ((-2,-1,0), 1), ((-2,0,-1), 1), ((2,-1,0), 1), ((2,2,1), 1), ((2,1,2), 1)]
def reader : List (Site × ZMod 2) := [((0,1,0), 1), ((-1,2,2), 1), ((-1,-1,-1), 1), ((-1,-1,1), 1), ((-1,2,0), 1), ((-1,0,2), 1), ((1,-2,0), 1),
  ((1,-1,1), 1), ((1,0,2), 1), ((1,1,-1), 1)]
/-- two more ones in the detector (third remark of that round) -/
def extra : List (Site × ZMod 2) := [((-1,-2,0), 1), ((1,2,0), 1)]
/-- inputs x, p (first cell), u, v (second cell), switches a, b; all other digits 0 -/
def start (x p u v a b : ZMod 2) (more : List (Site × ZMod 2)) : State :=
  (table ([((-2,0,0), x), ((2,0,0), p), ((-2,1,1), u), ((2,1,1), v)] ++ fixedNow), table ([((0,-1,0), a), ((0,1,2), b)] ++ contact ++ reader ++ more))
def data (z : State) : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 := (z.1 (-2,0,0), z.1 (2,0,0), z.1 (-2,1,1), z.1 (2,1,1))
def ports (z : State) : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 := (z.1 (-1,0,0), z.1 (1,0,0), z.1 (-1,1,1), z.1 (1,1,1))

/-- **Both directions in one run:** after two steps the data are (1 - x, p + v, u + x, 1 - v), for all 16 inputs and all four switch settings -/
theorem both_ways : ∀ x p u v a b : ZMod 2, data (run 2 (start x p u v a b [])) = (1 - x, p + v, u + x, 1 - v) := by decide +kernel
/-- **Switches (1,0):** after three steps the ports show (0, 1 - (p + v), 1 - (u + x), 1), for all inputs -/
theorem opposite : ∀ x p u v : ZMod 2, ports (run 3 (start x p u v 1 0 [])) = (0, 1 - (p + v), 1 - (u + x), 1) := by decide +kernel
/-- so with a known partner (u, v) ONE run gives x and p, by reading two ports -/
theorem known_partner (x p u v : ZMod 2) : 1 - (ports (run 3 (start x p u v 1 0 []))).2.2.1 - u = x ∧ 1 - (ports (run 3 (start x p u v 1 0 []))).2.1 - v = p := by
  rw [opposite]; revert x p u v; decide
/-- **With the two extra ones** the four ports show the complements of all four data digits: all 16 inputs are told apart, no partner need be known -/
theorem all_four : ∀ x p u v : ZMod 2, data (run 2 (start x p u v 1 0 extra)) = (1 - x, p + v, u + x, 1 - v) ∧
    ports (run 3 (start x p u v 1 0 extra)) = (x, 1 - (p + v), 1 - (u + x), v) := by decide +kernel
end Contact
#print axioms Contact.both_ways
#print axioms Contact.opposite
#print axioms Contact.known_partner
#print axioms Contact.all_four
