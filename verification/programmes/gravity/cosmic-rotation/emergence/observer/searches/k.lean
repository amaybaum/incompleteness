/-- one step on a row with offset 8, zero (=8) outside -/
def go : Nat → List Nat → List Nat → List Nat
  | l, b :: bs, a :: as => ((l + bs.headD 8 + 15) / 3 + 6 - a) :: go b bs as
  | _, _, _ => []
def run : Nat → List Nat → List Nat → List Nat × List Nat
  | 0, a, b => (a, b)
  | n+1, a, b => run n b (go 8 b a)
def A : List Nat := List.replicate 120 8 ++ [9] ++ List.replicate 120 8
example : (run 200 (List.replicate 241 8) A) = (List.replicate 241 8, A) := by decide +kernel
