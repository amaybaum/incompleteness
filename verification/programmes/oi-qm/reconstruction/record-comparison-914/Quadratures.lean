import Marker

/-!
# Two real oscillator pairs and weighted slack

The real and imaginary transverse coordinates correspond to twice the
complex product of the conjugate of the first mode with the second.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section

structure Modes (K : Type) where
  ar : K
  ai : K
  br : K
  bi : K

variable {K X : Type} [CommRing K]

namespace Modes
variable (p : Modes K)

def first := p.ar*p.ar + p.ai*p.ai
def second := p.br*p.br + p.bi*p.bi
def power := p.first + p.second
def imbalance := p.first - p.second
def cosine := 2*(p.ar*p.br + p.ai*p.bi)
def sine := 2*(p.ar*p.bi - p.ai*p.br)

theorem identity : p.imbalance*p.imbalance + p.cosine*p.cosine + p.sine*p.sine =
    p.power*p.power := by
  unfold imbalance cosine sine power first second
  grind

theorem sphere (hp : p.power = 1) :
    p.imbalance*p.imbalance + p.cosine*p.cosine + p.sine*p.sine = 1 := by
  rw [p.identity,hp]
  grind

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem normalize {z x y : K} (hp : 0 < p.power) (hz : p.power*z=p.imbalance)
    (hx : p.power*x=p.cosine) (hy : p.power*y=p.sine) : z*z+x*x+y*y = 1 := by
  have h := p.identity
  rw [← hz, ← hx, ← hy] at h
  have pos : 0 < p.power*p.power := by
    have := OrderedRing.mul_lt_mul_of_pos_left hp hp
    grind
  have eq : p.power*p.power * (z*z+x*x+y*y) = p.power*p.power := by grind
  by_cases low : z*z+x*x+y*y < 1
  · have := OrderedRing.mul_lt_mul_of_pos_left low pos
    grind
  by_cases high : 1 < z*z+x*x+y*y
  · have := OrderedRing.mul_lt_mul_of_pos_left high pos
    grind
  grind
end Modes

variable [LE K] [LT K]

namespace Integral
variable (m : Integral X K) {z x y f : X → K}

def spread (f : X → K) := m.L (fun i => (f i - m.L f)*(f i - m.L f))

def loss (z x y : X → K) := m.L (fun i => 1 - (z i*z i + x i*x i + y i*y i))

theorem variance (h : m.L (fun _ => 1) = 1) (hf : m.ok f) :
    m.spread f = m.L (fun i => f i*f i) - m.L f*m.L f := by
  have eq : (fun i => (f i - m.L f)*(f i - m.L f)) =
      (fun i => f i*f i - 2*m.L f*f i + (m.L f*m.L f)*1) := by
    funext i
    grind
  unfold spread
  rw [eq, m.linear (m.sub (m.mul hf hf) (m.smul _ hf)) (m.const _),
      m.diff (m.mul hf hf) (m.smul _ hf), m.scale _ hf,
      m.scale _ (m.const 1), h]
  grind

theorem slack (h : m.L (fun _ => 1) = 1) (hz : m.ok z) (hx : m.ok x) (hy : m.ok y) :
    1 - m.L z*m.L z - (m.L x*m.L x + m.L y*m.L y) =
      m.loss z x y + m.spread z + m.spread x + m.spread y := by
  unfold loss
  have oz := m.mul hz hz
  have ox := m.mul hx hx
  have oy := m.mul hy hy
  rw [m.diff (m.const 1) (m.add (m.add oz ox) oy),
      m.linear (m.add oz ox) oy, m.linear oz ox, h,
      m.variance h hz, m.variance h hx, m.variance h hy]
  grind

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem spread_nonneg (hf : m.ok f) : 0 ≤ m.spread f := by
  have d := m.sub hf (m.const (m.L f))
  exact m.nonneg (m.mul d d) (fun _ => squareNonneg _)

theorem loss_nonneg (hz : m.ok z) (hx : m.ok x) (hy : m.ok y)
    (ball : ∀ i, z i*z i + x i*x i + y i*y i ≤ 1) : 0 ≤ m.loss z x y := by
  apply m.nonneg (m.sub (m.const 1) (m.add (m.add (m.mul hz hz) (m.mul hx hx)) (m.mul hy hy)))
  intro i
  have := ball i
  grind

theorem mixture (h : m.L (fun _ => 1) = 1) (hz : m.ok z) (hx : m.ok x) (hy : m.ok y)
    (ball : ∀ i, z i*z i + x i*x i + y i*y i ≤ 1) :
    m.L z*m.L z + m.L x*m.L x + m.L y*m.L y ≤ 1 := by
  have := m.slack h hz hx hy
  have := m.loss_nonneg hz hx hy ball
  have := m.spread_nonneg hz
  have := m.spread_nonneg hx
  have := m.spread_nonneg hy
  grind

theorem twoMode (p : X → Modes K) (h : m.L (fun _ => 1) = 1)
    (hz : m.ok z) (hx : m.ok x) (hy : m.ok y)
    (hp : ∀ i, 0 < (p i).power)
    (axial : ∀ i, (p i).power * z i = (p i).imbalance)
    (realPart : ∀ i, (p i).power * x i = (p i).cosine)
    (imagPart : ∀ i, (p i).power * y i = (p i).sine) :
    m.L z*m.L z + m.L x*m.L x + m.L y*m.L y ≤ 1 := by
  apply m.mixture h hz hx hy
  intro i
  rw [(p i).normalize (hp i) (axial i) (realPart i) (imagPart i)]
  grind

/-- The finite instance used for unsorted averages over delivered labels. -/
def finite (A : Alphabet X) (w : X → K) (nw : ∀ i, 0 ≤ w i) : Integral X K where
  ok _ := True
  L f := tally A.labels (fun i => w i * f i)
  const := by intros; trivial
  add := by intros; trivial
  sub := by intros; trivial
  mul := by intros; trivial
  threshold := by intros; trivial
  linear := by
    intro f g _ _
    simp only [Semiring.left_distrib,tally_add]
  scale := by
    intro a f _
    rw [← tally_scale]
    congr 1
    funext i
    grind
  mono := by
    intro f g _ _ h
    exact tally_mono _ (fun i => OrderedRing.mul_le_mul_of_nonneg_left (h i) (nw i))

theorem finite_normal (A : Alphabet X) (w : X → K) (nw : ∀ i, 0 ≤ w i)
    (hw : tally A.labels w = 1) : (finite A w nw).L (fun _ => 1) = 1 := by
  simp only [finite,Semiring.mul_one,hw]

end Integral
end
end Records

#print axioms Records.Modes.identity
#print axioms Records.Modes.normalize
#print axioms Records.Integral.variance
#print axioms Records.Integral.slack
#print axioms Records.Integral.mixture
#print axioms Records.Integral.twoMode
#print axioms Records.Integral.finite
