import Std

/- A single POVM. Outcome 0 is forbidden on every challenged input.
   On input i one additional, distinct outcome i is forbidden.
   The sum of these failure probabilities bounds outcome 0 on any
   other input, even with shared randomness.

   In a basis diagonalizing effect 0 with diagonal q,t, the i-th
   other effect is [[a,x+iy],[x-iy,b]]. In a spectral basis of
   the sum, l,h are its eigenvalues with l ≤ the failure p.
   Spectral reduction from actual qubit data is analytical. -/
namespace Exclusion
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

structure Test (R : Type) where
  a : R
  b : R
  x : R
  y : R
  l : R
  h : R
  p : R

def test (q t : R) (e : Test R) : Prop :=
  0 ≤ e.a ∧ e.x*e.x + e.y*e.y ≤ e.a*e.b ∧
  (q+e.a)*(t+e.b)-e.x*e.x-e.y*e.y = e.l*e.h ∧
  0 ≤ e.l ∧ e.h ≤ 1 ∧ e.l ≤ e.p

theorem cost {q t : R} {e : Test R} (ht : 0 ≤ t)
    (he : test q t e) : q*(t+e.b) ≤ e.p := by
  obtain ⟨ha,_,_,hl,hh,_⟩ := he
  have := OrderedRing.mul_nonneg ha ht
  have := OrderedRing.mul_le_mul_of_nonneg_left hh hl
  grind

def sum (f : Test R → R) : List (Test R) → R
  | [] => 0
  | e::es => f e + sum f es

theorem others {q t : R} (hq : 0 ≤ q) (ht : 0 ≤ t)
    (es : List (Test R)) (ok : ∀ e ∈ es, test q t e) :
    q*sum Test.b es ≤ sum Test.p es := by
  induction es with
  | nil => simp [sum]; grind
  | cons e es ih =>
    have he := cost ht (ok e (by simp))
    have hh := ih (fun x hx => ok x (by simp [hx]))
    have := OrderedRing.mul_nonneg hq ht
    simp only [sum]
    grind

structure Run (R : Type) where
  w : R
  q : R
  t : R
  u : R
  first : Test R
  rest : List (Test R)

def valid (r : Run R) : Prop :=
  0 ≤ r.w ∧ 0 ≤ r.q ∧ 0 ≤ r.t ∧ r.u ≤ r.q ∧
  r.t + r.first.b + sum Test.b r.rest = 1 ∧
  test r.q r.t r.first ∧ ∀ e ∈ r.rest, test r.q r.t e

def loss (r : Run R) := r.first.p + sum Test.p r.rest

theorem exclusion {r : Run R} (ok : valid r) : r.u ≤ loss r := by
  obtain ⟨_,hq,ht,_,hcomplete,hf,hr⟩ := ok
  have h1 := cost ht hf
  have h2 := others hq ht r.rest hr
  have h3 := congrArg (fun x => r.q*x) hcomplete
  unfold loss
  grind

def avg (f : Run R → R) : List (Run R) → R
  | [] => 0
  | r::rs => r.w*f r + avg f rs

theorem shared (rs : List (Run R)) (ok : ∀ r ∈ rs, valid r) :
    avg Run.u rs ≤ avg loss rs := by
  induction rs with
  | nil => simp [avg]
  | cons r rs ih =>
    have hr := ok r (by simp)
    have h1 := OrderedRing.mul_le_mul_of_nonneg_left (exclusion hr) hr.1
    have h2 := ih (fun x hx => ok x (by simp [hx]))
    simp only [avg]
    grind

/-- For U and the three half-word preparations, one event per
    input suffices. The two forbidden outcomes count as one event. -/
theorem four {rs : List (Run R)} (ok : ∀ r ∈ rs, valid r) {d : R}
    (u : 1 ≤ 4*(avg Run.u rs+d)) (zxl : avg loss rs ≤ 3*d) :
    1 ≤ 16*d := by
  have := shared rs ok
  grind

end Exclusion
#print axioms Exclusion.shared
#print axioms Exclusion.four
