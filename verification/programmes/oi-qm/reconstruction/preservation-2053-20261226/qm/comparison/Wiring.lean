import Averages
open Lean.Grind Std Lean.Grind.OrderedRing Forecast
namespace Wiring
variable {I Y R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Alice's conditional tree for a fixed prefix on the other wing.
-- True labels the calls on resources which Bob has not used.
inductive Tree (I R : Type) [Field R] [LE R]
| leaf (value : R)
| ask (p : FiniteAvg I R) (fresh : Bool) (t : I → Tree I R)

abbrev T (I R : Type) [Field R] [LE R] := Tree I R

def mean : T I R → R
  | .leaf x => x
  | .ask p _ t => p.E (fun i => mean (t i))

def budget : T I R → R
  | .leaf _ => 0
  | .ask p b t => p.E (fun i => budget (t i)) +
      if b then spread p.toAvg (fun i => mean (t i)) else 0

def square : T I R → R
  | .leaf x => x*x
  | .ask p _ t => p.E (fun i => square (t i))

def fresh : T I R → Prop
  | .leaf _ => True
  | .ask _ b t => b = true ∧ ∀ i, fresh (t i)

theorem positive (t : T I R) : 0 ≤ budget t := by
  induction t with
  | leaf _ => rw [budget]; grind
  | ask p b t ih =>
    have v := p.mono (fun _ => 0) _ ih
    rw [p.cst] at v
    have z := convex p.toAvg (fun i => mean (t i))
    rw [budget]
    split <;> grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem start (t : T I R) (h : fresh t) : budget t = square t - mean t * mean t := by
  induction t with
  | leaf _ => rw [budget,square,mean]; grind
  | ask p b t ih =>
    rw [fresh] at h
    rw [budget,square,mean,h.1,if_pos rfl]
    have e : (fun i => budget (t i)) = (fun i => square (t i)-mean (t i)*mean (t i)) :=
      funext fun i => ih i (h.2 i)
    rw [e,p.sub]
    unfold spread
    grind

-- At the affected nodes, p' is the posterior after the new remote answer.
-- The conditional expectation bound is on just this one box.
structure Single (q : Avg Y R) (r : R) (p : FiniteAvg I R) (p' : Y → FiniteAvg I R) : Prop where
  mix : ∀ f, q.E (fun y => (p' y).E f) = p.E f
  contract : ∀ f, spread q (fun y => (p' y).E f) ≤ r * spread p.toAvg f

-- Each path has the affected node exactly once. Its depth and distribution
-- may vary across branches. The posterior laws inside each remaining subtree
-- are unchanged once this node's local answer has been specified.
inductive Update (q : Avg Y R) (r : R) : T I R → (Y → T I R) → Prop
| hit {p : FiniteAvg I R} {p' : Y → FiniteAvg I R} {t : I → T I R}
    (h : Single q r p p') :
    Update q r (.ask p true t) (fun y => .ask (p' y) false t)
| pass {p : FiniteAvg I R} {b : Bool} {t : I → T I R} {w : I → Y → T I R}
    (h : ∀ i, Update q r (t i) (w i)) :
    Update q r (.ask p b t) (fun y => .ask p b (fun i => w i y))

variable {q : Avg Y R} {r : R} {t : T I R} {w : Y → T I R}

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem preserve (step : Update q r t w) :
    q.E (fun y => mean (w y)) = mean t := by
  induction step with
  | hit h => simp only [mean,h.mix]
  | @pass p b t w _ ih =>
    simp only [mean]
    rw [exchange]
    exact congrArg p.E (funext ih)

theorem cost (step : Update q r t w) (b : r ≤ 1) :
    spread q (fun y => mean (w y)) ≤ r*(budget t-q.E (fun y => budget (w y))) := by
  induction step with
  | @hit p p' t h =>
    simp only [mean,budget,↓reduceIte,Bool.false_eq_true,Semiring.add_zero,h.mix]
    have z := h.contract (fun i => mean (t i))
    grind
  | @pass p f t w up ih =>
    let m := fun i y => mean (w i y)
    let k := fun i y => budget (w i y)
    let v := fun i => mean (t i)
    let d := spread q (fun y => p.E (fun i => m i y))
    let e := p.E (fun i => spread q (m i))
    let z := p.E (fun i => budget (t i)) - q.E (fun y => p.E (fun i => k i y))
    have n : d ≤ e := sandwich p q m
    have g : e ≤ r*z := by
      have l := p.mono _ _ ih
      rw [p.mul,p.sub] at l
      unfold z
      rw [exchange]
      exact l
    have pre : ∀ i, q.E (m i) = v i := fun i => preserve (up i)
    have center : q.E (fun y => p.E (fun i => m i y)) = p.E v := by
      rw [exchange]
      exact congrArg p.E (funext pre)
    have law :
        q.E (fun y => spread p.toAvg (fun i => m i y)) =
        spread p.toAvg v + e - d := by
      unfold e d spread
      rw [center,q.sub,exchange,p.sub]
      have eq : (fun i => q.E (m i)*q.E (m i)) = (fun i => v i*v i) := by
        funext i
        rw [pre]
      rw [eq]
      grind
    cases f with
    | false =>
      simp only [budget,mean,Bool.false_eq_true,↓reduceIte,Semiring.add_zero]
      exact le_trans n g
    | true =>
      simp only [budget,mean,↓reduceIte]
      rw [q.add]
      change d ≤ r*(p.E (fun i => budget (t i)) + spread p.toAvg v -
        (q.E (fun y => p.E (fun i => k i y)) + q.E (fun y => spread p.toAvg (fun i => m i y))))
      rw [law]
      have j := mul_le_mul_of_nonneg_right b (show 0 ≤ e-d by grind)
      unfold z at g
      grind

-- Bob's full adaptive finite decision tree. The final index is the second
-- moment of the conditional forecast over his leaves.
inductive Run (Y : Type) (r : R) : T I R → R → Prop
| stop (t : T I R) : Run Y r t (mean t * mean t)
| query {q : Avg Y R} {t : T I R} {w : Y → T I R} {s : Y → R}
    (h : Update q r t w) (next : ∀ y, Run Y r (w y) (s y)) : Run Y r t (q.E s)

theorem telescope {s : R} (run : Run Y r t s) (a : 0 ≤ r) (b : r ≤ 1) :
    s - mean t * mean t ≤ r * budget t := by
  induction run with
  | stop t =>
    have z := mul_nonneg a (positive t)
    grind
  | @query q t w s h _ ih =>
    have p := cost h b
    unfold spread at p
    rw [preserve h] at p
    have k := q.mono _ _ ih
    rw [q.sub,q.mul] at k
    grind

theorem contraction {s : R} (h : fresh t) (run : Run Y r t s) (a : 0 ≤ r) (b : r ≤ 1) :
    s - mean t * mean t ≤ r * (square t - mean t * mean t) := by
  rw [← start t h]
  exact telescope run a b

end Wiring
