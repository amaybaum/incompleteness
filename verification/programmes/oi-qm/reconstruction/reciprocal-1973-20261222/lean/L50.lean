import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Calculate on one complete observable at a time. Each ordered pair
   lists its values on the positive and negative loads of one slot. -/
namespace ReturnChannel

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {p q u v a b x y d t ρ τ : R} {X Z U V A : R × R}

def weights (p q u v : R) :=
  0 < q ∧ q < p ∧ p < 1 ∧ p*u=q ∧ p*v=2-p-q

def center (X : R × R) := (X.1+X.2)/2
def odd (X : R × R) := (X.1-X.2)/2
def flip (X : R × R) := (X.2,X.1)

def mix (u x y : R) := u*x+(1-u)*y
def turn (u v x y : R) := u*x+v*y
def gain (u v : R) := u*u+v*v

def ticket (p q : R) (X Z Y : R × R) :=
  p*Y.1+(1-p)*Z.2=q*X.1+(1-q)*Z.1 ∧
  p*Y.2+(1-p)*Z.1=q*X.2+(1-q)*Z.2

def forward (p q : R) (X Z U V : R × R) :=
  ticket p q X Z U ∧ ticket p q Z (flip X) V

def backFirst (p q : R) (U V A : R × R) := ticket p q U (flip V) A

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by grind

theorem cancel {x y : R} (h : 0 < p) (e : p*x=p*y) : x=y := by
  have i : p*(x-y)=0 := by grind
  rw [zeroProduct] at i
  grind

theorem signs (k : weights p q u v) : 0 < p ∧ 0 < u ∧ u < 1 ∧ 0 < v := by
  unfold weights at k
  have i : 0 < p := by grind
  have m : 0 < u := by
    by_cases z : 0 < u
    · exact z
    have h := mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ -u by grind)
    grind
  have j : u < 1 := by
    by_cases z : u < 1
    · exact z
    have h := mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ u-1 by grind)
    grind
  have n : 0 < v := by
    by_cases z : 0 < v
    · exact z
    have h := mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ -v by grind)
    grind
  exact ⟨i,m,j,n⟩

theorem loadExt {Y : R × R} (h : center X=center Y) (j : odd X=odd Y) : X=Y := by
  unfold center odd at *
  exact Prod.ext (by grind) (by grind)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem flipValues (X : R × R) :
    center (flip X)=center X ∧ odd (flip X)= -odd X := by
  simp only [center,odd,flip]
  grind

theorem eliminate (k : weights p q u v) (h : ticket p q X Z U) :
    center U=mix u (center X) (center Z) ∧
    odd U=turn u v (odd X) (odd Z) := by
  have i := (signs k).1
  have e := k.2.2.2.1
  have j := k.2.2.2.2
  have n : ∀ t, p*u*t=q*t := fun t => congrArg (fun r => r*t) e
  have l : ∀ t, p*v*t=(2-p-q)*t := fun t => congrArg (fun r => r*t) j
  unfold ticket at h
  constructor
  · apply cancel i
    calc
      _ = q*center X+(p-q)*center Z := by unfold center; grind
      _ = _ := by have := n (center X); unfold mix; grind
  · apply cancel i
    calc
      _ = q*odd X+(2-p-q)*odd Z := by unfold odd; grind
      _ = _ := by
        have a := n (odd X)
        have b := l (odd Z)
        unfold turn
        grind

theorem reconstruct (k : weights p q u v)
    (m : center U=mix u (center X) (center Z)) (o : odd U=turn u v (odd X) (odd Z)) :
    ticket p q X Z U := by
  have a : p*center U=q*center X+(p-q)*center Z := by
    rw [m]
    have d := congrArg (fun r => r*center X) k.2.2.2.1
    have e := congrArg (fun r => r*center Z) k.2.2.2.1
    unfold mix
    grind
  have b : p*odd U=q*odd X+(2-p-q)*odd Z := by
    rw [o]
    have d := congrArg (fun r => r*odd X) k.2.2.2.1
    have e := congrArg (fun r => r*odd Z) k.2.2.2.2
    unfold turn
    grind
  unfold center at a
  unfold odd at b
  unfold ticket
  grind

theorem next (k : weights p q u v) (h : forward p q X Z U V) :
    center U=mix u (center X) (center Z) ∧
    center V=mix u (center Z) (center X) ∧
    odd U=turn u v (odd X) (odd Z) ∧ odd V=turn u (-v) (odd Z) (odd X) := by
  obtain ⟨a,b⟩ := eliminate k h.1
  obtain ⟨c,d⟩ := eliminate k h.2
  rw [(flipValues X).1] at c
  rw [(flipValues X).2] at d
  exact ⟨a,c,b,by unfold turn at *; grind⟩

theorem drift (k : weights p q u v) (h : forward p q X Z U V) :
    center U+center V=center X+center Z ∧
    center U-center V=(2*u-1)*(center X-center Z) := by
  obtain ⟨m,n,_⟩ := next k h
  rw [m,n]
  unfold mix
  grind

theorem rotation (k : weights p q u v) (h : forward p q X Z U V) :
    gain (odd U) (odd V)=gain u v*gain (odd X) (odd Z) := by
  obtain ⟨_,_,m,n⟩ := next k h
  rw [m,n]
  unfold gain turn
  grind

theorem roundTrip (k : weights p q u v) (h : forward p q X Z U V)
    (l : backFirst p q U V A) :
    center A-center X=2*u*(1-u)*(center Z-center X) ∧ odd A=gain u v*odd X := by
  obtain ⟨i,j,m,n⟩ := next k h
  obtain ⟨a,b⟩ := eliminate k l
  rw [(flipValues V).1,i,j] at a
  rw [(flipValues V).2,m,n] at b
  unfold gain turn mix at *
  grind

theorem returnNeeds (k : weights p q u v) (h : forward p q X Z U V)
    (l : backFirst p q U V X) :
    center X=center Z ∧ (odd X=0 ∨ gain u v=1) := by
  obtain ⟨a,b⟩ := roundTrip k h l
  obtain ⟨_,y,z,_⟩ := signs k
  have p := mul_pos (show 0 < 2*u by grind) (show 0 < 1-u by grind)
  have r : 2*u*(1-u)*(center Z-center X)=0 := by grind
  have i : (gain u v-1)*odd X=0 := by grind
  rw [zeroProduct] at r i
  grind

theorem returnEnough (k : weights p q u v) (h : forward p q X Z U V)
    (l : backFirst p q U V A)
    (r : center X=center Z) (j : odd X=0 ∨ gain u v=1) : A=X := by
  obtain ⟨a,b⟩ := roundTrip k h l
  rw [r] at a
  apply loadExt
  · grind
  · rcases j with i|i <;> rw [i] at b <;> grind

theorem returnTest (k : weights p q u v) (h : forward p q X Z U V)
    (l : backFirst p q U V A) :
    A=X ↔ center X=center Z ∧ (odd X=0 ∨ gain u v=1) :=
  ⟨fun i => returnNeeds k h (i ▸ l),fun j => returnEnough k h l j.1 j.2⟩

theorem residual (k : weights p q u v) :
    p*p*(gain u v-1)=2*((2-q)*(1-p)-q*(1-q)) := by
  have i := congrArg (fun x => x*x) k.2.2.2.1
  have j := congrArg (fun x => x*x) k.2.2.2.2
  unfold gain
  grind

theorem frequency (k : weights p q u v) :
    gain u v=1 ↔ p=1-q*(1-q)/(2-q) := by
  have h := residual k
  have hp := (signs k).1
  obtain ⟨a,b,c,_⟩ := k
  have i : 0 < 2-q := by grind
  have j : q*(1-q)/(2-q)*(2-q)=q*(1-q) := Field.div_mul_cancel (Preorder.ne_of_gt i)
  constructor
  · intro d
    rw [d] at h
    apply cancel i
    grind
  · intro d
    have y := congrArg (fun z => (2-q)*z) d
    apply cancel (mul_pos hp hp)
    grind

theorem determined (k : weights p q u v) (h : forward p q X Z U V)
    (l : backFirst p q U V X) (i : X.1≠X.2) : p=1-q*(1-q)/(2-q) := by
  have n : odd X≠0 := by unfold odd; grind
  exact (frequency k).mp ((returnNeeds k h l).2.resolve_left n)

theorem nominal (k : weights p (2/3) u v) (h : gain u v=1) :
    p=5/6 ∧ u=4/5 ∧ v=3/5 := by
  have i := (frequency k).mp h
  have j : p=5/6 := by rw [i]; grind
  rw [j] at k
  unfold weights at k
  grind

def band (r x : R) := -r ≤ x ∧ x ≤ r

def nearTicket (p q ε : R) (X Z U : R × R) :=
  band ε (p*U.1+(1-p)*Z.2-(q*X.1+(1-q)*Z.1)) ∧
  band ε (p*U.2+(1-p)*Z.1-(q*X.2+(1-q)*Z.2))

def nearLoad (τ : R) (X A : R × R) :=
  band τ (A.1-X.1) ∧ band τ (A.2-X.2)

theorem loadErrors (h : nearLoad τ X A) :
    band τ (center A-center X) ∧ band τ (odd A-odd X) := by
  unfold nearLoad center odd band at *
  grind

theorem unscale (h : 0 < p) (r : band (p*ρ) (p*x)) : band ρ x := by
  exact ⟨(Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    (by have := r.1; grind),(Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp r.2⟩

theorem oneStepError (k : weights p q u v) (h : nearTicket p q (p*ρ) X Z U) :
    band ρ (center U-mix u (center X) (center Z)) ∧
    band ρ (odd U-turn u v (odd X) (odd Z)) := by
  have a : p*mix u (center X) (center Z)=q*center X+(p-q)*center Z := by
    have r := congrArg (fun x => x*center X) k.2.2.2.1
    have s := congrArg (fun x => x*center Z) k.2.2.2.1
    unfold mix
    grind
  have b : p*turn u v (odd X) (odd Z)=q*odd X+(2-p-q)*odd Z := by
    have r := congrArg (fun x => x*odd X) k.2.2.2.1
    have s := congrArg (fun x => x*odd Z) k.2.2.2.2
    unfold turn
    grind
  unfold nearTicket band at h
  constructor
  · apply unscale (signs k).1
    unfold center band at *
    grind
  · apply unscale (signs k).1
    unfold odd band at *
    grind

theorem scaledError (k : 0 ≤ t) (h : band ρ x) : band (t*ρ) (t*x) := by
  have l := mul_le_mul_of_nonneg_left h.1 k
  exact ⟨by grind,mul_le_mul_of_nonneg_left h.2 k⟩

theorem returnError (k : weights p q u v)
    (i : nearTicket p q (p*ρ) X Z U) (j : nearTicket p q (p*ρ) Z (flip X) V)
    (h : nearTicket p q (p*ρ) U (flip V) A) (l : nearLoad τ X A) :
    band (τ+2*ρ) (2*u*(1-u)*(center Z-center X)) ∧
    band (τ+(1+u+v)*ρ) ((gain u v-1)*odd X) := by
  obtain ⟨_,m,n,b⟩ := signs k
  obtain ⟨x,y⟩ := oneStepError k i
  obtain ⟨z,r⟩ := oneStepError k j
  obtain ⟨f,t⟩ := oneStepError k h
  obtain ⟨s,o⟩ := loadErrors l
  rw [(flipValues X).1] at z
  rw [(flipValues X).2] at r
  rw [(flipValues V).1] at f
  rw [(flipValues V).2] at t
  have up : 0 ≤ u := by grind
  constructor
  · have a := scaledError up x
    have d := scaledError (show 0 ≤ 1-u by grind) z
    unfold band mix at *
    grind
  · have a := scaledError up y
    have d := scaledError (show 0 ≤ v by grind) r
    unfold band turn gain at *
    grind

/-- A fixed terminal read and all its prefixes. No inverse service assumed. -/
def channel (p q : R) (B C : Nat → R × R) :=
  ∀ n, forward p q (B n) (C n) (B (n+1)) (C (n+1))

def energy (B C : Nat → R × R) (n : Nat) := gain (odd (B n)) (odd (C n))

def bounded (B C : Nat → R × R) := ∀ n, energy B C n ≤ 2

def steps (x : R) : Nat → R
  | 0 => 0
  | n+1 => steps x n + x

def archimedean (R : Type) [Field R] [LT R] :=
  ∀ x : R, 0 < x → ∃ n, 2 < steps x n

def persistent (p q : R) :=
  ∃ d : R, 0 < d ∧ ∀ n : Nat, ∃ m : Nat, n ≤ m ∧ ∃ B C : Nat → R × R,
    channel p q B C ∧ bounded B C ∧ d ≤ energy B C m

variable {B C : Nat → R × R}

theorem boundedContrast (i : band 1 X.1) (j : band 1 X.2) : odd X*odd X ≤ 1 := by
  have y : band 1 (odd X) := by unfold band odd at *; grind
  have t := mul_nonneg (show 0 ≤ 1-odd X by unfold band at y; grind)
    (show 0 ≤ 1+odd X by unfold band at y; grind)
  grind

theorem boundedSigns (i : ∀ n, band 1 (B n).1 ∧ band 1 (B n).2)
    (j : ∀ n, band 1 (C n).1 ∧ band 1 (C n).2) : bounded B C := by
  intro n
  have p := boundedContrast (X:=B n) (i n).1 (i n).2
  have q := boundedContrast (X:=C n) (j n).1 (j n).2
  unfold energy gain
  grind

theorem nonnegative (B C : Nat → R × R) (n : Nat) : 0 ≤ energy B C n := by
  have m := square (odd (B n))
  have k := square (odd (C n))
  unfold energy gain
  grind

theorem repeatStep (k : weights p q u v) (h : channel p q B C) (n : Nat) :
    energy B C (n+1)=gain u v*energy B C n := rotation k (h n)

theorem powers (k : weights p q u v) (h : channel p q B C) (n : Nat) :
    energy B C n=(gain u v)^n*energy B C 0 ∧
    center (B n)+center (C n)=center (B 0)+center (C 0) ∧
    center (B n)-center (C n)=(2*u-1)^n*(center (B 0)-center (C 0)) := by
  induction n with
  | zero => rw [Semiring.pow_zero,Semiring.pow_zero]; grind
  | succ n ih =>
    obtain ⟨a,b⟩ := drift k (h n)
    rw [repeatStep k h n,a,b,ih.1,ih.2.1,ih.2.2,Semiring.pow_succ,Semiring.pow_succ]
    grind

theorem stepsMonotone (k : 0 ≤ x) {n m : Nat} (i : n ≤ m) : steps x n ≤ steps x m := by
  induction i with
  | refl => grind
  | step i ih => rw [steps]; grind

theorem growth (k : weights p q u v) (h : channel p q B C) (g : 1 ≤ gain u v) (n : Nat) :
    energy B C 0 ≤ energy B C n ∧
    energy B C 0 + steps ((gain u v-1)*energy B C 0) n ≤ energy B C n := by
  induction n with
  | zero => rw [steps]; grind
  | succ n ih =>
    have s := repeatStep k h n
    have i := mul_le_mul_of_nonneg_left ih.1 (show 0 ≤ gain u v-1 by grind)
    have l := mul_nonneg (show 0 ≤ gain u v-1 by grind) (nonnegative B C n)
    rw [steps]
    grind

theorem decay (k : weights p q u v) (h : channel p q B C) (g : gain u v ≤ 1)
    (n : Nat) (w : d ≤ energy B C n) :
    energy B C n + steps ((1-gain u v)*d) n ≤ energy B C 0 := by
  induction n with
  | zero => rw [steps]; grind
  | succ n ih =>
    have s := repeatStep k h n
    have j : 0 ≤ 1-gain u v := by grind
    have l := mul_nonneg j (nonnegative B C n)
    have r : d ≤ energy B C n := by grind
    have i := mul_le_mul_of_nonneg_left r j
    have t := ih r
    rw [steps]
    grind

theorem noGrowth (f : archimedean R) (k : weights p q u v) (h : channel p q B C)
    (b : bounded B C) (m : 0 < energy B C 0) : gain u v ≤ 1 := by
  by_cases a : gain u v ≤ 1
  · exact a
  obtain ⟨n,j⟩ := f _ (mul_pos (show 0 < gain u v-1 by grind) m)
  have t := (growth k h (by grind) n).2
  have w := b n
  grind

theorem noDecay (f : archimedean R) (k : weights p q u v) (h : persistent p q) :
    1 ≤ gain u v := by
  obtain ⟨d,w,j⟩ := h
  by_cases a : 1 ≤ gain u v
  · exact a
  have r := mul_pos (show 0 < 1-gain u v by grind) w
  obtain ⟨n,y⟩ := f _ r
  obtain ⟨m,l,B,C,b,t,i⟩ := j n
  have z := stepsMonotone (show 0 ≤ (1-gain u v)*d by grind) l
  have s := decay k b (by grind) m i
  have x := t 0
  grind

theorem persistentGain (f : archimedean R) (k : weights p q u v)
    (h : persistent p q) : gain u v=1 := by
  have m := noDecay f k h
  obtain ⟨d,w,j⟩ := h
  obtain ⟨n,_,B,C,b,t,i⟩ := j 0
  have a := (powers k b n).1
  have r : 0 < energy B C 0 := by
    have p := nonnegative B C 0
    by_cases g : energy B C 0=0
    · rw [g] at a
      grind
    grind
  exact le_antisymm (noGrowth f k b t r) m

theorem persists (k : weights p q u v) (h : channel p q B C)
    (b : bounded B C) (m : 0 < energy B C 0) (j : gain u v=1) : persistent p q :=
  ⟨energy B C 0,m,fun n => ⟨n,Nat.le_refl n,B,C,h,b,(growth k h (by grind) n).1⟩⟩

theorem channelFrequency (f : archimedean R) (k : weights p q u v)
    (h : persistent p q) : p=1-q*(1-q)/(2-q) :=
  (frequency k).mp (persistentGain f k h)

theorem examples :
    weights (5/6:R) (2/3) (4/5) (3/5) ∧ gain (4/5:R) (3/5)=1 ∧
    weights (9/10:R) (2/3) (20/27) (13/27) ∧ gain (20/27:R) (13/27)=569/729 ∧
    weights (9/10:R) (3/5) (2/3) (5/9) ∧ gain (2/3:R) (5/9)=61/81 := by
  unfold weights gain
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> grind

theorem transient :
    forward (5/6:R) (2/3) (1,1) (0,0) (4/5,4/5) (1/5,1/5) ∧
    backFirst (5/6:R) (2/3) (4/5,4/5) (1/5,1/5) (17/25,17/25) ∧
    (17/25:R)≠1 := by
  simp only [forward,backFirst,ticket,flip]
  grind

/-- Integer coefficients of the nominal turn before division by 5 each time. -/
def numerator : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => (4*(numerator n).1+3*(numerator n).2,
             4*(numerator n).2-3*(numerator n).1)

def scale : Nat → Int
  | 0 => 1
  | n+1 => 5*scale n

theorem latticeStep (a b : Int) (j : (a+2*b)%5 ≠ 0) :
    ((4*a+3*b)+2*(4*b-3*a))%5 ≠ 0 := by
  intro h
  apply j
  have w : a+2*b=2*((4*a+3*b)+2*(4*b-3*a))+5*(a-4*b) := by omega
  rw [w,Int.add_emod,Int.mul_emod, h]
  omega

theorem residue (n : Nat) : ((numerator n).1+2*(numerator n).2)%5 ≠ 0 := by
  induction n with
  | zero => simp only [numerator]; omega
  | succ n ih => simp only [numerator]; exact latticeStep _ _ ih

theorem noIntegerReturn (n : Nat) :
    ¬ ((numerator (n+1)).1=scale (n+1) ∧ (numerator (n+1)).2=0) := by
  rintro ⟨a,b⟩
  have j := residue (n+1)
  rw [a,b,scale] at j
  omega

attribute [local instance] Semiring.natCast Ring.intCast

theorem orbit (h : channel (5/6) (2/3) B C) (n : Nat) :
    (scale n : R)*odd (B n)=(numerator n).1*odd (B 0)-(numerator n).2*odd (C 0) ∧
    (scale n : R)*odd (C n)=(numerator n).2*odd (B 0)+(numerator n).1*odd (C 0) := by
  induction n with
  | zero =>
    simp only [numerator,scale,Ring.intCast_one,Ring.intCast_zero]
    grind
  | succ n ih =>
    obtain ⟨_,_,i,j⟩ := next examples.1 (h n)
    rw [i,j]
    simp only [turn,numerator,scale,Ring.intCast_mul,Ring.intCast_add,
      Ring.intCast_sub]
    grind

theorem latticeNorm (n : Nat) :
    (numerator n).1*(numerator n).1+(numerator n).2*(numerator n).2=scale n*scale n := by
  induction n with
  | zero => simp [numerator,scale]
  | succ n ih =>
    simp only [numerator,scale]
    grind

theorem scalePos (n : Nat) : 0 < scale n := by
  induction n with
  | zero => simp [scale]
  | succ n ih => rw [scale]; omega

theorem integerGap (n : Nat) : 1 ≤ scale (n+1)-(numerator (n+1)).1 := by
  have h := latticeNorm (n+1)
  have p := scalePos (n+1)
  have q := noIntegerReturn n
  have j : 0 ≤ (numerator (n+1)).2*(numerator (n+1)).2 := by
    by_cases z : 0 ≤ (numerator (n+1)).2
    · exact Int.mul_nonneg z z
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  by_cases a : (numerator (n+1)).1 < scale (n+1)
  · omega
  by_cases b : (numerator (n+1)).1 = scale (n+1)
  · rw [b] at h
    have i : (numerator (n+1)).2*(numerator (n+1)).2=0 := by omega
    have z : (numerator (n+1)).2=0 := (Int.mul_eq_zero.mp i).elim id id
    exact False.elim (q ⟨b,z⟩)
  have t := Int.mul_pos (show 0 < (numerator (n+1)).1-scale (n+1) by omega)
    (show 0 < (numerator (n+1)).1+scale (n+1) by omega)
  grind

theorem castGap (n : Nat) :
    (1:R) ≤ (scale (n+1):R)-((numerator (n+1)).1:R) := by
  have h := nonneg_intCast_of_nonneg (R:=R) (scale (n+1)-(numerator (n+1)).1-1)
    (by have i := integerGap n; omega)
  rw [Ring.intCast_sub,Ring.intCast_sub,Ring.intCast_one] at h
  grind

theorem isometry (h : channel (5/6) (2/3) B C) (n : Nat) :
    energy B C n=energy B C 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [repeatStep examples.1 h n,examples.2.1,ih]
    grind

def chord (B C : Nat → R × R) (n : Nat) :=
  gain (odd (B n)-odd (B 0)) (odd (C n)-odd (C 0))

theorem chordIdentity (h : channel (5/6) (2/3) B C) (n : Nat) :
    (scale n:R)*chord B C n=2*((scale n:R)-((numerator n).1:R))*energy B C 0 := by
  obtain ⟨i,j⟩ := orbit h n
  calc
    _ = (scale n:R)*(energy B C n+energy B C 0)-
      2*(odd (B 0)*((scale n:R)*odd (B n))+odd (C 0)*((scale n:R)*odd (C n))) := by
        unfold chord energy gain
        grind
    _ = _ := by
      rw [i,j,isometry h n]
      unfold energy gain
      grind

theorem chordBound (h : channel (5/6) (2/3) B C) (n : Nat) :
    2*energy B C 0 ≤ (scale (n+1):R)*chord B C (n+1) := by
  rw [chordIdentity h]
  have i := mul_le_mul_of_nonneg_right (castGap (R:=R) n) (nonnegative B C 0)
  grind

theorem noReturn (h : channel (5/6) (2/3) B C) (w : 0 < energy B C 0) (n : Nat) :
    ¬ (odd (B (n+1))=odd (B 0) ∧ odd (C (n+1))=odd (C 0)) := by
  rintro ⟨x,y⟩
  have k := chordBound h n
  unfold chord gain at k
  rw [x,y] at k
  grind

theorem noRepeat (h : channel (5/6) (2/3) B C) (w : 0 < energy B C 0) (m n : Nat) :
    ¬ (odd (B (m+(n+1)))=odd (B m) ∧ odd (C (m+(n+1)))=odd (C m)) := by
  have i := isometry h m
  have d : channel (5/6) (2/3) (fun j => B (m+j)) (fun j => C (m+j)) :=
    fun j => h (m+j)
  exact noReturn d (show 0 < energy B C m by grind) n

theorem lagBound (h : channel (5/6) (2/3) B C) (m n : Nat) :
    2*energy B C m ≤ (scale (n+1):R)*
      gain (odd (B (m+(n+1)))-odd (B m)) (odd (C (m+(n+1)))-odd (C m)) := by
  have d : channel (5/6) (2/3) (fun j => B (m+j)) (fun j => C (m+j)) :=
    fun j => h (m+j)
  exact chordBound d n

#check weights
#print axioms weights
#check center
#print axioms center
#check odd
#print axioms odd
#check flip
#print axioms flip
#check mix
#print axioms mix
#check turn
#print axioms turn
#check gain
#print axioms gain
#check ticket
#print axioms ticket
#check forward
#print axioms forward
#check backFirst
#print axioms backFirst
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check cancel
#print axioms cancel
#check signs
#print axioms signs
#check loadExt
#print axioms loadExt
#check flipValues
#print axioms flipValues
#check eliminate
#print axioms eliminate
#check reconstruct
#print axioms reconstruct
#check next
#print axioms next
#check drift
#print axioms drift
#check rotation
#print axioms rotation
#check roundTrip
#print axioms roundTrip
#check returnNeeds
#print axioms returnNeeds
#check returnEnough
#print axioms returnEnough
#check returnTest
#print axioms returnTest
#check residual
#print axioms residual
#check frequency
#print axioms frequency
#check determined
#print axioms determined
#check nominal
#print axioms nominal
#check band
#print axioms band
#check nearTicket
#print axioms nearTicket
#check nearLoad
#print axioms nearLoad
#check loadErrors
#print axioms loadErrors
#check unscale
#print axioms unscale
#check oneStepError
#print axioms oneStepError
#check scaledError
#print axioms scaledError
#check returnError
#print axioms returnError
#check channel
#print axioms channel
#check energy
#print axioms energy
#check bounded
#print axioms bounded
#check steps
#print axioms steps
#check archimedean
#print axioms archimedean
#check persistent
#print axioms persistent
#check boundedContrast
#print axioms boundedContrast
#check boundedSigns
#print axioms boundedSigns
#check nonnegative
#print axioms nonnegative
#check repeatStep
#print axioms repeatStep
#check powers
#print axioms powers
#check stepsMonotone
#print axioms stepsMonotone
#check growth
#print axioms growth
#check decay
#print axioms decay
#check noGrowth
#print axioms noGrowth
#check noDecay
#print axioms noDecay
#check persistentGain
#print axioms persistentGain
#check persists
#print axioms persists
#check channelFrequency
#print axioms channelFrequency
#check examples
#print axioms examples
#check transient
#print axioms transient
#check numerator
#print axioms numerator
#check scale
#print axioms scale
#check latticeStep
#print axioms latticeStep
#check residue
#print axioms residue
#check noIntegerReturn
#print axioms noIntegerReturn
#check orbit
#print axioms orbit
#check latticeNorm
#print axioms latticeNorm
#check scalePos
#print axioms scalePos
#check integerGap
#print axioms integerGap
#check castGap
#print axioms castGap
#check isometry
#print axioms isometry
#check chord
#print axioms chord
#check chordIdentity
#print axioms chordIdentity
#check chordBound
#print axioms chordBound
#check noReturn
#print axioms noReturn
#check noRepeat
#print axioms noRepeat
#check lagBound
#print axioms lagBound

end ReturnChannel
