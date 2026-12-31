import Responses

/-!
# Positive-part densities and calibrated hemisphere reads

Coordinates are in path, first transverse, second transverse order.
An incoming point may carry more than its direction. Each preparation
weights the whole point through the stated density on a common base.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section

structure Vec (K : Type) where
  z : K
  x : K
  y : K

variable {K X : Type} [CommRing K]

def dot (s n : Vec K) := s.z*n.z + s.x*n.x + s.y*n.y
def UnitVec (s : Vec K) := dot s s = 1
def opp (s : Vec K) : Vec K := ⟨-s.z, -s.x, -s.y⟩
def axial : Vec K := ⟨1,0,0⟩
def south : Vec K := ⟨-1,0,0⟩
def east : Vec K := ⟨0,1,0⟩
def west : Vec K := ⟨0,-1,0⟩
def tilted (c d : K) : Vec K := ⟨-c,-d,0⟩

theorem axial_unit : UnitVec (axial (K := K)) := by simp only [UnitVec, dot, axial]; grind only
theorem south_unit : UnitVec (south (K := K)) := by simp only [UnitVec, dot, south]; grind only
theorem east_unit : UnitVec (east (K := K)) := by simp only [UnitVec, dot, east]; grind only
theorem west_unit : UnitVec (west (K := K)) := by simp only [UnitVec, dot, west]; grind only
theorem opp_unit {s : Vec K} (h : UnitVec s) : UnitVec (opp s) := by
  unfold UnitVec dot at *
  simp only [opp]
  grind only

theorem tilt_unit {c d : K} (h : c*c+d*d=1) : UnitVec (tilted c d) := by
  simp only [UnitVec, dot, tilted]
  grind only

structure Source (X K : Type) [CommRing K] [LE K] [LT K] where
  m : Integral X K
  dir : X → Vec K
  unit : ∀ i, UnitVec (dir i)
  coord : ∀ s, m.ok (fun i => dot s (dir i))
  normal : ∀ s, UnitVec s → m.L (fun i => positive (dot s (dir i))) = 1

namespace Source
variable [LE K] [LT K]
variable (S : Source X K)

def r (s : Vec K) (i : X) := positive (dot s (S.dir i))
def H (n : Vec K) (i : X) := hit (dot n (S.dir i))
def prob (s : Vec K) (f : X → K) := S.m.L (fun i => S.r s i * f i)

theorem rok (s : Vec K) : S.m.ok (S.r s) := S.m.part (S.coord s)
theorem hok (n : Vec K) : S.m.ok (S.H n) := S.m.threshold (S.coord n)

def Calibrated :=
  ∀ s n, UnitVec s → UnitVec n → 2*S.prob s (S.H n) = 1+dot s n

/-- Invariance is needed only on admissible tests. Null ties mean the
mass left between the two strictly open hemispheres is zero. -/
structure Symmetry : Prop where
  inversion : ∃ a : X → X, (∀ i, S.dir (a i) = opp (S.dir i)) ∧
    ∀ f, S.m.ok f → S.m.L (fun i => f (a i)) = S.m.L f
  turn : ∀ n, UnitVec n → ∃ t : X → X,
    (∀ s i, dot s (S.dir (t i)) = 2*dot s n * dot n (S.dir i) - dot s (S.dir i)) ∧
    ∀ f, S.m.ok f → S.m.L (fun i => f (t i)) = S.m.L f
  null : ∀ s n, UnitVec s → UnitVec n →
    S.prob s (fun i => 1 - (S.H n i + S.H (opp n) i)) = 0

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem rpos (s : Vec K) (i : X) : 0 ≤ S.r s i := positive_nonneg _

def atInput (s : Vec K) : Integral X K := S.m.weighted (S.r s) (S.rok s) (S.rpos s)

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem mass {s : Vec K} (hs : UnitVec s) : S.prob s (fun _ => 1) = 1 := by
  unfold prob
  simp only [Semiring.mul_one]
  exact S.normal s hs

theorem prob_add (s : Vec K) {f g : X → K} (hf : S.m.ok f) (hg : S.m.ok g) :
    S.prob s (fun i => f i + g i) = S.prob s f + S.prob s g :=
  (S.atInput s).linear hf hg

theorem prob_sub (s : Vec K) {f g : X → K} (hf : S.m.ok f) (hg : S.m.ok g) :
    S.prob s (fun i => f i - g i) = S.prob s f - S.prob s g :=
  (S.atInput s).diff hf hg

theorem prob_scale (s : Vec K) (a : K) {f : X → K} (hf : S.m.ok f) :
    S.prob s (fun i => a * f i) = a*S.prob s f :=
  (S.atInput s).scale a hf

theorem prob_const {s : Vec K} (hs : UnitVec s) (a : K) :
    S.prob s (fun _ => a) = a := by
  have t := S.prob_scale s a (S.m.const 1)
  simp only [Semiring.mul_one, S.mass hs] at t
  exact t

def onInput (s : Vec K) (k : Kernel S.m) : Kernel (S.atInput s) where
  p := k.p
  pos := k.pos
  full := k.full
  ok := k.ok
  committed := k.committed

theorem normalized (k : Kernel S.m) {s : Vec K} (hs : UnitVec s) :
    (∀ j b t, 0 ≤ S.prob s (k.p j b t)) ∧
    (∀ j, S.prob s (k.p j true true) + S.prob s (k.p j true false) +
      (S.prob s (k.p j false true) + S.prob s (k.p j false false)) = 1) ∧
    (∀ b, S.prob s (k.p .path b true) + S.prob s (k.p .path b false) =
      S.prob s (k.p .cross b true) + S.prob s (k.p .cross b false)) :=
  (S.onInput s k).observed (S.mass hs)

theorem hemisphere (sym : S.Symmetry) : S.Calibrated := by
  intro s n hs hn
  have inv : S.prob (opp s) (S.H n) = S.prob s (S.H (opp n)) := by
    obtain ⟨a,ha,ia⟩ := sym.inversion
    unfold prob
    rw [← ia _ (S.m.mul (S.rok (opp s)) (S.hok n))]
    congr 1
    funext i
    have h₁ : dot (opp s) (S.dir (a i)) = dot s (S.dir i) := by
      rw [ha]
      clear ha ia
      simp only [dot, opp]
      grind only
    have h₂ : dot n (S.dir (a i)) = dot (opp n) (S.dir i) := by
      rw [ha]
      clear ha ia
      simp only [dot, opp]
      grind only
    unfold r H
    rw [h₁, h₂]
  have hsum : S.prob s (S.H n) + S.prob (opp s) (S.H n) = 1 := by
    have h := sym.null s n hs hn
    rw [S.prob_sub _ (S.m.const 1) (S.m.add (S.hok n) (S.hok (opp n))),
        S.mass hs, S.prob_add _ (S.hok n) (S.hok (opp n)), ← inv] at h
    grind only
  let f := fun i => dot s (S.dir i) * S.H n i
  have hf : S.m.ok f := S.m.mul (S.coord s) (S.hok n)
  have reflect : S.m.L f = dot s n := by
    obtain ⟨t,ht,it⟩ := sym.turn n hn
    have eq : (fun i => f (t i)) = (fun i => 2*dot s n * S.r n i - f i) := by
      funext i
      have nh : dot n (S.dir (t i)) = dot n (S.dir i) := by
        rw [ht, show dot n n = 1 from hn]
        clear it ht
        grind only
      simp only [f, H, r, nh, ht s]
      clear it ht
      grind only [positive, hit]
    have h := it _ hf
    clear it ht
    have norm : S.m.L (S.r n) = 1 := S.normal n hn
    rw [eq, S.m.diff (S.m.smul _ (S.rok n)) hf, S.m.scale _ (S.rok n), norm] at h
    grind only
  have diff : S.prob s (S.H n) - S.prob (opp s) (S.H n) = S.m.L f := by
    unfold prob
    rw [← S.m.diff (S.m.mul (S.rok s) (S.hok n)) (S.m.mul (S.rok (opp s)) (S.hok n))]
    congr 1
    funext i
    have h : dot (opp s) (S.dir i) = -dot s (S.dir i) := by
      simp only [dot, opp]
      grind only
    have z : S.r s i - S.r (opp s) i = dot s (S.dir i) := by
      unfold r
      rw [h]
      grind only [positive]
    unfold f
    grind only
  grind only

theorem order {c d : K} (hd : 0 ≤ d) (i : X) :
    c*S.r south i ≤ S.r (tilted c d) i + d*S.r east i := by
  have p : dot (tilted c d) (S.dir i) =
      c*dot south (S.dir i) - d*dot east (S.dir i) := by
    simp only [dot, tilted, south, east]
    grind only
  have h := OrderedRing.mul_le_mul_of_nonneg_left (le_positive (dot east (S.dir i))) hd
  have h₁ := nonnegMul hd (S.rpos east i)
  have h₂ := S.rpos (tilted c d) i
  have h₃ := le_positive (dot (tilted c d) (S.dir i))
  unfold r at *
  by_cases b : 0 < dot south (S.dir i)
  · rw [show positive (dot south (S.dir i)) = dot south (S.dir i) by grind only [positive]]
    grind only
  · rw [show positive (dot south (S.dir i)) = 0 by grind only [positive]]
    grind only

theorem three (k : Kernel S.m) {c d : K} (hc : 0 ≤ c) (hd : 0 ≤ d) :
    c*S.prob south k.q ≤ S.prob (tilted c d) k.u +
      c*S.prob south k.w + d*S.prob east k.q :=
  k.three (S.rok south) (S.rok (tilted c d)) (S.rok east)
    (fun i => nonnegMul hc (S.rpos south i))
    (S.rpos _) (fun i => nonnegMul hd (S.rpos east i)) (S.order (c := c) hd)
end Source
end
end Records

#print axioms Records.Source.normalized
#print axioms Records.Source.hemisphere
#print axioms Records.Source.three
