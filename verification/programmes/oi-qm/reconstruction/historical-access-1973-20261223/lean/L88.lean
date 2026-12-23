import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace AffineRefinement

variable {R T : Type} [Field R]

def average : List T → (T → R) → (T → R) → R
  | [], _, _ => 0
  | t::ts, m, f => m t*f t + average ts m f

def normSquared (x : R × R) : R := x.1*x.1+x.2*x.2
def distanceSquared (x c : R × R) : R := normSquared (x.1-c.1,x.2-c.2)
def energy (ts : List T) (m : T → R) (z : T → R × R) : R :=
  average ts m (fun t => normSquared (z t))
def defect (ts : List T) (m : T → R) (z : T → R × R) (c : R × R) : R :=
  average ts m (fun t => distanceSquared (z t) c)

theorem expand (ts : List T) (m : T → R) (z : T → R × R) (c : R × R) :
    defect ts m z c =
      energy ts m z - 2*c.1*average ts m (fun t => (z t).1) -
        2*c.2*average ts m (fun t => (z t).2) +
        normSquared c * average ts m (fun _ => 1) := by
  unfold energy defect
  induction ts with
  | nil =>
    simp only [average]
    grind
  | cons t ts ih =>
    simp only [average,ih]
    unfold distanceSquared normSquared
    grind

theorem centered_identity
    (ts : List T) (m : T → R) (z : T → R × R) (c : R × R)
    (mx : average ts m (fun t => (z t).1) = c.1*average ts m (fun _ => 1))
    (my : average ts m (fun t => (z t).2) = c.2*average ts m (fun _ => 1)) :
    energy ts m z - normSquared c * average ts m (fun _ => 1) = defect ts m z c := by
  rw [expand,mx,my]
  unfold normSquared
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem square_nonnegative (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact mul_nonneg h h
  · have k : 0 ≤ -x := by grind
    have := mul_nonneg k k
    grind

theorem square_zero {x : R} (h : x*x ≤ 0) : x=0 := by
  by_cases pos : 0 < x
  · have := mul_pos pos pos
    grind
  · by_cases neg : x < 0
    · have p : 0 < -x := by grind
      have := mul_pos p p
      grind
    · grind

theorem point_separation (x c : R × R) :
    0 ≤ distanceSquared x c ∧ (distanceSquared x c=0 ↔ x=c) := by
  have a := square_nonnegative (x.1-c.1)
  have b := square_nonnegative (x.2-c.2)
  unfold distanceSquared normSquared
  refine ⟨by grind, ?_⟩
  constructor
  · intro h
    have v := square_zero (x:=x.1-c.1) (by grind)
    have w := square_zero (x:=x.2-c.2) (by grind)
    apply Prod.ext <;> grind
  · intro h
    subst x
    grind

theorem monotone_average {ts : List T} {m f g : T → R}
    (weights : ∀ t ∈ ts, 0 ≤ m t) (order : ∀ t ∈ ts, f t ≤ g t) :
    average ts m f ≤ average ts m g := by
  induction ts with
  | nil => simp only [average]; grind
  | cons t ts ih =>
    have a := ih (fun v hv => weights v (by simp [hv])) (fun v hv => order v (by simp [hv]))
    have b := mul_nonneg (weights t (by simp)) (show 0 ≤ g t-f t by
      have := order t (by simp)
      grind)
    simp only [average]
    grind

theorem nonnegative_average {ts : List T} {m f : T → R}
    (weights : ∀ t ∈ ts, 0 ≤ m t) (costs : ∀ t ∈ ts, 0 ≤ f t) :
    0 ≤ average ts m f := by
  induction ts with
  | nil => simp only [average]; grind
  | cons t ts ih =>
    have a := ih (fun v hv => weights v (by simp [hv])) (fun v hv => costs v (by simp [hv]))
    have b := mul_nonneg (weights t (by simp)) (costs t (by simp))
    simp only [average]
    grind

theorem occupied_zero {ts : List T} {m f : T → R}
    (weights : ∀ t ∈ ts, 0 ≤ m t) (costs : ∀ t ∈ ts, 0 ≤ f t) :
    average ts m f = 0 ↔ ∀ t ∈ ts, 0 < m t → f t=0 := by
  induction ts with
  | nil => simp [average]
  | cons t ts ih =>
    have wm : ∀ v ∈ ts, 0 ≤ m v := fun v hv => weights v (by simp [hv])
    have wf : ∀ v ∈ ts, 0 ≤ f v := fun v hv => costs v (by simp [hv])
    have rest := nonnegative_average wm wf
    have mt := weights t (by simp)
    have ft := costs t (by simp)
    have term := mul_nonneg mt ft
    constructor
    · intro zero v hv occ
      simp only [average] at zero
      rcases List.mem_cons.mp hv with h|h
      · subst v
        by_cases p : 0 < f t
        · have := mul_pos occ p
          grind
        · grind
      · exact (ih wm wf).mp (by grind) v h occ
    · intro localZero
      have tailZero := (ih wm wf).mpr (fun v hv => localZero v (by simp [hv]))
      have headZero : m t*f t=0 := by
        by_cases p : 0 < m t
        · rw [localZero t (by simp) p]
          grind
        · have h : m t=0 := by grind
          rw [h]
          grind
      simp only [average,headZero,tailZero]
      grind

theorem zero_defect_iff (ts : List T) (m : T → R) (z : T → R × R) (c : R × R)
    (weights : ∀ t ∈ ts, 0 ≤ m t) :
    defect ts m z c = 0 ↔ ∀ t ∈ ts, 0 < m t → z t=c := by
  unfold defect
  have s := occupied_zero (f:=fun t => distanceSquared (z t) c) weights
    (fun t _ => (point_separation (z t) c).1)
  constructor
  · intro h t ht hp
    exact (point_separation (z t) c).2.mp (s.mp h t ht hp)
  · intro h
    exact s.mpr (fun t ht hp => (point_separation (z t) c).2.mpr (h t ht hp))

theorem unit_terminal (ts : List T) (m : T → R) (z : T → R × R) (c : R × R)
    (weights : ∀ t ∈ ts, 0 ≤ m t)
    (disk : ∀ t ∈ ts, normSquared (z t) ≤ 1)
    (mx : average ts m (fun t => (z t).1) = c.1*average ts m (fun _ => 1))
    (my : average ts m (fun t => (z t).2) = c.2*average ts m (fun _ => 1))
    (unit_norm : normSquared c=1) :
    ∀ t ∈ ts, 0 < m t → z t=c := by
  have upper := monotone_average weights disk
  have eq := centered_identity ts m z c mx my
  have lower := nonnegative_average (f:=fun t => distanceSquared (z t) c)
    weights (fun t _ => (point_separation (z t) c).1)
  unfold energy at eq
  unfold defect at eq
  have zero : average ts m (fun t => distanceSquared (z t) c) = 0 := by
    rw [unit_norm] at eq
    grind
  exact (zero_defect_iff ts m z c weights).mp zero

def room (c : R × R) : R := (1-normSquared c)/4
def forward (c : R × R) : R × R := (c.1+room c,c.2)
def backward (c : R × R) : R × R := (c.1-room c,c.2)

theorem strict_interior_refines (c : R × R) (inside : normSquared c<1) :
    0 < room c ∧ normSquared (forward c) ≤ 1 ∧ normSquared (backward c) ≤ 1 ∧
    (forward c).1+(backward c).1=2*c.1 ∧ (forward c).2+(backward c).2=2*c.2 ∧
    2*normSquared c < normSquared (forward c)+normSquared (backward c) := by
  have a := square_nonnegative c.1
  have b := square_nonnegative c.2
  have xp : c.1 ≤ 1 := by
    by_cases v : 1 < c.1
    · have := mul_pos (show 0 < c.1-1 by grind) (show 0 < c.1+1 by grind)
      unfold normSquared at inside
      grind
    · grind
  have xn : -1 ≤ c.1 := by
    by_cases v : c.1 < -1
    · have := mul_pos (show 0 < -c.1-1 by grind) (show 0 < -c.1+1 by grind)
      unfold normSquared at inside
      grind
    · grind
  have rp : 0 < room c := by unfold room; grind
  have rb : room c ≤ 1 := by unfold room normSquared; grind
  have r0 : 0 ≤ room c := by grind
  have p := mul_nonneg (show 0 ≤ 1-c.1 by grind) r0
  have q := mul_nonneg (show 0 ≤ 1+c.1 by grind) r0
  have s := mul_nonneg (show 0 ≤ 1-room c by grind) r0
  have t := mul_pos rp rp
  have k : c.1*c.1+c.2*c.2+4*room c=1 := by
    unfold room normSquared
    grind
  refine ⟨rp,?_,?_,?_,?_,?_⟩ <;> simp only [forward,backward,normSquared] <;> grind

def nullWeight (b : Bool) : Rat := if b then 1 else 0
def nullVector (b : Bool) : Rat × Rat := if b then (0,0) else (1,0)

theorem zero_weight_control :
    defect [false,true] nullWeight nullVector (0,0)=0 ∧ nullVector false ≠ (0,0) := by
  constructor
  · simp [defect,average,distanceSquared,normSquared,nullWeight,nullVector] <;> grind
  · simp [nullVector]

#check average
#print axioms average
#check normSquared
#print axioms normSquared
#check distanceSquared
#print axioms distanceSquared
#check energy
#print axioms energy
#check defect
#print axioms defect
#check expand
#print axioms expand
#check centered_identity
#print axioms centered_identity
#check square_nonnegative
#print axioms square_nonnegative
#check square_zero
#print axioms square_zero
#check point_separation
#print axioms point_separation
#check monotone_average
#print axioms monotone_average
#check nonnegative_average
#print axioms nonnegative_average
#check occupied_zero
#print axioms occupied_zero
#check zero_defect_iff
#print axioms zero_defect_iff
#check unit_terminal
#print axioms unit_terminal
#check room
#print axioms room
#check forward
#print axioms forward
#check backward
#print axioms backward
#check strict_interior_refines
#print axioms strict_interior_refines
#check nullWeight
#print axioms nullWeight
#check nullVector
#print axioms nullVector
#check zero_weight_control
#print axioms zero_weight_control

end AffineRefinement
