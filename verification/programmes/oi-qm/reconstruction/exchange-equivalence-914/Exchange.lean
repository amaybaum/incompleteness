import Support

/-!
# An exchange profile and the equal-sign test

The angular slice, integral properties and measured correlations are
interfaces to the physical derivation in LAW and RESULT.
-/

namespace Exchange
open Std Lean.Grind

variable {K Ω : Type} [CommRing K]

/-- Projections onto the incident signal. The variables h and k are
the squared lengths of the half sum and half difference. -/
structure Pair (Ω K : Type) [CommRing K] where
  h : Ω → K
  k : Ω → K
  w : Ω → K
  c : Ω → K
  q : Ω → K
  a : Ω → K
  b : Ω → K
  norm : ∀ i, h i + k i = 1
  dot : ∀ i, h i - k i = w i
  circle : ∀ i, c i * c i + q i * q i = 1
  total : ∀ i, a i + b i = 2 * h i
  split : ∀ i, a i - b i = 2 * k i * c i

def Pair.prod (p : Pair Ω K) (i : Ω) := p.a i * p.b i
def Pair.gap (p : Pair Ω K) (i : Ω) := p.prod i - p.w i

structure Cells (K : Type) [CommRing K] where
  pp : K
  pn : K
  np : K
  nn : K
  mass : pp + pn + np + nn = 1

def Cells.hit (s : Cells K) := s.pp + s.nn
def Cells.corr (s : Cells K) := s.pp + s.nn - s.pn - s.np

variable [LE K] [LT K]

/-- Only three bounded functions are integrated. The predicate ae
means almost everywhere. The k = 0 slice is allowed to be exceptional. -/
structure Profile (Ω K : Type) [CommRing K] [LE K] [LT K] where
  p : Pair Ω K
  ae : (Ω → Prop) → Prop
  avg : (Ω → K) → K
  lift : ∀ f g : Ω → Prop, ae f → (∀ i, 0 < p.k i → f i → g i) → ae g
  centered : avg p.w = 0
  sub : avg p.gap = avg p.prod - avg p.w
  null : ae (fun i => p.gap i = 0) → avg p.gap = 0
  strict : (∀ i, 0 ≤ p.gap i) → ¬ae (fun i => p.gap i = 0) → 0 < avg p.gap
  even : Cells K
  odd : Cells K
  longitudinal : even.corr = avg p.prod
  trace : even.corr + 2 * odd.corr = avg p.w

def Profile.routed (t : Profile Ω K) := t.ae (fun i => t.p.q i = 0)
def Profile.coeff (t : Profile Ω K) := t.avg t.p.prod

def ForwardEvent (t : Profile Ω K) : Prop :=
  t.routed → t.even.hit = t.odd.hit

def ConverseEvent (t : Profile Ω K) : Prop :=
  t.even.hit = t.odd.hit → t.routed

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

/-- The same defect is the product of the two projection deficits and
the square of the transverse sine, weighted by the incoming difference. -/
theorem slice (p : Pair Ω K) (i : Ω) :
    p.gap i = (1 - p.a i) * (1 - p.b i) ∧
    p.gap i = (p.k i * p.q i) * (p.k i * p.q i) := by
  have norm := p.norm i
  have dot := p.dot i
  have total := p.total i
  have split := p.split i
  have a : p.a i = p.h i + p.k i * p.c i := by grind
  have b : p.b i = p.h i - p.k i * p.c i := by grind
  have unit := congrArg (fun z => (p.k i * p.k i) * z) (p.circle i)
  have prod : p.h i * p.h i - p.k i * p.k i = p.w i := by
    have h := congrArg (fun z => (p.h i - p.k i) * z) norm
    grind
  unfold Pair.gap Pair.prod
  constructor
  · grind
  · rw [a,b]
    grind

theorem nonneg (p : Pair Ω K) (i : Ω) : 0 ≤ p.gap i := by
  rw [(slice p i).2]
  exact TwoReads.square _

theorem sineZero (p : Pair Ω K) (i : Ω) (hk : 0 < p.k i)
    (eq : p.gap i = 0) : p.q i = 0 := by
  rw [(slice p i).2] at eq
  have aux : p.k i * p.q i = 0 := by
    by_cases h : 0 < p.k i * p.q i
    · have lt := OrderedRing.mul_lt_mul_of_pos_left h h
      grind
    by_cases h' : p.k i * p.q i < 0
    · have pos : 0 < -(p.k i * p.q i) := by grind
      have lt := OrderedRing.mul_lt_mul_of_pos_left pos pos
      grind
    grind
  by_cases h : 0 < p.q i
  · have := OrderedRing.mul_lt_mul_of_pos_left h hk
    grind
  by_cases h : p.q i < 0
  · have := OrderedRing.mul_lt_mul_of_pos_left h hk
    grind
  grind

theorem zeroCoeff (t : Profile Ω K) (hr : t.routed) : t.coeff = 0 := by
  have h := t.null (t.lift _ _ hr (by
    intro i _ hq
    rw [(slice t.p i).2, hq]
    grind))
  rw [t.sub, t.centered] at h
  unfold Profile.coeff
  grind

theorem posCoeff (t : Profile Ω K) (hr : ¬t.routed) : 0 < t.coeff := by
  have h := t.strict (nonneg t.p) (fun hz =>
    hr (t.lift _ _ hz (fun i hk hg => sineZero t.p i hk hg)))
  rw [t.sub, t.centered] at h
  unfold Profile.coeff
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem equalSigns (s : Cells K) : 2 * s.hit = 1 + s.corr :=
  TwoReads.repeatEvent s.mass rfl

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem contrast (t : Profile Ω K) :
    4 * (t.even.hit - t.odd.hit) = 3 * t.coeff := by
  have he := equalSigns t.even
  have ho := equalSigns t.odd
  have tr := t.trace
  rw [t.centered] at tr
  have lon := t.longitudinal
  unfold Profile.coeff
  grind

theorem forwardEvent (t : Profile Ω K) : ForwardEvent t := by
  intro hr
  have h := contrast t
  rw [zeroCoeff t hr] at h
  grind

theorem detect (t : Profile Ω K) (hr : ¬t.routed) :
    t.odd.hit < t.even.hit := by
  have h := contrast t
  have hp := posCoeff t hr
  grind

theorem converseEvent (t : Profile Ω K) : ConverseEvent t := by
  intro h
  apply Classical.byContradiction
  intro hn
  have := detect t hn
  grind

end Exchange

#print axioms Exchange.slice
#print axioms Exchange.nonneg
#print axioms Exchange.sineZero
#print axioms Exchange.zeroCoeff
#print axioms Exchange.posCoeff
#print axioms Exchange.equalSigns
#print axioms Exchange.contrast
#print axioms Exchange.forwardEvent
#print axioms Exchange.detect
#print axioms Exchange.converseEvent
