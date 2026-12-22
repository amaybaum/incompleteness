import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Same unnormalized lottery difference and TV convention as SignedTangent.
   A single response law is constructed for the whole square of inputs. -/
namespace CommonWitness

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {b c z x d g : R}

def sign (R : Type) [Field R] (i : Bool) : R := if i then 1 else -1

def sum4 (f : Bool → Bool → R) :=
  f true true+f true false+f false true+f false false

def table (f : Bool → Bool → R) :=
  sum4 f=1 ∧ ∀ i j, 0 ≤ f i j

def mass (d g : R) := (1+d+g)/2

/-- Left minus right, multiplied by the common lottery denominator. -/
def diff (F : R → R → Bool → Bool → R) (d g : R) (s a i j : Bool) :=
  d*F 0 (sign R a) i j + (mass d g-d)*F (-(sign R s)) 0 i j -
    F (-g*sign R s) (d*sign R a) i j - (mass d g-1)*F (sign R s) 0 i j

def tv (f : Bool → Bool → R) (r : R) :=
  ∀ Q : Bool → Bool → R, (∀ i j, 0 ≤ Q i j ∧ Q i j ≤ 1) →
    let z := sum4 (fun i j => Q i j*f i j);
    -r ≤ z ∧ z ≤ r

def zProb (F : R → R → Bool → Bool → R) (z : R) (i : Bool) :=
  F z 0 i true + F z 0 i false

def xProb (F : R → R → Bool → Bool → R) (x : R) (j : Bool) :=
  F 0 x true j + F 0 x false j

def pole (F : R → R → Bool → Bool → R) := zProb F 1 true - zProb F (-1) true

def equator (F : R → R → Bool → Bool → R) := xProb F 1 true - xProb F (-1) true

def box (x : R) := -1 ≤ x ∧ x ≤ 1

def interval (x : R) := 0 ≤ x ∧ x ≤ 1

def raw (u v : R) (i j : Bool) := 1+sign R i*u+sign R j*v

def size [DecidableLE R] (x : R) := if 0 ≤ x then x else -x

def positive [DecidableLE R] (x : R) := if 0 ≤ x then x else 0

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem reverse (R : Type) [Field R] (i : Bool) : sign R (!i)= -sign R i := by
  cases i <;> simp [sign] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scaled (x : R) (i : Bool) : sign R i*(x*sign R i)=x := by
  cases i <;> simp [sign] <;> grind

theorem signed (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] (i : Bool) : box (sign R i) := by
  cases i <;> simp [sign,box] <;> grind

theorem product {u v : R} (p : box u) (q : box v) : box (u*v) := by
  unfold box at *
  have i := mul_nonneg (show 0 ≤ 1+u by grind) (show 0 ≤ 1+v by grind)
  have j := mul_nonneg (show 0 ≤ 1-u by grind) (show 0 ≤ 1-v by grind)
  have k := mul_nonneg (show 0 ≤ 1+u by grind) (show 0 ≤ 1-v by grind)
  have l := mul_nonneg (show 0 ≤ 1-u by grind) (show 0 ≤ 1+v by grind)
  grind

variable [DecidableLE R]

/-- Four times the probability moved into a deficient cell. -/
def debt (u v : R) (i j : Bool) := positive (-(raw u v i j))

def law (b c z x : R) (i j : Bool) :=
  (raw (b*z) (c*x) i j + debt (b*z) (c*x) i j - debt (b*z) (c*x) i (!j))/4

theorem zeroDebt {u v : R} {i j : Bool} (p : 0 ≤ raw u v i j) : debt u v i j=0 := by
  unfold debt positive
  split <;> grind

theorem repair {u v : R} (p : box u) (i j : Bool) :
    0 ≤ raw u v i j + debt u v i j - debt u v i (!j) := by
  have k := (product (signed R i) p).1
  unfold debt positive raw
  rw [reverse]
  split <;> split <;> grind

theorem firstLaw (b c z x : R) (i : Bool) :
    law b c z x i true + law b c z x i false = (1+sign R i*(b*z))/2 := by
  unfold law raw
  simp only [Bool.not_true,Bool.not_false,sign,if_true,Bool.false_eq_true,if_false]
  grind

theorem service (p : box b) (q : box z) (c x : R) : table (law b c z x) := by
  constructor
  · unfold sum4
    rw [AddCommMonoid.add_assoc (law b c z x true true+law b c z x true false),
        firstLaw,firstLaw]
    simp only [sign,if_true,Bool.false_eq_true,if_false]
    grind
  · intro i j
    have h := repair (v := c*x) (product p q) i j
    unfold law
    grind

theorem affineCell (b c z x : R) (i j : Bool)
    (h : ∀ k, 0 ≤ raw (b*z) (c*x) i k) :
    law b c z x i j=raw (b*z) (c*x) i j/4 := by
  unfold law
  rw [zeroDebt (h j),zeroDebt (h (!j))]
  grind

theorem polar (p : box b) (q : box z) (c : R) (i j : Bool) :
    law b c z 0 i j=(1+sign R i*(b*z))/4 := by
  have a := (product (signed R i) (product p q)).1
  rw [affineCell _ _ _ _ _ _ (by intro k; unfold raw; grind)]
  unfold raw
  grind

theorem balanced (p : box c) (q : box x) (b : R) (i j : Bool) :
    law b c 0 x i j=(1+sign R j*(c*x))/4 := by
  have h (k : Bool) := (product (signed R k) (product p q)).1
  rw [affineCell _ _ _ _ _ _ (by intro k; have := h k; unfold raw; grind)]
  unfold raw
  grind

theorem anchors (p : box b) (q : box c) :
    equator (law b c)=c ∧ pole (law b c)=b ∧
    ∀ i j, law b c 1 0 i j+law b c (-1) 0 i j=law b c 0 1 i j+law b c 0 (-1) i j := by
  have t : box (1:R) := by unfold box; grind
  have n : box (-1:R) := by unfold box; grind
  unfold equator pole xProb zProb
  simp only [polar p t,polar p n,balanced q t,balanced q n]
  refine ⟨?_,?_,?_⟩
  · simp only [sign,if_true]; grind
  · simp only [sign,if_true]; grind
  · intro i j
    grind

omit [DecidableLE R] in
theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem disk (h : b*b+c*c ≤ 1) (u : z*z+x*x ≤ 1) (i j : Bool) :
    law b c z x i j=(1+sign R i*(b*z)+sign R j*(c*x))/4 := by
  apply affineCell
  intro k
  have a := square (b+sign R i*z)
  have v := square (c+sign R k*x)
  have s : sign R i*z*(sign R i*z)=z*z := by cases i <;> simp [sign] <;> grind
  have t : sign R k*x*(sign R k*x)=x*x := by cases k <;> simp [sign] <;> grind
  unfold raw
  grind

theorem correction (p : box b) (q : box c) (d g : R) (s a i j : Bool) :
    let u := b*(-g*sign R s)
    let v := c*(d*sign R a)
    4*diff (law b c) d g s a i j = debt u v i (!j) - debt u v i j := by
  have r : box (-sign R s) := by have := signed R s; unfold box at *; grind
  unfold diff
  rw [balanced q (signed R a),polar p r,polar p (signed R s)]
  unfold law mass raw
  dsimp only
  grind

theorem signedCost {u v r : R} {i j : Bool} (p : box u) (h : 0 ≤ r) :
    -(4*r) ≤ debt u v i (!j)-debt u v i j ↔ -(sign R i*u)-sign R j*v ≤ 1+4*r := by
  have k := (product (signed R i) p).1
  have l : raw u v i j+raw u v i (!j)=2+2*(sign R i*u) := by
    unfold raw
    rw [reverse]
    grind
  unfold debt positive
  split <;> split <;> unfold raw at * <;> grind

theorem magnitude (u : R) : 0 ≤ size u ∧ ∃ i : Bool, sign R i*u= -(size u) := by
  unfold size
  split
  · exact ⟨by grind,false,by simp [sign]; grind⟩
  · exact ⟨by grind,true,by simp [sign]; grind⟩

theorem worst {u v : R} (p : box u) (q : box v) :
    ∃ i j, sign R i*u= -(size u) ∧ sign R j*v= -(size v) ∧
      debt u v i (!j)=0 ∧ debt u v (!i) j=0 ∧ debt u v (!i) (!j)=0 := by
  obtain ⟨m,i,a⟩ := magnitude u
  obtain ⟨n,j,b⟩ := magnitude v
  have h := (product (signed R i) p).1
  have k := (product (signed R j) q).1
  refine ⟨i,j,a,b,zeroDebt ?_,zeroDebt ?_,zeroDebt ?_⟩ <;>
    unfold raw <;> simp only [reverse] <;> grind

omit [DecidableLE R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rearrange (f : Bool → Bool → R) (i j : Bool) :
    sum4 f=f i j+f i (!j)+f (!i) j+f (!i) (!j) := by
  unfold sum4
  cases i <;> cases j <;> simp only [Bool.not_true,Bool.not_false] <;> grind

omit [DecidableLE R] in
theorem twoCells {f : Bool → Bool → R} {i j : Bool} {h r : R}
    (p : 0 ≤ h) (k : h ≤ 4*r) (a : 4*f i j= -h) (b : 4*f i (!j)=h)
    (c : 4*f (!i) j=0) (d : 4*f (!i) (!j)=0) : tv f r := by
  intro Q ok
  dsimp only
  rw [rearrange _ i j]
  have clause (x y : Bool) := mul_nonneg (ok x y).1 p
  have r1 := mul_le_mul_of_nonneg_right (ok i j).2 p
  have r2 := mul_le_mul_of_nonneg_right (ok i (!j)).2 p
  have m := clause i j
  have n := clause i (!j)
  have v1 := congrArg (fun z => Q i j*z) a
  have v2 := congrArg (fun z => Q i (!j)*z) b
  have v3 := congrArg (fun z => Q (!i) j*z) c
  have v4 := congrArg (fun z => Q (!i) (!j)*z) d
  grind

theorem lower {u v r : R} {f : Bool → Bool → R} (p : box u) (q : box v)
    (k : 0 ≤ r) (shift : ∀ i j, 4*f i j=debt u v i (!j)-debt u v i j)
    (ok : tv f r) : size u+size v ≤ 1+4*r := by
  obtain ⟨i,j,a,b,_⟩ := worst p q
  let Q := fun x y : Bool => if x=i ∧ y=j then (1:R) else 0
  have l := (ok Q (by intro x y; unfold Q; split <;> grind)).1
  rw [rearrange _ i j] at l
  have m : (!i) ≠ i := by cases i <;> decide
  have n : (!j) ≠ j := by cases j <;> decide
  simp [Q,m,n] at l
  have eq := shift i j
  have t := (signedCost (v := v) (i := i) (j := j) p k).mp (by grind)
  grind

theorem upper {u v r : R} {f : Bool → Bool → R} (p : box u) (q : box v)
    (k : 0 ≤ r) (shift : ∀ i j, 4*f i j=debt u v i (!j)-debt u v i j)
    (h : size u+size v ≤ 1+4*r) : tv f r := by
  obtain ⟨i,j,a,b,c,l,m⟩ := worst p q
  have nd : 0 ≤ debt u v i j := by unfold debt positive; split <;> grind
  have max := (signedCost (v := v) (i := i) (j := j) p k).mpr (by grind)
  apply twoCells (i := i) (j := j) nd (by grind)
  · rw [shift,c]; grind
  · rw [shift,Bool.not_not,c]; grind
  · rw [shift,l,m]; grind
  · rw [shift,Bool.not_not,l,m]; grind

theorem scaling (b : R) (h : 0 ≤ g) (s : Bool) :
    size (b*(g*sign R s))=g*size b ∧ size (b*(-g*sign R s))=g*size b := by
  by_cases z : 0 ≤ b
  · have k := mul_nonneg h z
    cases s <;> simp only [size,sign,if_true,Bool.false_eq_true,if_false,if_pos z] <;>
      split <;> split <;> grind
  · have k := mul_nonneg h (show 0 ≤ -b by grind)
    cases s <;> simp only [size,sign,if_true,Bool.false_eq_true,if_false,if_neg z] <;>
      split <;> split <;> grind

variable {r : R}

omit [DecidableLE R] in
theorem supplies (p : box b) (q : box c) (nd : interval d) (ng : interval g)
    (k : 0 ≤ r) (s a : Bool) :
    box (b*(-g*sign R s)) ∧ box (c*(d*sign R a)) ∧ 0 ≤ mass d g*r := by
  unfold interval at nd ng
  exact ⟨product p (product (by unfold box; grind) (signed R s)),
      product q (product (by unfold box; grind) (signed R a)),
      mul_nonneg (by unfold mass; grind) k⟩

theorem fullNecessary (p : box b) (q : box c) (nd : interval d) (ng : interval g)
    (k : 0 ≤ r) (s a : Bool) (h : tv (diff (law b c) d g s a) (mass d g*r)) :
    d*size c+g*size b ≤ 1+2*(1+d+g)*r := by
  obtain ⟨u,v,w⟩ := supplies p q nd ng k s a
  have t := lower u v w (correction p q d g s a) h
  rw [(scaling b ng.1 s).2,(scaling c nd.1 a).1] at t
  unfold mass at t
  grind

theorem fullSufficient (p : box b) (q : box c) (nd : interval d) (ng : interval g)
    (k : 0 ≤ r) (s a : Bool) (h : d*size c+g*size b ≤ 1+2*(1+d+g)*r) :
    tv (diff (law b c) d g s a) (mass d g*r) := by
  obtain ⟨u,v,w⟩ := supplies p q nd ng k s a
  apply upper u v w (correction p q d g s a)
  rw [(scaling b ng.1 s).2,(scaling c nd.1 a).1]
  unfold mass
  grind

theorem cellCost (p : box b) (q : box c) (nd : interval d) (ng : interval g)
    (k : 0 ≤ r) (s a : Bool) :
    -(mass d g*r) ≤ diff (law b c) d g s a s (!a) ↔ d*c+g*b ≤ 1+2*(1+d+g)*r := by
  obtain ⟨u,_,w⟩ := supplies p q nd ng k s a
  have t := signedCost (v := c*(d*sign R a)) (i := s) (j := !a) u w
  rw [← correction p q d g s a s (!a),reverse R a] at t
  have y := congrArg (fun x => x*c) (scaled d a)
  have z := congrArg (fun x => x*b) (scaled (-g) s)
  unfold mass at t ⊢
  grind

/- An ordinary conditional randomization, including a null first branch. -/
omit [DecidableLE R] in
theorem randomize {f : Bool → R} {m : R} (p : 0 ≤ f true) (q : 0 ≤ f false)
    (h : f true+f false=m) :
    ∃ u, interval u ∧ f true=m*u ∧ f false=m*(1-u) := by
  by_cases t : 0 < m
  · let u := f true/m
    have v : m*u=f true := by
      rw [CommSemiring.mul_comm]
      exact Field.div_mul_cancel (Preorder.ne_of_gt t)
    have l := (Field.IsOrdered.mul_le_mul_iff_of_pos_left t).mp
      (show m*0 ≤ m*u by grind)
    have k := (Field.IsOrdered.mul_le_mul_iff_of_pos_left t).mp
      (show m*u ≤ m*1 by grind)
    exact ⟨u,⟨l,k⟩,v.symm,by grind⟩
  · exact ⟨0,by unfold interval; grind,by grind,by grind⟩

theorem simultaneous (p : box b) (q : box c) :
    ∃ F : R → R → Bool → Bool → R,
      equator F=c ∧ pole F=b ∧
      (∀ i j, F 1 0 i j+F (-1) 0 i j=F 0 1 i j+F 0 (-1) i j) ∧
      (∀ z x, box z → table (F z x) ∧ ∀ i, ∃ u, interval u ∧
        F z x i true=(1+sign R i*(b*z))/2*u ∧
        F z x i false=(1+sign R i*(b*z))/2*(1-u)) ∧
      ∀ d g, interval d → interval g → ∀ r, 0 ≤ r → ∀ s a,
        (tv (diff F d g s a) (mass d g*r) ↔ d*size c+g*size b ≤ 1+2*(1+d+g)*r) ∧
        (-(mass d g*r) ≤ diff F d g s a s (!a) ↔ d*c+g*b ≤ 1+2*(1+d+g)*r) := by
  obtain ⟨l,m,n⟩ := anchors p q
  refine ⟨law b c,l,m,n,?_,?_⟩
  · intro z x k
    have h := service p k c x
    refine ⟨h,?_⟩
    intro i
    exact randomize (f := law b c z x i) (h.2 i true) (h.2 i false) (firstLaw b c z x i)
  · intro d g nd ng r h s a
    exact ⟨⟨fullNecessary p q nd ng h s a,fullSufficient p q nd ng h s a⟩,
      cellCost p q nd ng h s a⟩

theorem omittedDirection (h : 0 ≤ r) (s a : Bool) :
    tv (diff (law (1/5) 1) (24/25) (7/25) s a) (mass (24/25) (7/25)*r) ↔
      1/280 ≤ r := by
  have p : box (1/5:R) := by unfold box; grind
  have q : box (1:R) := by unfold box; grind
  have nd : interval (24/25:R) := by unfold interval; grind
  have ng : interval (7/25:R) := by unfold interval; grind
  have t := Iff.intro (fullNecessary p q nd ng h s a) (fullSufficient p q nd ng h s a)
  rw [t]
  unfold size
  split <;> split <;> grind

theorem opposed (d g : R) (nd : interval d) (ng : interval g) (s a : Bool) :
    0 ≤ diff (law (-1) (-1)) d g s a s (!a) := by
  have p : box (-1:R) := by unfold box; grind
  have k := cellCost p p nd ng (r := 0) (by grind) s a
  unfold interval at nd ng
  grind

#check sign
#print axioms sign
#check sum4
#print axioms sum4
#check table
#print axioms table
#check mass
#print axioms mass
#check diff
#print axioms diff
#check tv
#print axioms tv
#check zProb
#print axioms zProb
#check xProb
#print axioms xProb
#check pole
#print axioms pole
#check equator
#print axioms equator
#check box
#print axioms box
#check interval
#print axioms interval
#check raw
#print axioms raw
#check size
#print axioms size
#check positive
#print axioms positive
#check reverse
#print axioms reverse
#check scaled
#print axioms scaled
#check signed
#print axioms signed
#check product
#print axioms product
#check debt
#print axioms debt
#check law
#print axioms law
#check zeroDebt
#print axioms zeroDebt
#check repair
#print axioms repair
#check firstLaw
#print axioms firstLaw
#check service
#print axioms service
#check affineCell
#print axioms affineCell
#check polar
#print axioms polar
#check balanced
#print axioms balanced
#check anchors
#print axioms anchors
#check square
#print axioms square
#check disk
#print axioms disk
#check correction
#print axioms correction
#check signedCost
#print axioms signedCost
#check magnitude
#print axioms magnitude
#check worst
#print axioms worst
#check rearrange
#print axioms rearrange
#check twoCells
#print axioms twoCells
#check lower
#print axioms lower
#check upper
#print axioms upper
#check scaling
#print axioms scaling
#check supplies
#print axioms supplies
#check fullNecessary
#print axioms fullNecessary
#check fullSufficient
#print axioms fullSufficient
#check cellCost
#print axioms cellCost
#check randomize
#print axioms randomize
#check simultaneous
#print axioms simultaneous
#check omittedDirection
#print axioms omittedDirection
#check opposed
#print axioms opposed

end CommonWitness
