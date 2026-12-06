/-
  FinCapMin.lean -- record-local kernel file of unit FINCAP-MIN (#914).

  The finite-capacity menu FC1, FC2, FC3, (xv), FC3e of the unit plan, its order and collapse
  lemmas, the witnesses S1-S4, and the targets T1 (both forms), T4 (restriction and its FC3e
  countermodel), T6a (horizon-restricted rooted realization and its FC1/FC3e countermodel) and T6b
  (the all-time rooted classification on an infinite carrier).

  A process is represented by its visible laws `mu t : V -> R`; `A mu t` is the support of `X_t`.
  The menu conditions read only these supports and laws.

  Check: plain `lean` (v4.33.0) from `verification/lean-mathlib`, with `LEAN_PATH` set to the built
  OIBridge and Mathlib library directories.
-/
import OIBridge.RootedClassificationAllTime
import OIBridge.Equivalence
import OIBridge.EquivalenceChain
import OIBridge.C3Necessity

open Finset Real

namespace FinCapMin

/-! ## 1. The menu -/

section Menu

variable {V : Type*}

/-- A process, by its visible law at each time. -/
abbrev Proc (V : Type*) := ℕ → V → ℝ

/-- `A(p,t)`: the support of `X_t`. -/
def A (μ : Proc V) (t : ℕ) : Set V := Function.support (μ t)

/-- A probability law on `V`. -/
def IsLaw (f : V → ℝ) : Prop := (∀ x, 0 ≤ f x) ∧ HasSum f 1

/-- **FC1**, finite resolution per observation. -/
def FC1 (P : Set (Proc V)) : Prop := ∀ μ ∈ P, ∀ t, (A μ t).Finite

/-- **FC2**, finite per experimental sequence. -/
def FC2 (P : Set (Proc V)) : Prop := ∀ K, (⋃ μ ∈ P, ⋃ t ∈ Set.Iic K, A μ t).Finite

/-- **FC3**, fixed finite total capacity. -/
def FC3 (P : Set (Proc V)) : Prop := (⋃ μ ∈ P, ⋃ t, A μ t).Finite

/-- **(xv)**: the visible carrier is finite. -/
def XV (V : Type*) : Prop := Finite V

/-- Shannon entropy in nats; FC3e asks for summability explicitly. -/
noncomputable def ent (f : V → ℝ) : ℝ := ∑' x, negMulLog (f x)

/-- **FC3e**, the entropic reading of item 3. -/
def FC3e (P : Set (Proc V)) : Prop :=
  ∃ C : ℝ, ∀ μ ∈ P, ∀ t, Summable (fun x => negMulLog (μ t x)) ∧ ent (μ t) ≤ C

/-! ### O1-O3: (xv) ⇒ FC3 ⇒ FC2 ⇒ FC1 -/

theorem xv_fc3 (P : Set (Proc V)) (h : XV V) : FC3 P := by
  have : Finite V := h; exact Set.toFinite _

theorem fc3_fc2 {P : Set (Proc V)} (h : FC3 P) : FC2 P := fun K =>
  h.subset (by
    intro x hx
    simp only [Set.mem_iUnion] at hx ⊢
    obtain ⟨μ, hμ, t, _, hx⟩ := hx
    exact ⟨μ, hμ, t, hx⟩)

theorem fc2_fc1 {P : Set (Proc V)} (h : FC2 P) : FC1 P := fun μ hμ t =>
  (h t).subset (by
    intro x hx
    simp only [Set.mem_iUnion]
    exact ⟨μ, hμ, t, Set.mem_Iic.2 le_rfl, hx⟩)

/-- Entropy of a law supported in a finite set `W` is at most `log |W|`. -/
theorem ent_le_of_support (f : V → ℝ) (hf : IsLaw f) (W : Finset V)
    (hW : Function.support f ⊆ W) :
    Summable (fun x => negMulLog (f x)) ∧ ent f ≤ Real.log W.card := by
  classical
  have hz : ∀ x ∉ W, f x = 0 := fun x hx => by
    by_contra h; exact hx (hW h)
  have hz' : ∀ x ∉ W, negMulLog (f x) = 0 := fun x hx => by simp [hz x hx]
  refine ⟨summable_of_ne_finset_zero hz', ?_⟩
  have hsum : ∑ x ∈ W, f x = 1 := (hasSum_sum_of_ne_finset_zero hz).unique hf.2
  have hne : W.Nonempty := by
    by_contra h; rw [Finset.not_nonempty_iff_eq_empty.1 h] at hsum; simp at hsum
  have : Nonempty W := hne.to_subtype
  have key := OIBridge.FiniteEntropy.entropy_le_log_card (fun x : W => f x)
    (fun x => hf.1 x) (by rw [Finset.sum_coe_sort W f]; exact hsum)
  unfold ent
  rw [tsum_eq_sum hz']
  unfold OIBridge.FiniteEntropy.entropy at key
  rw [Finset.sum_coe_sort W (fun x => negMulLog (f x)), Fintype.card_coe] at key
  exact key

/-- **O4 (first half): FC3 ⇒ FC3e**, for a class of laws. -/
theorem fc3_fc3e {P : Set (Proc V)} (hlaw : ∀ μ ∈ P, ∀ t, IsLaw (μ t)) (h : FC3 P) :
    FC3e P := by
  classical
  have h' : (⋃ μ ∈ P, ⋃ t, A μ t).Finite := h
  refine ⟨Real.log h'.toFinset.card, fun μ hμ t => ent_le_of_support _ (hlaw μ hμ t) _ ?_⟩
  intro x hx
  simp only [Set.Finite.coe_toFinset, Set.mem_iUnion]
  exact ⟨μ, hμ, t, hx⟩

/-! ### L0 and L1 -/

/-- **L0.** For a finite protocol class, FC1 ⇔ FC2. -/
theorem l0 {P : Set (Proc V)} (hP : P.Finite) : FC1 P ↔ FC2 P :=
  ⟨fun h K => hP.biUnion fun μ hμ => (Set.finite_Iic K).biUnion fun t _ => h μ hμ t, fc2_fc1⟩

/-- **L1 (rooted).** If every visible configuration is the root of some preparation in `P`,
then FC2, FC3 and (xv) coincide. -/
theorem l1_rooted {P : Set (Proc V)} (hroot : ∀ x : V, ∃ μ ∈ P, μ 0 x ≠ 0) :
    (FC2 P ↔ XV V) ∧ (FC3 P ↔ XV V) := by
  have h2 : FC2 P → XV V := fun h => by
    have hu : (Set.univ : Set V) ⊆ ⋃ μ ∈ P, ⋃ t ∈ Set.Iic 0, A μ t := by
      intro x _
      obtain ⟨μ, hμ, hx⟩ := hroot x
      simp only [Set.mem_iUnion]
      exact ⟨μ, hμ, 0, Set.mem_Iic.2 le_rfl, hx⟩
    exact Set.finite_univ_iff.1 ((h 0).subset hu)
  exact ⟨⟨h2, fun h => fc3_fc2 (xv_fc3 P h)⟩, ⟨fun h => h2 (fc3_fc2 h), xv_fc3 P⟩⟩

/-- **L1 (mixtures).** If every uniform mixture of finitely many point preparations is in `P`,
FC3e implies (xv). -/
theorem l1_mix [DecidableEq V] {P : Set (Proc V)}
    (hmix : ∀ s : Finset V, s.Nonempty → ∃ μ ∈ P, ∀ x, μ 0 x = if x ∈ s then (s.card : ℝ)⁻¹ else 0)
    (h : FC3e P) : XV V := by
  classical
  obtain ⟨C, hC⟩ := h
  by_contra hfin
  have : Infinite V := not_finite_iff_infinite.1 hfin
  obtain ⟨s, hs⟩ := Infinite.exists_subset_card_eq V (⌈Real.exp C⌉₊ + 1)
  have hsn : s.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨μ, hμ, hμ0⟩ := hmix s hsn
  have hcard : (0 : ℝ) < s.card := by exact_mod_cast Finset.card_pos.2 hsn
  have hz : ∀ x ∉ s, negMulLog (μ 0 x) = 0 := fun x hx => by simp [hμ0, hx]
  have hent : ent (μ 0) = Real.log s.card := by
    unfold ent; rw [tsum_eq_sum hz]
    rw [Finset.sum_congr rfl (fun x hx => by rw [hμ0 x, if_pos hx])]
    simp only [Finset.sum_const, nsmul_eq_mul, Real.negMulLog, Real.log_inv]
    field_simp
  have hle := (hC μ hμ 0).2
  rw [hent, hs] at hle
  have : Real.exp C < ((⌈Real.exp C⌉₊ + 1 : ℕ) : ℝ) := by
    push_cast; linarith [Nat.le_ceil (Real.exp C)]
  have := Real.log_lt_log (Real.exp_pos C) this
  rw [Real.log_exp] at this
  linarith

end Menu

/-! ## 2. Point masses and the witnesses S1-S4 -/

section Witness

/-- The point mass at `n`. -/
def pt {V : Type*} [DecidableEq V] (n : V) : V → ℝ := fun x => if x = n then 1 else 0

theorem pt_support {V : Type*} [DecidableEq V] (n : V) : Function.support (pt n) = {n} := by
  ext x; simp [pt]

theorem pt_ent {V : Type*} [DecidableEq V] (n : V) :
    Summable (fun x => negMulLog (pt n x)) ∧ ent (pt n) = 0 := by
  have h0 : ∀ x, negMulLog (pt n x) = 0 := fun x => by
    unfold pt; split_ifs <;> simp
  exact ⟨by simp [h0], by unfold ent; simp [h0]⟩

/-- A class of point-mass processes satisfies FC1 and FC3e. -/
theorem pts_fc1_fc3e {V : Type*} [DecidableEq V] {P : Set (Proc V)}
    (hP : ∀ μ ∈ P, ∀ t, ∃ n, μ t = pt n) : FC1 P ∧ FC3e P := by
  refine ⟨fun μ hμ t => ?_, ⟨0, fun μ hμ t => ?_⟩⟩
  · obtain ⟨n, hn⟩ := hP μ hμ t
    unfold A; rw [hn, pt_support]; exact Set.finite_singleton n
  · obtain ⟨n, hn⟩ := hP μ hμ t
    rw [hn]; exact ⟨(pt_ent n).1, (pt_ent n).2.le⟩

/-- **S1**: `V = ℕ`, `F = id`, `P = {δ_n}`. FC1 without FC2. -/
def S1 : Set (Proc ℕ) := {μ | ∃ n, μ = fun _ => pt n}

theorem s1 : FC1 S1 ∧ ¬ FC2 S1 := by
  refine ⟨(pts_fc1_fc3e (by rintro μ ⟨n, rfl⟩ t; exact ⟨n, rfl⟩)).1, fun h => ?_⟩
  have : Finite ℕ := ((l1_rooted (P := S1) (fun x => ⟨_, ⟨x, rfl⟩, by simp [pt]⟩)).1).1 h
  exact not_finite ℕ

/-- **S2**: the counter `n ↦ n+1` from `δ_0`. FC2 without FC3. -/
def S2 : Set (Proc ℕ) := {fun t => pt t}

theorem s2 : FC2 S2 ∧ ¬ FC3 S2 := by
  constructor
  · intro K
    refine (Set.finite_Iic K).subset ?_
    intro x hx
    simp only [S2, Set.mem_singleton_iff, Set.mem_iUnion, A] at hx
    obtain ⟨μ, rfl, t, ht, hx⟩ := hx
    simp only [pt_support, Set.mem_singleton_iff] at hx
    exact hx ▸ ht
  · intro h
    apply Set.infinite_univ (α := ℕ)
    refine h.subset fun x _ => ?_
    simp only [S2, Set.mem_iUnion, Set.mem_singleton_iff]
    exact ⟨_, rfl, x, by simp [A, pt_support]⟩

/-- **S3**: `V = ℕ`, `F = id`, `P = {δ_0}`. FC3 without (xv). -/
def S3 : Set (Proc ℕ) := {fun _ => pt 0}

theorem s3 : FC3 S3 ∧ ¬ XV ℕ := by
  refine ⟨(Set.finite_singleton (0 : ℕ)).subset ?_, fun h => by
    have : Finite ℕ := h; exact not_finite ℕ⟩
  intro x hx
  simp only [S3, Set.mem_singleton_iff, Set.mem_iUnion, A] at hx
  obtain ⟨μ, rfl, t, hx⟩ := hx
  simpa [pt_support] using hx

/-- `negMulLog (1/2)^m = m (1/2)^m log 2`. -/
theorem nml_half_pow (m : ℕ) :
    negMulLog ((1 / 2 : ℝ) ^ m) = (m : ℝ) * (1 / 2) ^ m * Real.log 2 := by
  simp only [Real.negMulLog, Real.log_pow, one_div, Real.log_inv]; ring

/-- The geometric law `2^-(n+1)`. -/
noncomputable def geom : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ (n + 1)

theorem geom_law : IsLaw geom := by
  refine ⟨fun n => by unfold geom; positivity, ?_⟩
  have := (hasSum_geometric_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).mul_left
    (1 / 2)
  have hf : geom = fun i => 1 / 2 * (1 / 2 : ℝ) ^ i := by
    funext n; simp only [geom, pow_succ]; ring
  have e : (1 : ℝ) = 1 / 2 * (1 - 1 / 2)⁻¹ := by norm_num
  rw [hf]; rwa [← e] at this

/-- The entropy of the geometric law is `2 log 2` nats, that is, 2 bits. -/
theorem geom_ent : HasSum (fun n => negMulLog (geom n)) (2 * Real.log 2) := by
  have h1 := hasSum_coe_mul_geometric_of_norm_lt_one (𝕜 := ℝ) (r := 1 / 2) (by norm_num)
  have h2 := hasSum_geometric_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)
  have := ((h1.add h2).mul_left (1 / 2 * Real.log 2))
  have hf : (fun n => negMulLog (geom n)) =
      fun i : ℕ => 1 / 2 * Real.log 2 * ((i : ℝ) * (1 / 2) ^ i + (1 / 2) ^ i) := by
    funext n; simp only [geom, nml_half_pow]; push_cast; ring
  have e : 2 * Real.log 2 = 1 / 2 * Real.log 2 * (1 / 2 / (1 - 1 / 2) ^ 2 + (1 - 1 / 2)⁻¹) := by
    norm_num; ring
  rw [hf, e]; exact this

/-- **S4**: `V = ℕ`, `F = id`, the geometric law. FC3e without FC1. -/
def S4 : Set (Proc ℕ) := {fun _ => geom}

theorem s4 : FC3e S4 ∧ ¬ FC1 S4 := by
  refine ⟨⟨2 * Real.log 2, fun μ hμ t => ?_⟩, fun h => ?_⟩
  · rw [Set.mem_singleton_iff.1 hμ]
    exact ⟨geom_ent.summable, by unfold ent; rw [geom_ent.tsum_eq]⟩
  · have := h _ rfl 0
    apply Set.infinite_univ (α := ℕ)
    refine this.subset fun n _ => ?_
    simp only [A, Function.mem_support, geom]; positivity

end Witness

/-! ## 3. T1: the stochastic-inverse lemma off a finite carrier -/

section T1

/-- A row-stochastic kernel on an arbitrary carrier: nonnegative rows summing to one. -/
def RowStoch {ι : Type*} (M : ι → ι → ℝ) : Prop := ∀ i, (∀ j, 0 ≤ M i j) ∧ HasSum (M i) 1

/-- The shift `P(n, n+1) = 1`, the transition matrix of the counter S2. -/
def shiftP : ℕ → ℕ → ℝ := fun i j => if j = i + 1 then 1 else 0

/-- `Q(0,0) = Q(n+1,n) = 1`. -/
def shiftQ : ℕ → ℕ → ℝ := fun i j => if i = j + 1 ∨ (i = 0 ∧ j = 0) then 1 else 0

/-- **T1, one-sided form, countermodel.** On `ℕ`, `P` and `Q` are stochastic, `PQ = I`, and `P` is
not a permutation matrix. -/
theorem t1_one_sided_fails :
    RowStoch shiftP ∧ RowStoch shiftQ ∧
      (∀ i j, ∑' k, shiftP i k * shiftQ k j = if i = j then 1 else 0) ∧
      ¬ ∃ σ : Equiv.Perm ℕ, ∀ i j, shiftP i j = if σ i = j then 1 else 0 := by
  refine ⟨fun i => ⟨fun j => by unfold shiftP; split_ifs <;> norm_num, ?_⟩,
    fun i => ⟨fun j => by unfold shiftQ; split_ifs <;> norm_num, ?_⟩, fun i j => ?_, ?_⟩
  · convert hasSum_ite_eq (i + 1) (1 : ℝ) using 1
    funext j; simp [shiftP]
  · rcases i with _ | n
    · convert hasSum_ite_eq 0 (1 : ℝ) using 1
      funext j; simp [shiftQ]
    · convert hasSum_ite_eq n (1 : ℝ) using 1
      funext j; by_cases h : j = n
      · subst h; simp [shiftQ]
      · simp [shiftQ, h, Ne.symm h]
  · rw [tsum_eq_single (i + 1) (fun k hk => by simp [shiftP, hk])]
    simp [shiftP, shiftQ]
  · rintro ⟨σ, hσ⟩
    have := hσ (σ.symm 0) 0
    simp [shiftP] at this

/-- The rooted class of the shift: from each `δ_n`, the point mass at `n + t`. -/
def shiftRooted : Set (Proc ℕ) := {μ | ∃ n, μ = fun t => pt (n + t)}

/-- The shift's rooted class satisfies FC1 and FC3e and fails FC2 (by L1). -/
theorem shiftRooted_menu : FC1 shiftRooted ∧ FC3e shiftRooted ∧ ¬ FC2 shiftRooted := by
  have h := pts_fc1_fc3e (P := shiftRooted) (by rintro μ ⟨n, rfl⟩ t; exact ⟨n + t, rfl⟩)
  refine ⟨h.1, h.2, fun h2 => ?_⟩
  have : Finite ℕ :=
    ((l1_rooted (P := shiftRooted) (fun x => ⟨_, ⟨x, rfl⟩, by simp [pt]⟩)).1).1 h2
  exact not_finite ℕ

/-- A point-mass row: `b i = 1` and `b` a probability vector force `b = e_i`. -/
theorem point_of_one {ι : Type*} [DecidableEq ι] {b : ι → ℝ} (hb : ∀ j, 0 ≤ b j)
    (hs : HasSum b 1) {i : ι} (hi : b i = 1) (j : ι) : b j = if i = j then 1 else 0 := by
  split_ifs with h
  · exact h ▸ hi
  · have := sum_le_hasSum {i, j} (fun x _ => hb x) hs
    rw [Finset.sum_pair h, hi] at this
    linarith [hb j]

/-- A mixture of probability rows that puts mass one on `i` uses only rows equal to `e_i`. -/
theorem mix_point {ι : Type*} {w : ι → ℝ} {B : ι → ι → ℝ} (hw : ∀ k, 0 ≤ w k)
    (hws : HasSum w 1) (hB : RowStoch B) {i : ι} (hi : ∑' k, w k * B k i = 1) :
    ∀ k, w k ≠ 0 → B k i = 1 := by
  have hle : ∀ k, B k i ≤ 1 := fun k => by
    classical
    have := sum_le_hasSum {i} (fun x _ => (hB k).1 x) (hB k).2
    simpa using this
  have hf : Summable fun k => w k * B k i :=
    Summable.of_nonneg_of_le (fun k => mul_nonneg (hw k) ((hB k).1 i))
      (fun k => by nlinarith [hw k, hle k]) hws.summable
  have hd : HasSum (fun k => w k - w k * B k i) 0 := by
    have := hws.sub (hi ▸ hf.hasSum); simpa using this
  have h0 := (hasSum_zero_iff_of_nonneg (fun k => by nlinarith [hw k, hle k])).1 hd
  intro k hk
  have := congrFun h0 k
  simp only [Pi.zero_apply] at this
  have : w k * (1 - B k i) = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h
  · exact absurd h hk
  · linarith

/-- **T1, two-sided form, on any carrier.** Stochastic `A`, `B` with `AB = I` and `BA = I` (as
absolutely convergent sums) make `A` a permutation matrix. No finiteness condition is used. -/
theorem t1_two_sided {ι : Type*} [DecidableEq ι] {A B : ι → ι → ℝ} (hA : RowStoch A)
    (hB : RowStoch B) (hAB : ∀ i j, ∑' k, A i k * B k j = if i = j then 1 else 0)
    (hBA : ∀ k l, ∑' j, B k j * A j l = if k = l then 1 else 0) :
    ∃ σ : Equiv.Perm ι, ∀ i j, A i j = if σ i = j then 1 else 0 := by
  -- rows of `B` used by row `i` of `A` are `e_i`
  have hBrow : ∀ i k, A i k ≠ 0 → ∀ j, B k j = if i = j then 1 else 0 := fun i k hk =>
    point_of_one (hB k).1 (hB k).2
      (mix_point (hA i).1 (hA i).2 hB (by simpa using hAB i i) k hk)
  -- every row of `A` has a nonzero entry
  have hex : ∀ i, ∃ k, A i k ≠ 0 := fun i => by
    by_contra h; push Not at h
    have := (hA i).2; rw [show A i = 0 from funext h] at this
    exact zero_ne_one (hasSum_zero.unique this)
  choose σ hσ using hex
  have hrow : ∀ i j, A i j = if σ i = j then 1 else 0 := fun i l => by
    have := hBA (σ i) l
    rw [tsum_eq_single i (fun j hj => by rw [hBrow i (σ i) (hσ i) j, if_neg (Ne.symm hj)]; simp),
      hBrow i (σ i) (hσ i) i, if_pos rfl, one_mul] at this
    exact this
  have hinj : Function.Injective σ := fun i i' h => by
    have h1 := hBrow i (σ i) (hσ i) i
    have h2 := hBrow i' (σ i') (hσ i') i
    rw [← h] at h2; rw [if_pos rfl] at h1
    by_contra hne; rw [if_neg (Ne.symm hne), h1] at h2; exact one_ne_zero h2
  have hsurj : Function.Surjective σ := fun l => by
    by_contra h; push Not at h
    have := hBA l l
    rw [if_pos rfl] at this
    have hz : ∀ j, B l j * A j l = 0 := fun j => by rw [hrow j l, if_neg (h j)]; simp
    simp [hz] at this
  exact ⟨Equiv.ofBijective σ ⟨hinj, hsurj⟩, fun i j => hrow i j⟩

/-- **Control (Fintype specialization).** On a finite carrier the two-sided theorem gives the
kernel lemma's conclusion `A = σ.permMatrix ℝ`. -/
theorem t1_two_sided_fintype {n : Type*} [Fintype n] [DecidableEq n] {A B : Matrix n n ℝ}
    (hA : A ∈ Matrix.rowStochastic ℝ n) (hB : B ∈ Matrix.rowStochastic ℝ n)
    (hAB : A * B = 1) (hBA : B * A = 1) : ∃ σ : Equiv.Perm n, A = σ.permMatrix ℝ := by
  have rs : ∀ {M : Matrix n n ℝ}, M ∈ Matrix.rowStochastic ℝ n → RowStoch (fun i j => M i j) :=
    fun hM i => ⟨fun j => (Matrix.mem_rowStochastic_iff_sum.1 hM).1 i j,
      (Matrix.mem_rowStochastic_iff_sum.1 hM).2 i ▸ hasSum_fintype _⟩
  obtain ⟨σ, hσ⟩ := t1_two_sided (rs hA) (rs hB)
    (fun i j => by rw [tsum_fintype, ← Matrix.mul_apply, hAB, Matrix.one_apply])
    (fun i j => by rw [tsum_fintype, ← Matrix.mul_apply, hBA, Matrix.one_apply])
  refine ⟨σ, ?_⟩
  ext i j
  rw [hσ i j]
  change _ = (σ.toPEquiv.toMatrix : Matrix n n ℝ) i j
  rw [PEquiv.toMatrix_apply]; simp

end T1

/-! ## 4. T4: the finite-horizon equivalence for one law -/

section T4

open OIBridge.Equivalence

/-- **T4 under FC1, by restriction.** A trajectory law on any carrier whose support lies in
`W^(K+1)` for a finite `W` (under FC1, `W` is the union of the supports of `X_0, ..., X_K`) is the
extension by zero of a law on `Traj W K`, and that law is in (S), (D) and (Q_fb). -/
theorem t4_restrict {V : Type} [DecidableEq V] {K : ℕ} (P : (Fin (K + 1) → V) → ℝ) (W : Finset V)
    (hP0 : ∀ τ, 0 ≤ P τ) (hP1 : HasSum P 1) (hsupp : ∀ τ, P τ ≠ 0 → ∀ k, τ k ∈ W) :
    let PW : Traj W K → ℝ := fun σ => P (fun k => (σ k : V))
    (Stochastic PW ∧ RevRealizable PW ∧ QfbRealizable PW) ∧
      ∀ τ, P τ = if h : ∀ k, τ k ∈ W then PW (fun k => ⟨τ k, h k⟩) else 0 := by
  classical
  intro PW
  let e : Traj W K → (Fin (K + 1) → V) := fun σ k => (σ k : V)
  have he : Function.Injective e := fun σ σ' h => funext fun k =>
    Subtype.ext (congrFun h k)
  have hrange : ∀ τ ∉ Set.range e, P τ = 0 := fun τ hτ => by
    by_contra h
    exact hτ ⟨fun k => ⟨τ k, hsupp τ h k⟩, rfl⟩
  have hW : HasSum PW 1 := (he.hasSum_iff hrange).2 hP1
  have hS : Stochastic PW := ⟨fun σ => hP0 _, (hasSum_fintype PW).unique hW⟩
  have hall := finite_horizon_equivalence PW
  refine ⟨⟨hS, hall.1.1 hS, hall.2.2.2 hS⟩, fun τ => ?_⟩
  split_ifs with h
  · rfl
  · by_contra hne
    exact h (hsupp τ hne)

/-- A finite carrier read out into any visible carrier gives a law of finite support. -/
theorem finite_readout_support {Ω V : Type*} [Fintype Ω] [DecidableEq V] (w : Ω → ℝ) (r : Ω → V) :
    Function.support (fun v => ∑ ω ∈ Finset.univ.filter (fun ω => r ω = v), w ω) ⊆
      Set.range r := by
  intro v hv
  by_contra h
  apply hv
  refine Finset.sum_eq_zero fun ω hω => ?_
  exact absurd ⟨ω, (Finset.mem_filter.1 hω).2⟩ h

/-- **T4 countermodel under FC3e (S4 at `K = 0`).** No finite carrier with a readout into `ℕ`,
which (D) and (Q_fb) both are at `K = 0`, reproduces the geometric law. -/
theorem t4_fails_fc3e {Ω : Type*} [Fintype Ω] (w : Ω → ℝ) (r : Ω → ℕ) :
    ¬ ∀ n, ∑ ω ∈ Finset.univ.filter (fun ω => r ω = n), w ω = geom n := by
  intro h
  apply Set.infinite_univ (α := ℕ)
  refine ((Set.finite_range r).subset (finite_readout_support w r)).subset fun n _ => ?_
  simp only [Function.mem_support, h n, geom]; positivity

end T4

/-! ## 5. T6a and T6b: the rooted classification -/

section T6

open OIBridge.CausalReadback OIBridge.RootedClassification

universe u

/-- **T6a (horizon-restricted rooted realization).** On a finite visible carrier, every rooted
family with the identity at the root and stochastic maps at every time is reproduced up to any
finite horizon `K` by one finite realization. The period of `P_per` is not needed at any finite
horizon. -/
theorem t6a_horizon {V : Type u} [Fintype V] [DecidableEq V] (Γ : ℕ → Matrix V V ℝ)
    (h0 : Γ 0 = 1) (hst : ∀ t, IsRowStochastic (Γ t)) (K : ℕ) :
    ∃ (H : Type u) (_ : Fintype H) (R : RootedRealization V H), ∀ t ≤ K, rootedMap R t = Γ t := by
  let Γ' : ℕ → Matrix V V ℝ := fun t => Γ (t % (K + 1))
  have hper : PPer Γ' := ⟨by simp [Γ', h0], fun t => hst _,
    ⟨K + 1, Nat.succ_pos K, fun t => by simp [Γ', Nat.add_mod_right]⟩⟩
  obtain ⟨H, hH, R, hR⟩ := (finiteRootedRealizable_iff_pper Γ').2 hper
  exact ⟨H, hH, R, fun t ht => by rw [hR t]; simp [Γ', Nat.mod_eq_of_lt (Nat.lt_succ_of_le ht)]⟩

/-- Each row of a rooted map has at most `|H|` points in its support. -/
theorem rootedMap_row_support {V H : Type*} [DecidableEq V] [Fintype H]
    (R : RootedRealization V H) (t : ℕ) (a : V) :
    Function.support (rootedMap R t a) ⊆
      ↑(Finset.univ.image fun h : H => (((⇑R.step)^[t]) (a, h)).1) := by
  intro j hj
  by_contra hn
  apply hj
  simp only [rootedMap]
  refine Finset.sum_eq_zero fun h _ => ?_
  rw [if_neg]
  intro he
  exact hn (by simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ]; exact ⟨h, he⟩)

/-- The truncated geometric row on `{0, ..., n}`. -/
noncomputable def tg (n j : ℕ) : ℝ :=
  if j < n then (1 / 2 : ℝ) ^ (j + 1) else if j = n then (1 / 2 : ℝ) ^ n else 0

theorem tg_support (n : ℕ) : Function.support (tg n) = ↑(Finset.range (n + 1)) := by
  ext j
  simp only [Function.mem_support, tg, Finset.coe_range, Set.mem_Iio]
  split_ifs with h1 h2 <;> first | (constructor <;> intro <;> first | positivity | omega) |
    (simp; omega)

theorem sum_half (n : ℕ) :
    ∑ j ∈ Finset.range n, ((j : ℝ) + 1) * (1 / 2) ^ (j + 1) = 2 - (n + 2) * (1 / 2) ^ n := by
  induction n with
  | zero => norm_num
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

theorem geom_partial (n : ℕ) :
    ∑ j ∈ Finset.range n, (1 / 2 : ℝ) ^ (j + 1) = 1 - (1 / 2) ^ n := by
  induction n with
  | zero => norm_num
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring

theorem tg_law (n : ℕ) : IsLaw (tg n) := by
  have hz : ∀ j ∉ Finset.range (n + 1), tg n j = 0 := fun j hj => by
    by_contra h; exact hj (by simpa [tg_support] using (Function.mem_support.2 h))
  refine ⟨fun j => by unfold tg; split_ifs <;> positivity, ?_⟩
  have hh : HasSum (tg n) (∑ j ∈ Finset.range (n + 1), tg n j) := hasSum_sum_of_ne_finset_zero hz
  have hv : ∑ j ∈ Finset.range (n + 1), tg n j = 1 := by
    rw [Finset.sum_range_succ, Finset.sum_congr rfl (fun j hj => by
      rw [tg, if_pos (Finset.mem_range.1 hj)]), geom_partial]
    simp [tg]
  exact hv ▸ hh

theorem tg_ent (n : ℕ) :
    Summable (fun j => negMulLog (tg n j)) ∧ ent (tg n) ≤ 2 * Real.log 2 := by
  have hz : ∀ j ∉ Finset.range (n + 1), negMulLog (tg n j) = 0 := fun j hj => by
    have : tg n j = 0 := by
      by_contra h; exact hj (by simpa [tg_support] using (Function.mem_support.2 h))
    simp [this]
  refine ⟨summable_of_ne_finset_zero hz, ?_⟩
  unfold ent
  rw [tsum_eq_sum hz, Finset.sum_range_succ, Finset.sum_congr rfl (fun j hj => by
    rw [tg, if_pos (Finset.mem_range.1 hj), nml_half_pow])]
  simp only [tg, lt_irrefl, if_false, if_true, nml_half_pow]
  have hs := sum_half n
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hp : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
  have : ∑ j ∈ Finset.range n, ((j + 1 : ℕ) : ℝ) * (1 / 2) ^ (j + 1) * Real.log 2 =
      (2 - (n + 2) * (1 / 2) ^ n) * Real.log 2 := by
    rw [← hs, Finset.sum_mul]; push_cast; rfl
  rw [this]; nlinarith

/-- The rooted family of the T6a countermodel: identity at the root, the truncated geometric row
`tg a` from root `a` at every later time. -/
noncomputable def Γtg : ℕ → ℕ → ℕ → ℝ := fun t a => if t = 0 then pt a else tg a

/-- Its rooted class: one process per root. -/
def tgRooted : Set (Proc ℕ) := {μ | ∃ a, μ = fun t => Γtg t a}

/-- **T6a countermodel.** The class satisfies FC1 and FC3e, fails FC2, and no finite hidden
carrier reproduces the family even at horizon `1`. -/
theorem t6a_fails_fc1_fc3e :
    FC1 tgRooted ∧ FC3e tgRooted ∧ ¬ FC2 tgRooted ∧
      ∀ (H : Type) [Fintype H] (R : RootedRealization ℕ H), ¬ ∀ t ≤ 1, rootedMap R t = Γtg t := by
  refine ⟨fun μ hμ t => ?_, ⟨2 * Real.log 2, fun μ hμ t => ?_⟩, fun h2 => ?_, ?_⟩
  · obtain ⟨a, rfl⟩ := hμ
    by_cases ht : t = 0
    · simp only [A, Γtg, if_pos ht, pt_support]; exact Set.finite_singleton a
    · simp only [A, Γtg, if_neg ht, tg_support]; exact Finset.finite_toSet _
  · obtain ⟨a, rfl⟩ := hμ
    by_cases ht : t = 0
    · simp only [Γtg, if_pos ht]
      exact ⟨(pt_ent a).1, (pt_ent a).2 ▸ by positivity⟩
    · simp only [Γtg, if_neg ht]; exact tg_ent a
  · have : Finite ℕ := ((l1_rooted (P := tgRooted)
      (fun x => ⟨_, ⟨x, rfl⟩, by simp [Γtg, pt]⟩)).1).1 h2
    exact not_finite ℕ
  · intro H _ R hR
    have hsub := rootedMap_row_support R 1 (Fintype.card H)
    rw [hR 1 le_rfl] at hsub
    simp only [Γtg, one_ne_zero, if_false, tg_support] at hsub
    have := Finset.card_le_card (Finset.coe_subset.1 hsub)
    rw [Finset.card_range] at this
    have := this.trans Finset.card_image_le
    simp at this

/-- The counter on `ℤ` with a one-point hidden carrier. -/
def ctr : RootedRealization ℤ Unit where
  step := (Equiv.addRight (1 : ℤ)).prodCongr (Equiv.refl Unit)
  prior := fun _ => 1
  prior_nonneg := fun _ => zero_le_one
  prior_sum := by simp

theorem ctr_iter (t : ℕ) (a : ℤ) (u : Unit) : ((⇑ctr.step)^[t]) (a, u) = (a + t, u) := by
  induction t with
  | zero => simp
  | succ t ih =>
      rw [Function.iterate_succ_apply', ih]
      simp [ctr]; ring

theorem ctr_map (t : ℕ) (a j : ℤ) : rootedMap ctr t a j = if a + t = j then 1 else 0 := by
  simp [rootedMap, ctr_iter]; rfl

/-- **T6b countermodel.** On the infinite carrier `ℤ`, a realization with a one-point hidden
carrier has no visible period: realizability does not imply `P_per` without (xv). -/
theorem t6b_fails : ¬ PeriodicFamily (fun t => rootedMap ctr t) := by
  rintro ⟨M, hM, hper⟩
  have := congrFun (congrFun (hper 0) 0) 0
  simp only [ctr_map, Nat.cast_zero, add_zero, zero_add, if_true] at this
  rw [if_neg (by exact_mod_cast hM.ne')] at this
  exact zero_ne_one this

/-- Its rooted class is point masses: FC1 and FC3e hold; FC2 fails by L1. -/
theorem ctr_menu :
    FC1 {μ : Proc ℤ | ∃ a, μ = fun t => rootedMap ctr t a} ∧
      FC3e {μ : Proc ℤ | ∃ a, μ = fun t => rootedMap ctr t a} ∧
      ¬ FC2 {μ : Proc ℤ | ∃ a, μ = fun t => rootedMap ctr t a} := by
  have hpt : ∀ a t, rootedMap ctr t a = pt (a + t) := fun a t => by
    funext j; rw [ctr_map]; simp [pt, eq_comm]
  have h := pts_fc1_fc3e (P := {μ : Proc ℤ | ∃ a, μ = fun t => rootedMap ctr t a})
    (by rintro μ ⟨a, rfl⟩ t; exact ⟨a + t, hpt a t⟩)
  refine ⟨h.1, h.2, fun h2 => ?_⟩
  have : Finite ℤ := ((l1_rooted (P := {μ : Proc ℤ | ∃ a, μ = fun t => rootedMap ctr t a})
    (fun x => ⟨_, ⟨x, rfl⟩, by simp [ctr_map]⟩)).1).1 h2
  exact not_finite ℤ

/-- **Control.** One root of the counter (S2's kernel form on `ℤ`) satisfies FC2. -/
theorem ctr_root_fc2 : FC2 ({fun t => rootedMap ctr t 0} : Set (Proc ℤ)) := by
  intro K
  refine ((Finset.range (K + 1)).image (fun n : ℕ => (n : ℤ))).finite_toSet.subset ?_
  intro x hx
  simp only [Set.mem_singleton_iff, Set.mem_iUnion, A, Function.mem_support] at hx
  obtain ⟨μ, rfl, t, ht, hx⟩ := hx
  change rootedMap ctr t 0 x ≠ 0 at hx
  rw [ctr_map, zero_add] at hx
  have hx : (t : ℤ) = x := by by_contra h; exact hx (if_neg h)
  simp only [Finset.coe_image, Finset.coe_range, Set.mem_image, Set.mem_Iio]
  exact ⟨t, Nat.lt_succ_of_le ht, hx⟩

end T6

/-! ## 6. Controls -/

section Controls

/-- **Control K2.** On a finite carrier the kernel lemma gives the same conclusion from one side;
the two-sided theorem's specialization `t1_two_sided_fintype` agrees with it. -/
theorem t1_kernel_agrees {n : Type*} [Fintype n] [DecidableEq n] {A B : Matrix n n ℝ}
    (hA : A ∈ Matrix.rowStochastic ℝ n) (hB : B ∈ Matrix.rowStochastic ℝ n) (hAB : A * B = 1) :
    ∃ σ : Equiv.Perm n, A = σ.permMatrix ℝ :=
  OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse hA hB (Or.inl hAB)

/-- **Control K4.** On a finite carrier the support hypothesis of `t4_restrict` holds with
`W = univ`. -/
theorem t4_restrict_univ {V : Type} [Fintype V] [DecidableEq V] {K : ℕ}
    (P : (Fin (K + 1) → V) → ℝ) (hP0 : ∀ τ, 0 ≤ P τ) (hP1 : ∑ τ, P τ = 1) :
    OIBridge.Equivalence.RevRealizable (fun σ : OIBridge.Equivalence.Traj (Finset.univ : Finset V) K =>
      P (fun k => (σ k : V))) :=
  (t4_restrict P Finset.univ hP0 (hP1 ▸ hasSum_fintype P) (fun _ _ _ => Finset.mem_univ _)).1.2.1

end Controls

end FinCapMin

/-! ## Kernel statements reused (plan §3), and what every proof rests on -/

#check @OIBridge.Equivalence.finite_horizon_equivalence
#check @OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse
#check @OIBridge.HiddenMemory.capacity_floor
#check @OIBridge.C3.c3_necessity
#check @OIBridge.RootedClassification.rootedMap_periodic
#check @OIBridge.RootedClassification.finiteRootedRealizable_iff_pper
#check @OIBridge.RootedClassification.pper_of_finiteRootedRealizable

#print axioms OIBridge.Equivalence.finite_horizon_equivalence
#print axioms OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse
#print axioms OIBridge.HiddenMemory.capacity_floor
#print axioms OIBridge.C3.c3_necessity
#print axioms OIBridge.RootedClassification.rootedMap_periodic
#print axioms OIBridge.RootedClassification.finiteRootedRealizable_iff_pper
#print axioms OIBridge.RootedClassification.pper_of_finiteRootedRealizable
#print axioms FinCapMin.xv_fc3
#print axioms FinCapMin.fc3_fc2
#print axioms FinCapMin.fc2_fc1
#print axioms FinCapMin.ent_le_of_support
#print axioms FinCapMin.fc3_fc3e
#print axioms FinCapMin.l0
#print axioms FinCapMin.l1_rooted
#print axioms FinCapMin.l1_mix
#print axioms FinCapMin.pt_ent
#print axioms FinCapMin.pts_fc1_fc3e
#print axioms FinCapMin.s1
#print axioms FinCapMin.s2
#print axioms FinCapMin.s3
#print axioms FinCapMin.geom_law
#print axioms FinCapMin.geom_ent
#print axioms FinCapMin.s4
#print axioms FinCapMin.t1_one_sided_fails
#print axioms FinCapMin.shiftRooted_menu
#print axioms FinCapMin.point_of_one
#print axioms FinCapMin.mix_point
#print axioms FinCapMin.t1_two_sided
#print axioms FinCapMin.t1_two_sided_fintype
#print axioms FinCapMin.t4_restrict
#print axioms FinCapMin.finite_readout_support
#print axioms FinCapMin.t4_fails_fc3e
#print axioms FinCapMin.t6a_horizon
#print axioms FinCapMin.rootedMap_row_support
#print axioms FinCapMin.tg_law
#print axioms FinCapMin.tg_ent
#print axioms FinCapMin.t6a_fails_fc1_fc3e
#print axioms FinCapMin.ctr_map
#print axioms FinCapMin.t6b_fails
#print axioms FinCapMin.ctr_menu
#print axioms FinCapMin.ctr_root_fc2
#print axioms FinCapMin.t1_kernel_agrees
#print axioms FinCapMin.t4_restrict_univ
