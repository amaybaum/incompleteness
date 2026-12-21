import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/-!
Root masses encode the two hypotheses. Square roots are supplied
as nonnegative scalars. A common finite randomized channel can retain
a history alone, or the history and an independently returned interior.
-/
namespace RepeatedEvidence

variable {X Y R : Type} [Field R]

def total : List X → (X → R) → R
  | [], _ => 0
  | x::xs, f => f x + total xs f

def affinity (xs : List X) (p q : X → R) := total xs (fun x => p x*q x)

theorem append (xs ys : List X) (f : X → R) :
    total (xs ++ ys) f = total xs f + total ys f := by
  induction xs with
  | nil => simp only [List.nil_append,total,AddCommMonoid.zero_add]
  | cons x xs ih => simp only [List.cons_append,total,ih,Semiring.add_assoc]

theorem row (ys : List Y) (k f : Y → R) (a : R) :
    total ys (fun y => k y*a + f y) = total ys k * a + total ys f := by
  induction ys with
  | nil => simp only [total,Semiring.zero_mul,AddCommMonoid.zero_add]
  | cons y ys ih =>
    simp only [total,ih]
    grobner

/-- Summing the split input overlap over the output alphabet. -/
theorem splitMass (xs : List X) (ys : List Y) (k : X → Y → R)
    (p q : X → R) (unit : ∀ x, total ys (k x) = 1) :
    affinity xs p q = total ys (fun y => total xs (fun x => k x y*(p x*q x))) := by
  induction xs with
  | nil =>
    simp only [affinity,total]
    clear unit
    induction ys with
    | nil => rfl
    | cons y ys ih => rw [total, AddCommMonoid.zero_add]; exact ih
  | cons x xs ih =>
    change p x*q x + affinity xs p q =
      total ys (fun y => k x y*(p x*q x) + total xs (fun i => k i y*(p i*q i)))
    rw [ih,row,unit,Semiring.one_mul]

def cross : List X → List Y → List (X × Y)
  | [], _ => []
  | x::xs, ys => ys.map (Prod.mk x) ++ cross xs ys

theorem product (xs : List X) (ys : List Y) (p q : X → R) (u v : Y → R) :
    affinity (cross xs ys) (fun z => p z.1*u z.2) (fun z => q z.1*v z.2) =
      affinity xs p q * affinity ys u v := by
  have aux : ∀ x, affinity (ys.map (Prod.mk x)) (fun z => p z.1*u z.2)
      (fun z => q z.1*v z.2) = p x*q x*affinity ys u v := by
    intro x
    induction ys with
    | nil => simp only [List.map_nil,affinity,total,Semiring.mul_zero]
    | cons y ys ih =>
      simp only [List.map_cons,affinity,total] at *
      grobner
  induction xs with
  | nil => simp only [cross,affinity,total,Semiring.zero_mul]
  | cons x xs ih =>
    simp only [cross,affinity,append,total] at *
    rw [aux,ih]
    grobner

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

omit [LawfulOrderLT R] in
theorem compare (xs : List X) (f g : X → R) (h : ∀ x ∈ xs, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Std.le_refl _
  | cons x xs ih =>
    rw [total,total]
    exact OrderedAdd.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem quadratic (xs : List X) (w p q : X → R) (h : ∀ x, 0 ≤ w x) (a b : R) :
    0 ≤ a^2*total xs (fun x => w x*(p x)^2) + b^2*total xs (fun x => w x*(q x)^2)
       - 2*a*b*total xs (fun x => w x*(p x*q x)) := by
  induction xs with
  | nil => simp only [total,Semiring.mul_zero]; grind
  | cons x xs ih =>
    have z := mul_nonneg (h x) (sq_nonneg (a := a*p x-b*q x))
    have eq : w x*(a*p x-b*q x)^2 =
        a^2*(w x*(p x)^2) + b^2*(w x*(q x)^2) - 2*a*b*(w x*(p x*q x)) := by grobner
    rw [eq] at z
    simp only [total]
    grind

/-- Cauchy-Schwarz for one output, including a zero mass on either side. -/
theorem column (P Q d : R) (p : 0 ≤ P) (q : 0 ≤ Q)
    (h : ∀ a b, 0 ≤ a^2*P^2 + b^2*Q^2 - 2*a*b*d) : d ≤ P*Q := by
  by_cases pos : 0 < P*Q
  · have t := h Q P
    have e : Q^2*P^2 + P^2*Q^2 - 2*Q*P*d = 2*(P*Q)*(P*Q-d) := by grobner
    rw [e] at t
    have g : 0 ≤ P*Q-d := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < 2*(P*Q) by grind)).mp
      rw [Semiring.mul_zero]
      exact t
    grind
  · have aux : ∀ x : R, 0 ≤ d^2*x^2 - 2*(x^2+1)*d*d → d = 0 := by
      intro x t
      have eq : d^2*x^2 - 2*(x^2+1)*d*d = -(d*x)^2-2*d^2 := by grobner
      rw [eq] at t
      have i : 0 ≤ (d*x)^2 := sq_nonneg
      have j : 0 ≤ d^2 := sq_nonneg
      exact Field.of_pow_eq_zero d 2 (by grind)
    have same : P*Q = 0 := by have := mul_nonneg p q; grind
    rw [same]
    rcases Field.of_mul_eq_zero same with a | b
    · have t := h (Q^2+1) d
      rw [a] at t
      have := aux Q (by grind)
      grind
    · have t := h d (P^2+1)
      rw [b] at t
      have := aux P (by grind)
      grind

/-- A single row-stochastic kernel transports both squared input arrays.
The equations concern all listed outputs. -/
def Channel (xs : List X) (ys : List Y) (p q : X → R) (P Q : Y → R) :=
  ∃ k : X → Y → R, (∀ x y, 0 ≤ k x y) ∧ (∀ x, total ys (k x) = 1) ∧
  ∀ y ∈ ys, (0 ≤ P y ∧ 0 ≤ Q y) ∧
    total xs (fun x => k x y*(p x)^2) = (P y)^2 ∧
    total xs (fun x => k x y*(q x)^2) = (Q y)^2

theorem dataProcessing (xs : List X) (ys : List Y) (p q : X → R) (P Q : Y → R)
    (h : Channel xs ys p q P Q) : affinity xs p q ≤ affinity ys P Q := by
  obtain ⟨k,pos,unit,out⟩ := h
  rw [splitMass xs ys k p q unit]
  apply compare
  intro y hy
  obtain ⟨⟨a,b⟩,l,r⟩ := out y hy
  apply column (P y) (Q y) _ a b
  intro s t
  rw [← l,← r]
  exact quadratic xs _ p q (fun x => pos x y) s t

def Factor (e η : R) := 0 ≤ e ∧ 2*e ≤ 1 ∧ 0 ≤ η ∧ η^2 = 4*e*(1-e)

/-- u,v are roots of masses for false,true on side zero.
w,z are roots of masses for false,true on side one. -/
def Split (e p q u v w z : R) :=
  0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ u ∧ 0 ≤ v ∧ 0 ≤ w ∧ 0 ≤ z ∧
  u^2 + v^2 = p^2 ∧ w^2 + z^2 = q^2 ∧ v^2 ≤ e*p^2 ∧ w^2 ≤ e*q^2

/-- Same ordered-field comparison as in FreeFlight.fromSquares. -/
theorem leRoot (l r : R) (p : 0 ≤ r) (h : l^2 ≤ r^2) : l ≤ r := by
  by_cases ok : l ≤ r
  · exact ok
  have t := mul_pos (show 0 < l-r by grind) (show 0 < l+r by grind)
  rw [show (l-r)*(l+r) = l^2-r^2 by grobner] at t
  grind

theorem mulBound (a b c d : R) (p : 0 ≤ b) (i : a ≤ b) (j : c ≤ d)
    (pc : 0 ≤ c) : a*c ≤ b*d :=
  Std.le_trans (mul_le_mul_of_nonneg_right i pc) (mul_le_mul_of_nonneg_left j p)

/-- A single conditional decision. Zero-mass histories need no division. -/
theorem binary (e η p q u v w z : R) (f : Factor e η) (h : Split e p q u v w z) :
    u*w + v*z ≤ η*(p*q) := by
  obtain ⟨pe,small,pη,root⟩ := f
  obtain ⟨pp,pq,pu,pv,pw,pz,x,y,lo,hi⟩ := h
  have s : 0 ≤ 1-e := by grind
  have m := mul_nonneg pp pq
  have correct : (1-e)*(p*q) ≤ u*z := by
    apply leRoot _ _ (mul_nonneg pu pz)
    rw [show ((1-e)*(p*q))^2 = ((1-e)*p^2)*((1-e)*q^2) by grobner,
      show (u*z)^2 = u^2*z^2 by grobner]
    exact mulBound _ _ _ _ sq_nonneg (by grind) (by grind)
      (mul_nonneg s sq_nonneg)
  have wrong : v*w ≤ e*(p*q) := by
    apply leRoot _ _ (mul_nonneg pe m)
    rw [show (e*(p*q))^2 = (e*p^2)*(e*q^2) by grobner,
      show (v*w)^2 = v^2*w^2 by grobner]
    exact mulBound _ _ _ _ (mul_nonneg pe sq_nonneg)
      lo hi sq_nonneg
  have pos := mul_nonneg (show 0 ≤ 1-2*e by grind) m
  have ge : (1-2*e)*(p*q) ≤ u*z-v*w := by grind
  have sq := mulBound _ _ _ _ (Std.le_trans pos ge) ge ge pos
  rw [← Semiring.pow_two, ← Semiring.pow_two] at sq
  have id : (u*w + v*z)^2 + (u*z-v*w)^2 =
      (η*(p*q))^2 + ((1-2*e)*(p*q))^2 := by grobner
  apply leRoot _ _ (mul_nonneg pη m)
  grind

def leaves : Nat → List Bool → List (List Bool)
  | 0, h => [h]
  | n+1, h => leaves n (false::h) ++ leaves n (true::h)

/-- P and Q tabulate root masses at reversed decision prefixes. -/
def Reliable (e : R) (P Q : List Bool → R) : Nat → List Bool → Prop
  | 0, h => 0 ≤ P h ∧ 0 ≤ Q h
  | n+1, h => Split e (P h) (Q h) (P (false::h)) (P (true::h))
        (Q (false::h)) (Q (true::h)) ∧
      Reliable e P Q n (false::h) ∧ Reliable e P Q n (true::h)

theorem power (η : R) (p : 0 ≤ η) (n : Nat) : 0 ≤ η^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact mul_nonneg ih p

theorem history (e η : R) (P Q : List Bool → R) (f : Factor e η) (n : Nat)
    (h : List Bool) (r : Reliable e P Q n h) :
    affinity (leaves n h) P Q ≤ η^n*(P h*Q h) := by
  induction n generalizing h with
  | zero =>
    rw [leaves, affinity, total,total,Semiring.add_zero,Semiring.pow_zero,Semiring.one_mul]
    exact Std.le_refl _
  | succ n ih =>
    rw [Reliable] at r
    obtain ⟨s,l,t⟩ := r
    have bound := binary _ _ _ _ _ _ _ _ f s
    have both := OrderedAdd.add_le_add (ih _ l) (ih _ t)
    rw [← Semiring.left_distrib] at both
    have g := mul_le_mul_of_nonneg_left bound (power η f.2.2.1 n)
    rw [leaves,affinity,append,Semiring.pow_succ,Semiring.mul_assoc]
    exact Std.le_trans both g

theorem closedInput (xs : List X) (p q : X → R) (P Q : List Bool → R)
    (e η : R) (n : Nat) (f : Factor e η) (i : P [] = 1) (j : Q [] = 1)
    (r : Reliable e P Q n []) (h : Channel xs (leaves n []) p q P Q) :
    affinity xs p q ≤ η^n := by
  have bound := history _ _ _ _ f _ _ r
  rw [i,j,Semiring.mul_one,Semiring.mul_one] at bound
  exact Std.le_trans (dataProcessing _ _ _ _ _ _ h) bound

theorem independentReturn (xs : List X) (ys : List Y) (p q : X → R) (u v : Y → R)
    (P Q : List Bool → R) (e η : R) (n : Nat) (f : Factor e η)
    (i : P [] = 1) (j : Q [] = 1) (r : Reliable e P Q n [])
    (a : 0 ≤ affinity ys u v)
    (h : Channel xs (cross ys (leaves n [])) p q
      (fun z => u z.1*P z.2) (fun z => v z.1*Q z.2)) :
    affinity xs p q ≤ affinity ys u v * η^n := by
  have d := dataProcessing _ _ _ _ _ _ h
  rw [product] at d
  have bound := history _ _ _ _ f _ _ r
  rw [i,j,Semiring.mul_one,Semiring.mul_one] at bound
  exact Std.le_trans d (mul_le_mul_of_nonneg_left bound a)

theorem strict (e η : R) (f : Factor e η) (h : 2*e < 1) : η < 1 := by
  obtain ⟨_,_,q,eq⟩ := f
  have p : 0 < 1-2*e := by grind
  have i := mul_pos p p
  have t : (1-2*e)*(1-2*e) = 1-η^2 := by grobner
  rw [t] at i
  by_cases lo : 1 ≤ η
  · have r := mul_le_mul_of_nonneg_right lo q
    rw [Semiring.one_mul,← Semiring.pow_two] at r
    grind
  · grind

/-- Copying a decision error with certainty violates the next conditional test. -/
theorem copied (e p q u v w z : R) (small : e < 1) (pos : 0 < p)
    (copy : v = p) : ¬ Split e p q u v w z := by
  intro h
  have bad := h.2.2.2.2.2.2.2.2.1
  rw [copy] at bad
  have pp : 0 < p^2 := by rw [Semiring.pow_two]; exact mul_pos pos pos
  have r := (Field.IsOrdered.mul_lt_mul_iff_of_pos_right pp).mpr small
  rw [Semiring.one_mul] at r
  exact (Std.not_le_of_gt r) bad

/-- Independent bits with the same conditional error at each node. -/
def coin (a b : R) : List Bool → R
  | [] => 1
  | false::h => a*coin a b h
  | true::h => b*coin a b h

theorem coinPos (a b : R) (pa : 0 ≤ a) (pb : 0 ≤ b) (h : List Bool) :
    0 ≤ coin a b h := by
  induction h with
  | nil => rw [coin]; exact zero_le_one
  | cons j h ih =>
    cases j
    · exact mul_nonneg pa ih
    · exact mul_nonneg pb ih

theorem sharp (a b : R) (pa : 0 ≤ a) (pb : 0 ≤ b) (norm : a^2+b^2 = 1)
    (small : 2*b^2 ≤ 1) (n : Nat) :
    Factor (b^2) (2*a*b) ∧ Reliable (b^2) (coin a b) (coin b a) n [] ∧
      affinity (leaves n []) (coin a b) (coin b a) = (2*a*b)^n := by
  have f : Factor (b^2) (2*a*b) := by
    refine ⟨sq_nonneg,small,?_,by grobner⟩
    exact mul_nonneg (mul_nonneg (by grind) pa) pb
  have all : ∀ h : List Bool, Reliable (b^2) (coin a b) (coin b a) n h ∧
      affinity (leaves n h) (coin a b) (coin b a) =
        (2*a*b)^n*(coin a b h*coin b a h) := by
    induction n with
    | zero =>
      intro h
      refine ⟨⟨coinPos _ _ pa pb h,coinPos _ _ pb pa h⟩,?_⟩
      rw [leaves,affinity,total,total,Semiring.add_zero,Semiring.pow_zero,Semiring.one_mul]
    | succ k ih =>
      intro h
      obtain ⟨l,s⟩ := ih (false::h)
      obtain ⟨r,t⟩ := ih (true::h)
      refine ⟨⟨?_,l,r⟩,?_⟩
      · refine ⟨coinPos _ _ pa pb h,coinPos _ _ pb pa h,
          coinPos _ _ pa pb _,coinPos _ _ pa pb _,coinPos _ _ pb pa _,coinPos _ _ pb pa _,
          ?_,?_,?_,?_⟩
        · simp only [coin]; grobner
        · simp only [coin]; grobner
        · simp only [coin]; apply Std.le_of_eq; grobner
        · simp only [coin]; apply Std.le_of_eq; grobner
      · rw [leaves,affinity,append]
        unfold affinity at s t
        rw [s,t,Semiring.pow_succ]
        simp only [coin]
        grobner
  refine ⟨f,(all []).1,?_⟩
  rw [(all []).2,coin,coin,Semiring.one_mul,Semiring.mul_one]

attribute [local instance] Semiring.natCast

/-- An elementary finite ceiling without logs. -/
theorem discount (η : R) (p : 0 ≤ η) (n : Nat) :
    (1+(n:R)*(1-η))*η^n ≤ 1 := by
  induction n with
  | zero =>
    rw [Semiring.natCast_zero, Semiring.zero_mul, Semiring.add_zero, Semiring.pow_zero,
      Semiring.one_mul]
    exact Std.le_refl _
  | succ n ih =>
    have ge : 0 ≤ (n:R) := natCast_nonneg
    have nn := mul_nonneg (show 0 ≤ (n:R)+1 by grind) (sq_nonneg (a := 1-η))
    have e : ((n:R)+1)*(1-η)^2 =
        1+(n:R)*(1-η) - (1+((n:R)+1)*(1-η))*η := by grobner
    rw [e] at nn
    have lo : (1+((n:R)+1)*(1-η))*η ≤ 1+(n:R)*(1-η) := by grind
    rw [Semiring.natCast_succ,Semiring.pow_succ,CommSemiring.mul_comm (η^n),← Semiring.mul_assoc]
    exact Std.le_trans (mul_le_mul_of_nonneg_right lo (power η p n)) ih

theorem finiteBound (B C e η : R) (n : Nat) (p : 0 ≤ C) (f : Factor e η)
    (q : 2*e < 1) (h : B ≤ C*η^n) : (n:R)*((1-η)*B) ≤ C-B := by
  have lt := strict _ _ f q
  have ge : 0 ≤ (n:R) := natCast_nonneg
  have extra := mul_nonneg ge (show 0 ≤ 1-η by grind)
  have x := mul_le_mul_of_nonneg_left h (show 0 ≤ 1+(n:R)*(1-η) by grind)
  have y := mul_le_mul_of_nonneg_left (discount η f.2.2.1 n) p
  rw [Semiring.mul_one] at y
  have eq : (1+(n:R)*(1-η))*(C*η^n) = C*((1+(n:R)*(1-η))*η^n) := by grobner
  rw [eq] at x
  have u := Std.le_trans x y
  grind

theorem finiteSupply (B C e η : R) (p : 0 ≤ C) (b : 0 < B)
    (f : Factor e η) (q : 2*e < 1)
    (arch : ∀ d M : R, 0 < d → ∃ n : Nat, M < (n:R)*d) :
    ∃ n : Nat, ¬ B ≤ C*η^n := by
  have lt := strict _ _ f q
  have pos := mul_pos (show 0 < 1-η by grind) b
  obtain ⟨n,large⟩ := arch _ (C-B) pos
  exact ⟨n,fun h => (Std.not_le_of_gt large) (finiteBound B C e η n p f q h)⟩

/-- For log base two the right side is the additional input distance in bits.
Positive affinity and positive discount avoid infinite distances. -/
theorem logBudget (L : R → R)
    (logMul : ∀ x y, 0 < x → 0 < y → L (x*y) = L x + L y)
    (logOrder : ∀ x y, 0 < x → x ≤ y → L x ≤ L y)
    (B C η : R) (n : Nat) (p : 0 < B) (c : 0 < C) (h : 0 < η)
    (t : B ≤ C*η^n) : (n:R)*(-L η) ≤ -L B - (-L C) := by
  have aux : ∀ k : Nat, 0 < η^k ∧ L (η^k) = (k:R)*L η := by
    intro k
    induction k with
    | zero =>
      have one := logMul 1 1 zero_lt_one zero_lt_one
      rw [Semiring.one_mul] at one
      rw [Semiring.pow_zero,Semiring.natCast_zero,Semiring.zero_mul]
      exact ⟨zero_lt_one,by grind⟩
    | succ k ih =>
      rw [Semiring.pow_succ,logMul _ _ ih.1 h,ih.2,Semiring.natCast_succ]
      exact ⟨mul_pos ih.1 h,by grobner⟩
  have q := logOrder _ _ p t
  rw [logMul _ _ c (aux n).1,(aux n).2] at q
  grind

/-- A sum of absolute probability errors at most δ².
For total variation at most ε take δ² = 2ε. -/
def Near (xs : List X) (p u : X → R) (δ : R) :=
  0 ≤ δ ∧ ∃ t : X → R, total xs t ≤ δ^2 ∧
    ∀ x ∈ xs, 0 ≤ p x ∧ 0 ≤ u x ∧
      (p x)^2 - (u x)^2 ≤ t x ∧ (u x)^2 - (p x)^2 ≤ t x

theorem difference (xs : List X) (p u : X → R) (δ : R) (h : Near xs p u δ) :
    total xs (fun x => (p x-u x)^2) ≤ δ^2 := by
  obtain ⟨_,t,hi,pt⟩ := h
  refine Std.le_trans (compare xs _ t ?_) hi
  intro x hx
  obtain ⟨a,b,c,d⟩ := pt x hx
  by_cases gt : u x ≤ p x
  · have n := mul_nonneg b (show 0 ≤ p x-u x by grind)
    have e : (p x-u x)^2 = (p x)^2 - (u x)^2 - 2*(u x*(p x-u x)) := by grobner
    rw [e]
    grind
  · have n := mul_nonneg a (show 0 ≤ u x-p x by grind)
    have e : (p x-u x)^2 = (u x)^2 - (p x)^2 - 2*(p x*(u x-p x)) := by grobner
    rw [e]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem subtract (xs : List X) (p u q : X → R) :
    affinity xs p q - affinity xs u q = total xs (fun x => (p x-u x)*q x) := by
  induction xs with
  | nil => simp only [affinity,total]; grobner
  | cons x xs ih =>
    simp only [affinity,total] at *
    grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem exchange (xs : List X) (p q : X → R) : affinity xs p q = affinity xs q p := by
  unfold affinity
  rw [show (fun x => p x*q x) = (fun x => q x*p x) by funext x; grobner]

theorem stability (xs : List X) (p u q : X → R) (δ : R)
    (h : Near xs p u δ) (n : total xs (fun x => (q x)^2) ≤ 1) :
    affinity xs p q - affinity xs u q ≤ δ := by
  have en := difference xs p u δ h
  rw [subtract, ← Semiring.mul_one δ]
  apply column δ 1 _ h.1 zero_le_one
  intro a b
  have aux := quadratic xs (fun _ => 1) (fun x => p x-u x) q
    (fun _ => zero_le_one) a b
  simp only [Semiring.one_mul] at aux
  have l := mul_le_mul_of_nonneg_left en (sq_nonneg (a := a))
  have r := mul_le_mul_of_nonneg_left n (sq_nonneg (a := b))
  rw [Semiring.pow_two (1:R),Semiring.one_mul]
  grind

/-- Both errors must control the entire interior and record together.
U and V are the ideal product roots, g and h the actual output roots. -/
theorem approximateReturn (xs : List X) (ys : List Y) (p q : X → R) (u v : Y → R)
    (P Q : List Bool → R) (e η : R) (n : Nat) (f : Factor e η)
    (i : P [] = 1) (j : Q [] = 1) (r : Reliable e P Q n [])
    (a : 0 ≤ affinity ys u v) (g h : Y × List Bool → R) (δ₀ δ₁ : R) :
    let zs := cross ys (leaves n [])
    let U := fun z : Y × List Bool => u z.1*P z.2
    let V := fun z : Y × List Bool => v z.1*Q z.2
    Channel xs zs p q g h → Near zs g U δ₀ → Near zs h V δ₁ →
    total zs (fun z => (h z)^2) ≤ 1 → total zs (fun z => (U z)^2) ≤ 1 →
    affinity xs p q ≤ affinity ys u v * η^n + δ₀ + δ₁ := by
  intro zs U V k g₀ g₁ nh nU
  have bound := history _ _ _ _ f _ _ r
  rw [i,j,Semiring.mul_one,Semiring.mul_one] at bound
  have cap : affinity zs U V ≤ affinity ys u v * η^n := by
    have eq : affinity zs U V =
        affinity ys u v * affinity (leaves n []) P Q := product ys (leaves n []) u v P Q
    rw [eq]
    exact mul_le_mul_of_nonneg_left bound a
  have z₀ := stability zs _ _ h _ g₀ nh
  have z₁ := stability zs _ _ U _ g₁ nU
  rw [exchange zs h U, exchange zs V U] at z₁
  have d := dataProcessing _ _ _ _ _ _ k
  grind

#check total
#print axioms total
#check affinity
#print axioms affinity
#check append
#print axioms append
#check row
#print axioms row
#check splitMass
#print axioms splitMass
#check cross
#print axioms cross
#check product
#print axioms product
#check compare
#print axioms compare
#check quadratic
#print axioms quadratic
#check column
#print axioms column
#check Channel
#print axioms Channel
#check dataProcessing
#print axioms dataProcessing
#check Factor
#print axioms Factor
#check Split
#print axioms Split
#check leRoot
#print axioms leRoot
#check mulBound
#print axioms mulBound
#check binary
#print axioms binary
#check leaves
#print axioms leaves
#check Reliable
#print axioms Reliable
#check power
#print axioms power
#check history
#print axioms history
#check closedInput
#print axioms closedInput
#check independentReturn
#print axioms independentReturn
#check strict
#print axioms strict
#check copied
#print axioms copied
#check coin
#print axioms coin
#check coinPos
#print axioms coinPos
#check sharp
#print axioms sharp
#check discount
#print axioms discount
#check finiteBound
#print axioms finiteBound
#check finiteSupply
#print axioms finiteSupply
#check logBudget
#print axioms logBudget
#check Near
#print axioms Near
#check difference
#print axioms difference
#check subtract
#print axioms subtract
#check exchange
#print axioms exchange
#check stability
#print axioms stability
#check approximateReturn
#print axioms approximateReturn

end RepeatedEvidence
