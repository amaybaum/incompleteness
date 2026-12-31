import Std

open Std Lean.Grind

/- A common weighted action law. The prescribed transfer equations are
   hypotheses. A strictly positive rational four-atom law attains the cap. -/
namespace SharpCap

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

/-- Twice the normalized repeated current is r−4m. -/
def Contacts (r m n T U : R) : Prop := 2*T = r - 4*m ∧ U = m - n

/-- The nonnegative variance of q(X+Y)+sZ in raw moments. -/
def Projection (a b c r t v m n q s : R) : Prop :=
  (q*(a+b) + s*c)^2 ≤ q^2*(r+t+2*m) + 2*q*s*n + s^2*v

theorem weighted (a b c r t v m n T U q s : R)
    (law : Contacts r m n T U) (valid : Projection a b c r t v m n q s) :
    2*(q*(a+b)+s*c)^2 ≤ (3*q^2+q*s)*r + 2*q^2*t + 2*s^2*v -
      2*(q^2+q*s)*T - 4*q*s*U := by
  obtain ⟨h, k⟩ := law
  unfold Projection at valid
  have e : 2*(q^2*(r+t+2*m) + 2*q*s*n + s^2*v) =
      (3*q^2+q*s)*r + 2*q^2*t + 2*s^2*v - 2*(q^2+q*s)*T - 4*q*s*U := by grind
  rw [← e]
  grind

theorem sevenEight (a b c r t v m n T U : R)
    (law : Contacts r m n T U) (valid : Projection a b c r t v m n 7 8) :
    2*(7*(a+b)+8*c)^2 ≤ 203*r + 98*t + 128*v - 210*T - 224*U := by
  have h := weighted _ _ _ _ _ _ _ _ _ _ _ _ law valid
  grind

theorem linear (a b c r t v m n T U : R)
    (law : Contacts r m n T U) (valid : Projection a b c r t v m n 7 8) :
    88*(7*(a+b)+8*c) - 968 ≤ 203*r + 98*t + 128*v - 210*T - 224*U := by
  have h := sevenEight _ _ _ _ _ _ _ _ _ _ law valid
  have k := OrderedRing.sq_nonneg (a := 7*(a+b)+8*c - 22)
  grind

/-- The direction (7,8) maximizes the projected lower bound at unit means. -/
theorem optimum (q s : R) :
    78*(2*q+s)^2 ≤ 88*(5*q^2+q*s+2*s^2) ∧
    (78*(2*q+s)^2 = 88*(5*q^2+q*s+2*s^2) ↔ 8*q = 7*s) := by
  have a := OrderedRing.sq_nonneg (a := 8*q-7*s)
  have e : 88*(5*q^2+q*s+2*s^2) - 78*(2*q+s)^2 = 2*(8*q-7*s)^2 := by grind
  constructor
  · grind
  · constructor
    · intro h
      have b : (8*q-7*s)^2 = 0 := by grind
      have k := Field.of_pow_eq_zero _ _ b
      grind
    · intro h
      rw [h] at e
      grind

theorem lower (r t v m n K : R) (law : Contacts r m n 0 0)
    (valid : Projection 1 1 1 r t v m n 7 8) (cr : r ≤ K) (ct : t ≤ K) (cv : v ≤ K) :
    88 ≤ 39*K := by
  have a := sevenEight _ _ _ _ _ _ _ _ _ _ law valid
  grind

theorem forced (r t v m n K : R) (law : Contacts r m n 0 0)
    (valid : Projection 1 1 1 r t v m n 7 8) (cr : r ≤ K) (ct : t ≤ K) (cv : v ≤ K)
    (edge : 39*K ≤ 88) : 39*K = 88 ∧ r = K ∧ t = K ∧ v = K ∧ 39*m = 22 ∧ n = m := by
  have a := sevenEight _ _ _ _ _ _ _ _ _ _ law valid
  unfold Contacts at law
  grind

/-- One-sided mean and current tolerances at a common cap K. -/
theorem robust (a b c r t v m n T U K d e : R)
    (law : Contacts r m n T U) (valid : Projection a b c r t v m n 7 8)
    (cr : r ≤ K) (ct : t ≤ K) (cv : v ≤ K) (small : d ≤ 1)
    (ha : 1-d ≤ a) (hb : 1-d ≤ b) (hc : 1-d ≤ c)
    (ht : -e ≤ T) (hu : -e ≤ U) : 968*(1-d)^2 ≤ 429*K + 434*e := by
  have h := sevenEight _ _ _ _ _ _ _ _ _ _ law valid
  have k := OrderedRing.mul_nonneg
    (show 0 ≤ 7*(a+b)+8*c - 22*(1-d) by grind)
    (show 0 ≤ 7*(a+b)+8*c + 22*(1-d) by grind)
  grind

/-- Each list entry is a mass followed by three actions. -/
def avg (f : R → R → R → R) : List (R × R × R × R) → R
  | [] => 0
  | (w,x,y,z)::tail => w*f x y z + avg f tail

def Weights (μ : List (R × R × R × R)) : Prop :=
  ∀ w x y z, (w,x,y,z) ∈ μ → 0 ≤ w

def Positive (μ : List (R × R × R × R)) : Prop :=
  ∀ w x y z, (w,x,y,z) ∈ μ → 0 < w ∧ 0 < x ∧ 0 < y ∧ 0 < z

def Moments (μ : List (R × R × R × R)) (a b c r t v m n : R) : Prop :=
  avg (fun _ _ _ => 1) μ = 1 ∧
  avg (fun x _ _ => x) μ = a ∧ avg (fun _ y _ => y) μ = b ∧ avg (fun _ _ z => z) μ = c ∧
  avg (fun x _ _ => x^2) μ = r ∧ avg (fun _ y _ => y^2) μ = t ∧
  avg (fun _ _ z => z^2) μ = v ∧ avg (fun x y _ => x*y) μ = m ∧
  avg (fun x y z => z*(x+y)) μ = n

def Fits (μ : List (R × R × R × R)) (K : R) : Prop :=
  ∃ r t v m n, Moments μ 1 1 1 r t v m n ∧ Contacts r m n 0 0 ∧
    r ≤ K ∧ t ≤ K ∧ v ≤ K

theorem control (μ : List (R × R × R × R)) (q s k : R) (wts : Weights μ) :
    let d := avg (fun x y z => (q*(x+y)+s*z-k)^2) μ
    0 ≤ d ∧ ∀ w x y z, (w,x,y,z) ∈ μ → w*(q*(x+y)+s*z-k)^2 ≤ d := by
  induction μ with
  | nil =>
    simp only [avg]
    constructor
    · grind
    · intro w x y z h
      simp at h
  | cons head tail ih =>
    obtain ⟨w,x,y,z⟩ := head
    have p := wts w x y z (by simp)
    obtain ⟨a,b⟩ := ih (fun u i j l h => wts u i j l (by simp [h]))
    have c := OrderedRing.mul_nonneg p (OrderedRing.sq_nonneg (a := q*(x+y)+s*z-k))
    simp only [avg]
    constructor
    · grind
    · intro u i j l h
      rcases List.mem_cons.mp h with e | e
      · have eq : u = w ∧ i = x ∧ j = y ∧ l = z := by simpa using e
        rw [eq.1, eq.2.1, eq.2.2.1, eq.2.2.2]
        grind
      · have t := b u i j l e
        grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem expand (μ : List (R × R × R × R)) (q s k : R) :
    avg (fun x y z => (q*(x+y)+s*z-k)^2) μ =
    q^2*(avg (fun x _ _ => x^2) μ + avg (fun _ y _ => y^2) μ +
      2*avg (fun x y _ => x*y) μ) + 2*q*s*avg (fun x y z => z*(x+y)) μ +
    s^2 * avg (fun _ _ z => z^2) μ -
    2*k*(q*(avg (fun x _ _ => x) μ + avg (fun _ y _ => y) μ) +
      s*avg (fun _ _ z => z) μ) + k^2*avg (fun _ _ _ => 1) μ := by
  induction μ with
  | nil => simp only [avg]; grind
  | cons head tail ih =>
    obtain ⟨w,x,y,z⟩ := head
    simp only [avg]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem centered (μ : List (R × R × R × R)) (q s k a b c r t v m n : R)
    (mom : Moments μ a b c r t v m n) :
    avg (fun x y z => (q*(x+y)+s*z-k)^2) μ =
    q^2*(r+t+2*m) + 2*q*s*n + s^2*v - 2*k*(q*(a+b)+s*c) + k^2 := by
  obtain ⟨g,h,i,j,l,o,p,u,w⟩ := mom
  rw [expand, g,h,i,j,l,o,p,u,w,Semiring.mul_one]

theorem projects (μ : List (R × R × R × R)) (q s a b c r t v m n : R)
    (wts : Weights μ) (mom : Moments μ a b c r t v m n) :
    Projection a b c r t v m n q s := by
  have p := (control μ q s (q*(a+b)+s*c) wts).1
  rw [centered _ _ _ _ _ _ _ _ _ _ _ _ mom] at p
  unfold Projection
  grind

theorem necessary (μ : List (R × R × R × R)) (K : R)
    (wts : Weights μ) (fit : Fits μ K) : 88 ≤ 39*K := by
  obtain ⟨r,t,v,m,n,mom,law,a,b,c⟩ := fit
  exact lower _ _ _ _ _ _ law (projects μ 7 8 _ _ _ _ _ _ _ _ wts mom) a b c

/-- Atomwise stability of the supporting plane near the sharp cap. -/
theorem stability (μ : List (R × R × R × R)) (K : R)
    (wts : Weights μ) (fit : Fits μ K) (w x y z : R) (atom : (w,x,y,z) ∈ μ) :
    2*w*(7*(x+y)+8*z-22)^2 ≤ 429*K-968 := by
  obtain ⟨r,t,v,m,n,mom,law,a,b,c⟩ := fit
  have p := (control μ 7 8 22 wts).2 w x y z atom
  rw [centered _ _ _ _ _ _ _ _ _ _ _ _ mom] at p
  unfold Contacts at law
  grind

theorem rigidity (μ : List (R × R × R × R)) (K : R)
    (wts : Weights μ) (fit : Fits μ K) (edge : 39*K ≤ 88)
    (w x y z : R) (atom : (w,x,y,z) ∈ μ) (pw : 0 < w) :
    7*(x+y)+8*z = 22 := by
  have p := stability μ K wts fit w x y z atom
  by_cases h : 7*(x+y)+8*z-22 = 0
  · grind
  · have k := OrderedRing.mul_pos pw (OrderedRing.sq_pos h)
    grind

omit [IsLinearOrder R] [OrderedRing R] in
theorem nonnegative (μ : List (R × R × R × R)) (p : Positive μ) : Weights μ := by
  intro w x y z h
  exact Preorder.le_of_lt (p w x y z h).1

/-- Weights are in units a = 1/3193. Actions are in units b = 1/1560. -/
def stock (a b : R) : List (R × R × R × R) :=
  [(960*a,4212*b,468*b,195*b),
   (1024*a,585*b,4095*b,195*b),
   (585*a,504*b,56*b,3800*b),
   (624*a,70*b,490*b,3800*b)]

theorem interior (a b : R) (pa : 3193*a = 1) (pb : 1560*b = 1) :
    Positive (stock a b) := by
  intro w x y z h
  simp only [stock, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h <;> grind

theorem exampleMoments (a b : R) (pa : 3193*a = 1) (pb : 1560*b = 1) :
    Moments (stock a b) 1 1 1 (88/39) (88/39) (88/39) (22/39) (22/39) := by
  have r := Field.div_mul_cancel (x := (88:R)) (show (39:R) ≠ 0 by grind)
  have t := Field.div_mul_cancel (x := (22:R)) (show (39:R) ≠ 0 by grind)
  unfold Moments
  simp only [stock, avg]
  grind

theorem exampleFits (K a b : R) (pa : 3193*a = 1) (pb : 1560*b = 1) (h : 88 ≤ 39*K) :
    Fits (stock a b) K := by
  have r := Field.div_mul_cancel (x := (88:R)) (show (39:R) ≠ 0 by grind)
  have t := Field.div_mul_cancel (x := (22:R)) (show (39:R) ≠ 0 by grind)
  refine ⟨_, _, _, _, _, exampleMoments a b pa pb, ?_⟩
  unfold Contacts
  grind

/-- Existence with strictly positive masses and actions at every allowed cap. -/
theorem sharp (K : R) :
    (∃ μ, Positive μ ∧ Fits μ K) ↔ 88 ≤ 39*K := by
  constructor
  · rintro ⟨μ, p, h⟩
    exact necessary μ K (nonnegative μ p) h
  · intro h
    have a : (3193:R)*(1/3193) = 1 := by
      have t := Field.div_mul_cancel (x := (1:R)) (show (3193:R) ≠ 0 by grind)
      grind
    have b : (1560:R)*(1/1560) = 1 := by
      have t := Field.div_mul_cancel (x := (1:R)) (show (1560:R) ≠ 0 by grind)
      grind
    exact ⟨stock _ _, interior _ _ a b, exampleFits K _ _ a b h⟩
#check Contacts
#print axioms Contacts
#check Projection
#print axioms Projection
#check weighted
#print axioms weighted
#check sevenEight
#print axioms sevenEight
#check linear
#print axioms linear
#check optimum
#print axioms optimum
#check lower
#print axioms lower
#check forced
#print axioms forced
#check robust
#print axioms robust
#check avg
#print axioms avg
#check Weights
#print axioms Weights
#check Positive
#print axioms Positive
#check Moments
#print axioms Moments
#check Fits
#print axioms Fits
#check control
#print axioms control
#check expand
#print axioms expand
#check centered
#print axioms centered
#check projects
#print axioms projects
#check necessary
#print axioms necessary
#check stability
#print axioms stability
#check rigidity
#print axioms rigidity
#check nonnegative
#print axioms nonnegative
#check stock
#print axioms stock
#check interior
#print axioms interior
#check exampleMoments
#print axioms exampleMoments
#check exampleFits
#print axioms exampleFits
#check sharp
#print axioms sharp

end SharpCap
