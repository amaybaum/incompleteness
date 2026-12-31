import Std
import Supply
namespace HorizonRobust
open HorizonSupply

/-- Every winning atom has at least half of the excess over the local win budget. -/
theorem wins (a b c d : Table) (n : Nat) (h : Silent a b c d n) :
    let L := losses a b c d
    n ≤ 2*a.pp+L ∧ n ≤ 2*a.mm+L ∧ n ≤ 2*b.pp+L ∧ n ≤ 2*b.mm+L ∧
    n ≤ 2*c.pp+L ∧ n ≤ 2*c.mm+L ∧ n ≤ 2*d.pm+L ∧ n ≤ 2*d.mp+L := by
  obtain ⟨ma, mb, mc, md, u, v, w, z⟩ := h
  simp only [losses, mass, diff, same, left, right] at *
  omega

def Heavy (n L i j k : Nat) := n ≤ 2*i+L ∧ n ≤ 2*j+L ∧ L ≤ 4*k

theorem select (a b c d : Table) (n : Nat) (h : Silent a b c d n) :
    let L := losses a b c d
    Heavy n L a.pp a.mm (diff a) ∨ Heavy n L b.pp b.mm (diff b) ∨
    Heavy n L c.pp c.mm (diff c) ∨ Heavy n L d.pm d.mp (same d) := by
  have hh := wins a b c d n h
  simp only [Heavy, losses] at *
  omega

/-- The scaled winning masses are b+x, b+y and the combined losing mass is L+z.
    At b ≥ L, moving all the excess to the first win maximizes the square sum. -/
theorem squares (x y z L b : Nat) (h : x+y+z = 3*L) (hb : L ≤ b) :
    (b+x)^2 + (b+y)^2 + (L+z)^2 ≤ (b+3*L)^2 + b^2 + L^2 := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hb
  have eq : (b+x)^2 + (b+y)^2 + (L+z)^2 + (2*x*y+2*x*z+2*y*z+2*d*z)
      = (b+(x+y+z))^2 + b^2 + L^2 := by rw [hd]; grind
  rw [h] at eq
  omega

theorem collision (n L a b c d : Nat) (s : a+b+c+d = n) (h : Heavy n L a b (c+d))
    (hl : 3*L ≤ 2*n) :
    8*(a^2+b^2+c^2+d^2) + 2*(n*L) ≤ 4*n^2 + 3*L^2 := by
  unfold Heavy at h
  let m := 2*(n-L)
  obtain ⟨x,hx⟩ := Nat.exists_eq_add_of_le (show m ≤ 4*a by unfold m; omega)
  obtain ⟨y,hy⟩ := Nat.exists_eq_add_of_le (show m ≤ 4*b by unfold m; omega)
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le (show L ≤ 4*(c+d) by omega)
  have hm : m+2*L = 2*n := by unfold m; omega
  have hh := squares x y z L m (by omega) (by omega)
  rw [← hx, ← hy, ← hz] at hh
  have eq : (4*a)^2 + (4*b)^2 + (4*(c+d))^2 =
      16*(a^2+b^2+c^2+d^2) + 32*c*d := by grind
  have ee : (m+3*L)^2 + m^2 + L^2 + 4*(n*L) = 8*n^2 + 6*L^2 := by
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show L ≤ n by omega)
    have em : m = 2*k := by omega
    rw [em,hk]
    grind
  omega

theorem strict (n L v : Nat) (h : 8*v + 2*(n*L) ≤ 4*n^2 + 3*L^2)
    (hp : 0 < L) (hl : 3*L < 2*n) : 2*v < n^2 := by
  have w := Nat.mul_lt_mul_of_pos_right hl hp
  rw [Nat.mul_assoc, Nat.mul_assoc, ← Nat.pow_two] at w
  omega
end HorizonRobust
#print axioms HorizonRobust.wins
#print axioms HorizonRobust.select
#print axioms HorizonRobust.squares
#print axioms HorizonRobust.collision
#print axioms HorizonRobust.strict

namespace HorizonRobust
/-- A weighted answer tree. The second parameter is the sum of squared leaf
    masses. Relative to each prefix, the child masses satisfy the one-step bound. -/
inductive Tree (r s : Nat) : Nat → Nat → Nat → Prop
  | leaf (n : Nat) : Tree r s 0 n (n^2)
  | node {m a b c d u v w x : Nat}
      (ha : Tree r s m a u) (hb : Tree r s m b v)
      (hc : Tree r s m c w) (hd : Tree r s m d x)
      (cost : s*(a^2+b^2+c^2+d^2) ≤ r*(a+b+c+d)^2) :
      Tree r s (m+1) (a+b+c+d) (u+v+w+x)

theorem compound {r s m n z : Nat} (h : Tree r s m n z) :
    s^m*z ≤ r^m*n^2 := by
  induction h with
  | leaf => simp
  | @node t a b c d u v w x _ _ _ _ cost ia ib ic id =>
    have hsum : s^t*(u+v+w+x) ≤ r^t*(a^2+b^2+c^2+d^2) := by
      simp only [Nat.mul_add]
      exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add ia ib) ic) id
    rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_comm (s^t) s,
        Nat.mul_assoc, Nat.mul_assoc]
    apply Nat.le_trans (Nat.mul_le_mul_left s hsum)
    rw [Nat.mul_left_comm s]
    exact Nat.mul_le_mul_left _ cost

/-- Given integer leaf weights, the squared sum of any k chosen weights
    is at most k times their square sum. -/
theorem mass_bound (xs : List Nat) :
    xs.sum ^ 2 ≤ xs.length * (xs.map (fun x => x^2)).sum := by
  suffices h : ∀ a b : Nat, 2*a*b*xs.sum ≤ xs.length*a^2 + b^2*(xs.map (fun x => x^2)).sum by
    have t := h xs.sum xs.length
    cases xs with
    | nil => simp
    | cons i l =>
      have len : 0 < (i::l).length := by simp
      apply Nat.le_of_mul_le_mul_left _ len
      have h1 : 2*(i::l).sum*(i::l).length*(i::l).sum =
          (i::l).length*(i::l).sum^2 + (i::l).length*(i::l).sum^2 := by grind
      rw [h1, Nat.pow_two (i::l).length, Nat.mul_assoc (i::l).length (i::l).length] at t
      exact Nat.le_of_add_le_add_left t
  induction xs with
  | nil => simp
  | cons x xs ih =>
    intro a b
    have p : 2*a*b*x ≤ a^2 + b^2*x^2 := by
      cases Nat.le_total a (b*x) with
      | inl e =>
        obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le e
        have ee : 2*a*b*x + d^2 = a^2 + b^2*x^2 := by
          rw [Nat.mul_assoc (2*a) b x, ← Nat.mul_pow, hd]; grind
        omega
      | inr e =>
        obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le e
        rw [hd]; grind
    simp only [List.sum_cons, List.length_cons, List.map_cons, Nat.succ_mul xs.length, Nat.mul_add]
    have k := ih a b
    omega
end HorizonRobust
#print axioms HorizonRobust.compound
#print axioms HorizonRobust.mass_bound
