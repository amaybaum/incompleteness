import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Supplied affine channel on a disk. μ is the center probability on a
   finite support. x,y are the two components of its density contrast.
   The signed answer means f,g can be biased and stochastic. -/
namespace AffineLate

variable {T R : Type} [Field R]

def mean : List T → (T → R) → (T → R) → R
  | [], _, _ => 0
  | t::ts, μ, h => μ t*h t + mean ts μ h

def one (_ : T) : R := 1
def gain (v h : T → R) (t : T) := h t*v t
def answer (v h : T → R) (s : R) (t : T) := h t*(1+s*v t)
def defect (a x y f g : R) := 2-2*a*(f*x+g*y)
def gap (x y f g : T → R) (a : R) (t : T) := defect a (x t) (y t) (f t) (g t)
def dist (a x y f g : R) := (x-a*f)*(x-a*f)+(y-a*g)*(y-a*g)

theorem affine (ts : List T) (μ v h : T → R) (s : R) :
    mean ts μ (answer v h s) = mean ts μ h + s*mean ts μ (gain v h) := by
  induction ts with
  | nil => simp only [mean]; grind
  | cons t ts ih =>
    simp only [mean,ih]
    unfold answer gain at *
    grind

theorem account (ts : List T) (μ x y f g : T → R) (a : R) :
    mean ts μ (gap x y f g a) =
      2*mean ts μ one-2*a*(mean ts μ (gain x f)+mean ts μ (gain y g)) := by
  induction ts with
  | nil => simp only [mean]; grind
  | cons t ts ih =>
    simp only [mean,ih]
    unfold gap defect gain one at *
    grind

theorem zeroMean (ts : List T) (μ : T → R) : mean ts μ (fun _ => 0) = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp only [mean,ih]; grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def disk (x y : R) := x*x+y*y ≤ 1
def valid (f : R) := -1 ≤ f ∧ f ≤ 1

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · have k : 0 ≤ -x := by grind
    have := mul_nonneg k k
    grind

theorem squareZero {x : R} (h : x*x ≤ 0) : x = 0 := by
  by_cases u : 0 < x
  · have := mul_pos u u
    grind
  · by_cases v : x < 0
    · have t : 0 < -x := by grind
      have := mul_pos t t
      grind
    · grind

theorem unit {x : R} (v : valid x) : x*x ≤ 1 := by
  have h := mul_nonneg (show 0 ≤ 1+x by unfold valid at v; grind)
    (show 0 ≤ 1-x by unfold valid at v; grind)
  grind

theorem density {x y u v : R} (w : disk x y) (z : disk u v) :
    0 ≤ 1+u*x+v*y ∧ 1+u*x+v*y ≤ 2 := by
  have a := square (x+u)
  have b := square (y+v)
  have c := square (x-u)
  have d := square (y-v)
  unfold disk at *
  grind

theorem cell {a x y f g : R} (ha : 2*a*a = 1) (w : disk x y) (hf : valid f) (hg : valid g) :
    0 ≤ dist a x y f g ∧ dist a x y f g ≤ defect a x y f g ∧
    (defect a x y f g = 0 → x = a*f ∧ y = a*g ∧ f*f = 1 ∧ g*g = 1) := by
  have u := unit hf
  have v := unit hg
  have first := square (x-a*f)
  have second := square (y-a*g)
  have id : 2*dist a x y f g + 2*(1-x*x-y*y) + (1-f*f)+(1-g*g) = 2*defect a x y f g := by
    have m (t : R) : 2*a*a*t = t := by rw [ha]; grind
    have e := m (f*f)
    have k := m (g*g)
    unfold dist defect
    grind
  unfold disk at w
  unfold dist at *
  refine ⟨?_,?_,?_⟩
  · grind
  · grind
  · intro z
    have s := squareZero (x:=x-a*f) (by grind)
    have t := squareZero (x:=y-a*g) (by grind)
    grind

variable {ts : List T} {μ x y f g : T → R} {a err : R}

theorem mono {p q : T → R} (weight : ∀ t ∈ ts, 0 < μ t)
    (h : ∀ t ∈ ts, p t ≤ q t) :
    mean ts μ p ≤ mean ts μ q ∧
      (mean ts μ q ≤ mean ts μ p → ∀ t ∈ ts, p t = q t) := by
  induction ts with
  | nil => simp [mean]
  | cons x xs ih =>
    have m := weight x (by simp)
    have u := h x (by simp)
    have z := mul_le_mul_of_nonneg_left u (show 0 ≤ μ x by grind)
    have eq : μ x*q x ≤ μ x*p x → p x = q x := by
      intro k
      by_cases less : 0 < q x-p x
      · have := mul_pos m less
        grind
      · grind
    obtain ⟨v,d⟩ := ih (fun t ht => weight t (by simp [ht])) (fun t ht => h t (by simp [ht]))
    simp only [mean,List.mem_cons]
    grind

def calibrated (ts : List T) (μ x f : T → R) (e : R) :=
  1-2*e ≤ mean ts μ (answer x f 1) ∧ mean ts μ (answer x f (-1)) ≤ -1+2*e

theorem biased (h : calibrated ts μ x f err) :
    1-2*err ≤ mean ts μ (gain x f) ∧
    1-2*err + mean ts μ f ≤ mean ts μ (gain x f) ∧
    1-2*err - mean ts μ f ≤ mean ts μ (gain x f) := by
  unfold calibrated at h
  rw [affine,affine] at h
  grind

theorem stable (ha : 2*a*a = 1) (pa : 0 ≤ a) (weight : ∀ t ∈ ts, 0 < μ t)
    (norm : mean ts μ one = 1) (h : ∀ t ∈ ts, disk (x t) (y t) ∧ valid (f t) ∧ valid (g t))
    (u : calibrated ts μ x f err) (v : calibrated ts μ y g err) :
    1-a ≤ 2*err ∧
    mean ts μ (fun t => dist a (x t) (y t) (f t) (g t)) ≤ 4*a*(2*err-(1-a)) ∧
    (2*err = 1-a → ∀ t ∈ ts,
      x t = a*f t ∧ y t = a*g t ∧ f t*f t = 1 ∧ g t*g t = 1) := by
  let d := fun t => dist a (x t) (y t) (f t) (g t)
  have m (t : T) (ht : t ∈ ts) := cell ha (h t ht).1 (h t ht).2.1 (h t ht).2.2
  have low := (mono (p:=d) (q:=gap x y f g a) weight (fun t ht => (m t ht).2.1)).1
  have big := mono (p:=fun _ => 0) (q:=gap x y f g a) weight
    (fun t ht => le_trans (m t ht).1 (m t ht).2.1)
  have zero := zeroMean ts μ
  have a₁ := mul_le_mul_of_nonneg_left (biased u).1 pa
  have a₂ := mul_le_mul_of_nonneg_left (biased v).1 pa
  have acc := account ts μ x y f g a
  have bound : mean ts μ (gap x y f g a) ≤ 4*a*(2*err-(1-a)) := by grind
  have b₀ := big.1
  have pos : 0 < a := by
    by_cases e : a = 0
    · rw [e] at ha
      grind
    · grind
  refine ⟨?_,le_trans low bound,?_⟩
  · by_cases neg : 0 < (1-a)-2*err
    · have := mul_pos pos neg
      grind
    · grind
  · intro eq t ht
    rw [eq] at bound
    have z := big.2 (by grind) t ht
    exact (m t ht).2.2 z.symm

/-- A sharp answer on a single direction forces all positive-weight
    contrast vectors to be that direction or its opposite. -/
theorem sharpCell {p q x y h : R} (dir : p*p+q*q=1) (w : disk x y) (v : valid h) :
    h*(p*x+q*y) ≤ 1 ∧ (h*(p*x+q*y) = 1 → x=h*p ∧ y=h*q ∧ h*h=1) := by
  have k := unit v
  have f := square (x-h*p)
  have g := square (y-h*q)
  have eq : h*h*(p*p+q*q) = h*h := by rw [dir]; grind
  unfold disk at w
  constructor
  · grind
  · intro z
    have s := squareZero (x:=x-h*p) (by grind)
    have t := squareZero (x:=y-h*q) (by grind)
    grind

def project (x y : T → R) (p q : R) (t : T) := p*x t + q*y t

theorem support {p q : R} (dir : p*p+q*q=1) (weight : ∀ t ∈ ts, 0 < μ t)
    (norm : mean ts μ one = 1) (w : ∀ t ∈ ts, disk (x t) (y t))
    (v : ∀ t ∈ ts, valid (f t))
    (sharp : calibrated ts μ (project x y p q) f 0) :
    ∀ t ∈ ts, x t=f t*p ∧ y t=f t*q ∧ f t*f t=1 := by
  have m (t : T) (ht : t ∈ ts) := sharpCell dir (w t ht) (v t ht)
  have h := mono (p:=gain (project x y p q) f) (q:=one) weight (fun t ht => (m t ht).1)
  have b := (biased sharp).1
  intro t ht
  exact (m t ht).2 (h.2 (by grind) t ht)

theorem parallel {p q : R} (dir : p*p+q*q=1) (weight : ∀ t ∈ ts, 0 < μ t)
    (norm : mean ts μ one = 1) (w : ∀ t ∈ ts, disk (x t) (y t))
    (v : ∀ t ∈ ts, valid (f t)) (u : ∀ t ∈ ts, valid (g t))
    (first : calibrated ts μ (project x y 1 0) f 0)
    (other : calibrated ts μ (project x y p q) g 0) : q=0 := by
  have h := support (p:=1) (q:=0) (by grind) weight norm w v first
  have k := support dir weight norm w u other
  cases ts with
  | nil => simp only [mean] at norm; grind
  | cons t ts =>
    have a := (h t (by simp)).2.1
    obtain ⟨b,c⟩ := (k t (by simp)).2
    have d : g t*q = 0 := by grind
    have r : g t*(g t*q) = 0 := by rw [d]; grind
    have e : (g t*g t)*q = q := by rw [c]; grind
    grind

/-- Densities relative to four equal center masses for an arbitrary
    input (u,v) in the disk. Read the two signs of the output corner. -/
def law (a u v : R) := 1+u*a+v*a

theorem witness {u v : R} (ha : 2*a*a = 1) (pa : 0 ≤ a) (z : disk u v) :
    let pp := law a u v
    let pm := law a u (-v)
    let mp := law a (-u) v
    let mm := law a (-u) (-v)
    0 ≤ pp ∧ 0 ≤ pm ∧ 0 ≤ mp ∧ 0 ≤ mm ∧ pp+pm+mp+mm = 4 ∧
    pp+pm-mp-mm = 4*a*u ∧ pp-pm+mp-mm = 4*a*v ∧
    -(1-a) ≤ a*u-u ∧ a*u-u ≤ 1-a ∧ -(1-a) ≤ a*v-v ∧ a*v-v ≤ 1-a := by
  have w : disk a a := by unfold disk; grind
  have c := (density w z).1
  have d := (density w (u:=u) (v:=-v) (by unfold disk at *; grind)).1
  have e := (density w (u:=-u) (v:=v) (by unfold disk at *; grind)).1
  have l := (density w (u:=-u) (v:=-v) (by unfold disk at *; grind)).1
  have x := density (x:=1) (y:=0) (by unfold disk; grind) z
  have y := density (x:=0) (y:=1) (by unfold disk; grind) z
  have a₀ : 0 ≤ 1-a := by
    by_cases h : a ≤ 1
    · grind
    · have := mul_le_mul_of_nonneg_right (show 1 ≤ a by grind) pa
      grind
  have u₁ := mul_nonneg a₀ (show 0 ≤ 1+u by grind)
  have u₂ := mul_nonneg a₀ (show 0 ≤ 1-u by grind)
  have v₁ := mul_nonneg a₀ (show 0 ≤ 1+v by grind)
  have v₂ := mul_nonneg a₀ (show 0 ≤ 1-v by grind)
  simp only [law]
  grind

#check mean
#print axioms mean
#check one
#print axioms one
#check gain
#print axioms gain
#check answer
#print axioms answer
#check defect
#print axioms defect
#check gap
#print axioms gap
#check dist
#print axioms dist
#check affine
#print axioms affine
#check account
#print axioms account
#check zeroMean
#print axioms zeroMean
#check disk
#print axioms disk
#check valid
#print axioms valid
#check square
#print axioms square
#check squareZero
#print axioms squareZero
#check unit
#print axioms unit
#check density
#print axioms density
#check cell
#print axioms cell
#check mono
#print axioms mono
#check calibrated
#print axioms calibrated
#check biased
#print axioms biased
#check stable
#print axioms stable
#check sharpCell
#print axioms sharpCell
#check project
#print axioms project
#check support
#print axioms support
#check parallel
#print axioms parallel
#check law
#print axioms law
#check witness
#print axioms witness

end AffineLate
