/- Two-valued cells. Counts are integers over a common total n > 0: x,y,z = n * mean of the three questions.
   A pair question set {A,B} on two copies; A+B is, up to a fixed flip, the third question. -/
theorem sq_nonneg' (y : Int) : 0 ≤ y*y := by
  rcases Int.le_total 0 y with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg.mpr h) (Int.neg_nonneg.mpr h)
    rwa [Int.neg_mul_neg] at this
/-- WITH the flip: the chance of (A odd, B odd) on two copies, times 4 n^2, is n^2-x^2-y^2-z^2.
    Non-negative chance = the ball; hence path and phase means obey the circle bound. -/
theorem flip_circle (n x y z : Int) (h : 0 ≤ n*n + (-(x*x)) + (-(z*z)) + (-(y*y))) :
    x*x + z*z ≤ n*n := by
  have := sq_nonneg' y
  omega
example : (0:Int) ≤ 5*5 + (-(3*3)) + (-(4*4)) + (-(0*0)) ∧ (3:Int)*3+4*4 = 5*5 := by decide

/-- WITHOUT the flip: one joining of two equal cells (keep "phase labels agree"). -/
structure St where (n x y z : Nat)
def join (s : St) : St := ⟨s.n*s.n + s.z*s.z, s.x*s.x + s.y*s.y, 2*s.x*s.y, 2*s.n*s.z⟩
def it : Nat → St → St | 0, s => s | k+1, s => join (it k s)
theorem it_sum (s : St) : ∀ k, (it k s).x + (it k s).y = (s.x+s.y)^(2^k) ∧
    (it k s).n + (it k s).z = (s.n+s.z)^(2^k)
  | 0 => by simp [it]
  | k+1 => by
    have ⟨h1,h2⟩ := it_sum s k
    have e : 2^(k+1) = 2^k + 2^k := by rw [Nat.pow_succ]; omega
    constructor
    · rw [e, Nat.pow_add, ← h1]; simp only [it, join]; grind
    · rw [e, Nat.pow_add, ← h2]; simp only [it, join]; grind
theorem bern (m : Nat) : ∀ k, m^(k+1) + (k+1)*m^k ≤ (m+1)^(k+1)
  | 0 => by simp
  | k+1 => by
    have h := bern m k
    have h2 := Nat.mul_le_mul_right (m+1) h
    have e1 : (m+1)^(k+1+1) = (m+1)^(k+1)*(m+1) := Nat.pow_succ ..
    have e2 : m^(k+1+1) = m^(k+1)*m := Nat.pow_succ ..
    have e3 : m^(k+1) = m^k*m := Nat.pow_succ ..
    have h0 : 0 ≤ (k+1)*m^k := Nat.zero_le _
    rw [e1, e2]; rw [e3] at *; grind
theorem two_pow_big (m : Nat) : m < 2^m := Nat.lt_two_pow_self
/-- A start beyond both tetrahedra (x+y > n+z) leads, after finitely many joinings of copies,
    to means whose sum is more than twice the total, so one of them is above 1: an invalid chance. -/
theorem noflip_fails (s : St) (hn : 0 < s.n) (h : s.n + s.z < s.x + s.y) :
    ∃ k, 2 * (it k s).n < (it k s).x + (it k s).y := by
  refine ⟨s.n+s.z, ?_⟩
  have ⟨h1,h2⟩ := it_sum s (s.n+s.z)
  generalize hm : s.n + s.z = m at *
  have hmpos : 0 < m := by omega
  obtain ⟨j, hj⟩ : ∃ j, 2^m = j+1 := ⟨2^m-1, by have := two_pow_big m; omega⟩
  have hb := bern m j
  have hmono : (m+1)^(j+1) ≤ (s.x+s.y)^(j+1) := Nat.pow_le_pow_left (by omega) _
  have hjm : m < j+1 := by have := two_pow_big m; omega
  have hp : 0 < m^j := Nat.pow_pos hmpos
  have : m * m^j < (j+1) * m^j := Nat.mul_lt_mul_of_pos_right hjm hp
  have e : m^(j+1) = m * m^j := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [hj] at h1 h2
  omega
/- witness: the quantum-looking start (3/5... ) x=y=4,z=0,n=5 lies on neither tetrahedron and fails at once enough -/
example : 0 < (⟨5,4,4,0⟩:St).n ∧ (5:Nat)+0 < 4+4 := by decide
example : 2*(it 1 ⟨5,4,4,0⟩).n < (it 1 ⟨5,4,4,0⟩).x + (it 1 ⟨5,4,4,0⟩).y := by decide
/- control: half-known start x=n, y=z=0 never fails (first steps) -/
example : (it 3 ⟨1,1,0,0⟩).x = (it 3 ⟨1,1,0,0⟩).n := by decide
/-- q values: joining raises the odds f:g of the best content exactly when f > (q+1) g, i.e. chance > 1/q.
    (p stands for q-1.) Difference of the cross products. -/
theorem odds_general (p f g : Int) :
    ((p+2)*(f*f + p*(g*g))) * g - f*(2*(f*g) + ((p+1)*(p+1)+(p+1)-2)*(g*g))
      = p * g * ((f-g)*(f-(p+2)*g)) := by grind
/-- three values, signed joint chances a..i (rows = path, columns = phase), total t.
    If the relative cell of two copies has chance at most 1/3 at its origin (3*sum W^2 <= t^2),
    then path and phase chances obey 3*(sum Px^2 + sum Py^2) <= 4 t^2, which is V^2+D^2 <= 1. No sign condition. -/
theorem three_circle (a b c d e f g h i t : Int) (ht : t = a+b+c+d+e+f+g+h+i)
    (H : 3*(a*a+b*b+c*c+d*d+e*e+f*f+g*g+h*h+i*i) ≤ t*t) :
    3*((a+b+c)*(a+b+c)+(d+e+f)*(d+e+f)+(g+h+i)*(g+h+i)
      +(a+d+g)*(a+d+g)+(b+e+h)*(b+e+h)+(c+f+i)*(c+f+i)) ≤ 4*(t*t) := by
  have k1 := sq_nonneg' ((a+e+i)-(b+f+g)); have k2 := sq_nonneg' ((b+f+g)-(c+d+h))
  have k3 := sq_nonneg' ((a+e+i)-(c+d+h)); have k4 := sq_nonneg' ((a+f+h)-(b+d+i))
  have k5 := sq_nonneg' ((b+d+i)-(c+e+g)); have k6 := sq_nonneg' ((a+f+h)-(c+e+g))
  subst ht; grind
example : 3*(1*1+1*1+1*1+0*0+0*0+0*0+0*0+0*0+0*0) ≤ (3:Int)*3 := by decide  -- path known, phase even
example : ¬ (3*((1:Int)*1+1*1) ≤ 4*(1*1)) := by decide  -- known cell: hypothesis and conclusion both fail
#print axioms three_circle
#print axioms flip_circle
#print axioms noflip_fails
#print axioms odds_general
