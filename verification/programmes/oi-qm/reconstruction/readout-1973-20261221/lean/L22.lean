import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Finite hidden states, observable events and adaptive composition. -/
namespace HiddenAccess

variable {R X I : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def Bounded (f : X → R) : Prop := ∀ x, 0 ≤ f x ∧ f x ≤ 1

def total (f : X → R) : List X → R
  | [] => 0
  | x :: xs => f x + total f xs

def mean (xs : List X) (p f : X → R) := total (fun x => p x*f x) xs

def Law (xs : List X) (p : X → R) : Prop :=
  (∀ x, 0 ≤ p x) ∧ total p xs = 1

def gap (xs : List X) (p q f : X → R) := mean xs p f - mean xs q f

section Distinction

variable [DecidableLE R]

/-- The discriminator for the positive part of p-q. -/
def tag (p q : X → R) (x : X) : R := if p x ≤ q x then 0 else 1
def mass (p q : X → R) (x : X) := if p x ≤ q x then q x-p x else p x-q x
def tv (xs : List X) (p q : X → R) := total (mass p q) xs / 2

/-- At a hidden state, the test f is a randomized yes probability. -/
def mistake (p q f : X → R) (x : X) :=
  if p x ≤ q x then f x else 1-f x

def loss (xs : List X) (p q f : X → R) :=
  total (fun x => mass p q x * mistake p q f x) xs

theorem tagTest (p q : X → R) : Bounded (tag p q) := by
  intro x
  unfold tag
  split <;> grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem point (p q f : X → R) (x : X) :
    2*((p x-q x)*f x + mass p q x*mistake p q f x)
      = mass p q x + p x-q x := by
  unfold mass mistake
  split <;> grind

/-- Unnormalized masses need the correction term on the right. -/
theorem identity (xs : List X) (p q f : X → R) :
    2*(gap xs p q f + loss xs p q f) = 2*tv xs p q + total p xs - total q xs := by
  unfold gap mean loss tv
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    simp only [total]
    have h := point p q f x
    grind

theorem trade {xs : List X} {p q : X → R} (hp : Law xs p) (hq : Law xs q)
    (f : X → R) : gap xs p q f + loss xs p q f = tv xs p q := by
  have h := identity xs p q f
  rw [hp.2,hq.2] at h
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem zeroLoss (xs : List X) (p q : X → R) :
    loss xs p q (tag p q) = 0 := by
  unfold loss
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [total,ih]
    unfold mistake tag
    split <;> grind

theorem lossBounds (xs : List X) {p q f : X → R} (np : ∀ x, 0 ≤ p x)
    (nq : ∀ x, 0 ≤ q x) (bf : Bounded f) :
    0 ≤ loss xs p q f ∧ loss xs p q f ≤
      mean xs p (mistake p q f) + mean xs q (mistake p q f) := by
  unfold loss mean
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    simp only [total]
    have np₁ := np x
    have nq₁ := nq x
    have tf := bf x
    have e : 0 ≤ mistake p q f x := by unfold mistake; split <;> grind
    have nm : 0 ≤ mass p q x := by unfold mass; split <;> grind
    have cap : mass p q x ≤ p x + q x := by unfold mass; split <;> grind
    have lo := mul_nonneg nm e
    have hi := mul_le_mul_of_nonneg_right cap e
    grind

theorem optimum {xs : List X} {p q : X → R} (hp : Law xs p) (hq : Law xs q) :
    gap xs p q (tag p q) = tv xs p q ∧ ∀ f, Bounded f → gap xs p q f ≤ tv xs p q := by
  constructor
  · have h := trade hp hq (tag p q)
    rw [zeroLoss] at h
    grind
  · intro f bf
    have lo := (lossBounds xs hp.1 hq.1 bf).1
    have eq := trade hp hq f
    grind

/-- A bound on every accessible contrast is equivalent to a lower
    bound on each accessible discriminator's weighted mistakes. -/
theorem inaccessible {xs : List X} {p q : X → R} (hp : Law xs p) (hq : Law xs q)
    (A : (X → R) → Prop) (d : R) :
    (∀ f, A f → gap xs p q f ≤ d) ↔ (∀ f, A f → tv xs p q-d ≤ loss xs p q f) := by
  constructor
  · intro h f a
    have := h f a
    have := trade hp hq f
    grind
  · intro h f a
    have := h f a
    have := trade hp hq f
    grind

theorem imperfectRecovery {xs : List X} {p q f : X → R}
    (hp : Law xs p) (hq : Law xs q) (bf : Bounded f) {d a b : R}
    (limit : gap xs p q f ≤ d)
    (left : mean xs p (mistake p q f) ≤ a)
    (right : mean xs q (mistake p q f) ≤ b) :
    tv xs p q ≤ d+a+b := by
  have := trade hp hq f
  have := (lossBounds xs hp.1 hq.1 bf).2
  grind

end Distinction

/-- A bounded-depth decision tree. K pulls two continuation effects
    through one common binary instrument, including its state update. -/
def Tree (stop : (X → R) → Prop) (K : I → (X → R) → (X → R) → X → R) :
    Nat → (X → R) → Prop
  | 0, f => stop f
  | n+1, f => stop f ∨ ∃ i g h,
      Tree stop K n g ∧ Tree stop K n h ∧ f = K i g h

def Available (stop : (X → R) → Prop) (K : I → (X → R) → (X → R) → X → R)
    (f : X → R) : Prop := ∃ n, Tree stop K n f

omit [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- To certify a whole menu it suffices to prove an invariant on
    terminal tests and close it under each conditional step. -/
theorem invariant {stop B : (X → R) → Prop} {K : I → (X → R) → (X → R) → X → R}
    (base : ∀ f, stop f → B f)
    (step : ∀ i g h, B g → B h → B (K i g h)) :
    ∀ f, Available stop K f → B f := by
  rintro f ⟨n,t⟩
  induction n generalizing f with
  | zero => exact base f t
  | succ n ih =>
    rw [Tree] at t
    rcases t with s | ⟨i,g,h,tg,th,rfl⟩
    · exact base f s
    · exact step i g h (ih g tg) (ih h th)

/-- A branch budget on subprobabilities. Relation S can depend on
    the full physical input pair and the allowed signed difference. -/
theorem branchBudget {stop : (X → R) → Prop} {K : I → (X → R) → (X → R) → X → R}
    {S : (X → R) → (X → R) → R → Prop} {xs : List X}
    (base : ∀ p q d, S p q d → ∀ f, stop f → gap xs p q f ≤ d)
    (step : ∀ p q d, S p q d → ∀ i, ∃ a b c e u v, S a b u ∧ S c e v ∧
      u+v ≤ d ∧ ∀ g h, gap xs p q (K i g h) = gap xs a b g + gap xs c e h)
    {p q : X → R} {d : R} (init : S p q d) :
    ∀ f, Available stop K f → gap xs p q f ≤ d := by
  rintro f ⟨n,t⟩
  induction n generalizing p q d f with
  | zero => exact base p q d init f t
  | succ n ih =>
    rw [Tree] at t
    rcases t with s | ⟨i,g,h,tg,th,rfl⟩
    · exact base p q d init f s
    · obtain ⟨a,b,c,e,u,v,s₁,s₂,cap,law⟩ := step p q d init i
      rw [law]
      have l := ih s₁ g tg
      have r := ih s₂ h th
      grind

omit [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem extend {stop : (X → R) → Prop} {K : I → (X → R) → (X → R) → X → R}
    {f : X → R} {n : Nat} (t : Tree stop K n f) (m : Nat) :
    Tree stop K (n+m) f := by
  induction n generalizing f with
  | zero =>
    cases m with
    | zero => exact t
    | succ m =>
      rw [Nat.zero_add, Tree]
      exact Or.inl t
  | succ n ih =>
    rw [Nat.succ_add, Tree]
    rw [Tree] at t
    rcases t with s | ⟨i,g,h,tg,th,rfl⟩
    · exact Or.inl s
    · exact Or.inr ⟨i,g,h,ih tg,ih th,rfl⟩

omit [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem compose {stop : (X → R) → Prop} {K : I → (X → R) → (X → R) → X → R}
    {g h : X → R} (i : I) (ag : Available stop K g) (ah : Available stop K h) :
    Available stop K (K i g h) := by
  obtain ⟨n,tg⟩ := ag
  obtain ⟨m,th⟩ := ah
  refine ⟨n+m+1,Or.inr ⟨i,g,h,extend tg m,?_,rfl⟩⟩
  rw [Nat.add_comm]
  exact extend th n

/-- A local certificate with the same relation reused after either branch. -/
def Certified (xs : List X) (stop : (X → R) → Prop)
    (K : I → (X → R) → (X → R) → X → R) (p q : X → R) (d : R) : Prop :=
  ∃ S : (X → R) → (X → R) → R → Prop, S p q d ∧
    (∀ a b r, S a b r → ∀ f, stop f → gap xs a b f ≤ r) ∧
    ∀ a b r, S a b r → ∀ i, ∃ l m n t u v, S l m u ∧ S n t v ∧ u+v ≤ r ∧
      ∀ g h, gap xs a b (K i g h) = gap xs l m g + gap xs n t h

/-- Necessity requires a common split and existence of the indicated
    suprema. Different continuation programs can approach them separately. -/
theorem characterize {stop : (X → R) → Prop}
    {K : I → (X → R) → (X → R) → X → R} {xs : List X}
    (splitLaw : ∀ (p q : X → R) i, ∃ a b c e, ∀ g h,
      gap xs p q (K i g h) = gap xs a b g + gap xs c e h)
    (supremum : ∀ p q : X → R, ∃ r, (∀ f, Available stop K f → gap xs p q f ≤ r) ∧
      ∀ s, s < r → ∃ f, Available stop K f ∧ s < gap xs p q f)
    (p q : X → R) (d : R) :
    (∀ f, Available stop K f → gap xs p q f ≤ d) ↔ Certified xs stop K p q d := by
  constructor
  · intro limit
    refine ⟨fun a b r => ∀ f, Available stop K f → gap xs a b f ≤ r,limit,?_,?_⟩
    · exact fun _ _ _ h f s => h f ⟨0,s⟩
    · intro a b r bound i
      obtain ⟨l,m,n,t,law⟩ := splitLaw a b i
      obtain ⟨u,cg,near₁⟩ := supremum l m
      obtain ⟨v,ch,near₂⟩ := supremum n t
      refine ⟨l,m,n,t,u,v,cg,ch,?_,law⟩
      by_cases h : u+v ≤ r
      · exact h
      · obtain ⟨g,ag,lg⟩ := near₁ ((u-v+r)/2) (by grind)
        obtain ⟨j,aj,lj⟩ := near₂ ((v-u+r)/2) (by grind)
        have c := bound _ (compose i ag aj)
        rw [law] at c
        grind
  · rintro ⟨S,s,b,k⟩
    exact branchBudget b k s

section Pair

/-- The two stored answers would be (t,t) or (t,!t). The sign is
    fair in each mixture. A request reads just one noisy coordinate. -/
def pick (i : Bool) (s : Bool × Bool) := if i then s.1 else s.2
def plus (q : R) (i : Bool) (s : Bool × Bool) := if pick i s then q else 1-q

def ask (q : R) (next : Bool × Bool → Bool × Bool)
    (i : Bool) (yes no : Bool × Bool → R) (s : Bool × Bool) :=
  plus q i s * yes (next s) + (1-plus q i s)*no (next s)

def reset (_ : Bool × Bool) := (false,false)

def trivialTest (f : Bool × Bool → R) : Prop :=
  ∃ a, 0 ≤ a ∧ a ≤ 1 ∧ f = fun _ => a

def diff (f : Bool × Bool → R) :=
  (f (true,true)+f (false,false)-f (true,false)-f (false,true))/2

theorem noisy {q : R} (n : 0 ≤ q) (u : q ≤ 1)
    (next : Bool × Bool → Bool × Bool) (i : Bool)
    (g h : Bool × Bool → R) (bg : Bounded g) (bh : Bounded h) :
    Bounded (ask q next i g h) := by
  intro s
  have np : 0 ≤ plus q i s := by unfold plus; split <;> grind
  have nc : 0 ≤ 1-plus q i s := by unfold plus; split <;> grind
  obtain ⟨ng,ug⟩ := bg (next s)
  obtain ⟨nh,uh⟩ := bh (next s)
  have a := mul_nonneg np ng
  have b := mul_nonneg nc nh
  have c := mul_le_mul_of_nonneg_left ug np
  have d := mul_le_mul_of_nonneg_left uh nc
  unfold ask
  grind

theorem tests {q : R} (n : 0 ≤ q) (u : q ≤ 1)
    (next : Bool × Bool → Bool × Bool) :
    ∀ f, Available trivialTest (ask q next) f → Bounded f := by
  apply invariant _ (noisy n u next)
  rintro f ⟨a,na,ua,rfl⟩ s
  exact ⟨na,ua⟩

theorem initial (q : R) (next : Bool × Bool → Bool × Bool) (i : Bool)
    (s : Bool × Bool) :
    ask q next i (fun _ => 1) (fun _ => 0) s = plus q i s ∧
    (if pick i s then plus q i s else 1-plus q i s) = q := by
  unfold ask plus
  split <;> grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem inaccessibleAfterReset (q : R) :
    ∀ f, Available trivialTest (ask q reset) f → diff f = 0 := by
  apply invariant (B := fun f => diff f = 0)
  · rintro f ⟨a,_,_,rfl⟩
    unfold diff
    grind
  · intro i g h _ _
    cases i <;> simp only [diff,ask,reset,plus,pick,Bool.false_eq_true,↓reduceIte] <;> grind

def parity (s : Bool × Bool) : R := if s.1 = s.2 then 1 else 0

theorem hidden : diff (parity (R := R)) = 1 := by
  simp only [diff,parity,Bool.false_eq_true,Bool.true_eq_false,↓reduceIte]
  grind

def both (q : R) :=
  ask q id true (ask q id false (fun _ => 1) (fun _ => 0))
    (ask q id false (fun _ => 0) (fun _ => 1))

theorem possible (q : R) : Tree trivialTest (ask q id) 2 (both q) := by
  have pos : trivialTest (fun _ => (1 : R)) := ⟨1,by grind,by grind,rfl⟩
  have neg : trivialTest (fun _ => (0 : R)) := ⟨0,by grind,by grind,rfl⟩
  refine Or.inr ⟨true,_,_,?_,?_,rfl⟩
  · exact Or.inr ⟨false,_,_,pos,neg,rfl⟩
  · exact Or.inr ⟨false,_,_,neg,pos,rfl⟩

theorem retained (q : R) : diff (both q) = (2*q-1)*(2*q-1) := by
  simp only [diff,both,ask,id,plus,pick,Bool.false_eq_true,↓reduceIte]
  grind

theorem separation {q : R} (goal : (2*q-1)*(2*q-1) = 1/2) :
    (∀ f, Available trivialTest (ask q reset) f → (8/25)*diff f = 0) ∧
    ∃ f, Available trivialTest (ask q id) f ∧ (8/25)*diff f = 4/25 := by
  constructor
  · intro f h
    rw [inaccessibleAfterReset q f h]
    grind
  · exact ⟨both q,⟨2,possible q⟩,by rw [retained,goal]; grind⟩

end Pair

#check Bounded
#print axioms Bounded
#check total
#print axioms total
#check mean
#print axioms mean
#check Law
#print axioms Law
#check gap
#print axioms gap
#check tag
#print axioms tag
#check mass
#print axioms mass
#check tv
#print axioms tv
#check mistake
#print axioms mistake
#check loss
#print axioms loss
#check tagTest
#print axioms tagTest
#check point
#print axioms point
#check identity
#print axioms identity
#check trade
#print axioms trade
#check zeroLoss
#print axioms zeroLoss
#check lossBounds
#print axioms lossBounds
#check optimum
#print axioms optimum
#check inaccessible
#print axioms inaccessible
#check imperfectRecovery
#print axioms imperfectRecovery
#check Tree
#print axioms Tree
#check Available
#print axioms Available
#check invariant
#print axioms invariant
#check branchBudget
#print axioms branchBudget
#check extend
#print axioms extend
#check compose
#print axioms compose
#check Certified
#print axioms Certified
#check characterize
#print axioms characterize
#check pick
#print axioms pick
#check plus
#print axioms plus
#check ask
#print axioms ask
#check reset
#print axioms reset
#check trivialTest
#print axioms trivialTest
#check diff
#print axioms diff
#check noisy
#print axioms noisy
#check tests
#print axioms tests
#check initial
#print axioms initial
#check inaccessibleAfterReset
#print axioms inaccessibleAfterReset
#check parity
#print axioms parity
#check hidden
#print axioms hidden
#check both
#print axioms both
#check possible
#print axioms possible
#check retained
#print axioms retained
#check separation
#print axioms separation

end HiddenAccess
