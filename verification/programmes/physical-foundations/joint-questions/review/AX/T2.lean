-- S : a pattern (three Bools, true = agree) -> may it ever occur
theorem cap4 : ∀ s0 s1 s2 s3 s4 s5 s6 s7 : Bool,
  let S : Bool → Bool → Bool → Bool := fun a b c =>
    match a,b,c with
    | false,false,false => s0 | false,false,true => s1 | false,true,false => s2 | false,true,true => s3
    | true,false,false => s4 | true,false,true => s5 | true,true,false => s6 | true,true,true => s7
  (s0.toNat+s1.toNat+s2.toNat+s3.toNat+s4.toNat+s5.toNat+s6.toNat+s7.toNat ≤ 4) →
  (∀ a b, (S a b true || S a b false) = true) →
  (∀ a b, (S a true b || S a false b) = true) →
  (∀ a b, (S true a b || S false a b) = true) →
  ∃ k : Bool, ∀ a b c, S a b c = true → (xor a (xor b c)) = k := by decide
#print axioms cap4
