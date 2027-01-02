import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! ONE BODY, GENERAL CONTENTS.  X: any measurable space (finite, countable, continuous). A run: a probability space Ω, a recorded first
answer `a`, and the contents `y` afterwards; how they came about (chance, links, memory, no stationarity) is left open.
`f y`: chance that a fresh reading m says yes on contents y; likewise g for k. -/
open MeasureTheory
variable {X : Type*} [MeasurableSpace X]
/-- a proper yes-chance -/
structure Ans (f : X → ℝ) : Prop where
  meas : Measurable f
  lo : ∀ x, 0 ≤ f x
  hi : ∀ x, f x ≤ 1
/-- chance that an answer with yes-chance t isn't b -/
def off (b : Bool) (t : ℝ) : ℝ := if b then 1 - t else t
/-- chance that two fresh answers on the same contents differ -/
def dis (s t : ℝ) : ℝ := s * (1 - t) + t * (1 - s)
theorem off_le (b : Bool) {s t : ℝ} (s0 : 0 ≤ s) (s1 : s ≤ 1) (t0 : 0 ≤ t) (t1 : t ≤ 1) : off b t ≤ off b s + dis s t := by
  have := mul_nonneg t0 (sub_nonneg.2 s1); have := mul_nonneg s0 (sub_nonneg.2 t1)
  cases b <;> simp only [off, dis, if_true, if_false, Bool.false_eq_true] <;> nlinarith
theorem dis_le (b : Bool) {s t : ℝ} (s0 : 0 ≤ s) (s1 : s ≤ 1) (t0 : 0 ≤ t) (t1 : t ≤ 1) : dis s t ≤ off b t + off b s := by
  have := mul_nonneg t0 s0; have := mul_nonneg (sub_nonneg.2 s1) (sub_nonneg.2 t1)
  cases b <;> simp only [off, dis, if_true, if_false, Bool.false_eq_true] <;> nlinarith
theorem dis_ans {f g : X → ℝ} (hf : Ans f) (hg : Ans g) : Ans fun x => dis (f x) (g x) where
  meas := by unfold dis; exact (hf.meas.mul (measurable_const.sub hg.meas)).add (hg.meas.mul (measurable_const.sub hf.meas))
  lo x := by
    have := mul_nonneg (hf.lo x) (sub_nonneg.2 (hg.hi x)); have := mul_nonneg (hg.lo x) (sub_nonneg.2 (hf.hi x)); unfold dis; linarith
  hi x := by
    have := mul_nonneg (hf.lo x) (hg.lo x); have := mul_nonneg (sub_nonneg.2 (hf.hi x)) (sub_nonneg.2 (hg.hi x)); unfold dis; nlinarith
theorem Ans.int {f : X → ℝ} (hf : Ans f) (μ : Measure X) [IsFiniteMeasure μ] : Integrable f μ :=
  Integrable.of_bound hf.meas.aestronglyMeasurable 1 (Filter.Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs, abs_of_nonneg (hf.lo x)]; exact hf.hi x)
section
variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
/-- D P a y f: chance that the next answer (yes-chance f) differs from the recorded one -/
noncomputable def D (P : Measure Ω) (a : Ω → Bool) (y : Ω → X) (f : X → ℝ) : ℝ := ∫ w, off (a w) (f (y w)) ∂P
theorem off_ans {a : Ω → Bool} {y : Ω → X} (ha : Measurable a) (hy : Measurable y) {f : X → ℝ} (hf : Ans f) : Ans fun w => off (a w) (f (y w)) where
  meas := by
    unfold off; exact Measurable.ite (ha (measurableSet_singleton true)) (measurable_const.sub (hf.meas.comp hy)) (hf.meas.comp hy)
  lo w := by unfold off; split_ifs <;> linarith [hf.lo (y w), hf.hi (y w)]
  hi w := by unfold off; split_ifs <;> linarith [hf.lo (y w), hf.hi (y w)]
theorem Ans.comp {f : X → ℝ} (hf : Ans f) {y : Ω → X} (hy : Measurable y) : Ans fun w => f (y w) := ⟨hf.meas.comp hy, fun _ => hf.lo _, fun _ => hf.hi _⟩
/-- **The one-body rule, general and with errors.** P: first q, then contents y. Q: first m, then contents z. Only three things are used:
the contents fix the chances f, g of fresh later answers m, k; the repeat error of the middle reading m; and how far the
spreads of contents after q and after m are apart (δ). Nothing repeats but m, nothing else is kept, the starts may differ. -/
theorem one_body (P : Measure Ω) [IsProbabilityMeasure P] (Q : Measure Ω') [IsProbabilityMeasure Q]
    {a : Ω → Bool} {y : Ω → X} {b : Ω' → Bool} {z : Ω' → X} (ha : Measurable a) (hy : Measurable y) (hb : Measurable b) (hz : Measurable z)
    {f g : X → ℝ} (hf : Ans f) (hg : Ans g) (δ : ℝ)
    (near : ∀ h : X → ℝ, Ans h → ∫ v, h (y v) ∂P ≤ ∫ v, h (z v) ∂Q + δ) :
    D P a y g ≤ D P a y f + D Q b z g + D Q b z f + δ := by
  have d := dis_ans hf hg
  have i1 : D P a y g ≤ D P a y f + ∫ w, dis (f (y w)) (g (y w)) ∂P := by
    unfold D; rw [← integral_add ((off_ans ha hy hf).int P) ((d.comp hy).int P)]
    exact integral_mono ((off_ans ha hy hg).int P) (((off_ans ha hy hf).int P).add ((d.comp hy).int P))
      fun w => off_le (a w) (hf.lo _) (hf.hi _) (hg.lo _) (hg.hi _)
  have i2 : ∫ w, dis (f (z w)) (g (z w)) ∂Q ≤ D Q b z g + D Q b z f := by
    unfold D; rw [← integral_add ((off_ans hb hz hg).int Q) ((off_ans hb hz hf).int Q)]
    exact integral_mono ((d.comp hz).int Q) (((off_ans hb hz hg).int Q).add ((off_ans hb hz hf).int Q))
      fun w => dis_le (b w) (hf.lo _) (hf.hi _) (hg.lo _) (hg.hi _)
  have := near _ d; linarith
/-- **One kept spread is enough for the triangle rule**, on any measurable space. -/
theorem one_body_kept (P : Measure Ω) [IsProbabilityMeasure P] (Q : Measure Ω') [IsProbabilityMeasure Q]
    {a : Ω → Bool} {y : Ω → X} {b : Ω' → Bool} {z : Ω' → X} (ha : Measurable a) (hy : Measurable y) (hb : Measurable b) (hz : Measurable z)
    {f g : X → ℝ} (hf : Ans f) (hg : Ans g) (kept : P.map y = Q.map z) (rep : D Q b z f = 0) :
    D P a y g ≤ D P a y f + D Q b z g := by
  have := one_body P Q ha hy hb hz hf hg 0 fun h hh => by
    rw [← integral_map hy.aemeasurable hh.meas.aestronglyMeasurable, ← integral_map hz.aemeasurable hh.meas.aestronglyMeasurable, kept, add_zero]
  linarith
/-- A whole start within factor r of a balance M that the act T keeps stays within factor r of it, in every part `p` of the world. -/
theorem order_stays (P M : Measure Ω) (r : ENNReal) (h : P ≤ r • M) {T : Ω → Ω} (hT : Measurable T) (inv : M.map T = M)
    {p : Ω → X} (hp : Measurable p) : (P.map T).map p ≤ r • M.map p := by
  have a := Measure.map_mono h hT; rw [Measure.map_smul, inv] at a
  have b := Measure.map_mono a hp; rwa [Measure.map_smul] at b
end
theorem sub3 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {F G H : Ω → ℝ} (f : Integrable F P) (g : Integrable G P) (h : Integrable H P) :
    ∫ w, (F w - G w - H w) ∂P = ∫ w, F w ∂P - ∫ w, G w ∂P - ∫ w, H w ∂P := by
  have a := integral_sub (f.sub g) h; have b := integral_sub f g; simp only [Pi.sub_apply] at a b; rw [a, b]
theorem bool_lin {s t u : ℝ} (s0 : 0 ≤ s) (s1 : s ≤ 1) (t0 : 0 ≤ t) (t1 : t ≤ 1) (u0 : 0 ≤ u) (u1 : u ≤ 1) (b : Bool) :
    off b u - off b t - off b s ≤ s * t * (1 - u) + (1 - s) * (1 - t) * u ∧
    1 - off b s - off b t - off b u ≤ s * t * u + (1 - s) * (1 - t) * (1 - u) := by
  have s1 := sub_nonneg.2 s1; have t1 := sub_nonneg.2 t1; have u1 := sub_nonneg.2 u1
  have v0 := mul_nonneg (mul_nonneg s0 t0) u0; have v1 := mul_nonneg (mul_nonneg s0 t0) u1
  have v2 := mul_nonneg (mul_nonneg s0 t1) u0; have v3 := mul_nonneg (mul_nonneg s0 t1) u1
  have v4 := mul_nonneg (mul_nonneg s1 t0) u0; have v5 := mul_nonneg (mul_nonneg s1 t0) u1
  have v6 := mul_nonneg (mul_nonneg s1 t1) u0; have v7 := mul_nonneg (mul_nonneg s1 t1) u1
  cases b <;> simp only [off, if_true, if_false, Bool.false_eq_true] <;> constructor <;> nlinarith
/-- a test "answers 1 and 2 agree and 3 is odd" and "all three agree" are proper yes-chances -/
theorem test_ans {f g h : X → ℝ} (hf : Ans f) (hg : Ans g) (hh : Ans h) :
    Ans fun x => f x * g x * (1 - h x) + (1 - f x) * (1 - g x) * h x where
  meas := ((hf.meas.mul hg.meas).mul (measurable_const.sub hh.meas)).add (((measurable_const.sub hf.meas).mul (measurable_const.sub hg.meas)).mul hh.meas)
  lo x := add_nonneg (mul_nonneg (mul_nonneg (hf.lo x) (hg.lo x)) (sub_nonneg.2 (hh.hi x))) (mul_nonneg (mul_nonneg (sub_nonneg.2 (hf.hi x)) (sub_nonneg.2 (hg.hi x))) (hh.lo x))
  hi x := by
    have s0 := hf.lo x; have t0 := hg.lo x; have u0 := hh.lo x
    have s1 := sub_nonneg.2 (hf.hi x); have t1 := sub_nonneg.2 (hg.hi x); have u1 := sub_nonneg.2 (hh.hi x)
    have v0 := mul_nonneg (mul_nonneg s0 t0) u0; have v2 := mul_nonneg (mul_nonneg s0 t1) u0; have v3 := mul_nonneg (mul_nonneg s0 t1) u1
    have v4 := mul_nonneg (mul_nonneg s1 t0) u0; have v5 := mul_nonneg (mul_nonneg s1 t0) u1; have v7 := mul_nonneg (mul_nonneg s1 t1) u1
    nlinarith
/-- **Least distance and least factor in one** (AX; the proof is A2's `least_order` with its first step left open).  Three readings leave spreads that exceed r times ONE spread μ
by at most δ on every test.  Then r + 3δ is at least 1 + twice the excess − the three repeat errors.  r = 1: distance from μ at least 2·excess/3. -/
theorem least_distance (μ : Measure X) [IsProbabilityMeasure μ] (r : NNReal) (δ : ℝ) {Ω : Fin 3 → Type*} [∀ i, MeasurableSpace (Ω i)] (P : ∀ i, Measure (Ω i))
    [∀ i, IsProbabilityMeasure (P i)] (a : ∀ i, Ω i → Bool) (y : ∀ i, Ω i → X) (ha : ∀ i, Measurable (a i)) (hy : ∀ i, Measurable (y i))
    (f : Fin 3 → X → ℝ) (hf : ∀ i, Ans (f i)) (near : ∀ i h, Ans h → ∫ w, h (y i w) ∂(P i) ≤ r * ∫ x, h x ∂μ + δ) :
    1 + (D (P 0) (a 0) (y 0) (f 2) + D (P 2) (a 2) (y 2) (f 0))
      - (D (P 0) (a 0) (y 0) (f 1) + D (P 1) (a 1) (y 1) (f 0)) - (D (P 1) (a 1) (y 1) (f 2) + D (P 2) (a 2) (y 2) (f 1))
      - (D (P 0) (a 0) (y 0) (f 0) + D (P 1) (a 1) (y 1) (f 1) + D (P 2) (a 2) (y 2) (f 2)) ≤ r + 3 * δ := by
  have I : ∀ i j, Integrable (fun w => off (a i w) (f j (y i w))) (P i) := fun i j => (off_ans (ha i) (hy i) (hf j)).int _
  have up := near
  let t0 : X → ℝ := fun x => f 0 x * f 1 x * (1 - f 2 x) + (1 - f 0 x) * (1 - f 1 x) * f 2 x
  let t2 : X → ℝ := fun x => f 2 x * f 1 x * (1 - f 0 x) + (1 - f 2 x) * (1 - f 1 x) * f 0 x
  let t1 : X → ℝ := fun x => f 0 x * f 1 x * f 2 x + (1 - f 0 x) * (1 - f 1 x) * (1 - f 2 x)
  have h0 : Ans t0 := test_ans (hf 0) (hf 1) (hf 2)
  have h2 : Ans t2 := test_ans (hf 2) (hf 1) (hf 0)
  have h1 : Ans t1 := by
    have n : Ans fun x => 1 - f 2 x := ⟨measurable_const.sub (hf 2).meas, fun x => sub_nonneg.2 ((hf 2).hi x), fun x => by linarith [(hf 2).lo x]⟩
    convert test_ans (hf 0) (hf 1) n using 2; simp [t1]
  have b (i) (w : Ω i) := fun c => bool_lin ((hf 0).lo (y i w)) ((hf 0).hi (y i w)) ((hf 1).lo (y i w)) ((hf 1).hi (y i w)) ((hf 2).lo (y i w)) ((hf 2).hi (y i w)) c
  have b' (i) (w : Ω i) := fun c => bool_lin ((hf 2).lo (y i w)) ((hf 2).hi (y i w)) ((hf 1).lo (y i w)) ((hf 1).hi (y i w)) ((hf 0).lo (y i w)) ((hf 0).hi (y i w)) c
  have l0 : D (P 0) (a 0) (y 0) (f 2) - D (P 0) (a 0) (y 0) (f 1) - D (P 0) (a 0) (y 0) (f 0) ≤ ∫ w, t0 (y 0 w) ∂(P 0) := by
    unfold D; rw [← sub3 (I 0 2) (I 0 1) (I 0 0)]
    exact integral_mono (((I 0 2).sub (I 0 1)).sub (I 0 0)) ((h0.comp (hy 0)).int _) fun w => (b 0 w (a 0 w)).1
  have l2 : D (P 2) (a 2) (y 2) (f 0) - D (P 2) (a 2) (y 2) (f 1) - D (P 2) (a 2) (y 2) (f 2) ≤ ∫ w, t2 (y 2 w) ∂(P 2) := by
    unfold D; rw [← sub3 (I 2 0) (I 2 1) (I 2 2)]
    exact integral_mono (((I 2 0).sub (I 2 1)).sub (I 2 2)) ((h2.comp (hy 2)).int _) fun w => (b' 2 w (a 2 w)).1
  have l1 : 1 - D (P 1) (a 1) (y 1) (f 0) - D (P 1) (a 1) (y 1) (f 1) - D (P 1) (a 1) (y 1) (f 2) ≤ ∫ w, t1 (y 1 w) ∂(P 1) := by
    have i := integrable_const (μ := P 1) (1 : ℝ)
    have o : ∫ _, (1 : ℝ) ∂(P 1) = 1 := by simp
    have s := sub3 (i.sub (I 1 0)) (I 1 1) (I 1 2)
    have s' := integral_sub i (I 1 0)
    simp only [Pi.sub_apply] at s s'; rw [s', o] at s
    unfold D; rw [← s]
    exact integral_mono (((i.sub (I 1 0)).sub (I 1 1)).sub (I 1 2)) ((h1.comp (hy 1)).int _) fun w => (b 1 w (a 1 w)).2
  have u0 := up 0 t0 h0; have u1 := up 1 t1 h1; have u2 := up 2 t2 h2
  have tot : ∫ x, t0 x ∂μ + ∫ x, t1 x ∂μ + ∫ x, t2 x ∂μ ≤ 1 := by
    have s := integral_add ((h0.int μ).add (h1.int μ)) (h2.int μ); have s' := integral_add (h0.int μ) (h1.int μ)
    simp only [Pi.add_apply] at s s'; rw [← s', ← s]
    have o : ∫ _, (1 : ℝ) ∂μ = 1 := by simp
    rw [← o]; refine integral_mono (((h0.int μ).add (h1.int μ)).add (h2.int μ)) (integrable_const _) fun x => ?_
    have v := mul_nonneg (mul_nonneg ((hf 0).lo x) (sub_nonneg.2 ((hf 1).hi x))) ((hf 2).lo x)
    have v' := mul_nonneg (mul_nonneg (sub_nonneg.2 ((hf 0).hi x)) ((hf 1).lo x)) (sub_nonneg.2 ((hf 2).hi x))
    simp only [t0, t1, t2]; nlinarith
  have := mul_le_mul_of_nonneg_left tot r.coe_nonneg
  linarith
/-- **The whole start is off every balance.**  One start P of everything; three acts T i, chosen from outside, each keeping M; `y`: the part that later answers depend on.
d: bound for the distance of P from M, tested on proper yes-chances.  Then 3d ≥ 2·excess − repeat errors. -/
theorem start_distance {Ω : Type*} [MeasurableSpace Ω] (P M : Measure Ω) [IsProbabilityMeasure P] [IsProbabilityMeasure M] (d : ℝ) (close : ∀ h : Ω → ℝ, Ans h → ∫ w, h w ∂P ≤ ∫ w, h w ∂M + d)
    (T : Fin 3 → Ω → Ω) (hT : ∀ i, Measurable (T i)) (inv : ∀ i, M.map (T i) = M) (a : Fin 3 → Ω → Bool) (ha : ∀ i, Measurable (a i)) (y : Ω → X) (hy : Measurable y)
    (f : Fin 3 → X → ℝ) (hf : ∀ i, Ans (f i)) :
    let C := fun i j => D P (a i) (fun w => y (T i w)) (f j)
    1 + (C 0 2 + C 2 0) - (C 0 1 + C 1 0) - (C 1 2 + C 2 1) - (C 0 0 + C 1 1 + C 2 2) ≤ 1 + 3 * d := by
  intro C
  have : IsProbabilityMeasure (M.map y) := Measure.isProbabilityMeasure_map hy.aemeasurable
  have := least_distance (M.map y) 1 d (fun _ => P) a (fun i w => y (T i w)) ha (fun i => hy.comp (hT i)) f hf fun i h hh => by
    have c := close (fun w => h (y (T i w))) (hh.comp (hy.comp (hT i)))
    have e : ∫ w, h (y (T i w)) ∂M = ∫ x, h x ∂(M.map y) := by
      rw [integral_map hy.aemeasurable hh.meas.aestronglyMeasurable]
      conv_rhs => rw [← inv i]
      exact (integral_map (f := fun w => h (y w)) (hT i).aemeasurable (hh.meas.comp hy).aestronglyMeasurable).symm
    rw [e] at c; simpa using c
  simpa [C] using this
#print axioms least_distance
#print axioms start_distance
