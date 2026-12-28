import Mathlib

/-!
# Finitely many values: no vanishing non-zero price for local changes

Formal version of statement P1 of packet A.  Cells form an abelian group `V` (for example `ℤ^d`),
each cell has a state in a finite set `S`.
-/

open Filter Topology

noncomputable section

namespace GravityPriceGap

variable {V S ι M : Type*} [AddCommGroup V] [AddCommGroup M]

/-- A sum over the cells of `Λ` of terms of finite range: the term at `x` reads the states at
`x + v`, `v ∈ R`, and applies the function of its kind.  `Λ` and `kind` encode the body, its size
and its shape; the functions `h i` are the same for all bodies. -/
def total (R : Finset V) (h : ι → (R → S) → M) (Λ : Finset V) (kind : V → ι) (σ : V → S) : M :=
  ∑ x ∈ Λ, h (kind x) fun v => σ (x + v)

/-- All changes of the total under moves that alter cells only inside a translate of the fixed
finite set `D`, over all bodies `Λ, kind`, all states and all places `x₀`. -/
def localChanges (R D : Finset V) (h : ι → (R → S) → M) : Set M :=
  {m | ∃ (Λ : Finset V) (kind : V → ι) (σ σ' : V → S) (x₀ : V),
    (∀ y, y - x₀ ∉ D → σ' y = σ y) ∧ m = total R h Λ kind σ' - total R h Λ kind σ}

/-- **P1 (a), finiteness.**  With finitely many states and finitely many kinds of terms, local
moves of fixed extent change the total by one of finitely many values, over all bodies of all
sizes together.  `M` is any abelian group, for example `ℝ × ℝ` for the pair (energy, area).
Not stated: anything about moves whose extent grows with the body. -/
theorem finite_localChanges [Finite S] [Finite ι] (R D : Finset V) (h : ι → (R → S) → M) :
    (localChanges R D h).Finite := by
  classical
  set N : Finset V := (D ×ˢ R).image fun p => p.1 - p.2 with hN
  let g : (N → Option (ι × (R → S) × (R → S))) → M := fun code =>
    ∑ w : N, (code w).elim 0 fun t => h t.1 t.2.2 - h t.1 t.2.1
  refine (Set.finite_range g).subset ?_
  rintro m ⟨Λ, kind, σ, σ', x₀, hloc, rfl⟩
  set δ : V → M := fun x =>
    h (kind x) (fun v => σ' (x + v)) - h (kind x) (fun v => σ (x + v)) with hδ
  have hzero : ∀ x, x - x₀ ∉ N → δ x = 0 := by
    intro x hx
    have : (fun v : R => σ' (x + v)) = fun v : R => σ (x + v) := by
      funext v
      refine hloc _ fun hD => hx ?_
      exact Finset.mem_image.2 ⟨(x + v - x₀, v), Finset.mem_product.2 ⟨hD, v.2⟩, by
        simp only; abel⟩
    simp [hδ, this]
  refine ⟨fun w => if x₀ + w ∈ Λ then
    some (kind (x₀ + w), (fun v => σ (x₀ + w + v)), fun v => σ' (x₀ + w + v)) else none, ?_⟩
  have e1 : total R h Λ kind σ' - total R h Λ kind σ = ∑ x ∈ Λ, δ x := by
    simp [total, hδ, Finset.sum_sub_distrib]
  have e2 : ∑ w ∈ N, (if x₀ + w ∈ Λ then δ (x₀ + w) else 0) = ∑ x ∈ Λ, δ x := by
    rw [← Finset.sum_image (s := N) (g := fun w => x₀ + w)
      (f := fun x => if x ∈ Λ then δ x else 0) (fun a _ b _ hab => add_left_cancel hab),
      Finset.sum_ite_mem]
    refine Finset.sum_subset Finset.inter_subset_right fun x hx hx' => hzero x fun hxN => ?_
    exact hx' (Finset.mem_inter.2 ⟨Finset.mem_image.2 ⟨x - x₀, hxN, by abel⟩, hx⟩)
  rw [e1, ← e2, ← Finset.sum_coe_sort]
  refine Finset.sum_congr rfl fun w _ => ?_
  by_cases hw : x₀ + (w : V) ∈ Λ <;> simp [hw, hδ]

/-- A finite set of pairs has a gap in the first and a bound in the second component. -/
lemma exists_gap {F : Set (ℝ × ℝ)} (hF : F.Finite) :
    ∃ d₀ > 0, ∃ a₀ > 0, ∀ p ∈ F, (p.1 = 0 ∨ d₀ ≤ |p.1|) ∧ |p.2| ≤ a₀ := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨1, one_pos, 1, one_pos, by simp⟩
  | @insert q F _ _ ih =>
    obtain ⟨d, hd, a, ha, H⟩ := ih
    refine ⟨if q.1 = 0 then d else min d |q.1|, ?_, max a |q.2|, lt_max_of_lt_left ha, ?_⟩
    · split_ifs with hq
      · exact hd
      · exact lt_min hd (abs_pos.2 hq)
    · intro p hp
      rcases Set.mem_insert_iff.1 hp with rfl | hp
      · refine ⟨?_, le_max_right _ _⟩
        by_cases hq : p.1 = 0
        · exact Or.inl hq
        · right; rw [if_neg hq]; exact min_le_right _ _
      · refine ⟨(H p hp).1.imp_right fun h => ?_, (H p hp).2.trans (le_max_left _ _)⟩
        split_ifs
        · exact h
        · exact (min_le_left _ _).trans h

/-- Relative error of the law `dE = K κ dA` for the pair `p = (dE, dA)`. -/
def relErr (K κ : ℝ) (p : ℝ × ℝ) : ℝ := |p.1 - K * κ * p.2| / |K * κ * p.2|

/-- **P1 (a) and (b).**  `h` gives the pair (energy term, area term).  There are `d₀, a₀ > 0`,
the same for all bodies (cell set and kinds of terms stay fixed during a move), with: every local
change has `dE = 0` or `|dE| ≥ d₀`, and `|dA| ≤ a₀`;
and as soon as `K κ a₀ < d₀/2`, every local change with `dA ≠ 0` misses the law `dE = K κ dA`
by a relative error of exactly 1 (when `dE = 0`) or more than 1.
Not stated: anything about averages over many cells or moves whose extent grows. -/
theorem price_gap [Finite S] [Finite ι] (R D : Finset V) (h : ι → (R → S) → ℝ × ℝ) :
    ∃ d₀ > 0, ∃ a₀ > 0,
      (∀ p ∈ localChanges R D h, (p.1 = 0 ∨ d₀ ≤ |p.1|) ∧ |p.2| ≤ a₀) ∧
      ∀ K κ : ℝ, 0 < K → 0 < κ → K * κ * a₀ < d₀ / 2 →
        ∀ p ∈ localChanges R D h, p.2 ≠ 0 →
          (p.1 = 0 ∧ relErr K κ p = 1) ∨ (p.1 ≠ 0 ∧ 1 < relErr K κ p) := by
  obtain ⟨d, hd, a, ha, H⟩ := exists_gap (finite_localChanges R D h)
  refine ⟨d, hd, a, ha, H, fun K κ hK hκ hs p hp hp2 => ?_⟩
  have hKκ : 0 < K * κ := mul_pos hK hκ
  have ht : 0 < |K * κ * p.2| := abs_pos.2 (mul_ne_zero hKκ.ne' hp2)
  by_cases h0 : p.1 = 0
  · left
    refine ⟨h0, ?_⟩
    rw [relErr, h0, zero_sub, abs_neg, div_self ht.ne']
  · right
    refine ⟨h0, ?_⟩
    have h1 := (H p hp).1.resolve_left h0
    have h2 : |K * κ * p.2| < d / 2 := by
      rw [abs_mul, abs_of_pos hKκ]
      exact (mul_le_mul_of_nonneg_left (H p hp).2 hKκ.le).trans_lt hs
    have h3 := abs_sub_abs_le_abs_sub p.1 (K * κ * p.2)
    rw [relErr, lt_div_iff₀ ht]
    linarith

/-- **P1 (b) as a limit.**  Along any sequence of bodies and local changes with `dA ≠ 0` and
`κₙ → 0`, the relative error of `dE = K κₙ dA` is at least 1 for all large `n`; in particular the
law fails for all large `n`. -/
theorem law_fails [Finite S] [Finite ι] (R D : Finset V) (h : ι → (R → S) → ℝ × ℝ)
    {K : ℝ} (hK : 0 < K) {κ : ℕ → ℝ} (hκ : ∀ n, 0 < κ n) (hlim : Tendsto κ atTop (𝓝 0))
    {p : ℕ → ℝ × ℝ} (hp : ∀ n, p n ∈ localChanges R D h) (hA : ∀ n, (p n).2 ≠ 0) :
    ∀ᶠ n in atTop, 1 ≤ relErr K (κ n) (p n) ∧ (p n).1 ≠ K * κ n * (p n).2 := by
  obtain ⟨d, hd, a, ha, _, H⟩ := price_gap R D h
  have hl : Tendsto (fun n => K * κ n * a) atTop (𝓝 0) := by
    simpa using (hlim.const_mul K).mul_const a
  filter_upwards [hl.eventually_lt_const (half_pos hd)] with n hn
  have h1 : 1 ≤ relErr K (κ n) (p n) := by
    rcases H K (κ n) hK (hκ n) hn (p n) (hp n) (hA n) with h | h
    · exact h.2.ge
    · exact h.2.le
  refine ⟨h1, fun he => ?_⟩
  rw [relErr, he] at h1
  norm_num at h1

/-- **No small non-zero prices.**  If the prices `dE/dA` of local changes tend to 0, they are
exactly 0 from some point on. -/
theorem price_eventually_zero [Finite S] [Finite ι] (R D : Finset V) (h : ι → (R → S) → ℝ × ℝ)
    {p : ℕ → ℝ × ℝ} (hp : ∀ n, p n ∈ localChanges R D h) (hA : ∀ n, (p n).2 ≠ 0)
    (hlim : Tendsto (fun n => (p n).1 / (p n).2) atTop (𝓝 0)) :
    ∀ᶠ n in atTop, (p n).1 = 0 := by
  obtain ⟨d, hd, a, ha, H, _⟩ := price_gap R D h
  have hl := hlim.abs
  rw [abs_zero] at hl
  filter_upwards [hl.eventually_lt_const (div_pos hd ha)] with n hn
  by_contra h0
  have h1 := (H _ (hp n)).1.resolve_left h0
  have h2 : 0 < |(p n).2| := abs_pos.2 (hA n)
  rw [abs_div, div_lt_div_iff₀ h2 ha] at hn
  nlinarith [(H _ (hp n)).2]

/-- **Charged moves.**  `h` gives (energy, area, charge).  Take at each `n` one horizon with rate
`κₙ → 0` and any potential `Φₙ`, and two local changes with equal charge but different area.
Then for all large `n` they do not both obey `dE = K κₙ dA + Φₙ dQ`. -/
theorem charged_law_fails [Finite S] [Finite ι] (R D : Finset V)
    (h : ι → (R → S) → ℝ × ℝ × ℝ)
    {K : ℝ} (hK : 0 < K) {κ Φ : ℕ → ℝ} (hκ : ∀ n, 0 < κ n) (hlim : Tendsto κ atTop (𝓝 0))
    {p q : ℕ → ℝ × ℝ × ℝ} (hp : ∀ n, p n ∈ localChanges R D h)
    (hq : ∀ n, q n ∈ localChanges R D h) (hA : ∀ n, (p n).2.1 ≠ (q n).2.1)
    (hQ : ∀ n, (p n).2.2 = (q n).2.2) :
    ∀ᶠ n in atTop, ¬ ((p n).1 = K * κ n * (p n).2.1 + Φ n * (p n).2.2 ∧
      (q n).1 = K * κ n * (q n).2.1 + Φ n * (q n).2.2) := by
  have hF := finite_localChanges R D h
  obtain ⟨d, hd, a, ha, H⟩ := exists_gap ((hF.prod hF).image
    fun z : (ℝ × ℝ × ℝ) × (ℝ × ℝ × ℝ) => (z.1.1 - z.2.1, z.1.2.1 - z.2.2.1))
  have hl : Tendsto (fun n => K * κ n * a) atTop (𝓝 0) := by
    simpa using (hlim.const_mul K).mul_const a
  filter_upwards [hl.eventually_lt_const hd] with n hn
  rintro ⟨e1, e2⟩
  obtain ⟨g1, g2⟩ := H _ ⟨(p n, q n), ⟨hp n, hq n⟩, rfl⟩
  simp only at g1 g2
  have hKκ : 0 < K * κ n := mul_pos hK (hκ n)
  have e : (p n).1 - (q n).1 = K * κ n * ((p n).2.1 - (q n).2.1) := by
    rw [e1, e2, hQ n]; ring
  have hne : (p n).1 - (q n).1 ≠ 0 := by
    rw [e]; exact mul_ne_zero hKκ.ne' (sub_ne_zero.2 (hA n))
  have g3 := g1.resolve_left hne
  rw [e, abs_mul, abs_of_pos hKκ] at g3
  linarith [mul_le_mul_of_nonneg_left g2 hKκ.le]

/-! ### P1 (c): transfers of any extent -/

/-- **P1 (c), with the hypothesis it needs.**  Suppose all energy terms are integer multiples of
one unit `u > 0`.  Then any change of state, of any extent, with `dE ≠ 0` that obeys
`dE = K κ dA` changes the area by at least `u/(K κ)`.
Without a common unit the bound fails: see `large_moves_can_be_cheap`. -/
theorem contacts_lower_bound (R : Finset V) (h : ι → (R → S) → ℝ × ℝ) {u : ℝ} (hu : 0 < u)
    (hunit : ∀ i s, ∃ z : ℤ, (h i s).1 = z * u) (Λ : Finset V) (kind : V → ι) (σ σ' : V → S)
    {K κ : ℝ} (hK : 0 < K) (hκ : 0 < κ) {p : ℝ × ℝ}
    (hp : p = total R h Λ kind σ' - total R h Λ kind σ) (hE : p.1 ≠ 0)
    (hlaw : p.1 = K * κ * p.2) : u / (K * κ) ≤ |p.2| := by
  choose z hz using hunit
  have ht : ∀ τ : V → S, (total R h Λ kind τ).1
      = ((∑ x ∈ Λ, z (kind x) fun v => τ (x + v) : ℤ) : ℝ) * u := by
    intro τ
    simp [total, Prod.fst_sum, hz, Finset.sum_mul]
  have hKκ : 0 < K * κ := mul_pos hK hκ
  obtain ⟨m, hm⟩ : ∃ m : ℤ, p.1 = m * u := by
    refine ⟨(∑ x ∈ Λ, z (kind x) fun v => σ' (x + v))
      - ∑ x ∈ Λ, z (kind x) fun v => σ (x + v), ?_⟩
    rw [hp, Prod.fst_sub, ht, ht, Int.cast_sub, sub_mul]
  have hm0 : m ≠ 0 := by rintro rfl; exact hE (by simpa using hm)
  have h1 : (1:ℝ) ≤ |(m:ℝ)| := by exact_mod_cast Int.one_le_abs hm0
  have h2 : u ≤ |p.1| := by
    rw [hm, abs_mul, abs_of_pos hu]; nlinarith
  rw [hlaw, abs_mul, abs_of_pos hKκ] at h2
  rw [div_le_iff₀ hKκ]; linarith

/-- Five states with (energy, area) `(0,0), (√2,0), (-1,0), (0,1), (0,-1)`. -/
def cheap : Fin 5 → ℝ × ℝ := ![(0, 0), (√2, 0), (-1, 0), (0, 1), (0, -1)]

/-- **P1 (c) fails as written for moves of unbounded extent.**  In this model with five states per
cell and single-cell terms there are, for every `ε > 0`, a finite body and a change of state that
obeys `dE = K κ dA` with `K = 1`, `0 < κ < ε`, `dE ≠ 0`, and yet `|dA| = 1`: the net area change
need not grow like `1/κ`.
Not stated: that few cells change (here their number grows). -/
theorem large_moves_can_be_cheap (ε : ℝ) (hε : 0 < ε) :
    ∃ (Λ : Finset ℤ) (σ σ' : ℤ → Fin 5) (κ : ℝ) (p : ℝ × ℝ),
      p = total ({0} : Finset ℤ) (fun (_ : Unit) s => cheap (s ⟨0, by simp⟩)) Λ (fun _ => ()) σ'
        - total ({0} : Finset ℤ) (fun (_ : Unit) s => cheap (s ⟨0, by simp⟩)) Λ (fun _ => ()) σ ∧
      0 < κ ∧ κ < ε ∧ p.1 = 1 * κ * p.2 ∧ p.1 ≠ 0 ∧ |p.2| = 1 := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨j, k, hk, _, hjk⟩ := Real.exists_int_int_abs_mul_sub_le √2 (Nat.succ_pos n)
  have hb : |(k:ℝ) * √2 - j| < ε := by
    refine hjk.trans_lt (lt_of_le_of_lt ?_ hn)
    push_cast
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hj : 0 ≤ j := by
    by_contra hneg
    have h1 : (j:ℝ) ≤ -1 := by exact_mod_cast (show j ≤ -1 by omega)
    have h2 : (0:ℝ) < k := by exact_mod_cast hk
    have h3 : (1:ℝ) / (((n.succ : ℕ) : ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]; push_cast; linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
    have h4 : 0 < (k:ℝ) * √2 := by positivity
    have := (abs_le.1 hjk).2
    linarith
  have hx : (k:ℝ) * √2 - j ≠ 0 := by
    intro h0
    refine irrational_sqrt_two ⟨(j:ℚ) / k, ?_⟩
    have h2 : (k:ℝ) ≠ 0 := by exact_mod_cast hk.ne'
    push_cast
    rw [div_eq_iff h2]; linarith
  set x := (k:ℝ) * √2 - j with hxd
  have hsum : ∀ t : Fin 5, ∑ y ∈ Finset.Ico (-1:ℤ) (k + j),
      cheap (if y < 0 then t else if y < k then 1 else 2) = cheap t + (x, 0) := by
    intro t
    have s1 : ∑ y ∈ Finset.Ico (-1:ℤ) 0, cheap (if y < 0 then t else if y < k then 1 else 2)
        = cheap t := by
      rw [show Finset.Ico (-1:ℤ) 0 = {-1} by rfl]; simp
    have s2 : ∑ y ∈ Finset.Ico (0:ℤ) k, cheap (if y < 0 then t else if y < k then 1 else 2)
        = (k * √2, 0) := by
      rw [Finset.sum_congr rfl (g := fun _ => cheap 1) fun y hy => by
        have := Finset.mem_Ico.1 hy
        rw [if_neg (by omega), if_pos this.2]]
      have hc : ((k.toNat : ℕ) : ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk.le
      rw [Finset.sum_const, Int.card_Ico, sub_zero]
      ext <;> simp [cheap, hc]
    have s3 : ∑ y ∈ Finset.Ico (k:ℤ) (k + j),
        cheap (if y < 0 then t else if y < k then 1 else 2) = (-(j:ℝ), 0) := by
      rw [Finset.sum_congr rfl (g := fun _ => cheap 2) fun y hy => by
        have := Finset.mem_Ico.1 hy
        rw [if_neg (by omega), if_neg (by omega)]]
      have hc : ((j.toNat : ℕ) : ℝ) = j := by exact_mod_cast Int.toNat_of_nonneg hj
      rw [Finset.sum_const, Int.card_Ico, add_sub_cancel_left]
      ext <;> simp [cheap, hc]
    rw [← Finset.Ico_union_Ico_eq_Ico (show (-1:ℤ) ≤ 0 by norm_num) (show (0:ℤ) ≤ k + j by omega),
      Finset.sum_union (Finset.Ico_disjoint_Ico_consecutive _ _ _),
      ← Finset.Ico_union_Ico_eq_Ico hk.le (show k ≤ k + j by omega),
      Finset.sum_union (Finset.Ico_disjoint_Ico_consecutive _ _ _), s1, s2, s3]
    ext <;> simp [hxd]; ring
  have htot : ∀ t : Fin 5,
      total ({0} : Finset ℤ) (fun (_ : Unit) s => cheap (s ⟨0, by simp⟩))
        (Finset.Ico (-1:ℤ) (k + j)) (fun _ => ())
        (fun y => if y < 0 then t else if y < k then 1 else 2)
      - total ({0} : Finset ℤ) (fun (_ : Unit) s => cheap (s ⟨0, by simp⟩))
        (Finset.Ico (-1:ℤ) (k + j)) (fun _ => ()) (fun _ => 0) = cheap t + (x, 0) := by
    intro t
    rw [← hsum t]
    have z : cheap 0 = 0 := rfl
    simp [total, z]
  rcases lt_or_gt_of_ne hx with hneg | hpos
  · refine ⟨_, _, _, -x, _, (htot 4).symm, by linarith, ?_, ?_, ?_, ?_⟩
    · rwa [abs_of_neg hneg] at hb
    · simp [cheap]
    · simpa [cheap] using hx
    · simp [cheap]
  · refine ⟨_, _, _, x, _, (htot 3).symm, hpos, ?_, ?_, ?_, ?_⟩
    · rwa [abs_of_pos hpos] at hb
    · simp [cheap]
    · simpa [cheap] using hx
    · simp [cheap]

/-- **Non-vacuity.**  In the model where an occupied cell carries energy 1 and area 1, occupying
one cell is a local change with `dE = dA = 1`. -/
example : ((1, 1) : ℝ × ℝ) ∈ localChanges ({0} : Finset ℤ) {0}
    (fun (_ : Unit) (s : (({0} : Finset ℤ) → Bool)) =>
      if s ⟨0, by simp⟩ then ((1, 1) : ℝ × ℝ) else 0) := by
  refine ⟨{0}, fun _ => (), fun _ => false, fun y => decide (y = 0), 0, ?_, ?_⟩
  · intro y hy; simpa using hy
  · simp [total]

end GravityPriceGap

#print axioms GravityPriceGap.finite_localChanges
#print axioms GravityPriceGap.price_gap
#print axioms GravityPriceGap.law_fails
#print axioms GravityPriceGap.price_eventually_zero
#print axioms GravityPriceGap.charged_law_fails
#print axioms GravityPriceGap.contacts_lower_bound
#print axioms GravityPriceGap.large_moves_can_be_cheap
