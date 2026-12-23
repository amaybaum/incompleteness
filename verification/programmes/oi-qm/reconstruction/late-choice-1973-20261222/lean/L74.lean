import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One record cell carries the eight input densities in this order
      diagonal ++,+−,−+,−− at 0,1,2,3 and U+,U−,V+,V− at 4,5,6,7.
   f and g are stochastic answer means in [-1,1].
   Densities and residuals below need no division. -/
namespace FiveComparisons

variable {T R : Type} [Field R]

def total : List T → (T → R) → R
  | [], _ => 0
  | t::ts, f => f t + total ts f

def raw (p : Nat → R) := p 0 + p 1 + p 2 + p 3
def parity (p : Nat → R) := p 0 + p 3 - p 1 - p 2
def rp (p : Nat → R) (a : R) := p 0 + p 1 - ((1+a)*p 4 + (1-a)*p 5)
def rm (p : Nat → R) (a : R) := p 2 + p 3 - ((1-a)*p 4 + (1+a)*p 5)
def cp (p : Nat → R) (a : R) := p 0 + p 2 - ((1+a)*p 6 + (1-a)*p 7)
def cm (p : Nat → R) (a : R) := p 1 + p 3 - ((1-a)*p 6 + (1+a)*p 7)
def diagonal (p : Nat → R) (f g : R) :=
  f*(p 0+p 1-p 2-p 3)+g*(p 0+p 2-p 1-p 3)
def poles (p : Nat → R) (f g : R) := f*(p 4-p 5)+g*(p 6-p 7)

theorem expansion (p : Nat → R) (f g a : R) :
    diagonal p f g = 2*a*poles p f g + f*rp p a - f*rm p a + g*cp p a - g*cm p a := by
  unfold diagonal poles rp rm cp cm
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def within (x d : R) := -d ≤ x ∧ x ≤ d

theorem signChoice {f : R} (hf : within f 1) (x : R) :
    f*x ≤ x ∨ f*x ≤ -x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with h | h
  · have := mul_le_mul_of_nonneg_right hf.2 h
    grind
  · have := mul_le_mul_of_nonneg_right hf.1 (show 0 ≤ -x by grind)
    grind

theorem contract {f x d : R} (hf : within f 1) (hx : within x d) : within (f*x) d := by
  have u := signChoice hf x
  have v := signChoice hf (-x)
  unfold within at *
  grind

theorem parityBound {p : Nat → R} {f g b : R}
    (pos : ∀ i, i < 4 → 0 ≤ p i)
    (hf : within f 1) (hg : within g 1) (err : within (parity p) b) :
    diagonal p f g ≤ raw p + b := by
  have p₀ := pos 0 (by decide)
  have p₁ := pos 1 (by decide)
  have p₂ := pos 2 (by decide)
  have p₃ := pos 3 (by decide)
  have x := signChoice hf (p 0+p 1-p 2-p 3)
  have y := signChoice hg (p 0+p 2-p 1-p 3)
  unfold within parity at err
  unfold diagonal raw
  grind

def checks (p : Nat → R) (a b d : R) :=
  within (parity p) b ∧ ∃ u v w z : R, u+v+w+z ≤ d ∧
    within (rp p a) u ∧ within (rm p a) v ∧ within (cp p a) w ∧ within (cm p a) z

theorem comparisonBound {p : Nat → R} {f g a b d : R}
    (hf : within f 1) (hg : within g 1) (h : checks p a b d) :
    2*a*poles p f g ≤ diagonal p f g + d := by
  obtain ⟨u,v,w,z,s,r₁,r₂,c₁,c₂⟩ := h.2
  have h₁ := contract hf r₁
  have h₂ := contract hf r₂
  have h₃ := contract hg c₁
  have h₄ := contract hg c₂
  unfold within at *
  rw [expansion p f g a]
  grind

def diagSum (p : T → Nat → R) (f g : T → R) (t : T) := diagonal (p t) (f t) (g t)
def poleSum (p : T → Nat → R) (f g : T → R) (t : T) := poles (p t) (f t) (g t)

def localData (p : T → Nat → R) (a : R) (f g b d : T → R) (t : T) :=
  (∀ i, i < 4 → 0 ≤ p t i) ∧ within (f t) 1 ∧ within (g t) 1 ∧ checks (p t) a (b t) (d t)

theorem aggregate {xs : List T} {p : T → Nat → R} {a : R} {f g b d : T → R}
    (h : ∀ t ∈ xs, localData p a f g b d t) :
    total xs (diagSum p f g) ≤ total xs (fun t => raw (p t)) + total xs b ∧
    2*a*total xs (poleSum p f g) ≤ total xs (diagSum p f g) + total xs d := by
  induction xs with
  | nil => simp only [total]; grind
  | cons t ts ih =>
    obtain ⟨hn,hf,hg,hc⟩ := h t (by simp)
    have u := parityBound hn hf hg hc.1
    have v := comparisonBound hf hg hc
    obtain ⟨i,j⟩ := ih (fun x hx => h x (by simp [hx]))
    simp only [total]
    unfold diagSum poleSum at *
    grind

/-- b and d have totals bounded by four times the individual parity TV
    and four times the sum of the four recipe TVs. e and u denote
    positive-rate error budgets on diagonals and matched poles. -/
theorem necessary {xs : List T} {p : T → Nat → R} {a e u β ρ : R} {f g b d : T → R}
    (h : ∀ t ∈ xs, localData p a f g b d t) (ha : 0 ≤ a)
    (norm : total xs (fun t => raw (p t)) = 4)
    (par : total xs b ≤ 4*β) (rows : total xs d ≤ 4*ρ)
    (diag : 8*(a-2*e) ≤ total xs (diagSum p f g))
    (axes : 4*(1-2*u) ≤ total xs (poleSum p f g)) :
    2*(a-2*e) ≤ 1+β ∧ 2*a*(1-2*u) ≤ 1+β+ρ := by
  obtain ⟨x,y⟩ := aggregate h
  have z := mul_le_mul_of_nonneg_left axes ha
  grind

/- A family of densities against the uniform reference on four signs.
   b is the diagonal answer magnitude, c the axial answer magnitude,
   j the parity contrast. Independent reflections produce every row. -/
def sign (x : R) := x = 1 ∨ x = -1
def row (u v w x y : R) := 1+u*x+v*y+w*x*y
def table (b c j x y : R) : Nat → R
  | 0 => row b b j x y
  | 1 => row b (-b) (-j) x y
  | 2 => row (-b) b (-j) x y
  | 3 => row (-b) (-b) j x y
  | 4 => row c 0 0 x y
  | 5 => row (-c) 0 0 x y
  | 6 => row 0 c 0 x y
  | _ => row 0 (-c) 0 x y

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem moments (u v w : R) :
    row u v w 1 1 + row u v w 1 (-1) + row u v w (-1) 1 + row u v w (-1) (-1) = 4 ∧
    row u v w 1 1 + row u v w 1 (-1) - row u v w (-1) 1 - row u v w (-1) (-1) = 4*u ∧
    row u v w 1 1 - row u v w 1 (-1) + row u v w (-1) 1 - row u v w (-1) (-1) = 4*v := by
  unfold row
  grind

theorem positive {b c j x y : R} (hb : 0 ≤ b) (hc : within c 1)
    (lo : 2*b ≤ 1+j) (hj : j ≤ 1) (hx : sign x) (hy : sign y) :
    ∀ i, 0 ≤ table b c j x y i := by
  intro i
  unfold table
  unfold within at hc
  rcases hx with h|h <;> rcases hy with k|k <;> rw [h,k] <;> split <;> unfold row <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem residuals (b c j x y a : R) :
    parity (table b c j x y) = 4*j*x*y ∧
    rp (table b c j x y) a = 2*(b-a*c)*x ∧ rm (table b c j x y) a = -2*(b-a*c)*x ∧
    cp (table b c j x y) a = 2*(b-a*c)*y ∧ cm (table b c j x y) a = -2*(b-a*c)*y := by
  simp only [parity,rp,rm,cp,cm,table,row]
  grind

theorem achieved {b c j x y a r : R} (hx : sign x) (hy : sign y)
    (hj : 0 ≤ j) (hr : 0 ≤ r) (eq : a*c = b+2*r) :
    checks (table b c j x y) a (4*j) (16*r) := by
  obtain ⟨z,z₁,z₂,z₃,z₄⟩ := residuals b c j x y a
  refine ⟨?_,4*r,4*r,4*r,4*r,?_,?_,?_,?_,?_⟩
  · rw [z]
    unfold within
    rcases hx with h|h <;> rcases hy with k|k <;> rw [h,k] <;> grind
  · grind
  · rw [z₁,eq]
    unfold within
    rcases hx with h|h <;> rw [h] <;> grind
  · rw [z₂,eq]
    unfold within
    rcases hx with h|h <;> rw [h] <;> grind
  · rw [z₃,eq]
    unfold within
    rcases hy with h|h <;> rw [h] <;> grind
  · rw [z₄,eq]
    unfold within
    rcases hy with h|h <;> rw [h] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem tight {b c j x y a r : R} (hx : sign x) (hy : sign y)
    (hj : 2*b = 1+j) (eq : a*c = b+2*r) :
    diagonal (table b c j x y) x y = raw (table b c j x y) + 4*j ∧
    2*a*poles (table b c j x y) x y = diagonal (table b c j x y) x y + 16*r := by
  simp only [diagonal,raw,poles,table,row]
  rcases hx with h|h <;> rcases hy with k|k <;> rw [h,k] <;> grind

/-- At the intended target a²=1/2 the exact recipe choice b=1/2,c=a
    realizes the matched-pole obstruction and respects diagonal error. -/
theorem exactCase {a b : R} (ha : 0 ≤ a) (sq : 2*a*a = 1) (half : 2*b = 1) :
    within a 1 ∧ 0 ≤ b ∧ a*a = b ∧ within (a-b) (1-a) ∧ 2*a*a = 1 := by
  have z : 4*a ≤ 3 := by
    by_cases h : 4*a ≤ 3
    · exact h
    have q := mul_le_mul_of_nonneg_right (show 3 ≤ 4*a by grind) (show 0 ≤ 4*a by grind)
    grind
  unfold within
  grind

/-- Every feasible pair of nonnegative score budgets satisfying the two
    necessary inequalities has four-sign parameters for the symmetric
    recipe allowance r per comparison. Clip both means at their targets. -/
theorem clipped {a β r e u : R} (ha : 0 ≤ a) (sq : 2*a*a = 1)
    (hb : 0 ≤ β) (hr : 0 ≤ r) (he : 0 ≤ e) (hu : 0 ≤ u)
    (d : 2*(a-2*e) ≤ 1+β) (p : 2*a*(1-2*u) ≤ 1+β+4*r) :
    ∃ b c j t : R, 0 ≤ b ∧ within c 1 ∧ 2*b = 1+j ∧ 0 ≤ j ∧ j ≤ 1 ∧ j ≤ β ∧
      0 ≤ t ∧ t ≤ r ∧ a*c = b+2*t ∧ within (a-b) (2*e) ∧ within (1-c) (2*u) := by
  have upper : a ≤ 1 := (exactCase (b:=a*a) ha sq (by grind)).1.2
  have lower : 1 ≤ 2*a := by
    have := mul_le_mul_of_nonneg_right upper ha
    grind
  have half (x : R) : 2*(a*a*x) = x := by rw [show 2*(a*a*x) = 2*a*a*x by grind,sq]; grind
  have sel : ∃ b : R, 1 ≤ 2*b ∧ b ≤ a ∧ 2*b ≤ 1+β ∧
      a-b ≤ 2*e ∧ 2*a*(1-2*u) ≤ 2*b+4*r := by
    rcases (le_total : 2*a ≤ 1+β ∨ 1+β ≤ 2*a) with l | l
    · refine ⟨a,?_⟩
      have := mul_nonneg ha hu
      grind
    · refine ⟨a*a*(1+β),?_⟩
      have := half (1+β)
      grind
  obtain ⟨b,l,h,z,k,y⟩ := sel
  rcases (le_total : a ≤ b+2*r ∨ b+2*r ≤ a) with w|w
  · refine ⟨b,1,2*b-1,a*a*(a-b),?_⟩
    have := half (a-b)
    unfold within
    grind
  · refine ⟨b,2*a*(b+2*r),2*b-1,r,?_⟩
    have u₁ := mul_nonneg ha (show 0 ≤ b+2*r by grind)
    have u₂ := mul_le_mul_of_nonneg_left w ha
    have u₃ := mul_le_mul_of_nonneg_left y ha
    have u₄ := half (1-2*u)
    have u₅ := half (b+2*r)
    unfold within
    grind

#check total
#print axioms total
#check raw
#print axioms raw
#check parity
#print axioms parity
#check rp
#print axioms rp
#check rm
#print axioms rm
#check cp
#print axioms cp
#check cm
#print axioms cm
#check diagonal
#print axioms diagonal
#check poles
#print axioms poles
#check expansion
#print axioms expansion
#check within
#print axioms within
#check signChoice
#print axioms signChoice
#check contract
#print axioms contract
#check parityBound
#print axioms parityBound
#check checks
#print axioms checks
#check comparisonBound
#print axioms comparisonBound
#check diagSum
#print axioms diagSum
#check poleSum
#print axioms poleSum
#check localData
#print axioms localData
#check aggregate
#print axioms aggregate
#check necessary
#print axioms necessary
#check sign
#print axioms sign
#check row
#print axioms row
#check table
#print axioms table
#check moments
#print axioms moments
#check positive
#print axioms positive
#check residuals
#print axioms residuals
#check achieved
#print axioms achieved
#check tight
#print axioms tight
#check exactCase
#print axioms exactCase
#check clipped
#print axioms clipped

end FiveComparisons
