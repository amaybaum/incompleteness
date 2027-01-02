import Mathlib
/-! Budget of secrets.  Hidden start states of the closed laboratories: `H`, weights `w > 0` on the start.
A run's table: answers of both sides for each pair of settings, fixed by the hidden state
(and by the history: the table may be a new one on every branch). -/
open Finset
namespace Budget
set_option linter.unusedSectionVars false
variable {H : Type*} [DecidableEq H]

/-- answers of one run: A's and B's answer may both depend on both settings -/
structure Table where
  a : Bool → Bool → Bool
  b : Bool → Bool → Bool

def sg (u : Bool) : ℝ := if u then -1 else 1
def corr (t : Table) (x y : Bool) : ℝ := sg (t.a x y) * sg (t.b x y)
def S (t : Table) : ℝ :=
  corr t false false + corr t false true + corr t true false - corr t true true

/-- no answer depends on the far setting -/
def Dead (t : Table) : Prop := (∀ x y y', t.a x y = t.a x y') ∧ (∀ x x' y, t.b x y = t.b x' y)

theorem dead_le (t : Table) (h : Dead t) : S t ≤ 2 := by
  obtain ⟨ha, hb⟩ := h
  have e1 := ha false true false
  have e2 := ha true true false
  have e3 := hb true false false
  have e4 := hb true false true
  unfold S corr
  rw [e1, e2, e3, e4]
  cases t.a false false <;> cases t.a true false <;> cases t.b false false <;>
    cases t.b false true <;> norm_num [sg]

noncomputable def wt (w : H → ℝ) (C : Finset H) (p : H → Bool) : ℝ := ∑ h ∈ C, if p h then w h else 0

/-- the mean of `S` over the class `C` exceeds 2 -/
def Exceeds (w : H → ℝ) (C : Finset H) (T : H → Table) : Prop :=
  2 * ∑ h ∈ C, w h < ∑ h ∈ C, w h * S (T h)

/-- nobody who knows the class sees the far setting in his own answer -/
def Silent (w : H → ℝ) (C : Finset H) (T : H → Table) : Prop :=
  (∀ x y y', wt w C (fun h => (T h).a x y) = wt w C (fun h => (T h).a x y')) ∧
  (∀ x x' y, wt w C (fun h => (T h).b x y) = wt w C (fun h => (T h).b x' y))

/-- `S > 2` needs a state whose answer depends on the far setting -/
theorem exists_live {w : H → ℝ} {C : Finset H} {T : H → Table} (hw : ∀ h ∈ C, 0 ≤ w h)
    (hS : Exceeds w C T) : ∃ h ∈ C, ¬ Dead (T h) := by
  by_contra hn
  push Not at hn
  have : ∑ h ∈ C, w h * S (T h) ≤ ∑ h ∈ C, w h * 2 :=
    sum_le_sum fun h hh => mul_le_mul_of_nonneg_left (dead_le _ (hn h hh)) (hw h hh)
  rw [← sum_mul] at this
  unfold Exceeds at hS
  linarith

/-- balance: if one state answers 0 for one far setting and 1 for the other, both answers occur -/
theorem split {w : H → ℝ} {C : Finset H} (hw : ∀ h ∈ C, 0 < w h) (p q : H → Bool)
    (e : wt w C p = wt w C q) {h : H} (hh : h ∈ C) (hne : p h ≠ q h) :
    (∃ k ∈ C, p k = true) ∧ (∃ k ∈ C, p k = false) := by
  have key : ∀ p q : H → Bool, wt w C p = wt w C q → p h = false → q h = true →
      (∃ k ∈ C, p k = true) := by
    intro p q e _ h2
    by_contra hn
    push Not at hn
    have h0 : wt w C p = 0 := by
      unfold wt; exact sum_eq_zero fun k hk => by simp [hn k hk]
    have h1 : 0 < wt w C q := by
      unfold wt
      apply sum_pos' (fun k hk => ?_) ⟨h, hh, by simp [h2, hw h hh]⟩
      split_ifs
      · exact (hw k hk).le
      · exact le_rfl
    linarith
  cases h1 : p h
  · have h2 : q h = true := by cases h3 : q h <;> simp_all
    exact ⟨key p q e h1 h2, ⟨h, hh, h1⟩⟩
  · have h2 : q h = false := by cases h3 : q h <;> simp_all
    refine ⟨⟨h, hh, h1⟩, ?_⟩
    have comp : ∀ r : H → Bool, wt w C (fun k => !r k) = ∑ k ∈ C, w k - wt w C r := by
      intro r; unfold wt; rw [← sum_sub_distrib]
      exact sum_congr rfl fun k _ => by cases hr : r k <;> simp [hr]
    obtain ⟨k, hk, hk2⟩ := key (fun k => !p k) (fun k => !q k) (by rw [comp, comp, e])
      (by simp [h1]) (by simp [h2])
    exact ⟨k, hk, by simpa using hk2⟩

/-- everything the cooperating readers note about one run: settings and both answers -/
def after (C : Finset H) (T : H → Table) (x y a b : Bool) : Finset H :=
  C.filter fun h => (T h).a x y = a ∧ (T h).b x y = b

/-- `n` more runs can follow, each with `S > 2` and silent for readers who keep all notes.
The table of the next run may depend on everything that happened. -/
def Lasts (w : H → ℝ) : ℕ → Finset H → Prop
  | 0, C => C.Nonempty
  | n+1, C => ∃ T : H → Table, Exceeds w C T ∧ Silent w C T ∧
      ∀ x y a b, (after C T x y a b).Nonempty → Lasts w n (after C T x y a b)

/-- **Budget.** `n` silent runs with `S > 2` need at least `2^n` hidden start states. -/
theorem budget (w : H → ℝ) : ∀ (n : ℕ) (C : Finset H), (∀ h ∈ C, 0 < w h) →
    Lasts w n C → 2 ^ n ≤ C.card
  | 0, C, _, h => by simpa [Lasts, Nat.one_le_iff_ne_zero, Finset.nonempty_iff_ne_empty] using h
  | n+1, C, hw, h => by
    obtain ⟨T, hS, ⟨sa, sb⟩, hr⟩ := h
    obtain ⟨h, hh, hd⟩ := exists_live (fun k hk => (hw k hk).le) hS
    -- a setting pair at which some answer takes both values in the class
    have two : ∃ x y a b a' b', (a, b) ≠ (a', b') ∧ (after C T x y a b).Nonempty ∧
        (after C T x y a' b').Nonempty := by
      unfold Dead at hd
      rw [not_and_or] at hd
      rcases hd with hd | hd <;> push Not at hd
      · obtain ⟨x, y, y', hne⟩ := hd
        obtain ⟨⟨k, hk, e1⟩, ⟨l, hl, e2⟩⟩ := split hw _ _ (sa x y y') hh hne
        exact ⟨x, y, true, (T k).b x y, false, (T l).b x y, by simp,
          ⟨k, by simp [after, hk, e1]⟩, ⟨l, by simp [after, hl, e2]⟩⟩
      · obtain ⟨x, x', y, hne⟩ := hd
        obtain ⟨⟨k, hk, e1⟩, ⟨l, hl, e2⟩⟩ := split hw _ _ (sb x x' y) hh hne
        exact ⟨x, y, (T k).a x y, true, (T l).a x y, false, by simp,
          ⟨k, by simp [after, hk, e1]⟩, ⟨l, by simp [after, hl, e2]⟩⟩
    obtain ⟨x, y, a, b, a', b', hne, n1, n2⟩ := two
    have c1 := budget w n (after C T x y a b) (fun k hk => hw k (mem_filter.1 hk).1) (hr x y a b n1)
    have c2 := budget w n (after C T x y a' b') (fun k hk => hw k (mem_filter.1 hk).1) (hr x y a' b' n2)
    have dj : Disjoint (after C T x y a b) (after C T x y a' b') := by
      rw [disjoint_left]
      intro k h1 h2
      obtain ⟨-, u1, u2⟩ := mem_filter.1 h1
      obtain ⟨-, v1, v2⟩ := mem_filter.1 h2
      exact hne (by rw [← u1, ← u2, v1, v2])
    have sub : after C T x y a b ∪ after C T x y a' b' ⊆ C :=
      union_subset (filter_subset _ _) (filter_subset _ _)
    have := card_le_card sub
    rw [card_union_of_disjoint dj] at this
    rw [pow_succ]; omega

/-- a source of `m` cells with `q` values each gives at most `m * log2 q` such runs -/
theorem cells (q m n : ℕ) (w : (Fin m → Fin q) → ℝ) (hw : ∀ h, 0 < w h)
    (C : Finset (Fin m → Fin q)) (h : Lasts w n C) : 2 ^ n ≤ q ^ m := by
  have := budget w n C (fun k _ => hw k) h
  exact this.trans ((card_le_univ C).trans (by simp))

/-- **Halving.** The reader predicts with the majority of the start states that fit all old notes.
`f i` is what start state `h` says about the `i`-th question, `t` the true start state.
`fits`: start states still possible. -/
def fits (C : Finset H) (f : ℕ → H → Bool) (t : H) : ℕ → Finset H
  | 0 => C
  | n+1 => (fits C f t n).filter fun h => f n h = f n t

def guess (V : Finset H) (g : H → Bool) : Bool :=
  decide ((V.filter fun h => g h = false).card ≤ (V.filter fun h => g h = true).card)

def wrong (C : Finset H) (f : ℕ → H → Bool) (t : H) : ℕ → ℕ
  | 0 => 0
  | n+1 => wrong C f t n + if guess (fits C f t n) (f n) = f n t then 0 else 1

theorem halving (C : Finset H) (f : ℕ → H → Bool) (t : H) (ht : t ∈ C) (n : ℕ) :
    2 ^ wrong C f t n ≤ C.card := by
  have mem : ∀ n, t ∈ fits C f t n := by
    intro n; induction n with
    | zero => exact ht
    | succ n ih => simp [fits, ih]
  have key : ∀ n, 2 ^ wrong C f t n * (fits C f t n).card ≤ C.card := by
    intro n; induction n with
    | zero => simp [wrong, fits]
    | succ n ih =>
      have hs : ((fits C f t n).filter fun h => f n h = false).card
          + ((fits C f t n).filter fun h => f n h = true).card = (fits C f t n).card := by
        rw [← card_filter_add_card_filter_not (s := fits C f t n) (fun h => f n h = false)]
        congr 2; ext h; cases f n h <;> simp
      simp only [wrong, fits]
      split_ifs with hg
      · refine le_trans (Nat.mul_le_mul_left _ ?_) ih
        exact card_le_card (filter_subset _ _)
      · have : 2 * ((fits C f t n).filter fun h => f n h = f n t).card ≤ (fits C f t n).card := by
          unfold guess at hg
          cases e : f n t <;> simp [e] at hg ⊢ <;> omega
        calc 2 ^ (wrong C f t n + 1) * _ = 2 ^ wrong C f t n * (2 * _) := by ring
          _ ≤ 2 ^ wrong C f t n * (fits C f t n).card := Nat.mul_le_mul_left _ this
          _ ≤ _ := ih
  have h1 : 1 ≤ (fits C f t n).card := card_pos.2 ⟨t, mem n⟩
  exact le_trans (Nat.le_mul_of_pos_right _ h1) (key n)

end Budget
#print axioms Budget.budget
#print axioms Budget.cells
#print axioms Budget.halving
