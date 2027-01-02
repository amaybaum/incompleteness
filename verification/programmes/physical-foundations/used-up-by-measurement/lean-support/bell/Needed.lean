import Rounded
/-! Which hypotheses of `rounded_bell` are needed: two small worlds of the actual rounded rule (any `q ≥ 2`) and one table of counted runs. -/
open MeasureTheory Set
open scoped ENNReal
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable

/-! ### Four equally likely worlds -/
section Quad
variable {V Q σ τ Λ : Type*} [MeasurableSpace Q] [MeasurableSingletonClass Q] [Countable V]
def quad (w : Bool → Bool → V → Q) : Measure (V → Q) := ∑ i, ∑ j, (4 : ℝ≥0∞)⁻¹ • Measure.dirac (w i j)
variable (w : Bool → Bool → V → Q)

theorem four : (4 : ℝ≥0∞)⁻¹ + 4⁻¹ + (4⁻¹ + 4⁻¹) = 1 := by
  rw [← two_mul, ← two_mul, ← mul_assoc]; norm_num [ENNReal.mul_inv_cancel]
instance : IsProbabilityMeasure (quad w) := ⟨by simp [quad, four]⟩

theorem quad_apply (E : Set (V → Q)) : quad w E = ∑ i, ∑ j, if w i j ∈ E then (4 : ℝ≥0∞)⁻¹ else 0 := by
  simp [quad, Measure.dirac_apply, indicator]

theorem quad_int (f : (V → Q) → ℝ) : ∫ s, f s ∂(quad w) = ∑ i, ∑ j, 1 / 4 * f (w i j) := by
  have h : ∀ i j, Integrable f ((4 : ℝ≥0∞)⁻¹ • Measure.dirac (w i j)) := fun i j =>
    (integrable_dirac (by simp)).smul_measure (by simp)
  unfold quad
  rw [integral_finsetSum_measure fun i _ => integrable_finsetSum_measure.2 fun j _ => h i j]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_finsetSum_measure fun j _ => h i j]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_smul_measure, integral_dirac]; simp

variable {w} {a : (V → Q) → σ} {b : (V → Q) → τ} {x : Bool → σ} {y : Bool → τ}
  (ha : ∀ i j, a (w i j) = x i) (hb : ∀ i j, b (w i j) = y j) (ix : Function.Injective x) (iy : Function.Injective y)
include ha hb ix iy

theorem quad_runs (i j : Bool) (E : Set (V → Q)) :
    quad w (runs a b (x i) (y j) ∩ E) = if w i j ∈ E then (4 : ℝ≥0∞)⁻¹ else 0 := by
  rw [quad_apply]
  have : ∀ i' j', w i' j' ∈ runs a b (x i) (y j) ∩ E ↔ i' = i ∧ j' = j ∧ w i' j' ∈ E := fun i' j' => by
    change (a _ = _ ∧ b _ = _) ∧ _ ↔ _
    rw [ha, hb, ix.eq_iff, iy.eq_iff, and_assoc]
  simp_rw [this]
  cases i <;> cases j <;> simp

/-- each pair of settings has chance exactly 1/4: fair, and independent of each other -/
theorem quad_fair (i j : Bool) : quad w (runs a b (x i) (y j)) = 4⁻¹ := by
  simpa using quad_runs ha hb ix iy i j univ

/-- equal answers except for the pair (true, true) give the largest sum of all -/
theorem quad_four (q r : (V → Q) → Bool) (h : ∀ i j, sg (q (w i j)) * sg (r (w i j)) = if (i, j) = (true, true) then -1 else 1) :
    chsh (quad w) a b q r x y (true, true) = 4 := by
  have c : ∀ i j, corr (quad w) a b q r (x i) (y j) = if (i, j) = (true, true) then -1 else 1 := by
    intro i j
    have h := h i j
    have t : ∀ i' j', (sg (q (w i' j')) * ind a (x i) (w i' j')) * (sg (r (w i' j')) * ind b (y j) (w i' j'))
        = if i' = i ∧ j' = j then sg (q (w i j)) * sg (r (w i j)) else 0 := fun i' j' => by
      simp only [ind, ha, hb, ix.eq_iff, iy.eq_iff]
      by_cases e : i' = i <;> by_cases e' : j' = j <;> simp [e, e']
    have t' : ∀ i' j', ind a (x i) (w i' j') * ind b (y j) (w i' j') = if i' = i ∧ j' = j then 1 else 0 := fun i' j' => by
      simp only [ind, ha, hb, ix.eq_iff, iy.eq_iff]
      by_cases e : i' = i <;> by_cases e' : j' = j <;> simp [e, e']
    unfold corr
    rw [quad_int, quad_int]
    simp_rw [t, t', h]
    cases i <;> cases j <;> norm_num
  unfold chsh
  simp_rw [c]
  norm_num
end Quad

/-! ### Worlds with marks in the previous slice -/
section Worlds
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {q : ℕ} [NeZero q]
/-- previous value 1 at the marked cells, everything else 0 -/
def marks (f : Cell → Bool) : Cell → ZMod q × ZMod q := fun v => (if f v then 1 else 0, 0)

theorem marks_step (f : Cell → Bool) (v : Cell) :
    (((rounded q).law.step^[1] (marks f)) v).2 = -(if f v then 1 else 0) := by
  change ((round ((S6 (fun _ => (0 : ZMod q)) v : ℚ) / 3) : ℤ) : ZMod q) - (if f v then 1 else 0) = _
  simp [S6]

/-- "is the present value of cell `v` zero one tick later?" -/
def look (v : Cell) : Rec Cell (ZMod q × ZMod q) Bool := ⟨1, {v}, fun s => decide ((s v).2 = 0), fun s t h => by
  change decide ((s v).2 = 0) = decide ((t v).2 = 0); rw [h v (by simp)]⟩

theorem look_marks (h2 : 2 ≤ q) (v : Cell) (f : Cell → Bool) : (look v).val (rounded q).law (marks f) = !f v := by
  have : Fact (1 < q) := ⟨h2⟩
  change decide ((((rounded q).law.step^[1] (marks f)) v).2 = 0) = _
  rw [marks_step]
  cases f v <;> simp

abbrev sA : Cell := (1, 0, 0)
abbrev sB : Cell := (11, 0, 0)
def col (c : Cell) (i : Bool) : ({c} : Finset Cell) → ZMod q × ZMod q := fun _ => (if i then 1 else 0, 0)
theorem col_inj (h2 : 2 ≤ q) (c : Cell) : Function.Injective (col (q := q) c) := fun i j h => by
  have : Fact (1 < q) := ⟨h2⟩
  have := congrArg Prod.fst (congrFun h ⟨c, by simp⟩)
  cases i <;> cases j <;> simp [col] at this ⊢

theorem cont_marks (c : Cell) (f : Cell → Bool) (i : Bool) (h : f c = i) : cont {c} (marks (q := q) f) = col c i := by
  funext ⟨v, hv⟩
  rw [Finset.mem_singleton] at hv; subst hv
  simp [cont, marks, col, h]

theorem ab : (sA == sB) = false := rfl
theorem ba : (sB == sA) = false := rfl
theorem ac : (sA == ((10, 0, 0) : Cell)) = false := rfl
theorem bc : (sB == ((10, 0, 0) : Cell)) = false := rfl
theorem ca : (((10, 0, 0) : Cell) == sA) = false := rfl
theorem cb : (((10, 0, 0) : Cell) == sB) = false := rfl
theorem oa : (((0, 0, 0) : Cell) == sA) = false := rfl
theorem ob : (((0, 0, 0) : Cell) == sB) = false := rfl
theorem oc : (((0, 0, 0) : Cell) == (10, 0, 0)) = false := rfl

/-- marks: A's setting at `sA`, B's setting at `sB`, and a copy of "both" at cell (10,0,0), next to B -/
def plot (i j : Bool) (v : Cell) : Bool := (v == sA && i) || (v == sB && j) || (v == (10, 0, 0) && (i && j))
/-- the same without the copy -/
def plain (i j : Bool) (v : Cell) : Bool := (v == sA && i) || (v == sB && j)

/-- **Setting independence is needed.** In the rounded rule, `q ≥ 2`, there is a start law and two laboratories 9 steps apart,
with one tick to the answers, such that both locality conditions hold, the two settings are fair and independent of each
other, every run counts, and S = 4. Only the last hypothesis of `rounded_bell` fails: a cell next to B depends on both settings. -/
theorem independence_needed (h2 : 2 ≤ q) : ∃ (μ : Measure (Cell → ZMod q × ZMod q)) (_ : IsProbabilityMeasure μ)
    (q' r : Rec Cell (ZMod q × ZMod q) Bool) (x : Bool → ({sA} : Finset Cell) → ZMod q × ZMod q)
    (y : Bool → ({sB} : Finset Cell) → ZMod q × ZMod q),
    Far q'.T q'.R {sB} ∧ Far r.T r.R {sA} ∧ (∀ i j, μ (runs (cont {sA}) (cont {sB}) (x i) (y j)) = 4⁻¹) ∧
    chsh μ (cont {sA}) (cont {sB}) (q'.val (rounded q).law) (r.val (rounded q).law) x y (true, true) = 4 ∧
    ¬ SameRest μ (cont {sA}) (cont {sB}) (cont (rest (rounded q).law q' r {sA} {sB})) x y := by
  have ha : ∀ i j, cont {sA} (marks (q := q) (plot i j)) = col sA i := fun i j => cont_marks _ _ _ (by simp [plot, ab, ba, ac, bc])
  have hb : ∀ i j, cont {sB} (marks (q := q) (plot i j)) = col sB j := fun i j => cont_marks _ _ _ (by simp [plot, ab, ba, ac, bc])
  have fA : Far (look (q := q) (0, 0, 0)).T (look (q := q) (0, 0, 0)).R {sB} := by simp [Far, look, dist1]
  have fB : Far (look (q := q) (10, 0, 0)).T (look (q := q) (10, 0, 0)).R {sA} := by simp [Far, look, dist1]
  have fair := quad_fair ha hb (col_inj h2 _) (col_inj h2 _)
  have S4 := quad_four ha hb (col_inj h2 _) (col_inj h2 _) ((look (0, 0, 0)).val (rounded q).law)
    ((look (10, 0, 0)).val (rounded q).law) (fun i j => by
      rw [look_marks h2, look_marks h2]; cases i <;> cases j <;> simp [plot, sg, ca, cb, oa, ob, oc])
  refine ⟨quad fun i j => marks (plot i j), inferInstance, look (0, 0, 0), look (10, 0, 0), col sA, col sB,
    fA, fB, fair, S4, fun mi => ?_⟩
  have := rounded_bell q _ _ _ _ _ fA fB _ _ (fun i j => by rw [fair]; simp) mi (true, true)
  rw [S4] at this; norm_num at this

/-- B's record when it may look at both setting cells -/
def both : Rec Cell (ZMod q × ZMod q) Bool := ⟨1, {sA, sB}, fun s => decide ((s sA).2 = 0) || decide ((s sB).2 = 0),
  fun s t h => by
    change (decide ((s sA).2 = 0) || decide ((s sB).2 = 0)) = (decide ((t sA).2 = 0) || decide ((t sB).2 = 0))
    rw [h sA (Finset.mem_insert_self _ _), h sB (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))]⟩

/-- **Locality is needed.** The same with setting independence intact (the rest is the same in all runs) but B's reading
region not away from A's setting: S = 4. -/
theorem locality_needed (h2 : 2 ≤ q) : ∃ (μ : Measure (Cell → ZMod q × ZMod q)) (_ : IsProbabilityMeasure μ)
    (q' r : Rec Cell (ZMod q × ZMod q) Bool) (x : Bool → ({sA} : Finset Cell) → ZMod q × ZMod q)
    (y : Bool → ({sB} : Finset Cell) → ZMod q × ZMod q),
    Far q'.T q'.R {sB} ∧ (∀ i j, μ (runs (cont {sA}) (cont {sB}) (x i) (y j)) = 4⁻¹) ∧
    SameRest μ (cont {sA}) (cont {sB}) (cont (rest (rounded q).law q' r {sA} {sB})) x y ∧
    chsh μ (cont {sA}) (cont {sB}) (q'.val (rounded q).law) (r.val (rounded q).law) x y (true, true) = 4 := by
  have ha : ∀ i j, cont {sA} (marks (q := q) (plain i j)) = col sA i := fun i j => cont_marks _ _ _ (by simp [plain, ab, ba])
  have hb : ∀ i j, cont {sB} (marks (q := q) (plain i j)) = col sB j := fun i j => cont_marks _ _ _ (by simp [plain, ab, ba])
  have fair := quad_fair ha hb (col_inj h2 _) (col_inj h2 _)
  refine ⟨quad fun i j => marks (plain i j), inferInstance, look (0, 0, 0), both, col sA, col sB,
    by simp [Far, look, dist1], fair, fun i j i' j' u => ?_, ?_⟩
  · have e : ∀ i j i' j', cont (rest (rounded q).law (look (0, 0, 0)) both {sA} {sB}) (marks (q := q) (plain i j)) =
        cont (rest (rounded q).law (look (0, 0, 0)) both {sA} {sB}) (marks (q := q) (plain i' j')) := fun i _ i' _ => by
      funext ⟨v, hv⟩
      have n1 : v ≠ sA := fun h => (rest_free hv).1 (by simp [h])
      have n2 : v ≠ sB := fun h => (rest_free hv).2 (by simp [h])
      have n3 : (v == sA) = false := by simpa using n1
      have n4 : (v == sB) = false := by simpa using n2
      simp [cont, marks, plain, n3, n4]
    have k := quad_runs ha hb (col_inj h2 _) (col_inj h2 _)
    rw [fair, fair, k, k]
    simp only [mem_preimage, mem_singleton_iff]
    rw [e i j i' j']
  · refine quad_four ha hb (col_inj h2 _) (col_inj h2 _) _ _ fun i j => ?_
    have l1 := look_marks h2 sA (plain i j)
    have l2 := look_marks h2 sB (plain i j)
    have : both.val (rounded q).law (marks (plain i j)) = (!plain i j sA || !plain i j sB) := by rw [← l1, ← l2]; rfl
    rw [look_marks h2, this]
    cases i <;> cases j <;> simp [plain, sg, ab, ba, oa, ob]
end Worlds

/-! ### Counting every run is needed
Eight equally likely runs `(i, j, g)`: fair settings `i`, `j` and a shared bit `g` independent of them. A answers `+1`, and only
if its setting equals `g`. B answers `-1` exactly if `g` and its own setting are both 1. -/
def kept (i g : Bool) : Bool := i == g
def ansB (j g : Bool) : ℤ := if g && j then -1 else 1
/-- Each pair keeps one run of two; over the kept runs S = 1 + 1 + 1 + 1 = 4. With every run counted and the missing
answers entered as `+1`, the sum over both runs of each pair is 4, so S = 4/2 = 2. -/
theorem counting_needed :
    (∀ i j : Bool, (Finset.univ.filter fun g => kept i g = true).card = 1) ∧
    (∑ i : Bool, ∑ j : Bool, (if i && j then (-1 : ℤ) else 1) * ∑ g ∈ Finset.univ.filter (fun g => kept i g = true), ansB j g) = 4 ∧
    (∑ i : Bool, ∑ j : Bool, (if i && j then (-1 : ℤ) else 1) * ∑ g : Bool, ansB j g) = 4 := by
  decide
end ClosedWorld
