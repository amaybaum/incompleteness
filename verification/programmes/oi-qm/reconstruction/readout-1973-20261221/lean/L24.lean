import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Coherent amplitudes and Born cells are supplied. Keep the complete
   late record and all earlier event weights, including zero branches. -/
namespace DelayedRead

variable {R X J : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def total (f : X → R) : List X → R
  | [] => 0
  | x :: xs => f x + total f xs

/-- p and q are direct marker laws. u+iv is the cell overlap.
    a+ib is the phase times any additional scalar coherence. -/
def joint (p q u v a b s : R) := (p+q+2*s*(a*u-b*v))/4
def signal (m a s : R) := (1+s*m*a)/2
def Complete (xs : List X) (p q u v : X → R) (m : R) : Prop :=
  total p xs = 1 ∧ total q xs = 1 ∧ total u xs = m ∧ total v xs = 0

theorem square (a : R) : 0 ≤ a*a := by
  by_cases n : 0 ≤ a
  · exact mul_nonneg n n
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem positive {p q u v a b : R} (np : 0 ≤ p) (nq : 0 ≤ q)
    (gram : u*u+v*v ≤ p*q) (phase : a*a+b*b ≤ 1) :
    0 ≤ joint p q u v a b 1 ∧ 0 ≤ joint p q u v a b (-1) := by
  have c := square (p-q)
  have k := square (a*v+b*u)
  have x := square u
  have y := square v
  have z := mul_le_mul_of_nonneg_right phase (show 0 ≤ u*u+v*v by grind)
  have bound : (2*(a*u-b*v))*(2*(a*u-b*v)) ≤ (p+q)*(p+q) := by grind
  -- The following comparison is used at the original projected overlap.
  have norm : ∀ t, t*t ≤ (p+q)*(p+q) → -(p+q) ≤ t ∧ t ≤ p+q := by
    intro t ok
    by_cases high : t ≤ p+q
    · by_cases low : -(p+q) ≤ t
      · exact ⟨low,high⟩
      · have := mul_pos (show 0 < -t-(p+q) by grind) (show 0 < -t+(p+q) by grind)
        grind
    · have := mul_pos (show 0 < t-(p+q) by grind) (show 0 < t+(p+q) by grind)
      grind
  have := norm _ bound
  unfold joint
  grind

theorem markerLaw (p q u v a b : R) :
    joint p q u v a b 1 + joint p q u v a b (-1) = p/2+q/2 := by
  unfold joint
  grind

theorem addCells (xs : List X) (p q u v : X → R) (a b s : R) :
    total (fun x => joint (p x) (q x) (u x) (v x) a b s) xs =
      joint (total p xs) (total q xs) (total u xs) (total v xs) a b s := by
  unfold joint
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total]; grind

theorem unsorted {xs : List X} {p q u v : X → R} {m : R}
    (readout : Complete xs p q u v m) (a b s : R) :
    total (fun x => joint (p x) (q x) (u x) (v x) a b s) xs = signal m a s := by
  obtain ⟨hp,hq,hu,hv⟩ := readout
  rw [addCells,hp,hq,hu,hv]
  unfold joint signal
  grind

theorem average (js : List J) (w : J → R) (k : R) :
    total (fun j => w j*k) js = total w js*k := by
  induction js with
  | nil => simp only [total]; grind
  | cons j js ih => simp only [total]; grind

/-- The weights and chosen instrument can depend on the locked
    signal sign s. The sum is over all later choices and outcomes. -/
theorem delayed {xs : List X} {js : List J} {p q u v : J → X → R}
    {m : R} {w : J → R} (complete : ∀ j, Complete xs (p j) (q j) (u j) (v j) m)
    (mass : total w js = 1) (a b s : R) :
    total (fun j => w j * total (fun x =>
      joint (p j x) (q j x) (u j x) (v j x) a b s) xs) js = signal m a s := by
  have e : (fun j => w j * total (fun x =>
      joint (p j x) (q j x) (u j x) (v j x) a b s) xs) = fun j => w j * signal m a s := by
    funext j
    rw [unsorted (complete j)]
  rw [e,average,mass,Semiring.one_mul]

theorem direct (xs : List X) {p : X → R} (mass : total p xs = 1) :
    total (fun x => p x/2) xs = 1/2 := by
  have e : (fun x => p x/2) = fun x => p x*(1/2) := by funext x; grind
  rw [e,average,mass]
  grind

/-- R(θ) and R(-θ) applied to the blank yield (x,y) and (x,-y).
    The inverse contacts must occur before the signal recombination. -/
theorem undo {x y : R} (unit : x*x+y*y = 1) :
    (x*x+y*y, -y*x+x*y) = ((1:R),(0:R)) ∧
    (x*x-y*(-y), y*x+x*(-y)) = ((1:R),(0:R)) ∧
    (x*x-y*y)*(x*x-y*y)+(2*x*y)*(2*x*y) = 1 := by
  have sq := congrArg (fun r => r*r) unit
  simp only [Prod.mk.injEq]
  grind

def weight (m j : R) := (1+j*m)/2
def sorted (m a s j : R) := (1+j*m)*(1+s*j*a)/4

theorem sorting {x y m : R} (unit : x*x+y*y = 1) (mark : m = x*x-y*y)
    (a b s : R) :
    joint (x*x) (x*x) (x*x) 0 a b s = sorted m a s 1 ∧
    joint (y*y) (y*y) (-(y*y)) 0 a b s = sorted m a s (-1) := by
  have e := congrArg (fun r => r*s*a) unit
  have f := congrArg (fun r => r*s*a) mark
  unfold joint sorted
  grind

theorem groups (m a s j : R) :
    sorted m a s j = weight m j * ((1+s*j*a)/2) ∧
    sorted m a 1 j + sorted m a (-1) j = weight m j ∧
    sorted m a s 1 + sorted m a s (-1) = signal m a s := by
  unfold sorted weight signal
  grind

theorem populated {m j k : R} (live : 0 < weight m j) (a s : R)
    (conditional : sorted m a s j = weight m j*k) : k = (1+s*j*a)/2 := by
  have eq := (groups m a s j).1
  have zero : weight m j * (k-(1+s*j*a)/2) = 0 := by grind
  have := (Field.of_mul_eq_zero zero).resolve_left (Preorder.ne_of_gt live)
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem nullGroup (a s : R) : weight (1:R) (-1) = 0 ∧ sorted 1 a s (-1) = 0 := by
  unfold weight sorted
  grind

/-- A marker-only isometry preserving both pure marker states cannot
    additionally place a different pure product copy on each branch
    when their original real overlap is nonzero. -/
theorem preserve {m r i : R} (n : m ≠ 0) (re : m = m*r) (im : 0 = m*i) :
    r = 1 ∧ i = 0 := by
  have z : m*(r-1) = 0 := by grind
  have h := (Field.of_mul_eq_zero z).resolve_left n
  exact ⟨by grind,(Field.of_mul_eq_zero im.symm).resolve_left n⟩

def realPart (x y u v : R) := x*u-y*v
def imagPart (x y u v : R) := x*v+y*u

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem attenuation (x y u v : R) :
    realPart x y u v * realPart x y u v +
      imagPart x y u v * imagPart x y u v =
    (x*x+y*y)*(u*u+v*v) := by
  unfold realPart imagPart
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- g is the projected effective phase amplitude after any other copy
    or noise. Inversion of the controlled marker leaves this factor. -/
theorem reversal (m g s : R) :
    signal 1 g s - signal m g s = s*g*(1-m)/2 ∧
    signal m 0 s = 1/2 ∧ signal 1 0 s = 1/2 ∧
    signal 0 g s = 1/2 ∧ signal 1 g s = (1+s*g)/2 := by
  unfold signal
  grind

theorem noise (m g s : R) : (signal m g s + signal m (-g) s)/2 = 1/2 := by
  unfold signal
  grind

/-- A fixed detector sign, two arbitrary records of a later test.
    Equal total mass need not imply equal selected coincidences. -/
theorem selection (a : R) :
    sorted 0 a 1 1 - sorted 0 a 1 (-1) = a/2 ∧
    sorted 0 a 1 1 + sorted 0 a 1 (-1) = 1/2 := by
  unfold sorted
  grind

section Reuse

/-- The first ideal sign has mean x±y on two equally weighted
    rotation eigenmodes. The second has mean z±w. -/
def bit (x s : R) := (1+s*x)/2
def reuse (x y z w s t : R) :=
  (bit (x+y) s * bit (z+w) t + bit (x-y) s * bit (z-w) t)/2
def fresh (x z s t : R) := bit x s * bit z t

theorem replacement (x y z w s t : R) :
    (bit (x+y) s+bit (x-y) s)/2 * ((bit (z+w) t+bit (z-w) t)/2) =
      fresh x z s t := by
  unfold fresh bit
  grind

theorem history (x y z w s t : R) :
    reuse x y z w s t = fresh x z s t + s*t*y*w/4 := by
  unfold reuse fresh bit
  grind

theorem marginals (x y z w s t : R) :
    reuse x y z w s 1 + reuse x y z w s (-1) = bit x s ∧
    reuse x y z w 1 t + reuse x y z w (-1) t = bit z t ∧
    fresh x z s 1 + fresh x z s (-1) = bit x s ∧
    fresh x z 1 t + fresh x z (-1) t = bit z t := by
  unfold reuse fresh bit
  grind

theorem agreements (x y z w : R) :
    reuse x y z w 1 1 + reuse x y z w (-1) (-1) = (1+x*z+y*w)/2 ∧
    fresh x z 1 1 + fresh x z (-1) (-1) = (1+x*z)/2 := by
  unfold reuse fresh bit
  grind

/-- A bounded score on all four sign cells, ordered ++,+-,-+,--. -/
def score (f : R → R → R) (a b c d : R) :=
  f 1 1*a + f 1 (-1)*b + f (-1) 1*c + f (-1) (-1)*d

theorem distance {x y z w e : R} :
    (∀ a b c d : R, 0 ≤ a → a ≤ 1 → 0 ≤ b → b ≤ 1 → 0 ≤ c → c ≤ 1 →
      0 ≤ d → d ≤ 1 → score (reuse x y z w) a b c d ≤ score (fresh x z) a b c d+e)
      ↔ y*w ≤ 2*e ∧ -(y*w) ≤ 2*e := by
  have shift : ∀ a b c d, score (reuse x y z w) a b c d =
      score (fresh x z) a b c d + y*w*(a-b-c+d)/4 := by
    intro a b c d
    unfold score
    rw [history,history,history,history]
    grind
  constructor
  · intro h
    have l := h 1 0 0 1 (by grind) (by grind) (by grind) (by grind)
      (by grind) (by grind) (by grind) (by grind)
    have r := h 0 1 1 0 (by grind) (by grind) (by grind) (by grind)
      (by grind) (by grind) (by grind) (by grind)
    rw [shift] at l r
    grind
  · rintro ⟨up,lo⟩ a b c d na ua nb ub nc uc nd ud
    rw [shift]
    by_cases k : 0 ≤ y*w
    · have := mul_le_mul_of_nonneg_left (show a-b-c+d ≤ 2 by grind) k
      grind
    · have := mul_le_mul_of_nonpos_left (show -2 ≤ a-b-c+d by grind)
        (show y*w ≤ 0 by grind)
      grind

theorem heldOut {y : R} (cal : y*y = 12/25) :
    reuse (3/10) y (3/10) y 1 1 + reuse (3/10) y (3/10) y (-1) (-1) = 157/200 ∧
    fresh (R := R) (3/10) (3/10) 1 1 + fresh (3/10) (3/10) (-1) (-1) = 109/200 := by
  obtain ⟨f,g⟩ := agreements (3/10) y (3/10) y
  rw [f,g,cal]
  grind

end Reuse

/-- Drop one group after locking the signal and change its apparent
    unsorted mass. The total error is exactly the omitted joint mass. -/
theorem omission (m a s : R) : signal m a s - sorted m a s 1 = sorted m a s (-1) := by
  have h := (groups m a s 1).2.2
  grind

/-- Squared amplitude of one resolved cell after the balanced mixer. -/
theorem born {x y z w a b s : R} (unit : a*a+b*b = 1) (sign : s*s = 1) :
    let re := (x+s*(a*z-b*w))/2
    let im := (y+s*(a*w+b*z))/2
    re*re+im*im = joint (x*x+y*y) (z*z+w*w) (x*z+y*w) (x*w-y*z) a b s := by
  dsimp only
  have f := congrArg (fun r => r*(z*z+w*w)) unit
  have g := congrArg (fun r => r*((a*z-b*w)*(a*z-b*w)+(a*w+b*z)*(a*w+b*z))) sign
  unfold joint
  grind

/-- One surviving product record with overlap r+it. The original
    overlap m is removed by a successful local inverse. -/
theorem copy (m r t a b s : R) :
    joint 1 1 (m*r) (m*t) a b s = signal m (a*r-b*t) s ∧
    joint 1 1 r t a b s = signal 1 (a*r-b*t) s ∧
    joint 1 1 0 0 a b s = 1/2 := by
  unfold signal joint
  grind

def intensity (x y z w a b s : R) :=
  let re := (x+s*(a*z-b*w))/2
  let im := (y+s*(a*w+b*z))/2
  re*re+im*im

/-- Sum over a common refinement of one marker effect. A phase
    difference or a sign choice is common to all resolved cells. -/
theorem assemble (xs : List X) (x y z w : X → R) {a b s : R}
    (unit : a*a+b*b = 1) (sign : s*s = 1) :
    total (fun i => intensity (x i) (y i) (z i) (w i) a b s) xs =
      joint (total (fun i => x i*x i+y i*y i) xs)
            (total (fun i => z i*z i+w i*w i) xs)
            (total (fun i => x i*z i+y i*w i) xs)
            (total (fun i => x i*w i-y i*z i) xs) a b s := by
  rw [← addCells]
  apply congrArg (fun f => total f xs)
  funext i
  exact born unit sign

theorem bothPorts {xs : List X} {p q u v : X → R} {m : R}
    (complete : Complete xs p q u v m) (a b : R) :
    total (fun x => joint (p x) (q x) (u x) (v x) a b 1) xs +
    total (fun x => joint (p x) (q x) (u x) (v x) a b (-1)) xs = 1 := by
  rw [unsorted complete,unsorted complete]
  unfold signal
  grind

#check total
#print axioms total
#check joint
#print axioms joint
#check signal
#print axioms signal
#check Complete
#print axioms Complete
#check square
#print axioms square
#check positive
#print axioms positive
#check markerLaw
#print axioms markerLaw
#check addCells
#print axioms addCells
#check unsorted
#print axioms unsorted
#check average
#print axioms average
#check delayed
#print axioms delayed
#check direct
#print axioms direct
#check undo
#print axioms undo
#check weight
#print axioms weight
#check sorted
#print axioms sorted
#check sorting
#print axioms sorting
#check groups
#print axioms groups
#check populated
#print axioms populated
#check nullGroup
#print axioms nullGroup
#check preserve
#print axioms preserve
#check realPart
#print axioms realPart
#check imagPart
#print axioms imagPart
#check attenuation
#print axioms attenuation
#check reversal
#print axioms reversal
#check noise
#print axioms noise
#check selection
#print axioms selection
#check bit
#print axioms bit
#check reuse
#print axioms reuse
#check fresh
#print axioms fresh
#check replacement
#print axioms replacement
#check history
#print axioms history
#check marginals
#print axioms marginals
#check agreements
#print axioms agreements
#check score
#print axioms score
#check distance
#print axioms distance
#check heldOut
#print axioms heldOut
#check omission
#print axioms omission
#check born
#print axioms born
#check copy
#print axioms copy
#check intensity
#print axioms intensity
#check assemble
#print axioms assemble
#check bothPorts
#print axioms bothPorts

end DelayedRead
