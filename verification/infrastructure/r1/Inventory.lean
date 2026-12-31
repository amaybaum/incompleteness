import Lean
import R1Pair

open Lean

example (a r c : Nat) (h : a + r ≤ c) : a ≤ c := R1.debit a r c h
example (a b u v : Nat) (h : a ≤ u) (k : b ≤ v) : a + b ≤ u + v :=
  R1.combine a b u v h k
example (a b r s u v c : Nat) (h : a + r ≤ u) (k : b + s ≤ v) (t : u + v ≤ c) :
    a + b ≤ c := R1.allocation a b r s u v c h k t

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if mod == `R1Debit || mod == `R1Pair then
      for n in env.header.moduleData[i]!.constNames do
        let some ci := env.find? n | throwError "unresolved inventory entry"
        let .thmInfo _ := ci | throwError "unexpected declaration kind"
        IO.println ("R1|" ++ toString mod ++ "|" ++ toString n ++ "|" ++
          (Json.str (toString ci.type)).compress)

#print axioms R1.debit
#print axioms R1.combine
#print axioms R1.allocation
