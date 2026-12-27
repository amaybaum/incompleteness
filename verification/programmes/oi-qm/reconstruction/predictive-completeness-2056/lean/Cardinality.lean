import Witnesses

/-!
Every list in this module is an ensemble indexed by advance record values.
Only the per-value bound needs the rare cells. Reconstructing a score or
two averaged product sums alone would not give this entrywise hypothesis.
-/

namespace Predict.Witnesses

open Branch SignCut Label

theorem observed_mass (rs : List Branch) (i j : Label) :
    ((observed i j rs).mass : Int) = pooled mass rs := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    have ht := r.norm i j
    simp only [observed, pooled, Cell.mass, add, mass] at ih ht ⊢
    omega

theorem observed_prod (rs : List Branch) (i j : Label) :
    (observed i j rs).prod = pooled (fun r => r.corr i j) rs := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [observed, pooled, Cell.prod, add, corr] at ih ⊢
    omega

theorem pooled_total (rs : List Branch) (f : Branch → Five Int) :
    pooled (fun r => total (f r)) rs = total (fun i => pooled (fun r => f r i) rs) := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [pooled, ih, total_add]

theorem off_and_diag (rs : List Branch) :
    pooled off rs + pooled diag rs = total (fun i => total (fun j =>
      pooled (fun r => r.corr i j) rs)) := by
  have h : pooled off rs + pooled diag rs = pooled whole rs := by
    induction rs with
    | nil => rfl
    | cons r rs ih =>
      simp only [pooled]
      have he := r.off_whole
      omega
  rw [h, show whole = (fun r : Branch => total r.row) from rfl, pooled_total]
  exact congrArg total (funext fun i => pooled_total rs (fun r => r.corr i))

theorem reconstruct_totals {rs : List Branch} {u v w z : Nat} (h : reconstruct rs u v w z) :
    pooled mass rs = 2*(u : Int)+2*v ∧
    pooled diag rs = 10*(u : Int)-10*v ∧
    pooled off rs = 40*(w : Int)-40*z := by
  have hm := observed_mass rs a a
  rw [h a a, if_pos rfl] at hm
  simp only [Cell.mass, fair] at hm
  have hd : pooled diag rs = 10*(u : Int)-10*v := by
    change pooled (fun r => total (fun i => r.corr i i)) rs = _
    rw [pooled_total (f := fun r i => r.corr i i)]
    have same (i : Label) : observed i i rs = fair u v := by rw [h i i, if_pos rfl]
    simp only [← observed_prod, same, total_const, Cell.prod, fair]
    omega
  have hr (i : Label) : total (fun j => pooled (fun r => r.corr i j) rs) =
      2*(u : Int)-2*v + 8*w-8*z := by
    have he (j : Label) : pooled (fun r => r.corr i j) rs =
        if j = i then (fair u v).prod else (fair w z).prod := by
      rw [← observed_prod, h i j]
      by_cases hij : i = j
      · rw [if_pos hij, if_pos hij.symm]
      · rw [if_neg hij, if_neg (Ne.symm hij)]
    simp only [he]
    rw [replace_one (fun _ => (fair w z).prod) (fun _ => (fair u v).prod) i, total_const]
    simp only [Cell.prod, fair]
    omega
  have ho := off_and_diag rs
  simp only [hr, total_const] at ho
  omega

/-- Common denominator 22t. At the endpoint an integer table has this form. -/
def full (rs : List Branch) (t : Nat) := reconstruct rs (3*t) (8*t) (8*t) (3*t)

theorem full_totals {rs : List Branch} {t : Nat} (h : full rs t) :
    pooled mass rs = 22*(t : Int) ∧ endpoint rs := by
  have ht := reconstruct_totals h
  unfold endpoint
  omega

/-- The anti-alignment test only needs the first two rows and columns a,c. -/
def oriented (r : Branch) (i j : Label) := if i = j then -r.x i else r.x i

theorem mixed_column (r : Branch) (hf : bias r.x = 5*r.mass) :
    ∃ j i k, oriented r i j = r.mass ∧ oriented r k j = -r.mass := by
  have ha := r.all_fixed.mp hf a
  have hb := r.all_fixed.mp hf b
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact ⟨a, b, a, hb, congrArg Neg.neg ha⟩
  · exact ⟨c, a, b, ha, hb⟩
  · exact ⟨c, b, a, hb, ha⟩
  · exact ⟨a, a, b, by simp [oriented, ha], hb⟩

theorem cell_inside {rs : List Branch} {r : Branch} (hr : r ∈ rs) (i j : Label) :
    (r.cells i j).pp ≤ (observed i j rs).pp ∧ (r.cells i j).pn ≤ (observed i j rs).pn ∧
    (r.cells i j).np ≤ (observed i j rs).np ∧ (r.cells i j).nn ≤ (observed i j rs).nn := by
  induction rs with
  | nil => simp at hr
  | cons s ss ih =>
    simp only [observed, add]
    rcases List.mem_cons.mp hr with he | hs
    · subst s
      omega
    · have ht := ih hs
      omega

theorem rare_cell {rs : List Branch} {t : Nat} (h : full rs t) {r : Branch} (hr : r ∈ rs)
    (i j : Label) :
    (oriented r i j = r.mass → r.mass-r.y j ≤ 6*(t : Int)) ∧
    (oriented r i j = -r.mass → r.mass+r.y j ≤ 6*(t : Int)) := by
  have ht := cell_inside hr i j
  rw [h i j] at ht
  have hn := r.norm i j
  have hx := r.margA i j
  have hy := r.margB i j
  simp only [Cell.alice, Cell.bob, Cell.mass, oriented, mass] at hn hx hy ⊢
  by_cases he : i = j
  · simp only [if_pos he, fair] at ht ⊢
    omega
  · simp only [if_neg he, fair] at ht ⊢
    omega

theorem per_value {rs : List Branch} {t : Nat} (h : full rs t) {r : Branch}
    (hr : r ∈ rs) (hf : bias r.x = 5*r.mass) : r.mass ≤ 6*(t : Int) := by
  obtain ⟨j,i,k,hp,hn⟩ := mixed_column r hf
  have h1 := (rare_cell h hr i j).1 hp
  have h2 := (rare_cell h hr k j).2 hn
  omega

/-- One slot must be reserved for a branch with no fixed mass when the
total population is positive. The conclusion includes zero-mass padding. -/
theorem fewer_fixed (rs : List Branch) (cap : Int)
    (h : ∀ r ∈ rs, r.fixedMass ≤ cap)
    (hz : ∃ r ∈ rs, r.fixedMass = 0) :
    pooled fixedMass rs + cap ≤ (rs.length : Int)*cap := by
  have all (ss : List Branch) (hs : ∀ r ∈ ss, r.fixedMass ≤ cap) :
      pooled fixedMass ss ≤ (ss.length : Int)*cap := by
    induction ss with
    | nil => simp [pooled]
    | cons r tt ih =>
      have hr := hs r (by simp)
      have ht := ih (fun u hu => hs u (List.mem_cons_of_mem r hu))
      simp only [pooled, List.length_cons, Int.natCast_add, Int.natCast_one,
        Int.add_mul, Int.one_mul]
      omega
  induction rs with
  | nil => simp at hz
  | cons r tt ih =>
    obtain ⟨u,hu,he⟩ := hz
    have ht : ∀ v ∈ tt, v.fixedMass ≤ cap :=
      fun v hv => h v (List.mem_cons_of_mem r hv)
    simp only [pooled, List.length_cons, Int.natCast_add, Int.natCast_one,
      Int.add_mul, Int.one_mul]
    rcases List.mem_cons.mp hu with heq | hmem
    · subst u
      have hs := all tt ht
      omega
    · have hr := h r (by simp)
      have hs := ih ht ⟨u,hmem,he⟩
      omega

theorem small_bounds {rs : List Branch} {t : Nat} (h : full rs t) (ht : 0 < t) :
    (rs.length ≤ 1 → pooled fixedMass rs = 0) ∧
    (rs.length ≤ 2 → 11*pooled fixedMass rs ≤ 3*pooled mass rs) ∧
    (rs.length ≤ 3 → 11*pooled fixedMass rs ≤ 6*pooled mass rs) := by
  obtain ⟨hm,he⟩ := full_totals h
  have hs := (endpoint_bounds rs a he).2.1
  have hz : ∃ r ∈ rs, r.fixedMass = 0 := by
    apply Classical.byContradiction
    intro hno
    have hn : ∀ r ∈ rs, r.fixedMass ≠ 0 := fun r hr heq => hno ⟨r, hr, heq⟩
    have hall (ss : List Branch) (hnz : ∀ r ∈ ss, r.fixedMass ≠ 0) :
        pooled fixedMass ss = pooled mass ss := by
      induction ss with
      | nil => rfl
      | cons r tt ih =>
        have hr := hnz r (by simp)
        have ht' := ih (fun u hu => hnz u (List.mem_cons_of_mem r hu))
        simp only [pooled, ht', fixedMass] at hr ⊢
        split <;> omega
    have hu := hall rs hn
    omega
  have hb : ∀ r ∈ rs, r.fixedMass ≤ 6*(t : Int) := by
    intro r hr
    unfold fixedMass
    split
    · exact per_value h hr (by assumption)
    · omega
  have hk := fewer_fixed rs _ hb hz
  have hp : 0 ≤ pooled fixedMass rs := by
    suffices ∀ ss, 0 ≤ pooled fixedMass ss from this rs
    intro ss
    induction ss with
    | nil => simp [pooled]
    | cons r tt ih =>
      by_cases hb0 : bias r.x = 5*r.mass
      · simp only [pooled, fixedMass, if_pos hb0]
        have hn : 0 ≤ r.mass := Int.natCast_nonneg r.n
        omega
      · simp only [pooled, fixedMass, if_neg hb0, Int.zero_add]
        exact ih
  have bound (n : Int) (hlen : rs.length ≤ n) :
      pooled fixedMass rs + 6*(t : Int) ≤ n*(6*(t : Int)) :=
    Int.le_trans hk (Int.mul_le_mul_of_nonneg_right hlen (by omega))
  refine ⟨?_, ?_, ?_⟩
  · intro hl
    have h1 := bound 1 (by omega)
    omega
  · intro hl
    have h2 := bound 2 (by omega)
    omega
  · intro hl
    have h3 := bound 3 (by omega)
    omega

/-! Small positive examples, each with total mass 22. -/

def oneValue : List Branch := [residual 3 8 8 3 rfl]

def known (s : Bool) : Branch where
  n := 6
  cells _ _ := if s then ⟨3,3,0,0⟩ else ⟨0,0,3,3⟩
  x _ := if s then 6 else -6
  y _ := 0
  g _ := s
  norm _ _ := by cases s <;> rfl
  margA _ _ := by cases s <;> rfl
  margB _ _ := by cases s <;> rfl

def leftover : Branch where
  n := 16
  cells i j := if i = j then ⟨0,5,8,3⟩ else ⟨5,0,3,8⟩
  x _ := -6
  y _ := 0
  g _ := false
  norm i j := by split <;> rfl
  margA i j := by split <;> rfl
  margB i j := by split <;> rfl

def twoValues : List Branch := [known true, leftover]
def threeValues : List Branch := [known true, known false, residual 0 5 5 0 rfl]

theorem small_witnesses :
    (full oneValue 1 ∧ oneValue.length = 1 ∧ pooled fixedMass oneValue = 0) ∧
    (full twoValues 1 ∧ twoValues.length = 2 ∧ pooled fixedMass twoValues = 6) ∧
    (full threeValues 1 ∧ threeValues.length = 3 ∧ pooled fixedMass threeValues = 12) := by
  have h1 : full oneValue 1 := residual_cells 3 8 8 3 rfl
  have h2 : full twoValues 1 := by
    intro i j
    by_cases hij : i = j <;> simp [twoValues, observed, known, leftover, hij] <;> rfl
  have h3 : full threeValues 1 := by
    intro i j
    by_cases hij : i = j <;> simp [threeValues, observed, known, residual, hij] <;> rfl
  exact ⟨⟨h1, by decide⟩, ⟨h2, by decide⟩, ⟨h3, by decide⟩⟩

#check reconstruct_totals
#check full_totals
#check mixed_column
#check per_value
#check small_bounds
#check small_witnesses
#print axioms reconstruct_totals
#print axioms full_totals
#print axioms mixed_column
#print axioms per_value
#print axioms small_bounds
#print axioms small_witnesses

end Predict.Witnesses
