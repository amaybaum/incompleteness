import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace RecordCircle

variable {R T : Type} [Field R]

def avg : List T → (T → R) → (T → R) → R
  | [], _, _ => 0
  | t::ts, m, f => m t*f t + avg ts m f

def one (_ : T) : R := 1
def gain (f x : T → R) (t : T) := f t*x t
def cost (x y u v : R) := (x-u)*(x-u)+(y-v)*(y-v)+(1-x*x-y*y)
def disp (x y : T → R) (u v : R) (t : T) := cost (x t) (y t) u v

theorem account (ts : List T) (m x y : T → R) (u v : R) :
    avg ts m (disp x y u v) = (1+u*u+v*v)*avg ts m one -
      2*u*avg ts m x - 2*v*avg ts m y := by
  induction ts with
  | nil => simp only [avg]; grind
  | cons t ts ih =>
    simp only [avg,ih]
    unfold disp cost one at *
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def disk (x y : R) := x*x+y*y ≤ 1
def signed (x : R) := -1 ≤ x ∧ x ≤ 1

theorem square (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact mul_nonneg h h
  · have k : 0 ≤ -x := by grind
    have := mul_nonneg k k
    grind

theorem vanish {x : R} (h : x*x ≤ 0) : x = 0 := by
  by_cases u : 0 < x
  · have := mul_pos u u
    grind
  · by_cases v : x < 0
    · have t : 0 < -x := by grind
      have := mul_pos t t
      grind
    · grind

theorem project {f x : R} (h : signed f) : f*x*(f*x) ≤ x*x := by
  have w := mul_nonneg (show 0 ≤ 1-f by unfold signed at h; grind)
    (show 0 ≤ 1+f by unfold signed at h; grind)
  have := mul_nonneg w (square x)
  grind

theorem tight {x y u v : R} (w : disk x y) :
    0 ≤ cost x y u v ∧ (cost x y u v=0 → x=u ∧ y=v ∧ x*x+y*y=1) := by
  have f := square (x-u)
  have g := square (y-v)
  unfold disk at w
  unfold cost
  refine ⟨by grind,?_⟩
  intro z
  have p := vanish (x:=x-u) (by grind)
  have q := vanish (x:=y-v) (by grind)
  grind

theorem zeroSupport {ts : List T} {m h : T → R}
    (pos : ∀ t ∈ ts, 0 < m t) (ok : ∀ t ∈ ts, 0 ≤ h t) :
    0 ≤ avg ts m h ∧ (avg ts m h=0 → ∀ t ∈ ts, h t=0) := by
  induction ts with
  | nil => simp [avg]
  | cons t ts ih =>
    obtain ⟨s,k⟩ := ih (fun x hx => pos x (by simp [hx])) (fun x hx => ok x (by simp [hx]))
    have a := pos t (by simp)
    have b := ok t (by simp)
    have c := mul_nonneg (show 0 ≤ m t by grind) b
    have d : m t*h t=0 → h t=0 := by
      intro z
      by_cases p : 0 < h t
      · have := mul_pos a p
        grind
      · grind
    simp only [avg,List.mem_cons]
    grind

/-- x,y are contrasts of the two pole games against the center law.
    f,g are stochastic answer means. Their advantages are u,v. -/
theorem region {ts : List T} {m x y f g : T → R} {u v : R}
    (pos : ∀ t ∈ ts, 0 < m t) (norm : avg ts m one=1)
    (data : ∀ t ∈ ts, disk (x t) (y t) ∧ signed (f t) ∧ signed (g t))
    (a : avg ts m (gain f x)=u) (b : avg ts m (gain g y)=v) :
    disk u v ∧ avg ts m (disp (gain f x) (gain g y) u v) = 1-u*u-v*v ∧
    (u*u+v*v=1 → ∀ t ∈ ts, f t*x t=u ∧ g t*y t=v ∧ x t*x t+y t*y t=1) := by
  have h (t : T) (ht : t ∈ ts) : disk (f t*x t) (g t*y t) := by
    obtain ⟨w,p,q⟩ := data t ht
    have e := project (x:=x t) p
    have j := project (x:=y t) q
    unfold disk at *
    grind
  have r := account ts m (gain f x) (gain g y) u v
  rw [a,b,norm] at r
  obtain ⟨l,z⟩ := zeroSupport (h:=disp (gain f x) (gain g y) u v) pos
    (fun t ht => (tight (u:=u) (v:=v) (h t ht)).1)
  refine ⟨?_,by grind,?_⟩
  · unfold disk; grind
  · intro eq t ht
    obtain ⟨p,q,e⟩ := (tight (u:=u) (v:=v) (h t ht)).2 (z (by grind) t ht)
    obtain ⟨w,p₀,q₀⟩ := data t ht
    have y₀ := project (x:=x t) p₀
    have y₁ := project (x:=y t) q₀
    unfold disk at w
    exact ⟨p,q,by grind⟩

def density (u v a b : R) := 1+u*a+v*b

theorem fourSigns {u v a b : R} (w : disk u v) (z : disk a b) :
    let p := density u v a b
    let q := density u v a (-b)
    let r := density u v (-a) b
    let s := density u v (-a) (-b)
    0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ s ∧ p+q+r+s=4 ∧
    p+q-r-s=4*u*a ∧ p+r-q-s=4*v*b := by
  have h₁ := square (u+a)
  have h₂ := square (u-a)
  have h₃ := square (v+b)
  have h₄ := square (v-b)
  unfold disk at *
  simp only [density]
  grind

theorem optimal {u p q r s : R} (pos : 0 ≤ u) (a : signed p) (b : signed q)
    (c : signed r) (d : signed s) : u*(p+q-r-s) ≤ 4*u := by
  have := mul_le_mul_of_nonneg_left (show p+q-r-s ≤ 4 by unfold signed at *; grind) pos
  grind

#check avg
#print axioms avg
#check one
#print axioms one
#check gain
#print axioms gain
#check cost
#print axioms cost
#check disp
#print axioms disp
#check account
#print axioms account
#check disk
#print axioms disk
#check signed
#print axioms signed
#check square
#print axioms square
#check vanish
#print axioms vanish
#check project
#print axioms project
#check tight
#print axioms tight
#check zeroSupport
#print axioms zeroSupport
#check region
#print axioms region
#check density
#print axioms density
#check fourSigns
#print axioms fourSigns
#check optimal
#print axioms optimal

end RecordCircle
