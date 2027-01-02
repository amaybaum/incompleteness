import Mathlib

/-!
# OI's unrounded law from `2d` numbers per cell

Cells: any commutative group `G` with chosen unit steps `u i`, `i : Fin d` (the net `ℤ^d`, or a
torus with any sides).  Each cell holds one number per link `l = (i, s)`: direction `i`, sign `s`.
One tick: first a move inside each cell, then every number crosses its link.
-/

open Finset Function

namespace SixNumbers

/-- The `2d` links of a cell: direction and sign. -/
abbrev Link (d : ℕ) := Fin d × Bool

variable {d : ℕ} {G : Type*} [AddCommGroup G]

/-- The same link seen from its other end. -/
def opp (l : Link d) : Link d := (l.1, !l.2)

lemma opp_opp (l : Link d) : opp (opp l) = l := by simp [opp]

/-- `opp` as a permutation. -/
def oppE : Equiv.Perm (Link d) := ⟨opp, opp, opp_opp, opp_opp⟩

/-- The step along a link: `+u i` or `-u i`. -/
def hop (u : Fin d → G) (l : Link d) : G := if l.2 then u l.1 else -u l.1

lemma hop_opp (u : Fin d → G) (l : Link d) : hop u (opp l) = -hop u l := by
  rcases l with ⟨i, s⟩; cases s <;> simp [hop, opp]

/-- Every number crosses its link. -/
def cross {R : Type*} (u : Fin d → G) (b : G → Link d → R) : G → Link d → R :=
  fun n l => b (n + hop u l) (opp l)

lemma cross_back {R : Type*} (u : Fin d → G) (b : G → Link d → R) (n : G) (l : Link d) :
    cross u b (n + hop u l) (opp l) = b n l := by
  simp [cross, hop_opp, opp_opp]

lemma cross_cross {R : Type*} (u : Fin d → G) (b : G → Link d → R) : cross u (cross u b) = b :=
  funext fun n => funext fun l => cross_back u b n l

/-- One tick: the cell move `f` in every cell, then the crossing. -/
def tick {R : Type*} (u : Fin d → G) (f : (Link d → R) → (Link d → R)) (a : G → Link d → R) :
    G → Link d → R := cross u fun n => f (a n)

/-! ### Part 3: any permutation of the cell contents that keeps the sum of squares -/

/-- For any one-to-one and onto cell move the tick is one-to-one and onto. -/
theorem tick_bijective {R : Type*} (u : Fin d → G) (π : Equiv.Perm (Link d → R)) :
    Bijective (tick u π) := by
  refine bijective_iff_has_inverse.2 ⟨fun a n => π.symm (cross u a n), fun a => ?_, fun a => ?_⟩
  · funext n
    show π.symm (cross u (cross u fun n => π (a n)) n) = a n
    rw [cross_cross]; exact π.symm_apply_apply _
  · show cross u (fun n => π (π.symm (cross u a n))) = a
    simp only [Equiv.apply_symm_apply]
    exact cross_cross u a

section energy
variable {R : Type*} [CommRing R]

/-- The energy of a cell. -/
def en (x : Link d → R) : R := ∑ l, x l ^ 2

/-- Finite nets (tori): the tick keeps the total sum of squares. -/
theorem energy_kept [Fintype G] (u : Fin d → G) (f : (Link d → R) → (Link d → R))
    (hf : ∀ x, en (f x) = en x) (a : G → Link d → R) :
    ∑ n, en (tick u f a n) = ∑ n, en (a n) := by
  calc ∑ n, en (tick u f a n) = ∑ l : Link d, ∑ n, f (a (n + hop u l)) (opp l) ^ 2 :=
        Finset.sum_comm
    _ = ∑ l : Link d, ∑ n, f (a n) (opp l) ^ 2 := sum_congr rfl fun l _ =>
        Equiv.sum_comp (Equiv.addRight (hop u l)) fun n => f (a n) (opp l) ^ 2
    _ = ∑ l : Link d, ∑ n, f (a n) l ^ 2 :=
        Equiv.sum_comp oppE fun l => ∑ n, f (a n) l ^ 2
    _ = ∑ n, en (f (a n)) := Finset.sum_comm
    _ = _ := sum_congr rfl fun n _ => hf _

/-- Any net, states that vanish outside finitely many cells: the tick keeps that property and the
total sum of squares (a sum with finitely many non-zero terms). -/
theorem energy_kept_finite_support (u : Fin d → G) (f : (Link d → R) → (Link d → R))
    (hf : ∀ x, en (f x) = en x) (h0 : f 0 = 0) (a : G → Link d → R) (ha : (support a).Finite) :
    (support (tick u f a)).Finite ∧ ∑ᶠ n, en (tick u f a n) = ∑ᶠ n, en (a n) := by
  have hz : ∀ n, n ∉ support a → f (a n) = 0 := fun n hn => by rw [notMem_support.1 hn, h0]
  have h1 : ∀ l l' : Link d, (support fun n => f (a (n + hop u l)) l' ^ 2).Finite := fun l l' => by
    refine (ha.preimage (add_left_injective (hop u l)).injOn).subset fun n hn => ?_
    by_contra hh
    exact hn (by simp [hz _ hh])
  have h2 : ∀ l : Link d, (support fun n => f (a n) l ^ 2).Finite := fun l =>
    ha.subset fun n hn => by
      by_contra hh
      exact hn (by simp [hz _ hh])
  constructor
  · refine (Set.finite_iUnion fun l : Link d =>
      ha.preimage (add_left_injective (hop u l)).injOn).subset fun n hn => ?_
    by_contra hh
    simp only [Set.mem_iUnion, Set.mem_preimage, not_exists] at hh
    refine hn (funext fun l => ?_)
    show f (a (n + hop u l)) (opp l) = 0
    rw [hz _ (hh l)]; rfl
  · calc ∑ᶠ n, en (tick u f a n) = ∑ l : Link d, ∑ᶠ n, f (a (n + hop u l)) (opp l) ^ 2 :=
          finsum_sum_comm univ (fun n l => f (a (n + hop u l)) (opp l) ^ 2) fun l _ => h1 l (opp l)
      _ = ∑ l : Link d, ∑ᶠ n, f (a n) (opp l) ^ 2 := sum_congr rfl fun l _ =>
          finsum_comp_equiv (Equiv.addRight (hop u l)) (f := fun n => f (a n) (opp l) ^ 2)
      _ = ∑ l : Link d, ∑ᶠ n, f (a n) l ^ 2 :=
          Equiv.sum_comp oppE fun l => ∑ᶠ n, f (a n) l ^ 2
      _ = ∑ᶠ n, en (f (a n)) :=
          (finsum_sum_comm univ (fun n l => f (a n) l ^ 2) fun l _ => h2 l).symm
      _ = _ := finsum_congr fun n => hf _

end energy

/-! ### Parts 1 and 2: the reflection -/

section reflection
variable {K : Type*} [Field K] [CharZero K] [NeZero d]

/-- The wave value of a cell: `(1/d)` times the sum of its `2d` numbers. -/
def wave (x : Link d → K) : K := (∑ l, x l) / d

/-- The cell move `b l = v - a l`. -/
def refl (x : Link d → K) : Link d → K := fun l => wave x - x l

omit [CharZero K] [NeZero d] in
lemma card_link (c : K) : ∑ _l : Link d, c = 2 * d * c := by
  rw [sum_const, card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool, nsmul_eq_mul]
  push_cast; ring

lemma sum_eq (x : Link d → K) : ∑ l, x l = d * wave x := by
  have : (d : K) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne d)
  unfold wave; field_simp

lemma sum_refl (x : Link d → K) : ∑ l, refl x l = d * wave x := by
  unfold refl; rw [sum_sub_distrib, card_link, sum_eq]; ring

lemma wave_refl (x : Link d → K) : wave (refl x) = wave x := by
  have : (d : K) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne d)
  rw [wave, sum_refl]; field_simp

/-- Doing the cell move twice changes nothing. -/
theorem refl_refl (x : Link d → K) : refl (refl x) = x := by
  funext l
  show wave (refl x) - (wave x - x l) = x l
  rw [wave_refl]; ring

/-- The cell move keeps the sum of squares. -/
theorem en_refl (x : Link d → K) : en (refl x) = en x := by
  have h : ∀ l, refl x l ^ 2 = wave x ^ 2 - 2 * wave x * x l + x l ^ 2 := fun l => by
    unfold refl; ring
  unfold en
  rw [sum_congr rfl fun l _ => h l, sum_add_distrib, sum_sub_distrib, card_link, ← mul_sum, sum_eq]
  ring

/-- The cell move as a permutation. -/
def reflE : Equiv.Perm (Link d → K) := ⟨refl, refl, refl_refl, refl_refl⟩

/-- The tick is one-to-one and onto. -/
theorem tick_refl_bijective (u : Fin d → G) : Bijective (tick u (refl (K := K))) :=
  tick_bijective u reflE

/-- On finite nets the tick keeps the total sum of squares. -/
theorem tick_refl_energy [Fintype G] (u : Fin d → G) (a : G → Link d → K) :
    ∑ n, en (tick u refl a n) = ∑ n, en (a n) := energy_kept u refl en_refl a

/-- **The wave law.** Two ticks in a row, any start `a`:
`v''(n) = (1/d) ∑ᵢ (v'(n + uᵢ) + v'(n - uᵢ)) - v(n)`. -/
theorem wave_law (u : Fin d → G) (a : G → Link d → K) (n : G) :
    wave (tick u refl (tick u refl a) n) =
      (∑ i, (wave (tick u refl a (n + u i)) + wave (tick u refl a (n - u i)))) / d
        - wave (a n) := by
  have hd : (d : K) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne d)
  have h : ∀ l : Link d, tick u refl (tick u refl a) n l
      = wave (tick u refl a (n + hop u l)) - refl (a n) l := fun l =>
    congrArg (wave (tick u refl a (n + hop u l)) - ·) (cross_back u (fun n => refl (a n)) n l)
  have h2 : ∑ l : Link d, wave (tick u refl a (n + hop u l)) =
      ∑ i, (wave (tick u refl a (n + u i)) + wave (tick u refl a (n - u i))) := by
    rw [Fintype.sum_prod_type]
    refine sum_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]
  rw [wave, sum_congr rfl fun l _ => h l, sum_sub_distrib, sum_refl, h2]
  field_simp

/-- On finite nets these runs keep the plain total of `v`.  So there they give only those solutions
of the wave law whose total is the same at the first two times. -/
theorem total_wave_kept [Fintype G] (u : Fin d → G) (a : G → Link d → K) :
    ∑ n, wave (tick u refl a n) = ∑ n, wave (a n) := by
  unfold wave
  rw [← sum_div, ← sum_div]
  congr 1
  calc ∑ n, ∑ l, tick u refl a n l = ∑ l : Link d, ∑ n, refl (a (n + hop u l)) (opp l) :=
        Finset.sum_comm
    _ = ∑ l : Link d, ∑ n, refl (a n) (opp l) := sum_congr rfl fun l _ =>
        Equiv.sum_comp (Equiv.addRight (hop u l)) fun n => refl (a n) (opp l)
    _ = ∑ l : Link d, ∑ n, refl (a n) l := Equiv.sum_comp oppE fun l => ∑ n, refl (a n) l
    _ = ∑ n, ∑ l, refl (a n) l := Finset.sum_comm
    _ = _ := sum_congr rfl fun n _ => by rw [sum_refl, sum_eq]

end reflection

/-- **OI's unrounded rule** on `ℤ³`, for every run of the tick with six real numbers per cell:
`v(t+2) = (1/3)·(sum of v(t+1) over the six neighbours) - v(t)`. -/
theorem OI_unrounded_rule (a : ℕ → (Fin 3 → ℤ) → Link 3 → ℝ)
    (ha : ∀ t, a (t + 1) = tick (fun i => Pi.single i 1) refl (a t)) (t : ℕ) (n : Fin 3 → ℤ) :
    wave (a (t + 2) n) = (∑ i, (wave (a (t + 1) (n + Pi.single i 1))
      + wave (a (t + 1) (n - Pi.single i 1)))) / 3 - wave (a t n) := by
  rw [ha (t + 1), ha t]
  exact_mod_cast wave_law (K := ℝ) (fun i => Pi.single i 1) (a t) n

/-! ### A whole-number cell move -/

section whole
variable [NeZero d]

/-- Whole numbers: the reflection where `d` divides the sum, minus elsewhere. -/
def wmove (x : Link d → ℤ) : Link d → ℤ :=
  if (d : ℤ) ∣ ∑ l, x l then fun l => (∑ l, x l) / d - x l else -x

omit [NeZero d] in
lemma wmove_pos {x : Link d → ℤ} {k : ℤ} (hd : (d : ℤ) ≠ 0) (h : ∑ l, x l = d * k) :
    wmove x = fun l => k - x l := by
  unfold wmove
  rw [if_pos (Dvd.intro k h.symm), h, Int.mul_ediv_cancel_left _ hd]

omit [NeZero d] in
lemma sum_shift {x : Link d → ℤ} {k : ℤ} (h : ∑ l, x l = d * k) : ∑ l, (k - x l) = d * k := by
  rw [sum_sub_distrib, h]; simp [Finset.sum_const, Fintype.card_prod]; ring

theorem wmove_wmove (x : Link d → ℤ) : wmove (wmove x) = x := by
  have hd : (d : ℤ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne d)
  by_cases h : (d : ℤ) ∣ ∑ l, x l
  · obtain ⟨k, hk⟩ := h
    rw [wmove_pos hd hk, wmove_pos hd (sum_shift hk)]
    funext l; ring
  · have h1 : wmove x = -x := if_neg h
    have h2 : ¬ (d : ℤ) ∣ ∑ l, (-x) l := by simpa [Finset.sum_neg_distrib] using h
    rw [h1, wmove, if_neg h2, neg_neg]

theorem en_wmove (x : Link d → ℤ) : en (wmove x) = en x := by
  have hd : (d : ℤ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne d)
  by_cases h : (d : ℤ) ∣ ∑ l, x l
  · obtain ⟨k, hk⟩ := h
    rw [wmove_pos hd hk]
    have e : ∀ l, (k - x l) ^ 2 = k * (k - x l) - k * x l + x l ^ 2 := fun l => by ring
    unfold en
    rw [sum_congr rfl fun l _ => e l, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum,
      sum_shift hk, hk]
    ring
  · have h1 : wmove x = -x := if_neg h
    rw [h1]; simp [en]

/-- **A whole-number version exists.** There is a permutation `π` of the whole-number cell contents
that equals `v - a` whenever `v = (1/d) ∑ a` is whole; its tick is one-to-one and onto on every net
and keeps the total sum of squares, a non-negative whole number, on every finite net and for
states that vanish outside finitely many cells.
Nothing is said about how closely its runs follow the wave law. -/
theorem whole_number_version (d : ℕ) [NeZero d] : ∃ π : Equiv.Perm (Link d → ℤ),
    (∀ (x : Link d → ℤ) (k : ℤ), ∑ l, x l = (d : ℤ) * k → π x = fun l => k - x l) ∧
    ∀ (G : Type) [AddCommGroup G] (u : Fin d → G), Bijective (tick u π) ∧
      (∀ [Fintype G] (a : G → Link d → ℤ),
        ∑ n, en (tick u π a n) = ∑ n, en (a n) ∧ 0 ≤ ∑ n, en (a n)) ∧
      ∀ a : G → Link d → ℤ, (support a).Finite → (support (tick u π a)).Finite ∧
        ∑ᶠ n, en (tick u π a n) = ∑ᶠ n, en (a n) := by
  refine ⟨⟨wmove, wmove, wmove_wmove, wmove_wmove⟩, fun x k h =>
    wmove_pos (Nat.cast_ne_zero.2 (NeZero.ne d)) h, fun G _ u => ⟨tick_bijective u _, ?_, fun a ha =>
      energy_kept_finite_support u _ en_wmove ?_ a ha⟩⟩
  swap
  · exact (wmove_pos (k := 0) (Nat.cast_ne_zero.2 (NeZero.ne d)) (by simp)).trans (by funext l; simp)
  intro _ a
  exact ⟨energy_kept u _ en_wmove a, sum_nonneg fun n _ => sum_nonneg fun l _ => sq_nonneg _⟩

/-- The whole-number move is neither the identity nor minus: in three dimensions it takes
one unit on each of the three plus links to one unit on each of the three minus links. -/
theorem wmove_example : wmove (d := 3) (fun l => if l.2 then 1 else 0)
    = fun l => if l.2 then 0 else 1 := by
  rw [wmove_pos (d := 3) (k := 1) (by norm_num) (by decide)]
  funext ⟨i, s⟩; cases s <;> simp

end whole

end SixNumbers

#print axioms SixNumbers.tick_bijective
#print axioms SixNumbers.energy_kept
#print axioms SixNumbers.energy_kept_finite_support
#print axioms SixNumbers.refl_refl
#print axioms SixNumbers.en_refl
#print axioms SixNumbers.tick_refl_bijective
#print axioms SixNumbers.tick_refl_energy
#print axioms SixNumbers.wave_law
#print axioms SixNumbers.total_wave_kept
#print axioms SixNumbers.OI_unrounded_rule
#print axioms SixNumbers.whole_number_version
#print axioms SixNumbers.wmove_example
