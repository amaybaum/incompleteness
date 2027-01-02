/- One joint for pairs and for groups of three: joint friction / bath friction = p/q. Lost shares: q/(q+2p) with two partners, q/(q+p) with one. -/
/-- The two lost shares add up to at most one exactly when q² ≤ 2p², that is p/q ≥ 1/√2. -/
theorem lost_shares (p q : Int) : q*(q+p) + q*(q+2*p) ≤ (q+2*p)*(q+p) ↔ q*q ≤ 2*(p*p) := by
  have e : (q+2*p)*(q+p) - (q*(q+p) + q*(q+2*p)) = 2*(p*p) - q*q := by grind
  omega

/-- A pair then has S = 2(p+q)/q (as long as this is at most 4). S² ≤ 8 and the exact three-body count exclude each other. -/
theorem no_joint (p q : Int) (hp : 0 ≤ p) (hq : 0 < q) (count : q*q ≤ 2*(p*p)) (pair : (p+q)*(p+q) ≤ 2*(q*q)) : False := by
  have e : (p+q)*(p+q) = p*p + 2*(p*q) + q*q := by grind
  have qq : 0 < q*q := Int.mul_pos hq hq
  have h : 2*(p*q) ≤ p*p := by omega
  by_cases hlt : p < q
  · have k := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hlt) hp
    have k0 := Int.mul_nonneg hp (Int.le_of_lt hq)
    omega
  · have k := Int.mul_le_mul_of_nonneg_right (show q ≤ p by omega) (Int.le_of_lt hq)
    have k' := Int.mul_le_mul_of_nonneg_left (show q ≤ p by omega) hp
    omega
#print axioms lost_shares
#print axioms no_joint
