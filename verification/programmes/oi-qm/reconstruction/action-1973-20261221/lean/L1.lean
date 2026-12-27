import Std

/-!
Conditionally observable contact relations and the forward dyadic chain.
The scalar field need not be complete. The Archimedean property enters
only in two conclusions about infinite sequences.
-/
open Std Lean.Grind Lean.Grind.OrderedRing

namespace Spectrum

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- K at a sum contact, for actions x,y,z and a common correction a. -/
def bracket (x y z a : R) := (x+y)*z - x*y - a

/-- Both sides approach the contact coefficient closely enough in the
relevant directions, and both detuned products have nonnegative signs. -/
def Sides (k : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ dm dp km kp : R,
    dm < 0 ∧ 0 < dp ∧ 0 ≤ dm*km ∧ 0 ≤ dp*kp ∧ k-ε < km ∧ kp < k+ε

theorem contact (k : R) (h : Sides k) : k = 0 := by
  have lo : ∀ ε : R, 0 < ε → k < ε ∧ -ε < k := by
    intro ε hp
    obtain ⟨dm,dp,km,kp,hm,hp',hmk,hpk,hm',hp''⟩ := h ε hp
    have m := mul_nonneg_iff.mp hmk
    have p := mul_nonneg_iff.mp hpk
    grind
  have h₁ := lo k
  have h₂ := lo (-k)
  grind

theorem divide (d z n : R) (p : 0 < d) (e : d*z = n) : z = n/d := by
  have hn : d ≠ 0 := by grind
  rw [Field.div_eq_mul_inv, ← e]
  have := Field.mul_inv_cancel hn
  grobner

/-- Separate mixed-mode coefficient hypothesis. -/
theorem sumLaw (x y z a : R) (px : 0 < x) (py : 0 < y)
    (h : Sides (bracket x y z a)) : z = (x*y+a)/(x+y) := by
  have hk := contact _ h
  unfold bracket at hk
  exact divide _ _ _ (by grind) (by grobner)

/-- Positive root branch. Cross-multiplied multiplication of the
transformed coordinates q(w)=(w-b)/(w+b) equals a sum contact. -/
theorem transformed (x y z b : R) (pb : 0 < b) :
    (z-b)*(x+b)*(y+b) = (z+b)*(x-b)*(y-b) ↔ bracket x y z (b^2) = 0 := by
  have eq : (z-b)*(x+b)*(y+b) - (z+b)*(x-b)*(y-b) = 2*b*bracket x y z (b^2) := by
    unfold bracket
    grobner
  have hn : 2*b ≠ 0 := by grind
  constructor
  · intro h
    have hp : 2*b*bracket x y z (b^2) = 0 := by rw [← eq, h]; grind
    exact (Field.of_mul_eq_zero hp).resolve_left hn
  · intro h
    rw [h, Semiring.mul_zero] at eq
    grind

theorem recurrence (x y a : R) (px : 0 < x)
    (h : bracket x x y a = 0) : a = x*(2*y-x) ∧ y = (x^2+a)/(2*x) := by
  unfold bracket at h
  exact ⟨by grobner, divide _ _ _ (by grind) (by grobner)⟩

/-- The extra sum contact at inputs u and 2u is explicit. -/
theorem third (x y z a : R) (px : 0 < x) (py : 0 < y)
    (h : bracket x x y a = 0) (g : bracket x y z a = 0) :
    z = x*(3*y-x)/(x+y) := by
  unfold bracket at *
  exact divide _ _ _ (by grind) (by grobner)

/-- Two dyadic contacts alone determine the fourth frequency. -/
theorem fourth (x y w a : R) (py : 0 < y)
    (h : bracket x x y a = 0) (g : bracket y y w a = 0) :
    w = (y^2 + 2*x*y - x^2)/(2*y) := by
  unfold bracket at *
  exact divide _ _ _ (by grind) (by grobner)

/-- Exact rejection in either direction without fitting the last observation. -/
theorem residual (x y w : R) (py : 0 < y) :
    y*(2*w-y) = x*(2*y-x) ↔ w = (y^2 + 2*x*y - x^2)/(2*y) := by
  have p : 0 < 2*y := by grind
  constructor
  · intro eq
    exact divide _ _ _ p (by grobner)
  · intro eq
    have hn : 2*y ≠ 0 := by grind
    have e := Field.mul_inv_cancel hn
    rw [Field.div_eq_mul_inv] at eq
    grobner

/-- At every successor the action is at least b, even for a start below b. -/
theorem jump (x y b : R) (px : 0 < x) (h : bracket x x y (b^2) = 0) :
    2*x*(y-b) = (x-b)^2 ∧ b ≤ y := by
  unfold bracket at h
  have e : 2*x*(y-b) = (x-b)^2 := by grobner
  refine ⟨e, ?_⟩
  have p : 0 < 2*x := by grind
  have s : 0 ≤ (x-b)^2 := sq_nonneg
  have t : 0 ≤ y-b := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    rw [e, Semiring.mul_zero]
    exact s
  grind

theorem contract (x y b : R) (px : 0 < x) (pb : 0 ≤ b) (bx : b ≤ x)
    (h : bracket x x y (b^2) = 0) : 2*(y-b) ≤ x-b := by
  have p := (jump _ _ _ px h).1
  have s := mul_nonneg pb (show 0 ≤ x-b by grind)
  have e : x*(x-b) - x*(2*(y-b)) = b*(x-b) := by grobner
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left px).mp
  grind

def Chain (P : Nat → R) (a : R) : Prop :=
  ∀ n, 0 < P n ∧ bracket (P n) (P n) (P (n+1)) a = 0

theorem zeroBranch (P : Nat → R) (h : Chain P 0) (n : Nat) :
    (2 : R)^n * P n = P 0 := by
  induction n with
  | zero => rw [Semiring.pow_zero, Semiring.one_mul]
  | succ n ih =>
    obtain ⟨p,c⟩ := h n
    have r := (recurrence _ _ _ p c).1
    have pn : P n ≠ 0 := by grind
    have z := (Field.of_mul_eq_zero r.symm).resolve_left pn
    rw [Semiring.pow_succ]
    grobner

theorem dyadicError (P : Nat → R) (b : R) (pb : 0 ≤ b) (h : Chain P (b^2)) (n : Nat) :
    b ≤ P (n+1) ∧ (2:R)^n * (P (n+1) - b) ≤ P 1 - b := by
  have lower : ∀ i, b ≤ P (i+1) := fun i => (jump _ _ _ (h i).1 (h i).2).2
  refine ⟨lower n, ?_⟩
  induction n with
  | zero =>
    rw [Semiring.pow_zero, Semiring.one_mul]
    exact Std.le_refl _
  | succ n ih =>
    have step := contract _ _ _ (h (n+1)).1 pb (lower n) (h (n+1)).2
    have p : 0 ≤ (2:R)^n := by
      clear ih step
      induction n with
      | zero => rw [Semiring.pow_zero]; exact zero_le_one
      | succ k hk => rw [Semiring.pow_succ]; exact mul_nonneg hk (by grind)
    rw [Semiring.pow_succ, Semiring.mul_assoc]
    exact Std.le_trans (mul_le_mul_of_nonneg_left step p) ih

attribute [local instance] Semiring.natCast

def Arch (R : Type) [Field R] [LT R] : Prop :=
  ∀ δ M : R, 0 < δ → ∃ n : Nat, M < (n:R)*δ

theorem growth (n : Nat) : (n:R) + 1 ≤ (2:R)^n := by
  induction n with
  | zero => rw [Semiring.natCast_zero, Semiring.pow_zero]; grind
  | succ n ih =>
    have p : 0 ≤ (n:R) := natCast_nonneg
    rw [Semiring.natCast_succ, Semiring.pow_succ]
    grind

/-- An explicit eventual epsilon statement at every positive tolerance. -/
theorem convergence (arch : Arch R) (P : Nat → R) (b : R) (pb : 0 ≤ b)
    (h : Chain P (b^2)) (ε : R) (pe : 0 < ε) :
    ∃ N, ∀ m : Nat, N ≤ m → b ≤ P m ∧ P m < b + ε := by
  obtain ⟨n,hn⟩ := arch ε (P 1-b) pe
  refine ⟨n+1, ?_⟩
  intro m hm
  cases m with
  | zero => omega
  | succ k =>
    obtain ⟨lower,bound⟩ := dyadicError P b pb h k
    have q := natCast_le_natCast_of_le (R := R) n k (by omega)
    have gr := growth (R := R) k
    have large : (n:R) ≤ (2:R)^k := by grind
    have e := mul_le_mul_of_nonneg_right large (Std.le_of_lt pe)
    have p : 0 < (2:R)^k := by
      have kp : 0 ≤ (k:R) := natCast_nonneg
      grind
    have u : P (k+1)-b < ε := by
      apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left p).mp
      exact Std.lt_of_le_of_lt bound (Std.lt_of_lt_of_le hn e)
    exact ⟨lower, by grind⟩

/-- No negative common coefficient supports an infinite positive chain. -/
theorem nonnegative (arch : Arch R) (P : Nat → R) (a : R) (h : Chain P a) : 0 ≤ a := by
  by_cases ge : 0 ≤ a
  · exact ge
  have neg : a < 0 := by grind
  have step : ∀ n, (P (n+1))^2 ≤ (P n)^2 + a := by
    intro n
    obtain ⟨p,c⟩ := h n
    have r := (recurrence _ _ _ p c).1
    have d : 0 < P (n+1) := (h (n+1)).1
    have t := mul_nonneg_iff (a := P n) (b := 2*P (n+1)-P n)
    have small : P (n+1) ≤ 2*P n := by grind
    have m := mul_le_mul_of_nonneg_right small (Std.le_of_lt d)
    have e : 2*P n*P (n+1) = (P n)^2 + a := by grobner
    rw [← e, Semiring.pow_two]
    exact m
  have all : ∀ n : Nat, (P n)^2 ≤ (P 0)^2 + (n:R)*a := by
    intro n
    induction n with
    | zero => rw [Semiring.natCast_zero, Semiring.zero_mul, Semiring.add_zero]; exact Std.le_refl _
    | succ n ih =>
      rw [Semiring.natCast_succ, Semiring.right_distrib, Semiring.one_mul]
      have u := step n
      grind
  obtain ⟨n,q⟩ := arch (-a) ((P 0)^2) (by grind)
  have p := all n
  have s : 0 ≤ (P n)^2 := sq_nonneg
  rw [Ring.mul_neg] at q
  grind

#check contact
#print axioms contact
#check divide
#print axioms divide
#check sumLaw
#print axioms sumLaw
#check transformed
#print axioms transformed
#check recurrence
#print axioms recurrence
#check third
#print axioms third
#check fourth
#print axioms fourth
#check residual
#print axioms residual
#check jump
#print axioms jump
#check contract
#print axioms contract
#check zeroBranch
#print axioms zeroBranch
#check dyadicError
#print axioms dyadicError
#check growth
#print axioms growth
#check convergence
#print axioms convergence
#check nonnegative
#print axioms nonnegative

end Spectrum
