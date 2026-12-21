import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Two affine joint services share the entire (first sign, marker) law.
   No first-sign calibration is assumed. On a fixed row, write the
   chosen analyzer coordinate first and the unused horizontal second. -/
namespace CompatibleRecords

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {I : Type}

def ball (x y z : R) := x*x+y*y+z*z ≤ 1

def effect (a b c d : R) := ∀ x y z, ball x y z → 0 ≤ a+b*x+c*y+d*z

/-- X is the terminal-sign weighted slope on the analyzer coordinate.
    The positive terminal cell has coefficients p,u,v,w. -/
def splitRow (a b c d X : R) :=
  ∃ p u v w, effect p u v w ∧ effect (a-p) (b-u) (c-v) (d-w) ∧ X=2*u-b

theorem reflect {a b c d X : R} (h : splitRow a b c d X) : effect a X c d := by
  obtain ⟨p,u,v,w,k,l,r⟩ := h
  intro x y z q
  have i := k x y z q
  have j := l (-x) y z (by unfold ball at *; grind)
  rw [r]
  grind

theorem atCenter {a b c d : R} (h : effect a b c d) : 0 ≤ a := by
  have := h 0 0 0 (by unfold ball; grind)
  grind

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem dual {a b c d : R} (h : effect a b c d) (x y z : R) :
    2*(b*x+c*y+d*z) ≤ a*(1+x*x+y*y+z*z) := by
  let m := 1+x*x+y*y+z*z
  have hm : 0 < m := by
    have i := square x
    have j := square y
    have k := square z
    unfold m
    grind
  let f := fun t => -2*t/m
  have scale (t : R) : m*f t= -2*t := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt hm)
  have u : ball (f x) (f y) (f z) := by
    unfold ball
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (mul_pos hm hm)).mp
    calc
      _ = m*f x*(m*f x)+m*f y*(m*f y)+m*f z*(m*f z) := by grind
      _ ≤ m*m*1 := by
        rw [scale,scale,scale]
        have := square (1-x*x-y*y-z*z)
        unfold m
        grind
  have k := mul_nonneg (show 0 ≤ m by grind) (h _ _ _ u)
  have id : m*(a+b*f x+c*f y+d*f z)=m*a-2*(b*x+c*y+d*z) := by
    calc
      _ = m*a+b*(m*f x)+c*(m*f y)+d*(m*f z) := by grind
      _ = _ := by rw [scale,scale,scale]; grind
  change 2*(b*x+c*y+d*z) ≤ a*m
  grind

/-- q is an arbitrary reference probability. Q is an actual randomized event. -/
theorem variance {Q : R} (h : 0 ≤ Q ∧ Q ≤ 1) (q : R) :
    (Q-q)*(Q-q) ≤ 1/4+(1-2*q)*(Q-q) := by
  have i := mul_nonneg h.1 (show 0 ≤ 1-Q by grind)
  have j := square (q-1/2)
  grind

theorem rowBound {a X y z Q s : R} (h : effect a X y z) (sig : s*s=1)
    (p : 0 ≤ Q ∧ Q ≤ 1) (b c u v q : R) :
    2*c*X + 8*u*((Q-q)*y) + 2*b*s*z + 8*v*((Q-q)*z) ≤
    (1+c*c+b*b+4*(u*u+v*v))*a +
      (16*(u*u+v*v)*(1-2*q)+8*b*s*v)*((Q-q)*a) := by
  have i := dual h c (4*u*(Q-q)) (b*s+4*v*(Q-q))
  have m := square u
  have n := square v
  have k := mul_nonneg (show 0 ≤ u*u+v*v by grind) (atCenter h)
  have l := mul_le_mul_of_nonneg_right (variance p q) k
  have r := congrArg (fun x => x*(a*b*b)) sig
  grind

def total (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: tail => f i + total tail f

def sum (xs : List I) (A : Bool → I → R) := total xs (A true)+total xs (A false)

def contrast (xs : List I) (A : Bool → I → R) := total xs (A true)-total xs (A false)

def event (Q : Bool → I → R) := ∀ s i, 0 ≤ Q s i ∧ Q s i ≤ 1

/-- At zero input, the conditional event probability given the sign.
    No actually observed sign probability occurs in the denominator. -/
def reference (xs : List I) (A Q : Bool → I → R) (s : Bool) :=
  total xs (fun i => Q s i*A s i) / total xs (A s)

def centered (xs : List I) (A Q : Bool → I → R) (s : Bool) (i : I) :=
  Q s i-reference xs A Q s

def slope (xs : List I) (A Q B : Bool → I → R) :=
  sum xs (fun s i => centered xs A Q s i * B s i)

theorem weighted (A Q : I → R) (n : ∀ i, 0 ≤ A i) (k : ∀ i, 0 ≤ Q i ∧ Q i ≤ 1)
    (xs : List I) : 0 ≤ total xs (fun i => Q i*A i) ∧ total xs (fun i => Q i*A i) ≤ total xs A := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have a := mul_nonneg (k i).1 (n i)
    have b := mul_le_mul_of_nonneg_right (k i).2 (n i)
    simp only [total]
    grind

theorem recenter (A Q : I → R) (q : R) (xs : List I) :
    total xs (fun i => (Q i-q)*A i)=total xs (fun i => Q i*A i)-q*total xs A := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih => simp only [total]; grind

variable {A X Y Z U V Q : Bool → I → R}

theorem zeroMean (n : ∀ s i, 0 ≤ A s i) (k : event Q) (xs : List I) (s : Bool) :
    total xs (fun i => centered xs A Q s i * A s i)=0 := by
  unfold centered
  rw [recenter]
  unfold reference
  by_cases z : total xs (A s)=0
  · have i := weighted (A s) (Q s) (n s) (k s) xs
    rw [z]
    grind
  · rw [Field.div_mul_cancel z]
    grind

theorem pool (A X Y Z Q : I → R) {s : R} (sig : s*s=1)
    (h : ∀ i, effect (A i) (X i) (Y i) (Z i)) (k : ∀ i, 0 ≤ Q i ∧ Q i ≤ 1)
    (b c u v q : R) (xs : List I) :
    2*c*total xs X + 8*u*total xs (fun i => (Q i-q)*Y i) +
      2*b*s*total xs Z + 8*v*total xs (fun i => (Q i-q)*Z i) ≤
    (1+c*c+b*b+4*(u*u+v*v))*total xs A +
      (16*(u*u+v*v)*(1-2*q)+8*b*s*v)*total xs (fun i => (Q i-q)*A i) := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have r := rowBound (h i) sig (k i) b c u v q
    simp only [total]
    grind

theorem singleAxis (xs : List I)
    (h : ∀ s i, effect (A s i) (X s i) (Y s i) (Z s i))
    (mass : sum xs A=1) (k : event Q) :
    let u := slope xs A Q Y
    let v := slope xs A Q Z
    let c := sum xs X
    let b := contrast xs Z
    4*(u*u+v*v) ≤ 1-c*c-b*b := by
  intro u v c b
  have n := fun s i => atCenter (h s i)
  have r (s : Bool) (t : R) (ht : t*t=1) :
      2*c*total xs (X s) + 8*u*total xs (fun i => centered xs A Q s i*Y s i) +
      2*b*t*total xs (Z s) + 8*v*total xs (fun i => centered xs A Q s i*Z s i) ≤
      (1+c*c+b*b+4*(u*u+v*v))*total xs (A s) := by
    have m := pool _ _ _ _ _ ht (h s) (k s) b c u v (reference xs A Q s) xs
    have j := zeroMean n k xs s
    unfold centered at j ⊢
    rw [j] at m
    grind
  have p := r true 1 (by grind)
  have q := r false (-1) (by grind)
  have m := congrArg (fun z => (1+c*c+b*b+4*(u*u+v*v))*z) mass
  unfold u v c b slope sum contrast at *
  grind

/-- The two splits have common intercepts A and slopes X,Y,Z.
    U,V are the sign-weighted terminal slopes for the respective choices. -/
def compatible (A X Y Z U V : Bool → I → R) :=
  ∀ s i, splitRow (A s i) (X s i) (Y s i) (Z s i) (U s i) ∧
         splitRow (A s i) (Y s i) (X s i) (Z s i) (V s i)

def row (A X Y Z : Bool → I → R) (x y z : R) (s : Bool) (i : I) :=
  A s i+X s i*x+Y s i*y+Z s i*z

/-- Difference of the actual event rate from a simulation that keeps the
    actual first sign and uses its zero-input conditional marker law. -/
def error (xs : List I) (A X Y Z Q : Bool → I → R) (x y z : R) :=
  sum xs (fun s i => Q s i*row A X Y Z x y z s i) -
  (reference xs A Q true*total xs (row A X Y Z x y z true) +
   reference xs A Q false*total xs (row A X Y Z x y z false))

theorem expand (xs : List I) (a f g h q : I → R) (p x y z : R) :
    total xs (fun i => q i*(a i+f i*x+g i*y+h i*z)) -
      p*total xs (fun i => a i+f i*x+g i*y+h i*z) =
    total xs (fun i => (q i-p)*a i) + x*total xs (fun i => (q i-p)*f i) +
      y*total xs (fun i => (q i-p)*g i) + z*total xs (fun i => (q i-p)*h i) := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih => simp only [total]; grind

theorem linearError (xs : List I) (h : compatible A X Y Z U V) (e : event Q) (x y z : R) :
    error xs A X Y Z Q x y z =
    x*slope xs A Q X+y*slope xs A Q Y+z*slope xs A Q Z := by
  have n := fun s i => atCenter (reflect (h s i).1)
  have k (s : Bool) := expand xs (A s) (X s) (Y s) (Z s) (Q s) (reference xs A Q s) x y z
  have a := k true
  have b := k false
  have i := zeroMean n e xs true
  have j := zeroMean n e xs false
  unfold centered at i j
  rw [i] at a
  rw [j] at b
  unfold error row slope centered sum
  grind

theorem perpendicular (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (e : event Q) :
    let i := slope xs A Q X
    let j := slope xs A Q Y
    let k := slope xs A Q Z
    let b := contrast xs Z
    4*(j*j+k*k) ≤ 1-sum xs U*sum xs U-b*b ∧
    4*(i*i+k*k) ≤ 1-sum xs V*sum xs V-b*b :=
  ⟨singleAxis xs (fun s i => reflect (h s i).1) mass e,
   singleAxis xs (fun s i => reflect (h s i).2) mass e⟩

theorem projection (x y z i j k : R) :
    (x*i+y*j+z*k)*(x*i+y*j+z*k) ≤ (x*x+y*y+z*z/2)*(i*i+j*j+2*k*k) := by
  have a := square (x*j-y*i)
  have b := square (2*x*k-z*i)
  have c := square (2*y*k-z*j)
  grind

def loss (xs : List I) (Z U V : Bool → I → R) :=
  2-sum xs U*sum xs U-sum xs V*sum xs V-2*contrast xs Z*contrast xs Z

theorem combined (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (e : event Q) (x y z : R) :
    let D := error xs A X Y Z Q x y z
    0 ≤ loss xs Z U V ∧ 4*D*D ≤ (x*x+y*y+z*z/2)*loss xs Z U V := by
  dsimp only
  rw [linearError xs h e]
  let i := slope xs A Q X
  let j := slope xs A Q Y
  let k := slope xs A Q Z
  have b : 4*(i*i+j*j+2*k*k) ≤ loss xs Z U V := by
    obtain ⟨a,b⟩ := perpendicular xs h mass e
    unfold loss i j k
    grind
  have n : 0 ≤ x*x+y*y+z*z/2 := by
    have a := square x
    have c := square y
    have d := square z
    grind
  have l := mul_le_mul_of_nonneg_left b n
  have p := projection x y z i j k
  have a := square i
  have c := square j
  have d := square k
  change 0 ≤ loss xs Z U V ∧ 4*(x*i+y*j+z*k)*(x*i+y*j+z*k) ≤ _
  grind

theorem uniform (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (e : event Q) {x y z : R} (p : ball x y z) :
    let D := error xs A X Y Z Q x y z
    4*D*D ≤ loss xs Z U V := by
  obtain ⟨a,b⟩ := combined xs h mass e x y z
  have j := square z
  unfold ball at p
  have c := mul_le_mul_of_nonneg_right (show x*x+y*y+z*z/2 ≤ 1 by grind) a
  dsimp only
  grind

theorem exactSimulation (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (tight : loss xs Z U V=0) (e : event Q) (x y z : R) :
    error xs A X Y Z Q x y z=0 := by
  let D := error xs A X Y Z Q x y z
  have p : 4*D*D ≤ (x*x+y*y+z*z/2)*loss xs Z U V := (combined xs h mass e x y z).2
  rw [tight] at p
  change D=0
  by_cases u : 0 < D
  · have := mul_pos u u
    grind
  · by_cases v : 0 < -D
    · have := mul_pos v v
      grind
    · grind

theorem deficit {d g : R} (p : d*d+g*g=1) (xs : List I) (Z U V : Bool → I → R) :
    let b := contrast xs Z
    let c := sum xs U
    let f := sum xs V
    let Dx := 1-g*b-d*c
    let Dy := 1-g*b-d*f
    loss xs Z U V = 2*(Dx+Dy) - 2*(b-g)*(b-g) - (c-d)*(c-d) - (f-d)*(f-d) := by
  dsimp only
  unfold loss
  grind

theorem marginal {a b c d T : R} (k : splitRow a b c d T) : effect a b c d := by
  obtain ⟨p,u,v,w,l,m,_⟩ := k
  intro x y z u
  have i := l x y z u
  have j := m x y z u
  grind

theorem rotated {a b c d f g : R} (k : effect a b c d) (p : f*f+g*g ≤ 1) :
    effect a 0 (f*b+g*c) d := by
  intro x y z u
  have i := square x
  have j := mul_le_mul_of_nonneg_right p (square y)
  have q := k (f*y) (g*y) z (by unfold ball at *; grind)
  grind

def mix (f g : R) (X Y : Bool → I → R) (s : Bool) (i : I) := f*X s i+g*Y s i

theorem slopeMix (xs : List I) (f g : R) (A Q X Y : Bool → I → R) :
    slope xs A Q (mix f g X Y)=f*slope xs A Q X+g*slope xs A Q Y := by
  have branch (s : Bool) (ys : List I) :
      total ys (fun i => centered xs A Q s i*mix f g X Y s i) =
      f*total ys (fun i => centered xs A Q s i*X s i) +
      g*total ys (fun i => centered xs A Q s i*Y s i) := by
    induction ys with
    | nil => simp only [total]; grind
    | cons i ys ih =>
      simp only [total,mix] at *
      grind
  unfold slope sum
  rw [branch,branch]
  grind

/-- The first-sign bound for a horizontal direction (f,g),
    horizontal scale r and vertical coordinate z. -/
theorem firstCap (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (e : event Q) {f g r z : R} (n : f*f+g*g ≤ 1) (p : r*r+z*z ≤ 1) :
    let D := error xs A X Y Z Q (r*f) (r*g) z
    4*D*D ≤ 1-contrast xs Z*contrast xs Z := by
  have k : ∀ s i, effect (A s i) 0 (mix f g X Y s i) (Z s i) :=
    fun s i => rotated (marginal (h s i).1) n
  have b := singleAxis (X := fun _ _ => 0) xs k mass e
  dsimp only at b
  let j := slope xs A Q (mix f g X Y)
  let w := slope xs A Q Z
  have l := square (sum xs (fun _ _ => (0:R)))
  have t := mul_le_mul_of_nonneg_right p (show 0 ≤ j*j+w*w by
    have a := square j
    have c := square w
    grind)
  have a := square (r*w-z*j)
  have u : 4*(r*j+z*w)*(r*j+z*w) ≤ 1-contrast xs Z*contrast xs Z := by
    unfold j w at *
    grind
  dsimp only
  rw [linearError xs h e]
  unfold j w at u
  rw [slopeMix] at u
  grind

theorem ratio {x y : R} (p : x*x ≤ y*y) : ∃ f, -1 ≤ f ∧ f ≤ 1 ∧ x=y*f := by
  by_cases n : y=0
  · rw [n] at p ⊢
    have z : x=0 := by
      by_cases h : 0 < x
      · have := mul_pos h h
        grind
      · by_cases v : 0 < -x
        · have := mul_pos v v
          grind
        · grind
    exact ⟨0,by grind,by grind,by grind⟩
  · let f := x/y
    have e : y*f=x := by
      rw [CommSemiring.mul_comm]
      exact Field.div_mul_cancel n
    have h : 0 < y*y := by
      by_cases z : 0 < y
      · exact mul_pos z z
      · have v : 0 < -y := by grind
        have := mul_pos v v
        grind
    have b : f*f ≤ 1 := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
      rw [← e] at p
      grind
    have i := square (f-1)
    have j := square (f+1)
    exact ⟨f,by grind,by grind,e.symm⟩

theorem scaledEffect {x y z a : R} (p : ball x y z) (k : 0 ≤ a) : effect a (a*x) (a*y) (a*z) := by
  intro u v w n
  have i := square (u+x)
  have j := square (v+y)
  have l := square (w+z)
  have h : 0 ≤ 1+x*u+y*v+z*w := by unfold ball at *; grind
  have := mul_nonneg k h
  grind

/-- Exact row construction. A zero slope needs no division. -/
theorem makeSplit {x y z t : R} (p : ball x y z) (q : ball t y z) :
    splitRow (1/4) (x/4) (y/4) (z/4) (t/4) := by
  by_cases h : x*x ≤ t*t
  · obtain ⟨f,l,m,v⟩ := ratio h
    let a := (1+f)/8
    let b := (1-f)/8
    have i := scaledEffect q (show 0 ≤ a by unfold a; grind)
    have j := scaledEffect (x := -t) (y := y) (z := z) (by unfold ball at *; grind)
      (show 0 ≤ b by unfold b; grind)
    refine ⟨a,a*t,a*y,a*z,i,?_,?_⟩
    · have k : 1/4-a=b := by unfold a b; grind
      rw [k,show x/4-a*t=b*(-t) by unfold a b; grind,
         show y/4-a*y=b*y by unfold a b; grind,show z/4-a*z=b*z by unfold a b; grind]
      exact j
    · unfold a
      grind
  · obtain ⟨f,l,m,v⟩ := ratio (x := t) (y := x) (by grind)
    let a := (1+f)/8
    let b := (1-f)/8
    have i := scaledEffect p (show 0 ≤ a by unfold a; grind)
    have j := scaledEffect p (show 0 ≤ b by unfold b; grind)
    refine ⟨a,a*x,a*y,a*z,i,?_,?_⟩
    · have k : 1/4-a=b := by unfold a b; grind
      rw [k,show x/4-a*x=b*x by unfold a b; grind,
         show y/4-a*y=b*y by unfold a b; grind,show z/4-a*z=b*z by unfold a b; grind]
      exact j
    · unfold a
      grind

def roots (R : Type) [Field R] [LE R] := ∀ a : R, 0 ≤ a → ∃ b, 0 ≤ b ∧ b*b=a

theorem direction {x y r : R} (p : r*r=x*x+y*y) :
    ∃ f g, f*f+g*g ≤ 1 ∧ r*f=x ∧ r*g=y ∧ x*f+y*g=r := by
  by_cases n : r=0
  · have a := square x
    have b := square y
    have ux : x=0 := by
      by_cases h : 0 < x
      · have := mul_pos h h
        grind
      · by_cases h : 0 < -x
        · have := mul_pos h h
          grind
        · grind
    have uy : y=0 := by
      by_cases h : 0 < y
      · have := mul_pos h h
        grind
      · by_cases h : 0 < -y
        · have := mul_pos h h
          grind
        · grind
    exact ⟨0,0,by grind,by grind,by grind,by grind⟩
  · let f := x/r
    let g := y/r
    have a : r*f=x := by rw [CommSemiring.mul_comm]; exact Field.div_mul_cancel n
    have b : r*g=y := by rw [CommSemiring.mul_comm]; exact Field.div_mul_cancel n
    have pos : 0 < r*r := by
      by_cases h : 0 < r
      · exact mul_pos h h
      · have t : 0 < -r := by grind
        have := mul_pos t t
        grind
    have k : f*f+g*g=1 := by
      rw [← a,← b] at p
      have i := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
        (show r*r*(f*f+g*g) ≤ r*r*1 by grind)
      have j := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
        (show r*r*1 ≤ r*r*(f*f+g*g) by grind)
      grind
    have j := congrArg (fun z => r*z) k
    exact ⟨f,g,by grind,a,b,by rw [← a,← b]; grind⟩

/-- Both bounds for every event and input. -/
theorem caps (sq : roots R) (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (e : event Q) {x y z : R} (n : ball x y z) :
    let D := error xs A X Y Z Q x y z
    4*D*D ≤ 1-contrast xs Z*contrast xs Z ∧ 4*D*D ≤ loss xs Z U V := by
  obtain ⟨r,_,p⟩ := sq (x*x+y*y) (by have := square x; have := square y; grind)
  obtain ⟨f,g,d,i,j,_⟩ := direction p
  have k := firstCap xs h mass e d (r := r) (z := z) (by unfold ball at n; grind)
  rw [i,j] at k
  exact ⟨k,uniform xs h mass e n⟩

/- Binary construction. The first sign is s and the marker is i.
   Constant arrays use the same value at each of the four indices. -/
def fixed (u : R) (_ _ : Bool) := u/4

def horizontal (h : R) (_ i : Bool) := (if i then h else -h)/4

def vertical (b : R) (s _ : Bool) := (if s then b else -b)/4

def markers := [true,false]

def readMarker (R : Type) [Field R] (_ i : Bool) : R := if i then 1 else 0

def limits (b c d r : R) :=
  0 ≤ r ∧ r*r ≤ 1-b*b ∧ r*r ≤ 2-2*b*b-c*c-d*d ∧
    (r*r=1-b*b ∨ r*r=2-2*b*b-c*c-d*d)

theorem allocation (sq : roots R) {b c d : R} (x : b*b+c*c ≤ 1) (y : b*b+d*d ≤ 1) :
    ∃ h k r, ball h k b ∧ ball c k b ∧ ball d h b ∧ r*r=h*h+k*k ∧ limits b c d r := by
  obtain ⟨h,_,p⟩ := sq (1-b*b-d*d) (by grind)
  by_cases m : d*d ≤ 1-b*b-c*c
  · obtain ⟨r,l,t⟩ := sq (h*h+d*d) (by have := square h; have := square d; grind)
    refine ⟨h,d,r,?_,?_,?_,t,l,?_,?_,Or.inl ?_⟩ <;> try unfold ball
    all_goals grind
  · obtain ⟨k,_,v⟩ := sq (1-b*b-c*c) (by grind)
    obtain ⟨r,l,t⟩ := sq (h*h+k*k) (by have := square h; have := square k; grind)
    refine ⟨h,k,r,?_,?_,?_,t,l,?_,?_,Or.inr ?_⟩ <;> try unfold ball
    all_goals grind

theorem binary {b c d h k : R} (p : ball h k b) (q : ball c k b) (n : ball d h b) :
    compatible (fixed 1) (horizontal h) (horizontal k) (vertical b) (fixed c) (fixed d) := by
  intro s i
  unfold horizontal vertical fixed
  constructor
  · apply makeSplit <;> unfold ball at * <;> split <;> split <;> grind
  · apply makeSplit <;> unfold ball at * <;> split <;> split <;> grind

theorem binaryScores (b c d h k : R) :
    sum markers (fixed (1:R))=1 ∧
    sum markers (horizontal h)=0 ∧ sum markers (horizontal k)=0 ∧ sum markers (vertical b)=0 ∧
    contrast markers (vertical b)=b ∧ sum markers (fixed c)=c ∧ sum markers (fixed d)=d ∧
    loss markers (vertical b) (fixed c) (fixed d)=2-2*b*b-c*c-d*d := by
  simp only [loss,sum,contrast,total,markers,fixed,horizontal,vertical,if_true,
    Bool.false_eq_true,if_false]
  grind

def rate (b h k x y : R) :=
  sum markers (fun s i => readMarker R s i *
    row (fixed 1) (horizontal h) (horizontal k) (vertical b) x y 0 s i)

theorem binaryRates (b h k x y : R) :
    (∀ s, total markers (row (fixed 1) (horizontal h) (horizontal k) (vertical b) x y 0 s)=1/2) ∧
    rate b h k x y=(1+h*x+k*y)/2 ∧
    error markers (fixed 1) (horizontal h) (horizontal k) (vertical b) (readMarker R) x y 0 =
      (h*x+k*y)/2 := by
  simp only [error,rate,reference,sum,total,markers,row,fixed,horizontal,vertical,readMarker,
    if_true,Bool.false_eq_true,if_false]
  grind

theorem unavoidable (b h k x y r : R) (eq : h*x+k*y=r) (P : R) :
    let i := rate b h k x y-P
    let j := rate b h k (-x) (-y)-P
    r*r ≤ 4*i*i ∨ r*r ≤ 4*j*j := by
  dsimp only
  rw [(binaryRates b h k x y).2.1,(binaryRates b h k (-x) (-y)).2.1]
  rw [← eq]
  have := square (1-2*P)
  grind

theorem attainment (sq : roots R) {b c d : R} (u : b*b+c*c ≤ 1) (v : b*b+d*d ≤ 1) :
    ∃ h k r x y,
      compatible (fixed 1) (horizontal h) (horizontal k) (vertical b) (fixed c) (fixed d) ∧
      limits b c d r ∧ ball x y 0 ∧ ball (-x) (-y) 0 ∧ event (readMarker R) ∧
      error markers (fixed 1) (horizontal h) (horizontal k) (vertical b) (readMarker R) x y 0=r/2 ∧
      ∀ P, r*r ≤ 4*(rate b h k x y-P)*(rate b h k x y-P) ∨
           r*r ≤ 4*(rate b h k (-x) (-y)-P)*(rate b h k (-x) (-y)-P) := by
  obtain ⟨h,k,r,p,q,n,z,l⟩ := allocation sq u v
  obtain ⟨x,y,m,_,_,i⟩ := direction z
  refine ⟨h,k,r,x,y,binary p q n,l,?_,?_,?_,?_,unavoidable b h k x y r i⟩
  · unfold ball; grind
  · unfold ball; grind
  · intro s j; unfold readMarker; split <;> grind
  · rw [(binaryRates b h k x y).2.2,i]

theorem feasibleScores (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1) :
    let b := contrast xs Z
    b*b+sum xs U*sum xs U ≤ 1 ∧ b*b+sum xs V*sum xs V ≤ 1 := by
  let Q := fun (_ : Bool) (_ : I) => (0:R)
  obtain ⟨p,q⟩ := perpendicular xs h mass (Q := Q) (by intro s i; unfold Q; grind)
  have i := square (slope xs A Q X)
  have j := square (slope xs A Q Y)
  have k := square (slope xs A Q Z)
  dsimp only
  grind

theorem calibrated (b h k x y z : R) (s : Bool) :
    total markers (row (fixed 1) (horizontal h) (horizontal k) (vertical b) x y z s) =
      (1+(if s then b else -b)*z)/2 := by
  simp only [total,markers,row,fixed,horizontal,vertical,if_true,Bool.false_eq_true,if_false]
  grind

theorem reach (xs : List I) (h : compatible A X Y Z U V) (s : Bool)
    {x y z : R} (p : ball x y z) :
    0 ≤ total xs (row A X Y Z x y z s) ∧
    total xs (row A X Y Z x y z s) ≤ 2*total xs (A s) := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have k := marginal (h s i).1
    have a := k x y z p
    have b := k (-x) (-y) (-z) (by unfold ball at *; grind)
    simp only [total]
    unfold row at *
    grind

theorem divideSum (f g : I → R) (xs : List I) {d : R} (k : d ≠ 0) :
    total xs (fun i => g i*(f i/d))*d=total xs (fun i => g i*f i) := by
  induction xs with
  | nil => simp only [total]; grind
  | cons i xs ih =>
    have p : f i/d*d=f i := Field.div_mul_cancel k
    have b := congrArg (fun x => g i*x) p
    simp only [total]
    grind

variable [DecidableEq R]

/-- Use the pooled center law as a harmless fallback on a sign of zero mass. -/
def kernel (xs : List I) (A : Bool → I → R) (s : Bool) (i : I) :=
  if total xs (A s)=0 then A true i+A false i else A s i / total xs (A s)

theorem probabilityKernel (xs : List I) (h : compatible A X Y Z U V) (mass : sum xs A=1)
    (s : Bool) : total xs (kernel xs A s)=1 ∧ ∀ i, 0 ≤ kernel xs A s i := by
  have n (t : Bool) (i : I) := atCenter (reflect (h t i).1)
  have m : 0 ≤ total xs (A s) := by
    clear mass
    induction xs with
    | nil => simp only [total]; grind
    | cons i xs ih =>
      have q := n s i
      simp only [total]
      grind
  by_cases k : total xs (A s)=0
  · have j (ys : List I) : total ys (fun i => A true i+A false i)=sum ys A := by
      unfold sum
      induction ys with
      | nil => simp only [total]; grind
      | cons i ys ih => simp only [total]; grind
    unfold kernel
    simp only [if_pos k]
    refine ⟨(j xs).trans mass,?_⟩
    intro i
    have a := n true i
    have b := n false i
    grind
  · have pos : 0 < total xs (A s) := by grind
    unfold kernel
    simp only [if_neg k]
    constructor
    · have j (ys : List I) :
          total ys (fun i => A s i / total xs (A s))*total xs (A s)=total ys (A s) := by
        induction ys with
        | nil => simp only [total]; grind
        | cons i ys ih =>
          have p : A s i / total xs (A s)*total xs (A s)=A s i := Field.div_mul_cancel k
          simp only [total]
          grind
      have r := j xs
      have l := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
        (show total xs (A s)*1 ≤ total xs (A s)*total xs (fun i => A s i / total xs (A s)) by grind)
      have u := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
        (show total xs (A s)*total xs (fun i => A s i / total xs (A s)) ≤ total xs (A s)*1 by grind)
      grind
    · intro i
      have p : A s i / total xs (A s)*total xs (A s)=A s i := Field.div_mul_cancel k
      have u := n s i
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
      grind

theorem simulated (xs : List I) (h : compatible A X Y Z U V) (s : Bool)
    {x y z : R} (p : ball x y z) (Q : Bool → I → R) :
    total xs (fun i => Q s i * kernel xs A s i) * total xs (row A X Y Z x y z s) =
      reference xs A Q s * total xs (row A X Y Z x y z s) := by
  by_cases k : total xs (A s)=0
  · have n := reach xs h s p
    have v : total xs (row A X Y Z x y z s)=0 := by grind
    rw [v]
    grind
  · have pos : 0 < total xs (A s) := by have n := reach xs h s p; grind
    suffices j : total xs (fun i => Q s i * kernel xs A s i)=reference xs A Q s by rw [j]
    unfold kernel reference
    simp only [if_neg k]
    have i := divideSum (A s) (Q s) xs k
    let u := total xs (fun i => Q s i * (A s i/total xs (A s)))
    let v := total xs (fun i => Q s i*A s i)/total xs (A s)
    have j : v*total xs (A s)=total xs (fun i => Q s i*A s i) := Field.div_mul_cancel k
    have r : total xs (A s)*u=total xs (A s)*v := by unfold u; grind
    have l := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
      (show total xs (A s)*u ≤ total xs (A s)*v by grind)
    have m := (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
      (show total xs (A s)*v ≤ total xs (A s)*u by grind)
    change u=v
    grind

#check ball
#print axioms ball
#check effect
#print axioms effect
#check splitRow
#print axioms splitRow
#check reflect
#print axioms reflect
#check atCenter
#print axioms atCenter
#check square
#print axioms square
#check dual
#print axioms dual
#check variance
#print axioms variance
#check rowBound
#print axioms rowBound
#check total
#print axioms total
#check sum
#print axioms sum
#check contrast
#print axioms contrast
#check event
#print axioms event
#check reference
#print axioms reference
#check centered
#print axioms centered
#check slope
#print axioms slope
#check weighted
#print axioms weighted
#check recenter
#print axioms recenter
#check zeroMean
#print axioms zeroMean
#check pool
#print axioms pool
#check singleAxis
#print axioms singleAxis
#check compatible
#print axioms compatible
#check row
#print axioms row
#check error
#print axioms error
#check expand
#print axioms expand
#check linearError
#print axioms linearError
#check perpendicular
#print axioms perpendicular
#check projection
#print axioms projection
#check loss
#print axioms loss
#check combined
#print axioms combined
#check uniform
#print axioms uniform
#check exactSimulation
#print axioms exactSimulation
#check deficit
#print axioms deficit
#check marginal
#print axioms marginal
#check rotated
#print axioms rotated
#check mix
#print axioms mix
#check slopeMix
#print axioms slopeMix
#check firstCap
#print axioms firstCap
#check ratio
#print axioms ratio
#check scaledEffect
#print axioms scaledEffect
#check makeSplit
#print axioms makeSplit
#check roots
#print axioms roots
#check direction
#print axioms direction
#check caps
#print axioms caps
#check fixed
#print axioms fixed
#check horizontal
#print axioms horizontal
#check vertical
#print axioms vertical
#check markers
#print axioms markers
#check readMarker
#print axioms readMarker
#check limits
#print axioms limits
#check allocation
#print axioms allocation
#check binary
#print axioms binary
#check binaryScores
#print axioms binaryScores
#check rate
#print axioms rate
#check binaryRates
#print axioms binaryRates
#check unavoidable
#print axioms unavoidable
#check attainment
#print axioms attainment
#check feasibleScores
#print axioms feasibleScores
#check calibrated
#print axioms calibrated
#check reach
#print axioms reach
#check divideSum
#print axioms divideSum
#check kernel
#print axioms kernel
#check probabilityKernel
#print axioms probabilityKernel
#check simulated
#print axioms simulated

end CompatibleRecords
