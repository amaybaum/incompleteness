import Std

/- Local probabilities and residual responses live in an ordered ring.
   A list below may have arbitrary length and unnormalized weights. -/
namespace RecordCheck
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem midpoint {a b x y : R} (h : x+y=a+b)
    (ha : a=0) (hb : b=0) (hx : 0 ≤ x) (hy : 0 ≤ y) : x=0 := by grind

def mismatch (p q : R) := p*(1-q)+(1-p)*q

theorem endpoints {p q : R} (pl : 0 ≤ p) (ph : p ≤ 1)
    (ql : 0 ≤ q) (qh : q ≤ 1) (h : mismatch p q = 0) :
    (p=0 ∧ q=0) ∨ (p=1 ∧ q=1) := by
  unfold mismatch at h
  have ha := OrderedRing.mul_nonneg pl (show 0 ≤ 1-q by grind)
  have hb := OrderedRing.mul_nonneg (show 0 ≤ 1-p by grind) ql
  have h1 : p*(1-q)=0 := by grind
  have h2 : (1-p)*q=0 := by grind
  by_cases he : p=0
  · grind
  have hz : q=1 := by
    apply Classical.byContradiction
    intro hn
    have hpos := OrderedRing.mul_pos (show 0 < p by grind) (show 0 < 1-q by grind)
    grind
  grind

theorem sq (s : R) : 0 ≤ s*s := by
  rcases Std.le_total (a := 0) (b := s) with h|h
  · exact OrderedRing.mul_nonneg h h
  · have u : 0 ≤ -s := by grind
    have v := OrderedRing.mul_nonneg u u
    grind

theorem point {p q u v k a b : R} (hk : 0 ≤ k)
    (hu : u*u ≤ k*(p*(1-p))+a) (hv : v*v ≤ k*(q*(1-q))+b) :
    2*(u*v) ≤ k*mismatch p q + (a+b) := by
  have h := sq (u-v)
  have g := OrderedRing.mul_nonneg hk (sq (p-q))
  unfold mismatch
  grind

structure Part (R : Type) where
  w : R
  p : R
  q : R
  u : R
  v : R

def total (f : Part R → R) : List (Part R) → R
  | [] => 0
  | h::t => h.w*f h + total f t

theorem mixture (k a b : R) (hk : 0 ≤ k) (xs : List (Part R))
    (valid : ∀ t ∈ xs, 0 ≤ t.w ∧ t.u*t.u ≤ k*(t.p*(1-t.p))+a ∧
      t.v*t.v ≤ k*(t.q*(1-t.q))+b) :
    2 * total (fun t => t.u*t.v) xs ≤
    k * total (fun t => mismatch t.p t.q) xs + (a+b)*total (fun _ => 1) xs := by
  induction xs with
  | nil => simp [total]; grind
  | cons t ts ih =>
    obtain ⟨hw,hu,hv⟩ := valid t (by simp)
    have hh := OrderedRing.mul_le_mul_of_nonneg_left (point hk hu hv) hw
    have ht := ih (fun s hs => valid s (by simp [hs]))
    simp only [total]
    grind
end RecordCheck
#print axioms RecordCheck.midpoint
#print axioms RecordCheck.endpoints
#print axioms RecordCheck.mixture

namespace RecordCheck
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

/-- A competing product mixture gives value z to a diagnostic. A and B are
    the diagnostic values on the two perfectly aligned endpoints. -/
def allowed (A B : R) (t : Part R) : Prop :=
  0 ≤ t.w ∧ 0 ≤ t.p ∧ t.p ≤ 1 ∧ 0 ≤ t.q ∧ t.q ≤ 1 ∧
    (t.p = 1 → t.q = 1 → t.u = A) ∧ (t.p = 0 → t.q = 0 → t.u = B)

theorem mismatch_nonneg {A B : R} {t : Part R} (h : allowed A B t) :
    0 ≤ t.w * mismatch t.p t.q := by
  obtain ⟨hw,hp,hp',hq,hq',_⟩ := h
  apply OrderedRing.mul_nonneg hw
  have h1 := OrderedRing.mul_nonneg hp (show 0 ≤ 1-t.q by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 1-t.p by grind) hq
  unfold mismatch
  grind

/-- When there is zero disagreement the product prediction is unique,
    even for unnormalized weights. u is the product's diagnostic response. -/
theorem unique {A B : R} (xs : List (Part R)) (h : ∀ t ∈ xs, allowed A B t)
    (zero : total (fun t => mismatch t.p t.q) xs = 0) :
    total (fun t => t.u) xs =
      A * total (fun t => t.p) xs +
      B * (total (fun _ => 1) xs - total (fun t => t.p) xs) := by
  have nn : ∀ ys : List (Part R), (∀ t ∈ ys, allowed A B t) →
      0 ≤ total (fun t => mismatch t.p t.q) ys := by
    intro ys hv
    induction ys with
    | nil => simp [total]
    | cons t ts ih =>
      have h0 := mismatch_nonneg (hv t (by simp))
      have h1 := ih (fun s hs => hv s (by simp [hs]))
      simp only [total]
      grind
  induction xs with
  | nil => simp [total]; grind
  | cons t ts ih =>
    have hh := h t (by simp)
    have ht : ∀ s ∈ ts, allowed A B s := fun s hs => h s (by simp [hs])
    have h0 := mismatch_nonneg hh
    have h1 := nn ts ht
    simp only [total] at zero ⊢
    have tail := ih ht (by grind)
    obtain ⟨hw,hp,hp',hq,hq',ha,hb⟩ := hh
    by_cases hw0 : t.w = 0
    · grind
    have hm : mismatch t.p t.q = 0 := by
      have h2 := OrderedRing.mul_nonneg hp (show 0 ≤ 1-t.q by grind)
      have h3 := OrderedRing.mul_nonneg (show 0 ≤ 1-t.p by grind) hq
      have h4 : 0 ≤ mismatch t.p t.q := by unfold mismatch; grind
      apply Classical.byContradiction
      intro hn
      have he := OrderedRing.mul_pos (show 0 < t.w by grind)
        (show 0 < mismatch t.p t.q by grind)
      grind
    rcases endpoints hp hp' hq hq' hm with h | h <;> grind
end RecordCheck
#print axioms RecordCheck.unique
