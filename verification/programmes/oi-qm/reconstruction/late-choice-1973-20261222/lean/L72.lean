import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Tests on a common record. For a measurable interpretation, only
   evaluation at allowed tests matters. One test may route the record
   to one of two stochastic pair discriminators. -/
namespace PairTransfer

variable {T R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def yes (_ : T) : R := 1
def flip (f : T → R) (x : T) := 1 - f x
def both (f g : T → R) (x : T) := f x * g x

def menu (A : (T → R) → Prop) :=
  A yes ∧ (∀ f, A f → A (flip f)) ∧ (∀ f g, A f → A g → A (both f g))

def law (A : (T → R) → Prop) (p : (T → R) → R) :=
  p yes = 1 ∧ (∀ f, A f → 0 ≤ p f) ∧
  ∀ f g, A f → A g → p (both f g) + p (both f (flip g)) = p f

def point (t : T) (f : T → R) := f t
def lottery (w : R) (p q : (T → R) → R) (f : T → R) :=
  w * p f + (1-w) * q f

variable {A : (T → R) → Prop} {p q : (T → R) → R} {f g : T → R}

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem pointLaw (t : T) (h : ∀ f, A f → 0 ≤ f t) :
    law A (point t) := by
  refine ⟨rfl,h,?_⟩
  intro u v _ _
  unfold point both flip
  grind

theorem mixed {w : R} (lo : 0 ≤ w) (hi : w ≤ 1) (hp : law A p) (hq : law A q) :
    law A (lottery w p q) := by
  refine ⟨?_,?_,?_⟩
  · unfold lottery
    rw [hp.1,hq.1]
    grind
  · intro u hu
    have pos := mul_nonneg lo (hp.2.1 u hu)
    have neg := mul_nonneg (show 0 ≤ 1-w by grind) (hq.2.1 u hu)
    unfold lottery
    grind
  · intro u v hu hv
    unfold lottery
    rw [← hp.2.2 u v hu hv, ← hq.2.2 u v hu hv]
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem complement (m : menu A) (hp : law A p) (hf : A f) :
    p f + p (flip f) = 1 := by
  have h := hp.2.2 yes f m.1 hf
  have e : ∀ u : T → R, both yes u = u := by
    intro u
    funext x
    unfold both yes
    grind
  rw [e,e,hp.1] at h
  exact h

theorem restriction (m : menu A) (hp : law A p) (hf : A f) (hg : A g) :
    p (both f g) ≤ p g := by
  have h := hp.2.2 g f hg hf
  have n := hp.2.1 _ (m.2.2 g (flip f) hg (m.2.1 f hf))
  have c : both f g = both g f := by
    funext x
    unfold both
    grind
  rw [c]
  grind

def pair (P : Bool → (T → R) → R) (f : T → R) := P true f + P false f
def mistakes (P : Bool → (T → R) → R) (u : T → R) :=
  P true (flip u) + P false u
def right (P : Bool → (T → R) → R) (f u : T → R) :=
  P true (both f u) + P false (both f (flip u))
def wrong (P : Bool → (T → R) → R) (f u : T → R) :=
  P true (both f (flip u)) + P false (both f u)

variable {P Q : Bool → (T → R) → R} {u v : T → R} {K : R}

theorem localErrors (m : menu A) (hp : ∀ s, law A (P s)) (hf : A f) (hu : A u) :
    right P f u + wrong P f u = pair P f ∧ wrong P f u ≤ mistakes P u := by
  have h := (hp true).2.2 f u hf hu
  have k := (hp false).2.2 f u hf hu
  have a := restriction m (hp true) hf (m.2.1 u hu)
  have b := restriction m (hp false) hf hu
  unfold right wrong pair mistakes
  grind

/-- Correct mass on four labels. The routing test f chooses the first pair
    with probability f, then u or v chooses the member of that pair. -/
def route (P Q : Bool → (T → R) → R) (f u v : T → R) :=
  right P f u + right Q (flip f) v

theorem account (m : menu A) (hp : ∀ s, law A (P s)) (hq : ∀ s, law A (Q s))
    (hf : A f) (hu : A u) (hv : A v) :
    route P Q f u v + wrong P f u + wrong Q (flip f) v =
      2 + pair P f - pair Q f := by
  have a := (localErrors m hp hf hu).1
  have b := (localErrors m hq (m.2.1 f hf) hv).1
  have c := complement m (hq true) hf
  have d := complement m (hq false) hf
  unfold route
  unfold pair at *
  grind

theorem necessary (m : menu A) (hp : ∀ s, law A (P s)) (hq : ∀ s, law A (Q s))
    (hf : A f) (hu : A u) (hv : A v) :
    2 + pair P f - pair Q f - mistakes P u - mistakes Q v ≤ route P Q f u v := by
  have h := account m hp hq hf hu hv
  have a := (localErrors m hp hf hu).2
  have b := (localErrors m hq (m.2.1 f hf) hv).2
  grind

theorem robust (m : menu A) (hp : ∀ s, law A (P s)) (hq : ∀ s, law A (Q s))
    (hu : A u) (hv : A v) (cap : ∀ g, A g → route P Q g u v ≤ K)
    (hf : A f) :
    pair P f - pair Q f ≤ K-2 + mistakes P u + mistakes Q v ∧
    pair Q f - pair P f ≤ K-2 + mistakes P u + mistakes Q v := by
  have a := necessary m hp hq hf hu hv
  have b := necessary m hp hq (m.2.1 f hf) hu hv
  have c := cap f hf
  have d := cap _ (m.2.1 f hf)
  have j := complement m (hp true) hf
  have k := complement m (hp false) hf
  have l := complement m (hq true) hf
  have n := complement m (hq false) hf
  unfold pair at *
  grind

theorem sharp (m : menu A) (hp : ∀ s, law A (P s)) (hq : ∀ s, law A (Q s))
    (hu : A u) (hv : A v) (cap : ∀ g, A g → route P Q g u v ≤ 2)
    (pu : mistakes P u = 0) (qv : mistakes Q v = 0) :
    ∀ f, A f → pair P f = pair Q f := by
  intro z hz
  obtain ⟨a,b⟩ := robust m hp hq hu hv cap hz
  grind

theorem balanceLimitsRouting (m : menu A) (hp : ∀ s, law A (P s))
    (hq : ∀ s, law A (Q s)) (eq : ∀ z, A z → pair P z = pair Q z)
    (hf : A f) (hu : A u) (hv : A v) : route P Q f u v ≤ 2 := by
  have h := account m hp hq hf hu hv
  have e := eq f hf
  have a := (hp true).2.1 _ (m.2.2 f _ hf (m.2.1 u hu))
  have b := (hp false).2.1 _ (m.2.2 f u hf hu)
  have c := (hq true).2.1 _ (m.2.2 _ _ (m.2.1 f hf) (m.2.1 v hv))
  have d := (hq false).2.1 _ (m.2.2 _ v (m.2.1 f hf) hv)
  unfold wrong at *
  grind

#check yes
#print axioms yes
#check flip
#print axioms flip
#check both
#print axioms both
#check menu
#print axioms menu
#check law
#print axioms law
#check point
#print axioms point
#check lottery
#print axioms lottery
#check pointLaw
#print axioms pointLaw
#check mixed
#print axioms mixed
#check complement
#print axioms complement
#check restriction
#print axioms restriction
#check pair
#print axioms pair
#check mistakes
#print axioms mistakes
#check right
#print axioms right
#check wrong
#print axioms wrong
#check localErrors
#print axioms localErrors
#check route
#print axioms route
#check account
#print axioms account
#check necessary
#print axioms necessary
#check robust
#print axioms robust
#check sharp
#print axioms sharp
#check balanceLimitsRouting
#print axioms balanceLimitsRouting

end PairTransfer
