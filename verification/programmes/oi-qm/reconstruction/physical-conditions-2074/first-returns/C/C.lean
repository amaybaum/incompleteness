/- Finite and integer core. Probabilities are integer weights with total n. -/
def dep (p q : Bool) : Int := if p = q then 0 else 1
def cor (p q : Bool) : Int := if p = q then 1 else -1
/-- every deterministic table: CHSH <= 2 + 2 * number of distant dependences -/
theorem table_bound : ∀ a00 a01 a10 a11 b00 b01 b10 b11 : Bool,
  cor a00 b00 + cor a01 b01 + cor a10 b10 - cor a11 b11
   ≤ 2 + 2 * (dep a00 a01 + dep a10 a11 + dep b00 b10 + dep b01 b11) := by decide
/-- PR law: same marginal flips under r, winning condition for every hidden r -/
theorem pr_law : ∀ r x y : Bool, (xor r (xor r (x && y))) = (x && y) := by decide
/-- correlator versus marginals; p,q,s,t = weights of (+,+),(+,-),(-,+),(-,-) -/
theorem corr_marg (p q s t : Int) (hp : 0 ≤ p) (hq : 0 ≤ q) (hs : 0 ≤ s) (ht : 0 ≤ t) :
  (p+t-q-s) + ((p+q-s-t) - (p+s-q-t)) ≤ p+q+s+t ∧
  (p+t-q-s) - ((p+q-s-t) - (p+s-q-t)) ≤ p+q+s+t ∧
  -(p+t-q-s) + ((p+q-s-t) + (p+s-q-t)) ≤ p+q+s+t ∧
  -(p+t-q-s) - ((p+q-s-t) + (p+s-q-t)) ≤ p+q+s+t := by omega
/-- chain with signals s1..s4 (in correlator units, = 2 sigma): S + 2|alpha00| <= 4n + sum s -/
theorem chain (n e00 e01 e10 e11 a00 a01 a10 a11 b00 b01 b10 b11 s1 s2 s3 s4 : Int)
  (h1 : e00 + (a00-b00) ≤ n) (h1' : e00 - (a00-b00) ≤ n)
  (h2 : e01 + (a01-b01) ≤ n) (h2' : e01 - (a01-b01) ≤ n)
  (h3 : e10 + (a10-b10) ≤ n) (h3' : e10 - (a10-b10) ≤ n)
  (h4 : -e11 + (a11+b11) ≤ n) (h4' : -e11 - (a11+b11) ≤ n)
  (k1 : b00-b10 ≤ s1) (k1' : b10-b00 ≤ s1) (k2 : a10-a11 ≤ s2) (k2' : a11-a10 ≤ s2)
  (k3 : b01-b11 ≤ s3) (k3' : b11-b01 ≤ s3) (k4 : a00-a01 ≤ s4) (k4' : a01-a00 ≤ s4) :
  e00+e01+e10-e11 + 2*a00 ≤ 4*n + (s1+s2+s3+s4) ∧
  e00+e01+e10-e11 - 2*a00 ≤ 4*n + (s1+s2+s3+s4) := by omega
#print axioms table_bound
#print axioms pr_law
#print axioms corr_marg
#print axioms chain
