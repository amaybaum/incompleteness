/-- a = C(N,k), b = C(N,k+1), r = N-k, Pascal step (k+1) b = r a. One more link off: weight b q^m against a q^(m+1). -/
theorem switch_sign (a b k r q m : Nat) (ha : 0 < a) (hq : 0 < q) (h : (k+1)*b = r*a) :
    a * q^(m+1) < b * q^m ↔ q*(k+1) < r := by
  have hp : 0 < q^m := Nat.pow_pos hq
  have e1 : a * q^(m+1) = (a*q) * q^m := by rw [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm (q^m) q]
  rw [e1, Nat.mul_lt_mul_right hp]
  have e2 : (k+1)*(a*q) = (q*(k+1))*a := by ac_rfl
  rw [← Nat.mul_lt_mul_left (Nat.succ_pos k), Nat.succ_eq_add_one, e2, h, Nat.mul_lt_mul_right ha]

/-- number of in/out changes along a lattice line, read from state b -/
def changes : Bool → List Bool → Nat
  | _, [] => 0
  | b, c :: l => (if b = c then 0 else 1) + changes c l

theorem changes_parity : ∀ (l : List Bool) (b : Bool), changes b (l ++ [b]) % 2 = 0 := by
  have g : ∀ (l : List Bool) (b c : Bool), changes b (l ++ [c]) % 2 = if b = c then 0 else 1 := by
    intro l; induction l with
    | nil => intro b c; cases b <;> cases c <;> decide
    | cons x l ih => intro b c; have := ih x c; simp only [List.cons_append, changes]; cases b <;> cases c <;> cases x <;> simp_all <;> omega
  intro l b; simpa using g l b b

/-- hidden excitations of negative conserved energy: count W strictly growing in the excitation number n. Raising
    the visible energy by e at fixed total total T = v - n adds e excitations: the weight GROWS with v. -/
theorem wrong_sign (W : Nat → Nat) (hW : ∀ n, W n < W (n+1)) (v n n' e T : Int) (_ : T = v - n)
    (_ : T = (v+e) - n') (he : 0 < e) (hn : 0 ≤ n) : W n.toNat < W n'.toNat := by
  have mono : ∀ d n : Nat, W n < W (n+d+1) := by
    intro d; induction d with
    | zero => intro n; exact hW n
    | succ d ih => intro n; exact Nat.lt_trans (ih n) (hW _)
  have h : n'.toNat = n.toNat + (e.toNat - 1) + 1 := by omega
  rw [h]; exact mono _ _
#print axioms switch_sign
#print axioms changes_parity
#print axioms wrong_sign
