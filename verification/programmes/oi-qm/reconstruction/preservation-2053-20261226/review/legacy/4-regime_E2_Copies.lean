-- contacts of the four-bit world, one own cell (u,v), two systems
def step (x z u v : Bool) : Bool × Bool × Bool :=   -- T1 then T2: returns x',z',u'
  let u1 := u ^^ x; let z1 := z ^^ v
  let u2 := u1 ^^ z1; let x1 := x ^^ v
  (x1, z1, u2)
/-- An own cell with u known (false) and v arbitrary writes the sum of two hidden sums, and harms neither sum. -/
theorem writes_sum : ∀ x1 z1 x2 z2 v : Bool,
    let r := step x1 z1 false v; let s := step x2 z2 r.2.2 v
    s.2.2 = ((x1 ^^ z1) ^^ (x2 ^^ z2)) ∧ (r.1 ^^ r.2.1) = (x1 ^^ z1) ∧ (s.1 ^^ s.2.1) = (x2 ^^ z2) := by decide
/-- With one system alone the same act shows only v + x + z: v even hides it. -/
theorem alone_hidden : ∀ x z v : Bool, (step x z false v).2.2 = ((x ^^ z) ^^ v) := by decide

-- even/odd sums over choices "x or z on each copy", weights a, b
def EO (a b : Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n+1 => (a * (EO a b n).1 + b * (EO a b n).2, a * (EO a b n).2 + b * (EO a b n).1)
theorem eo (a b : Int) : ∀ n, (EO a b n).1 + (EO a b n).2 = (a+b)^n ∧ (EO a b n).1 - (EO a b n).2 = (a-b)^n
  | 0 => by simp [EO]
  | n+1 => by
    have ⟨h1, h2⟩ := eo a b n
    constructor
    · rw [Int.pow_succ, ← h1]; simp only [EO, Int.add_mul, Int.mul_add, Int.mul_comm]; omega
    · rw [Int.pow_succ, ← h2]; simp only [EO, Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_comm]; omega
theorem two_even (a b : Int) (n : Nat) : 2 * (EO a b n).1 = (a+b)^n + (a-b)^n := by
  have ⟨h1, h2⟩ := eo a b n; omega

theorem grow (D : Nat) : ∀ n : Nat, D^(n+1) + (n+1) * D^n ≤ (D+1)^(n+1)
  | 0 => by simp
  | n+1 => by
    have ih := grow D n
    have h := Nat.mul_le_mul_right (D+1) ih
    have e1 : (D^(n+1) + (n+1) * D^n) * (D+1) = D^(n+1+1) + (n+1+1) * D^(n+1) + (n+1) * D^n := by
      simp only [Nat.pow_succ, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc]; omega
    rw [Nat.pow_succ (D+1) (n+1)]; omega
/-- If all even sums stay within the unit D^n for every number n of copies, then a+b ≤ D (the ordinary line). -/
theorem line (D : Nat) (hD : 1 ≤ D) (a b : Int)
    (h : ∀ n, (EO a b n).1 ≤ ((D^n : Nat) : Int)) : a + b ≤ D := by
  apply Int.not_lt.mp; intro hlt
  have h2 := h (2*(2*D)); have t := two_even a b (2*(2*D))
  have hv : 0 ≤ (a-b)^(2*(2*D)) := by
    rw [Nat.two_mul, Int.pow_add]
    generalize (a-b)^(2*D) = w
    rcases Int.le_total 0 w with h0 | h0
    · exact Int.mul_nonneg h0 h0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h0 h0
  obtain ⟨s, hs⟩ : ∃ s : Nat, a + b = s := ⟨(a+b).toNat, by omega⟩
  have hs1 : D + 1 ≤ s := by omega
  have hp : (D+1)^(2*(2*D)) ≤ s^(2*(2*D)) := Nat.pow_le_pow_left hs1 _
  obtain ⟨m, hm⟩ : ∃ m, 2*(2*D) = m+1 := ⟨2*(2*D)-1, by omega⟩
  have g := grow D m
  have hc : (a+b)^(2*(2*D)) = ((s^(2*(2*D)) : Nat) : Int) := by rw [hs]; simp
  have hpos : 0 < D^m := Nat.pow_pos hD
  have e2 : (m+1) * D^m = 4 * D^(m+1) := by
    have h4 : m + 1 = 4 * D := by omega
    rw [Nat.pow_succ, h4, Nat.mul_comm (D^m) D, Nat.mul_assoc]
  have hpos2 : 0 < D^(m+1) := Nat.pow_pos hD
  rw [hm] at h2 t hv hp hc
  rw [e2] at g
  have hp' : (((D+1)^(m+1) : Nat) : Int) ≤ ((s^(m+1) : Nat) : Int) := Int.ofNat_le.mpr hp
  have g' : ((D^(m+1) + 4*D^(m+1) : Nat) : Int) ≤ (((D+1)^(m+1) : Nat) : Int) := Int.ofNat_le.mpr g
  generalize D^(m+1) = A at *
  generalize (D+1)^(m+1) = B at *
  generalize s^(m+1) = C at *
  omega
/-- example meeting the assumptions: a = b = 1, D = 2 (sharpness one half each) -/
example : ∀ n, n ≤ 6 → (EO 1 1 n).1 ≤ ((2^n : Nat) : Int) := by decide
/-- the pair test allows (7/10,7/10), four copies refuse it -/
example : (EO 7 7 2).1 ≤ 10^2 ∧ ¬ (EO 7 7 4).1 ≤ 10^4 := by decide
#print axioms writes_sum
#print axioms line
#print axioms two_even
