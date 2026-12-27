import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Record averages M and angle averages E are used only on the named
   admissible classes. Absolute projection may be averaged on the angle
   domain. The answer kernel itself only has to be admissible separately
   on the record domain for each fixed question. -/
namespace AngularProjection

variable {T Q R : Type} [Field R]

def constant (a : R) (_ : T) : R := a
def combine (a b : R) (f g : T → R) (t : T) := a*f t+b*g t
def product (f g : T → R) (t : T) := f t*g t

def total : List T → (T → R) → (T → R) → R
  | [], _, _ => 0
  | t::ts, μ, f => μ t*f t+total ts μ f

theorem finiteLinear (ts : List T) (μ f g : T → R) (a b : R) :
    total ts μ (combine a b f g) = a*total ts μ f+b*total ts μ g := by
  induction ts with
  | nil => simp only [total]; grind
  | cons t ts ih =>
    simp only [total,ih]
    unfold combine at *
    grind

theorem finiteConstant (ts : List T) (μ : T → R) (a : R) :
    total ts μ (constant a) = a*total ts μ (constant 1) := by
  induction ts with
  | nil => simp only [total]; grind
  | cons t ts ih =>
    simp only [total,ih]
    unfold constant at *
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def average (D : (T → R) → Prop) (M : (T → R) → R) :=
  (∀ a : R, D (constant a) ∧ M (constant a) = a) ∧
  (∀ a b f g, D f → D g →
    D (combine a b f g) ∧ M (combine a b f g) = a*M f+b*M g) ∧
  (∀ f g, D f → D g → (∀ t, f t ≤ g t) → M f ≤ M g)

theorem finiteMono {ts : List T} {μ : T → R} (pos : ∀ t ∈ ts, 0 ≤ μ t)
    {f g : T → R} (h : ∀ t, f t ≤ g t) : total ts μ f ≤ total ts μ g := by
  induction ts with
  | nil => simp [total]
  | cons t ts ih =>
    have a := mul_le_mul_of_nonneg_left (h t) (pos t (by simp))
    have b := ih (fun x hx => pos x (by simp [hx]))
    simp only [total]
    grind

theorem finiteAverage {ts : List T} {μ : T → R} (pos : ∀ t ∈ ts, 0 ≤ μ t)
    (norm : total ts μ (constant 1) = 1) :
    average (fun _ => True) (total ts μ) := by
  refine ⟨?_,?_,?_⟩
  · intro a
    refine ⟨trivial,?_⟩
    rw [finiteConstant,norm]
    grind
  · intro a b f g _ _
    exact ⟨trivial,finiteLinear ts μ f g a b⟩
  · intro f g _ _ h
    exact finiteMono pos h

variable {D : (T → R) → Prop} {M : (T → R) → R}
  {C : (Q → R) → Prop} {E : (Q → R) → R}

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem finiteSwap (e : average C E) (ts : List T) (μ : T → R) (A : Q → T → R)
    (h : ∀ t, C (fun q => A q t)) :
    C (fun q => total ts μ (A q)) ∧
    E (fun q => total ts μ (A q)) = total ts μ (fun t => E (fun q => A q t)) := by
  induction ts with
  | nil => exact e.1 0
  | cons t ts ih =>
    obtain ⟨u,v⟩ := e.2.1 (μ t) 1 _ _ (h t) ih.1
    have id : (fun q => total (t::ts) μ (A q)) =
        combine (μ t) 1 (fun q => A q t) (fun q => total ts μ (A q)) := by
      funext q
      simp only [combine,total]
      grind
    rw [id]
    refine ⟨u,?_⟩
    rw [v,ih.2]
    simp only [total]
    grind

def calibrated (D : (T → R) → Prop) (M : (T → R) → R) (v h : T → R) (err : R) :=
  D h ∧ D (product h v) ∧ (∀ t, -1 ≤ h t ∧ h t ≤ 1) ∧
  1-2*err ≤ M (combine 1 1 h (product h v)) ∧
  M (combine 1 (-1) h (product h v)) ≤ -1+2*err

theorem projected {v h a : T → R} {err : R} (m : average D M)
    (cal : calibrated D M v h err) (meas : D a)
    (env : ∀ t, -a t ≤ v t ∧ v t ≤ a t) :
    1-2*err ≤ M a ∧ 1-2*err + M h ≤ M (product h v) ∧
    1-2*err - M h ≤ M (product h v) ∧ M (product h v) ≤ M a := by
  obtain ⟨s,z,b,u,w⟩ := cal
  rw [(m.2.1 _ _ _ _ s z).2] at u w
  have k : M (product h v) ≤ M a := by
    refine m.2.2 _ _ z meas ?_
    intro t
    obtain ⟨l,r⟩ := env t
    obtain ⟨p,q⟩ := b t
    unfold product
    rcases (le_total : 0 ≤ v t ∨ v t ≤ 0) with y | y
    · have := mul_le_mul_of_nonneg_right q y
      grind
    · have := mul_le_mul_of_nonneg_right p (show 0 ≤ -v t by grind)
      grind
  grind

/-- A(q,t) is the absolute projection, v(q,t) the signed projection,
    s(t) the radius. Only the two integral identities for A are supplied. -/
theorem allDirections {v A : Q → T → R} {s : T → R} {k err : R}
    (m : average D M) (e : average C E) (pos : 0 ≤ k)
    (radius : D s) (bounded : ∀ t, s t ≤ 1)
    (meas : ∀ q, D (A q)) (avg : C (fun q => M (A q)))
    (env : ∀ q t, -A q t ≤ v q t ∧ v q t ≤ A q t)
    (cal : ∀ q, ∃ h, calibrated D M (v q) h err)
    (swap : E (fun q => M (A q)) = M (fun t => E (fun q => A q t)))
    (cosine : ∀ t, E (fun q => A q t) = k*s t) :
    1-k ≤ 2*err ∧ k*(1-M s) ≤ 2*err-(1-k) ∧
    E (fun q => M (A q)) = k*M s := by
  have point (q : Q) : 1-2*err ≤ M (A q) := by
    obtain ⟨h,u⟩ := cal q
    exact (projected m u (meas q) (env q)).1
  have lo := e.2.2 _ _ (e.1 (1-2*err)).1 avg point
  rw [(e.1 _).2] at lo
  have hi := m.2.2 _ _ radius (m.1 1).1 bounded
  rw [(m.1 _).2] at hi
  have id : (fun t => E (fun q => A q t)) = combine k 0 s s := by
    funext t
    rw [cosine]
    unfold combine
    grind
  have u := mul_le_mul_of_nonneg_left hi pos
  rw [id,(m.2.1 _ _ _ _ radius radius).2] at swap
  grind

theorem finiteBound {ts : List T} {μ : T → R} {v A : Q → T → R} {s : T → R} {k err : R}
    (pos : ∀ t ∈ ts, 0 ≤ μ t) (norm : total ts μ (constant 1) = 1)
    (e : average C E) (k₀ : 0 ≤ k) (bounded : ∀ t, s t ≤ 1)
    (meas : ∀ t, C (fun q => A q t))
    (env : ∀ q t, -A q t ≤ v q t ∧ v q t ≤ A q t)
    (cal : ∀ q, ∃ h, calibrated (fun _ => True) (total ts μ) (v q) h err)
    (cosine : ∀ t, E (fun q => A q t) = k*s t) :
    1-k ≤ 2*err ∧ k*(1-total ts μ s) ≤ 2*err-(1-k) := by
  obtain ⟨ok,swap⟩ := finiteSwap e ts μ A meas
  obtain ⟨h,r,_⟩ := allDirections (finiteAverage pos norm) e k₀ trivial bounded
    (fun _ => trivial) ok env cal swap cosine
  exact ⟨h,r⟩

def signed (x y h : T → R) (u w : R) :=
  combine 1 1 h (combine u w (product h x) (product h y))

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem signedMeaning (x y h : T → R) (u w : R) (t : T) :
    signed x y h u w t = h t*(1+u*x t+w*y t) := by
  unfold signed combine product
  grind

theorem square (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with a|a
  · exact mul_nonneg a a
  · have b : 0 ≤ -x := by grind
    have := mul_nonneg b b
    grind

/-- Angular moments of the sign decoder are external hypotheses. The
    resulting signed error is bounded everywhere, including off the axis,
    and is tight on the matched positive pole. -/
theorem momentWitness {x y h : T → R} {k p q u w : R} (m : average D M)
    (s : D h) (z : D (product h x)) (f : D (product h y))
    (bias : M h = 0) (axis : M (product h x) = k*p) (other : M (product h y) = k*q)
    (dir : p*p+q*q=1) (slope : k ≤ 1) (disk : u*u+w*w ≤ 1) :
    M (signed x y h u w) = k*(p*u+q*w) ∧
    -(1-k) ≤ M (signed x y h u w)-(p*u+q*w) ∧
    M (signed x y h u w)-(p*u+q*w) ≤ 1-k ∧
    M (signed x y h p q) = k := by
  have score (a b : R) : M (signed x y h a b) = k*(p*a+q*b) := by
    obtain ⟨u₁,v₁⟩ := m.2.1 a b _ _ z f
    unfold signed
    rw [(m.2.1 _ _ _ _ s u₁).2,v₁,bias,axis,other]
    grind
  have plus : 0 ≤ 1+(p*u+q*w) := by
    have l := square (p+u)
    have r := square (q+w)
    grind
  have minus : 0 ≤ 1-(p*u+q*w) := by
    have l := square (p-u)
    have r := square (q-w)
    grind
  have z₁ := mul_nonneg (show 0 ≤ 1-k by grind) plus
  have z₂ := mul_nonneg (show 0 ≤ 1-k by grind) minus
  rw [score,score p q,dir]
  grind

#check constant
#print axioms constant
#check combine
#print axioms combine
#check product
#print axioms product
#check total
#print axioms total
#check finiteLinear
#print axioms finiteLinear
#check finiteConstant
#print axioms finiteConstant
#check average
#print axioms average
#check finiteMono
#print axioms finiteMono
#check finiteAverage
#print axioms finiteAverage
#check finiteSwap
#print axioms finiteSwap
#check calibrated
#print axioms calibrated
#check projected
#print axioms projected
#check allDirections
#print axioms allDirections
#check finiteBound
#print axioms finiteBound
#check signed
#print axioms signed
#check signedMeaning
#print axioms signedMeaning
#check square
#print axioms square
#check momentWitness
#print axioms momentWitness

end AngularProjection
