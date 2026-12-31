import Joint

/-!
# Attaining the three scores, at the level of effective tables

The two planar Bloch axes are the first two coordinates. The accompanying
paper identifies the tables with a circuit, including when the strength
is extremal. Only the effective probabilities are used in this file.
-/

namespace Sequential
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

structure Setup (K : Type) [CommRing K] [LE K] where
  q : K
  d : K
  hq : 4*q=1
  nn : 0 ≤ q
  hd : 2*(d*d)=1
  pn : 0 ≤ d
  a : K
  b : K
  c : K
  disk : a*a+c*c ≤ 1
  side : b*b ≤ 1

def squareSource (r : Setup K) : Source K :=
  { aa := ⟨r.d, r.d, 0⟩
    ab := ⟨r.d, -r.d, 0⟩
    ba := ⟨-r.d, r.d, 0⟩
    bb := ⟨-r.d, -r.d, 0⟩
    haa := by have := r.hd; simp only [dot]; grind
    hab := by have := r.hd; simp only [dot]; grind
    hba := by have := r.hd; simp only [dot]; grind
    hbb := by have := r.hd; simp only [dot]; grind }

def across (r : Setup K) (a c : K) (h : a*a+c*c ≤ 1) : Eff K :=
  { p := r.q
    t := ⟨r.q*a, r.q*c, 0⟩
    mass := r.nn
    pos := by
      have := OrderedRing.mul_le_mul_of_nonneg_left h (sq r.q)
      simp only [dot]
      grind }

def along (r : Setup K) (a b : K) (ha : a*a ≤ 1) (hb : b*b ≤ 1) : Eff K :=
  { p := r.q*(1+a*b)
    t := ⟨r.q*(a+b), 0, 0⟩
    mass := by
      have hh := sq (a+b)
      have pos : 0 ≤ 1+a*b := by grind
      have := OrderedRing.mul_le_mul_of_nonneg_left pos r.nn
      grind
    pos := by
      have na : 0 ≤ 1-a*a := by grind
      have hh := OrderedRing.mul_le_mul_of_nonneg_left hb na
      have ht : (a+b)*(a+b) ≤ (1+a*b)*(1+a*b) := by grind
      have := OrderedRing.mul_le_mul_of_nonneg_left ht (sq r.q)
      simp only [dot]
      grind }

def Eff.flip (e : Eff K) : Eff K :=
  ⟨e.p, ⟨e.t.y, e.t.x, e.t.z⟩, e.mass, by
    have h := e.pos; simp only [dot] at *; grind⟩

def Four.flip (j : Four K) : Four K :=
  ⟨j.pp.flip, j.pm.flip, j.mp.flip, j.mm.flip, j.total⟩

def crossTable (r : Setup K) : Four K :=
  let h := r.disk
  ⟨across r r.a r.c h, across r r.a (-r.c) (by grind),
   across r (-r.a) r.c (by grind), across r (-r.a) (-r.c) (by grind),
   by have := r.hq; simp only [across]; grind⟩

theorem leftBound (r : Setup K) : r.a*r.a ≤ 1 := by
  have := r.disk
  have := sq r.c
  grind

def sameTable (r : Setup K) : Four K :=
  let ha := leftBound r
  let hb := r.side
  ⟨along r r.a r.b ha hb, along r r.a (-r.b) ha (by grind),
   along r (-r.a) r.b (by grind) hb, along r (-r.a) (-r.b) (by grind) (by grind),
   by have := r.hq; simp only [along]; grind⟩

theorem completeFlip {j : Four K} (h : Complete j) : Complete j.flip := by
  intro w
  have t := h ⟨w.y,w.x,w.z⟩
  simp only [Four.flip, Eff.flip, yes, no, probability, dot] at t ⊢
  grind

theorem crossComplete (r : Setup K) : Complete (crossTable r) := by
  intro w
  have := r.hq
  simp only [crossTable, across, yes, no, probability, dot]
  grind

theorem sameComplete (r : Setup K) : Complete (sameTable r) := by
  intro w
  have := r.hq
  simp only [sameTable, along, yes, no, probability, dot]
  grind

def rate (r : Setup K) (a : K) := r.q*(2+2*r.d*a)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem scale (r : Setup K) (a : K) :
    4*rate r a-2 = (2*r.d)*a := by
  have eq : 4*r.q*(2+2*r.d*a) = 2+2*r.d*a := by rw [r.hq]; grind
  unfold rate
  grind

theorem tableB (r : Setup K) :
    8*rate r r.a = bit0 (squareSource r) (crossTable r) +
      bit1 (squareSource r) (crossTable r).flip := by
  simp only [rate, squareSource, crossTable, across, Four.flip, Eff.flip,
    bit0, bit1, yes, no, probability, dot]
  grind

theorem tableX (r : Setup K) :
    8*rate r r.c = bit1 (squareSource r) (crossTable r).swap +
      bit0 (squareSource r) (crossTable r).flip.swap := by
  simp only [rate, squareSource, crossTable, across, Four.flip, Eff.flip,
    Four.swap, bit0, bit1, yes, no, probability, dot]
  grind

theorem tableS (r : Setup K) :
    8*rate r r.b = bit0 (squareSource r) (sameTable r).swap +
      bit1 (squareSource r) (sameTable r).flip.swap := by
  simp only [rate, squareSource, sameTable, along, Four.flip, Eff.flip,
    Four.swap, bit0, bit1, yes, no, probability, dot]
  grind

theorem noSignal (r : Setup K) (w : V K) :
    yes (sameTable r) w = yes (crossTable r) w ∧
    yes (sameTable r).flip w = yes (crossTable r).flip w := by
  simp only [sameTable, crossTable, across, along, Four.flip, Eff.flip,
    yes, probability, dot]
  grind

theorem attain (r : Setup K) :
    Scores K (rate r r.a) (rate r r.b) (rate r r.c) := by
  exact Scores.trial (squareSource r) (crossTable r) (crossTable r).flip
    (sameTable r) (sameTable r).flip _ _ _
    (crossComplete r) (completeFlip (crossComplete r))
    (sameComplete r) (completeFlip (sameComplete r)) (tableB r) (tableS r) (tableX r)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem saturate (r : Setup K) (hd : r.a*r.a+r.c*r.c = 1) (hs : r.b=1) :
    (4*rate r r.a-2)*(4*rate r r.a-2) +
      (4*rate r r.c-2)*(4*rate r r.c-2) = 2 ∧ 4*rate r r.b-2 = 2*r.d := by
  rw [scale, scale, scale, hs]
  have h1 : (2*r.d)*(2*r.d)=2 := by have := r.hd; grind
  have h2 : (2*r.d)*(2*r.d)*(r.a*r.a+r.c*r.c)=2 := by rw [hd,h1];grind
  grind


theorem invert (r : Setup K) (w : K) : rate r (r.d*(4*w-2)) = w := by
  have z := scale r (r.d*(4*w-2))
  have h : 2*(r.d*r.d)*(4*w-2) = 4*w-2 := by rw [r.hd]; grind
  grind

theorem fullRegion {q d : K} (hq : 4*q=1) (nn : 0 ≤ q)
    (hd : 2*(d*d)=1) (pn : 0 ≤ d) (B S X : K) :
    Scores K B S X ↔
    (4*B-2)*(4*B-2)+(4*X-2)*(4*X-2) ≤ 2 ∧ (4*S-2)*(4*S-2) ≤ 2 := by
  refine ⟨region, ?_⟩
  rintro ⟨h1,h2⟩
  have p1 := OrderedRing.mul_le_mul_of_nonneg_left h1 (sq d)
  have p2 := OrderedRing.mul_le_mul_of_nonneg_left h2 (sq d)
  let r : Setup K :=
    ⟨q,d,hq,nn,hd,pn,d*(4*B-2),d*(4*S-2),d*(4*X-2),by grind,by grind⟩
  have h := attain r
  change Scores K (rate r (r.d*(4*B-2))) (rate r (r.d*(4*S-2))) (rate r (r.d*(4*X-2))) at h
  rw [invert, invert, invert] at h
  exact h

end Sequential

#print axioms Sequential.fullRegion

#print axioms Sequential.crossComplete
#print axioms Sequential.sameComplete
#print axioms Sequential.noSignal
#print axioms Sequential.scale
#print axioms Sequential.attain
#print axioms Sequential.saturate
