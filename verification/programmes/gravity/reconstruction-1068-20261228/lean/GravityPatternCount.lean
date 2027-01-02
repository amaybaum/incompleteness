import Mathlib

/-!
# Finite-range pattern counts on a planar boundary in `ℤ³`

Formal versions of the paper statements P1 (range floor) and P2 (response of a finite-range
count) of packet D.  Lattice spacing is 1.
-/

open MeasureTheory Filter Topology Set

noncomputable section

namespace GravityPatternCount

/-- Cells of the cubic lattice. -/
abbrev Cell := Fin 3 → ℤ

/-- Normals (not necessarily of unit length). -/
abbrev Normal := Fin 3 → ℝ

/-- `n · x`. -/
def height (n : Normal) (x : Cell) : ℝ := ∑ i, n i * (x i : ℝ)

/-- The body `{x | n · x ≤ s}`. -/
def halfSpace (n : Normal) (s : ℝ) : Set Cell := {x | height n x ≤ s}

open Classical in
/-- What the window `B`, placed at the cell `x`, sees of the body `Ω`. -/
def patternAt (B : Finset Cell) (Ω : Set Cell) (x : Cell) : Finset Cell :=
  B.filter fun v => x + v ∈ Ω

/-- Count per base area for the normal `n`: the integral over the offset `s` of the value of the
pattern seen by a window at the origin.  See `column_average` for why this is the count. -/
def density (B : Finset Cell) (f : Finset Cell → ℝ) (n : Normal) : ℝ :=
  ∫ s, f (patternAt B (halfSpace n s) 0)

/-- Euclidean length; `euc (1,e,0) = √(1+e²)` is the Euclidean area per base area. -/
def euc (n : Normal) : ℝ := √(∑ i, n i ^ 2)

/-! ### Step functions -/

def step (m s : ℝ) : ℝ := (if m ≤ s then 1 else 0) - (if 0 ≤ s then 1 else 0)

lemma step_eq_of_nonneg {m : ℝ} (h : 0 ≤ m) :
    step m = (Ico 0 m).indicator fun _ => (-1 : ℝ) := by
  funext s
  by_cases h1 : m ≤ s
  · have h2 : 0 ≤ s := h.trans h1
    simp [step, indicator, h1, h2]
  · by_cases h2 : 0 ≤ s
    · simp [step, indicator, h2, not_le.1 h1, h1]
    · simp [step, indicator, h1, h2]

lemma step_eq_of_neg {m : ℝ} (h : m < 0) :
    step m = (Ico m 0).indicator fun _ => (1 : ℝ) := by
  funext s
  by_cases h1 : 0 ≤ s
  · have h2 : m ≤ s := h.le.trans h1
    simp [step, indicator, h1, h2]
  · by_cases h2 : m ≤ s
    · simp [step, indicator, h2, not_le.1 h1, h1]
    · simp [step, indicator, h1, h2]

lemma integrable_step (m : ℝ) : Integrable (step m) := by
  rcases le_or_gt 0 m with h | h
  · rw [step_eq_of_nonneg h]
    exact (integrable_indicator_iff measurableSet_Ico).2 (integrableOn_const (by simp))
  · rw [step_eq_of_neg h]
    exact (integrable_indicator_iff measurableSet_Ico).2 (integrableOn_const (by simp))

lemma integral_step (m : ℝ) : ∫ s, step m s = -m := by
  rcases le_or_gt 0 m with h | h
  · rw [step_eq_of_nonneg h, integral_indicator measurableSet_Ico, setIntegral_const,
      Real.volume_real_Ico_of_le h]
    simp
  · rw [step_eq_of_neg h, integral_indicator measurableSet_Ico, setIntegral_const,
      Real.volume_real_Ico_of_le h.le]
    simp

/-! ### Inclusion–exclusion expansion of an arbitrary pattern function -/

lemma exists_moebius (B : Finset Cell) : ∀ f : Finset Cell → ℝ, ∃ c : Finset Cell → ℝ,
    ∀ P ⊆ B, f P = ∑ T ∈ B.powerset, if T ⊆ P then c T else 0 := by
  classical
  induction B using Finset.induction_on with
  | empty =>
    intro f
    refine ⟨fun _ => f ∅, fun P hP => ?_⟩
    simp [Finset.subset_empty.1 hP]
  | insert a B ha ih =>
    intro f
    obtain ⟨c, hc⟩ := ih f
    obtain ⟨d, hd⟩ := ih fun P => f (insert a P) - f P
    refine ⟨fun T => if a ∈ T then d (T.erase a) else c T, fun P hP => ?_⟩
    rw [Finset.sum_powerset_insert ha]
    have hP' : P.erase a ⊆ B := by
      intro x hx
      have := hP (Finset.mem_of_mem_erase hx)
      exact (Finset.mem_insert.1 this).resolve_left (Finset.ne_of_mem_erase hx)
    have e1 : ∀ T ∈ B.powerset,
        (if T ⊆ P then (if a ∈ T then d (T.erase a) else c T) else 0)
          = if T ⊆ P.erase a then c T else 0 := by
      intro T hT
      have haT : a ∉ T := fun h => ha (Finset.mem_powerset.1 hT h)
      have : T ⊆ P ↔ T ⊆ P.erase a := by
        rw [Finset.subset_erase]; exact ⟨fun h => ⟨h, haT⟩, fun h => h.1⟩
      simp [haT, this]
    rw [Finset.sum_congr rfl e1, ← hc _ hP']
    by_cases haP : a ∈ P
    · have e2 : ∀ T ∈ B.powerset,
          (if insert a T ⊆ P then
              (if a ∈ insert a T then d ((insert a T).erase a) else c (insert a T)) else 0)
            = if T ⊆ P.erase a then d T else 0 := by
        intro T hT
        have haT : a ∉ T := fun h => ha (Finset.mem_powerset.1 hT h)
        have : insert a T ⊆ P ↔ T ⊆ P.erase a := by
          rw [Finset.subset_erase, Finset.insert_subset_iff]
          exact ⟨fun h => ⟨h.2, haT⟩, fun h => ⟨haP, h.1⟩⟩
        simp [this, Finset.erase_insert haT]
      rw [Finset.sum_congr rfl e2, ← hd _ hP', Finset.insert_erase haP]
      ring
    · have e2 : ∀ T ∈ B.powerset,
          (if insert a T ⊆ P then
              (if a ∈ insert a T then d ((insert a T).erase a) else c (insert a T)) else 0)
            = 0 := by
        intro T _
        rw [if_neg]
        intro h; exact haP (h (Finset.mem_insert_self _ _))
      rw [Finset.sum_congr rfl e2, Finset.erase_eq_of_notMem haP]
      simp

/-- Largest height in `T` (0 for the empty set). -/
def top (T : Finset Cell) (n : Normal) : ℝ :=
  if h : T.Nonempty then T.sup' h (height n) else 0

lemma mem_patternAt {B : Finset Cell} {n : Normal} {s : ℝ} {x v : Cell} :
    v ∈ patternAt B (halfSpace n s) x ↔ v ∈ B ∧ height n (x + v) ≤ s := by
  classical
  unfold patternAt
  rw [Finset.mem_filter]
  rfl

lemma height_add (n : Normal) (x v : Cell) : height n (x + v) = height n x + height n v := by
  simp [height, mul_add, Finset.sum_add_distrib]

lemma height_zero (n : Normal) : height n 0 = 0 := by simp [height]

/-- Moving the window to the cell `x` is the same as lowering the offset by `n · x`. -/
lemma patternAt_shift (B : Finset Cell) (n : Normal) (s : ℝ) (x : Cell) :
    patternAt B (halfSpace n s) x = patternAt B (halfSpace n (s - height n x)) 0 := by
  ext v
  rw [mem_patternAt, mem_patternAt, height_add, height_add, height_zero, zero_add,
    le_sub_iff_add_le']

/-- The density is a combination, with coefficients independent of the normal, of the
functions "largest height in `T`", `T ⊆ B`. -/
lemma exists_expansion (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0) :
    ∃ c : Finset Cell → ℝ, ∀ n : Normal,
      (∀ s, f (patternAt B (halfSpace n s) 0) = ∑ T ∈ B.powerset, c T * step (top T n) s) ∧
      Integrable (fun s => f (patternAt B (halfSpace n s) 0)) ∧
      density B f n = ∑ T ∈ B.powerset, c T * -(top T n) := by
  classical
  obtain ⟨c, hc⟩ := exists_moebius B f
  have hc0 : c ∅ = 0 := by
    have := hc ∅ (Finset.empty_subset _)
    rw [h0] at this
    simpa [Finset.subset_empty] using this.symm
  have hcB : ∑ T ∈ B.powerset, c T = 0 := by
    rw [← h1, hc B (Finset.Subset.refl _)]
    exact Finset.sum_congr rfl fun T hT => (if_pos (Finset.mem_powerset.1 hT)).symm
  refine ⟨c, fun n => ?_⟩
  have key : ∀ s, f (patternAt B (halfSpace n s) 0)
      = ∑ T ∈ B.powerset, c T * step (top T n) s := by
    intro s
    have hsub : patternAt B (halfSpace n s) 0 ⊆ B := fun v hv => (mem_patternAt.1 hv).1
    rw [hc _ hsub]
    have : ∑ T ∈ B.powerset, c T * step (top T n) s
        = ∑ T ∈ B.powerset, (c T * (if top T n ≤ s then 1 else 0))
          - (∑ T ∈ B.powerset, c T) * (if (0:ℝ) ≤ s then 1 else 0) := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun T _ => by rw [step]; ring
    rw [this, hcB, zero_mul, sub_zero]
    refine Finset.sum_congr rfl fun T hT => ?_
    rcases T.eq_empty_or_nonempty with rfl | hne
    · simp [hc0]
    · have hiff : T ⊆ patternAt B (halfSpace n s) 0 ↔ top T n ≤ s := by
        rw [top, dif_pos hne, Finset.sup'_le_iff]
        constructor
        · intro h v hv
          simpa using (mem_patternAt.1 (h hv)).2
        · intro h v hv
          exact mem_patternAt.2 ⟨Finset.mem_powerset.1 hT hv, by simpa using h v hv⟩
      simp [hiff]
  have hint : ∀ T ∈ B.powerset, Integrable fun s => c T * step (top T n) s :=
    fun T _ => (integrable_step _).const_mul _
  refine ⟨key, ?_, ?_⟩
  · simp_rw [key]; exact integrable_finsetSum _ hint
  · simp_rw [density, key]
    rw [integral_finsetSum _ hint]
    exact Finset.sum_congr rfl fun T _ => by rw [integral_const_mul, integral_step]

/-! ### Affine on segments on which no order is reversed -/

lemma height_segment (n₀ n₁ : Normal) (μ : ℝ) (v : Cell) :
    height ((1 - μ) • n₀ + μ • n₁) v = (1 - μ) * height n₀ v + μ * height n₁ v := by
  simp only [height, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by simp; ring

lemma top_eq {T : Finset Cell} {n : Normal} {u : Cell} (hu : u ∈ T)
    (h : ∀ v ∈ T, height n v ≤ height n u) : top T n = height n u := by
  rw [top, dif_pos ⟨u, hu⟩]
  exact le_antisymm (Finset.sup'_le _ _ h) (Finset.le_sup' _ hu)

/-- If no two offsets of the window exchange their order between the normals `n₀` and `n₁`, the
density is affine on the segment from `n₀` to `n₁`. -/
lemma density_segment (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {n₀ n₁ : Normal}
    (H : ∀ u ∈ B, ∀ v ∈ B, height n₀ u < height n₀ v → height n₁ u ≤ height n₁ v)
    {μ : ℝ} (hμ : μ ∈ Icc (0:ℝ) 1) :
    density B f ((1 - μ) • n₀ + μ • n₁) = (1 - μ) * density B f n₀ + μ * density B f n₁ := by
  classical
  obtain ⟨c, hc⟩ := exists_expansion B f h0 h1
  rw [(hc _).2.2, (hc n₀).2.2, (hc n₁).2.2, Finset.mul_sum, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun T hT => ?_
  have hTB := Finset.mem_powerset.1 hT
  suffices h : top T ((1 - μ) • n₀ + μ • n₁) = (1 - μ) * top T n₀ + μ * top T n₁ by
    rw [h]; ring
  rcases T.eq_empty_or_nonempty with rfl | hne
  · simp [top]
  obtain ⟨w, hwT, hw⟩ := T.exists_max_image (height n₀) hne
  obtain ⟨u, huF, hu⟩ := (T.filter fun v => height n₀ v = height n₀ w).exists_max_image
    (height n₁) ⟨w, by simp [hwT]⟩
  obtain ⟨huT, huw⟩ := Finset.mem_filter.1 huF
  have t0 : ∀ v ∈ T, height n₀ v ≤ height n₀ u := fun v hv => huw ▸ hw v hv
  have t1 : ∀ v ∈ T, height n₁ v ≤ height n₁ u := by
    intro v hv
    rcases (t0 v hv).lt_or_eq with h | h
    · exact H v (hTB hv) u (hTB huT) h
    · exact hu v (Finset.mem_filter.2 ⟨hv, h.trans huw⟩)
  rw [top_eq huT t0, top_eq huT t1, top_eq huT, height_segment]
  intro v hv
  rw [height_segment, height_segment]
  have a := mul_le_mul_of_nonneg_left (t0 v hv) (sub_nonneg.2 hμ.2)
  have b := mul_le_mul_of_nonneg_left (t1 v hv) hμ.1
  linarith

/-- The density extends homogeneously of degree one, so its values at `(1,e,0)` (per base area)
and at the unit normal (per Euclidean area) carry the same information. -/
theorem density_smul (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {t : ℝ} (ht : 0 < t) (n : Normal) : density B f (t • n) = t * density B f n := by
  have h00 : density B f 0 = 0 := by
    obtain ⟨c, hc⟩ := exists_expansion B f h0 h1
    rw [(hc 0).2.2]
    refine Finset.sum_eq_zero fun T _ => ?_
    have : top T 0 = 0 := by
      rcases T.eq_empty_or_nonempty with rfl | ⟨u, hu⟩
      · simp [top]
      · rw [top_eq hu] <;> simp [height]
    simp [this]
  have small : ∀ (t : ℝ) (n : Normal), 0 < t → t ≤ 1 →
      density B f (t • n) = t * density B f n := by
    intro t n h h'
    have := density_segment B f h0 h1 (n₀ := 0) (n₁ := n)
      (fun u _ v _ h => by simp [height] at h) ⟨h.le, h'⟩
    simpa [h00] using this
  rcases le_total t 1 with h | h
  · exact small t n ht h
  · have := small t⁻¹ (t • n) (inv_pos.2 ht) (inv_le_one_of_one_le₀ h)
    rw [smul_smul, inv_mul_cancel₀ ht.ne', one_smul] at this
    rw [this, mul_inv_cancel_left₀ ht.ne']

/-! ### The density is the count -/

/-- **The density is the count per base area.**  Take a normal with first component 1 and a base
column `(y,z)` (one lattice column = base area 1).  For every offset `s` only finitely many cells
of the column contribute, and the mean over one period of the offset, `s ∈ [0,1]`, of the count
over the whole column equals `density B f n`.
Not stated: anything about a single fixed offset, or about finite bodies and their edges. -/
theorem column_average (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    (n : Normal) (hn : n 0 = 1) (y z : ℤ) :
    (∀ s, {k : ℤ | f (patternAt B (halfSpace n s) ![k, y, z]) ≠ 0}.Finite) ∧
    ∫ s in (0:ℝ)..1, ∑' k : ℤ, f (patternAt B (halfSpace n s) ![k, y, z]) = density B f n := by
  classical
  set G : ℝ → ℝ := fun s => f (patternAt B (halfSpace n s) 0) with hG
  obtain ⟨c, hc⟩ := exists_expansion B f h0 h1
  have hGi : Integrable G := (hc n).2.1
  set b : ℝ := n 1 * y + n 2 * z with hb
  have hx : ∀ (s : ℝ) (k : ℤ), f (patternAt B (halfSpace n s) ![k, y, z]) = G (s - b - k) := by
    intro s k
    have e1 : height n ![k, y, z] = k + b := by
      simp [height, Fin.sum_univ_three, hn, hb]; ring
    have e2 : s - (k + b) = s - b - k := by ring
    rw [patternAt_shift, e1, e2]
  simp_rw [hx]
  constructor
  · intro s
    obtain ⟨C, hC⟩ : ∃ C : ℝ, ∀ v ∈ B, |height n v| ≤ C := by
      obtain ⟨C, hC⟩ := (B.image fun v => |height n v|).exists_le
      exact ⟨C, fun v hv => hC _ (Finset.mem_image_of_mem _ hv)⟩
    refine (Set.finite_Icc ⌊s - b - C⌋ ⌈s - b + C⌉).subset fun k hk => ?_
    have h2 : ∀ t, G t ≠ 0 → -C ≤ t ∧ t ≤ C := by
      intro t ht
      constructor
      · by_contra h
        apply ht
        have : patternAt B (halfSpace n t) 0 = ∅ := by
          ext v
          simp only [mem_patternAt, zero_add, Finset.notMem_empty, iff_false, not_and, not_le]
          intro hv
          have := (abs_le.1 (hC v hv)).1
          linarith [not_le.1 h]
        simp [hG, this, h0]
      · by_contra h
        apply ht
        have : patternAt B (halfSpace n t) 0 = B := by
          ext v
          simp only [mem_patternAt, zero_add, and_iff_left_iff_imp]
          intro hv
          have := (abs_le.1 (hC v hv)).2
          linarith [not_le.1 h]
        simp [hG, this, h1]
    obtain ⟨h3, h4⟩ := h2 _ hk
    constructor
    · exact (Int.cast_le (R := ℝ)).1 ((Int.floor_le (s - b - C)).trans (by linarith))
    · exact (Int.cast_le (R := ℝ)).1 ((show (k:ℝ) ≤ s - b + C by linarith).trans (Int.le_ceil _))
  · have hsum : ∀ g : ℝ → ℝ, Integrable g →
        HasSum (fun k : ℤ => ∫ s in (0:ℝ)..1, g (s - b - k)) (∫ s, g s) := by
      intro g hg
      have := (hg.comp_sub_right b).hasSum_intervalIntegral_comp_add_int
      rw [integral_sub_right_eq_self (fun s => g s) b] at this
      rw [← (Equiv.neg ℤ).hasSum_iff] at this
      have e : (fun k : ℤ => ∫ s in (0:ℝ)..1, g (s - b - k))
          = (fun k : ℤ => ∫ s in (0:ℝ)..1, g (s + k - b)) ∘ (Equiv.neg ℤ) := by
        funext k
        refine intervalIntegral.integral_congr fun s _ => ?_
        change g (s - b - k) = g (s + ((-k : ℤ) : ℝ) - b)
        congr 1; push_cast; ring
      rw [e]; exact this
    have hF := hsum G hGi
    have hN := (hsum (fun s => ‖G s‖) hGi.norm).summable
    simp only [intervalIntegral.integral_of_le zero_le_one] at hF hN ⊢
    rw [← integral_tsum_of_summable_integral_norm _ hN]
    · exact hF.tsum_eq
    · intro k
      have := (hGi.comp_sub_right (b + k)).integrableOn (s := Ioc (0:ℝ) 1)
      simpa only [← sub_sub, IntegrableOn] using this

/-! ### P1 -/

/-- The normal `(1, e, 0)`. -/
def tilt (e : ℝ) : Normal := ![1, e, 0]

lemma euc_tilt (e : ℝ) : euc (tilt e) = √(1 + e ^ 2) := by
  simp [euc, tilt, Fin.sum_univ_three]

/-- **P1, linearity.**  `f` is an arbitrary real function of the pattern in the finite window `B`,
zero on the empty and on the full pattern; `W` bounds all coordinate differences of offsets in
`B`.  Then the count per base area of the plane with normal `(1,e,0)` is `a + b e` on the whole
closed interval `0 ≤ e ≤ 1/W`.  In particular the change under a small tilt from the axis plane is
exactly linear in `e`.
Not stated: that `b ≠ 0`, or anything beyond `e = 1/W`. -/
theorem density_affine (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ u ∈ B, ∀ v ∈ B, ∀ i, ((|u i - v i| : ℤ) : ℝ) ≤ W) :
    ∃ a b : ℝ, ∀ e ∈ Icc (0:ℝ) (1 / W), density B f (tilt e) = a + b * e := by
  refine ⟨density B f (tilt 0), W * (density B f (tilt (1 / W)) - density B f (tilt 0)),
    fun e he => ?_⟩
  have hmu : W * e ∈ Icc (0:ℝ) 1 := by
    refine ⟨mul_nonneg hW.le he.1, ?_⟩
    have := mul_le_mul_of_nonneg_left he.2 hW.le
    rwa [mul_one_div_cancel hW.ne'] at this
  have hs : tilt e = (1 - W * e) • tilt 0 + (W * e) • tilt (1 / W) := by
    funext i
    fin_cases i <;> simp [tilt]
    field_simp
  rw [hs, density_segment B f h0 h1 ?_ hmu]
  · ring
  intro u hu v hv h
  simp only [height, tilt, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, one_mul, zero_mul,
    add_zero] at h ⊢
  have h' : u 0 + 1 ≤ v 0 := by exact_mod_cast h
  have h'' : (u 0 : ℝ) + 1 ≤ v 0 := by exact_mod_cast h'
  have hd := hB u hu v hv 1
  push_cast at hd
  have hd' := (abs_le.1 hd).2
  have : 1 / W * ((u 1 : ℝ) - v 1) ≤ 1 := by
    rw [one_div, inv_mul_le_iff₀ hW]; simpa using hd'
  linarith [mul_sub (1 / W) (u 1 : ℝ) (v 1)]

/-- The floor of P1: `tan²(¼ arctan (1/W))`. -/
def floorW (W : ℝ) : ℝ := Real.tan (Real.arctan (1 / W) / 4) ^ 2

/-- Middle slope of the interval in angle: `tan (½ arctan (1/W))`. -/
def mid (W : ℝ) : ℝ := √(W ^ 2 + 1) - W

lemma mid_facts {W : ℝ} (hW : 0 < W) :
    0 < mid W ∧ mid W < 1 ∧ 2 * W * mid W = 1 - mid W ^ 2 ∧ mid W ≤ 1 / W := by
  have hs : √(W ^ 2 + 1) ^ 2 = W ^ 2 + 1 := Real.sq_sqrt (by positivity)
  have hp := Real.sqrt_nonneg (W ^ 2 + 1)
  have a : 0 < mid W := by
    rw [mid, sub_pos]; exact Real.lt_sqrt_of_sq_lt (by linarith)
  have b : mid W < 1 := by rw [mid]; nlinarith
  have c : 2 * W * mid W = 1 - mid W ^ 2 := by rw [mid]; nlinarith
  refine ⟨a, b, c, ?_⟩
  rw [le_div_iff₀ hW]; nlinarith [sq_nonneg (mid W)]

/-- `cos (½ arctan (1/W))` in algebraic form. -/
lemma cos_half {W : ℝ} (hW : 0 < W) :
    Real.cos (Real.arctan (1 / W) / 2) = 1 / √(1 + mid W ^ 2) := by
  obtain ⟨a, b, c, _⟩ := mid_facts hW
  have : Real.arctan (1 / W) = 2 * Real.arctan (mid W) := by
    rw [Real.two_mul_arctan (by linarith) b, ← c]
    congr 1; field_simp
  rw [this, mul_div_cancel_left₀ _ (two_ne_zero), Real.cos_arctan]

lemma floorW_eq {W : ℝ} (hW : 0 < W) :
    floorW W = (√(1 + mid W ^ 2) - 1) / (√(1 + mid W ^ 2) + 1) := by
  set x := Real.arctan (1 / W) / 4 with hx
  have hpos : 0 < √(1 + mid W ^ 2) := Real.sqrt_pos.2 (by positivity)
  have hc : Real.cos (2 * x) = 1 / √(1 + mid W ^ 2) := by
    rw [← cos_half hW, hx]; congr 1; ring
  have h1 : Real.cos x ^ 2 = (1 + Real.cos (2 * x)) / 2 := by rw [Real.cos_two_mul]; ring
  have h2 : Real.sin x ^ 2 = (1 - Real.cos (2 * x)) / 2 := by
    rw [Real.cos_two_mul, Real.sin_sq]; ring
  rw [floorW, Real.tan_eq_sin_div_cos, div_pow, h1, h2, hc]
  field_simp

/-- Explicit size of the floor: `tan²(¼ arctan (1/W)) ≥ 1/(16 W² + 10)`. -/
theorem floorW_lower {W : ℝ} (hW : 0 < W) : 1 / (16 * W ^ 2 + 10) ≤ floorW W := by
  obtain ⟨a, _, c, _⟩ := mid_facts hW
  rw [floorW_eq hW]
  set τ := mid W
  set σ := √(1 + τ ^ 2)
  have hs : σ ^ 2 = 1 + τ ^ 2 := Real.sq_sqrt (by positivity)
  have hs1 : 1 < σ := Real.lt_sqrt_of_sq_lt (by nlinarith)
  have hW2 : 4 * W ^ 2 * (σ ^ 2 - 1) = (2 - σ ^ 2) ^ 2 := by
    rw [hs]; linear_combination (2 * W * τ + 1 - τ ^ 2) * c
  rw [div_le_div_iff₀ (by positivity) (by linarith), one_mul]
  have e : (σ + 1) * ((σ - 1) * (16 * W ^ 2 + 10) - (σ + 1))
      = (σ - 1) ^ 2 * (4 * σ ^ 2 + 8 * σ + 5) := by linear_combination 4 * hW2
  have : 0 ≤ (σ - 1) * (16 * W ^ 2 + 10) - (σ + 1) := by
    refine nonneg_of_mul_nonneg_right (a := σ + 1) ?_ (by linarith)
    rw [e]; positivity
  linarith

/-- Three-point identity for an affine function against `√(1+e²)`. -/
lemma three_point {W a b m M : ℝ} (hW : 0 < W)
    (h : ∀ e ∈ Icc (0:ℝ) (1 / W),
      m * √(1 + e ^ 2) ≤ a + b * e ∧ a + b * e ≤ M * √(1 + e ^ 2)) :
    m * √(1 + mid W ^ 2) ≤ M := by
  obtain ⟨p, q, c, d⟩ := mid_facts hW
  set τ := mid W
  set σ := √(1 + τ ^ 2) with hσ
  have hs : σ ^ 2 = 1 + τ ^ 2 := Real.sq_sqrt (by positivity)
  have hs0 : 0 < σ := Real.sqrt_pos.2 (by positivity)
  have hq : 0 < 1 - τ ^ 2 := by nlinarith
  have hWi : 1 / W = 2 * τ / (1 - τ ^ 2) := by
    rw [div_eq_div_iff hW.ne' hq.ne']; linarith
  have h0 := (h 0 ⟨le_refl _, by positivity⟩).1
  have h1 := (h τ ⟨p.le, d⟩).2
  have h2 := (h (1 / W) ⟨by positivity, le_refl _⟩).1
  have hr : √(1 + (1 / W) ^ 2) = σ ^ 2 / (1 - τ ^ 2) := by
    rw [hWi, hs, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    field_simp; ring
  rw [hr, hWi] at h2
  have h2' : m * σ ^ 2 ≤ a * (1 - τ ^ 2) + b * (2 * τ) := by
    have := mul_le_mul_of_nonneg_right h2 hq.le
    have e1 : m * (σ ^ 2 / (1 - τ ^ 2)) * (1 - τ ^ 2) = m * σ ^ 2 := by field_simp
    have e2 : (a + b * (2 * τ / (1 - τ ^ 2))) * (1 - τ ^ 2)
        = a * (1 - τ ^ 2) + b * (2 * τ) := by field_simp
    rwa [e1, e2] at this
  have h0' : m ≤ a := by simpa using h0
  have h3 := mul_le_mul_of_nonneg_right h0' (sq_nonneg σ)
  rw [← hσ] at h1
  have : 2 * (m * σ) * σ ≤ 2 * M * σ := by
    have e3 : a * σ ^ 2 = a * (1 + τ ^ 2) := by rw [hs]
    nlinarith [e3]
  have := le_of_mul_le_mul_right this hs0
  linarith

/-- **P1, spread over unit normals.**  If the density per Euclidean area lies between `m` and `M`
for every unit normal, then `m ≤ cos(θ/2) · M` with `θ = arctan (1/W)`; and if `m > 0`, the
relative half-spread satisfies `(M-m)/(M+m) ≥ tan²(θ/4) ≥ 1/(16W²+10)`.  So a finite-range count
with positive density is never the same for all directions (for negative densities use `-f`).
Not stated: that the floor is attained by some count. -/
theorem range_floor (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ u ∈ B, ∀ v ∈ B, ∀ i, ((|u i - v i| : ℤ) : ℝ) ≤ W)
    {m M : ℝ} (hmM : ∀ n, euc n = 1 → m ≤ density B f n ∧ density B f n ≤ M) :
    m ≤ Real.cos (Real.arctan (1 / W) / 2) * M ∧
    (0 < m → floorW W ≤ (M - m) / (M + m) ∧ 1 / (16 * W ^ 2 + 10) ≤ (M - m) / (M + m)) := by
  obtain ⟨a, b, hab⟩ := density_affine B f h0 h1 hW hB
  have hσ : 0 < √(1 + mid W ^ 2) := Real.sqrt_pos.2 (by positivity)
  have key : m * √(1 + mid W ^ 2) ≤ M := by
    refine three_point hW (a := a) (b := b) fun e he => ?_
    have hr : 0 < √(1 + e ^ 2) := Real.sqrt_pos.2 (by positivity)
    have hu : euc ((√(1 + e ^ 2))⁻¹ • tilt e) = 1 := by
      have : ∑ i, ((√(1 + e ^ 2))⁻¹ • tilt e) i ^ 2 = 1 := by
        simp only [tilt, Fin.sum_univ_three, Pi.smul_apply, smul_eq_mul, mul_pow, inv_pow,
          Real.sq_sqrt (show (0:ℝ) ≤ 1 + e ^ 2 by positivity)]
        simp
        field_simp
      rw [euc, this, Real.sqrt_one]
    obtain ⟨x, y⟩ := hmM _ hu
    rw [density_smul B f h0 h1 (inv_pos.2 hr), hab e he, inv_mul_eq_div] at x y
    exact ⟨(le_div_iff₀ hr).1 x, (div_le_iff₀ hr).1 y⟩
  refine ⟨?_, fun hm => ?_⟩
  · rw [cos_half hW, one_div, inv_mul_eq_div, le_div_iff₀ hσ]; exact key
  · have hσ1 : 1 ≤ √(1 + mid W ^ 2) := Real.one_le_sqrt.2 (by nlinarith [sq_nonneg (mid W)])
    have hM : 0 < M := lt_of_lt_of_le (by positivity) key
    have : floorW W ≤ (M - m) / (M + m) := by
      rw [floorW_eq hW, div_le_div_iff₀ (by linarith) (by linarith)]
      nlinarith
    exact ⟨this, (floorW_lower hW).trans this⟩

/-- A function that is affine on `[0, 1/W]` deviates from `η₀ √(1+e²)` by at least the floor. -/
lemma affine_floor {D : ℝ → ℝ} {W a b : ℝ} (hW : 0 < W)
    (hab : ∀ e ∈ Icc (0:ℝ) (1 / W), D e = a + b * e) {η₀ δ : ℝ} (hη : η₀ ≠ 0)
    (h : ∀ e ∈ Icc (0:ℝ) (1 / W),
      |D e - η₀ * √(1 + e ^ 2)| ≤ δ * |η₀ * √(1 + e ^ 2)|) :
    floorW W ≤ δ ∧ 1 / (16 * W ^ 2 + 10) ≤ δ := by
  have hσ1 : 1 ≤ √(1 + mid W ^ 2) := Real.one_le_sqrt.2 (by nlinarith [sq_nonneg (mid W)])
  have key : |η₀| * (1 - δ) * √(1 + mid W ^ 2) ≤ |η₀| * (1 + δ) := by
    rcases lt_or_gt_of_ne hη with hn | hp
    · refine three_point hW (a := -a) (b := -b) fun e he => ?_
      have := h e he
      have hr : 0 ≤ √(1 + e ^ 2) := Real.sqrt_nonneg _
      rw [hab e he, abs_mul, abs_of_nonneg hr, abs_le] at this
      rw [abs_of_neg hn] at this ⊢
      constructor <;> nlinarith [this.1, this.2]
    · refine three_point hW (a := a) (b := b) fun e he => ?_
      have := h e he
      have hr : 0 ≤ √(1 + e ^ 2) := Real.sqrt_nonneg _
      rw [hab e he, abs_mul, abs_of_nonneg hr, abs_le] at this
      rw [abs_of_pos hp] at this ⊢
      constructor <;> nlinarith [this.1, this.2]
  rw [mul_assoc] at key
  have key' := le_of_mul_le_mul_left key (abs_pos.2 hη)
  have : floorW W ≤ δ := by
    rw [floorW_eq hW, div_le_iff₀ (by linarith)]; nlinarith
  exact ⟨this, (floorW_lower hW).trans this⟩

/-- **P1, quantitative floor against a chosen constant.**  Let `η₀ ≠ 0`.  If on the slopes
`0 ≤ e ≤ 1/W` the count per base area agrees with `η₀ √(1+e²)` (constant times Euclidean area)
up to a relative error `δ`, then `δ ≥ tan²(¼ arctan(1/W)) ≥ 1/(16W²+10)`.
Not stated: any bound for windows of unbounded range. -/
theorem deviation_floor (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ u ∈ B, ∀ v ∈ B, ∀ i, ((|u i - v i| : ℤ) : ℝ) ≤ W)
    {η₀ δ : ℝ} (hη : η₀ ≠ 0)
    (h : ∀ e ∈ Icc (0:ℝ) (1 / W),
      |density B f (tilt e) - η₀ * √(1 + e ^ 2)| ≤ δ * |η₀ * √(1 + e ^ 2)|) :
    floorW W ≤ δ ∧ 1 / (16 * W ^ 2 + 10) ≤ δ := by
  obtain ⟨a, b, hab⟩ := density_affine B f h0 h1 hW hB
  exact affine_floor hW hab hη h

/-- **P1 for sums of counts.**  The same floor for a finite sum of counts, each with its own
window `B i`, where `W` only bounds the coordinate differences inside each single window.  For
weighted links (`B i = {0, v i}`) this allows `W = max |v i|_∞`, as the paper says. -/
theorem deviation_floor_sum {I : Type*} (J : Finset I) (B : I → Finset Cell)
    (f : I → Finset Cell → ℝ) (h0 : ∀ i, f i ∅ = 0) (h1 : ∀ i, f i (B i) = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ i, ∀ u ∈ B i, ∀ v ∈ B i, ∀ k, ((|u k - v k| : ℤ) : ℝ) ≤ W)
    {η₀ δ : ℝ} (hη : η₀ ≠ 0)
    (h : ∀ e ∈ Icc (0:ℝ) (1 / W),
      |∑ i ∈ J, density (B i) (f i) (tilt e) - η₀ * √(1 + e ^ 2)| ≤ δ * |η₀ * √(1 + e ^ 2)|) :
    floorW W ≤ δ ∧ 1 / (16 * W ^ 2 + 10) ≤ δ := by
  choose a b hab using fun i => density_affine (B i) (f i) (h0 i) (h1 i) hW (hB i)
  refine affine_floor hW (a := ∑ i ∈ J, a i) (b := ∑ i ∈ J, b i) (fun e he => ?_) hη h
  rw [Finset.sum_mul, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => hab i e he

/-- **P1, no isotropic count.**  A finite-range count is not `η₀ · √(1+e²)` on `0 ≤ e ≤ 1/W`,
for any `η₀ ≠ 0`. -/
theorem not_isotropic (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ u ∈ B, ∀ v ∈ B, ∀ i, ((|u i - v i| : ℤ) : ℝ) ≤ W)
    {η₀ : ℝ} (hη : η₀ ≠ 0) :
    ¬ ∀ e ∈ Icc (0:ℝ) (1 / W), density B f (tilt e) = η₀ * √(1 + e ^ 2) := by
  intro h
  have := (deviation_floor B f h0 h1 hW hB (δ := 0) hη fun e he => by simp [h e he]).2
  have h2 : 0 < 1 / (16 * W ^ 2 + 10) := by positivity
  linarith

/-! ### P2 -/

/-- **P2, cone form.**  At any normal `n₀` there is a radius `r > 0` such that for every tilt `q`
of size at most `r` the change of the density along the tilt is exactly linear:
`η(n₀ + μ q) - η(n₀) = μ (η(n₀ + q) - η(n₀))` for `0 ≤ μ ≤ 1`.  No bound on the window enters,
only that it is finite.  Not stated: that the change is linear in the direction of `q`. -/
theorem local_cone (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    (n₀ : Normal) : ∃ r > 0, ∀ q : Normal, ‖q‖ ≤ r → ∀ μ ∈ Icc (0:ℝ) 1,
      density B f (n₀ + μ • q) - density B f n₀
        = μ * (density B f (n₀ + q) - density B f n₀) := by
  have hcont : ∀ v : Cell, Continuous fun q : Normal => height (n₀ + q) v := by
    intro v; unfold height; fun_prop
  have hev : ∀ᶠ q : Normal in 𝓝 0, ∀ u ∈ B, ∀ v ∈ B,
      height n₀ u < height n₀ v → height (n₀ + q) u ≤ height (n₀ + q) v := by
    rw [eventually_all_finset]; intro u _
    rw [eventually_all_finset]; intro v _
    by_cases h : height n₀ u < height n₀ v
    · have : ∀ᶠ q : Normal in 𝓝 0, height (n₀ + q) u < height (n₀ + q) v :=
        ((hcont u).tendsto 0).eventually_lt ((hcont v).tendsto 0) (by simpa using h)
      filter_upwards [this] with q hq _ using hq.le
    · exact Eventually.of_forall fun q h' => absurd h' h
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff_ball.1 hev
  refine ⟨r / 2, by positivity, fun q hq μ hμ => ?_⟩
  have H := hball q (by rw [mem_ball_zero_iff]; linarith)
  have := density_segment B f h0 h1 H hμ
  have e : (1 - μ) • n₀ + μ • (n₀ + q) = n₀ + μ • q := by
    funext i; simp; ring
  rw [e] at this
  rw [this]; ring

/-- **P2, size of the cone at an axis normal.**  At the normal `(1,0,0)` the response is exactly
linear along the ray of every tilt `(0, q₁, q₂)` with `|q₁| + |q₂| ≤ 1/W`.
Not stated: that the response is a linear function of `(q₁, q₂)`. -/
theorem axis_cone (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0)
    {W : ℝ} (hW : 0 < W) (hB : ∀ u ∈ B, ∀ v ∈ B, ∀ i, ((|u i - v i| : ℤ) : ℝ) ≤ W)
    {q₁ q₂ : ℝ} (hq : |q₁| + |q₂| ≤ 1 / W) {μ : ℝ} (hμ : μ ∈ Icc (0:ℝ) 1) :
    density B f ![1, μ * q₁, μ * q₂] - density B f ![1, 0, 0]
      = μ * (density B f ![1, q₁, q₂] - density B f ![1, 0, 0]) := by
  have hs : (![1, μ * q₁, μ * q₂] : Normal) = (1 - μ) • ![1, 0, 0] + μ • ![1, q₁, q₂] := by
    funext i; fin_cases i <;> simp
  rw [hs, density_segment B f h0 h1 ?_ hμ]
  · ring
  intro u hu v hv h
  simp only [height, Fin.sum_univ_three, Matrix.cons_val, one_mul, zero_mul, add_zero] at h ⊢
  have h' : u 0 + 1 ≤ v 0 := by exact_mod_cast h
  have h'' : (u 0 : ℝ) + 1 ≤ v 0 := by exact_mod_cast h'
  have d1 := hB u hu v hv 1
  have d2 := hB u hu v hv 2
  push_cast at d1 d2
  have e1 : q₁ * ((u 1 : ℝ) - v 1) ≤ |q₁| * W := (le_abs_self _).trans (by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left d1 (abs_nonneg _))
  have e2 : q₂ * ((u 2 : ℝ) - v 2) ≤ |q₂| * W := (le_abs_self _).trans (by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left d2 (abs_nonneg _))
  have e3 : (|q₁| + |q₂|) * W ≤ 1 := by rwa [le_div_iff₀ hW] at hq
  linarith

/-- Change of the count when the flat patch with normal `n₀` is replaced by the surface whose
normal per base area is `n₀ + l • p x` at the base point `x`. -/
def countChange {X : Type*} [MeasurableSpace X] (ν : Measure X) (B : Finset Cell)
    (f : Finset Cell → ℝ) (n₀ : Normal) (p : X → Normal) (l : ℝ) : ℝ :=
  ∫ x, (density B f (n₀ + l • p x) - density B f n₀) ∂ν

/-- Change of the Euclidean area for the same replacement. -/
def areaChange {X : Type*} [MeasurableSpace X] (ν : Measure X) (n₀ : Normal)
    (p : X → Normal) (l : ℝ) : ℝ :=
  ∫ x, (euc (n₀ + l • p x) - euc n₀) ∂ν

/-- The density depends continuously on the normal. -/
lemma continuous_density (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0) :
    Continuous (density B f) := by
  obtain ⟨c, hc⟩ := exists_expansion B f h0 h1
  rw [show density B f = fun n => ∑ T ∈ B.powerset, c T * -(top T n) from
    funext fun n => (hc n).2.2]
  refine continuous_finsetSum _ fun T _ => (Continuous.neg ?_).const_mul _
  rcases T.eq_empty_or_nonempty with rfl | hne
  · rw [show top ∅ = fun _ => (0:ℝ) from funext fun n => by simp [top]]
    exact continuous_const
  · rw [show top T = fun n => T.sup' hne (height n) from funext fun n => dif_pos hne]
    refine Continuous.finset_sup'_apply hne fun v _ => ?_
    unfold height; fun_prop

/-- **P2, response of the count.**  For a bump with bounded measurable slope field `p` (in the paper
`p = -∇h`) on a base patch of finite measure, the integral that defines the leading change of the
count exists for every `l`, and it is `l * g` exactly for all small `l ≥ 0`.
The leading change is modelled as the integral over the base patch of the plane density at the
local normal.  Not stated: the limit "size of the bump to infinity" that leads to this integral. -/
theorem bump_response {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0) (n₀ : Normal)
    (p : X → Normal) (hpm : Measurable p) {C : ℝ} (hC : ∀ x, ‖p x‖ ≤ C) :
    (∀ l : ℝ, Integrable (fun x => density B f (n₀ + l • p x) - density B f n₀) ν) ∧
    ∃ g : ℝ, ∃ l₀ > 0, ∀ l ∈ Icc (0:ℝ) l₀, countChange ν B f n₀ p l = l * g := by
  constructor
  · intro l
    have hd := continuous_density B f h0 h1
    obtain ⟨K, hK⟩ := (isCompact_closedBall n₀ (|l| * C)).exists_bound_of_continuousOn
      hd.continuousOn
    refine (Integrable.of_bound (C := K) ?_ (Eventually.of_forall fun x => hK _ ?_)).sub
      (integrable_const _)
    · exact (hd.measurable.comp ((hpm.const_smul l).const_add n₀)).aestronglyMeasurable
    · rw [mem_closedBall_iff_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_left (hC x) (abs_nonneg _)
  obtain ⟨r, hr, H⟩ := local_cone B f h0 h1 n₀
  have hK : 0 < |C| + 1 := by positivity
  set l₀ := r / (|C| + 1) with hl
  have hl0 : 0 < l₀ := by positivity
  refine ⟨l₀⁻¹ * ∫ x, (density B f (n₀ + l₀ • p x) - density B f n₀) ∂ν, l₀, hl0,
    fun l h => ?_⟩
  rw [← mul_assoc, ← integral_const_mul, countChange]
  congr 1; funext x
  have hq : ‖l₀ • p x‖ ≤ r := by
    rw [norm_smul, Real.norm_of_nonneg hl0.le]
    calc l₀ * ‖p x‖ ≤ l₀ * (|C| + 1) := by
          gcongr; exact (hC x).trans ((le_abs_self C).trans (by linarith))
      _ = r := by rw [hl]; field_simp
  have := H _ hq (l * l₀⁻¹)
    ⟨mul_nonneg h.1 (inv_nonneg.2 hl0.le), by
      rw [← div_eq_mul_inv, div_le_one hl0]; exact h.2⟩
  rwa [smul_smul, mul_assoc, inv_mul_cancel₀ hl0.ne', mul_one] at this

lemma euc_tilted {n₀ p : Normal} (hn : euc n₀ = 1) (hp : ∑ i, n₀ i * p i = 0) (l : ℝ) :
    euc (n₀ + l • p) = √(1 + l ^ 2 * ∑ i, p i ^ 2) := by
  have h1 : ∑ i, n₀ i ^ 2 = 1 := by rwa [euc, Real.sqrt_eq_one] at hn
  have : ∑ i, (n₀ + l • p) i ^ 2
      = ∑ i, n₀ i ^ 2 + 2 * l * ∑ i, n₀ i * p i + l ^ 2 * ∑ i, p i ^ 2 := by
    simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [euc, this, h1, hp]; congr 1; ring

/-- **P2, count against area.**  Bounded measurable slope field `p`, perpendicular to the unit
normal `n₀`, on a base patch of finite measure.  As the amplitude `l` goes to `0` from above,
either the leading change of the count is exactly 0 for all small `l`, or its ratio to the change
of Euclidean area goes to infinity in absolute value.
Not stated: which case occurs, or anything at fixed amplitude. -/
theorem response_dichotomy {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0) (n₀ : Normal)
    (hn : euc n₀ = 1) (p : X → Normal) (hpm : Measurable p) {C : ℝ} (hC : ∀ x, ‖p x‖ ≤ C)
    (hp : ∀ x, ∑ i, n₀ i * p x i = 0) :
    (∀ᶠ l in 𝓝[>] (0:ℝ), countChange ν B f n₀ p l = 0) ∨
    Tendsto (fun l => |countChange ν B f n₀ p l / areaChange ν n₀ p l|) (𝓝[>] 0) atTop := by
  obtain ⟨_, g, l₀, hl0, hg⟩ := bump_response ν B f h0 h1 n₀ p hpm hC
  have hsmall : ∀ᶠ l in 𝓝[>] (0:ℝ), l ∈ Ioc (0:ℝ) l₀ := Ioc_mem_nhdsGT hl0
  by_cases hg0 : g = 0
  · left
    filter_upwards [hsmall] with l hl
    rw [hg l ⟨hl.1.le, hl.2⟩, hg0, mul_zero]
  right
  set S : X → ℝ := fun x => ∑ i, p x i ^ 2 with hS
  have hS0 : ∀ x, 0 ≤ S x := fun x => Finset.sum_nonneg fun i _ => sq_nonneg _
  have hSC : ∀ x, S x ≤ 3 * C ^ 2 := by
    intro x
    have : ∀ i, p x i ^ 2 ≤ C ^ 2 := fun i => by
      have := (norm_le_pi_norm (p x) i).trans (hC x)
      rw [Real.norm_eq_abs] at this
      exact sq_le_sq' (by linarith [neg_abs_le (p x i)]) ((le_abs_self _).trans this)
    calc S x ≤ ∑ _i : Fin 3, C ^ 2 := Finset.sum_le_sum fun i _ => this i
      _ = 3 * C ^ 2 := by simp
  have hSm : Measurable S := by
    refine Finset.measurable_sum _ fun i _ => ?_
    exact ((measurable_pi_apply i).comp hpm).pow_const 2
  have hA : ∀ l, areaChange ν n₀ p l = ∫ x, (√(1 + l ^ 2 * S x) - 1) ∂ν := by
    intro l
    rw [areaChange]; congr 1; funext x
    rw [euc_tilted hn (hp x), hn]
  have lo : ∀ l x, 0 ≤ √(1 + l ^ 2 * S x) - 1 := fun l x =>
    sub_nonneg.2 (Real.one_le_sqrt.2 (by nlinarith [mul_nonneg (sq_nonneg l) (hS0 x)]))
  have hi : ∀ l x, √(1 + l ^ 2 * S x) - 1 ≤ l ^ 2 * (3 * C ^ 2) := by
    intro l x
    have h2 : 0 ≤ l ^ 2 * S x := mul_nonneg (sq_nonneg l) (hS0 x)
    have h3 : √(1 + l ^ 2 * S x) ≤ 1 + l ^ 2 * S x :=
      Real.sqrt_le_iff.2 ⟨by linarith, by nlinarith⟩
    have := mul_le_mul_of_nonneg_left (hSC x) (sq_nonneg l)
    linarith
  have hint : ∀ l, Integrable (fun x => √(1 + l ^ 2 * S x) - 1) ν := by
    intro l
    refine Integrable.of_bound (C := l ^ 2 * (3 * C ^ 2)) ?_ ?_
    · exact (((hSm.const_mul _).const_add _).sqrt.sub_const _).aestronglyMeasurable
    · exact Eventually.of_forall fun x => by
        rw [Real.norm_of_nonneg (lo l x)]; exact hi l x
  set K := 3 * C ^ 2 * ν.real univ + 1 with hK
  have hKpos : 0 < K := by positivity
  have hAle : ∀ l, areaChange ν n₀ p l ≤ l ^ 2 * K := by
    intro l
    rw [hA]
    calc ∫ x, (√(1 + l ^ 2 * S x) - 1) ∂ν ≤ ∫ _x, l ^ 2 * (3 * C ^ 2) ∂ν :=
          integral_mono (hint l) (integrable_const _) (hi l)
      _ = l ^ 2 * (3 * C ^ 2 * ν.real univ) := by
          rw [integral_const, smul_eq_mul]; ring
      _ ≤ l ^ 2 * K := by gcongr; linarith
  have hApos : ∀ l ∈ Ioc (0:ℝ) l₀, 0 < areaChange ν n₀ p l := by
    intro l hl
    have hnn : 0 ≤ areaChange ν n₀ p l := by rw [hA]; exact integral_nonneg (lo l)
    refine lt_of_le_of_ne hnn fun h => ?_
    rw [hA] at h
    have hz := (integral_eq_zero_iff_of_nonneg (lo l) (hint l)).1 h.symm
    have hc : countChange ν B f n₀ p l = 0 := by
      rw [countChange]
      refine integral_eq_zero_of_ae ?_
      filter_upwards [hz] with x hx
      have hx1 : √(1 + l ^ 2 * S x) = 1 := by simpa [sub_eq_zero] using hx
      rw [Real.sqrt_eq_one] at hx1
      have hx2 : S x = 0 := by
        have : l ^ 2 * S x = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_left (pow_ne_zero 2 hl.1.ne')
      have hx3 : p x = 0 := by
        funext i
        have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (p x i)).1 hx2 i
          (Finset.mem_univ _)
        simpa using this
      simp [hx3]
    rw [hg l ⟨hl.1.le, hl.2⟩] at hc
    exact (mul_ne_zero hl.1.ne' hg0) hc
  have hlim : Tendsto (fun l : ℝ => |g| / K * l⁻¹) (𝓝[>] 0) atTop :=
    tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)
  refine tendsto_atTop_mono' _ ?_ hlim
  filter_upwards [hsmall] with l hl
  have ha := hApos l hl
  rw [hg l ⟨hl.1.le, hl.2⟩, abs_div, abs_mul, abs_of_pos hl.1, abs_of_pos ha,
    le_div_iff₀ ha]
  calc |g| / K * l⁻¹ * areaChange ν n₀ p l ≤ |g| / K * l⁻¹ * (l ^ 2 * K) := by
        have := hl.1
        exact mul_le_mul_of_nonneg_left (hAle l) (by positivity)
    _ = l * |g| := by have := hl.1.ne'; field_simp

/-- **P2, consequence.**  Under the hypotheses of `response_dichotomy` the ratio of the leading
change of the count to the change of area has no finite non-zero limit as the amplitude goes
to 0. -/
theorem no_area_response {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (B : Finset Cell) (f : Finset Cell → ℝ) (h0 : f ∅ = 0) (h1 : f B = 0) (n₀ : Normal)
    (hn : euc n₀ = 1) (p : X → Normal) (hpm : Measurable p) {C : ℝ} (hC : ∀ x, ‖p x‖ ≤ C)
    (hp : ∀ x, ∑ i, n₀ i * p x i = 0) {η₀ : ℝ} (hη : η₀ ≠ 0) :
    ¬ Tendsto (fun l => countChange ν B f n₀ p l / areaChange ν n₀ p l) (𝓝[>] 0) (𝓝 η₀) := by
  intro ht
  rcases response_dichotomy ν B f h0 h1 n₀ hn p hpm hC hp with h | h
  · refine hη (tendsto_nhds_unique ht ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [h] with l hl
    rw [hl, zero_div]
  · exact not_tendsto_nhds_of_tendsto_atTop h _ ht.abs

/-! ### Non-vacuity: axis links -/

/-- Unit offset in direction `j`. -/
def unitCell (j : Fin 3) : Cell := Pi.single j 1

/-- Window for axis links: the cell and its three forward neighbours. -/
def linkWindow : Finset Cell := insert 0 (Finset.univ.image unitCell)

open Classical in
/-- Number of the three forward links of the cell that have exactly one end in the body. -/
def linkCount (P : Finset Cell) : ℝ :=
  ∑ j : Fin 3, if ((0 : Cell) ∈ P ↔ unitCell j ∈ P) then 0 else 1

lemma linkCount_empty : linkCount ∅ = 0 := by simp [linkCount]

lemma linkCount_full : linkCount linkWindow = 0 := by simp [linkCount, linkWindow]

lemma linkWindow_width : ∀ u ∈ linkWindow, ∀ v ∈ linkWindow, ∀ i,
    ((|u i - v i| : ℤ) : ℝ) ≤ 1 := by
  have h : ∀ u ∈ linkWindow, ∀ i, 0 ≤ u i ∧ u i ≤ 1 := by
    intro u hu i
    simp only [linkWindow, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and] at hu
    rcases hu with rfl | ⟨j, rfl⟩
    · simp
    · by_cases hij : i = j
      · subst hij; simp [unitCell]
      · simp [unitCell, Pi.single_eq_of_ne hij]
  intro u hu v hv i
  have a := h u hu i
  have b := h v hv i
  have : |u i - v i| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  exact_mod_cast this

lemma integral_abs_step (m : ℝ) : ∫ s, |step m s| = |m| := by
  rcases le_or_gt 0 m with h | h
  · have : (fun s => |step m s|) = fun s => -step m s := by
      funext s; rw [step_eq_of_nonneg h]; by_cases hs : s ∈ Ico 0 m <;> simp [hs, -mem_Ico]
    rw [this, integral_neg, integral_step, abs_of_nonneg h, neg_neg]
  · have : (fun s => |step m s|) = step m := by
      funext s; rw [step_eq_of_neg h]; by_cases hs : s ∈ Ico m 0 <;> simp [hs, -mem_Ico]
    rw [this, integral_step, abs_of_neg h]

/-- **Non-vacuity.**  The count of axis links cut by the plane has density
`|n₁| + |n₂| + |n₃|`, for every normal. -/
theorem link_density (n : Normal) : density linkWindow linkCount n = ∑ j, |n j| := by
  have hh : ∀ j, height n (unitCell j) = n j := by
    intro j
    simp [height, unitCell, Pi.single_apply, Finset.sum_ite_eq']
  have key : ∀ s, linkCount (patternAt linkWindow (halfSpace n s) 0)
      = ∑ j, |step (n j) s| := by
    intro s
    refine Finset.sum_congr rfl fun j _ => ?_
    have a : (0 : Cell) ∈ patternAt linkWindow (halfSpace n s) 0 ↔ 0 ≤ s := by
      rw [mem_patternAt, zero_add, height_zero]; simp [linkWindow]
    have b : unitCell j ∈ patternAt linkWindow (halfSpace n s) 0 ↔ n j ≤ s := by
      rw [mem_patternAt, zero_add, hh]; simp [linkWindow]
    rw [step]
    by_cases h1 : 0 ≤ s <;> by_cases h2 : n j ≤ s <;> simp [a, b, h1, h2]
  simp_rw [density, key]
  rw [integral_finsetSum _ fun j _ => (integrable_step _).abs]
  exact Finset.sum_congr rfl fun j _ => integral_abs_step _

/-- The link count per base area at `(1,e,0)` is `1 + e`: the linear change under tilt is really
there. -/
example (e : ℝ) (he : 0 ≤ e) : density linkWindow linkCount (tilt e) = 1 + e := by
  rw [link_density]; simp [tilt, Fin.sum_univ_three, abs_of_nonneg he]

/-- The floor applied to the link count: at least `1/26`. -/
example {η₀ δ : ℝ} (hη : η₀ ≠ 0) (h : ∀ e ∈ Icc (0:ℝ) (1 / 1),
    |density linkWindow linkCount (tilt e) - η₀ * √(1 + e ^ 2)| ≤ δ * |η₀ * √(1 + e ^ 2)|) :
    1 / 26 ≤ δ := by
  have := (deviation_floor linkWindow linkCount linkCount_empty linkCount_full one_pos
    linkWindow_width hη h).2
  norm_num at this ⊢; exact this

end GravityPatternCount

#print axioms GravityPatternCount.column_average
#print axioms GravityPatternCount.density_smul
#print axioms GravityPatternCount.density_affine
#print axioms GravityPatternCount.floorW_lower
#print axioms GravityPatternCount.range_floor
#print axioms GravityPatternCount.deviation_floor
#print axioms GravityPatternCount.deviation_floor_sum
#print axioms GravityPatternCount.not_isotropic
#print axioms GravityPatternCount.local_cone
#print axioms GravityPatternCount.axis_cone
#print axioms GravityPatternCount.bump_response
#print axioms GravityPatternCount.response_dichotomy
#print axioms GravityPatternCount.no_area_response
#print axioms GravityPatternCount.link_density
