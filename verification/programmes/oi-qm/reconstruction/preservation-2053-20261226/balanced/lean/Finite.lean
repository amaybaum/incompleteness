import Averages
open Lean.Grind Lean.Grind.OrderedRing Std Forecast
namespace FiniteLab
attribute [local instance] Semiring.natCast
variable {I R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- The continuation may be different after every outcome. The score increment
-- is the recorded integer. A conditional bound is required at each node.
inductive Run (I R : Type) [Field R] [LE R] : Nat → Type
| done : Run I R 0
| ask {n} (p : Avg I R) (g : I → Nat) (t : I → Run I R n) : Run I R (n+1)

def allowed (u : R) (K : Nat) : {n : Nat} → Run I R n → Prop
| _, .done => True
| _, .ask p g t => (∀ i, g i ≤ K) ∧ p.E (fun i => (g i : R)) ≤ u ∧ ∀ i, allowed u K (t i)

def hit (T : Nat) (s : Nat) : {n : Nat} → Run I R n → R
| _, .done => if T ≤ s then 1 else 0
| _, .ask p g t => p.E (fun i => hit T (s+g i) (t i))

theorem power {r : R} (hr : 0 ≤ r) {n : Nat} : 0 ≤ r^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; grind
  | succ n ih => rw [Semiring.pow_succ]; exact mul_nonneg ih hr

theorem grow (r : R) (hr : 1 ≤ r) (a b : Nat) (le : a ≤ b) : r^a ≤ r^b := by
  induction le with
  | refl => exact le_refl _
  | @step b _ ih =>
    have z : 0 ≤ r := by grind
    have u : 0 ≤ r^b := power z
    have h := mul_le_mul_of_nonneg_left hr u
    rw [Semiring.pow_succ]
    grind

theorem tail {n K : Nat} {u r d : R} (hr : 1 ≤ r) (hd : 0 ≤ d)
    (chord : ∀ j : Nat, j ≤ K → r^j ≤ 1+d*(j:R)) (hu : 0 ≤ u)
    (T s : Nat) (t : Run I R n) (valid : allowed u K t) :
    r^T * hit T s t ≤ r^s * (1+d*u)^n := by
  induction t generalizing s with
  | done =>
    rw [hit, Semiring.pow_zero]
    split
    · next h => have := grow r hr T s h; grind
    · have := grow r hr 0 s (Nat.zero_le _)
      rw [Semiring.pow_zero] at this
      grind
  | @ask n p g t ih =>
    rw [allowed] at valid
    have pm := p.mono (fun i => r^(g i)) (fun i => 1+d*(g i:R)) (fun i => chord _ (valid.1 i))
    rw [p.add,p.cst,p.mul] at pm
    have m := mul_le_mul_of_nonneg_left valid.2.1 hd
    have bound : p.E (fun i => r^(g i)) ≤ 1+d*u := by grind
    let a := (1+d*u)^n
    have na : 0 ≤ a := power (by have := mul_nonneg hd hu; grind)
    have ns : 0 ≤ r^s := power (by grind)
    have localBound (i : I) :
        r^T * hit T (s+g i) (t i) ≤ (r^s*a)*r^(g i) := by
      have v := ih i (s+g i) (valid.2.2 i)
      rw [Semiring.pow_add] at v
      unfold a
      grind
    have z := p.mono _ _ localBound
    rw [p.mul,p.mul] at z
    have f := mul_le_mul_of_nonneg_left bound (mul_nonneg ns na)
    rw [hit,Semiring.pow_succ]
    have k := le_trans z f
    unfold a at k
    grind
end FiniteLab
