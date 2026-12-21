import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A marker read may have arbitrarily many finite output cells,
   with unresolved coherent amplitudes inside each effect. -/
namespace PathVisibility

variable {R X : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def cone (a b c t : R) : Prop := 0 ≤ t ∧ a*a+b*b+c*c ≤ t*t
def gram (p q u v : R) : Prop := 0 ≤ p ∧ 0 ≤ q ∧ u*u+v*v ≤ p*q

theorem square (x : R) : 0 ≤ x*x := by
  by_cases n : 0 ≤ x
  · exact mul_nonneg n n
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem ofSquare {a b : R} (hb : 0 ≤ b) (h : a*a ≤ b*b) : a ≤ b := by
  by_cases k : a ≤ b
  · exact k
  · have := mul_pos (show 0 < a-b by grind) (show 0 < a+b by grind)
    grind

theorem cauchy (a b c x y z : R) :
    (a*x+b*y+c*z)*(a*x+b*y+c*z) ≤ (a*a+b*b+c*c)*(x*x+y*y+z*z) := by
  have f := square (a*y-b*x)
  have g := square (a*z-c*x)
  have h := square (b*z-c*y)
  grind

theorem inner {a b c t x y z r : R} (h : cone a b c t) (k : cone x y z r) :
    a*x+b*y+c*z ≤ t*r := by
  obtain ⟨nt,ht⟩ := h
  obtain ⟨nr,hr⟩ := k
  apply ofSquare (mul_nonneg nt nr)
  have h₁ := square x
  have h₂ := square y
  have h₃ := square z
  have l := mul_le_mul_of_nonneg_right ht (show 0 ≤ x*x+y*y+z*z by grind)
  have u := mul_le_mul_of_nonneg_left hr (square t)
  have p := cauchy a b c x y z
  grind

theorem add {a b c t x y z r : R} (h : cone a b c t) (k : cone x y z r) :
    cone (a+x) (b+y) (c+z) (t+r) := by
  have cross := inner h k
  unfold cone at *
  grind

def total (f : X → R) : List X → R
  | [] => 0
  | x :: xs => f x + total f xs

theorem collect (xs : List X) {a b c t : X → R}
    (h : ∀ x, cone (a x) (b x) (c x) (t x)) :
    cone (total a xs) (total b xs) (total c xs) (total t xs) := by
  induction xs with
  | nil => simp only [total,cone]; grind
  | cons x xs ih => exact add (h x) ih

/-- One complex amplitude pair (a+ib, c+id) with the first conjugated. -/
theorem resolved (a b c d : R) :
    gram (a*a+b*b) (c*c+d*d) (a*c+b*d) (a*d-b*c) := by
  have p := square a
  have q := square b
  have r := square c
  have s := square d
  unfold gram
  grind

theorem cell {p q u v : R} (h : gram p q u v) :
    cone (p-q) (2*u) (2*v) (p+q) := by
  unfold cone gram at *
  grind

/-- Coarse graining sums the path weights and the complex overlap,
    with a common partition on the two paths. -/
theorem coarse (xs : List X) {p q u v : X → R}
    (h : ∀ x, gram (p x) (q x) (u x) (v x)) :
    gram (total p xs) (total q xs) (total u xs) (total v xs) := by
  induction xs with
  | nil => simp only [total,gram]; grind
  | cons x xs ih =>
    have z := add (cell (h x)) (cell ih)
    have a := h x
    simp only [total]
    unfold cone at z
    unfold gram at *
    grind

/-- f is the probability of guessing path 0 after this cell. -/
theorem guess {p q u v f : R} (h : gram p q u v) (lo : 0 ≤ f) (hi : f ≤ 1) :
    cone ((2*f-1)*(p-q)) (2*u) (2*v) (p+q) := by
  have sq := square (p-q)
  have k := mul_nonneg (mul_nonneg lo (show 0 ≤ 1-f by grind)) sq
  have e := cell h
  unfold cone at *
  grind

theorem combine (xs : List X) (p q u v : X → R) :
    total (fun x => p x+q x) xs = total p xs+total q xs ∧
    total (fun x => 2*u x) xs = 2*total u xs ∧
    total (fun x => 2*v x) xs = 2*total v xs := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total]; grind

def bias (xs : List X) (p q f : X → R) :=
  total (fun x => (2*f x-1)*(p x-q x)) xs / 2

def success (xs : List X) (p q f : X → R) :=
  total (fun x => (p x*f x+q x*(1-f x))/2) xs

theorem guessing (xs : List X) (p q f : X → R) :
    2*success xs p q f = (total p xs+total q xs)/2 + bias xs p q f := by
  unfold success bias
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total]; grind

/-- Valid for every randomized marker decision on the same finite cells. -/
theorem bound {xs : List X} {p q u v f : X → R}
    (h : ∀ x, gram (p x) (q x) (u x) (v x))
    (hp : total p xs = 1) (hq : total q xs = 1)
    (ok : ∀ x, 0 ≤ f x ∧ f x ≤ 1) :
    bias xs p q f * bias xs p q f +
      total u xs*total u xs + total v xs*total v xs ≤ 1 := by
  have b := collect xs (fun x => guess (h x) (ok x).1 (ok x).2)
  obtain ⟨e,l,r⟩ := combine xs p q u v
  rw [e,l,r,hp,hq] at b
  unfold cone at b
  unfold bias
  grind

section Best
variable [DecidableLE R]

def better (p q : X → R) (x : X) : R := if p x ≤ q x then 0 else 1
def dist (xs : List X) (p q : X → R) :=
  total (fun x => if p x ≤ q x then q x-p x else p x-q x) xs / 2

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem best (xs : List X) (p q : X → R) :
    bias xs p q (better p q) = dist xs p q := by
  unfold bias dist
  have eq : (fun x => (2*better p q x-1)*(p x-q x)) =
      fun x => if p x ≤ q x then q x-p x else p x-q x := by
    funext x
    unfold better
    split <;> grind
  rw [eq]

theorem improves (xs : List X) (p q f : X → R)
    (ok : ∀ x, 0 ≤ f x ∧ f x ≤ 1) :
    success xs p q f ≤ success xs p q (better p q) := by
  unfold success
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    obtain ⟨l,r⟩ := ok x
    simp only [total]
    unfold better at *
    split
    · have := mul_le_mul_of_nonneg_right (show p x ≤ q x by assumption) l
      grind
    · have := mul_nonneg (show 0 ≤ p x-q x by grind) (show 0 ≤ 1-f x by grind)
      grind

/-- D is half-L1 on complete records. V may include attenuation. -/
theorem duality {xs : List X} {p q u v : X → R} {D V : R}
    (h : ∀ x, gram (p x) (q x) (u x) (v x))
    (hp : total p xs = 1) (hq : total q xs = 1)
    (record : D = dist xs p q)
    (fringe : V*V ≤ total u xs*total u xs + total v xs*total v xs) :
    D*D + V*V ≤ 1 ∧ 2*success xs p q (better p q) = 1+D := by
  have ok : ∀ x, 0 ≤ better p q x ∧ better p q x ≤ 1 := by
    intro x
    unfold better
    split <;> grind
  have b := bound h hp hq ok
  have g := guessing xs p q (better p q)
  rw [best, ← record] at b
  rw [hp,hq,best,← record] at g
  grind

end Best

/-- Opposite phases give opposite projections of the complex overlap.
    hi and lo bracket the scan and the opposite of each extremizer. -/
theorem scan {u v x y hi lo V : R} (phase : x*x+y*y ≤ 1)
    (peak : 2*hi = 1+u*x-v*y) (oppositeHi : lo ≤ 1-hi)
    (oppositeLo : 1-lo ≤ hi) (ratio : V*(hi+lo) = hi-lo) :
    hi+lo = 1 ∧ V*V ≤ u*u+v*v := by
  have sum : hi+lo = 1 := by grind
  rw [sum] at ratio
  have a := square u
  have b := square v
  have c := square (u*y+v*x)
  have d := mul_le_mul_of_nonneg_left phase (show 0 ≤ u*u+v*v by grind)
  have id : V = u*x-v*y := by grind
  rw [id]
  grind

/-- Robust correction from the two actual extrema. Neither a division
    by a lower estimate of their sum nor a finite scan is assumed. -/
theorem stable {H L V h l W e : R} (norm : H+L = 1) (ideal : V = H-L)
    (nh : 0 ≤ h) (nl : 0 ≤ l) (pos : 0 < h+l) (realized : W*(h+l) = h-l)
    (up : h ≤ H+e) (down : H ≤ h+e) (left : l ≤ L+e) (right : L ≤ l+e) :
    W ≤ V+2*e ∧ V ≤ W+2*e := by
  have hi : W ≤ 1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
    grind
  have lo : -1 ≤ W := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
    grind
  have a := mul_le_mul_of_nonneg_right up (show 0 ≤ 1-W by grind)
  have b := mul_le_mul_of_nonneg_right down (show 0 ≤ 1-W by grind)
  have c := mul_le_mul_of_nonneg_right left (show 0 ≤ 1+W by grind)
  have d := mul_le_mul_of_nonneg_right right (show 0 ≤ 1+W by grind)
  have z := congrArg (fun a => W*a) norm
  grind

theorem stabilitySharp {e : R} (n : 0 ≤ e) (u : e ≤ 1/2) :
    let h := 1/2+e
    let l := 1/2-e
    0 ≤ l ∧ l ≤ h ∧ h ≤ 1 ∧ h+l = 1 ∧ (2*e)*(h+l) = h-l := by
  dsimp only
  grind

/-- Two real symmetric cells. Swapping their path weights attains
    every point in the nonnegative quadrant of the unit circle. -/
theorem saturate {D V : R} (nd : 0 ≤ D) (ud : D ≤ 1) (circle : D*D+V*V = 1) :
    let r := (1+D)/2
    let s := (1-D)/2
    gram r s (V/2) 0 ∧ gram s r (V/2) 0 ∧ r+s = 1 ∧ s ≤ r ∧
      (r-s+(r-s))/2 = D ∧ V/2+V/2 = V ∧ D*D+V*V = 1 := by
  dsimp only
  unfold gram
  grind

/-- Propagate a uniform error over the actual comparison domain to
    both extrema. Each named witness must be in that same domain. -/
theorem extremum {f g : X → R} {e : R} (hi lo peak dip : X)
    (old : ∀ i, f lo ≤ f i ∧ f i ≤ f hi)
    (new : ∀ i, g dip ≤ g i ∧ g i ≤ g peak)
    (close : ∀ i, g i ≤ f i+e ∧ f i ≤ g i+e) :
    g peak ≤ f hi+e ∧ f hi ≤ g peak+e ∧ g dip ≤ f lo+e ∧ f lo ≤ g dip+e := by
  have u := old peak
  have v := old dip
  have x := new hi
  have y := new lo
  have a := close peak
  have b := close dip
  have c := close hi
  have d := close lo
  grind

/-- One common guess menu, with a uniform success-probability budget.
    Transfer from the calibration experiment to timely prediction. -/
theorem prediction {f g : X → R} {D K e : R} (a b : X)
    (cal : 2*f a = 1+D) (live : 2*g b = 1+K) (old : ∀ i, f i ≤ f a)
    (new : ∀ i, g i ≤ g b) (close : ∀ i, g i ≤ f i+e ∧ f i ≤ g i+e) :
    K ≤ D+2*e ∧ D ≤ K+2*e := by
  have u := old b
  have v := new a
  have x := close a
  have y := close b
  grind

theorem corrected {D V K W d v a b : R} (exactBound : D*D+V*V ≤ 1)
    (nd : 0 ≤ d) (nv : 0 ≤ v) (transfer : K ≤ D+2*a)
    (measurement : W ≤ V+2*b) (read : d+2*a ≤ K) (scanBound : v+2*b ≤ W) :
    d*d+v*v ≤ 1 := by
  have x := mul_nonneg (show 0 ≤ D-d by grind) (show 0 ≤ D+d by grind)
  have y := mul_nonneg (show 0 ≤ V-v by grind) (show 0 ≤ V+v by grind)
  grind

#check cone
#print axioms cone
#check gram
#print axioms gram
#check square
#print axioms square
#check ofSquare
#print axioms ofSquare
#check cauchy
#print axioms cauchy
#check inner
#print axioms inner
#check add
#print axioms add
#check total
#print axioms total
#check collect
#print axioms collect
#check resolved
#print axioms resolved
#check cell
#print axioms cell
#check coarse
#print axioms coarse
#check guess
#print axioms guess
#check combine
#print axioms combine
#check bias
#print axioms bias
#check success
#print axioms success
#check guessing
#print axioms guessing
#check bound
#print axioms bound
#check better
#print axioms better
#check dist
#print axioms dist
#check best
#print axioms best
#check improves
#print axioms improves
#check duality
#print axioms duality
#check scan
#print axioms scan
#check stable
#print axioms stable
#check stabilitySharp
#print axioms stabilitySharp
#check saturate
#print axioms saturate
#check extremum
#print axioms extremum
#check prediction
#print axioms prediction
#check corrected
#print axioms corrected

end PathVisibility
