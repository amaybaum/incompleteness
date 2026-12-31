import Lean
import BudgetJoin

open Lean

theorem WP3Spec.t0 : ∀ (paid left cap : Nat) (fits : paid + left ≤ cap), paid ≤ cap := @R1.debit
theorem WP3Spec.t1 : ∀ (a b u v : Nat) (first : a ≤ u) (second : b ≤ v), a + b ≤ u + v := @R1.combine
theorem WP3Spec.t2 : ∀ (a b ra rb u v cap : Nat) (first : a + ra ≤ u) (second : b + rb ≤ v) (overall : u + v ≤ cap), a + b ≤ cap := @R1.allocation
theorem WP3Spec.t3 : ∀ (a b u v c : Nat) (ha : a ≤ u) (hb : b ≤ v) (fits : u + v ≤ c), a + b ≤ c := @WP3.bounded
theorem WP3Spec.t4 : ∀ (a b r u c : Nat) (ha : a + r ≤ u) (hb : b ≤ c), a + b ≤ u + c := @WP3.extend
theorem WP3Spec.t5 : ∀ (a b c d m n cap : Nat) (left : a + b ≤ m) (right : c + d ≤ n) (fits : m + n ≤ cap), (a + b) + (c + d) ≤ cap := @WP3.joinFour
theorem WP3Spec.t6 : ∀ (a r s cap : Nat) (h : (a + r) + s ≤ cap), a ≤ cap := @WP3.chain
theorem WP3Spec.t7 : ∀ (a r c d : Nat) (h : a + r ≤ c) (k : c ≤ d), a ≤ d := @WP3.narrow
theorem WP3Spec.t8 : ∀ (flag : Bool) (a b c : Nat) (ha : a ≤ c) (hb : b ≤ c), cond flag a b ≤ c := @WP3.select
theorem WP3Spec.t9 : ∀ (a b r s u v cap : Nat) (ha : (a + r) + s ≤ u) (hb : b ≤ v) (fits : u + v ≤ cap), a + b ≤ cap := @WP3.combineChain
theorem WP3Spec.t10 : ∀ (flag : Bool) (a b d u v cap : Nat) (ha : a ≤ u) (hb : b ≤ u) (hd : d ≤ v) (fits : u + v ≤ cap), cond flag a b + d ≤ cap := @WP3.combineChoice
theorem WP3Spec.t11 : ∀ (flag : Bool) (a b u v c cap : Nat) (ha : a ≤ u) (hb : b ≤ v) (fits : u + v ≤ cap) (hc : c ≤ cap), cond flag (a + b) c ≤ cap := @WP3.chooseOrJoin
theorem WP3Spec.t12 : ∀ (a b x y u v r cap : Nat) (ha : a + x ≤ u) (hb : b + y ≤ v) (joint : (u + v) + r ≤ cap), (a + b) + r ≤ cap := @WP3.keepReserve

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    IO.println ("DEP|" ++ toString mod)
    if mod == `R1Debit || mod == `R1Pair || mod == `BudgetParallel ||
        mod == `BudgetSerial || mod == `BudgetJoin then
      for n in env.header.moduleData[i]!.constNames do
        let some ci := env.find? n | throwError "unresolved inventory entry"
        let .thmInfo th := ci | throwError "unexpected declaration kind"
        unless th.levelParams.isEmpty do throwError "unexpected universes"
        IO.println ("LOCAL|" ++ toString mod ++ "|" ++ toString n ++ "|" ++
          (Json.str (toString ci.type)).compress)
  let some q0 := env.find? `WP3Spec.t0 | throwError "no expected type"
  IO.println ("SPEC|R1.debit|" ++ (Json.str (toString q0.type)).compress)
  let some q1 := env.find? `WP3Spec.t1 | throwError "no expected type"
  IO.println ("SPEC|R1.combine|" ++ (Json.str (toString q1.type)).compress)
  let some q2 := env.find? `WP3Spec.t2 | throwError "no expected type"
  IO.println ("SPEC|R1.allocation|" ++ (Json.str (toString q2.type)).compress)
  let some q3 := env.find? `WP3Spec.t3 | throwError "no expected type"
  IO.println ("SPEC|WP3.bounded|" ++ (Json.str (toString q3.type)).compress)
  let some q4 := env.find? `WP3Spec.t4 | throwError "no expected type"
  IO.println ("SPEC|WP3.extend|" ++ (Json.str (toString q4.type)).compress)
  let some q5 := env.find? `WP3Spec.t5 | throwError "no expected type"
  IO.println ("SPEC|WP3.joinFour|" ++ (Json.str (toString q5.type)).compress)
  let some q6 := env.find? `WP3Spec.t6 | throwError "no expected type"
  IO.println ("SPEC|WP3.chain|" ++ (Json.str (toString q6.type)).compress)
  let some q7 := env.find? `WP3Spec.t7 | throwError "no expected type"
  IO.println ("SPEC|WP3.narrow|" ++ (Json.str (toString q7.type)).compress)
  let some q8 := env.find? `WP3Spec.t8 | throwError "no expected type"
  IO.println ("SPEC|WP3.select|" ++ (Json.str (toString q8.type)).compress)
  let some q9 := env.find? `WP3Spec.t9 | throwError "no expected type"
  IO.println ("SPEC|WP3.combineChain|" ++ (Json.str (toString q9.type)).compress)
  let some q10 := env.find? `WP3Spec.t10 | throwError "no expected type"
  IO.println ("SPEC|WP3.combineChoice|" ++ (Json.str (toString q10.type)).compress)
  let some q11 := env.find? `WP3Spec.t11 | throwError "no expected type"
  IO.println ("SPEC|WP3.chooseOrJoin|" ++ (Json.str (toString q11.type)).compress)
  let some q12 := env.find? `WP3Spec.t12 | throwError "no expected type"
  IO.println ("SPEC|WP3.keepReserve|" ++ (Json.str (toString q12.type)).compress)

#print axioms R1.debit
#print axioms R1.combine
#print axioms R1.allocation
#print axioms WP3.bounded
#print axioms WP3.extend
#print axioms WP3.joinFour
#print axioms WP3.chain
#print axioms WP3.narrow
#print axioms WP3.select
#print axioms WP3.combineChain
#print axioms WP3.combineChoice
#print axioms WP3.chooseOrJoin
#print axioms WP3.keepReserve
