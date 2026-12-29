import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-!
# Exact energy and momentum in every cell forbid slow bodies

Setting. A cell holds one value for each direction `c` (a carrier) and a rest part. One tick: a cell
changes its content by *any* rule `G`, which may differ from cell to cell and from tick to tick. Then
every carrier moves to the next cell in its direction. The rest part stays.

Assumptions. Every value has an energy `≥ 0`, which is zero only for the empty value. In every cell
the rule keeps the total energy exactly. Along one axis it also keeps the momentum exactly: the
energy of the carriers in direction `c₀` minus the energy of the carriers in direction `c₁`.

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

/-- The state after `t` ticks; the rule `G t` may change from tick to tick. -/
def run (δ : D → V) (G : ℕ → V → Cell D A R → Cell D A R) (s : V → Cell D A R) :
    ℕ → V → Cell D A R
  | 0 => s
  | t + 1 => step δ (G t) (run δ G s t)

variable {δ : D → V} {G : ℕ → V → Cell D A R → Cell D A R} (s : V → Cell D A R) (f : V →+ ℤ)

include he he0 hr hr0 in
/-- **Once the front advances, it runs at full speed for ever.** `f` is the coordinate along `c₀`: it
grows by one along `c₀` and does not grow along any other direction. If all occupied cells lie at
`f ≤ M` at tick `t` and some cell at `f = M + 1` is occupied at tick `t + 1`, then at tick
`t + 1 + n` some cell at `f = M + 1 + n` is occupied, for every `n`. -/
theorem front_runs (hG : ∀ t x, Keeps e r c₀ c₁ (G t x)) (h01 : c₁ ≠ c₀) (f0 : f (δ c₀) = 1)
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
      simp only [h1, ih y (by omega), empty he he0 hr hr0 (hG _ _)]
  -- a cell on the front holds only a carrier along `c₀`
  have only : ∀ n : ℕ, ∀ y, f y = M + 1 + n → ∀ c, c ≠ c₀ → (run δ G s (t + (n + 1)) y).1 c = 0 := by
    intro n y hy c hc
    show (G (t + n) (y - δ c) (run δ G s (t + n) (y - δ c))).1 c = 0
    rw [behind n (y - δ c) (by rw [map_sub]; have := f1 c hc; omega), empty he he0 hr hr0 (hG _ _)]
    rfl
  have rest : ∀ n : ℕ, ∀ y, f y = M + 1 + n → (run δ G s (t + (n + 1)) y).2 = 0 := by
    intro n y hy
    show (G (t + n) y (run δ G s (t + n) y)).2 = 0
    rw [behind n y (by omega), empty he he0 hr hr0 (hG _ _)]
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
      exact lone he he0 (hG _ _) h01 hyc (only n y hy)
  obtain ⟨y, hy, h⟩ := key n
  exact ⟨y, hy, fun h' => h (by rw [show t + (n + 1) = t + 1 + n by ring, h']; rfl)⟩

include he he0 hr hr0 in
/-- **No slow bodies.** Let the extent of the occupied region along the axis stay below `W`. Then
either the region never passes the line `f = M` that bounds it at the start, or from some tick `t` on
it moves at full speed: at tick `t + n` every occupied cell has `f > M + n - W`. -/
theorem no_slow_body (hG : ∀ t x, Keeps e r c₀ c₁ (G t x)) (h01 : c₁ ≠ c₀) (f0 : f (δ c₀) = 1)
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
      simp only [h1, hbefore x hx, empty he he0 hr hr0 (hG _ _)]
    refine ⟨t' + 1, fun n y hy => ?_⟩
    obtain ⟨z, hz, hzne⟩ := front_runs he he0 hr hr0 s f hG h01 f0 f1 hbefore hx1 hne' n
    have := hW _ z y hzne hy
    omega

end NoSlowBody

#print axioms NoSlowBody.no_slow_body
