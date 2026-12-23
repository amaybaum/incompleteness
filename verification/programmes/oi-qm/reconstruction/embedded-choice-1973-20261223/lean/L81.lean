import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace DirectionalTable

/- Each input s,t has a conditional row indexed by the correctness
   flags of the two answers. The cover M is indexed instead by their
   actual signs. v is the rate of the correct sign of the separate
   V measurement on this input. a is the ideal signed contrast. -/
variable {R : Type} [Field R]

def row (w b c d : R) (i j : Bool) :=
  if i then (if j then w else b) else (if j then c else d)

def sum (P : Bool → Bool → R) :=
  P true true + P true false + P false true + P false false

def first (P : Bool → Bool → R) := P true true + P true false
def second (P : Bool → Bool → R) := P true true + P false true

theorem count (P : Bool → Bool → R) :
    first P + second P = sum P + P true true - P false false := by
  unfold first second sum
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def bounded (x m : R) := 0 ≤ x ∧ x ≤ m
def near (x y d : R) := x-y ≤ d ∧ y-x ≤ d

def test (a e f δ : R) (M : Bool → Bool → R) (s t : Bool)
    (P : Bool → Bool → R) (v : R) :=
  sum P=1 ∧
  bounded (P true true) (M s t) ∧ bounded (P true false) (M s (!t)) ∧
  bounded (P false true) (M (!s) t) ∧ bounded (P false false) (M (!s) (!t)) ∧
  bounded v 1 ∧ near (2*first P) (1+a) (2*e) ∧ near (2*v) (1+a) (2*f) ∧
  near (second P) v δ

def feasible (a e f δ k : R) :=
  ∃ M : Bool → Bool → R, sum M ≤ k ∧
    ∀ s t, ∃ P v, test a e f δ M s t P v

def limits (k x y : R) :=
  1 ≤ k ∧ 1+x ≤ k ∧ 1+y ≤ k ∧ 2*x+2*y ≤ k

variable {a e f δ k x y : R}

theorem rowBounds {M : Bool → Bool → R} {s t : Bool} {P : Bool → Bool → R} {v : R}
    (h : test a e f δ M s t P v) :
    1 ≤ M s t + M s (!t) + M (!s) t + M (!s) (!t) ∧
    1+(a-2*e) ≤ 2*(M s t + M s (!t)) ∧
    1+(a-2*f-2*δ) ≤ 2*(M s t + M (!s) t) ∧
    a-2*e + (a-2*f-2*δ) ≤ 2*M s t := by
  unfold test bounded near sum first second at h
  grind

theorem necessary (h : feasible a e f δ k) :
    limits k (a-2*e) (a-2*f-2*δ) := by
  obtain ⟨M,cap,rows⟩ := h
  obtain ⟨P₁,v₁,h₁⟩ := rows true true
  obtain ⟨P₂,v₂,h₂⟩ := rows true false
  obtain ⟨P₃,v₃,h₃⟩ := rows false true
  obtain ⟨P₄,v₄,h₄⟩ := rows false false
  have p := rowBounds h₁
  have q := rowBounds h₂
  have r := rowBounds h₃
  have s := rowBounds h₄
  unfold sum at cap
  simp only [Bool.not_false,Bool.not_true] at p q r s
  unfold limits
  grind

/-- Exact capacity projection after clipping negative required
    advantages to zero. -/
def clip (x r : R) := 0 ≤ r ∧ x ≤ r ∧ (r=0 ∨ r=x)

theorem chooseClip (x : R) : ∃ r : R, clip x r := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with p|p
  · exact ⟨x,by unfold clip; grind⟩
  · exact ⟨0,by unfold clip; grind⟩

theorem clipped {r t : R} (h : limits k x y) (p : x ≤ 1) (q : y ≤ 1)
    (c : clip x r) (d : clip y t) : limits k r t := by
  unfold limits clip at *
  grind

theorem peak {h : R} (half : 2*h=1) (vx : bounded x 1) (vy : bounded y 1)
    (ok : limits k x y) :
    ∃ w b c d : R, w+b+c+d=1 ∧ 0 ≤ w ∧ bounded b w ∧ bounded c w ∧ bounded d w ∧
      2*(w+b)=1+x ∧ 2*(w+c)=1+y ∧ 4*w ≤ k ∧
      (4*w=1+x ∨ 4*w=1+y ∨ 4*w=2*x+2*y) := by
  have quarter (z : R) : 4*(h*h*z)=z := by
    rw [show 4*(h*h*z)=(2*h)*(2*h)*z by grind,half]
    grind
  have pick : ∃ l : R, 1+x ≤ l ∧ 1+y ≤ l ∧ 2*x+2*y ≤ l ∧
      (l=1+x ∨ l=1+y ∨ l=2*x+2*y) := by
    by_cases p : 1+x ≤ 1+y
    · by_cases q : 1+y ≤ 2*x+2*y
      · exact ⟨2*x+2*y,by grind⟩
      · exact ⟨1+y,by grind⟩
    · by_cases q : 1+x ≤ 2*x+2*y
      · exact ⟨2*x+2*y,by grind⟩
      · exact ⟨1+x,by grind⟩
  obtain ⟨l,p,q,r,z⟩ := pick
  let w := h*h*l
  let b := h*(1+x)-w
  let c := h*(1+y)-w
  have j (t : R) : 2*(h*t)=t := by rw [show 2*(h*t)=2*h*t by grind,half]; grind
  have wb : 2*(w+b)=1+x := by unfold b; have := j (1+x); grind
  have wc : 2*(w+c)=1+y := by unfold c; have := j (1+y); grind
  have wl : 4*w=l := quarter l
  refine ⟨w,b,c,1-w-b-c,?_⟩
  unfold bounded limits at *
  grind

theorem sufficient {h : R} (half : 2*h=1) (va : bounded a 1)
    (pe : 0 ≤ e) (pf : 0 ≤ f) (pd : 0 ≤ δ)
    (ok : limits k (a-2*e) (a-2*f-2*δ)) : feasible a e f δ k := by
  obtain ⟨x,cx⟩ := chooseClip (a-2*e)
  obtain ⟨y,cy⟩ := chooseClip (a-2*f-2*δ)
  obtain ⟨z,cz⟩ := chooseClip (a-2*f)
  have u := clipped ok (by unfold bounded at va; grind) (by unfold bounded at va; grind) cx cy
  have vx : bounded x 1 := by unfold bounded clip at *; grind
  have vy : bounded y 1 := by unfold bounded clip at *; grind
  obtain ⟨w,b,c,d,n,p,b₀,c₀,d₀,fst,snd,cap,_⟩ := peak half vx vy u
  let v := h*(1+z)
  have eq : 2*v=1+z := by
    unfold v
    rw [show 2*(h*(1+z))=2*h*(1+z) by grind,half]
    grind
  have rv : bounded v 1 ∧ near (2*v) (1+a) (2*f) ∧ near (w+c) v δ := by
    unfold bounded clip near at *
    grind
  have ru : near (2*(w+b)) (1+a) (2*e) := by
    unfold near bounded clip at *
    grind
  refine ⟨fun _ _ => w,?_,?_⟩
  · unfold sum
    grind
  · intro s t
    exact ⟨row w b c d,v,n,⟨p,le_refl w⟩,b₀,c₀,d₀,rv.1,ru,rv.2.1,rv.2.2⟩

theorem exactRegion {h : R} (half : 2*h=1) (va : bounded a 1)
    (pe : 0 ≤ e) (pf : 0 ≤ f) (pd : 0 ≤ δ) :
    feasible a e f δ k ↔ limits k (a-2*e) (a-2*f-2*δ) :=
  ⟨necessary, sufficient half va pe pf pd⟩

theorem obstruction {slack : R} (h : feasible a e f δ (2+slack)) :
    4*a-2 ≤ 4*(e+f+δ)+slack := by
  have j := (necessary h).2.2.2
  grind

def mass {T : Type} : List T → (T → R) → R
  | [], _ => 0
  | t::ts, p => p t+mass ts p

variable {T : Type} {ts : List T}

def push (ts : List T) (p : T → R) (d : T → Bool → Bool → R) (i j : Bool) :=
  mass ts (fun t => p t*d t i j)

def stochastic (ts : List T) (d : T → Bool → Bool → R) :=
  ∀ t ∈ ts, sum (d t)=1 ∧ ∀ i j, 0 ≤ d t i j

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem preserve {d : T → Bool → Bool → R} (kernel : stochastic ts d) (p : T → R) :
    sum (push ts p d)=mass ts p := by
  induction ts with
  | nil => simp only [sum,push,mass]; grind
  | cons t ts ih =>
    have a := ih (fun r hr => kernel r (by simp [hr]))
    have b := congrArg (fun z => p t*z) (kernel t (by simp)).1
    simp only [push,sum,mass] at *
    grind

theorem contract {p m : T → R} {d : T → Bool → Bool → R}
    (kernel : stochastic ts d) (bound : ∀ t ∈ ts, bounded (p t) (m t)) (i j : Bool) :
    bounded (push ts p d i j) (push ts m d i j) := by
  induction ts with
  | nil => simp [push,mass,bounded]
  | cons t ts ih =>
    have a := ih (fun r hr => kernel r (by simp [hr])) (fun r hr => bound r (by simp [hr]))
    have pos := (kernel t (by simp)).2 i j
    have b := mul_nonneg (bound t (by simp)).1 pos
    have c := mul_le_mul_of_nonneg_right (bound t (by simp)).2 pos
    simp only [push,mass,bounded] at *
    grind

def flipRow (s t : Bool) (P : Bool → Bool → R) :=
  row (P s t) (P s (!t)) (P (!s) t) (P (!s) (!t))

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem reindex (s t : Bool) (P : Bool → Bool → R) :
    sum (flipRow s t P) = sum P := by
  cases s <;> cases t <;> simp only [sum,flipRow,row,Bool.not_true,Bool.not_false,if_true,
    Bool.false_eq_true,if_false] <;> grind

theorem rawLimits {m : T → R} {p : Bool → Bool → T → R}
    {d : T → Bool → Bool → R} {v : Bool → Bool → R}
    (kernel : stochastic ts d) (cap : mass ts m ≤ k)
    (rows : ∀ s t, mass ts (p s t)=1 ∧ ∀ u ∈ ts, bounded (p s t u) (m u))
    (actual : ∀ s t, bounded (v s t) 1 ∧ near (2*v s t) (1+a) (2*f))
    (scores : ∀ s t, let P := flipRow s t (push ts (p s t) d)
                     near (2*first P) (1+a) (2*e) ∧ near (second P) (v s t) δ) :
    limits k (a-2*e) (a-2*f-2*δ) := by
  apply necessary
  refine ⟨push ts m d,?_,?_⟩
  · rw [preserve kernel]
    exact cap
  · intro s t
    have c := contract kernel (rows s t).2
    refine ⟨flipRow s t (push ts (p s t) d),v s t,?_,c s t,c s (!t),c (!s) t,c (!s) (!t),
      (actual s t).1,(scores s t).1,(actual s t).2,(scores s t).2⟩
    rw [reindex,preserve kernel,(rows s t).1]

#check row
#print axioms row
#check sum
#print axioms sum
#check first
#print axioms first
#check second
#print axioms second
#check count
#print axioms count
#check bounded
#print axioms bounded
#check near
#print axioms near
#check test
#print axioms test
#check feasible
#print axioms feasible
#check limits
#print axioms limits
#check rowBounds
#print axioms rowBounds
#check necessary
#print axioms necessary
#check clip
#print axioms clip
#check chooseClip
#print axioms chooseClip
#check clipped
#print axioms clipped
#check peak
#print axioms peak
#check sufficient
#print axioms sufficient
#check exactRegion
#print axioms exactRegion
#check obstruction
#print axioms obstruction
#check mass
#print axioms mass
#check push
#print axioms push
#check stochastic
#print axioms stochastic
#check preserve
#print axioms preserve
#check contract
#print axioms contract
#check flipRow
#print axioms flipRow
#check reindex
#print axioms reindex
#check rawLimits
#print axioms rawLimits

end DirectionalTable
