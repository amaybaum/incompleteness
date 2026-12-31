import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
/-!
# Two second-order reversible rules with an exactly conserved local energy

`A` : symmetric neighbour matrix of a finite lattice.  `p` older slice, `x` present slice, `y` next slice.
* `spin` : values -1, +1; a cell changes its older value only where the neighbour sum of `x` is zero
  (q = 2, threshold set {3}, the rule known as Q2R).  The Ising energy between the two slices is conserved.
* `reflect` : integer values; `y = 2 m - p` where `m` is the exact mean of the neighbours, else `y = p`.
  The energy `sum A u v (x u - p v)^2` is conserved.
* `only_three` : for a spin cell with six neighbours, a flip keeps the Ising energy only at three neighbours "one".
-/
namespace Energy
variable {V : Type*} [Fintype V]

def h (A : V → V → ℤ) (x : V → ℤ) (v : V) : ℤ := ∑ u, A v u * x u
def ising (A : V → V → ℤ) (x p : V → ℤ) : ℤ := ∑ v, p v * h A x v

theorem ising_symm (A : V → V → ℤ) (hA : ∀ u v, A u v = A v u) (x p : V → ℤ) : ising A x p = ising A p x := by
  unfold ising h
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => by rw [hA v u]; ring

/-- `y` may differ from `p` only where the field of `x` vanishes. -/
theorem spin (A : V → V → ℤ) (hA : ∀ u v, A u v = A v u) (p x y : V → ℤ)
    (rule : ∀ v, h A x v ≠ 0 → y v = p v) : ising A y x = ising A x p := by
  rw [ising_symm A hA y x]
  unfold ising
  refine Finset.sum_congr rfl fun v _ => ?_
  by_cases c : h A x v = 0
  · simp [c]
  · rw [rule v c]

theorem only_three (n : ℕ) (_ : n ≤ 6) (s : ℤ) (hs : s = 1 ∨ s = -1) :
    (-s) * (2 * (n:ℤ) - 6) = s * (2 * (n:ℤ) - 6) ↔ n = 3 := by
  rcases hs with r | r <;> subst r <;> constructor <;> intro k <;> omega

def grad (A : V → V → ℤ) (x p : V → ℤ) : ℤ := ∑ v, ∑ u, A v u * (p v - x u) ^ 2

theorem grad_symm (A : V → V → ℤ) (hA : ∀ u v, A u v = A v u) (x p : V → ℤ) : grad A x p = grad A p x := by
  unfold grad
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => by rw [hA v u]; ring

/-- degree `d`; `d * (y + p) = 2 * (neighbour sum)` where the cell reflects, else it keeps its older value. -/
theorem reflect (A : V → V → ℤ) (hA : ∀ u v, A u v = A v u) (d : ℤ) (hd : ∀ v, ∑ u, A v u = d) (p x y : V → ℤ)
    (rule : ∀ v, y v = p v ∨ d * (y v + p v) = 2 * h A x v) : grad A y x = grad A x p := by
  rw [grad_symm A hA y x]
  unfold grad
  refine Finset.sum_congr rfl fun v _ => ?_
  have e : ∀ z : ℤ, ∑ u, A v u * (z - x u) ^ 2 = d * z ^ 2 - 2 * z * h A x v + ∑ u, A v u * x u ^ 2 := by
    intro z
    rw [← hd v, h, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => by ring
  rw [e, e]
  rcases rule v with r | r
  · rw [r]
  · have : (y v - p v) * (d * (y v + p v) - 2 * h A x v) = 0 := by rw [r]; ring
    linear_combination this

/-- Silent fields: a field whose neighbour sum is three times its own wave step is added without any rounding. -/
theorem silent (S k H : ℤ) (hk : H = 3 * k) : (S + H + 1) / 3 = (S + 1) / 3 + k := by omega
end Energy
#print axioms Energy.spin
#print axioms Energy.only_three
#print axioms Energy.reflect
#print axioms Energy.silent
