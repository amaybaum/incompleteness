import Std
/-!
Two copies of a fair bit on disjoint material. Counts over a common finite
population, with no iid-trial assumption. Relating independent reports to
permutation dynamics is a separate step in the paper.
-/
namespace FairStock

-- m counts positive outputs across both copies. Flip all signs if m > n.
-- z is joint positive, u true joint positive, v true joint negative.
structure Trial where
  n : Int
  a : Int
  b : Int
  z : Int
  u : Int
  v : Int
  positive : 0 < n
  few : a + b ≤ n
  uniform : 2 * v ≤ n
  thumbs : u ≤ z
  others : v ≤ n - a - b + z
  uncoupled : n*z = a*b

-- Mixed reports are right once each, good joint reports twice, others zero.
def total (x : Trial) := x.a + x.b - 2*x.z + 2*(x.u + x.v)
def gain (x : Trial) := total x - x.n

theorem one (x : Trial) : gain x ≤ x.a + x.b := by
  unfold gain total
  have := x.uniform
  have := x.thumbs
  omega

theorem both (x : Trial) : gain x ≤ x.n - (x.a + x.b) + 2*x.z := by
  unfold gain total
  have := x.thumbs
  have := x.others
  omega

theorem bound (x : Trial) :
    gain x ≤ x.n ∧ 2 * x.n * x.n ≤ (2*x.n - gain x)*(2*x.n - gain x) := by
  have h := one x
  have j := both x
  have k := x.few
  have dp : 0 ≤ (x.a - x.b)*(x.a - x.b) := by
    by_cases lo : 0 ≤ x.a - x.b
    · exact Int.mul_nonneg lo lo
    · have u := Int.mul_nonneg (show (0:Int) ≤ -(x.a-x.b) by omega) (show (0:Int) ≤ -(x.a-x.b) by omega)
      simpa only [Int.neg_mul_neg] using u
  have hi := x.uncoupled
  have e := Int.mul_nonneg (show (0:Int) ≤ x.n by exact Int.le_of_lt x.positive)
    (show (0:Int) ≤ x.n - (x.a + x.b) + 2*x.z - gain x by omega)
  have f := Int.mul_nonneg (show (0:Int) ≤ x.a + x.b - gain x by omega)
    (show (0:Int) ≤ 2*x.n - x.a - x.b - gain x by omega)
  constructor
  · omega
  · grind

end FairStock
