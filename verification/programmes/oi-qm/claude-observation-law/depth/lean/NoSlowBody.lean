import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-!
# Exact energy and momentum in every cell forbid slow bodies

Setting. A cell holds one value for each direction `c` (a carrier) and a rest part. One tick: a cell
changes its content by *any* rule `G`, which may differ from cell to cell and from tick to tick. Then
every carrier moves to the next cell in its direction. The rest part stays.

Two sets of assumptions, either of which is enough.
* *Energy and momentum.* Every value has an energy `≥ 0`, zero only for the empty value. In every cell
  the rule keeps the total energy, and along one axis the momentum: the energy of the carriers in
  direction `c₀` minus the energy of the carriers in direction `c₁`.
* *Mass, current and square energy.* The values are whole numbers. In every cell the rule keeps their
  sum, the difference between directions `c₀` and `c₁`, and the sum of their squares. The rest part
  may carry mass and has an energy `≥ 0`, zero only if it is empty.

Result. Follow the front of the occupied region along `c₀`. Once it advances, it advances one cell at
every later tick. So a body whose extent along the axis stays bounded either never passes its first
front or moves at the full speed of one cell per tick for ever.

Not covered: rules by which a cell reads its neighbours (forces with a range), carriers that move in
other ways, and momentum that is conserved only on average.
-/

open Finset

namespace NoSlowBody

variable {D V A R : Type*} [Fintype D] [DecidableEq D] [AddCommGroup V] [Zero A] [Zero R]

/-- Content of a cell: carriers and a rest part. -/
abbrev Cell (D A R : Type*) := (D → A) × R

/-- Energy of a cell. -/
def en (e : A → ℝ) (r : R → ℝ) (a : Cell D A R) : ℝ := ∑ c, e (a.1 c) + r a.2

/-- One tick: rule in every cell, then motion of the carriers. -/
def step (δ : D → V) (G : V → Cell D A R → Cell D A R) (s : V → Cell D A R) : V → Cell D A R :=
  fun x => (fun c => (G (x - δ c) (s (x - δ c))).1 c, (G x (s x)).2)

/-- What is assumed of the rule in one cell. -/
structure Keeps (e : A → ℝ) (r : R → ℝ) (c₀ c₁ : D) (g : Cell D A R → Cell D A R) : Prop where
  energy : ∀ a, en e r (g a) = en e r a
  momentum : ∀ a, e ((g a).1 c₀) - e ((g a).1 c₁) = e (a.1 c₀) - e (a.1 c₁)

/-- All the later argument uses: an empty cell stays empty, and a lone carrier along `c₀` leaves at
least something along `c₀`. -/
structure Goes (c₀ : D) (g : Cell D A R → Cell D A R) : Prop where
  empty : g 0 = 0
  lone : ∀ a : Cell D A R, a.1 c₀ ≠ 0 → (∀ c, c ≠ c₀ → a.1 c = 0) → a.2 = 0 → (g a).1 c₀ ≠ 0

variable {e : A → ℝ} {r : R → ℝ} {c₀ c₁ : D}
  (he : ∀ a, 0 ≤ e a) (he0 : ∀ a, e a = 0 ↔ a = 0) (hr : ∀ a, 0 ≤ r a) (hr0 : ∀ a, r a = 0 ↔ a = 0)

omit [DecidableEq D] in
include he he0 hr hr0 in
/-- An empty cell stays empty. -/
lemma empty {g : Cell D A R → Cell D A R} (hg : Keeps e r c₀ c₁ g) : g 0 = 0 := by
  have h := hg.energy 0
  have h0 : en e r (0 : Cell D A R) = 0 := by simp [en, (he0 0).2 rfl, (hr0 0).2 rfl]
  rw [h0] at h
  have hs : 0 ≤ ∑ c, e ((g 0).1 c) := sum_nonneg fun c _ => he _
  have h1 : ∑ c, e ((g 0).1 c) = 0 := by unfold en at h; linarith [hr (g 0).2]
  have h2 : r (g 0).2 = 0 := by unfold en at h; linarith [hr (g 0).2]
  refine Prod.ext (funext fun c => ?_) ((hr0 _).1 h2)
  exact (he0 _).1 ((sum_eq_zero_iff_of_nonneg fun c _ => he _).1 h1 c (mem_univ c))

omit [DecidableEq D] in
include he he0 in
/-- **A lone carrier goes straight on.** It cannot turn back or stop: that would change the momentum. -/
lemma lone {g : Cell D A R → Cell D A R} (hg : Keeps e r c₀ c₁ g) (h01 : c₁ ≠ c₀)
    {a : Cell D A R} (hc : a.1 c₀ ≠ 0) (h0 : ∀ c, c ≠ c₀ → a.1 c = 0) : (g a).1 c₀ ≠ 0 := by
  intro h
  have hm := hg.momentum a
  rw [h, h0 c₁ h01, (he0 0).2 rfl] at hm
  have h1 := he ((g a).1 c₁)
  have h2 := he (a.1 c₀)
  exact hc ((he0 _).1 (by linarith))

omit [DecidableEq D] in
include he he0 hr hr0 in
/-- Exact energy and momentum in the cell are enough. -/
theorem goes_of_energy_momentum {g : Cell D A R → Cell D A R} (hg : Keeps e r c₀ c₁ g)
    (h01 : c₁ ≠ c₀) : Goes c₀ g :=
  ⟨empty he he0 hr hr0 hg, fun _ hc h0 _ => lone he he0 hg h01 hc h0⟩

/-- **Exact mass, current and square energy in the cell are enough.** `m` is the mass of the rest
part and `r` its energy. -/
theorem goes_of_mass_current_squares {m : R → ℤ} (hr : ∀ a, 0 ≤ r a) (hr0 : ∀ a, r a = 0 ↔ a = 0) (h01 : c₁ ≠ c₀)
    {g : Cell D ℤ R → Cell D ℤ R}
    (mass : ∀ a, ∑ c, (g a).1 c + m (g a).2 = ∑ c, a.1 c + m a.2)
    (current : ∀ a, (g a).1 c₀ - (g a).1 c₁ = a.1 c₀ - a.1 c₁)
    (squares : ∀ a, ∑ c, ((g a).1 c : ℝ) ^ 2 + r (g a).2 = ∑ c, (a.1 c : ℝ) ^ 2 + r a.2) :
    Goes c₀ g := by
  refine ⟨?_, fun a hc h0 h2 h => hc ?_⟩
  · have h := squares 0
    simp only [Prod.fst_zero, Pi.zero_apply, Prod.snd_zero, Int.cast_zero, (hr0 0).2 rfl, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sum_const_zero, add_zero] at h
    have hs : 0 ≤ ∑ c, ((g 0).1 c : ℝ) ^ 2 := sum_nonneg fun c _ => sq_nonneg _
    have h1 : ∑ c, ((g 0).1 c : ℝ) ^ 2 = 0 := by linarith [hr (g 0).2]
    refine Prod.ext (funext fun c => ?_) ((hr0 _).1 (by linarith [hr (g 0).2]))
    have := (sum_eq_zero_iff_of_nonneg fun c _ => sq_nonneg _).1 h1 c (mem_univ c)
    exact_mod_cast pow_eq_zero_iff (two_ne_zero) |>.1 this
  · have hcur := current a
    rw [h, h0 c₁ h01] at hcur
    have hsq := squares a
    have hsum : ∑ c, (a.1 c : ℝ) ^ 2 = (a.1 c₀ : ℝ) ^ 2 :=
      sum_eq_single c₀ (fun c _ hc' => by rw [h0 c hc']; simp) (by simp)
    rw [hsum, h2, (hr0 0).2 rfl, ← add_sum_erase univ _ (mem_univ c₁)] at hsq
    have h3 : ((g a).1 c₁ : ℝ) = -(a.1 c₀ : ℝ) := by
      have : (g a).1 c₁ = -a.1 c₀ := by omega
      rw [this]; push_cast; ring
    rw [h3] at hsq
    have h4 : 0 ≤ ∑ c ∈ univ.erase c₁, ((g a).1 c : ℝ) ^ 2 := sum_nonneg fun c _ => sq_nonneg _
    have h5 : ∑ c ∈ univ.erase c₁, ((g a).1 c : ℝ) ^ 2 = 0 := by nlinarith [hr (g a).2]
    have h6 : (g a).2 = 0 := (hr0 _).1 (by nlinarith [hr (g a).2])
    have h7 : ∀ c, c ≠ c₁ → (g a).1 c = 0 := fun c hc' => by
      have := (sum_eq_zero_iff_of_nonneg fun c _ => sq_nonneg _).1 h5 c
        (mem_erase.2 ⟨hc', mem_univ c⟩)
      exact_mod_cast pow_eq_zero_iff (two_ne_zero) |>.1 this
    have hma := mass a
    rw [h6, h2, sum_eq_single c₁ (fun c _ hc' => h7 c hc') (by simp),
      sum_eq_single c₀ (fun c _ hc' => h0 c hc') (by simp)] at hma
    omega

/-- The state after `t` ticks; the rule `G t` may change from tick to tick. -/
def run (δ : D → V) (G : ℕ → V → Cell D A R → Cell D A R) (s : V → Cell D A R) :
    ℕ → V → Cell D A R
  | 0 => s
  | t + 1 => step δ (G t) (run δ G s t)

variable {δ : D → V} {G : ℕ → V → Cell D A R → Cell D A R} (s : V → Cell D A R) (f : V →+ ℤ)

/-- **Once the front advances, it runs at full speed for ever.** `f` is the coordinate along `c₀`: it
grows by one along `c₀` and does not grow along any other direction. If all occupied cells lie at
`f ≤ M` at tick `t` and some cell at `f = M + 1` is occupied at tick `t + 1`, then at tick
`t + 1 + n` some cell at `f = M + 1 + n` is occupied, for every `n`. -/
theorem front_runs (hG : ∀ t x, Goes c₀ (G t x)) (f0 : f (δ c₀) = 1)
    (f1 : ∀ c, c ≠ c₀ → f (δ c) ≤ 0) {t : ℕ} {M : ℤ} (hM : ∀ x, M < f x → run δ G s t x = 0)
    {x : V} (hx : f x = M + 1) (hne : run δ G s (t + 1) x ≠ 0) (n : ℕ) :
    ∃ y, f y = M + 1 + n ∧ run δ G s (t + 1 + n) y ≠ 0 := by
  -- everything stays behind the running front
  have behind : ∀ n : ℕ, ∀ y, M + n < f y → run δ G s (t + n) y = 0 := by
    intro n
    induction n with
    | zero => intro y hy; exact hM y (by simpa using hy)
    | succ n ih =>
      intro y hy
      push_cast at hy
      have h1 : ∀ c, run δ G s (t + n) (y - δ c) = 0 := fun c => ih _ (by
        rw [map_sub]
        by_cases h : c = c₀
        · rw [h, f0]; omega
        · have := f1 c h; omega)
      show step δ (G (t + n)) (run δ G s (t + n)) y = 0
      unfold step
      simp only [h1, ih y (by omega), (hG _ _).empty]
  -- a cell on the front holds only a carrier along `c₀`
  have only : ∀ n : ℕ, ∀ y, f y = M + 1 + n → ∀ c, c ≠ c₀ → (run δ G s (t + (n + 1)) y).1 c = 0 := by
    intro n y hy c hc
    show (G (t + n) (y - δ c) (run δ G s (t + n) (y - δ c))).1 c = 0
    rw [behind n (y - δ c) (by rw [map_sub]; have := f1 c hc; omega), (hG _ _).empty]
    rfl
  have rest : ∀ n : ℕ, ∀ y, f y = M + 1 + n → (run δ G s (t + (n + 1)) y).2 = 0 := by
    intro n y hy
    show (G (t + n) y (run δ G s (t + n) y)).2 = 0
    rw [behind n y (by omega), (hG _ _).empty]
    rfl
  have key : ∀ n : ℕ, ∃ y, f y = M + 1 + n ∧ (run δ G s (t + (n + 1)) y).1 c₀ ≠ 0 := by
    intro n
    induction n with
    | zero =>
      refine ⟨x, by simpa using hx, fun h => hne (Prod.ext (funext fun c => ?_) ?_)⟩
      · by_cases hc : c = c₀
        · rw [hc]; exact h
        · exact only 0 x (by simpa using hx) c hc
      · exact rest 0 x (by simpa using hx)
    | succ n ih =>
      obtain ⟨y, hy, hyc⟩ := ih
      refine ⟨y + δ c₀, by rw [map_add, f0, hy]; push_cast; ring, ?_⟩
      show (G (t + (n + 1)) (y + δ c₀ - δ c₀) (run δ G s (t + (n + 1)) (y + δ c₀ - δ c₀))).1 c₀ ≠ 0
      rw [add_sub_cancel_right]
      exact (hG _ _).lone _ hyc (only n y hy) (rest n y hy)
  obtain ⟨y, hy, h⟩ := key n
  exact ⟨y, hy, fun h' => h (by rw [show t + (n + 1) = t + 1 + n by ring, h']; rfl)⟩

/-- **No slow bodies.** Let the extent of the occupied region along the axis stay below `W`. Then
either the region never passes the line `f = M` that bounds it at the start, or from some tick `t` on
it moves at full speed: at tick `t + n` every occupied cell has `f > M + n - W`. -/
theorem no_slow_body (hG : ∀ t x, Goes c₀ (G t x)) (f0 : f (δ c₀) = 1)
    (f1 : ∀ c, c ≠ c₀ → f (δ c) ≤ 0) {M W : ℤ} (hM : ∀ x, M < f x → s x = 0)
    (hW : ∀ t x y, run δ G s t x ≠ 0 → run δ G s t y ≠ 0 → f x - f y < W) :
    (∀ t x, M < f x → run δ G s t x = 0) ∨
      ∃ t, ∀ n : ℕ, ∀ y, run δ G s (t + n) y ≠ 0 → M + n - W < f y := by
  by_cases h : ∀ t x, M < f x → run δ G s t x = 0
  · exact Or.inl h
  · right
    push Not at h
    classical
    have hex : ∃ t, ∃ x, M < f x ∧ run δ G s t x ≠ 0 := h
    let t := Nat.find hex
    obtain ⟨x, hx, hne⟩ := Nat.find_spec hex
    have ht : t ≠ 0 := fun h0 => by
      have : run δ G s 0 x ≠ 0 := by
        have := hne; rwa [show Nat.find hex = 0 from h0] at this
      exact this (hM x hx)
    obtain ⟨t', ht'⟩ := Nat.exists_eq_succ_of_ne_zero ht
    have hbefore : ∀ y, M < f y → run δ G s t' y = 0 := fun y hy => by
      by_contra hc
      exact Nat.find_min hex (show t' < Nat.find hex by
        show t' < t; rw [ht']; exact Nat.lt_succ_self _) ⟨y, hy, hc⟩
    have hne' : run δ G s (t' + 1) x ≠ 0 := by
      have := hne; rwa [show Nat.find hex = t' + 1 from ht'] at this
    have hx1 : f x = M + 1 := by
      by_contra hc
      apply hne'
      show step δ (G t') (run δ G s t') x = 0
      have h1 : ∀ c, run δ G s t' (x - δ c) = 0 := fun c => hbefore _ (by
        rw [map_sub]
        by_cases h : c = c₀
        · rw [h, f0]; omega
        · have := f1 c h; omega)
      unfold step
      simp only [h1, hbefore x hx, (hG _ _).empty]
    refine ⟨t' + 1, fun n y hy => ?_⟩
    obtain ⟨z, hz, hzne⟩ := front_runs s f hG f0 f1 hbefore hx1 hne' n
    have := hW _ z y hzne hy
    omega

end NoSlowBody

#print axioms NoSlowBody.no_slow_body
#print axioms NoSlowBody.goes_of_energy_momentum
#print axioms NoSlowBody.goes_of_mass_current_squares
