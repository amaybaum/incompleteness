import Bell
/-! The actual rounded rule on the cubic lattice, for every number `q` of cell values, and its Bell limit.
Next value = round(sum of the six neighbours / 3) − previous value, modulo `q`. State of a cell: (previous, present). -/
open MeasureTheory Set
open scoped ENNReal
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable

/-! ### Rules of the second order with finite neighbourhoods -/

/-- Next value of cell `v` = `F v (previous value of v) (present field)`; only the finitely many cells `nb v` are read. -/
structure NbRule (V K : Type*) where
  nb : V → Finset V
  F : V → K → (V → K) → K
  loc : ∀ v o, DependsOn (F v o) (nb v : Set V)

variable {V K : Type*}
/-- the same rule on two slices -/
def NbRule.law (N : NbRule V K) : Law V (K × K) where
  step s v := ((s v).2, N.F v (s v).1 fun u => (s u).2)
  reads v := insert v (N.nb v)
  loc v s t h := by
    have h1 : s v = t v := h v (by simp)
    change ((s v).2, N.F v (s v).1 fun u => (s u).2) = ((t v).2, N.F v (t v).1 fun u => (t u).2)
    rw [h1, N.loc v (t v).1 fun u hu => congrArg Prod.snd (h u (by
      have : u ∈ N.nb v := hu
      simp [this]))]

/-- The two-slice state after `n` ticks is slices `n` and `n+1` of the history that obeys the rule. -/
theorem NbRule.slices (N : NbRule V K) (X : ℕ → V → K) (h : ∀ n v, X (n + 2) v = N.F v (X n v) (X (n + 1))) (n : ℕ) :
    N.law.step^[n] (fun v => (X 0 v, X 1 v)) = fun v => (X n v, X (n + 1) v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    funext v
    exact Prod.ext rfl (h n v).symm

theorem NbRule.mem_reads (N : NbRule V K) {u v : V} : u ∈ N.law.reads v ↔ u = v ∨ u ∈ N.nb v := Finset.mem_insert

/-- Range for any local law and any way `d` to count steps in which a cell reads at most one step away. -/
theorem Law.past_near {Q : Type*} (L : Law V Q) (d : V → V → ℕ) (d0 : ∀ v, d v v = 0) (tri : ∀ u w v, d u v ≤ d u w + d w v)
    (one : ∀ u v, u ∈ L.reads v → d u v ≤ 1) (T : ℕ) : ∀ (R : Finset V) (u : V), u ∈ L.past T R → ∃ v ∈ R, d u v ≤ T := by
  induction T with
  | zero => intro R u h; exact ⟨u, h, (d0 u).le⟩
  | succ T ih =>
    intro R u h
    obtain ⟨w, hw, e⟩ := ih _ u h
    obtain ⟨v, hv, hw⟩ := Finset.mem_biUnion.1 hw
    exact ⟨v, hv, (tri u w v).trans (Nat.add_le_add e (one w v hw))⟩

/-! ### The rounded rule -/
abbrev Cell := ℤ × ℤ × ℤ
def six (v : Cell) : Finset Cell :=
  {(v.1 - 1, v.2.1, v.2.2), (v.1 + 1, v.2.1, v.2.2), (v.1, v.2.1 - 1, v.2.2), (v.1, v.2.1 + 1, v.2.2),
    (v.1, v.2.1, v.2.2 - 1), (v.1, v.2.1, v.2.2 + 1)}
/-- sum of the six neighbours, each value taken in `0 … q-1` -/
def S6 {q : ℕ} (f : Cell → ZMod q) (v : Cell) : ℤ :=
  (f (v.1 - 1, v.2.1, v.2.2)).val + (f (v.1 + 1, v.2.1, v.2.2)).val + (f (v.1, v.2.1 - 1, v.2.2)).val +
    (f (v.1, v.2.1 + 1, v.2.2)).val + (f (v.1, v.2.1, v.2.2 - 1)).val + (f (v.1, v.2.1, v.2.2 + 1)).val

def rounded (q : ℕ) : NbRule Cell (ZMod q) where
  nb := six
  F v o f := ((round ((S6 f v : ℚ) / 3) : ℤ) : ZMod q) - o
  loc v o f g h := by
    have e : S6 f v = S6 g v := by
      unfold S6
      rw [h (v.1 - 1, v.2.1, v.2.2) (by simp [six]), h (v.1 + 1, v.2.1, v.2.2) (by simp [six]),
        h (v.1, v.2.1 - 1, v.2.2) (by simp [six]), h (v.1, v.2.1 + 1, v.2.2) (by simp [six]),
        h (v.1, v.2.1, v.2.2 - 1) (by simp [six]), h (v.1, v.2.1, v.2.2 + 1) (by simp [six])]
    change ((round ((S6 f v : ℚ) / 3) : ℤ) : ZMod q) - o = ((round ((S6 g v : ℚ) / 3) : ℤ) : ZMod q) - o
    rw [e]

theorem round_third (s : ℤ) : round ((s : ℚ) / 3) = (s + 1) / 3 := by
  rw [round_eq, Int.floor_eq_iff]
  have h1 := Int.emod_add_mul_ediv (s + 1) 3
  have h2 := Int.emod_nonneg (s + 1) (by norm_num : (3 : ℤ) ≠ 0)
  have h3 := Int.emod_lt_of_pos (s + 1) (by norm_num : (0 : ℤ) < 3)
  have a : (3 * ((s + 1) / 3) : ℤ) ≤ s + 1 := by omega
  have b : (s + 1 : ℤ) ≤ 3 * ((s + 1) / 3) + 2 := by omega
  have a' : (3 * (((s + 1) / 3 : ℤ) : ℚ)) ≤ s + 1 := by exact_mod_cast a
  have b' : (s + 1 : ℚ) ≤ 3 * (((s + 1) / 3 : ℤ) : ℚ) + 2 := by exact_mod_cast b
  constructor <;> linarith

/-- The form used in the Lean files of #2145 and #2147: `((S + 1)/3 - previous) % q` on the numbers `0 … q-1`. -/
theorem rounded_val (q : ℕ) [NeZero q] (v : Cell) (o : ZMod q) (f : Cell → ZMod q) :
    (((rounded q).F v o f).val : ℤ) = ((S6 f v + 1) / 3 - o.val) % q := by
  change (((((round ((S6 f v : ℚ) / 3) : ℤ) : ZMod q) - o).val : ℕ) : ℤ) = _
  rw [round_third, ← ZMod.val_intCast]
  congr 2
  push_cast
  rw [ZMod.natCast_zmod_val]

/-! ### Range: one cell per tick -/
/-- number of steps between two cells -/
def dist1 (u v : Cell) : ℕ := (u.1 - v.1).natAbs + (u.2.1 - v.2.1).natAbs + (u.2.2 - v.2.2).natAbs

theorem reads_near (q : ℕ) {u v : Cell} (h : u ∈ (rounded q).law.reads v) : dist1 u v ≤ 1 := by
  rcases (rounded q).mem_reads.1 h with rfl | h
  · simp [dist1]
  · obtain ⟨a, b, c⟩ := v
    have h : u ∈ six (a, b, c) := h
    simp only [six, Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [dist1] <;> omega

/-- **Range of influence.** Only cells within `T` steps of `R` can matter for `R` after `T` ticks. -/
theorem past_near (q T : ℕ) (R : Finset Cell) (u : Cell) (h : u ∈ (rounded q).law.past T R) : ∃ v ∈ R, dist1 u v ≤ T :=
  (rounded q).law.past_near dist1 (fun v => by simp [dist1]) (fun u w v => by unfold dist1; omega)
    (fun _ _ h => reads_near q h) T R u h

/-- The same as a statement about worlds: equal within `T` steps of `v` now, equal at `v` after `T` ticks. -/
theorem range (q T : ℕ) (v : Cell) (s t : Cell → ZMod q × ZMod q) (h : ∀ u, dist1 u v ≤ T → s u = t u) :
    (rounded q).law.step^[T] s v = (rounded q).law.step^[T] t v :=
  (rounded q).law.past_spec T {v} s t (fun u hu => by
    obtain ⟨w, hw, d⟩ := past_near q T _ u hu
    rw [Finset.mem_singleton] at hw; subst hw
    exact h u d) v (Finset.mem_singleton_self v)

/-! ### The Bell limit of the rounded rule -/

/-- every cell of `R` is more than `T` steps away from every cell of `S` -/
def Far (T : ℕ) (R S : Finset Cell) : Prop := ∀ v ∈ R, ∀ u ∈ S, T < dist1 u v

theorem far_past {q T : ℕ} {R S : Finset Cell} (h : Far T R S) : Disjoint ((rounded q).law.past T R) S :=
  Finset.disjoint_left.2 fun u hu hs => by
    obtain ⟨v, hv, d⟩ := past_near q T R u hu
    have := h v hv u hs
    omega

/-- **The rounded rule, every `q`, correlated starts included.** Settings: the contents of the cells `SA` and `SB` at tick 0.
Answers: any yes/no reading of a finite region `q'.R` at tick `q'.T`, and `r.R` at tick `r.T`. If B's setting cells are more
than `q'.T` steps from A's reading region and A's more than `r.T` steps from B's, each setting pair occurs, and the other
cells that can matter have the same law for the four setting pairs, then |S| ≤ 2. -/
theorem rounded_bell (q : ℕ) [NeZero q] (μ : Measure (Cell → ZMod q × ZMod q)) [IsFiniteMeasure μ] (SA SB : Finset Cell)
    (q' r : Rec Cell (ZMod q × ZMod q) Bool) (farA : Far q'.T q'.R SB) (farB : Far r.T r.R SA)
    (x : Bool → SA → ZMod q × ZMod q) (y : Bool → SB → ZMod q × ZMod q)
    (pos : ∀ i j, μ (runs (cont SA) (cont SB) (x i) (y j)) ≠ 0)
    (mi : SameRest μ (cont SA) (cont SB) (cont (rest (rounded q).law q' r SA SB)) x y) (m : Bool × Bool) :
    |chsh μ (cont SA) (cont SB) (q'.val (rounded q).law) (r.val (rounded q).law) x y m| ≤ 2 :=
  bell_cut (rounded q).law μ SA SB q' r (far_past farA) (far_past farB) x y pos mi m

/-- **Special case: independent start cells** (`closed_bell` of #2149 for the actual rule). Settings and answers are all made
inside, at any ticks; each setting's reading region is further from the other wing's than the two times together. Here the
setting independence isn't assumed, it follows from the start. -/
theorem rounded_bell_indep (q : ℕ) [NeZero q] (p : Cell → Measure (ZMod q × ZMod q)) [∀ v, IsProbabilityMeasure (p v)]
    {σ τ : Type*} [MeasurableSpace σ] [MeasurableSingletonClass σ] [MeasurableSpace τ] [MeasurableSingletonClass τ]
    (a : Rec Cell (ZMod q × ZMod q) σ) (b : Rec Cell (ZMod q × ZMod q) τ) (q' r : Rec Cell (ZMod q × ZMod q) Bool)
    (h1 : Far (a.T + b.T) a.R b.R) (h2 : Far (a.T + r.T) a.R r.R) (h3 : Far (b.T + q'.T) b.R q'.R)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    |chsh (start p) (a.val (rounded q).law) (b.val (rounded q).law) (q'.val (rounded q).law) (r.val (rounded q).law) x y m|
      ≤ 2 := by
  have key : ∀ {T T' : ℕ} {R R' : Finset Cell}, Far (T + T') R R' →
      Disjoint ((rounded q).law.past T R) ((rounded q).law.past T' R') := fun h =>
    Finset.disjoint_left.2 fun u hu hu' => by
      obtain ⟨v, hv, d⟩ := past_near q _ _ u hu
      obtain ⟨w, hw, d'⟩ := past_near q _ _ u hu'
      have := h v hv w hw
      unfold dist1 at *
      omega
  exact closed_bell p (rounded q).law a b q' r (key h1) (key h2) (key h3) x y m
end ClosedWorld
