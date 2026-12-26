import Wigner
/- Positive factorisation for a Hermitian trit operator H.
   2e₂ = tr(H)^2 - tr(H²), d = det(H), P = H² - tr(H)H.
   (2d + 2t e₂) H = 2 P P* + 2e₂ H H* + 2t d I.
   When the factor vanishes, P itself vanishes. -/
open Lean.Grind Std Join Quantum Wigner
namespace Factor
variable {R : Type} [Field R]
abbrev M (R : Type) := Mat R Z
def scale (c : R) (H : M R) : M R := fun i j => (c*(H i j).1,c*(H i j).2)
def sq (H : M R) : M R := plus (pureM (fun i => H i 0))
  (plus (pureM (fun i => H i 1)) (pureM (fun i => H i 2)))
def idM : M R := fun i j => if i = j then (1,0) else (0,0)
def remM (H : M R) : M R := plus (sq H) (scale (-tr H) H)
def q (H : M R) := tr H*tr H - trSq H
def coeff (H : M R) := 2*determinant H + tr H*q H
def rhs (H : M R) : M R := plus (scale 2 (sq (remM H)))
  (plus (scale (q H) (sq H)) (scale (2*tr H*determinant H) idM))

theorem tri (i : Z) : i=0 ∨ i=1 ∨ i=2 := by revert i; decide

theorem gram_sq (H : M R) : Gram (sq H) := .sum (.rank _) (.sum (.rank _) (.rank _))

theorem gram_id : Gram (idM : M R) := by
  have h : sq (idM : M R) = idM := by
    funext i j
    rcases tri i with rfl|rfl|rfl <;> rcases tri j with rfl|rfl|rfl <;>
      simp [sq,plus,add,pureM,star,idM,mul] <;> grind
  rw [← h]; exact gram_sq _

def herm (a b c : R) (x y z : C R) : M R := fun i j =>
  match i,j with
  | 0,0 => (a,0)
  | 1,1 => (b,0)
  | 2,2 => (c,0)
  | 0,1 => x
  | 1,2 => y
  | 2,0 => z
  | 1,0 => star x
  | 2,1 => star y
  | 0,2 => star z

set_option maxHeartbeats 3500000 in
theorem identity (a b c : R) (x y z : C R) :
    let H := herm a b c x y z
    scale (coeff H) H = rhs H := by
  dsimp only
  funext i j
  rcases tri i with rfl|rfl|rfl <;> rcases tri j with rfl|rfl|rfl <;>
    simp only [rhs,remM,sq,plus,pureM,scale,coeff,q,tr,trSq,determinant,sigma,sum3,
      herm,idM,add,mul,star,plus3] <;> simp <;> grind

theorem wig_identity (r : R) (w : Tab R) :
    scale (coeff (matrix r w)) (matrix r w) = rhs (matrix r w) := by
  exact identity (2*sum3 (w 0)) (2*sum3 (w 1)) (2*sum3 (w 2))
    (offdiagonal r (w 2)) (offdiagonal r (w 0)) (offdiagonal r (w 1))
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
open OrderedRing
def Roots (R : Type) [Field R] [LE R] := ∀ u : R, 0 ≤ u → ∃ a : R, a*a=u

theorem gram_scale (roots : Roots R) {H : M R} (h : Gram H) (c : R) (hc : 0 ≤ c) :
    Gram (scale c H) := by
  obtain ⟨a,ha⟩ := roots _ hc
  induction h with
  | rank v =>
    have e : scale c (pureM v) = pureM (fun i => (a*(v i).1,a*(v i).2)) := by
      funext i j
      simp only [scale,pureM,mul,star]
      congr 1 <;> grind
    rw [e]; exact .rank _
  | @sum A B _ _ ih jh =>
    have e : scale c (plus A B) = plus (scale c A) (scale c B) := by
      funext i j
      simp only [scale,plus,add]; congr 1 <;> grind
    rw [e]; exact .sum ih jh

theorem gram_cancel (roots : Roots R) {H : M R} {c : R} (h : Gram (scale c H)) (hc : 0 < c) :
    Gram H := by
  have nz : c ≠ 0 := by grind
  have hi := Field.mul_inv_cancel nz
  have hn : 0 ≤ c⁻¹ := by
    apply Classical.byContradiction
    intro ng
    have lt : c⁻¹ < 0 := Std.not_le.mp ng
    have pos := mul_pos hc (show 0 < -c⁻¹ by grind)
    grind
  have e : scale c⁻¹ (scale c H) = H := by
    funext i j
    apply Prod.ext <;> simp only [scale] <;> grind
  have g := gram_scale roots h _ hn
  rw [e] at g
  exact g

theorem sq_zero (P : M R) (h : ∀ i, (sq P i i).1=0) (i j : Z) : P i j=(0,0) := by
  have hi := h i
  simp only [sq,pureM,mul,star,plus,add] at hi
  have z (t : R) (eq : t*t=0) : t=0 := by
    by_cases l : 0 < t
    · have := mul_pos l l; grind
    by_cases u : t < 0
    · have p : 0 < -t := by grind
      have := mul_pos p p; grind
    grind
  have h1 := sq_nonneg (a:=(P i 0).1)
  have h2 := sq_nonneg (a:=(P i 0).2)
  have h3 := sq_nonneg (a:=(P i 1).1)
  have h4 := sq_nonneg (a:=(P i 1).2)
  have h5 := sq_nonneg (a:=(P i 2).1)
  have h6 := sq_nonneg (a:=(P i 2).2)
  apply Prod.ext <;> apply z <;> rcases tri j with rfl|rfl|rfl <;> grind

theorem from_identity (roots : Roots R) (H : M R) (ht : 0 < tr H)
    (hq : 0 ≤ q H) (hd : 0 ≤ determinant H)
    (factor : scale (coeff H) H = rhs H) : Gram H := by
  by_cases good : 0 < coeff H
  · apply gram_cancel roots _ good
    rw [factor]
    exact .sum (gram_scale roots (gram_sq _) _ (by grind))
      (.sum (gram_scale roots (gram_sq _) _ hq)
        (gram_scale roots gram_id _ (mul_nonneg (by grind) hd)))
  have zq : q H=0 := by
    apply Classical.byContradiction
    intro nz
    have := mul_pos ht (show 0 < q H by grind)
    unfold coeff at good
    grind
  have zd : determinant H=0 := by unfold coeff at good; rw [zq] at good; grind
  have hp (i : Z) : (sq (remM H) i i).1=0 := by
    have eq := congrArg (fun A : M R => (A i i).1) factor
    simp only [coeff,rhs,scale,zq,zd,plus,add] at eq
    grind
  have eq : sq H = scale (tr H) H := by
    funext i j
    have e := sq_zero _ hp i j
    simp only [remM,plus,add,scale,Prod.mk.injEq] at e
    apply Prod.ext <;> simp only [scale] <;> grind
  apply gram_cancel roots _ ht
  rw [← eq]; exact gram_sq _

theorem positive (roots : Roots R) (r : R) (hr : r*r=3)
    (w : Tab R) (norm : sigma w=1) (h : Family.Q w) : Gram (matrix r w) := by
  obtain ⟨h1,h2⟩ := h
  have t := trace_eq r w
  have s2 := square_eq r hr w
  have d := det_eq r hr w
  apply from_identity roots _ _ _ _ (wig_identity r w)
  · grind
  · unfold q; rw [t,norm,s2]; grind
  · grind
#print axioms identity
#print axioms positive
end Factor
