import Mathlib.Tactic.DeriveFintype
/-! Law 362: x' (n) = G (x (n-1)) (x (n+1)) - x_before (n) mod 4.  One carrier passes a two-cell body.
Window of 40 sites, outside 0; everything stays at least 8 sites away from the window edge, so this is the motion on the infinite line. -/
def G : Nat -> Nat -> Nat
  | 0, 0 => 0 | 0, 1 => 1 | 0, 2 => 0 | 0, 3 => 3 | 1, 0 => 1 | 1, 1 => 2 | 1, 2 => 1 | 1, 3 => 2
  | 2, 0 => 0 | 2, 1 => 1 | 2, 2 => 0 | 2, 3 => 1 | 3, 0 => 3 | 3, 1 => 2 | 3, 2 => 1 | 3, 3 => 2 | _, _ => 0
def upd : Nat -> List Nat -> List Nat -> List Nat
  | l, c :: r :: cs, p :: ps => (G l r + 4 - p) % 4 :: upd c (r :: cs) ps
  | l, [_], p :: _ => [(G l 0 + 4 - p) % 4]
  | _, _, _ => []
def step (s : List Nat × List Nat) : List Nat × List Nat := (s.2, upd 0 s.2 s.1)
def run : Nat -> List Nat × List Nat -> List Nat × List Nat
  | 0, s => s | t + 1, s => run t (step s)
/-- write value `v` at the listed places -/
def put (l : List (Nat × Nat)) : List Nat := (List.range 40).map fun i => ((l.find? fun q => q.1 == i).map Prod.snd).getD 0

-- A in 1 -> [(17, 2), (25, 1)] [(18, 2), (26, 1)]
-- A in 3 -> [(25, 1)] [(16, 2), (18, 2), (26, 1)]
-- B in 1 -> [(17, 2), (25, 3)] [(18, 2), (26, 3)]
-- B in 3 -> [(25, 3)] [(16, 2), (18, 2), (26, 3)]
-- Ao in 1 -> [(19, 2), (25, 1)] [(18, 2), (26, 1)]
-- Ao in 3 -> [(17, 2), (19, 2), (25, 1)] [(26, 1)]
-- Bo in 1 -> [(19, 2), (25, 3)] [(18, 2), (26, 3)]
-- Bo in 3 -> [(17, 2), (19, 2), (25, 3)] [(26, 3)]
theorem one_pass :
    (run 12 (put [(19, 2), (13, 1)], put [(18, 2), (14, 1)]) = (put [(17, 2), (25, 1)], put [(18, 2), (26, 1)])) ∧
    (run 12 (put [(19, 2), (13, 3)], put [(18, 2), (14, 3)]) = (put [(25, 1)], put [(16, 2), (18, 2), (26, 1)])) ∧
    (run 12 (put [(13, 1)], put [(18, 2), (20, 2), (14, 1)]) = (put [(17, 2), (25, 3)], put [(18, 2), (26, 3)])) ∧
    (run 12 (put [(13, 3)], put [(18, 2), (20, 2), (14, 3)]) = (put [(25, 3)], put [(16, 2), (18, 2), (26, 3)])) ∧
    (run 12 (put [(19, 2), (13, 1)], put [(20, 2), (14, 1)]) = (put [(19, 2), (25, 1)], put [(18, 2), (26, 1)])) ∧
    (run 12 (put [(19, 2), (13, 3)], put [(20, 2), (14, 3)]) = (put [(17, 2), (19, 2), (25, 1)], put [(26, 1)])) ∧
    (run 12 (put [(19, 2), (21, 2), (13, 1)], put [(14, 1)]) = (put [(19, 2), (25, 3)], put [(18, 2), (26, 3)])) ∧
    (run 12 (put [(19, 2), (21, 2), (13, 3)], put [(14, 3)]) = (put [(17, 2), (19, 2), (25, 3)], put [(26, 3)])) := by
  decide +kernel
theorem rest : ∀ b ∈ [[0,1],[0,2],[1,2],[1,3]], run 2 (put ((b.filter (· % 2 == 1)).map fun s => (18+s,2)), put ((b.filter (· % 2 == 0)).map fun s => (18+s,2))) =
    (put ((b.filter (· % 2 == 1)).map fun s => (18+s,2)), put ((b.filter (· % 2 == 0)).map fun s => (18+s,2))) := by
  decide +kernel
#print axioms one_pass
#print axioms rest
