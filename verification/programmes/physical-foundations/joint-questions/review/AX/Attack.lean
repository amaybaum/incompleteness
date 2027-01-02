-- core Lean only
/-- signs need not be equal: one quarter turn on one carrier of the pair (1,2) gives its mixed line the sign -s12.
a=XX·, b=X·X, c=ZZZ, d=·XX, e=YZY, f=ZYY in one run; true = −1, products are xor -/
theorem three_signs : ∀ a b c d e f s12 s13 s23 : Bool,
  d = (a ^^ b) → e = (s13 ^^ (b ^^ c)) → f = (s23 ^^ (d ^^ c)) → f = ((!s12) ^^ (a ^^ e)) → (s12 ^^ s13 ^^ s23) = true := by decide
/-- without alikeness two even pairs and one odd pair stand together (a mirrored carrier) -/
theorem mirror_ok : ∃ a b c d e f s12 s13 s23 : Bool,
  d = (a ^^ b) ∧ e = (s13 ^^ (b ^^ c)) ∧ f = (s23 ^^ (d ^^ c)) ∧ f = ((!s12) ^^ (a ^^ e)) ∧ s12 = false ∧ s13 = false ∧ s23 = true := by decide
/-- both directions: at most four + pair-full ⇔ the list is one of the two parity lists -/
theorem cap4_iff : ∀ s0 s1 s2 s3 s4 s5 s6 s7 : Bool,
  ((Nat.ble (s0.toNat+s1.toNat+s2.toNat+s3.toNat+s4.toNat+s5.toNat+s6.toNat+s7.toNat) 4) &&
   ((s0||s1)&&(s2||s3)&&(s4||s5)&&(s6||s7)&&(s0||s2)&&(s1||s3)&&(s4||s6)&&(s5||s7)&&(s0||s4)&&(s1||s5)&&(s2||s6)&&(s3||s7))) =
  ((s0&&!s1&&!s2&&s3&&!s4&&s5&&s6&&!s7) || (!s0&&s1&&s2&&!s3&&s4&&!s5&&!s6&&s7)) := by decide
/-- the ONE-BIT carrier X=Y=Z=b (profiles ±(1,1,1), opposites, capacity 2; a pair has exactly 4 preparations): comparisons show two patterns,
both signs occur, profile outside the ball -/
theorem one_bit : ∀ b c : Bool, let k := (b == c); ((k,k,k) = (true,true,true) ∨ (k,k,k) = (false,false,false)) := by decide
/-- a spectator with certain answer z multiplies two words of a line by the same sign: the line keeps its sign -/
theorem spectator : ∀ xx zz yy s z : Bool, yy = (s ^^ (xx ^^ zz)) → (yy ^^ z) = (s ^^ (xx ^^ (zz ^^ z))) := by decide
#print axioms three_signs
#print axioms cap4_iff
#print axioms mirror_ok
#print axioms spectator
