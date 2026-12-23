import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace WorkAccess

/- B's separate packets in units of κ. Sign s is retained.
   The total alone is constant. -/
variable {R : Type} [Field R]
def packet (s u : R) := 1-s*u

theorem splitAndRead {s : R} (sign : s=1 ∨ s = -1) (u : R) :
    packet s u+packet (-s) u=2 ∧ s*(1-packet s u)=u := by
  unfold packet
  rcases sign with h|h <;> rw [h] <;> grind

theorem blocks {s u v : R} (sign : s=1 ∨ s = -1) :
    packet s u=packet s v ↔ u=v := by
  constructor
  · intro h
    have a := (splitAndRead sign u).2
    have b := (splitAndRead sign v).2
    rw [h] at a
    exact a.symm.trans b
  · intro h
    rw [h]

theorem separation {s : R} (sign : s=1 ∨ s = -1) :
    packet s s=0 ∧ packet s 0=1 := by
  unfold packet
  rcases sign with h|h <;> rw [h] <;> grind

/- Fix u. The contact sign is + with probability z on both
   inputs. Polarity is + with probability p on the first and 1-p
   on the second. Given either input these variables are independent.
   An arbitrary simulator g is indexed by polarity, then sign. -/
def avg (z x y : R) := z*x+(1-z)*y
def post (z p : R) (g : Bool → Bool → R) :=
  avg p (avg z (g true true) (g true false)) (avg z (g false true) (g false false))
def useBit (w : R) (h _s : Bool) := if h then w else 1-w

theorem cells (z p : R) (g : Bool → Bool → R) :
    post z p g=p*z*g true true +p*(1-z)*g true false+
      (1-p)*z*g false true+(1-p)*(1-z)*g false false := by
  unfold post avg
  grind

theorem complement (z p w : R) :
    post z p (useBit w)= (1-w)*(1-p)+w*p ∧
    post z (1-p) (useBit w)=1-post z p (useBit w) := by
  simp only [post,avg,useBit,if_true,if_false,Bool.false_eq_true]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def prob (x : R) := 0 ≤ x ∧ x ≤ 1
def near (x t d : R) := t-d ≤ x ∧ x ≤ t+d
def decoder (g : Bool → Bool → R) := ∀ h s, prob (g h s)
def sim (z p t d : R) := ∃ g, decoder g ∧ near (post z p g) t d ∧
  near (post z (1-p) g) (1-t) d

theorem paid {u s : R} (sign : s=1 ∨ s = -1) (lo : -1 ≤ u) (hi : u ≤ 1) :
    0 ≤ packet s u ∧ 0 ≤ packet (-s) u := by
  unfold packet
  rcases sign with h|h <;> rw [h] <;> grind

theorem validRow {z p : R} (hz : prob z) (hp : prob p) :
    0 ≤ p*z ∧ 0 ≤ p*(1-z) ∧ 0 ≤ (1-p)*z ∧ 0 ≤ (1-p)*(1-z) ∧
    p*z+p*(1-z)+(1-p)*z+(1-p)*(1-z)=1 := by
  have u : 0 ≤ 1-p := by grind [prob]
  have v : 0 ≤ 1-z := by grind [prob]
  exact ⟨mul_nonneg hp.1 hz.1,mul_nonneg hp.1 v,mul_nonneg u hz.1,mul_nonneg u v,by grind⟩

theorem convex {z x y : R} (hz : prob z) (hx : prob x) (hy : prob y) :
    prob (avg z x y) := by
  have zz : prob (1-z) := by unfold prob at *; grind
  have := mul_nonneg hz.1 hx.1
  have := mul_nonneg zz.1 hy.1
  have := mul_nonneg hz.1 (show 0 ≤ 1-x by grind [prob])
  have := mul_nonneg zz.1 (show 0 ≤ 1-y by grind [prob])
  unfold prob avg
  grind

theorem contraction {z p r : R} {g : Bool → Bool → R} (hz : prob z)
    (hr : 0 ≤ r) (cal : 2*p=1+r) (ok : decoder g) :
    post z p g - post z (1-p) g ≤ r := by
  let x := avg z (g true true) (g true false)
  let y := avg z (g false true) (g false false)
  have a : prob x := convex hz (ok _ _) (ok _ _)
  have b : prob y := convex hz (ok _ _) (ok _ _)
  have l := mul_nonneg hr (show 0 ≤ 1-x+y by grind [prob])
  change avg p x y - avg (1-p) x y ≤ r
  unfold avg
  have id : p+p-1=r := by grind
  rw [← id] at l ⊢
  grind

/-- Interval lemma shared with the standalone fixed-simulation module. -/
theorem interpolate {a x y : R} (low : x ≤ a) (high : a ≤ y) :
    ∃ z, prob z ∧ (1-z)*x+z*y=a := by
  by_cases eq : y=x
  · exact ⟨0,by unfold prob; grind⟩
  have pos : 0 < y-x := by grind
  let z := (a-x)*(y-x)⁻¹
  have f : z*(y-x)=a-x := by
    have u := Field.mul_inv_cancel (show y-x≠0 by grind)
    calc
      _ = (a-x)*((y-x)*(y-x)⁻¹) := by unfold z; grind
      _ = _ := by rw [u]; grind
  have l : 0 ≤ z := by
    by_cases n : 0 < -z
    · have := mul_pos n pos
      grind
    · grind
  have h : z ≤ 1 := by
    by_cases n : 0 < z-1
    · have := mul_pos n pos
      grind
    · grind
  exact ⟨z,⟨l,h⟩,by grind⟩


theorem possible {w z p t d : R} (hw : prob w)
    (lim : near ((1-w)*(1-p)+w*p) t d) : sim z p t d := by
  refine ⟨useBit w,?_,?_,?_⟩
  · intro h s
    cases h <;> simp [useBit] <;> grind [prob]
  · rw [(complement z p w).1]
    exact lim
  · rw [(complement z p w).2,(complement z p w).1]
    grind [near]

theorem exactError {z p r b t d : R} (hz : prob z)
    (hr : prob r) (cal : 2*p=1+r) (hb : prob b) (target : 2*t=1+b) :
    sim z p t d ↔ 0 ≤ d ∧ b-r ≤ 2*d := by
  constructor
  · rintro ⟨g,k,u,v⟩
    have := contraction hz hr.1 cal k
    grind [near]
  · rintro ⟨d0,lim⟩
    rcases (le_total : r ≤ b ∨ b ≤ r) with h|h
    · apply possible (w:=1) (by unfold prob; grind)
      unfold near
      grind
    · obtain ⟨w,hw,e⟩ := interpolate (show 1-p ≤ t by grind [prob]) (show t ≤ p by grind)
      apply possible hw
      unfold near
      rw [e]
      grind

theorem scalar {z b t d p : R} (hz : prob z)
    (sealed : 2*p=1) (hb : prob b) (target : 2*t=1+b) :
    sim z p t d ↔ b ≤ 2*d := by
  rw [exactError hz (r:=0) (by unfold prob; grind) (by grind) hb target]
  grind [prob]

/-- A single rule on the exposed block label and the two bits.
    The quantifier over blocks permits a different feasible response
    at each distinct observed u. No measurability claim. -/
theorem joint {U : Type} {z t b : U → R} {p r d : R}
    (hz : ∀ u, prob (z u)) (hr : prob r) (cal : 2*p=1+r)
    (hb : ∀ u, prob (b u)) (ht : ∀ u, 2*t u=1+b u) :
    (∃ g : U → Bool → Bool → R, ∀ u, decoder (g u) ∧
      near (post (z u) p (g u)) (t u) d ∧
      near (post (z u) (1-p) (g u)) (1-t u) d) ↔
    (∀ u, 0 ≤ d ∧ b u-r ≤ 2*d) := by
  constructor
  · rintro ⟨g,h⟩ u
    exact (exactError (hz u) hr cal (hb u) (ht u)).mp ⟨g u,h u⟩
  · intro bounds
    have hs (u : U) := (exactError (hz u) hr cal (hb u) (ht u)).mpr (bounds u)
    exact ⟨fun u => Classical.choose (hs u),fun u => Classical.choose_spec (hs u)⟩

/- Sum of the maximum of the two input masses at each of
   the four (polarity, contact) outputs in one exposed block. -/
variable [DecidableLE R]
def peak (x y : R) := if x ≤ y then y else x
def mass (z p : R) :=
  peak (p*z) ((1-p)*z)+peak (p*(1-z)) ((1-p)*(1-z))+
  peak ((1-p)*z) (p*z)+peak ((1-p)*(1-z)) (p*(1-z))

omit [Field R] [LT R] [LawfulOrderLT R] [OrderedRing R] in
theorem choosePeak {x y : R} (l : x ≤ y) : peak x y=y ∧ peak y x=y := by
  unfold peak
  rw [if_pos l]
  split <;> grind

theorem oneBlock {z p r : R} (hz : prob z) (hr : prob r) (cal : 2*p=1+r) :
    mass z p=1+r := by
  have b : 0 ≤ p-(1-p) := by grind [prob]
  have := mul_nonneg b hz.1
  have := mul_nonneg b (show 0 ≤ 1-z by grind [prob])
  have h := choosePeak (show (1-p)*z ≤ p*z by grind)
  have k := choosePeak (show (1-p)*(1-z) ≤ p*(1-z) by grind)
  unfold mass
  rw [h.1,h.2,k.1,k.2]
  grind

/-- Two distinct u-blocks on the diagonals. On the eight labels
    add one transverse two-input block and two axial singleton
    blocks, each singleton contributing one. -/
theorem menus {x y z p r : R} (hx : prob x) (hy : prob y) (hz : prob z)
    (hr : prob r) (cal : 2*p=1+r) :
    mass x p + mass y p=2*(1+r) ∧
    mass x p + mass y p + mass z p + 1 + 1=5+3*r := by
  rw [oneBlock hx hr cal,oneBlock hy hr cal,oneBlock hz hr cal]
  grind

#check packet
#print axioms packet
#check splitAndRead
#print axioms splitAndRead
#check blocks
#print axioms blocks
#check separation
#print axioms separation
#check avg
#print axioms avg
#check post
#print axioms post
#check useBit
#print axioms useBit
#check cells
#print axioms cells
#check complement
#print axioms complement
#check prob
#print axioms prob
#check near
#print axioms near
#check decoder
#print axioms decoder
#check sim
#print axioms sim
#check paid
#print axioms paid
#check validRow
#print axioms validRow
#check convex
#print axioms convex
#check contraction
#print axioms contraction
#check interpolate
#print axioms interpolate
#check possible
#print axioms possible
#check exactError
#print axioms exactError
#check scalar
#print axioms scalar
#check joint
#print axioms joint
#check peak
#print axioms peak
#check mass
#print axioms mass
#check choosePeak
#print axioms choosePeak
#check oneBlock
#print axioms oneBlock
#check menus
#print axioms menus

end WorkAccess
