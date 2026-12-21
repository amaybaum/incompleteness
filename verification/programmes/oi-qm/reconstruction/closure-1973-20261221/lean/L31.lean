import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A balanced mixer on an additive space. Multiplication by real
   scalars is written S and multiplication by i is written J. -/
namespace MixerForm

attribute [local instance] Semiring.natCast

variable {R V : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [IntModule V]
  {F q : V → R} {S : R → V → V} {J : V → V} {B : V → V → R}

/-- Archimedean approximation condition, with a signed integer m-k. -/
def cuts (R : Type) [Field R] [LE R] [LT R] :=
  ∀ t d c : R, 0 < d → ∃ n k m : Nat, c < (n:R)*d ∧
    (m:R) ≤ (n:R)*t+(k:R) ∧ (n:R)*t+(k:R) ≤ (m:R)+1

def roots (R : Type) [Field R] [LE R] :=
  ∀ x : R, 0 ≤ x → ∃ y : R, y*y=x

def action (S : R → V → V) : Prop :=
  (∀ x, S 1 x=x) ∧ (∀ r s x, S (r+s) x = S r x + S s x) ∧
  (∀ r x, S (-r) x = -(S r x))

def quarter (J : V → V) : Prop :=
  (∀ x y, J (x+y) = J x+J y) ∧ (∀ x, J (J x) = -x)

def phase (S : R → V → V) (J : V → V) (q : V → R) : Prop :=
  ∀ x t u, t*t+u*u = 1 → q (S t x + S u (J x)) = q x

def load (S : R → V → V) (h : R) (F : V → R) (x y : V) :=
  F x+F y=F (S h (x+y))+F (S h (x-y))

def centered (F : V → R) (x : V) := F x-F 0

def parallelogram (q : V → R) :=
  ∀ x y, q (x+y)+q (x-y)=2*q x+2*q y

def polar (q : V → R) (x y : V) := (q (x+y)-q x-q y)/2

/-- B is the real part of a positive Hermitian form. Its imaginary
    part under the convention conjugate-linear in x is B(J x,y). -/
def form (S : R → V → V) (J : V → V) (B : V → V → R) :=
  (∀ x y, B x y=B y x) ∧ (∀ x y z, B (x+y) z=B x z+B y z) ∧
  (∀ t x y, B (S t x) y=t*B x y) ∧ (∀ x y, B (J x) (J y)=B x y) ∧
  (∀ x, 0 ≤ B x x)

theorem localLaw {h : R} {x y : V} (pair : load S h F x y)
    (plus : load S h F (x+y) 0) (minus : load S h F (x-y) 0) :
    centered F (x+y)+centered F (x-y)=2*centered F x+2*centered F y := by
  unfold centered
  unfold load at *
  simp only [AddCommGroup.sub_eq_add_neg, AddCommGroup.neg_zero,
    AddCommMonoid.add_zero] at *
  grind

theorem allPairs {h : R} (mix : ∀ x y, load S h F x y) :
    parallelogram (centered F) :=
  fun x y => localLaw (mix x y) (mix _ 0) (mix _ 0)

theorem dark (par : parallelogram q) : q 0=0 := by
  have eq := par 0 0
  rw [AddCommMonoid.add_zero,AddCommGroup.sub_self] at eq
  grind

theorem diagonal (par : parallelogram q) (x : V) : polar q x x=q x := by
  have eq := par x x
  rw [AddCommGroup.sub_self,dark par] at eq
  unfold polar
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem swap (q : V → R) (x y : V) : polar q x y = polar q y x := by
  unfold polar
  rw [AddCommMonoid.add_comm x y]
  grind

theorem jensen (par : parallelogram q) (x y z : V) :
    polar q (x+y) z + polar q (x-y) z = 2*polar q x z := by
  have p := par x y
  have r := par (x+z) y
  have a : x+y+z=x+z+y := by grind
  have b : x-y+z=x+z-y := by grind
  unfold polar
  rw [a,b]
  grind

theorem additive (par : parallelogram q) (x y z : V) :
    polar q (x+y) z = polar q x z + polar q y z := by
  have p := jensen par x y z
  have r := jensen par y x z
  have s := jensen par 0 (x-y) z
  have t : polar q 0 z = 0 := by
    unfold polar
    rw [dark par, AddCommMonoid.zero_add]
    grind
  rw [AddCommMonoid.add_comm y x] at r
  rw [AddCommMonoid.zero_add, show (0:V)-(x-y)=y-x by grind] at s
  grind

theorem unitBound (par : parallelogram q) (nn : ∀ x, 0 ≤ q x)
    (rt : roots R) (rot : phase S J q) (act : action S)
    {t : R} (lo : 0 ≤ t) (hi : t ≤ 1) (x : V) : q (S t x) ≤ q x := by
  have sq := mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1+t by grind)
  obtain ⟨u,hu⟩ := rt (1-t*t) (by grind)
  have p := rot x t u (by grind)
  have m := rot x t (-u) (by grind)
  rw [act.2.2, ← AddCommGroup.sub_eq_add_neg] at m
  have l := par (S t x) (S u (J x))
  have g := nn (S u (J x))
  grind

theorem scaleNat {g : R → R} (add : ∀ x y, g (x+y)=g x+g y) (t : R) (n : Nat) :
    g ((n:R)*t)=(n:R)*g t := by
  induction n with
  | zero =>
    have e := add 0 0
    rw [AddCommMonoid.add_zero] at e
    grind
  | succ n ih =>
    rw [show ((n+1:Nat):R)*t=(n:R)*t+t by grind,add,ih]
    grind

theorem noPositive {g : R → R} (arch : cuts R)
    (add : ∀ x y, g (x+y)=g x+g y) (one : g 1=0) (c : R)
    (small : ∀ x, 0 ≤ x → x ≤ 1 → g x ≤ c) (t : R) : g t ≤ 0 := by
  by_cases h : 0 < g t
  · obtain ⟨n,k,m,large,lo,hi⟩ := arch t (g t) c h
    have nat0 (j : Nat) : g (j:R) = 0 := by
      have e := scaleNat add 1 j
      rw [Semiring.mul_one,one,Semiring.mul_zero] at e
      exact e
    let a := (n:R)*t+(k:R)
    have b := small (a-(m:R)) (by unfold a; grind) (by unfold a; grind)
    have e := add (a-(m:R)) (m:R)
    rw [AddCommGroup.sub_add_cancel,nat0] at e
    unfold a at e
    rw [add,scaleNat add,nat0] at e
    unfold a at b
    grind
  · grind

theorem boundedLinear {g : R → R} (arch : cuts R)
    (add : ∀ x y, g (x+y)=g x+g y) (c : R)
    (small : ∀ x, 0 ≤ x → x ≤ 1 → -c ≤ g x ∧ g x ≤ c) (t : R) :
    g t=t*g 1 := by
  let d := fun x => g x - x*g 1
  have linear : ∀ x y, d (x+y)=d x+d y := by
    intro x y
    unfold d
    rw [add]
    grind
  have nonpos (u : R) := noPositive arch linear (by unfold d; grind) (2*c)
    (by
      intro x lo hi
      have a := small x lo hi
      have b := small 1 (by grind) (by grind)
      have p := mul_nonneg (show 0 ≤ c+g 1 by grind) lo
      have k := mul_nonneg (show 0 ≤ c by grind) (show 0 ≤ 1-x by grind)
      unfold d
      grind) u
  have h := nonpos t
  have k := nonpos (-t)
  have eq := linear t (-t)
  have z := linear 0 0
  rw [AddCommGroup.add_neg_cancel] at eq
  rw [AddCommMonoid.add_zero] at z
  unfold d at *
  grind

theorem homogeneous (par : parallelogram q) (nn : ∀ x, 0 ≤ q x)
    (arch : cuts R) (rt : roots R) (rot : phase S J q) (act : action S)
    (t : R) (x y : V) : polar q (S t x) y=t*polar q x y := by
  have linear := boundedLinear (g := fun u => polar q (S u x) y) arch
    (by
      intro u v
      rw [act.2.1,additive par]) (q x+q y)
    (by
      intro u lo hi
      have bound := unitBound par nn rt rot act lo hi x
      have p := par (S u x) y
      have a := nn (S u x+y)
      have b := nn (S u x-y)
      have c := nn x
      have d := nn y
      unfold polar
      grind) t
  rw [act.1] at linear
  exact linear

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem byQuarter (rot : phase S J q) (act : action S) (x : V) :
    q (J x)=q x := by
  have z := act.2.1 0 0 x
  rw [AddCommMonoid.add_zero] at z
  have zero : S 0 x = 0 := by grind
  have h := rot x 0 1 (by grind)
  rw [act.1,zero,AddCommMonoid.zero_add] at h
  exact h

theorem obtainForm (par : parallelogram q) (nn : ∀ x, 0 ≤ q x)
    (arch : cuts R) (rt : roots R) (rot : phase S J q) (act : action S)
    (j : quarter J) : form S J (polar q) := by
  refine ⟨swap q,additive par,homogeneous par nn arch rt rot act,?_,?_⟩
  · intro x y
    unfold polar
    rw [← j.1,byQuarter rot act,byQuarter rot act,byQuarter rot act]
  · intro x
    rw [diagonal par]
    exact nn x

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rightAdd (h : form S J B) (x y z : V) : B z (x+y)=B z x+B z y := by
  rw [h.1 z,h.2.1,h.1 x,h.1 y]

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rightScale (h : form S J B) (t : R) (x y : V) : B y (S t x)=t*B y x := by
  rw [h.1 y,h.2.2.1,h.1 x]

theorem negLeft (h : form S J B) (x y : V) : B (-x) y= -B x y := by
  have a := h.2.1 (-x) x y
  have b := h.2.1 0 0 y
  rw [AddCommGroup.neg_add_cancel] at a
  rw [AddCommMonoid.add_zero] at b
  grind

theorem skew (h : form S J B) (j : quarter J) (x y : V) : B (J x) y = -B x (J y) := by
  have e := h.2.2.2.1 (J x) y
  rw [j.2,negLeft h] at e
  exact e.symm

theorem complexLaw (h : form S J B) (j : quarter J) (x y : V) (a b : R) :
    B x (S a y + S b (J y)) = a*B x y - b*B (J x) y ∧
    B (J x) (S a y + S b (J y)) = b*B x y + a*B (J x) y ∧
    B (J y) x = -B (J x) y ∧ B (J x) x=0 := by
  have p := skew h j x y
  have t := skew h j x x
  rw [h.1 x] at t
  simp only [rightAdd h,rightScale h,h.2.2.2.1]
  rw [h.1 (J y)]
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem diagonalSum (h : form S J B) (x y : V) :
    B (x+y) (x+y) = B x x + 2*B x y + B y y := by
  rw [h.2.1,rightAdd h,rightAdd h,h.1 y x]
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem diagonalScale (h : form S J B) (t : R) (x : V) :
    B (S t x) (S t x)=t*t*B x x := by
  rw [h.2.2.1,rightScale h]
  grind

theorem diagonalPar (h : form S J B) :
    parallelogram (fun x => B x x) := by
  intro x y
  have e : B x (-y)= -B x y := by rw [h.1 x,negLeft h,h.1 y]
  have k : B (-y) (-y)=B y y := by rw [negLeft h,h.1 y,negLeft h]; grind
  dsimp only
  rw [AddCommGroup.sub_eq_add_neg,diagonalSum h,diagonalSum h,e,k]
  grind

theorem recover (h : form S J B) (x y : V) :
    polar (fun z => B z z) x y = B x y := by
  unfold polar
  dsimp only
  rw [diagonalSum h]
  grind

theorem diagonalPhase (h : form S J B) (j : quarter J) :
    phase S J (fun x => B x x) := by
  intro x t u unit
  have k := (complexLaw h j x x t u).2.2.2
  have p : B x (J x)=0 := by rw [h.1 x,k]
  dsimp only
  rw [diagonalSum h,diagonalScale h,diagonalScale h,h.2.2.1,
    rightScale h,p,h.2.2.2.1]
  have g := congrArg (fun a => a*B x x) unit
  grind

theorem characterized (arch : cuts R) (rt : roots R) (act : action S)
    (j : quarter J) {r : R} (half : r*r=1/2) :
    ((∀ x y, load S r F x y) ∧ (∀ x, F 0 ≤ F x) ∧ phase S J F) ↔
    ∃ B, form S J B ∧ ∀ x, F x = F 0 + B x x := by
  constructor
  · rintro ⟨mix,nn,rot⟩
    have par := allPairs mix
    have nn' : ∀ x, 0 ≤ centered F x := by
      intro x
      have := nn x
      unfold centered
      grind
    have rot' : phase S J (centered F) := by
      intro x t u h
      unfold centered
      rw [rot x t u h]
    refine ⟨polar (centered F), obtainForm par nn' arch rt rot' act j, ?_⟩
    intro x
    rw [diagonal par]
    unfold centered
    grind
  · rintro ⟨B,h,eq⟩
    refine ⟨?_,?_,?_⟩
    · intro x y
      unfold load
      rw [eq x,eq y,eq (S r (x+y)),eq (S r (x-y)),diagonalScale h,diagonalScale h,half]
      have p := diagonalPar h x y
      grind
    · intro x
      have p := h.2.2.2.2 x
      have g := eq x
      grind
    · intro x t u unit
      have e := diagonalPhase h j x t u unit
      dsimp only at e
      rw [eq (S t x + S u (J x)),eq x,e]

theorem integerScale (par : parallelogram q) (act : action S) (n : Nat)
    (x y : V) : polar q (S (n:R) x) y=(n:R)*polar q x y := by
  have p := scaleNat (g := fun t => polar q (S t x) y)
    (by intro u v; rw [act.2.1,additive par]) 1 n
  rw [Semiring.mul_one,act.1] at p
  exact p

theorem integerPower (par : parallelogram q) (act : action S) (n : Nat)
    (x : V) : q (S (n:R) x)=(n:R)*(n:R)*q x := by
  rw [← diagonal par,integerScale par act,swap q,integerScale par act,diagonal par]
  grind

theorem minimum (arch : cuts R) (act : action S) (par : parallelogram q)
    (c : R) (bound : ∀ x, c ≤ q x) (x : V) : 0 ≤ q x := by
  by_cases neg : q x < 0
  · obtain ⟨n,k,m,large,_,_⟩ := arch 0 (-q x) (-c) (by grind)
    have t := bound (S ((n+1:Nat):R) x)
    rw [integerPower par act,Semiring.natCast_succ] at t
    have g := natCast_le_natCast_of_le (R := R) 0 n (Nat.zero_le n)
    rw [Semiring.natCast_zero] at g
    have w := mul_nonneg (mul_nonneg g g) (show 0 ≤ -q x by grind)
    grind
  · grind

theorem saturated (arch : cuts R) (act : action S)
    {r : R} (mix : ∀ x y, load S r F x y)
    (a b : R) (bound : ∀ x, a ≤ F x ∧ F x ≤ b) (x : V) : F x=F 0 := by
  have par := allPairs mix
  have neg : parallelogram (fun x => -(centered F x)) := by
    intro u v
    have p := par u v
    grind
  have lo := minimum arch act par (a-F 0)
    (by intro y; have := bound y; unfold centered; grind) x
  have hi := minimum arch act neg (F 0-b)
    (by intro y; have := bound y; unfold centered; grind) x
  unfold centered at lo hi
  grind

theorem lowerBounded (arch : cuts R) (rt : roots R) (act : action S)
    (j : quarter J) {r : R} (half : r*r=1/2) (c : R) (bound : ∀ x, c ≤ F x) :
    ((∀ x y, load S r F x y) ∧ phase S J F) ↔
    ∃ B, form S J B ∧ ∀ x, F x = F 0 + B x x := by
  rw [← characterized arch rt act j half]
  constructor
  · rintro ⟨mix,rot⟩
    refine ⟨mix,?_,rot⟩
    intro x
    have low := minimum arch act (allPairs mix) (c-F 0)
      (by intro y; have := bound y; unfold centered; grind) x
    unfold centered at low
    grind
  · rintro ⟨mix,_,rot⟩
    exact ⟨mix,rot⟩

def wave (S : R → V → V) (J : V → V) (x : V) (a b : R) :=
  S a x + S b (J x)

theorem twoModes (h : form S J B) (j : quarter J) (x y : V) (a b c d : R) :
    B (wave S J x a b + wave S J y c d) (wave S J x a b + wave S J y c d) =
    (a*a+b*b)*B x x + (c*c+d*d)*B y y +
      2*(a*c+b*d)*B x y - 2*(a*d-b*c)*B (J x) y := by
  have single (v : V) (t u : R) :
      B (wave S J v t u) (wave S J v t u) = (t*t+u*u)*B v v := by
    obtain ⟨p,q',_,z⟩ := complexLaw h j v v t u
    unfold wave
    rw [h.2.1,h.2.2.1,h.2.2.1,p,q',z]
    grind
  rw [diagonalSum h,single,single]
  obtain ⟨p,q',_,_⟩ := complexLaw h j x y c d
  unfold wave
  rw [h.2.1,h.2.2.1,h.2.2.1,p,q']
  grind

#check cuts
#print axioms cuts
#check roots
#print axioms roots
#check action
#print axioms action
#check quarter
#print axioms quarter
#check phase
#print axioms phase
#check load
#print axioms load
#check centered
#print axioms centered
#check parallelogram
#print axioms parallelogram
#check polar
#print axioms polar
#check form
#print axioms form
#check localLaw
#print axioms localLaw
#check allPairs
#print axioms allPairs
#check dark
#print axioms dark
#check diagonal
#print axioms diagonal
#check swap
#print axioms swap
#check jensen
#print axioms jensen
#check additive
#print axioms additive
#check unitBound
#print axioms unitBound
#check scaleNat
#print axioms scaleNat
#check noPositive
#print axioms noPositive
#check boundedLinear
#print axioms boundedLinear
#check homogeneous
#print axioms homogeneous
#check byQuarter
#print axioms byQuarter
#check obtainForm
#print axioms obtainForm
#check rightAdd
#print axioms rightAdd
#check rightScale
#print axioms rightScale
#check negLeft
#print axioms negLeft
#check skew
#print axioms skew
#check complexLaw
#print axioms complexLaw
#check diagonalSum
#print axioms diagonalSum
#check diagonalScale
#print axioms diagonalScale
#check diagonalPar
#print axioms diagonalPar
#check recover
#print axioms recover
#check diagonalPhase
#print axioms diagonalPhase
#check characterized
#print axioms characterized
#check integerScale
#print axioms integerScale
#check integerPower
#print axioms integerPower
#check minimum
#print axioms minimum
#check saturated
#print axioms saturated
#check lowerBounded
#print axioms lowerBounded
#check wave
#print axioms wave
#check twoModes
#print axioms twoModes

end MixerForm
