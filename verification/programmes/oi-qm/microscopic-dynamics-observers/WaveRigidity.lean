import Std

/-!
# Local wave rigidity over the integers

Independent WP-2 calculation, MD-WP2-20261228-01. The hypotheses refer
to integer fields, prescribed traces and an interior residual stencil.
Everything below is proved in Lean 4.33.0 with Std.

## Geometry and data

Use zero-based axial positions 0,...,N−1 and transverse sites
`Site m N = Fin m → Fin N`, so d = m+1. Times are signed integers.
Time 0 can represent any chosen center. For |t| ≤ k−1 the trace covers
the first two axial layers and every transverse face. At strictly interior
positions the residual is d times the sum of the two temporal neighbors
minus the sum of all 2d spatial neighbors. D i u t records the residual
at the axial center i+1. The formulas may read the fields at times ±k.
Those values are unrestricted. Fields are total for indexing convenience.

## Statements

* `cube_middle` proves the requested uniqueness for an integer divisor p
  of d and a center alphabet injective modulo p^k. Primality is unnecessary.
  The stated case d,p ≥ 2 and k ≥ 1 is included. The general row result
  `propagate` allows graded congruence data and arbitrary transverse lists.
* For k > 0, `cube_prescribed_image` characterizes all attainable middle
  slices. The computed reference gives exact values on x ≤ k and transverse
  faces. At each other site any value congruent to the reference modulo
  d^k is possible, simultaneously. `feasible_iff` and `unique_given_iff`
  give criteria for site-dependent alphabets.
* `cube_iff` and `cube_free_iff` show that universal uniqueness amounts to
  N ≤ k+1 or injectivity modulo d^k, even for zero interior residual.
  For an interval, `cube_interval_iff` gives the threshold hi−lo < d^k
  when N ≥ k+2.

The alphabet is imposed only at time 0. Sufficiency survives extra
constraints. The converses concern precisely the data defined here.
Fixed exterior values, equations on faces, global boundedness and
periodicity can restrict the attainable set. No claim about these
additional requirements follows from the construction.

The final commands report the dependencies of every public theorem.
They use only the standard principles propext, Classical.choice and
Quot.sound, often a subset. See NOTES.md and evidence/ for the complete
run history, including failed probes and superseded drafts.
-/

set_option autoImplicit false

namespace WaveRigidity

/-- `i` is the axial position, `u` a transverse site and `t` the time. -/
abbrev Field (S : Type) := Nat → S → Int → Int

/-- Window k r t means |t| ≤ k−r, with the subtraction in the integers. -/
def Window (k r : Nat) (t : Int) : Prop :=
  -(k : Int) + (r : Int) ≤ t ∧ t + (r : Int) ≤ (k : Int)

/-- The neighbor list records multiplicity. It can be empty. -/
def sideSum {S : Type} (sites : List S) (X : Field S) (i : Nat) (t : Int) : Int :=
  (sites.map fun v => X i v t).sum

/-- At the center (i+1,u,t), with axial neighbors i and i+2. -/
def residual {S : Type} (d : Int) (adj : S → List S) (X : Field S)
    (i : Nat) (u : S) (t : Int) : Int :=
  d * (X (i+1) u (t+1) + X (i+1) u (t-1)) -
    (X i u t + X (i+2) u t + sideSum (adj u) X (i+1) t)

/-- Compare the supplied data at one time by a relation R. No residual at
    either axial endpoint or on a transverse face is required. -/
structure DataAt {S : Type} (N : Nat) (d : Int) (adj : S → List S) (face : S → Prop)
    (X Y : Field S) (t : Int) (R : Int → Int → Prop) : Prop where
  trace : ∀ i u, i < N → (i < 2 ∨ face u) → R (X i u t) (Y i u t)
  wave : ∀ i u, i+2 < N → ¬ face u →
    R (residual d adj X i u t) (residual d adj Y i u t)

/-- Injection of the alphabet into residues, expressed with Lean's integer
    Euclidean remainder. No global bound on either trajectory is assumed. -/
def Separates (q : Int) (A : Int → Prop) : Prop :=
  ∀ a b : Int, A a → A b → a % q = b % q → a = b

private theorem addDiff {q a b c e : Int} (h : q ∣ a - b) (h' : q ∣ c - e) :
    q ∣ (a+c) - (b+e) := by
  rw [show (a+c) - (b+e) = (a-b) + (c-e) by omega]
  exact Int.dvd_add h h'

private theorem sideDiff {S : Type} {q : Int} {i : Nat} {t : Int} {X Y : Field S}
    (sites : List S) (h : ∀ v, q ∣ X i v t - Y i v t) :
    q ∣ sideSum sites X i t - sideSum sites Y i t := by
  induction sites with
  | nil => exact Int.dvd_zero q
  | cons v sites ih =>
    simp only [sideSum, List.map_cons, List.sum_cons]
    exact addDiff (h v) ih

private theorem timeDiff {r : Nat} {p d a b c e : Int} (hp : p ∣ d)
    (h : p^r ∣ a - b) (h' : p^r ∣ c - e) :
    p^(r+1) ∣ d * (a+c) - d * (b+e) := by
  rw [← Int.mul_sub, Int.pow_succ, Int.mul_comm (p^r)]
  exact Int.mul_dvd_mul hp (addDiff h h')

/-- Solve the difference of two stencil equations for the forward neighbor. -/
private theorem stepDiff {q T T' L L' F F' B B' : Int}
    (ht : q ∣ T - T') (hl : q ∣ L - L') (hb : q ∣ B - B')
    (hw : q ∣ (T - (L + F + B)) - (T' - (L' + F' + B'))) :
    q ∣ F - F' := by
  rw [show F - F' = (T - T') - ((T - (L + F + B)) - (T' - (L' + F' + B'))) -
    ((L - L') + (B - B')) by omega]
  exact Int.dvd_sub (Int.dvd_sub ht hw) (Int.dvd_add hl hb)

/-- For each r and t with |t| ≤ k−r, propagate precision p^r to all layers.
    At positive depth the time terms come from depth r−1. The transverse sum
    comes from the preceding axial layer at the *same* depth and time. -/
theorem propagate {S : Type} {N k : Nat} {p d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S} (hp : p ∣ d)
    (data : ∀ s t, Window k (s+1) t →
      DataAt N d adj face X Y t (fun a b => p^(s+1) ∣ a - b))
    (r : Nat) (t : Int) (w : Window k r t) (x : Nat) (u : S) (hx : x < N) :
    p^r ∣ X x u t - Y x u t := by
  induction r generalizing t x u with
  | zero =>
    rw [Int.pow_zero]
    exact Int.one_dvd _
  | succ r prev =>
    have h := data r t w
    have wp : Window k r (t+1) := by unfold Window at *; omega
    have wm : Window k r (t-1) := by unfold Window at *; omega
    induction x using Nat.strongRecOn generalizing u with
    | ind x layer =>
      by_cases e : x < 2 ∨ face u
      · exact h.trace x u hx e
      · have bulk : ¬ face u := fun b => e (.inr b)
        match x with
        | 0 => exact False.elim (e (.inl (by decide)))
        | 1 => exact False.elim (e (.inl (by decide)))
        | i+2 =>
          have hm : i+1 < N := by omega
          have ht := timeDiff hp (prev (t+1) wp (i+1) u hm) (prev (t-1) wm (i+1) u hm)
          have hl := layer i (by omega) u (by omega)
          have hb := sideDiff (adj u) (fun v => layer (i+1) (by omega) v hm)
          exact stepDiff ht hl hb (h.wave i u hx bulk)

/-- Exact input data imply the graded congruence hypothesis of propagate. -/
theorem propagate_exact {S : Type} {N k : Nat} {p d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S} (hp : p ∣ d)
    (data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq)
    (r : Nat) (t : Int) (w : Window k r t) (x : Nat) (u : S) (hx : x < N) :
    p^r ∣ X x u t - Y x u t := by
  apply propagate (adj := adj) (face := face) hp _ r t w x u hx
  intro s t' ws
  have h := data t' (by unfold Window at *; omega)
  constructor
  · intro i v hi b
    rw [h.trace i v hi b, Int.sub_self]
    exact Int.dvd_zero _
  · intro i v hi b
    rw [h.wave i v hi b, Int.sub_self]
    exact Int.dvd_zero _

/-- At depth k the center discrepancies are multiples of p^k. They vanish
    if the center alphabet separates residues modulo p^k. -/
theorem middle {S : Type} {N k : Nat} {p d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S} {A : Int → Prop} (hp : p ∣ d)
    (data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq)
    (inj : Separates (p^k) A)
    (out : ∀ x u, x < N → A (X x u 0) ∧ A (Y x u 0))
    (x : Nat) (u : S) (hx : x < N) :
    X x u 0 = Y x u 0 := by
  have h := propagate_exact hp data k 0 (by unfold Window; omega) x u hx
  exact inj _ _ (out x u hx).1 (out x u hx).2
    (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h))

/-- An interval of at most q consecutive integers separates residues modulo q. -/
theorem interval_separates {lo hi q : Int} (width : hi - lo < q) :
    Separates q (fun z => lo ≤ z ∧ z ≤ hi) := by
  intro a b ha hb e
  have h : q ∣ a - b :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp e)
  have z := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by omega)
  omega

/-! ## Concrete cube, one axial and m transverse coordinates -/

abbrev Site (m N : Nat) := Fin m → Fin N

def boundary {m N : Nat} (u : Site m N) : Prop :=
  ∃ j, (u j).val = 0 ∨ (u j).val + 1 = N

/-- Shift in a transverse coordinate, clamping at the endpoint. Values at
    clamped centers are irrelevant because the residual is required off faces. -/
def lower {m N : Nat} (u : Site m N) (j : Fin m) : Site m N :=
  fun i => if i = j then ⟨(u i).val - 1, by have := (u i).isLt; omega⟩ else u i

def upper {m N : Nat} (u : Site m N) (j : Fin m) : Site m N :=
  fun i => if i = j then
    if e : (u i).val + 1 < N then ⟨(u i).val + 1, e⟩ else u i
  else u i

def cubeAdj {m N : Nat} (u : Site m N) : List (Site m N) :=
  List.ofFn (lower u) ++ List.ofFn (upper u)

/-- At every permitted residual center the two shifts really are by ±1 in j,
    and they fix every other coordinate. -/
theorem shifts_off_boundary {m N : Nat} (u : Site m N) (h : ¬ boundary u) (j : Fin m) :
    (lower u j j).val + 1 = (u j).val ∧
    (upper u j j).val = (u j).val + 1 ∧
    ∀ i, i ≠ j → lower u j i = u i ∧ upper u j i = u i := by
  have a : (u j).val ≠ 0 := fun e => h ⟨j, .inl e⟩
  have b : (u j).val + 1 ≠ N := fun e => h ⟨j, .inr e⟩
  have c : (u j).val + 1 < N := by omega
  refine ⟨?_, ?_, ?_⟩
  · simp [lower]
    omega
  · simp [upper, c]
  · intro i ne
    simp only [lower, upper, if_neg ne, and_self]

/-- Including the two axial neighbors, exactly 2d terms are counted. -/
theorem cube_degree {m N : Nat} (u : Site m N) :
    (cubeAdj u).length + 2 = 2 * (m+1) := by
  simp only [cubeAdj, List.length_append, List.length_ofFn]
  omega

/-- Use d=m+1 and an arbitrary integer divisor p of d. The output point
    (x,u) ranges over Fin N × (Fin m → Fin N), including the far axial face. -/
theorem cube_middle {m N k : Nat} {p : Int} {X Y : Field (Site m N)} {A : Int → Prop}
    (hp : p ∣ (m : Int)+1)
    (trace : ∀ t, Window k 1 t → ∀ i u, i < N → (i < 2 ∨ boundary u) → X i u t = Y i u t)
    (wave : ∀ t, Window k 1 t → ∀ i u, i+2 < N → ¬ boundary u →
      residual ((m : Int)+1) cubeAdj X i u t = residual ((m : Int)+1) cubeAdj Y i u t)
    (inj : Separates (p^k) A)
    (out : ∀ i u, i < N → A (X i u 0) ∧ A (Y i u 0))
    (x : Fin N) (u : Site m N) :
    X x.val u 0 = Y x.val u 0 :=
  middle (adj := cubeAdj) (face := boundary) hp
    (fun t w => ⟨trace t w, wave t w⟩) inj out x.val u x.isLt

/-- Interval version. In particular p can be d itself. -/
theorem cube_middle_interval {m N k : Nat} {p lo hi : Int} {X Y : Field (Site m N)}
    (hp : p ∣ (m : Int)+1)
    (data : ∀ t, Window k 1 t → DataAt N ((m : Int)+1) cubeAdj boundary X Y t Eq)
    (width : hi - lo < p^k)
    (out : ∀ i u, i < N →
      (lo ≤ X i u 0 ∧ X i u 0 ≤ hi) ∧ (lo ≤ Y i u 0 ∧ Y i u 0 ≤ hi))
    (x : Fin N) (u : Site m N) :
    X x.val u 0 = Y x.val u 0 :=
  middle hp data (interval_separates width) out x.val u x.isLt

/-! ## Exact recovery near the left edge, without any alphabet assumption -/

private theorem advance {S : Type} {N i : Nat} {d t : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S} {u : S}
    (data : DataAt N d adj face X Y t Eq) (hx : i+2 < N) (bulk : ¬ face u)
    (left : X i u t = Y i u t) (prev : ∀ v, X (i+1) v t = Y (i+1) v t) :
    X (i+2) u t - Y (i+2) u t =
      d * ((X (i+1) u (t+1) - Y (i+1) u (t+1)) + (X (i+1) u (t-1) - Y (i+1) u (t-1))) := by
  have sides : sideSum (adj u) X (i+1) t = sideSum (adj u) Y (i+1) t := by
    unfold sideSum
    rw [show (fun v => X (i+1) v t) = (fun v => Y (i+1) v t) from funext prev]
  have hw := data.wave i u hx bulk
  unfold residual at hw
  rw [left, sides] at hw
  rw [show (X (i+1) u (t+1) - Y (i+1) u (t+1)) + (X (i+1) u (t-1) - Y (i+1) u (t-1)) =
    (X (i+1) u (t+1) + X (i+1) u (t-1)) - (Y (i+1) u (t+1) + Y (i+1) u (t-1))
    by omega, Int.mul_sub]
  omega

/-- At each positive depth r+1 exact recovery extends through position r+1
    inclusive. Thus the whole center slice is determined if N ≤ k+1 and k>0. -/
theorem prefix_exact {S : Type} {N k : Nat} {d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S}
    (data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq)
    (r : Nat) (t : Int) (w : Window k (r+1) t)
    (x : Nat) (u : S) (hx : x < N) (small : x ≤ r+1) : X x u t = Y x u t := by
  induction r generalizing t x u with
  | zero => exact (data t w).trace x u hx (.inl (by omega))
  | succ r prev =>
    have h := data t (by unfold Window at *; omega)
    by_cases e : x < 2 ∨ face u
    · exact h.trace x u hx e
    · have bulk : ¬ face u := fun b => e (.inr b)
      match x with
      | 0 => exact False.elim (e (.inl (by decide)))
      | 1 => exact False.elim (e (.inl (by decide)))
      | i+2 =>
        have w0 : Window k (r+1) t := by unfold Window at *; omega
        have wp : Window k (r+1) (t+1) := by unfold Window at *; omega
        have wm : Window k (r+1) (t-1) := by unfold Window at *; omega
        have move := advance h hx bulk (prev t w0 i u (by omega) (by omega))
          (fun v => prev t w0 (i+1) v (by omega) (by omega))
        rw [prev (t+1) wp (i+1) u (by omega) (by omega),
          prev (t-1) wm (i+1) u (by omega) (by omega),
          Int.sub_self, Int.sub_self, Int.add_zero, Int.mul_zero] at move
        omega

/-- At the next layer the discrepancy is exactly d^(r+1) times the two
    endpoint discrepancies at axial position 1. The right side vanishes
    except possibly when an endpoint time is outside the input window. -/
theorem first_free {S : Type} {N k : Nat} {d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S}
    (data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq)
    (r : Nat) (t : Int) (w : Window k (r+1) t)
    (u : S) (hx : r+2 < N) (bulk : ¬ face u) :
    X (r+2) u t - Y (r+2) u t = d^(r+1) *
      ((X 1 u (t+((r : Int)+1)) - Y 1 u (t+((r : Int)+1))) +
       (X 1 u (t-((r : Int)+1)) - Y 1 u (t-((r : Int)+1)))) := by
  induction r generalizing t with
  | zero =>
    rw [show d ^ (0+1) = d from Int.pow_one _]
    exact advance (data t w) hx bulk ((data t w).trace 0 u (by omega) (.inl (by decide)))
      (fun v => (data t w).trace 1 v (by omega) (.inl (by decide)))
  | succ r prev =>
    have here := data t (by unfold Window at *; omega)
    have move := advance here hx bulk
      (prefix_exact data (r+1) t w (r+1) u (by omega) (by omega))
      (fun v => prefix_exact data (r+1) t w (r+2) v (by omega) (by omega))
    have wp : Window k (r+1) (t+1) := by unfold Window at *; omega
    have wm : Window k (r+1) (t-1) := by unfold Window at *; omega
    have lo := (data ((t+1)-((r : Int)+1)) (by unfold Window at *; omega)).trace
      1 u (by omega) (.inl (by decide))
    have hi := (data ((t-1)+((r : Int)+1)) (by unfold Window at *; omega)).trace
      1 u (by omega) (.inl (by decide))
    rw [prev (t+1) wp (by omega), prev (t-1) wm (by omega), lo, hi, Int.sub_self, Int.sub_self,
      Int.add_zero, Int.zero_add, ← Int.mul_add, ← Int.mul_assoc, Int.mul_comm d,
      ← Int.pow_succ] at move
    rw [show t+1+((r : Int)+1) = t+((r.succ : Int)+1) by omega,
        show t-1-((r : Int)+1) = t-((r.succ : Int)+1) by omega] at move
    exact move

/-! ## A reference trajectory constructed from arbitrary input data

B stores the trace. D i u t is indexed like residual and records the value
at axial center i+1. The same B is used wherever trace faces overlap.
The reference extends both input arrays by zero outside the observation
window before solving forward in space. No division is needed.
-/

instance decideBoundary {m N : Nat} : DecidablePred (@boundary m N) := by
  intro u
  unfold boundary
  infer_instance

instance decideWindow (k r : Nat) (t : Int) : Decidable (Window k r t) := by
  unfold Window
  infer_instance

def trim {S : Type} (k : Nat) (B : Field S) : Field S :=
  fun i u t => if Window k 1 t then B i u t else 0

/-- Read B only on the prescribed faces and D only at interior centers. -/
def sweep {S : Type} (d : Int) (adj : S → List S) (face : S → Prop)
    [DecidablePred face] (B D : Field S) : Field S
  | 0, u, t => B 0 u t
  | 1, u, t => B 1 u t
  | i+2, u, t =>
    if face u then B (i+2) u t else
      d * (sweep d adj face B D (i+1) u (t+1) + sweep d adj face B D (i+1) u (t-1)) -
        sweep d adj face B D i u t -
        ((adj u).map fun v => sweep d adj face B D (i+1) v t).sum - D i u t

theorem sweep_spec {S : Type} (d : Int) (adj : S → List S) (face : S → Prop)
    [DecidablePred face] (B D : Field S) :
    (∀ i u t, i < 2 ∨ face u → sweep d adj face B D i u t = B i u t) ∧
    (∀ i u t, ¬ face u → residual d adj (sweep d adj face B D) i u t = D i u t) := by
  constructor
  · intro i u t e
    match i with
    | 0 => rw [sweep]
    | 1 => rw [sweep]
    | i+2 => rw [sweep, if_pos (e.resolve_left (by omega))]
  · intro i u t bulk
    let X := sweep d adj face B D
    have front : X (i+2) u t =
        d * (X (i+1) u (t+1) + X (i+1) u (t-1)) - X i u t -
          sideSum (adj u) X (i+1) t - D i u t := by
      unfold X
      rw [sweep, if_neg bulk]
      rfl
    change d * (X (i+1) u (t+1) + X (i+1) u (t-1)) -
      (X i u t + X (i+2) u t + sideSum (adj u) X (i+1) t) = D i u t
    omega

def reference {S : Type} (k : Nat) (d : Int) (adj : S → List S) (face : S → Prop)
    [DecidablePred face] (B D : Field S) : Field S :=
  sweep d adj face (trim k B) (trim k D)

structure Prescribed {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) (B D X : Field S) : Prop where
  trace : ∀ t, Window k 1 t → ∀ i u, i < N → (i < 2 ∨ face u) → X i u t = B i u t
  wave : ∀ t, Window k 1 t → ∀ i u, i+2 < N → ¬ face u → residual d adj X i u t = D i u t

theorem reference_spec {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) [DecidablePred face] (B D : Field S) :
    Prescribed N k d adj face B D (reference k d adj face B D) := by
  have s := sweep_spec d adj face (trim k B) (trim k D)
  constructor
  · intro t w i u _ h
    exact (s.1 i u t h).trans (if_pos w)
  · intro t w i u _ h
    exact (s.2 i u t h).trans (if_pos w)

private theorem prescribed_iff {S : Type} {N k : Nat} {d : Int}
    {adj : S → List S} {face : S → Prop} {B D Y : Field S}
    (h : Prescribed N k d adj face B D Y) (X : Field S) :
    Prescribed N k d adj face B D X ↔
      ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq := by
  constructor
  · intro g t w
    exact ⟨fun i u hi e => (g.trace t w i u hi e).trans (h.trace t w i u hi e).symm,
      fun i u hi e => (g.wave t w i u hi e).trans (h.wave t w i u hi e).symm⟩
  · intro g
    exact ⟨fun t w i u hi e => ((g t w).trace i u hi e).trans (h.trace t w i u hi e),
      fun t w i u hi e => ((g t w).wave i u hi e).trans (h.wave t w i u hi e)⟩

/-! ## A matching construction and a classification for the center-only condition

A pulse in layer 1 at unobserved time k changes the first unconstrained
layer at time zero by exactly d^k times the pulse amplitude. This construction
does not impose alphabet bounds at other times.
-/

def constant {S : Type} (b : Int) : Field S := fun _ _ _ => b

private def kick {S : Type} (k : Nat) (Y : Field S) (z : S → Int) : Field S :=
  fun i u t => if i = 1 ∧ t = (k : Int) then Y i u t + z u else Y i u t

/-- Perturb the reference at time k on layer 1 by an arbitrary transverse
    profile. Solve forward to preserve every specified residual. -/
private def pulse {S : Type} (d : Int) (adj : S → List S) (face : S → Prop)
    [DecidablePred face] (k : Nat) (Y : Field S) (z : S → Int) : Field S :=
  sweep d adj face (kick k Y z) (residual d adj Y)

private theorem pulse_data {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) [DecidablePred face] (Y : Field S) (z : S → Int)
    (t : Int) (w : Window k 1 t) :
    DataAt N d adj face (pulse d adj face k Y z) Y t Eq := by
  have s := sweep_spec d adj face (kick k Y z) (residual d adj Y)
  constructor
  · intro i u _ e
    have ne : t ≠ (k : Int) := by unfold Window at w; omega
    exact (s.1 i u t e).trans (if_neg (fun h => ne h.2))
  · exact fun i u _ bulk => s.2 i u t bulk

/-- Change the non-face part of layer j to a given profile at time zero,
    retaining all input data and all earlier layers on that slice. -/
structure Patch {S : Type} (N k j : Nat) (d : Int) (adj : S → List S) (face : S → Prop)
    (a : S → Int) (X Y : Field S) : Prop where
  first : ∀ u t, X 0 u t = Y 0 u t
  data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq
  before : ∀ i u, i < j → X i u 0 = Y i u 0
  target : ∀ u, ¬ face u → X j u 0 = a u

private theorem initial_patch {S : Type} {N k : Nat} {d : Int}
    (adj : S → List S) (face : S → Prop) (Y : Field S) (a : S → Int)
    (hn : k+2 < N) (div : ∀ u, d^(k+1) ∣ a u - Y (k+2) u 0) :
    ∃ X, Patch N (k+1) (k+2) d adj face a X Y := by
  classical
  have ex : ∀ u, ∃ z, a u - Y (k+2) u 0 = d^(k+1) * z := div
  let z : S → Int := fun u => Classical.choose (ex u)
  let X := pulse d adj face (k+1) Y z
  have h : ∀ t, Window (k+1) 1 t → DataAt N d adj face X Y t Eq :=
    pulse_data N (k+1) d adj face Y z
  have w : Window (k+1) (k+1) 0 := by unfold Window; omega
  refine ⟨X, ?_, h, ?_, ?_⟩
  · intro u t
    unfold X
    simp [pulse, sweep, kick]
  · intro i u hi
    exact prefix_exact h k 0 w i u (by omega) (by omega)
  · intro u bulk
    have hz : a u - Y (k+2) u 0 = d^(k+1) * z u := Classical.choose_spec (ex u)
    have move := first_free h k 0 w u hn bulk
    have plus : X 1 u (0+((k : Int)+1)) - Y 1 u (0+((k : Int)+1)) = z u := by
      unfold X
      rw [pulse, sweep, kick, if_pos ⟨rfl, by omega⟩]
      omega
    have minus : X 1 u (0-((k : Int)+1)) - Y 1 u (0-((k : Int)+1)) = 0 := by
      unfold X
      rw [pulse, sweep, kick, if_neg (by omega), Int.sub_self]
    rw [plus, minus, Int.add_zero, ← hz] at move
    omega

private def tail {S : Type} (Y : Field S) : Field S := fun i => Y (i+1)

private def prepend {S : Type} (Y X : Field S) : Field S
  | 0, u, t => Y 0 u t
  | i+1, u, t => X i u t

/-- Prepend one unaltered layer. The extra residual equation sees the old
    layer 0 at all required times and the old layer 1 at observed times. -/
private theorem prepend_patch {S : Type} {N k j : Nat} {d : Int} {a : S → Int}
    {adj : S → List S} {face : S → Prop} {X Y : Field S}
    (h : Patch N k j d adj face a X (tail Y)) :
    Patch (N+1) k (j+1) d adj face a (prepend Y X) Y := by
  constructor
  · intro u t
    rfl
  · intro t w
    have g := h.data t w
    constructor
    · intro i u hi e
      cases i with
      | zero => rfl
      | succ i =>
        exact g.trace i u (by omega) (e.imp_left (fun _ => by omega))
    · intro i u hi bulk
      cases i with
      | zero =>
        have h1 : X 1 u t = Y 2 u t := g.trace 1 u (by omega) (.inl (by decide))
        have hs : sideSum (adj u) (prepend Y X) 1 t = sideSum (adj u) Y 1 t := by
          unfold sideSum
          rw [show (fun v => prepend Y X 1 v t) = (fun v => Y 1 v t) from
            funext (fun v => h.first v t)]
        unfold residual
        rw [hs]
        simp [prepend, tail, h.first, h1]
      | succ i => exact g.wave i u (by omega) bulk
  · intro i u hi
    cases i with
    | zero => rfl
    | succ i => exact h.before i u (by omega)
  · exact h.target

/-- Independently prescribe the non-face values at any one axial position j
    beyond k, without changing earlier center values, traces or residuals. -/
theorem realize {S : Type} {N k j : Nat} {d : Int}
    (adj : S → List S) (face : S → Prop) (Y : Field S) (a : S → Int)
    (hk : 0 < k) (hj : k < j) (hn : j < N)
    (div : ∀ u, d^k ∣ a u - Y j u 0) : ∃ X, Patch N k j d adj face a X Y := by
  cases k with
  | zero => omega
  | succ k =>
    obtain ⟨n, e⟩ := Nat.exists_eq_add_of_le (show k+2 ≤ j by omega)
    subst j
    clear hj
    induction n generalizing N Y with
    | zero => exact initial_patch adj face Y a hn div
    | succ n ih =>
      cases N with
      | zero => omega
      | succ N =>
        obtain ⟨X,h⟩ := ih (N := N) (Y := tail Y) (by omega) div
        exact ⟨prepend Y X, prepend_patch h⟩

/-- At time zero, all sites with x ≤ k and all transverse faces are fixed. -/
theorem pinned {S : Type} {N k : Nat} {d : Int} {adj : S → List S}
    {face : S → Prop} {X Y : Field S} (hk : 0 < k)
    (data : ∀ t, Window k 1 t → DataAt N d adj face X Y t Eq)
    (x : Nat) (u : S) (hx : x < N) (fixed : x ≤ k ∨ face u) : X x u 0 = Y x u 0 := by
  rcases fixed with small | f
  · cases k with
    | zero => omega
    | succ k => exact prefix_exact data k 0 (by unfold Window; omega) x u hx small
  · exact (data 0 (by unfold Window; omega)).trace x u hx (.inr f)

/-- The independent site constraints relative to a reference trajectory Y. -/
def Fits {S : Type} (N k : Nat) (d : Int) (face : S → Prop)
    (Y : Field S) (T : Nat → S → Int) : Prop :=
  ∀ i u, i < N → ((i ≤ k ∨ face u) → T i u = Y i u 0) ∧ d^k ∣ T i u - Y i u 0

/-- Complete image of the data class on the center slice. There are no
    further compatibility conditions among the unpinned residues. This
    concerns a prescribed, already consistent data set specified by Y. -/
theorem middle_image {S : Type} {N k : Nat} {d : Int} (adj : S → List S)
    (face : S → Prop) (Y : Field S) (T : Nat → S → Int) (hk : 0 < k) :
    (∃ X, (∀ t, Window k 1 t → DataAt N d adj face X Y t Eq) ∧
      ∀ i u, i < N → X i u 0 = T i u) ↔ Fits N k d face Y T := by
  constructor
  · rintro ⟨X,data,target⟩ i u hi
    rw [← target i u hi]
    exact ⟨pinned hk data i u hi,
      propagate_exact (Int.dvd_refl d) data k 0 (by unfold Window; omega) i u hi⟩
  · intro fits
    -- At each stage all data are retained on the full cube. Only the number
    -- of center layers already adjusted changes.
    suffices build : ∀ n, n ≤ N → ∃ X,
        (∀ t, Window k 1 t → DataAt N d adj face X Y t Eq) ∧
        ∀ i u, i < n → X i u 0 = T i u from build N (Nat.le_refl N)
    intro n hN
    induction n with
    | zero =>
      exact ⟨Y, fun _ _ => ⟨fun _ _ _ _ => rfl, fun _ _ _ _ => rfl⟩,
        fun _ _ _ => by omega⟩
    | succ j ih =>
      obtain ⟨X,data,earlier⟩ := ih (by omega)
      have hj : j < N := by omega
      have fixed : ∀ u, (j ≤ k ∨ face u) → X j u 0 = T j u :=
        fun u f => (pinned hk data j u hj f).trans ((fits j u hj).1 f).symm
      by_cases small : j ≤ k
      · refine ⟨X, data, ?_⟩
        intro i u hi
        by_cases e : i = j
        · subst i
          exact fixed u (.inl small)
        · exact earlier i u (by omega)
      have div : ∀ u, d^k ∣ T j u - X j u 0 := by
        intro u
        have h := propagate_exact (Int.dvd_refl d) data k 0 (by unfold Window; omega) j u hj
        rw [show T j u - X j u 0 = (T j u - Y j u 0) - (X j u 0 - Y j u 0) by omega]
        exact Int.dvd_sub (fits j u hj).2 h
      obtain ⟨Z,patch⟩ := realize adj face X (T j) hk (by omega) hj div
      refine ⟨Z, ?_, ?_⟩
      · intro t w
        exact ⟨fun i u hi e => ((patch.data t w).trace i u hi e).trans ((data t w).trace i u hi e),
          fun i u hi e => ((patch.data t w).wave i u hi e).trans ((data t w).wave i u hi e)⟩
      · intro i u hi
        by_cases prev : i < j
        · exact (patch.before i u prev).trans (earlier i u prev)
        have e : i = j := by omega
        subst i
        by_cases f : face u
        · exact (pinned hk patch.data j u hj (.inr f)).trans (fixed u (.inr f))
        · exact patch.target u f

/-- Concrete image theorem for the cube in dimension m+1. -/
theorem cube_image {m N k : Nat} (Y : Field (Site m N))
    (T : Nat → Site m N → Int) (hk : 0 < k) :
    (∃ X, (∀ t, Window k 1 t → DataAt N ((m : Int)+1) cubeAdj boundary X Y t Eq) ∧
      ∀ i u, i < N → X i u 0 = T i u) ↔
      Fits N k ((m : Int)+1) boundary Y T :=
  middle_image cubeAdj boundary Y T hk

/-- Explicit version for input arrays without a prior trajectory. For
    X i u 0 the test compares T only to the computed reference slice. -/
theorem prescribed_image {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) [DecidablePred face] (B D : Field S) (T : Nat → S → Int)
    (hk : 0 < k) :
    (∃ X, Prescribed N k d adj face B D X ∧ ∀ i u, i < N → X i u 0 = T i u) ↔
      Fits N k d face (reference k d adj face B D) T := by
  rw [← middle_image adj face (reference k d adj face B D) T hk]
  exact exists_congr (fun X => and_congr
    (prescribed_iff (reference_spec N k d adj face B D) X) Iff.rfl)

/-- The complete image from cube data. B is read on trace sites and D
    at interior residual centers. Arbitrary values elsewhere are immaterial. -/
theorem cube_prescribed_image {m N k : Nat} (B D : Field (Site m N))
    (T : Nat → Site m N → Int) (hk : 0 < k) :
    (∃ X, Prescribed N k ((m : Int)+1) cubeAdj boundary B D X ∧
      ∀ i u, i < N → X i u 0 = T i u) ↔
      Fits N k ((m : Int)+1) boundary (reference k ((m : Int)+1) cubeAdj boundary B D) T :=
  prescribed_image N k ((m : Int)+1) cubeAdj boundary B D T hk

/-- Arbitrary site alphabets can be tested independently. -/
theorem feasible_iff {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) [DecidablePred face] (B D : Field S) (A : Nat → S → Int → Prop)
    (hk : 0 < k) :
    (∃ X, Prescribed N k d adj face B D X ∧ ∀ i u, i < N → A i u (X i u 0)) ↔
      ∀ i u, i < N → ∃ a, A i u a ∧
        ((i ≤ k ∨ face u) → a = reference k d adj face B D i u 0) ∧
        d^k ∣ a - reference k d adj face B D i u 0 := by
  let Y := reference k d adj face B D
  constructor
  · rintro ⟨X,data,out⟩ i u hi
    have fits : Fits N k d face Y (fun j v => X j v 0) :=
      (prescribed_image N k d adj face B D _ hk).mp ⟨X,data,fun _ _ _ => rfl⟩
    exact ⟨X i u 0, out i u hi, fits i u hi⟩
  · intro poss
    let T := fun i u => if h : i < N then Classical.choose (poss i u h) else 0
    have ht : ∀ i u, i < N → A i u (T i u) ∧
        ((i ≤ k ∨ face u) → T i u = Y i u 0) ∧ d^k ∣ T i u - Y i u 0 := by
      intro i u h
      unfold T
      rw [dif_pos h]
      exact Classical.choose_spec (poss i u h)
    obtain ⟨X,h,eq⟩ := (prescribed_image N k d adj face B D T hk).mpr
      (fun i u hi => (ht i u hi).2)
    exact ⟨X,h,fun i u hi => (eq i u hi).symm ▸ (ht i u hi).1⟩

/-- Criterion for one particular data set. Allow the alphabet to vary by
    site. Each free site needs only its own reference residue to be unique. -/
theorem unique_given_iff {S : Type} {N k : Nat} {d : Int} (adj : S → List S)
    (face : S → Prop) (Y : Field S) (A : Nat → S → Int → Prop) (hk : 0 < k)
    (out : ∀ i u, i < N → A i u (Y i u 0)) :
    (∀ X, (∀ t, Window k 1 t → DataAt N d adj face X Y t Eq) →
      (∀ i u, i < N → A i u (X i u 0)) → ∀ i u, i < N → X i u 0 = Y i u 0) ↔
    (∀ i u, k < i → i < N → ¬ face u →
      ∀ a, A i u a → d^k ∣ a - Y i u 0 → a = Y i u 0) := by
  constructor
  · intro det i u hi hn bulk a ha div
    classical
    let T := fun j v => if j = i ∧ v = u then a else Y j v 0
    have fits : Fits N k d face Y T := by
      intro j v _
      by_cases e : j = i ∧ v = u
      · obtain ⟨rfl,rfl⟩ := e
        simp only [T, if_true, and_self]
        exact ⟨fun p => False.elim (p.elim (fun _ => by omega) bulk), div⟩
      · rw [show T j v = Y j v 0 from if_neg e, Int.sub_self]
        exact ⟨fun _ => rfl, Int.dvd_zero _⟩
    obtain ⟨X,data,target⟩ := (middle_image adj face Y T hk).mpr fits
    have allowed : ∀ j v, j < N → A j v (X j v 0) := by
      intro j v hj
      rw [target j v hj]
      unfold T
      split
      · next e => obtain ⟨rfl,rfl⟩ := e; exact ha
      · exact out j v hj
    have z := det X data allowed i u hn
    rw [target i u hn] at z
    simpa [T] using z
  · intro single X data allowed i u hi
    by_cases fixed : i ≤ k ∨ face u
    · exact pinned hk data i u hi fixed
    · exact single i u (by omega) hi (fun f => fixed (.inr f)) _ (allowed i u hi)
        (propagate_exact (Int.dvd_refl d) data k 0 (by unfold Window; omega) i u hi)

/-- Universal uniqueness given only matching traces, matching residuals and
    membership in A on the center slice. -/
def Determines {S : Type} (N k : Nat) (d : Int) (adj : S → List S)
    (face : S → Prop) (A : Int → Prop) : Prop :=
  ∀ X Y : Field S,
    (∀ t, Window k 1 t → DataAt N d adj face X Y t Eq) →
    (∀ i u, i < N → A (X i u 0) ∧ A (Y i u 0)) →
    ∀ i u, i < N → X i u 0 = Y i u 0

/-- To prove necessity we need only the cases with one field constant. -/
private theorem constant_tests {S : Type} {N k : Nat} {d : Int} {adj : S → List S}
    {face : S → Prop} {A : Int → Prop} (hk : 0 < k)
    (test : ∀ (X : Field S) (b : Int),
      (∀ t, Window k 1 t → DataAt N d adj face X (constant b) t Eq) →
      (∀ i u, i < N → A (X i u 0) ∧ A (constant b i u 0)) →
      ∀ i u, i < N → X i u 0 = constant b i u 0) :
    N ≤ k+1 ∨ (∀ u, face u) ∨ Separates (d^k) A := by
  have w : Window k 1 0 := by unfold Window; omega
  by_cases small : N ≤ k+1
  · exact .inl small
  by_cases sides : ∀ u, face u
  · exact .inr (.inl sides)
  obtain ⟨v, bulk⟩ := Classical.not_forall.mp sides
  right
  right
  intro a b ha hb e
  have div : d^k ∣ a - b :=
    Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp e)
  obtain ⟨X,h⟩ := realize (d := d) (N := N) (j := N-1) adj face (constant b) (fun _ => a)
    hk (by omega) (by omega) (fun _ => div)
  have out : ∀ i u, i < N → A (X i u 0) ∧ A (constant b i u 0) := by
    intro i u hi
    refine ⟨?_, hb⟩
    by_cases short : i < N-1
    · rw [h.before i u short]
      exact hb
    by_cases f : face u
    · rw [(h.data 0 w).trace i u hi (.inr f)]
      exact hb
    · rw [show i = N-1 by omega, h.target u f]
      exact ha
  have z := test X b h.data out (N-1) v (by omega)
  rw [h.target v bulk] at z
  exact z

/-- Exact classification, allowing the degenerate case of no bulk sites. -/
theorem determines_iff {S : Type} {N k : Nat} {d : Int} {adj : S → List S}
    {face : S → Prop} {A : Int → Prop} (hk : 0 < k) :
    Determines N k d adj face A ↔
      N ≤ k+1 ∨ (∀ u, face u) ∨ Separates (d^k) A := by
  have w : Window k 1 0 := by unfold Window; omega
  constructor
  · exact fun det => constant_tests hk (fun X b => det X (constant b))
  · intro e X Y data out x u hx
    rcases e with small | sides | inj
    · cases k with
      | zero => omega
      | succ k => exact prefix_exact data k 0 (by unfold Window; omega) x u hx (by omega)
    · exact (data 0 w).trace x u hx (.inr (sides u))
    · exact middle (Int.dvd_refl d) data inj out x u hx

/-- For an actual cube the bound N ≤ k+1 or separation modulo d^k is both
    necessary and sufficient for this universal center-only property. -/
theorem cube_iff {m N k : Nat} {A : Int → Prop} (hk : 0 < k) :
    Determines (S := Site m N) N k ((m : Int)+1) cubeAdj boundary A ↔
      N ≤ k+1 ∨ Separates (((m : Int)+1)^k) A := by
  rw [determines_iff hk]
  constructor
  · rintro (small | sides | inj)
    · exact .inl small
    · left
      by_cases e : N ≤ k+1
      · exact e
      let u : Site m N := fun _ => ⟨1, by omega⟩
      obtain ⟨j,e⟩ := sides u
      change 1 = (0 : Nat) ∨ 1 + 1 = N at e
      omega
    · exact .inr inj
  · exact fun e => e.imp_right Or.inr

/-! ## The same threshold holds even if both interior residuals are zero. -/

private theorem sum_constant {S : Type} (l : List S) (b : Int) (i : Nat) (t : Int) :
    sideSum l (constant b) i t = (l.length : Int) * b := by
  induction l with
  | nil => simp [sideSum]
  | cons v l ih =>
    simp only [sideSum, List.map_cons, List.sum_cons, List.length_cons,
      show ((l.length + 1 : Nat) : Int) = (l.length : Int) + 1 by omega,
      Int.add_mul, Int.one_mul]
    change b + sideSum l (constant b) i t = _
    rw [ih, Int.add_comm]

theorem constant_zero {m N : Nat} (b : Int) (i : Nat) (u : Site m N) (t : Int) :
    residual ((m : Int)+1) cubeAdj (constant b) i u t = 0 := by
  unfold residual
  rw [sum_constant]
  simp only [constant, cubeAdj, List.length_append, List.length_ofFn,
    show ((m+m : Nat) : Int) = (m : Int) + (m : Int) by omega,
    Int.add_mul, Int.one_mul, Int.mul_add]
  omega

def FreeWave {m N : Nat} (k : Nat) (X : Field (Site m N)) : Prop :=
  ∀ t, Window k 1 t → ∀ i u, i+2 < N → ¬ boundary u →
    residual ((m : Int)+1) cubeAdj X i u t = 0

def FreeDetermines (m N k : Nat) (A : Int → Prop) : Prop :=
  ∀ X Y : Field (Site m N), FreeWave k X → FreeWave k Y →
    (∀ t, Window k 1 t → ∀ i u, i < N → (i < 2 ∨ boundary u) → X i u t = Y i u t) →
    (∀ i u, i < N → A (X i u 0) ∧ A (Y i u 0)) →
    ∀ i u, i < N → X i u 0 = Y i u 0

/-- In particular the sharpness construction does not need nonzero forcing. -/
theorem cube_free_iff {m N k : Nat} {A : Int → Prop} (hk : 0 < k) :
    FreeDetermines m N k A ↔ N ≤ k+1 ∨ Separates (((m : Int)+1)^k) A := by
  constructor
  · intro h
    apply (cube_iff hk).mp
    apply (determines_iff hk).mpr
    apply constant_tests hk
    intro X b data
    have hx : FreeWave k X := by
      intro t wt i u hi bulk
      rw [(data t wt).wave i u hi bulk]
      exact constant_zero b i u t
    exact h X (constant b) hx (fun t _ i u _ _ => constant_zero b i u t)
      (fun t wt => (data t wt).trace)
  · intro e X Y hx hy trace
    apply (cube_iff hk).mpr e X Y
    intro t w
    refine ⟨trace t w, ?_⟩
    intro i u hi bulk
    exact (hx t w i u hi bulk).trans (hy t w i u hi bulk).symm

/-- The integer interval has sharp width threshold q. -/
theorem interval_iff {q lo hi : Int} (hq : 0 < q) :
    Separates q (fun z => lo ≤ z ∧ z ≤ hi) ↔ hi - lo < q := by
  constructor
  · intro inj
    by_cases h : hi - lo < q
    · exact h
    have div : q ∣ lo+q-lo := by
      rw [show lo+q-lo = q by omega]
      exact Int.dvd_refl q
    have eq := inj (lo+q) lo (by constructor <;> omega) (by constructor <;> omega)
      (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd div))
    omega
  · exact interval_separates

theorem cube_interval_iff {m N k : Nat} {lo hi : Int} (hk : 0 < k) :
    Determines (S := Site m N) N k ((m : Int)+1) cubeAdj boundary
        (fun z => lo ≤ z ∧ z ≤ hi) ↔
      N ≤ k+1 ∨ hi - lo < ((m : Int)+1)^k := by
  rw [cube_iff hk, interval_iff (Int.pow_pos (by omega))]

/-! ### Directed controls

In d=2,k=2 a width of 3 works on a 4×4 cube. Width 4 fails there, even
with zero residual, while on a 3×3 cube the alphabet restriction drops out.
-/

theorem width_three_control : FreeDetermines 1 4 2 (fun z => 0 ≤ z ∧ z ≤ 3) := by
  apply (cube_free_iff (by decide)).mpr
  exact Or.inr (interval_separates (by decide))

theorem width_four_control : ¬ FreeDetermines 1 4 2 (fun z => 0 ≤ z ∧ z ≤ 4) := by
  rw [cube_free_iff (by decide), interval_iff (by decide)]
  decide

theorem short_cube_control : FreeDetermines 1 3 2 (fun _ => True) :=
  (cube_free_iff (by decide)).mpr (.inl (by decide))

/-- In dimension four the sufficient divisor p=2 is strictly weaker
    than using d=4 for the same interval and time depth. -/
theorem proper_divisor_control :
    (¬ Separates ((2 : Int)^2) (fun z => 0 ≤ z ∧ z ≤ 4)) ∧
    FreeDetermines 3 4 2 (fun z => 0 ≤ z ∧ z ≤ 4) := by
  constructor
  · rw [interval_iff (by decide)]
    decide
  · exact (cube_free_iff (by decide)).mpr (.inr (interval_separates (by decide)))

/-- A hand-specified 3×3 example for k=1, independent of the construction
    used to prove the classification. -/
def impulse : Field (Site 1 3) := fun i u t =>
  if i = 1 ∧ t = 1 then 1 else
    if i = 2 ∧ t = 0 ∧ (u 0).val = 1 then 2 else 0

theorem impulse_control :
    (∀ t, Window 1 1 t → DataAt 3 2 cubeAdj boundary impulse (constant 0) t Eq) ∧
    (∀ i u, i < 3 → impulse i u 0 = 0 ∨ impulse i u 0 = 2) ∧
    impulse 2 (fun _ => 1) 0 = 2 := by
  refine ⟨?_, ?_, by decide⟩
  · intro t w
    have zero : t = 0 := by unfold Window at w; omega
    subst t
    constructor
    · intro i u _ h
      rcases h with early | face
      · have ne : i ≠ 2 := by omega
        simp [impulse, constant, ne]
      · obtain ⟨j,edge⟩ := face
        have eq : j = 0 := by omega
        subst j
        have ne : (u 0).val ≠ 1 := by omega
        simp [impulse, constant, ne]
    · intro i u hi bulk
      have eq : i = 0 := by omega
      subst i
      have left : (u 0).val ≠ 0 := fun e => bulk ⟨0, .inl e⟩
      have right : (u 0).val + 1 ≠ 3 := fun e => bulk ⟨0, .inr e⟩
      have hm : (u 0).val = 1 := by omega
      have hs : sideSum (cubeAdj u) impulse 1 0 = sideSum (cubeAdj u) (constant 0) 1 0 := by
        unfold sideSum
        rw [show (fun v => impulse 1 v 0) = (fun v => constant 0 1 v 0)
          from funext (fun v => by simp [impulse, constant])]
      unfold residual
      rw [hs]
      simp [impulse, constant, hm]
      omega
  · intro i u _
    simp [impulse]
    omega

/-- Direct reduction checks the sign of the residual in the sweep. -/
theorem forcing_control :
    reference 1 2 cubeAdj boundary (constant 0) (constant 7) 2
      (fun _ : Fin 1 => (1 : Fin 3)) 0 = -7 := by
  decide

end WaveRigidity

#print axioms WaveRigidity.propagate
#print axioms WaveRigidity.propagate_exact
#print axioms WaveRigidity.middle
#print axioms WaveRigidity.interval_separates
#print axioms WaveRigidity.shifts_off_boundary
#print axioms WaveRigidity.cube_degree
#print axioms WaveRigidity.cube_middle
#print axioms WaveRigidity.cube_middle_interval
#print axioms WaveRigidity.prefix_exact
#print axioms WaveRigidity.first_free
#print axioms WaveRigidity.sweep_spec
#print axioms WaveRigidity.reference_spec
#print axioms WaveRigidity.realize
#print axioms WaveRigidity.pinned
#print axioms WaveRigidity.middle_image
#print axioms WaveRigidity.cube_image
#print axioms WaveRigidity.prescribed_image
#print axioms WaveRigidity.cube_prescribed_image
#print axioms WaveRigidity.feasible_iff
#print axioms WaveRigidity.unique_given_iff
#print axioms WaveRigidity.determines_iff
#print axioms WaveRigidity.cube_iff
#print axioms WaveRigidity.constant_zero
#print axioms WaveRigidity.cube_free_iff
#print axioms WaveRigidity.interval_iff
#print axioms WaveRigidity.cube_interval_iff
#print axioms WaveRigidity.width_three_control
#print axioms WaveRigidity.width_four_control
#print axioms WaveRigidity.short_cube_control
#print axioms WaveRigidity.proper_divisor_control
#print axioms WaveRigidity.impulse_control
#print axioms WaveRigidity.forcing_control
