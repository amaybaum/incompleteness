import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A finite profile lists probability, absolute pole reliability and
   complementary coordinate. The operational affinity cap is an input. -/
namespace ReliabilityMoments

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {u v η d c b M : R} {xs : List (R × R × R)}

def unit (u v : R) := 0 ≤ u ∧ 0 ≤ v ∧ u*u+v*v=1

def deficit (η d u v : R) := 1-η*u-d*v

def remaining (η d u v : R) := (1+d)*deficit η d u v-(u-η)*(u-η)

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by
  grind

theorem components (a : unit u v) : u ≤ 1 ∧ v ≤ 1 := by
  have i := square (u-1)
  have j := square (v-1)
  have k := square u
  have l := square v
  unfold unit at a
  grind

theorem same {x y : R} (p : 0 ≤ x) (q : 0 ≤ y) (e : x*x=y*y) : x=y := by
  have h : (x-y)*(x+y)=0 := by grind
  rw [zeroProduct] at h
  grind

theorem chord (a : unit η d) (k : unit u v) :
    2*deficit η d u v=(u-η)*(u-η)+(v-d)*(v-d) := by
  unfold unit deficit at *
  grind

theorem positive (a : unit η d) (k : unit u v) : 0 ≤ deficit η d u v := by
  have i := square (u-η)
  have j := square (v-d)
  have l := chord a k
  grind

theorem zeroDeficit (a : unit η d) (k : unit u v) :
    deficit η d u v=0 ↔ u=η := by
  constructor
  · intro h
    have i := square (u-η)
    have j := square (v-d)
    have l := chord a k
    have t : (u-η)*(u-η)=0 := by grind
    rw [zeroProduct] at t
    grind
  · intro h
    have p := a.2.2
    have q := k.2.2
    have j := same k.2.1 a.2.1 (by grind)
    unfold deficit
    grind

theorem conjugate (a : unit η d) (k : unit u v) :
    deficit η d u v*(1-η*u+d*v)=(u-η)*(u-η) := by
  have i := congrArg (fun x => x*(v*v)) a.2.2
  have j := congrArg (fun x => x*(η*η)) k.2.2
  have r := a.2.2
  have s := k.2.2
  unfold deficit
  grind

theorem factor (a : unit η d) (k : unit u v) :
    remaining η d u v=deficit η d u v*(η*u+d*(1-v)) := by
  unfold remaining
  rw [← conjugate a k]
  grind

theorem row (a : unit η d) (k : unit u v) : 0 ≤ remaining η d u v := by
  rw [factor a k]
  have i := mul_nonneg a.1 k.1
  have j := mul_nonneg a.2.1 (show 0 ≤ 1-v by have := (components k).2; grind)
  exact mul_nonneg (positive a k) (by grind)

theorem zeroRemaining (a : unit η d) (k : unit u v) :
    remaining η d u v=0 ↔ u=0 ∨ u=η := by
  rw [factor a k,zeroProduct,zeroDeficit a k]
  have i := mul_nonneg a.1 k.1
  have j := mul_nonneg a.2.1 (show 0 ≤ 1-v by have := (components k).2; grind)
  have h : u=0 ↔ v=1 := by
    have l := k.2.2
    constructor
    · intro b
      exact same k.2.1 (by grind) (by grind)
    · intro b
      exact same k.1 (by grind) (by grind)
  constructor
  · rintro (b | b)
    · exact .inr b
    have x : η*u=0 := by grind
    have y : d*(1-v)=0 := by grind
    rw [zeroProduct] at x y
    have l := a.2.2
    grind
  · grind

/-- Weight is the first entry. The two remaining entries are u,v. -/
def expect (xs : List (R × R × R)) (f : R → R → R) : R :=
  match xs with
  | [] => 0
  | r :: tail => r.1*f r.2.1 r.2.2 + expect tail f

def rows (xs : List (R × R × R)) :=
  ∀ r ∈ xs, 0 ≤ r.1 ∧ unit r.2.1 r.2.2

def support (xs : List (R × R × R)) (f : R → R → Prop) :=
  ∀ r ∈ xs, 0 < r.1 → f r.2.1 r.2.2

def weight (xs : List (R × R × R)) := expect xs (fun _ _ => 1)
def mean (xs : List (R × R × R)) := expect xs (fun x _ => x)
def moment (xs : List (R × R × R)) := expect xs (fun x _ => x*x)
def affinity (xs : List (R × R × R)) := expect xs (fun _ y => y)
def spread (xs : List (R × R × R)) (η : R) := expect xs (fun x _ => (x-η)*(x-η))

def profile (xs : List (R × R × R)) := rows xs ∧ weight xs=1

theorem combine {f : R → R → R} (k : rows xs) (n : ∀ x y, unit x y → 0 ≤ f x y) :
    0 ≤ expect xs f ∧ (expect xs f=0 ↔ support xs (fun x y => f x y=0)) := by
  unfold support
  induction xs with
  | nil => simp only [expect,List.not_mem_nil]; grind
  | cons r xs ih =>
    have h := k r (by simp)
    have s := ih (fun q e => k q (List.mem_cons_of_mem _ e))
    have a := n _ _ h.2
    have p := mul_nonneg h.1 a
    have z : r.1*f r.2.1 r.2.2=0 ↔ r.1=0 ∨ f r.2.1 r.2.2=0 := zeroProduct
    simp only [expect,List.mem_cons]
    grind

theorem expansion (xs : List (R × R × R)) (η d : R) :
    spread xs η=moment xs-2*η*mean xs+η*η*weight xs ∧
    expect xs (deficit η d)=weight xs-η*mean xs-d*affinity xs ∧
    expect xs (remaining η d)=(1+d)*(weight xs-η*mean xs-d*affinity xs)-spread xs η := by
  unfold spread moment mean weight affinity
  induction xs with
  | nil => simp only [expect]; grind
  | cons r xs ih =>
    simp only [expect]
    have k : remaining η d r.2.1 r.2.2 =
        (1+d)*(1-η*r.2.1-d*r.2.2)-(r.2.1-η)*(r.2.1-η) := rfl
    have z : deficit η d r.2.1 r.2.2=1-η*r.2.1-d*r.2.2 := rfl
    rw [k,z,ih.2.2,ih.2.1,ih.1]
    clear k z ih
    refine ⟨?_,?_,?_⟩ <;> grind

def gap (xs : List (R × R × R)) (η d c : R) := 1-η*mean xs-d*c

theorem exactCost (h : profile xs) (η d c : R) :
    gap xs η d c=expect xs (deficit η d)+d*(affinity xs-c) := by
  rw [(expansion xs η d).2.1,h.2]
  unfold gap
  grind

theorem quadraticCost (h : profile xs) (η d c : R) :
    (1+d)*gap xs η d c-spread xs η =
      expect xs (remaining η d)+(1+d)*(d*(affinity xs-c)) := by
  rw [(expansion xs η d).2.2,h.2]
  unfold gap
  grind

theorem cost (h : profile xs) (a : unit η d) (k : c ≤ affinity xs) :
    expect xs (deficit η d) ≤ gap xs η d c ∧
    (expect xs (deficit η d)=gap xs η d c ↔ d=0 ∨ c=affinity xs) := by
  rw [exactCost h]
  have i := mul_nonneg a.2.1 (show 0 ≤ affinity xs-c by grind)
  have z : d*(affinity xs-c)=0 ↔ d=0 ∨ affinity xs-c=0 := zeroProduct
  grind

theorem quadratic (h : profile xs) (a : unit η d) (k : c ≤ affinity xs) :
    spread xs η ≤ (1+d)*gap xs η d c := by
  have n := (combine (f := remaining η d) h.1 (fun _ _ r => row a r)).1
  have t := a.2.1
  have p := mul_nonneg (show 0 ≤ 1+d by grind) (mul_nonneg t (show 0 ≤ affinity xs-c by grind))
  have q := quadraticCost h η d c
  grind

theorem equality (h : profile xs) (a : unit η d) (k : c ≤ affinity xs) :
    spread xs η=(1+d)*gap xs η d c ↔
      (d=0 ∨ c=affinity xs) ∧ support xs (fun x _ => x=0 ∨ x=η) := by
  obtain ⟨n,z⟩ := combine (f := remaining η d) h.1 (fun _ _ r => row a r)
  have q := quadraticCost h η d c
  have t := a.2.1
  have p := mul_nonneg (show 0 ≤ 1+d by grind) (mul_nonneg t (show 0 ≤ affinity xs-c by grind))
  have w : (1+d)*(d*(affinity xs-c))=0 ↔ d=0 ∨ c=affinity xs := by
    rw [zeroProduct,zeroProduct]
    grind
  have y : support xs (fun x y => remaining η d x y=0) ↔
      support xs (fun x _ => x=0 ∨ x=η) := by
    exact ⟨fun f r m l => (zeroRemaining a (h.1 r m).2).mp (f r m l),
      fun f r m l => (zeroRemaining a (h.1 r m).2).mpr (f r m l)⟩
  rw [← w,← y,← z]
  grind

theorem allOrNothing (h : rows xs) :
    0 ≤ mean xs ∧ moment xs ≤ mean xs ∧
    (moment xs=mean xs →
      affinity xs=weight xs-mean xs ∧ support xs (fun x _ => x=0 ∨ x=1)) := by
  unfold mean moment affinity weight support
  induction xs with
  | nil => simp only [expect,List.not_mem_nil]; grind
  | cons r xs ih =>
    have a := h r (by simp)
    obtain ⟨i,j,q⟩ := ih (fun t e => h t (List.mem_cons_of_mem _ e))
    have m := mul_nonneg a.1 a.2.1
    have b := mul_nonneg m (show 0 ≤ 1-r.2.1 by have := (components a.2).1; grind)
    simp only [expect,List.mem_cons]
    refine ⟨by grind,by grind,?_⟩
    intro eq
    have l : r.1*r.2.1*(1-r.2.1)=0 := by grind
    have z := q (by grind)
    have g : r.1=0 ∨ r.2.1=0 ∨ r.2.1=1 := by
      rw [zeroProduct,zeroProduct] at l
      grind
    have e : r.1*r.2.2=r.1-r.1*r.2.1 := by
      rcases g with f | f | f
      · rw [f]; grind
      · have s := a.2.2.2
        have y := same a.2.2.1 (show (0:R) ≤ 1 by grind) (by grind)
        grind
      · have s := a.2.2.2
        have y := same a.2.2.1 (show (0:R) ≤ 0 by grind) (by grind)
        grind
    exact ⟨by grind,by grind⟩

theorem secondMoment (h : profile xs) : mean xs*mean xs ≤ moment xs := by
  have n : 0 ≤ spread xs (mean xs) :=
    (combine (f := fun x _ => (x-mean xs)*(x-mean xs)) h.1
      (fun x _ _ => square (x-mean xs))).1
  rw [(expansion xs (mean xs) 0).1,h.2] at n
  grind

theorem reduceGap (h : profile xs) (a : unit η d) (t : moment xs=η*mean xs) (c : R) :
    (1+d)*gap xs η d c-spread xs η=d*((1+d)*(1-c)-η*mean xs) := by
  rw [(expansion xs η d).1,h.2,t]
  have i := a.2.2
  unfold gap
  grind

theorem envelope (h : profile xs) (a : unit η d)
    (t : moment xs=η*mean xs) (k : c ≤ affinity xs) :
    η*mean xs ≤ (1+d)*(1-c) ∧
    (η*mean xs=(1+d)*(1-c) ↔
      c=affinity xs ∧ support xs (fun x _ => x=0 ∨ x=η)) := by
  by_cases z : d=0
  · have s := a.2.2
    have i : η=1 := same a.1 (by grind) (by grind)
    rw [i] at t ⊢
    obtain ⟨p,q⟩ := (allOrNothing h.1).2.2 (by grind)
    rw [h.2] at p
    rw [z]
    grind
  · have s := a.2.1
    have j : 0 < d := by grind
    have n := quadratic h a k
    have p := reduceGap h a t c
    have l := (Field.IsOrdered.mul_le_mul_iff_of_pos_left j).mp
      (show d*(η*mean xs) ≤ d*((1+d)*(1-c)) by grind)
    have y := equality h a k
    have f : d*((1+d)*(1-c)-η*mean xs)=0 ↔ (1+d)*(1-c)-η*mean xs=0 := by
      rw [zeroProduct]
      grind
    grind

/-- η is chosen to satisfy M=η*b, including the case b=M=0. -/
def region (η d b M c : R) :=
  0 ≤ b ∧ b*b ≤ M ∧ M ≤ b ∧ η*b ≤ (1+d)*(1-c)

def accounts (xs : List (R × R × R)) (b M c : R) :=
  profile xs ∧ mean xs=b ∧ moment xs=M ∧ c ≤ affinity xs

theorem necessary (a : unit η d) (t : M=η*b) (h : accounts xs b M c) :
    region η d b M c := by
  obtain ⟨p,x,y,k⟩ := h
  have i := allOrNothing p.1
  have j := secondMoment p
  have z := (envelope p a (by rw [x,y,t]) k).1
  unfold region
  grind

theorem fraction (a : unit η d) (t : M=η*b) (r : region η d b M c) :
    ∃ w, 0 ≤ w ∧ w ≤ 1 ∧ w*η=b := by
  obtain ⟨n,k,_,_⟩ := r
  have l : b ≤ η := by
    by_cases i : η < b
    · have j := a.1
      have z := mul_pos (show 0 < b by grind) (show 0 < b-η by grind)
      grind
    · grind
  by_cases z : η=0
  · exact ⟨0,by grind,by grind,by grind⟩
  have m := a.1
  have p : 0 < η := by grind
  have u : b/η*η=b := Field.div_mul_cancel z
  refine ⟨b/η,?_,?_,u⟩
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    grind

def atoms (w η d : R) := [(w,η,d),(1-w,0,1)]

theorem attain (a : unit η d) (t : M=η*b) (r : region η d b M c) :
    ∃ w, accounts (atoms w η d) b M c ∧ η*b=(1+d)*(1-affinity (atoms w η d)) := by
  obtain ⟨w,n,l,p⟩ := fraction a t r
  have k : profile (atoms w η d) := by
    constructor
    · simp only [rows,atoms,List.mem_cons,List.not_mem_nil,or_false]
      rintro s (i | i)
      · rw [i]
        exact ⟨n,a⟩
      · rw [i]
        exact ⟨by dsimp; grind,by dsimp; unfold unit; grind⟩
    · simp only [weight,atoms,expect]; grind
  have x : mean (atoms w η d)=b := by simp only [mean,atoms,expect]; grind
  have y : moment (atoms w η d)=M := by
    simp only [moment,atoms,expect]
    have z := congrArg (fun q => η*q) p
    grind
  have j : η*b=(1+d)*(1-affinity (atoms w η d)) := by
    simp only [affinity,atoms,expect]
    have z := congrArg (fun q => η*q) p
    have g := congrArg (fun q => w*q) a.2.2
    grind
  have e := r.2.2.2
  have g := a.2.1
  have s := (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < 1+d by grind)).mp
    (show (1+d)*c ≤ (1+d)*affinity (atoms w η d) by grind)
  exact ⟨w,⟨k,x,y,s⟩,j⟩

theorem characterization (a : unit η d) (t : M=η*b) :
    (∃ xs, accounts xs b M c) ↔ region η d b M c := by
  constructor
  · rintro ⟨xs,h⟩
    exact necessary a t h
  · intro r
    obtain ⟨w,k,_⟩ := attain a t r
    exact ⟨_,k⟩

theorem signed (a : unit η d) (t : M=η*b) :
    (∃ xs, accounts xs b M c ∧ accounts xs b M (-c)) ↔
      region η d b M c ∧ region η d b M (-c) := by
  constructor
  · rintro ⟨xs,h,k⟩
    exact ⟨necessary a t h,necessary a t k⟩
  · rintro ⟨r,s⟩
    obtain ⟨w,k,j⟩ := attain a t r
    have l := s.2.2.2
    have p := a.2.1
    have q := (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < 1+d by grind)).mp
      (show (1+d)*(-c) ≤ (1+d)*affinity (atoms w η d) by grind)
    exact ⟨_,k,k.1,k.2.1,k.2.2.1,q⟩

/-- A positive trial reliability suffices against any coefficient
    greater than one half at the horizontal endpoint. -/
theorem smallTrial {κ : R} (k : 1 < 2*κ) :
    ∃ x y, unit x y ∧ 0 < 1-y ∧ 1 < κ*(1+y) := by
  let w := 2*κ-1
  have a : 0 < w := by unfold w; grind
  have b : 0 < 1+w := by grind
  let t := w/(1+w)
  have e : (1+w)*t=w := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt b)
  have p : 0 < t := (Field.IsOrdered.mul_lt_mul_iff_of_pos_left b).mp (by grind)
  have q : t < 1 := (Field.IsOrdered.mul_lt_mul_iff_of_pos_left b).mp (by grind)
  have n := mul_pos p p
  have f := mul_pos p (show 0 < 1-t by grind)
  have h := mul_pos a p
  have l : 1+t*t < 2*κ := by
    have i : t < w := by grind
    unfold w at i
    grind
  let r := 1+t*t
  have hr : 0 < r := by unfold r; grind
  let x := 2*t/r
  let y := (1-t*t)/r
  have i : r*x=2*t := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt hr)
  have j : r*y=1-t*t := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt hr)
  refine ⟨x,y,⟨?_,?_,?_⟩,?_,?_⟩
  · exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left hr).mp (by grind)
  · exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left hr).mp (by grind)
  · have v : r*r*(x*x+y*y-1)=0 := by
      calc
        _ = r*x*(r*x)+r*y*(r*y)-r*r := by grind
        _ = 0 := by rw [i,j]; unfold r; grind
    rw [zeroProduct,zeroProduct] at v
    grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left hr).mp
    have s : r*(1-y)=2*(t*t) := by unfold r at j ⊢; grind
    grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left hr).mp
    have s : r*(κ*(1+y))=2*κ := by
      calc
        _ = κ*(r+r*y) := by grind
        _ = _ := by rw [j]; unfold r; grind
    have v : r < 2*κ := l
    grind

def uniform (η d κ : R) :=
  ∀ xs c, profile xs → c ≤ affinity xs → κ*spread xs η ≤ gap xs η d c

theorem single {κ : R} (h : uniform η d κ) (k : unit u v) :
    κ*((u-η)*(u-η)) ≤ 1-η*u-d*v := by
  have p : profile [(1,u,v)] := by
    constructor
    · simp only [rows,List.mem_cons,List.not_mem_nil,or_false]
      rintro r e
      rw [e]
      exact ⟨by dsimp; grind,k⟩
    · simp only [weight,expect]; grind
  have i := h _ v p (by simp only [affinity,expect]; grind)
  simp only [spread,gap,mean,expect] at i
  grind

theorem bestPossible {κ : R} (a : unit η d) (h : uniform η d κ) : (1+d)*κ ≤ 1 := by
  have b := a.2.2
  have n := a.2.1
  by_cases z : η=0
  · have i := same n (show (0:R) ≤ 1 by grind) (by grind)
    by_cases e : 1 < 2*κ
    · obtain ⟨x,y,t,q,r⟩ := smallTrial e
      have j := single h t
      have m := t.2.2
      have s := mul_pos q (show 0 < κ*(1+y)-1 by grind)
      have w := congrArg (fun l => κ*l) m
      rw [z,i] at j
      grind
    · rw [i]
      grind
  · have i := single h (show unit 0 1 by unfold unit; grind)
    have j := mul_le_mul_of_nonneg_left i (show 0 ≤ 1+d by grind)
    have p : 0 < η := by have := a.1; grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left (mul_pos p p)).mp (by grind)

theorem sharpConstant {κ : R} (a : unit η d) : uniform η d κ ↔ (1+d)*κ ≤ 1 := by
  constructor
  · exact bestPossible a
  · intro l ys z h k
    have p := quadratic h a k
    have m : 0 ≤ spread ys η := (combine (f := fun x _ => (x-η)*(x-η)) h.1
      (fun x _ _ => square (x-η))).1
    have t := mul_le_mul_of_nonneg_right l m
    have v := a.2.1
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < 1+d by grind)).mp (by grind)

#check unit
#print axioms unit
#check deficit
#print axioms deficit
#check remaining
#print axioms remaining
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check components
#print axioms components
#check same
#print axioms same
#check chord
#print axioms chord
#check positive
#print axioms positive
#check zeroDeficit
#print axioms zeroDeficit
#check conjugate
#print axioms conjugate
#check factor
#print axioms factor
#check row
#print axioms row
#check zeroRemaining
#print axioms zeroRemaining
#check expect
#print axioms expect
#check rows
#print axioms rows
#check support
#print axioms support
#check weight
#print axioms weight
#check mean
#print axioms mean
#check moment
#print axioms moment
#check affinity
#print axioms affinity
#check spread
#print axioms spread
#check profile
#print axioms profile
#check combine
#print axioms combine
#check expansion
#print axioms expansion
#check gap
#print axioms gap
#check exactCost
#print axioms exactCost
#check quadraticCost
#print axioms quadraticCost
#check cost
#print axioms cost
#check quadratic
#print axioms quadratic
#check equality
#print axioms equality
#check allOrNothing
#print axioms allOrNothing
#check secondMoment
#print axioms secondMoment
#check reduceGap
#print axioms reduceGap
#check envelope
#print axioms envelope
#check region
#print axioms region
#check accounts
#print axioms accounts
#check necessary
#print axioms necessary
#check fraction
#print axioms fraction
#check atoms
#print axioms atoms
#check attain
#print axioms attain
#check characterization
#print axioms characterization
#check signed
#print axioms signed
#check smallTrial
#print axioms smallTrial
#check uniform
#print axioms uniform
#check single
#print axioms single
#check bestPossible
#print axioms bestPossible
#check sharpConstant
#print axioms sharpConstant

end ReliabilityMoments
