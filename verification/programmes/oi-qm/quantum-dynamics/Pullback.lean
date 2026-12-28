import Joint

/-! Complex rows, two-by-two Kraus matrices and their effective effects.
The axes used for the Bloch coordinates in this file are Z, X, Y.
A final effect is given by a finite list of complex rows, summed as r* r.
All matrix normalization conditions are on arbitrary complex kets. -/

namespace Sequential
open Std Lean.Grind

structure Row (K : Type) where
  a : K
  b : K
  c : K
  d : K

structure Matrix2 (K : Type) where
  u : Row K
  v : Row K

variable {K : Type} [CommRing K]

def norm2 (r : Row K) := r.a*r.a+r.b*r.b+r.c*r.c+r.d*r.d
def realP (r w : Row K) := r.a*w.a-r.b*w.b+r.c*w.c-r.d*w.d
def imagP (r w : Row K) := r.a*w.b+r.b*w.a+r.c*w.d+r.d*w.c
def mod2 (r w : Row K) := realP r w * realP r w + imagP r w * imagP r w

def act (m : Matrix2 K) (w : Row K) : Row K :=
  ⟨realP m.u w, imagP m.u w, realP m.v w, imagP m.v w⟩

def back (m : Matrix2 K) (r : Row K) : Row K :=
  ⟨r.a*m.u.a-r.b*m.u.b+r.c*m.v.a-r.d*m.v.b,
   r.a*m.u.b+r.b*m.u.a+r.c*m.v.b+r.d*m.v.a,
   r.a*m.u.c-r.b*m.u.d+r.c*m.v.c-r.d*m.v.d,
   r.a*m.u.d+r.b*m.u.c+r.c*m.v.d+r.d*m.v.c⟩

theorem pull (m : Matrix2 K) (r w : Row K) :
    mod2 (back m r) w = mod2 r (act m w) := by
  have hr : realP (back m r) w = realP r (act m w) := by
    simp only [back, act, realP, imagP]
    grind
  have hi : imagP (back m r) w = imagP r (act m w) := by
    simp only [back, act, realP, imagP]
    grind
  unfold mod2
  rw [hr, hi]

def read (l : List (Row K)) (w : Row K) := (l.map (fun r => mod2 r w)).sum
def send (l : List (Matrix2 K)) (w : Row K) := (l.map (fun m => norm2 (act m w))).sum

structure Meter (K : Type) [CommRing K] where
  plus : List (Row K)
  minus : List (Row K)
  normed : ∀ w, read plus w + read minus w = norm2 w

structure Device (K : Type) [CommRing K] where
  plus : List (Matrix2 K)
  minus : List (Matrix2 K)
  normed : ∀ w, send plus w + send minus w = norm2 w

def wire (l : List (Matrix2 K)) (r : List (Row K)) :=
  l.flatMap (fun m => r.map (back m))

theorem meterPull (m : Matrix2 K) (r : List (Row K)) (w : Row K) :
    read (r.map (back m)) w = read r (act m w) := by
  induction r with
  | nil => rfl
  | cons a l ih =>
    simp only [read, List.map_cons, List.sum_cons] at ih ⊢
    rw [pull, ih]

theorem appendSum (a b : List K) : (a++b).sum = a.sum + b.sum := by
  induction a with
  | nil => simp only [List.nil_append, List.sum_nil]; grind
  | cons r t ih => rw [List.cons_append, List.sum_cons, List.sum_cons, ih]; grind

theorem wiring (l : List (Matrix2 K)) (c : Meter K) (w : Row K) :
    read (wire l c.plus) w + read (wire l c.minus) w = send l w := by
  induction l with
  | nil => simp [wire, read, send]; grind
  | cons m l ih =>
    have h1 := meterPull m c.plus w
    have h2 := meterPull m c.minus w
    have h3 := c.normed (act m w)
    simp only [wire, read, send, List.flatMap_cons, List.map_append, appendSum,
      List.map_cons, List.sum_cons] at *
    grind

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

structure Half (K : Type) [CommRing K] [LE K] where
  h : K
  hn : 0 ≤ h
  two : 2*h=1

theorem nnMul {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hb ha
  grind

theorem normPos (r : Row K) : 0 ≤ norm2 r := by
  have := sq r.a
  have := sq r.b
  have := sq r.c
  have := sq r.d
  unfold norm2
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem half (p : Half K) (a : K) : 2*p.h*a = a := by rw [p.two]; grind

theorem rankPos (p : Half K) (r : Row K) :
    let z := p.h*(r.a*r.a+r.b*r.b-r.c*r.c-r.d*r.d)
    let x := r.a*r.c+r.b*r.d
    let y := r.b*r.c-r.a*r.d
    z*z+x*x+y*y ≤ p.h*norm2 r*(p.h*norm2 r) := by
  have t : 4*(p.h*p.h) = 1 := by
    have u : (2*p.h)*(2*p.h)=1 := by rw [p.two]; grind
    grind
  have h : 4*(p.h*p.h)*((r.a*r.a+r.b*r.b)*(r.c*r.c+r.d*r.d)) =
      (r.a*r.a+r.b*r.b)*(r.c*r.c+r.d*r.d) := by rw [t];grind
  simp only [norm2]
  grind

def rankOne (p : Half K) (r : Row K) : Eff K :=
  ⟨p.h*norm2 r,
   ⟨p.h*(r.a*r.a+r.b*r.b-r.c*r.c-r.d*r.d), r.a*r.c+r.b*r.d, r.b*r.c-r.a*r.d⟩,
   nnMul p.hn (normPos r), rankPos p r⟩

def moment (w : Row K) : V K :=
  ⟨w.a*w.a+w.b*w.b-w.c*w.c-w.d*w.d,
   2*(w.a*w.c+w.b*w.d), 2*(w.a*w.d-w.b*w.c)⟩
def expect (e : Eff K) (w : Row K) := e.p * norm2 w + dot e.t (moment w)

theorem rankFormula (p : Half K) (r w : Row K) :
    expect (rankOne p r) w = mod2 r w := by
  have h := half p ((r.a*r.a+r.b*r.b)*(w.a*w.a+w.b*w.b) +
                    (r.c*r.c+r.d*r.d)*(w.c*w.c+w.d*w.d))
  simp only [expect, moment, dot, norm2, rankOne, mod2, realP, imagP]
  grind

theorem cone (a b : Eff K) : dot a.t b.t ≤ a.p*b.p := by
  have u := a.pos
  have v := b.pos
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left v (norm a.t)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right u (sq b.p)
  apply reflect (nnMul a.mass b.mass)
  have n1 := sq (a.t.x*b.t.y-a.t.y*b.t.x)
  have n2 := sq (a.t.x*b.t.z-a.t.z*b.t.x)
  have n3 := sq (a.t.y*b.t.z-a.t.z*b.t.y)
  unfold dot at *
  grind

def addE (a b : Eff K) : Eff K :=
  ⟨a.p + b.p, comb 1 1 a.t b.t, by have := a.mass; have := b.mass; grind,
   by
     rw [expand]
     have := a.pos
     have := b.pos
     have := cone a b
     grind⟩

def zeroE : Eff K := ⟨0, ⟨0,0,0⟩, by grind, by simp only [dot]; grind⟩

def effect (p : Half K) : List (Row K) → Eff K
  | [] => zeroE
  | r :: rs => addE (rankOne p r) (effect p rs)

theorem actual (p : Half K) (l : List (Row K)) (w : Row K) :
    expect (effect p l) w = read l w := by
  induction l with
  | nil => simp only [expect, effect, zeroE, dot, read, List.map_nil, List.sum_nil]; grind
  | cons r l ih =>
    have h := rankFormula p r w
    simp only [effect, addE, expect, dot, comb, read, List.map_cons, List.sum_cons] at ih h ⊢
    grind

def unitE : Eff K := ⟨1, ⟨0,0,0⟩, by grind, by simp only [dot];grind⟩

theorem totalKet (w : Row K) : expect unitE w = norm2 w := by
  simp only [unitE, expect, dot]
  grind

theorem expectAdd (a b : Eff K) (w : Row K) :
    expect (addE a b) w = expect a w + expect b w := by
  simp only [expect, dot, addE, comb]
  grind

theorem probAdd (a b : Eff K) (w : V K) :
    probability (addE a b) w = probability a w + probability b w := by
  simp only [probability, dot, addE, comb]
  grind

theorem tomography (a b : Eff K) (h : ∀ w, expect a w = expect b w) : a = b := by
  have h1 := h ⟨1,0,0,0⟩
  have h2 := h ⟨0,0,1,0⟩
  have h3 := h ⟨1,0,1,0⟩
  have h4 := h ⟨1,0,0,1⟩
  cases a with | mk p v _ _ =>
  cases b with | mk q u _ _ =>
  cases v
  cases u
  simp only [expect, norm2, dot, moment] at h1 h2 h3 h4
  congr 1 <;> first | grind | (congr 1 <;> grind)

def effAt (p : Half K) (l : List (Matrix2 K)) (r : List (Row K)) :=
  effect p (wire l r)

def marginal (p : Half K) (l : List (Matrix2 K)) (c : Meter K) :=
  addE (effAt p l c.plus) (effAt p l c.minus)

theorem branchLaw (p : Half K) (l : List (Matrix2 K)) (c : Meter K) (w : Row K) :
    expect (marginal p l c) w = send l w := by
  unfold marginal effAt
  rw [expectAdd, actual, actual, wiring]

theorem totalLaw (p : Half K) (b : Device K) (c : Meter K) :
    addE (marginal p b.plus c) (marginal p b.minus c) = unitE := by
  apply tomography
  intro w
  rw [expectAdd, branchLaw, branchLaw, totalKet, b.normed]

def joint (p : Half K) (b : Device K) (c : Meter K) : Four K :=
  ⟨effAt p b.plus c.plus, effAt p b.plus c.minus,
   effAt p b.minus c.plus, effAt p b.minus c.minus, by
     have t := congrArg Eff.p (totalLaw p b c)
     simp only [marginal, addE, unitE] at t
     grind⟩

theorem jointComplete (p : Half K) (b : Device K) (c : Meter K) :
    Complete (joint p b c) := by
  intro w
  have h := congrArg (fun e => probability e w) (totalLaw p b c)
  change probability (addE _ _) w = probability unitE w at h
  rw [probAdd] at h
  unfold marginal at h
  rw [probAdd, probAdd] at h
  have he : probability (unitE : Eff K) w = 1 := by simp only [probability, unitE, dot];grind
  rw [he] at h
  exact h

theorem firstYes (p : Half K) (l : List (Matrix2 K)) (c d : Meter K) :
    marginal p l c = marginal p l d := by
  apply tomography
  intro w
  rw [branchLaw, branchLaw]

theorem independent (p : Half K) (b : Device K) (c d : Meter K) (w : V K) :
    yes (joint p b c) w = yes (joint p b d) w ∧
    no (joint p b c) w = no (joint p b d) w := by
  have h := congrArg (fun e => probability e w) (firstYes p b.plus c d)
  have k := congrArg (fun e => probability e w) (firstYes p b.minus c d)
  simp only [marginal, probAdd] at h k
  exact ⟨h,k⟩

theorem marg0 (s : Source K) (p : Half K) (b : Device K) (c d : Meter K) :
    bit0 s (joint p b c) = bit0 s (joint p b d) := by
  unfold bit0
  rw [(independent p b c d s.aa).1, (independent p b c d s.ab).1,
      (independent p b c d s.ba).2, (independent p b c d s.bb).2]

theorem marg1 (s : Source K) (p : Half K) (b : Device K) (c d : Meter K) :
    bit1 s (joint p b c) = bit1 s (joint p b d) := by
  unfold bit1
  rw [(independent p b c d s.aa).1, (independent p b c d s.ab).2,
      (independent p b c d s.ba).1, (independent p b c d s.bb).2]

/-- Raw scores of complete experiments with one first device per y,
one final meter per z and a common source. B uses all sixteen settings. -/
inductive Experiment (K : Type) [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K] : K → K → K → Prop
  | trial (p : Half K) (s : Source K) (f g : Device K) (u v : Meter K) (B S X : K)
    (hb : 16*B = bit0 s (joint p f u) + bit0 s (joint p f v) +
                  bit1 s (joint p g u) + bit1 s (joint p g v))
    (hs : 8*S = bit0 s (joint p f u).swap + bit1 s (joint p g v).swap)
    (hx : 8*X = bit1 s (joint p f v).swap + bit0 s (joint p g u).swap) :
    Experiment K B S X
  | mix {B S X b s x : K} (p q : K) (hp : 0 ≤ p) (hq : 0 ≤ q) (ho : p+q=1)
    (left : Experiment K B S X) (right : Experiment K b s x) :
    Experiment K (p*B+q*b) (p*S+q*s) (p*X+q*x)

theorem reduce {B S X : K} (h : Experiment K B S X) : Scores K B S X := by
  induction h with
  | trial p s f g u v B S X hb hs hx =>
    rw [marg0 s p f u v, marg1 s p g v u] at hb
    exact Scores.trial s (joint p f v) (joint p g u) (joint p f u) (joint p g v)
      B S X (jointComplete _ _ _) (jointComplete _ _ _) (jointComplete _ _ _) (jointComplete _ _ _)
      (by grind) hs hx
  | mix p q hp hq ho _ _ ih jh => exact Scores.mix p q hp hq ho ih jh

theorem instrumentRegion {B S X : K} (h : Experiment K B S X) :
    (4*B-2)*(4*B-2)+(4*X-2)*(4*X-2) ≤ 2 ∧ (4*S-2)*(4*S-2) ≤ 2 :=
  region (reduce h)

theorem instrumentBenchmark {B S X C r t : K} (h : Experiment K B S X)
    (hc : 2*C=S+X) (pr : 0 ≤ r) (rr : r*r=2)
    (pt : 0 ≤ t) (tt : t*t=2-(4*B-2)*(4*B-2)) :
    (4*B-2)*(4*B-2) ≤ 2 ∧ 4-r-t ≤ 8*C ∧ 8*C ≤ 4+r+t :=
  benchmark (reduce h) hc pr rr pt tt

end Sequential

#print axioms Sequential.pull
#print axioms Sequential.wiring
#print axioms Sequential.rankFormula
#print axioms Sequential.actual
#print axioms Sequential.tomography
#print axioms Sequential.jointComplete
#print axioms Sequential.independent
#print axioms Sequential.reduce
#print axioms Sequential.instrumentRegion
#print axioms Sequential.instrumentBenchmark
