import Std
open Std Lean.Grind Lean.Grind.OrderedRing

/- Operational record part only. Intensities are squared moduli in common units.
   A mixer on the other wing makes two rows equal in modulus entry by entry
   for the two different preparations. "same" writes their row probabilities
   without division. No additivity on amplitudes is assumed in this file. -/
namespace RecordLaw
attribute [local instance] Semiring.natCast
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def same (p q r s : R) := p*(r+s) = r*(p+q)

theorem anchor {p p' q r s : R} (h : same p q r s) (g : same p' q r s)
    (k : 0 < q) (l : 0 < r+s) (u : 0 ≤ p) : p = p' := by
  unfold same at *
  have hp : 0 < s := by
    have hr : 0 < r*q ∨ r ≤ 0 := by
      by_cases a : 0 < r
      · exact Or.inl (mul_pos a k)
      · exact Or.inr (by grind)
    by_cases v : s ≤ 0
    · have := mul_le_mul_of_nonneg_left v u
      grind
    · grind
  by_cases v : p < p'
  · have := mul_lt_mul_of_pos_right v hp
    grind
  by_cases w : p' < p
  · have := mul_lt_mul_of_pos_right w hp
    grind
  grind

def Arch (R : Type) [Field R] [LT R] : Prop :=
  ∀ a b : R, 0 < a → ∃ n : Nat, b < (n:R)*a

def pair (f : R → R) (h z : R) := f (h*z) + f (h*z)

-- The domain is the full two-by-two probability experiment on quadrature rows.
structure Tests (f : R → R) (h : R) : Prop where
  half : h+h=1
  zero : f 0 = 0
  pos : ∀ a, 0 ≤ a → a ≤ 1 → 0 ≤ f a
  mass : ∀ a b c d, 0 ≤ a → 0 ≤ b → 0 ≤ c → 0 ≤ d → a+b+c+d=1 →
    0 < f a + f b + f c + f d
  ns : ∀ a b c d, 0 ≤ a → 0 ≤ b → 0 ≤ c → 0 ≤ d → a+b+c+d=1 →
    same (f a+f b) (f c+f d) (pair f h (a+b)) (pair f h (c+d))

variable {f : R → R} {h : R}

theorem middle (t : Tests f h) : 0 < f h := by
  have eq := t.half
  have p := t.mass h h 0 0 (by grind) (by grind) (by grind) (by grind) (by grind)
  rw [t.zero] at p
  grind

theorem add_if (t : Tests f h) {a b c d : R}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (e : a+b+c+d=1) (z : 0 < f c + f d) :
    f (a+b) = f a + f b := by
  have p := t.ns a b c d ha hb hc hd e
  have q := t.ns (a+b) 0 c d (by grind) (by grind) hc hd (by grind)
  rw [t.zero,Semiring.add_zero,Semiring.add_zero] at q
  have s := t.half
  have k : 0 ≤ h := by grind
  have n := t.mass (h*(a+b)) (h*(a+b)) (h*(c+d)) (h*(c+d))
    (mul_nonneg k (by grind)) (mul_nonneg k (by grind))
    (mul_nonneg k (by grind)) (mul_nonneg k (by grind)) (by grind)
  exact anchor q p z (by unfold pair; grind) (t.pos _ (by grind) (by grind))

theorem add_small (t : Tests f h) {a b : R}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : a+b ≤ h) :
    f (a+b) = f a + f b := by
  have p := t.half
  have k := middle t
  have n := t.pos (h-(a+b)) (by grind) (by grind)
  exact add_if t ha hb (show 0 ≤ h by grind) (show 0 ≤ h-(a+b) by grind)
    (by grind) (by grind)

def residue (f : R → R) (h x : R) := f x - 2*f h*x

theorem bounded (t : Tests f h) {x : R} (hx : 0 ≤ x) (k : x ≤ h) :
    -f h ≤ residue f h x ∧ residue f h x ≤ f h := by
  have s := t.half
  have p := middle t
  have a := t.pos x hx (by grind)
  have b := t.pos (h-x) (by grind) (by grind)
  have m := add_small t hx (show 0 ≤ h-x by grind) (by grind)
  rw [show x+(h-x)=h by grind] at m
  have v := mul_le_mul_of_nonneg_left k (show 0 ≤ f h by grind)
  have w := mul_nonneg (show 0 ≤ f h by grind) hx
  have e : 2*f h*h=f h := by grind
  unfold residue
  grind

theorem multiples (t : Tests f h) {x : R} (hx : 0 ≤ x) (k : x ≤ h) (n : Nat) :
    ∃ y, 0 ≤ y ∧ y ≤ h ∧ residue f h y = (n:R)*residue f h x := by
  have a := t.half
  induction n with
  | zero =>
    rw [Semiring.natCast_zero]
    exact ⟨0,by grind,by grind,by unfold residue; rw [t.zero]; grind⟩
  | succ n ih =>
    obtain ⟨y,b,c,d⟩ := ih
    rw [Semiring.natCast_succ]
    by_cases e : y+x ≤ h
    · have g := add_small t b hx e
      refine ⟨y+x,by grind,e,?_⟩
      unfold residue at d ⊢
      grind
    · have g := add_small t hx (show 0 ≤ h-x by grind) (by grind)
      have j := add_small t (show 0 ≤ y-(h-x) by grind) (show 0 ≤ h-x by grind) (by grind)
      rw [show x+(h-x)=h by grind] at g
      rw [show y-(h-x)+(h-x)=y by grind] at j
      have l : 2*f h*h=f h := by grind
      refine ⟨y-(h-x),by grind,by grind,?_⟩
      unfold residue at d ⊢
      grind

theorem below (t : Tests f h) (A : Arch R) {x : R} (hx : 0 ≤ x) (k : x ≤ h) :
    f x = 2*f h*x := by
  suffices w : residue f h x = 0 by unfold residue at w; grind
  by_cases p : 0 < residue f h x
  · obtain ⟨n,hn⟩ := A _ (f h) p
    obtain ⟨y,a,b,c⟩ := multiples t hx k n
    have := bounded t a b
    grind
  by_cases q : 0 < -residue f h x
  · obtain ⟨n,hn⟩ := A _ (f h) q
    obtain ⟨y,a,b,c⟩ := multiples t hx k n
    have := bounded t a b
    grind
  grind

theorem weights (t : Tests f h) (A : Arch R) {x : R} (hx : 0 ≤ x) (k : x < 1) :
    f x = 2*f h*x := by
  by_cases l : x ≤ h
  · exact below t A hx l
  have a := t.half
  have p := middle t
  have r := below t A (show 0 ≤ 1-x by grind) (by grind)
  have c := mul_pos p (show 0 < 1-x by grind)
  have i : 0 ≤ h*x := mul_nonneg (by grind) hx
  have j : h*x ≤ h := by
    have u := mul_le_mul_of_nonneg_left (show x ≤ 1 by grind) (show 0 ≤ h by grind)
    grind
  have b := below t A i j
  have v : h*x+h*x = x := by grind
  have u := add_if t i i (show 0 ≤ 1-x by grind) (show 0 ≤ (0:R) by grind)
    (by grind) (by rw [t.zero]; grind)
  rw [v] at u
  grind

-- A normalised outcome rule includes the one-supported-outcome endpoints.
theorem probability (t : Tests f h) (A : Arch R) {a b c d : R}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (e : a+b+c+d=1) : f a = a*(f a+f b+f c+f d) := by
  by_cases r : a = 1
  · have i : b=0 := by grind
    have j : c=0 := by grind
    have k : d=0 := by grind
    rw [r,i,j,k,t.zero]
    grind
  by_cases s : a = 0
  · rw [s,t.zero]
    grind
  have p := weights t A ha (by grind)
  have q := weights t A hb (by grind)
  have u := weights t A hc (by grind)
  have v := weights t A hd (by grind)
  have g : f a + f b + f c + f d = 2*f h := by grind
  rw [g,p]
  grind

-- Normalised quadrature rows, under the two signs of the same mixer.
omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [LE R] in
theorem intensity (k h x y : R) (cal : k*k=h) :
    (k*x)*(k*x)+(k*y)*(k*y) = h*(x*x+y*y) ∧
    (k*x)*(k*x)+(-k*y)*(-k*y) = h*(x*x+y*y) := by
  rw [← cal]
  grind

theorem possible (hh : h+h=1) : Tests (fun x : R => x) h := by
  constructor
  · exact hh
  · rfl
  · exact fun _ a _ => a
  · intro a b c d _ _ _ _ z
    grind
  · intro a b c d _ _ _ _ _
    unfold same pair
    grind

-- The quartic weight fails on the split row, despite valid normalisation.
theorem quartic :
    ¬ same ((1/4:Rat)^2 + (1/4:Rat)^2) ((1/2:Rat)^2+0)
        ((1/4:Rat)^2+(1/4:Rat)^2) ((1/4:Rat)^2+(1/4:Rat)^2) := by
  unfold same
  decide +kernel

end RecordLaw
