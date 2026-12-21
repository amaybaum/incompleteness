import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A finite causal comparison. The geometry enters through a density
   certificate, the quantum predictions through the target margins.
   The preparation and terminal indices are analysis labels only. -/
namespace FiniteContinuations

attribute [local instance] Semiring.natCast
variable {R X J : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def total (f : J → R) : List J → R
  | [] => 0
  | j::js => f j + total f js

omit [LawfulOrderLT R] in
theorem addBound {f g : J → R} (js : List J)
    (h : ∀ j ∈ js, f j ≤ g j) : total f js ≤ total g js := by
  induction js with
  | nil => exact Std.le_refl _
  | cons j js ih =>
    exact OrderedAdd.add_le_add (h j (by simp)) (ih (fun k hk => h k (by simp [hk])))

theorem sumNonneg {f : J → R} (js : List J) (h : ∀ j ∈ js, 0 ≤ f j) :
    0 ≤ total f js := by
  induction js with
  | nil => exact Std.le_refl _
  | cons j js ih =>
    have := h j (by simp)
    have := ih (fun k hk => h k (by simp [hk]))
    rw [total]
    grind

theorem oneTerm {f : J → R} (js : List J) (h : ∀ j ∈ js, 0 ≤ f j)
    (i : J) (hi : i ∈ js) : f i ≤ total f js := by
  induction js with
  | nil => simp at hi
  | cons j js ih =>
    have z := h j (by simp)
    have r := fun k (hk : k ∈ js) => h k (by simp [hk])
    rw [total]
    rcases List.mem_cons.mp hi with same | rest
    · have := sumNonneg js r
      grind
    · have := ih r rest
      grind

def payment (s h g k c : R) := s*g+c*(k*(h-g))

def Responses (js : List J) (h : R) (g : J → R) : Prop :=
  0 ≤ h ∧ h ≤ 1 ∧ ∀ j ∈ js, 0 ≤ g j ∧ g j ≤ h

section Envelope
variable [DecidableLE R]

def least (s k c : R) := if s ≤ c*k then s else c*k

/-- r covers the residual after all density comparisons together. -/
def Enough (js : List J) (s : R) (K : J → R) (c r : R) : Prop :=
  0 ≤ r ∧ s ≤ r + total (fun j => least s (K j) c) js

theorem cover {js : List J} {s c r : R} {K : J → R}
    (ns : 0 ≤ s) (nc : 0 ≤ c) (nr : 0 ≤ r)
    (nk : ∀ j ∈ js, 0 ≤ K j)
    (hit : s ≤ r ∨ ∃ j ∈ js, s ≤ c*K j) : Enough js s K c r := by
  have pos : ∀ j ∈ js, 0 ≤ least s (K j) c := by
    intro j hj
    have := mul_nonneg nc (nk j hj)
    unfold least
    split <;> grind
  refine ⟨nr,?_⟩
  rcases hit with out | ⟨j,hj,found⟩
  · have := sumNonneg js pos
    grind
  · have h := oneTerm js pos j hj
    rw [show least s (K j) c = s by simp only [least,if_pos found]] at h
    grind

theorem splitCost {s h g k c : R} (lo : 0 ≤ g) (hi : g ≤ h) :
    least s k c * h ≤ payment s h g k c := by
  unfold least payment
  split
  · next t =>
    have := mul_le_mul_of_nonneg_right t (show 0 ≤ h-g by grind)
    grind
  · next t =>
    have := mul_le_mul_of_nonneg_right (show c*k ≤ s by grind) lo
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [DecidableLE R] in
theorem scale (f : J → R) (js : List J) (h : R) :
    total (fun j => f j*h) js = total f js*h := by
  induction js with
  | nil => simp only [total,Semiring.zero_mul]
  | cons j js ih => simp only [total,ih,Semiring.right_distrib]

theorem localBound {js : List J} {s c r h : R} {K g : J → R}
    (cap : Enough js s K c r) (ok : Responses js h g) :
    s*h ≤ r + total (fun j => payment s h (g j) (K j) c) js := by
  obtain ⟨nn,hit⟩ := cap
  obtain ⟨lo,hi,valid⟩ := ok
  have a := mul_le_mul_of_nonneg_right hit lo
  have b := mul_le_mul_of_nonneg_left hi nn
  have u := addBound (f := fun j => least s (K j) c*h)
    (g := fun j => payment s h (g j) (K j) c) js
    (fun j hj => splitCost (valid j hj).1 (valid j hj).2)
  rw [scale (fun j => least s (K j) c)] at u
  grind

/-- Sharp for pointwise common responses. The reverse direction uses
    h=0 and h=1 with an extremal yes choice at every setting. -/
theorem exactEnvelope (js : List J) (s c r : R) (K : J → R) :
    Enough js s K c r ↔ ∀ h g, Responses js h g →
      s*h ≤ r + total (fun j => payment s h (g j) (K j) c) js := by
  constructor
  · exact fun cap _ _ ok => localBound cap ok
  · intro all
    have n := all 0 (fun _ => 0) ⟨by grind,by grind,fun _ _ => by grind⟩
    have zero : total (fun j => payment s 0 0 (K j) c) js = 0 := by
      clear n all
      induction js with
      | nil => rfl
      | cons j js ih =>
        rw [total,ih]
        unfold payment
        grind
    rw [zero] at n
    let g := fun j => if s ≤ c*K j then (1:R) else 0
    have h := all 1 g ⟨by grind,by grind,by intro j _; unfold g; split <;> grind⟩
    have id : (fun j => payment s 1 (g j) (K j) c) = fun j => least s (K j) c := by
      funext j
      unfold g payment least
      split <;> grind
    rw [id] at h
    exact ⟨by grind,by grind⟩

end Envelope

def Integral (A : (X → R) → Prop) (I : (X → R) → R) : Prop :=
  A (fun _ => 0) ∧ I (fun _ => 0) = 0 ∧
  ∀ f g, A f → A g →
    ((∀ x, f x ≤ g x) → I f ≤ I g) ∧
    ∀ a b : R, A (fun x => a*f x+b*g x) ∧
      I (fun x => a*f x+b*g x) = a*I f+b*I g

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem exchange {A : (X → R) → Prop} {I : (X → R) → R}
    (i : Integral A I) (js : List J) (Y N : J → X → R) (c : R)
    (good : ∀ j ∈ js, A (Y j) ∧ A (N j)) :
    A (fun x => total (fun j => Y j x+c*N j x) js) ∧
      I (fun x => total (fun j => Y j x+c*N j x) js) =
        total (fun j => I (Y j)+c*I (N j)) js := by
  induction js with
  | nil => exact ⟨i.1,i.2.1⟩
  | cons j js ih =>
    obtain ⟨ay,an⟩ := good j (by simp)
    obtain ⟨b,t⟩ := ih (fun k hk => good k (by simp [hk]))
    obtain ⟨a,u⟩ := (i.2.2 _ _ ay an).2 1 c
    simp only [Semiring.one_mul] at a u
    obtain ⟨g,z⟩ := (i.2.2 _ _ a b).2 1 1
    simp only [Semiring.one_mul] at g z
    rw [u,t] at z
    exact ⟨g,z⟩

/-- From common response and pointwise envelope to the finite score.
    A includes every integrand actually used. -/
theorem score [DecidableLE R] {A : (X → R) → Prop} {I : (X → R) → R}
    (i : Integral A I) {js : List J} {s h r : X → R} {K g : J → X → R} {c d : R}
    (ar : A r) (budget : I r ≤ d) (pre : A (fun x => s x*h x))
    (costs : ∀ j ∈ js, A (fun x => s x*g j x) ∧ A (fun x => K j x*(h x-g j x)))
    (cap : ∀ x, Enough js (s x) (fun j => K j x) c (r x))
    (valid : ∀ x, Responses js (h x) (fun j => g j x)) :
    I (fun x => s x*h x) ≤ d + total (fun j =>
      I (fun x => s x*g j x)+c*I (fun x => K j x*(h x-g j x))) js := by
  obtain ⟨a,t⟩ := exchange i js (fun j x => s x*g j x)
    (fun j x => K j x*(h x-g j x)) c costs
  obtain ⟨u,v⟩ := (i.2.2 _ _ ar a).2 1 1
  simp only [Semiring.one_mul] at u v
  have z := (i.2.2 _ _ pre u).1 (fun x => localBound (cap x) (valid x))
  rw [v,t] at z
  grind

/-- At the anchor charge the prefix without yes and the prefix with
    yes as separate events. At each comparison charge only its deficit.
    b is a common supplement fraction, normally one. -/
def Margins (H Y N p q b e : R) : Prop :=
  p*(1-q) ≤ H-Y+e ∧ Y ≤ p*q+e ∧ b*N ≤ e

theorem row {H Y N p q b e n c : R} (ok : Margins H Y N p q b e)
    (hn : 1 ≤ n) (hb : 0 < b) (hc : 0 ≤ c) :
    b*(p*(1-n*q)-H) ≤ n*(b+c)*e-n*b*(Y+c*N) := by
  obtain ⟨f,g,h⟩ := ok
  have x := mul_le_mul_of_nonneg_left f (Preorder.le_of_lt hb)
  have y := mul_le_mul_of_nonneg_left g (mul_nonneg (Preorder.le_of_lt hb)
    (show 0 ≤ n-1 by grind))
  have z := mul_le_mul_of_nonneg_left h (mul_nonneg (show 0 ≤ n by grind) hc)
  grind

theorem accumulate {f : J → R} {z u v : R} (js : List J)
    (h : ∀ j ∈ js, z ≤ u-v*f j) :
    (js.length:R)*z ≤ (js.length:R)*u - v*total f js := by
  induction js with
  | nil => simp only [List.length_nil,Semiring.natCast_zero,total]; grind
  | cons j js ih =>
    have a := h j (by simp)
    have r := ih (fun k hk => h k (by simp [hk]))
    simp only [List.length_cons,Semiring.natCast_succ,total]
    grind

theorem necessary {js : List J} {Y N : J → R} {H p q b e n c d : R}
    (hn : 1 ≤ n) (count : (js.length:R) = n) (hb : 0 < b) (hc : 0 ≤ c)
    (upper : H ≤ d + total (fun j => Y j+c*N j) js)
    (test : ∀ j ∈ js, Margins H (Y j) (N j) p q b e) :
    b*(p*(1-n*q)-d) ≤ n*(b+c)*e := by
  have nn : 0 < n := by grind
  have a := accumulate (f := fun j => Y j+c*N j) (v := n*b)
    js (fun j hj => row (test j hj) hn hb hc)
  rw [count] at a
  have u := mul_le_mul_of_nonneg_left upper (mul_nonneg (Preorder.le_of_lt nn)
    (Preorder.le_of_lt hb))
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left nn).mp
  grind

section Obstruction
variable [DecidableLE R]

/-- All geometric, causal and calibration obligations of a trial.
    K is the family of comparison densities and s the anchor density.
    The same h serves all labels. -/
def Trial (X J : Type) (n c d p q b e : R) : Prop :=
  1 ≤ n ∧ 0 ≤ c ∧ 0 < b ∧
  ∃ (js : List J) (A : (X → R) → Prop) (I : (X → R) → R)
    (s h r : X → R) (K g : J → X → R),
    (js.length:R) = n ∧ Integral A I ∧ A r ∧ I r ≤ d ∧ A (fun x => s x*h x) ∧
    (∀ j ∈ js, A (fun x => s x*g j x) ∧ A (fun x => K j x*(h x-g j x))) ∧
    (∀ x, Enough js (s x) (fun j => K j x) c (r x)) ∧
    (∀ x, Responses js (h x) (fun j => g j x)) ∧
    (∀ j ∈ js, Margins (I (fun x => s x*h x))
      (I (fun x => s x*g j x)) (I (fun x => K j x*(h x-g j x))) p q b e)

theorem obstruction {n c d p q b e : R} (h : Trial X J n c d p q b e) :
    b*(p*(1-n*q)-d) ≤ n*(b+c)*e := by
  obtain ⟨hn,hc,hb,js,A,I,s,f,r,K,g,count,i,ar,bd,pre,costs,cap,valid,test⟩ := h
  have upper := score i (s := s) (h := f) (K := K) (g := g) ar bd pre costs cap valid
  exact necessary (Y := fun j => I (fun x => s x*g j x))
    (N := fun j => I (fun x => K j x*(f x-g j x))) hn count hb hc upper test

end Obstruction

/-- If the supplemental law at a comparison dominates b times the
    common conditional supplement used at the anchor, the actual
    conditional deficit F obeys the displayed one-sided inequality. -/
theorem domination {A : (X → R) → Prop} {I : (X → R) → R}
    (i : Integral A I) {K h g F : X → R} {b e : R}
    (an : A (fun x => K x*(h x-g x))) (af : A (fun x => K x*F x))
    (positive : ∀ x, 0 ≤ K x) (share : ∀ x, b*(h x-g x) ≤ F x)
    (loss : I (fun x => K x*F x) ≤ e) :
    b*I (fun x => K x*(h x-g x)) ≤ e := by
  obtain ⟨a,t⟩ := (i.2.2 _ _ an an).2 b 0
  have cmp := (i.2.2 _ _ a af).1 (by
    intro x
    have := mul_le_mul_of_nonneg_left (share x) (positive x)
    grind)
  rw [t] at cmp
  grind

/-- r is squared transverse radius. T is the ratio of smaller to
    larger positive-effect branch weights over the whole prefix. -/
def Filter (r T q : R) : Prop :=
  ∃ z : R, 0 ≤ z ∧ z ≤ 1 ∧ z^2+r = 1 ∧ q*(1-z+T*(1+z)) = T*(1+z)

theorem overlap {r T q : R} (ht : 0 < T) (h : Filter r T q) :
    0 ≤ q ∧ q ≤ 1 ∧ q*(r+4*T) ≤ 4*T := by
  obtain ⟨z,nz,uz,unit,id⟩ := h
  have pos := mul_pos ht (show 0 < 1+z by grind)
  have den : 0 < 1-z+T*(1+z) := by grind
  have lo : 0 ≤ q := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right den).mp
    rw [id,Semiring.zero_mul]
    grind
  have hi : q ≤ 1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right den).mp
    rw [id,Semiring.one_mul]
    grind
  have square : (1+z)^2 ≤ 4 := by
    have := mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 3+z by grind)
    grind
  have a := mul_le_mul_of_nonneg_left square
    (mul_nonneg (show 0 ≤ 1-q by grind) (Preorder.le_of_lt ht))
  have eq : q*(r+T*(1+z)^2) = T*(1+z)^2 := by
    rw [show r = 1-z^2 by grind]
    rw [show q*(1-z^2+T*(1+z)^2) = q*(1-z+T*(1+z))*(1+z) by grobner,id]
    grobner
  exact ⟨lo,hi,by grind⟩

/-- The branch weights for a repeated strength-3/5 filter. -/
theorem repeated (m : Nat) :
    ((1-3/5)/2 : R)^m = (1/5)^m ∧ ((1+3/5)/2 : R)^m*(1/4)^m = (1/5)^m := by
  induction m with
  | zero => simp only [Semiring.pow_zero,Semiring.one_mul,and_self]
  | succ m ih =>
    rw [Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_succ]
    constructor
    · rw [ih.1]
      grind
    · rw [show ((1+3/5)/2 : R)^m*((1+3/5)/2)*((1/4)^m*(1/4)) =
        (((1+3/5)/2 : R)^m*(1/4)^m)*(((1+3/5)/2)*(1/4)) by grobner, ih.2]
      grind

section Menus
variable [DecidableLE R]

def Possible (X J : Type) (n c d p T r b e : R) : Prop :=
  ∃ q, Filter r T q ∧ Trial X J n c d p q b e

/-- Test an explicit upper bound Q for the overlap. -/
theorem price {n c d p T r b e Q : R} (f : Possible (R := R) X J n c d p T r b e)
    (np : 0 ≤ p) (ht : 0 < T) (hr : 0 < r) (up : 4*T ≤ Q*(r+4*T)) :
    b*(p*(1-n*Q)-d) ≤ n*(b+c)*e := by
  obtain ⟨q,o,t⟩ := f
  have a := obstruction t
  have h : q ≤ Q := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0 < r+4*T by grind)).mp
    have := (overlap ht o).2.2
    grind
  have n₀ := t.1
  have nb := t.2.2.1
  have z := mul_le_mul_of_nonneg_left h (mul_nonneg
    (mul_nonneg (Preorder.le_of_lt nb) np) (show 0 ≤ n by grind))
  grind

/-- Any positive dominated fraction forbids exact reproduction if
    the ideal score gap is positive. -/
theorem exclusion {n c d p T r b Q : R}
    (np : 0 ≤ p) (ht : 0 < T) (hr : 0 < r) (up : 4*T ≤ Q*(r+4*T))
    (gap : d < p*(1-n*Q)) : ¬Possible (R := R) X J n c d p T r b 0 := by
  intro f
  have z := price f np ht hr up
  obtain ⟨_,_,t⟩ := f
  have h := mul_pos t.2.2.1 (show 0 < p*(1-n*Q)-d by grind)
  grind

/-- Four comparison labels, one filter. Keep b explicit. -/
theorem fourShared {b e : R} (f : Possible (R := R) X J 4 (100/37)
    (11*(27/1000)^4+(35/1000)*(27/1000)^3)
    (1/36000) (1/35999) ((27/1000)^2) b e) :
    b*(65/10000000) < 4*(b+100/37)*e := by
  have h := price (Q := 1323/10000) f (by grind) (by grind) (by grind) (by grind)
  obtain ⟨_,_,t⟩ := f
  have := t.2.2.1
  grind

theorem four {e : R} (f : Possible (R := R) X J 4 (100/37)
    (11*(27/1000)^4+(35/1000)*(27/1000)^3)
    (1/36000) (1/35999) ((27/1000)^2) 1 e) : 44/100000000 < e := by
  have h := price (Q := 1323/10000) f (by grind) (by grind) (by grind) (by grind)
  grind

/-- Four comparison labels, nine filters at strength 3/5. -/
theorem nine {e u : R} (u₂ : u^2 = 24*(1/4)^9)
    (f : Possible (R := R) X J 4 (100/37) (11*u^4+(35/1000)*u^3)
      ((1/5)^9) ((1/4)^9) (24*(1/4)^9) 1 e) : 65/10000000000 < e := by
  have h := price (Q := 1/7) f (by grind) (by grind) (by grind) (by grind)
  have hi : u ≤ 957/100000 := by
    by_cases bad : 957/100000 < u
    · have := mul_pos (show 0 < u-957/100000 by grind) (show 0 < u+957/100000 by grind)
      grind
    · grind
  rw [show u^4 = (u^2)^2 by grobner, show u^3 = u^2*u by grobner, u₂] at h
  grind

theorem eight {e : R} (f : Possible (R := R) X J 8 (100/99) (14*(2/125)^4)
    (1/250000) (1/249999) ((2/125)^2) 1 e) : 746/10000000000 < e := by
  have h := price (Q := 58824/1000000) f (by grind) (by grind) (by grind) (by grind)
  grind

theorem ten {e : R} (f : Possible (R := R) X J 8 (100/99) (14*(48*(1/4)^10)^2)
    ((1/5)^10) ((1/4)^10) (48*(1/4)^10) 1 e) : 623/1000000000000 < e := by
  have h := price (Q := 1/13) f (by grind) (by grind) (by grind) (by grind)
  grind

theorem three {e : R} (f : Possible (R := R) X J 3 (100/49) ((24/1000)*(1/5000)^2)
    (1/450000000) (1/449999999) ((1/5000)^2) 1 e) : 549/100000000000000 < e := by
  have h := price (Q := 181819/1000000) f (by grind) (by grind) (by grind) (by grind)
  grind

end Menus

section Feedback

/-- Probability of reaching a boundary at remaining distance d within
    a horizon of n, for favorable and unfavorable weights a,b. -/
def reach (a b : R) : Nat → Nat → R
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, d+1 => a*reach a b n d + b*reach a b n (d+2)

/-- Number of successful paths with j unfavorable steps at distance d.
    At distance zero the process has already stopped. -/
def ways : Nat → Nat → Nat
  | 0, _ => 1
  | j+1, d => Nat.rec 0 (fun k u => u+ways j (k+2)) d

theorem waysStep (j d : Nat) :
    ways (j+1) (d+1) = ways (j+1) d + ways j (d+2) := by
  rw [ways, ways]

theorem counts : ways 0 8 = 1 ∧ ways 1 8 = 8 ∧ ways 2 8 = 44 ∧
    ways 3 8 = 208 ∧ ways 4 8 = 910 := by decide

def series (x : R) : Nat → Nat → R
  | 0, _ => 1
  | j+1, d => series x j d + (ways (j+1) d : R)*x^(j+1)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem seriesAdd (x : R) (j d : Nat) :
    series x (j+1) d = series x j d + (ways (j+1) d : R)*x^(j+1) := by
  rfl

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem seriesStep (x : R) (j d : Nat) :
    series x (j+1) (d+1) = series x (j+1) d + x*series x j (d+2) := by
  induction j with
  | zero =>
    rw [series,series,waysStep,Semiring.natCast_add]
    simp only [series,ways,Semiring.natCast_one]
    grobner
  | succ j ih =>
    rw [seriesAdd x (j+1) (d+1),seriesAdd x (j+1) d,waysStep (j+1) d,Semiring.natCast_add,ih]
    rw [seriesAdd x j (d+2),Semiring.pow_succ _ (j+1)]
    grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem atGoal (a b : R) (n : Nat) : reach a b n 0 = 1 := by
  cases n <;> rfl

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem tooShort (a b : R) (n d : Nat) (h : n < d) : reach a b n d = 0 := by
  induction n generalizing d with
  | zero =>
    cases d with
    | zero => omega
    | succ d => rfl
  | succ n ih =>
    cases d with
    | zero => omega
    | succ d =>
      rw [reach, ih d (by omega), ih (d+2) (by omega)]
      grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem seriesZero (x : R) (j : Nat) : series x j 0 = 1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [series, ih, show ways (j+1) 0 = 0 by rfl, Semiring.natCast_zero]
    grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Derive the complete stopping mass from the horizon recursion.
    The extra j pairs of steps carry weight (ab)^j. -/
theorem hitting (a b : R) (j d : Nat) :
    reach a b (d+2*j) d = a^d * series (a*b) j d := by
  induction j generalizing d with
  | zero =>
    simp only [Nat.mul_zero,Nat.add_zero,series,Semiring.mul_one]
    induction d with
    | zero => rw [atGoal, Semiring.pow_zero]
    | succ d ih =>
      rw [reach,ih,tooShort a b d (d+2) (by omega),Semiring.pow_succ]
      grobner
  | succ j ih =>
    induction d with
    | zero => rw [atGoal,seriesZero,Semiring.pow_zero,Semiring.one_mul]
    | succ d step =>
      rw [show d+1+2*(j+1) = (d+2*(j+1))+1 by omega,reach,step]
      rw [show d+2*(j+1) = d+2+2*j by omega,ih,seriesStep]
      rw [Semiring.pow_succ a (d+1),Semiring.pow_succ a d]
      grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem stoppedMass (a b : R) :
    reach a b 16 8 =
      a^8*(1 + 8*(a*b) + 44*(a*b)^2 + 208*(a*b)^3 + 910*(a*b)^4) := by
  have h := hitting a b 4 8
  change reach a b 16 8 = _ at h
  obtain ⟨_,w1,w2,w3,w4⟩ := counts
  simp only [series,w1,w2,w3,w4,← Semiring.ofNat_eq_natCast,
    show (a*b)^(0+1) = a*b from Semiring.pow_one _] at h
  exact h

theorem stoppingRatio :
    reach (1/5 : R) (4/5) 16 8 = (1/4)^8 * reach (4/5 : R) (1/5) 16 8 ∧
    485/100 * (1/5 : R)^8 < reach (1/5 : R) (4/5) 16 8 := by
  rw [stoppedMass,stoppedMass]
  grind

theorem feedback [DecidableLE R] {e u : R} (u₂ : u^2 = 32*(1/4)^8)
    (f : Possible (R := R) X J 4 (100/37) (11*u^4+(35/1000)*u^3)
      (reach (1/5 : R) (4/5) 16 8) ((1/4)^8) (32*(1/4)^8) 1 e) :
    262/1000000000 < e := by
  have p := (stoppingRatio (R := R)).2
  have h := price (Q := 1/9) f (by grind) (by grind) (by grind) (by grind)
  have hi : u ≤ 221/10000 := by
    by_cases bad : 221/10000 < u
    · have := mul_pos (show 0 < u-221/10000 by grind) (show 0 < u+221/10000 by grind)
      grind
    · grind
  rw [show u^4 = (u^2)^2 by grobner, show u^3 = u^2*u by grobner, u₂] at h
  grind

end Feedback

section Directed

/-- At each covered point, g uses the actual anchor supplement.
    F is the actual conditional prefix-without-yes probability on
    the comparison. z bounds the directed excess on one covering row. -/
theorem selected {js : List J} {s h c r z t : R} {K g F : J → R}
    (ns : 0 ≤ s) (nc : 0 ≤ c) (nt : 0 ≤ t) (nr : 0 ≤ r) (nz : 0 ≤ z)
    (ok : Responses js h g) (pos : ∀ j ∈ js, 0 ≤ K j ∧ 0 ≤ F j)
    (hit : s ≤ r ∨ ∃ j ∈ js, s ≤ c*K j ∧ h-g j ≤ t*F j+z) :
    s*h ≤ r+s*z + total (fun j => s*g j+(c*t)*(K j*F j)) js := by
  obtain ⟨_,uh,valid⟩ := ok
  have all : ∀ j ∈ js, 0 ≤ s*g j+(c*t)*(K j*F j) := by
    intro j hj
    have a := mul_nonneg ns (valid j hj).1
    have b := mul_nonneg (mul_nonneg nc nt) (mul_nonneg (pos j hj).1 (pos j hj).2)
    grind
  rcases hit with out | ⟨j,hj,ratio,gap⟩
  · have a := mul_le_mul_of_nonneg_left uh ns
    have b := mul_nonneg ns nz
    have d := sumNonneg js all
    grind
  · have a := mul_le_mul_of_nonneg_left gap ns
    have b := mul_le_mul_of_nonneg_right ratio (mul_nonneg nt (pos j hj).2)
    have d := oneTerm js all j hj
    grind

/-- At any sufficient common cut, the average directed excess must
    pay for the residual after the errors at that likelihood ratio. -/
theorem directed {A : (X → R) → Prop} {I : (X → R) → R}
    (i : Integral A I) {js : List J} {s h r z : X → R} {K g F : J → X → R}
    {p q n c d t e : R} (hn : 1 ≤ n) (count : (js.length:R) = n)
    (nc : 0 ≤ c) (nt : 0 ≤ t) (ar : A r) (budget : I r ≤ d)
    (az : A (fun x => s x*z x)) (pre : A (fun x => s x*h x))
    (costs : ∀ j ∈ js, A (fun x => s x*g j x) ∧ A (fun x => K j x*F j x))
    (ok : ∀ x, 0 ≤ s x ∧ 0 ≤ r x ∧ 0 ≤ z x ∧ Responses js (h x) (fun j => g j x))
    (pos : ∀ x, ∀ j ∈ js, 0 ≤ K j x ∧ 0 ≤ F j x)
    (hit : ∀ x, s x ≤ r x ∨ ∃ j ∈ js, s x ≤ c*K j x ∧ h x-g j x ≤ t*F j x+z x)
    (test : ∀ j ∈ js, Margins (I (fun x => s x*h x))
      (I (fun x => s x*g j x)) (I (fun x => K j x*F j x)) p q 1 e) :
    p*(1-n*q)-d-n*(1+c*t)*e ≤ I (fun x => s x*z x) := by
  obtain ⟨a,k⟩ := exchange i js (fun j x => s x*g j x)
    (fun j x => K j x*F j x) (c*t) costs
  obtain ⟨b,m⟩ := (i.2.2 _ _ ar az).2 1 1
  obtain ⟨u,v⟩ := (i.2.2 _ _ b a).2 1 1
  rw [m,k] at v
  simp only [Semiring.one_mul] at u v
  have w := (i.2.2 _ _ pre u).1 (by
    intro x
    obtain ⟨ns,nr,nz,valid⟩ := ok x
    exact selected (K := fun j => K j x) (F := fun j => F j x)
      ns nc nt nr nz valid (pos x) (hit x))
  rw [v] at w
  have bd := necessary (Y := fun j => I (fun x => s x*g j x))
    (N := fun j => I (fun x => K j x*F j x)) hn count
    (show (0 : R) < 1 by grind) (mul_nonneg nc nt) w test
  grind

end Directed

theorem ring [DecidableLE R] {e : R} (f : Possible (R := R) X J 24
    (100/99) (5000*(1/2000)^4) (1/800000000) (1/799999999) ((1/2000)^2) 1 e) :
    723/100000000000000 < e := by
  have h := price (Q := 19608/1000000) f (by grind) (by grind) (by grind) (by grind)
  grind

theorem halfShared [DecidableLE R] {e : R} (f : Possible (R := R) X J 4 (100/37)
    (11*(27/1000)^4+(35/1000)*(27/1000)^3)
    (1/36000) (1/35999) ((27/1000)^2) (1/2) e) : 255/1000000000 < e := by
  have h := price (Q := 1323/10000) f (by grind) (by grind) (by grind) (by grind)
  grind

section Geometry

/-- Sector and transverse dot expressions in the anchor coordinates. -/
def sector (c S C A B x y : R) :=
  c*S - x*(S*A-C*B) - y*B

def transverse (u c S C A B x y : R) :=
  C-u^2*A*(C*A+S*B)-c*x*(C*A+S*B)-c*y*A+x*y

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Lambda=(a,0,t), auxiliary=(bC,bS,p), comparison=(uA,uB,c).
    The cross and transverse dot expressions retain their signs. -/
theorem coordinates (a b t p u c S C A B x y : R)
    (hx : u*t = x*a) (hy : u*p = y*b) (hz : 1-c^2 = u^2) :
    (u*A*(-t*b*S)+u*B*(t*b*C-a*p)+c*a*b*S = a*b*sector c S C A B x y) ∧
    (a*b*C+t*p-(u*a*A+c*t)*(u*b*(C*A+S*B)+c*p) =
      a*b*transverse u c S C A B x y) ∧
    x*(u*a*A+c*t) = t*(c*x+u^2*A) := by
  have tail : (1-c^2)*t*p = x*y*a*b := by
    rw [hz,show u^2*t*p = (u*t)*(u*p) by grobner,hx,hy]
    grobner
  unfold sector transverse
  constructor
  · rw [show u*A*(-t*b*S)+u*B*(t*b*C-a*p) =
        -(u*t)*(A*b*S)+(u*t)*(B*b*C)-(u*p)*(B*a) by grobner, hx,hy]
    grobner
  · constructor
    · rw [show a*b*C+t*p-(u*a*A+c*t)*(u*b*(C*A+S*B)+c*p) =
          a*b*C-u^2*a*b*A*(C*A+S*B)-c*(u*t)*b*(C*A+S*B)-
          c*(u*p)*a*A+(1-c^2)*t*p by grobner, hx,hy,tail]
      grobner
    · rw [show x*(u*a*A+c*t) = (x*a)*(u*A)+x*c*t by grobner,←hx]
      grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Central angular identity, used in the fine sector comparison. -/
theorem central (u c S C A B x y : R) :
    sector c S C A B x y - transverse u c S C A B x y =
      (1-x*A-u^2*A^2)*(S-C)+x*B*(C+S)-(1-c)*x*(C*A+S*B)+
      y*(c*A-B-x)+S*(u^2*(A^2+A*B)-(1-c)) := by
  unfold sector transverse
  grobner

/-- A pair of sector inequalities and a Lambert ratio imply a hit.
    The actual angle selection and the exceptional mass require
    separate control under the specified preparation measure. -/
theorem densityHit (a b t p u c S C A B x y rho : R)
    (hx : u*t = x*a) (hy : u*p = y*b) (hz : 1-c^2 = u^2)
    (pos : 0 < x) (nt : 0 ≤ t) (area : 0 ≤ a*b)
    (L : transverse u c S C A B x y ≤ sector c S C A B x y)
    (V : -transverse u c S C A B x y ≤ sector c S C A B x y)
    (ratio : rho*x ≤ c*x+u^2*A) :
    let Z := u*A*(-t*b*S)+u*B*(t*b*C-a*p)+c*a*b*S
    let G := a*b*C+t*p-(u*a*A+c*t)*(u*b*(C*A+S*B)+c*p)
    G ≤ Z ∧ -G ≤ Z ∧ 16*rho*t ≤ 16*(u*a*A+c*t) := by
  obtain ⟨i,j,k⟩ := coordinates a b t p u c S C A B x y hx hy hz
  dsimp only
  rw [i,j]
  have r := mul_le_mul_of_nonneg_left ratio nt
  have v := mul_le_mul_of_nonneg_left V area
  refine ⟨mul_le_mul_of_nonneg_left L area,by grind,?_⟩
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
  grind

/-- Tail integral value in reciprocal endpoints and reciprocal cutoff. -/
def strip (a b k : R) := (a^2-b^2)*k^2/2-(a^4-b^4)/4

theorem angularCost {pi root z : R} (lower : 314/100 ≤ pi)
    (id : 2*root^2 = 1) (cost : z*pi^2 ≤ (8192/1000)*(root-2/3)) :
    z ≤ 35/1000 := by
  have small : root ≤ 708/1000 := by
    by_cases bad : 708/1000 < root
    · have := mul_pos (show 0 < root-708/1000 by grind)
        (show 0 < root+708/1000 by grind)
      grind
    · grind
  have lo := mul_nonneg (show 0 ≤ pi-314/100 by grind) (show 0 ≤ pi+314/100 by grind)
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0 < pi^2 by grind)).mp
  grind

/-- Combine the exceptional masses for four comparison angles,
    conditional on the three strip integral bounds and boundary terms. -/
theorem fourBudget {u z D : R} (nu : 0 ≤ u) (hi : u ≤ 3/100) (az : z ≤ 35/1000)
    (h : D ≤ ((512/361) + strip (5/3 : R) (10/7) (20/9) +
      strip (10/7 : R) (5/4) (5/2) + strip (5/4 : R) 0 (25/9) + 625/1024)*u^4 +
      (4096/100)*u^5 + 24*u^6 + z*u^3) :
    D ≤ 11*u^4 + (35/1000)*u^3 := by
  have a := mul_nonneg (sq_nonneg (a := u)) nu
  have f : 0 ≤ u^3 := by grind
  have k := mul_le_mul_of_nonneg_right az f
  have g := sq_nonneg (a := u^2)
  have t : 0 ≤ u^4 := by grind
  have l := mul_le_mul_of_nonneg_right hi t
  have m := mul_le_mul_of_nonneg_right hi (mul_nonneg t nu)
  unfold strip at h
  grind

end Geometry

#check total
#print axioms total
#check addBound
#print axioms addBound
#check sumNonneg
#print axioms sumNonneg
#check oneTerm
#print axioms oneTerm
#check payment
#print axioms payment
#check Responses
#print axioms Responses
#check least
#print axioms least
#check Enough
#print axioms Enough
#check cover
#print axioms cover
#check splitCost
#print axioms splitCost
#check scale
#print axioms scale
#check localBound
#print axioms localBound
#check exactEnvelope
#print axioms exactEnvelope
#check Integral
#print axioms Integral
#check exchange
#print axioms exchange
#check score
#print axioms score
#check Margins
#print axioms Margins
#check row
#print axioms row
#check accumulate
#print axioms accumulate
#check necessary
#print axioms necessary
#check Trial
#print axioms Trial
#check obstruction
#print axioms obstruction
#check domination
#print axioms domination
#check Filter
#print axioms Filter
#check overlap
#print axioms overlap
#check repeated
#print axioms repeated
#check Possible
#print axioms Possible
#check price
#print axioms price
#check exclusion
#print axioms exclusion
#check fourShared
#print axioms fourShared
#check four
#print axioms four
#check nine
#print axioms nine
#check eight
#print axioms eight
#check ten
#print axioms ten
#check three
#print axioms three
#check reach
#print axioms reach
#check ways
#print axioms ways
#check waysStep
#print axioms waysStep
#check counts
#print axioms counts
#check series
#print axioms series
#check seriesAdd
#print axioms seriesAdd
#check seriesStep
#print axioms seriesStep
#check atGoal
#print axioms atGoal
#check tooShort
#print axioms tooShort
#check seriesZero
#print axioms seriesZero
#check hitting
#print axioms hitting
#check stoppedMass
#print axioms stoppedMass
#check stoppingRatio
#print axioms stoppingRatio
#check feedback
#print axioms feedback
#check selected
#print axioms selected
#check directed
#print axioms directed
#check ring
#print axioms ring
#check halfShared
#print axioms halfShared
#check sector
#print axioms sector
#check transverse
#print axioms transverse
#check coordinates
#print axioms coordinates
#check central
#print axioms central
#check densityHit
#print axioms densityHit
#check strip
#print axioms strip
#check angularCost
#print axioms angularCost
#check fourBudget
#print axioms fourBudget

end FiniteContinuations
