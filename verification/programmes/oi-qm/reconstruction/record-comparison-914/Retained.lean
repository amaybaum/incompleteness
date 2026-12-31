import Competition

/-!
# Matched reads after selection and a squared-weight control

A marker may contain a timestamp in addition to the winning sign.
The supplied balanced pulses must be held and phase aligned with the
same timing apparatus installed throughout the comparison.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section
variable {K R : Type} [Field K]

def orient (d : K) (side : Bool) := if side then d else -d

def squared (w : K) := w*w/(w*w+(1-w)*(1-w))

variable [LE K] [LT K]

def readout (p d : K) (winner : R → Bool) (w : R → K) : Direct R K :=
  ⟨fun r => w r * fraction p (orient d (winner r)),
   fun r => w r * (1 - fraction p (orient d (winner r)))⟩

structure Held (d x y : K) where
  pair : Bool → Modes K
  unit : ∀ b, (pair b).power = 1
  retained : ∀ b, (pair b).first = fraction (1/2) (orient d b)
  realPart : ∀ b, (pair b).cosine = x
  imagPart : ∀ b, (pair b).sine = y

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem balanced (d : K) (side : Bool) :
    share (1/2) (orient d side) = 1/2 ∧
    fraction (1/2) (orient d side) = arm (orient d side) := by
  have s : share (1/2) (orient d side) = 1/2 := by unfold share arm; grind
  refine ⟨s,?_⟩
  rw [fraction,s,if_pos (show 0 < (1/2:K) by grind)]
  have h := numerator ((1/2)*arm (orient d side)) (b := 1/2) (by grind)
  grind

omit [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem readout_mass (p d : K) (winner : R → Bool) (w : R → K) :
    (readout p d winner w).mass = w := by
  funext r
  simp only [Direct.mass,readout]
  grind

theorem readout_normal {A : Alphabet R} {p d : K} {w : R → K}
    (p0 : 0 ≤ p) (p1 : p ≤ 1) (d0 : 0 ≤ d) (d1 : d ≤ 1)
    (winner : R → Bool) (nw : ∀ r, 0 ≤ w r) (full : tally A.labels w = 1) :
    (readout p d winner w).Normal A := by
  have bound (r : R) : 0 ≤ fraction p (orient d (winner r)) ∧
      fraction p (orient d (winner r)) ≤ 1 := by
    have t := ratio p0 p1 (d := orient d (winner r)) (by grind [orient]) (by grind [orient])
    exact ⟨t.2.1,t.2.2.1⟩
  constructor
  · exact fun r => nonnegMul (nw r) (bound r).1
  · intro r
    exact nonnegMul (nw r) (show 0 ≤ 1-fraction p (orient d (winner r)) by
      have := (bound r).2
      grind)
  · rw [readout_mass]
    exact full

theorem balanced_direct (d : K) (winner : R → Bool) (w : R → K) (r : R) :
    (readout (1/2) d winner w).plus r - (readout (1/2) d winner w).minus r =
    (readout (1/2) d winner w).mass r * orient d (winner r) := by
  rw [readout_mass]
  simp only [readout,(balanced d (winner r)).2,arm]
  grind

theorem Held.axial {d x y : K} (h : Held d x y) (b : Bool) :
    (h.pair b).imbalance = orient d b := by
  have u := h.unit b
  have f := h.retained b
  rw [(balanced d b).2] at f
  unfold Modes.power at u
  unfold Modes.imbalance
  unfold arm at f
  grind

theorem Held.circle {d x y : K} (h : Held d x y) :
    d*d+x*x+y*y=1 := by
  have e := (h.pair true).sphere (h.unit true)
  rw [h.axial,h.realPart,h.imagPart] at e
  exact e

theorem Held.visibility {d x y : K} (h : Held d x y)
    {A : Alphabet R} {winner : R → Bool} {w : R → K}
    (ok : (readout (1/2) d winner w).Normal A) :
    Direct.visSq ok (fun _ => x) (fun _ => y) = 1-d*d := by
  let m := Direct.average ok
  have const (a : K) : m.L (fun _ => a) = a := by
    have t := m.scale a (m.const 1)
    have n : m.L (fun _ => 1) = 1 := Direct.normal_average ok
    simp only [Semiring.mul_one,n] at t
    exact t
  change m.L (fun _ => x) * m.L (fun _ => x) + m.L (fun _ => y) * m.L (fun _ => y) = _
  rw [const,const]
  have := h.circle
  grind

theorem squared_normal (w : K) :
    0 < w*w+(1-w)*(1-w) ∧ 0 ≤ squared w ∧ squared w ≤ 1 ∧
      (w*w+(1-w)*(1-w))*squared w = w*w := by
  have a := squareNonneg w
  have b := squareNonneg (1-w)
  have p : 0 < w*w+(1-w)*(1-w) := by have := squareNonneg (2*w-1); grind
  have e : (w*w+(1-w)*(1-w))*squared w = w*w := numerator _ p
  have := cancelNonneg (x := squared w) p (by rw [e]; exact a)
  have := cancelNonneg (x := 1-squared w) p (by
    have s : (w*w+(1-w)*(1-w))*(1-squared w) = (1-w)*(1-w) := by grind
    rw [s]
    exact b)
  grind

theorem bias : share (3/4:K) (1/2)=5/8 ∧ squared (share (3/4:K) (1/2))=25/34 ∧
    fraction (3/4:K) (1/2)=9/10 ∧ fraction (3/4:K) (-(1/2))=1/2 ∧
    mean (3/4:K) (1/2) (squared (share (3/4) (1/2))) - 3/4 = 3/68 := by
  simp only [mean,fraction,squared,share,arm,Field.div_eq_mul_inv]
  grind

def signs : Alphabet Bool where
  labels := [true,false]
  unique := by simp
  exhaustive := by intro r; cases r <;> simp

def biased (p : K) : Direct Bool K :=
  let h := squared (share p (1/2))
  readout p (1/2) id (fun r => if r then h else 1-h)

theorem biased_normal {p : K} (p0 : 0 ≤ p) (p1 : p ≤ 1) : (biased p).Normal signs := by
  have ns := squared_normal (share p (1/2))
  apply readout_normal p0 p1 (by grind) (by grind)
  · intro r
    grind
  · simp only [tally,signs, Bool.false_eq_true,↓reduceIte]
    grind

def four (a b c d : K) : Direct Bool K :=
  ⟨fun r => if r then a else c, fun r => if r then b else d⟩

theorem biased_laws :
    biased (1:K) = four (9/10) 0 (1/10) 0 ∧
    biased (0:K) = four 0 (1/10) 0 (9/10) ∧
    biased (1/2:K) = four (3/8) (1/8) (1/8) (3/8) := by
  refine ⟨?_,?_,?_⟩ <;> simp only [biased,four,readout] <;> congr 1 <;>
    funext r <;> cases r <;>
    simp only [id_eq,orient,squared,fraction,share,arm,Bool.false_eq_true,↓reduceIte] <;> grind

theorem biased_control :
    separation signs (biased (1:K)) (biased 0) = 4/5 ∧
    (biased (1/2:K)).advantage signs = 1/2 ∧
    error signs (biased (1:K)) (biased 0) = 0 ∧
    jointTV signs (biased (1/2:K)) (pooled (biased 1) (biased 0)) = 3/20 := by
  obtain ⟨a,b,c⟩ := biased_laws (K := K)
  rw [a,b,c]
  simp only [separation,variation,tally,signs,four,Direct.mass,Direct.advantage,error,
    jointTV,pooled,Bool.false_eq_true,↓reduceIte]
  refine ⟨?_,?_,?_,?_⟩ <;> grind [magnitude]

theorem biased_visibility {x y : K} (aligned : Held (1/2) x y)
    (ok : (biased (1/2:K)).Normal signs) :
    Direct.visSq ok (fun _ => x) (fun _ => y) = 3/4 := by
  unfold biased at ok ⊢
  exact (aligned.visibility ok).trans (by grind)
end
end Records.Race

#print axioms Records.Race.readout_normal
#print axioms Records.Race.balanced_direct
#print axioms Records.Race.Held.axial
#print axioms Records.Race.Held.circle
#print axioms Records.Race.Held.visibility
#print axioms Records.Race.squared_normal
#print axioms Records.Race.bias
#print axioms Records.Race.biased_normal
#print axioms Records.Race.biased_laws
#print axioms Records.Race.biased_control
#print axioms Records.Race.biased_visibility
