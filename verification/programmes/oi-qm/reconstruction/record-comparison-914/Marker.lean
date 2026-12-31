import Incoming

/-!
# Guessing from a delivered marker

The finite alphabet contains each observed marker label once. Each cell
is the total mass reporting that label and a given binary direct result.
The comparison with another joint law is on this same alphabet.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section

structure Alphabet (R : Type) where
  labels : List R
  unique : labels.Nodup
  exhaustive : ∀ r, r ∈ labels

structure Direct (R K : Type) where
  plus : R → K
  minus : R → K

variable {K R : Type}

section Ring
variable [CommRing K]

def tally : List R → (R → K) → K
  | [], _ => 0
  | r :: rs, f => f r + tally rs f

theorem tally_add (rs : List R) (f g : R → K) :
    tally rs (fun r => f r + g r) = tally rs f + tally rs g := by
  induction rs with
  | nil => simp only [tally]; grind
  | cons r rs ih => simp only [tally,ih]; grind

theorem tally_scale (rs : List R) (a : K) (f : R → K) :
    tally rs (fun r => a * f r) = a * tally rs f := by
  induction rs with
  | nil => simp only [tally]; grind
  | cons r rs ih => simp only [tally,ih]; grind

theorem tally_sub (rs : List R) (f g : R → K) :
    tally rs (fun r => f r - g r) = tally rs f - tally rs g := by
  induction rs with
  | nil => simp only [tally]; grind
  | cons r rs ih => simp only [tally,ih]; grind

def Direct.mass (B : Direct R K) (r : R) := B.plus r + B.minus r

def Direct.success (B : Direct R K) (A : Alphabet R) (f : R → Bool) :=
  tally A.labels (fun r => if f r then B.plus r else B.minus r)

variable [LE K] [LT K]

structure Direct.Normal (B : Direct R K) (A : Alphabet R) : Prop where
  plus : ∀ r, 0 ≤ B.plus r
  minus : ∀ r, 0 ≤ B.minus r
  total : tally A.labels B.mass = 1

def Direct.best (B : Direct R K) (r : R) : Bool := if B.plus r < B.minus r then false else true

def Direct.advantage (B : Direct R K) (A : Alphabet R) :=
  tally A.labels (fun r => magnitude (B.plus r - B.minus r))

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem tally_mono (rs : List R) {f g : R → K} (h : ∀ r, f r ≤ g r) :
    tally rs f ≤ tally rs g := by
  induction rs with
  | nil => simp only [tally]; grind
  | cons r rs ih => simp only [tally]; have := h r; grind

theorem tally_pos (rs : List R) {f : R → K} (h : ∀ r, 0 ≤ f r) : 0 ≤ tally rs f := by
  induction rs with
  | nil => simp only [tally]; grind
  | cons r rs ih => simp only [tally]; have := h r; grind

theorem Direct.adv_nonneg (B : Direct R K) (A : Alphabet R) : 0 ≤ B.advantage A :=
  tally_pos _ (by intro r; grind [magnitude])

theorem Direct.optimal {B : Direct R K} {A : Alphabet R} (h : B.Normal A) :
    2*B.success A B.best = 1+B.advantage A ∧
    ∀ f, B.success A f ≤ B.success A B.best := by
  constructor
  · unfold success advantage
    rw [← h.total, ← tally_add, ← tally_scale]
    congr 1
    funext r
    grind [magnitude,best,mass]
  · intro f
    apply tally_mono
    intro r
    grind [best]

theorem Direct.zero_row {B : Direct R K} {A : Alphabet R} (h : B.Normal A) {r : R}
    (hz : B.mass r = 0) : B.plus r = 0 ∧ B.minus r = 0 := by
  have := h.plus r
  have := h.minus r
  unfold mass at hz
  grind

end Ring

variable [Field K] [LE K] [LT K]

def variation (A : Alphabet R) (f g : R → K) :=
  tally A.labels (fun r => magnitude (f r - g r)) / 2

def jointTV (A : Alphabet R) (B J : Direct R K) :=
  tally A.labels (fun r => magnitude (B.plus r - J.plus r) +
    magnitude (B.minus r - J.minus r)) / 2

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem jointTV_sym (A : Alphabet R) (B J : Direct R K) : jointTV A B J = jointTV A J B := by
  unfold jointTV
  congr 2
  funext r
  grind [magnitude]

theorem jointTV_triangle (A : Alphabet R) (B J T : Direct R K) :
    jointTV A B T ≤ jointTV A B J + jointTV A J T := by
  let l := fun (P Q : Direct R K) r => magnitude (P.plus r-Q.plus r) +
    magnitude (P.minus r-Q.minus r)
  have t : ∀ r, l B T r ≤ l B J r + l J T r := by
    intro r
    have tri (x y z : K) : magnitude (x-z) ≤ magnitude (x-y) + magnitude (y-z) := by
      grind [magnitude]
    have hp := tri (B.plus r) (J.plus r) (T.plus r)
    have hn := tri (B.minus r) (J.minus r) (T.minus r)
    unfold l
    grind
  have h := tally_mono A.labels t
  rw [tally_add _ (l B J) (l J T)] at h
  change tally A.labels (l B T)/2 ≤ tally A.labels (l B J)/2 + tally A.labels (l J T)/2
  grind

/-- The agreement event of any fixed decoder is Lipschitz in joint TV.
Normalization is what turns the sum of absolute errors into half that sum. -/
theorem Direct.transport {B J : Direct R K} {A : Alphabet R}
    (hb : B.Normal A) (hj : J.Normal A) (f : R → Bool) :
    B.success A f - J.success A f ≤ jointTV A B J := by
  let win := fun (P : Direct R K) r => if f r then P.plus r else P.minus r
  let l := fun r => magnitude (B.plus r - J.plus r) + magnitude (B.minus r - J.minus r)
  have ht : ∀ r, 2*(win B r-win J r) ≤ l r + (B.mass r - J.mass r) := by
    intro r
    unfold win l mass
    grind [magnitude]
  have h := tally_mono A.labels ht
  rw [tally_scale, tally_sub, tally_add, tally_sub, hb.total, hj.total] at h
  change tally A.labels (win B) - tally A.labels (win J) ≤ tally A.labels l / 2
  grind
end
end Records

#print axioms Records.Direct.optimal
#print axioms Records.Direct.zero_row
#print axioms Records.jointTV_triangle
#print axioms Records.Direct.transport
