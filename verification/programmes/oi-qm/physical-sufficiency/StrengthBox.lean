import Strength

/-!
# From signed corners to the whole sharpness region

The score coordinates of `Fixed` are unscaled success probabilities, like
`Measured`. A tree of depth n has 2^n leaves (zero weights are permitted).
The source, scalar half and twice the squared length Q are fixed throughout.
-/

namespace Sequential
namespace Converse
open Std Lean.Grind

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def oneGate (f : Device K) := f.plus.length = 1 ∧ f.minus.length = 1
def oneRow (u : Meter K) := u.plus.length = 1 ∧ u.minus.length = 1

inductive Fixed (p : Half K) (r : Setup K) (Q : K) : Nat → K → K → K → Prop
  | trial (f g : Device K) (u v : Meter K) (B S X : K)
    (single : oneGate f ∧ oneGate g ∧ oneRow u ∧ oneRow v)
    (left : ∀ w, 2*sizeSq (joint p f w) = Q)
    (right : ∀ w, 2*sizeSq (joint p g w) = Q)
    (hb : 16*B = bit0 (squareSource r) (joint p f u) + bit0 (squareSource r) (joint p f v) +
                  bit1 (squareSource r) (joint p g u) + bit1 (squareSource r) (joint p g v))
    (hs : 8*S = bit0 (squareSource r) (joint p f u).swap +
                 bit1 (squareSource r) (joint p g v).swap)
    (hx : 8*X = bit1 (squareSource r) (joint p f v).swap +
                 bit0 (squareSource r) (joint p g u).swap) :
    Fixed p r Q 0 B S X
  | mix {n : Nat} {B S X b s x : K} (a c : K) (ha : 0 ≤ a) (hc : 0 ≤ c) (ho : a+c=1)
    (left : Fixed p r Q n B S X) (right : Fixed p r Q n b s x) :
    Fixed p r Q (n+1) (a*B+c*b) (a*S+c*s) (a*X+c*x)

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem stationary {a c : K} (ho : a+c=1) (z : K) : a*z+c*z=z := by
  have : (a+c)*z=z := by rw [ho]; grind
  grind

theorem Fixed.measured {p : Half K} {r : Setup K} {n : Nat} {Q B S X : K}
    (h : Fixed p r Q n B S X) : Measured K B S X Q := by
  induction h with
  | trial f g u v B S X _ l h hb hs hx =>
    have eq : sizeSq (joint p f v)+sizeSq (joint p g u) = Q := by
      have := l v
      have := h u
      grind
    rw [← eq]
    exact Measured.trial p (squareSource r) f g u v B S X hb hs hx
  | mix a c ha hc ho _ _ ih jh =>
    have m := Measured.mix a c ha hc ho ih jh
    rwa [stationary ho] at m

def InRegion (B S X Q : K) : Prop :=
  squared B+squared X ≤ 2 ∧ squared S ≤ 2 ∧
  squared B ≤ Q ∧ Q ≤ 2 ∧ squared S+squared X+Q ≤ 4

/-- The corner data are the signed longitudinal first component b,
a transverse component t, and the signed lengths a and c of the two
transmitted directions. -/
def Corners (p : Half K) (r : Setup K) : Prop :=
  ∀ b t a c : K, b*b+t*t ≤ 1 → a*a = 1-t*t → c*c = 1-b*b →
    Fixed p r (2*(b*b+t*t)) 0 (rate r b) (rate r a) (rate r c)

theorem chooseU {B S X Q : K} (h : InRegion B S X Q) :
    ∃ u : K, squared B ≤ u ∧ u ≤ Q ∧ squared S ≤ 2-Q+u ∧ squared X ≤ 2-u := by
  unfold InRegion at h
  by_cases side : Q ≤ 2-squared X
  · exact ⟨Q, by grind, by grind, by grind, by grind⟩
  exact ⟨2-squared X, by grind, by grind, by grind, by grind⟩

theorem boxWeights (iv : Inverses K) (r : Setup K) {z w : K}
    (nn : 0 ≤ z) (h : squared w ≤ 2*(z*z)) :
    ∃ u v : K, 0 ≤ u ∧ 0 ≤ v ∧ u+v=1 ∧ u*rate r (-z)+v*rate r z=w := by
  have j := nnMul r.pn nn
  have k := scale r z
  have e : 2*(r.d*r.d)*(z*z)=z*z := by rw [r.hd]; grind
  have s : squared (rate r z) = 2*(z*z) := by unfold squared; rw [k]; grind
  rw [← s] at h
  obtain ⟨lo,hi⟩ := centerBounds (x:=w) (y:=rate r z) (by grind) h
  rw [rateFlip]
  exact segment iv lo hi

theorem fillBox (iv : Inverses K) {p : Half K} {r : Setup K} (corners : Corners p r)
    {b t a c B S X : K} (small : b*b+t*t ≤ 1) (aa : a*a = 1-t*t)
    (cc : c*c = 1-b*b) (nb : 0 ≤ b) (na : 0 ≤ a) (nc : 0 ≤ c)
    (hb : squared B ≤ 2*(b*b)) (hs : squared S ≤ 2*(a*a)) (hx : squared X ≤ 2*(c*c)) :
    Fixed p r (2*(b*b+t*t)) 3 B S X := by
  obtain ⟨d,e,nd,ne,de,mixB⟩ := boxWeights iv r nb hb
  obtain ⟨f,g,nf,ng,fg,mixS⟩ := boxWeights iv r na hs
  obtain ⟨i,j,ni,nj,ij,mixX⟩ := boxWeights iv r nc hx
  have firstStep (s x : K) (ss : s*s=1-t*t) (xx : x*x=1-b*b) :
      Fixed p r (2*(b*b+t*t)) 1 B (rate r s) (rate r x) := by
    have low := corners (-b) t s x (by grind) ss (by grind)
    have high := corners b t s x small ss xx
    rw [show -b * -b = b*b by grind] at low
    have h := Fixed.mix d e nd ne de low high
    rwa [mixB, stationary de, stationary de] at h
  have secondStep (x : K) (xx : x*x=1-b*b) :
      Fixed p r (2*(b*b+t*t)) 2 B S (rate r x) := by
    have h := Fixed.mix f g nf ng fg (firstStep (-a) x (by grind) xx) (firstStep a x aa xx)
    rwa [mixS, stationary fg, stationary fg] at h
  have h := Fixed.mix i j ni nj ij (secondStep (-c) (by grind)) (secondStep c cc)
  rwa [mixX, stationary ij, stationary ij] at h

theorem fromCorners (rt : Roots K) (iv : Inverses K) {p : Half K} {r : Setup K}
    (corners : Corners p r) {B S X Q : K} (h : InRegion B S X Q) :
    Fixed p r Q 3 B S X := by
  obtain ⟨u,bu,uq,su,xu⟩ := chooseU h
  have q2 := h.2.2.2.1
  have nonneg : 0 ≤ u := by
    have h0 : 0 ≤ squared B := sq _
    grind
  obtain ⟨b,nb,bb⟩ := rt _ (nnMul p.hn nonneg)
  obtain ⟨t,_,tt⟩ := rt _ (nnMul p.hn (show 0 ≤ Q-u by grind))
  have h1 := half p u
  have h2 := half p (Q-u)
  have eq : 2*(b*b+t*t) = Q := by grind
  have hb := sq b
  have ht := sq t
  obtain ⟨a,na,aa⟩ := rt (1-t*t) (by grind)
  obtain ⟨c,nc,cc⟩ := rt (1-b*b) (by grind)
  rw [← eq]
  exact fillBox iv corners (by grind) aa cc nb na nc (by grind) (by grind) (by grind)

end Converse
end Sequential

#print axioms Sequential.Converse.Fixed.measured
#print axioms Sequential.Converse.fillBox
#print axioms Sequential.Converse.fromCorners
