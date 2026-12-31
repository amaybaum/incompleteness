import Selector

/-!
# A five-event inequality with two defect terms

The general bound uses unconditioned response probabilities. A missing
cross answer after a first plus can contribute to the second defect.
All five data are joint probabilities per attempt.
-/
namespace Records
open Std Lean.Grind Classical Setting
noncomputable section

structure Five (K : Type) where
  u : K
  w : K
  east : K
  west : K
  south : K

variable {K X : Type} [CommRing K]

def Five.gap (p : Five K) (c d : K) :=
  c*p.south - p.u - p.w - d*(p.east+p.west)

variable [LE K] [LT K]

def Five.within (p t : Five K) (e : K) : Prop :=
  magnitude (p.u-t.u) ≤ e ∧ magnitude (p.w-t.w) ≤ e ∧
  magnitude (p.east-t.east) ≤ e ∧ magnitude (p.west-t.west) ≤ e ∧
  magnitude (p.south-t.south) ≤ e

def Source.five (S : Source X K) (k : Kernel S.m) (c d : K) : Five K :=
  ⟨S.prob (tilted c d) k.u, S.prob (tilted c (-d)) k.w, S.prob east k.q,
   S.prob west k.q, S.prob south k.q⟩

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem coverage {q u w hz hx f : K}
    (first : q ≤ hz) (partition : hx = u+w+f) (lost : 0 ≤ f) :
    positive (q-u-w) ≤ f + positive (hz-hx) := by grind [positive]

theorem fivePoint {q u w a b s x y c d : K}
    (hq : 0 ≤ q) (h1 : q ≤ 1) (hu : 0 ≤ u) (hw : 0 ≤ w)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    c*(s*q) ≤ a*u + b*w + d*(x*q+y*q) +
      (positive (c*s-d*(x+y)-lower a b) + lower a b*positive (q-u-w)) := by
  let r := lower a b
  have hr : 0 ≤ r := by unfold r; grind [lower]
  have ra : r ≤ a := by unfold r; grind [lower]
  have rb : r ≤ b := by unfold r; grind [lower]
  have h₁ : (c*s-d*(x+y)-r)*q ≤ positive (c*s-d*(x+y)-r) := by
    have := OrderedRing.mul_le_mul_of_nonneg_right (le_positive (c*s-d*(x+y)-r)) hq
    have := OrderedRing.mul_le_mul_of_nonneg_left h1 (positive_nonneg (c*s-d*(x+y)-r))
    grind
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left (le_positive (q-u-w)) hr
  have h₃ := OrderedRing.mul_le_mul_of_nonneg_right ra hu
  have h₄ := OrderedRing.mul_le_mul_of_nonneg_right rb hw
  change _ ≤ _ + (positive (c*s-d*(x+y)-r) + r*positive (q-u-w))
  grind

/-- Arbitrary densities and response functions, with separate one-sided
price for each pointwise defect. -/
theorem Integral.fiveBound (m : Integral X K) (c d : K)
    {q u w a b s x y : X → K}
    (oq : m.ok q) (ou : m.ok u) (ow : m.ok w)
    (oa : m.ok a) (ob : m.ok b) (os : m.ok s) (ox : m.ok x) (oy : m.ok y)
    (hq : ∀ i, 0 ≤ q i) (h1 : ∀ i, q i ≤ 1)
    (hu : ∀ i, 0 ≤ u i) (hw : ∀ i, 0 ≤ w i)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) :
    c*m.L (fun i => s i*q i) ≤ m.L (fun i => a i*u i) + m.L (fun i => b i*w i) +
      d*(m.L (fun i => x i*q i) + m.L (fun i => y i*q i)) +
      (m.L (fun i => positive (c*s i-d*(x i+y i)-lower (a i) (b i))) +
       m.L (fun i => lower (a i) (b i)*positive (q i-u i-w i))) := by
  have au := m.mul oa ou
  have bw := m.mul ob ow
  have xq := m.mul ox oq
  have yq := m.mul oy oq
  have sq := m.mul os oq
  have ol := m.minOk oa ob
  have loss := m.part (m.sub (m.sub (m.smul c os) (m.smul d (m.add ox oy))) ol)
  have miss := m.mul ol (m.part (m.sub (m.sub oq ou) ow))
  have h := m.mono (m.smul c sq)
    (m.add (m.add (m.add au bw) (m.smul d (m.add xq yq))) (m.add loss miss))
    (fun i => fivePoint (hq i) (h1 i) (hu i) (hw i) (ha i) (hb i))
  rw [m.scale c sq, m.linear (m.add (m.add au bw) (m.smul d (m.add xq yq))) (m.add loss miss),
    m.linear (m.add au bw) (m.smul d (m.add xq yq)), m.linear au bw,
    m.scale d (m.add xq yq), m.linear xq yq, m.linear loss miss] at h
  exact h

namespace Source
variable (S : Source X K)

theorem density {c d : K} (hd : 0 ≤ d) (i : X) :
    c*S.r south i - d*(S.r east i + S.r west i) ≤
      lower (S.r (tilted c d) i) (S.r (tilted c (-d)) i) := by
  have right := S.order (c := c) hd i
  have other : c*S.r south i ≤ S.r (tilted c (-d)) i + d*S.r west i := by
    have p : dot (tilted c (-d)) (S.dir i) =
        c*dot south (S.dir i) - d*dot west (S.dir i) := by
      simp only [dot, tilted, south, west]
      grind
    have h := OrderedRing.mul_le_mul_of_nonneg_left (le_positive (dot west (S.dir i))) hd
    have := nonnegMul hd (S.rpos west i)
    have := S.rpos (tilted c (-d)) i
    have := le_positive (dot (tilted c (-d)) (S.dir i))
    unfold r at *
    by_cases b : 0 < dot south (S.dir i)
    · rw [show positive (dot south (S.dir i)) = dot south (S.dir i) by grind [positive]]
      grind
    · rw [show positive (dot south (S.dir i)) = 0 by grind [positive]]
      grind
  have := nonnegMul hd (S.rpos east i)
  have := nonnegMul hd (S.rpos west i)
  grind [lower]

theorem five_le (k : Kernel S.m) {c d : K} (hd : 0 ≤ d) :
    (S.five k c d).gap c d ≤ 0 := by
  have low : ∀ i, k.q i ≤ 1 := by
    intro i
    obtain ⟨_,_,_,h,l⟩ := k.causal i
    grind
  have h := S.m.fiveBound c d (k.ok path true false) (k.ok cross true true)
    (k.ok cross true false) (S.rok (tilted c d)) (S.rok (tilted c (-d)))
    (S.rok south) (S.rok east) (S.rok west)
    (k.pos path true false) low (k.pos cross true true) (k.pos cross true false)
    (S.rpos _) (S.rpos _)
  have l : (fun i => positive (c*S.r south i-d*(S.r east i+S.r west i)-
      lower (S.r (tilted c d) i) (S.r (tilted c (-d)) i))) = (fun _ => 0) := by
    funext i
    have := S.density (c := c) hd i
    grind [positive]
  have p : (fun i => lower (S.r (tilted c d) i) (S.r (tilted c (-d)) i) *
      positive (k.p path true false i - k.p cross true true i - k.p cross true false i)) =
      (fun _ => 0) := by
    funext i
    obtain ⟨_,_,_,q,_⟩ := k.causal i
    unfold Kernel.q Kernel.u Kernel.w at q
    grind [positive]
  rw [l,p,S.m.zero] at h
  simp only [five, Five.gap, prob, Kernel.q, Kernel.u, Kernel.w]
  grind
end Source

theorem Five.cost {p t err : Five K} {c d : K} (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hu : magnitude (p.u-t.u) ≤ err.u) (hw : magnitude (p.w-t.w) ≤ err.w)
    (he : magnitude (p.east-t.east) ≤ err.east) (hr : magnitude (p.west-t.west) ≤ err.west)
    (hs : magnitude (p.south-t.south) ≤ err.south) :
    t.gap c d - p.gap c d ≤ err.u + err.w + d*(err.east+err.west) + c*err.south := by
  have s := OrderedRing.mul_le_mul_of_nonneg_left
    (show t.south-p.south ≤ err.south by grind [magnitude]) hc
  have e := OrderedRing.mul_le_mul_of_nonneg_left
    (show p.east-t.east ≤ err.east by grind [magnitude]) hd
  have r := OrderedRing.mul_le_mul_of_nonneg_left
    (show p.west-t.west ≤ err.west by grind [magnitude]) hd
  unfold gap
  grind [magnitude]

theorem Five.bound {p t : Five K} {c d e : K} (hc : 0 ≤ c) (hd : 0 ≤ d)
    (h : p.gap c d ≤ 0) (err : p.within t e) : t.gap c d ≤ (2+2*d+c)*e := by
  obtain ⟨a,b,f,g,q⟩ := err
  have := Five.cost (err := ⟨e,e,e,e,e⟩) hc hd a b f g q
  grind
end
end Records

#print axioms Records.coverage
#print axioms Records.Integral.fiveBound
#print axioms Records.Source.five_le
#print axioms Records.Five.cost
#print axioms Records.Five.bound
