import Marker

/-!
# From single-arm calibration to prediction of a direct read

P and Q are the full direct-read laws at the two poles. B is the full
direct-read law on a coherent balanced launch with the same marker.
-/
namespace Records
open Std Lean.Grind Classical
noncomputable section
variable {K R : Type} [Field K]

def tagged (P Q : Direct R K) : Direct R K :=
  ⟨fun r => P.mass r / 2, fun r => Q.mass r / 2⟩

def pooled (P Q : Direct R K) : Direct R K :=
  ⟨fun r => (P.plus r + Q.plus r) / 2, fun r => (P.minus r + Q.minus r) / 2⟩

def error (A : Alphabet R) (P Q : Direct R K) :=
  (tally A.labels P.minus + tally A.labels Q.plus) / 2

variable [LE K] [LT K]

def separation (A : Alphabet R) (P Q : Direct R K) := variation A P.mass Q.mass
def allowance (A : Alphabet R) (P Q B : Direct R K) :=
  error A P Q + jointTV A B (pooled P Q)

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
  {P Q B : Direct R K} {A : Alphabet R}

theorem Direct.mass_pos (h : P.Normal A) (r : R) : 0 ≤ P.mass r := by
  have := h.plus r
  have := h.minus r
  unfold mass
  grind

theorem calibrations (hp : P.Normal A) (hq : Q.Normal A) :
    (tagged P Q).Normal A ∧ (pooled P Q).Normal A := by
  have h (J : Direct R K) (e : ∀ r, J.mass r = (1/2)*(P.mass r + Q.mass r)) :
      tally A.labels J.mass = 1 := by
    rw [funext e, tally_scale,tally_add,hp.total,hq.total]
    grind
  constructor
  · constructor
    · intro r
      have := P.mass_pos hp r
      simp only [tagged]
      grind
    · intro r
      have := Q.mass_pos hq r
      simp only [tagged]
      grind
    · apply h
      intro r
      simp only [tagged,Direct.mass]
      grind
  · constructor
    · intro r
      have := hp.plus r
      have := hq.plus r
      simp only [pooled]
      grind
    · intro r
      have := hp.minus r
      have := hq.minus r
      simp only [pooled]
      grind
    · apply h
      intro r
      simp only [pooled,Direct.mass]
      grind

theorem tagged_value (A : Alphabet R) (P Q : Direct R K) :
    (tagged P Q).advantage A = separation A P Q := by
  have e : (fun r => magnitude ((tagged P Q).plus r - (tagged P Q).minus r)) =
      fun r => (1/2)*magnitude (P.mass r - Q.mass r) := by
    funext r
    simp only [tagged]
    grind [magnitude]
  unfold Direct.advantage separation variation
  rw [e,tally_scale]
  grind

theorem exact_transfer (A : Alphabet R) (P Q B : Direct R K)
    (h : ∀ r, B.plus r = P.mass r/2) (k : ∀ r, B.minus r = Q.mass r/2) :
    B.advantage A = separation A P Q := by
  rw [← tagged_value]
  unfold Direct.advantage
  simp only [h,k,tagged]

theorem calibration_cost (hp : P.Normal A) (hq : Q.Normal A) :
    jointTV A (pooled P Q) (tagged P Q) ≤ error A P Q := by
  let J := pooled P Q
  let T := tagged P Q
  have h : ∀ r, magnitude (J.plus r-T.plus r) + magnitude (J.minus r-T.minus r)
      ≤ P.minus r+Q.plus r := by
    intro r
    have := hp.minus r
    have := hq.plus r
    simp only [J,T,pooled,tagged,Direct.mass]
    grind [magnitude]
  have step := tally_mono A.labels h
  rw [tally_add _ P.minus Q.plus] at step
  unfold jointTV error
  grind

theorem tagged_distance (hp : P.Normal A) (hq : Q.Normal A) (B : Direct R K) :
    jointTV A B (tagged P Q) ≤ allowance A P Q B := by
  have := calibration_cost hp hq
  have := jointTV_triangle A B (pooled P Q) (tagged P Q)
  unfold allowance
  grind

/-- The decoder is frozen from P and Q. It need not be optimal on B. -/
theorem frozen (hp : P.Normal A) (hq : Q.Normal A) (hb : B.Normal A) :
    2*(tagged P Q).success A (tagged P Q).best = 1+separation A P Q ∧
    1+separation A P Q - 2*allowance A P Q B ≤ 2*B.success A (tagged P Q).best ∧
    2*B.success A (tagged P Q).best ≤ 1+B.advantage A := by
  have ht := (calibrations hp hq).1
  have dec := (Direct.optimal ht).1
  rw [tagged_value] at dec
  have loss := Direct.transport ht hb (tagged P Q).best
  rw [jointTV_sym] at loss
  have := tagged_distance hp hq B
  have eq := (Direct.optimal hb).1
  have bound := (Direct.optimal hb).2 (tagged P Q).best
  grind

theorem transfer (hp : P.Normal A) (hq : Q.Normal A) (hb : B.Normal A) :
    magnitude (separation A P Q - B.advantage A) ≤ 2*allowance A P Q B := by
  obtain ⟨dec,lo,hi⟩ := frozen hp hq hb
  have ht := (calibrations hp hq).1
  have loss := Direct.transport hb ht B.best
  have := tagged_distance hp hq B
  have eq := (Direct.optimal hb).1
  have bound := (Direct.optimal ht).2 B.best
  grind [magnitude]

/-- X holds the valid cells. A fair fill splits the missing mass at
each marker equally. The raw failures must still be retained. -/
def fill (X : Direct R K) (failed : R → K) : Direct R K :=
  ⟨fun r => X.plus r + failed r / 2, fun r => X.minus r + failed r / 2⟩

theorem fill_normal {X : Direct R K} {f : R → K}
    (hp : ∀ r, 0 ≤ X.plus r) (hn : ∀ r, 0 ≤ X.minus r) (hf : ∀ r, 0 ≤ f r)
    (total : tally A.labels (fun r => X.mass r + f r) = 1) :
    (fill X f).Normal A ∧ ∀ r, (fill X f).mass r = X.mass r + f r := by
  have eq : ∀ r, (fill X f).mass r = X.mass r + f r := by
    intro r
    simp only [Direct.mass,fill]
    grind
  refine ⟨⟨?_,?_,?_⟩,eq⟩
  · intro r
    have := hp r
    have := hf r
    simp only [fill]
    grind
  · intro r
    have := hn r
    have := hf r
    simp only [fill]
    grind
  · rw [funext eq]
    exact total

theorem fill_cost (A : Alphabet R) (P Q : Direct R K) (f g : R → K) :
    error A (fill P f) (fill Q g) =
      error A P Q + (tally A.labels f + tally A.labels g)/4 := by
  have half (a : R → K) : tally A.labels (fun r => a r/2) = (1/2)*tally A.labels a := by
    rw [← tally_scale]
    congr 1
    funext r
    grind
  simp only [error,fill,tally_add,half]
  grind
end
end Records

#print axioms Records.calibrations
#print axioms Records.tagged_value
#print axioms Records.exact_transfer
#print axioms Records.calibration_cost
#print axioms Records.tagged_distance
#print axioms Records.frozen
#print axioms Records.transfer
#print axioms Records.fill_normal
#print axioms Records.fill_cost
