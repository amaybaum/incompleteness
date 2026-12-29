import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Group.Submonoid.Membership
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Ring

/-! # A contact that can come back can be undone, and then it reads without trace -/
namespace Undo
open Function

/-! ## 1. Any finite set of states -/

/-- a one-to-one contact on finitely many states, repeated often enough, is its own undoing -/
theorem undone_by_repeating {S : Type*} [Finite S] (c : Equiv.Perm S) :
    ∃ k, 1 ≤ k ∧ c ^ k = 1 ∧ c ^ (k - 1) = c⁻¹ := by
  obtain ⟨k, h, e⟩ := isOfFinOrder_iff_pow_eq_one.1 (isOfFinOrder_of_finite c)
  refine ⟨k, h, e, eq_inv_of_mul_eq_one_left ?_⟩
  rw [← pow_succ, Nat.sub_add_cancel h, e]

variable {K : Type*} [AddCommGroup K]

/-- a contact, with a notebook `e` beside it that isn't touched -/
def beside {S : Type*} (c : Equiv.Perm S) : Equiv.Perm (S × K) := c.prodCongr (Equiv.refl K)

/-- copying a visible fact `φ` into the notebook, without touching anything else -/
def copy {S : Type*} (φ : S → K) : Equiv.Perm (S × K) where
  toFun z := (z.1, z.2 + φ z.1)
  invFun z := (z.1, z.2 - φ z.1)
  left_inv z := by simp
  right_inv z := by simp

omit [AddCommGroup K] in
theorem beside_pow {S : Type*} (c : Equiv.Perm S) (n : ℕ) (z : S × K) :
    (beside c ^ n) z = ((c ^ n) z.1, z.2) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, pow_succ', Equiv.Perm.mul_apply]; rfl

/-- **Reading without trace.** Finitely many states, one-to-one contact `c`, `φ` a fact that can be seen
after the contact. Let `W` be all that can be done with the offered contacts, one after the other (no
undoing is offered); if `W` has the contact and the free copying of that fact, it has a `w` that writes
what the contact shows into the notebook and leaves everything else as it was. -/
theorem reading_without_trace {S : Type*} [Finite S] (c : Equiv.Perm S) (φ : S → K)
    (W : Submonoid (Equiv.Perm (S × K))) (a : beside c ∈ W) (b : copy φ ∈ W) :
    ∃ w ∈ W, ∀ s e, w (s, e) = (s, e + φ (c s)) := by
  obtain ⟨k, -, -, h⟩ := undone_by_repeating c
  refine ⟨beside c ^ (k - 1) * (copy φ * beside c), mul_mem (pow_mem a _) (mul_mem b a), fun s e => ?_⟩
  rw [Equiv.Perm.mul_apply, beside_pow, h]
  change (c⁻¹ (c s), e + φ (c s)) = _
  rw [show c⁻¹ (c s) = s from c.symm_apply_apply s]

/-! ## 2. KICK's "show" with a count of any kind -/

/-- one pair and one token: fact `c`, digits `x`, `p`; token digit `d`, count `t` -/
structure Pair (K τ : Type*) where
  c : K
  x : K
  p : K
  d : K
  t : τ
  deriving DecidableEq

section Show
variable {τ : Type*} [AddCommGroupWithOne τ] [DecidableEq τ]

/-- **show**: if the count is 0, `c += x`, and `p` and the token's `d` change places; the count always goes
one up -/
def shows : Equiv.Perm (Pair K τ) where
  toFun s := if s.t = 0 then ⟨s.c + s.x, s.x, s.d, s.p, s.t + 1⟩ else ⟨s.c, s.x, s.p, s.d, s.t + 1⟩
  invFun s := if s.t - 1 = 0 then ⟨s.c - s.x, s.x, s.d, s.p, s.t - 1⟩ else ⟨s.c, s.x, s.p, s.d, s.t - 1⟩
  left_inv s := by
    obtain ⟨c, x, p, d, t⟩ := s
    by_cases h : t = 0
    · subst h; simp
    · simp [h]
  right_inv s := by
    obtain ⟨c, x, p, d, t⟩ := s
    by_cases h : t - 1 = 0
    · obtain rfl := sub_eq_zero.1 h; simp
    · simp [h]

theorem shows_apply (s : Pair K τ) : shows s =
    if s.t = 0 then ⟨s.c + s.x, s.x, s.d, s.p, s.t + 1⟩ else ⟨s.c, s.x, s.p, s.d, s.t + 1⟩ := rfl

/-- turn of the pair: `x -> p`, `p -> -x` -/
def turn : Equiv.Perm (Pair K τ) where
  toFun s := ⟨s.c, s.p, -s.x, s.d, s.t⟩
  invFun s := ⟨s.c, -s.p, s.x, s.d, s.t⟩
  left_inv s := by simp
  right_inv s := by simp
end Show

/-! ### Count mod `T` -/

/-- one full round of the count: exactly one exchange, whatever the count was at the start -/
def once (T : ℕ) (s : Pair K (ZMod T)) : Pair K (ZMod T) := ⟨s.c + s.x, s.x, s.d, s.p, s.t⟩

theorem one_round (T : ℕ) [NeZero T] (s : Pair K (ZMod T)) : (shows ^ T) s = once T s := by
  -- from count 0
  have zero : ∀ s : Pair K (ZMod T), s.t = 0 → (shows ^ T) s = once T s := by
    intro s hs
    have run : ∀ j, 1 ≤ j → j ≤ T → (shows ^ j) s = ⟨s.c + s.x, s.x, s.d, s.p, (j : ZMod T)⟩ := by
      intro j h1
      induction j, h1 using Nat.le_induction with
      | base => intro _; simp [shows_apply, hs]
      | succ j h1 ih =>
        intro h2
        have n : (j : ZMod T) ≠ 0 := by
          intro z
          rw [ZMod.natCast_eq_zero_iff] at z
          have := Nat.le_of_dvd (by omega) z; omega
        rw [pow_succ', Equiv.Perm.mul_apply, ih (by omega), shows_apply]
        simp [n]
    rw [run T (Nat.one_le_iff_ne_zero.2 (NeZero.ne T)) le_rfl, once, ZMod.natCast_self, hs]
  -- a round commutes with a single step, so it is enough to have it from count 0
  have comm : ∀ s : Pair K (ZMod T), once T (shows s) = shows (once T s) := by
    intro s; by_cases h : s.t = 0 <;> simp [shows_apply, once, h]
  have back : ∀ (n : ℕ) (s : Pair K (ZMod T)), s.t = n → (shows ^ T) s = once T s := by
    intro n
    induction n with
    | zero => intro s h; exact zero s (by simpa using h)
    | succ n ih =>
      intro s h
      obtain ⟨r, rfl⟩ := (shows (K := K) (τ := ZMod T)).surjective s
      have hr : r.t = n := by
        have : (shows r).t = r.t + 1 := by rw [shows_apply]; split_ifs <;> rfl
        rw [this] at h; push_cast at h; exact add_right_cancel h
      rw [← Equiv.Perm.mul_apply, ← pow_succ, pow_succ', Equiv.Perm.mul_apply, ih r hr, comm]
  exact back s.t.val s (by simp)

/-- **Two rounds undo the exchange**: after `2 T` meetings of the same pair and token both hidden digits
and the count are as before; only the fact has grown by `x + x`. -/
theorem two_rounds (T : ℕ) [NeZero T] (s : Pair K (ZMod T)) :
    (shows ^ (2 * T)) s = ⟨s.c + s.x + s.x, s.x, s.p, s.d, s.t⟩ := by
  rw [two_mul, pow_add, Equiv.Perm.mul_apply, one_round, one_round]; rfl

/-- hence: `T` meetings show `x`, `T` more bring `p` back, a turn, `T` meetings show `p` too: `3 T`
meetings with ONE token, whatever its digit and count, make both digits facts. -/
theorem both_digits (T : ℕ) [NeZero T] (s : Pair K (ZMod T)) :
    ((shows ^ T) s).c = s.c + s.x ∧
    ((shows ^ T * (turn * shows ^ (2 * T)) : Equiv.Perm (Pair K (ZMod T))) s).c = s.c + s.x + s.x + s.p := by
  constructor
  · rw [one_round]; rfl
  · rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, two_rounds, one_round]; rfl

/-- **With notebooks, no trace at all.** Finitely many digits, count mod `T`. Offered: show, turn, copying
the fact into either of two notebooks; no undoing. Some succession of these writes `c + x` and `c + p`
into the notebooks (that is `x` and `p`, if the fact `c` was clean) and leaves the pair, the token AND
its count exactly as before, for every state. -/
theorem both_digits_without_trace [Finite K] (T : ℕ) [NeZero T] :
    ∃ w ∈ Submonoid.closure ({beside (shows (K := K) (τ := ZMod T)), beside turn,
        copy fun s => (s.c, 0), copy fun s => (0, s.c)} : Set (Equiv.Perm (Pair K (ZMod T) × (K × K)))),
      ∀ s e, w (s, e) = (s, e + (s.c + s.x, s.c + s.p)) := by
  have fin : Finite (Pair K (ZMod T)) :=
    Finite.of_injective (fun s => (s.c, s.x, s.p, s.d, s.t)) (by
      rintro ⟨a, b, c, d, e⟩ ⟨a', b', c', d', e'⟩ h
      simp only [Prod.mk.injEq] at h
      obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h; rfl)
  set W := Submonoid.closure ({beside (shows (K := K) (τ := ZMod T)), beside turn,
        copy fun s => (s.c, 0), copy fun s => (0, s.c)} : Set (Equiv.Perm (Pair K (ZMod T) × (K × K))))
  have m1 : beside (K := K × K) (shows (K := K) (τ := ZMod T) ^ T) ∈ W := by
    have : beside (K := K × K) (shows (K := K) (τ := ZMod T) ^ T) = beside shows ^ T :=
      Equiv.ext fun z => (beside_pow _ _ _).symm
    rw [this]; exact pow_mem (Submonoid.subset_closure (by simp)) _
  have m2 : beside (K := K × K) (turn (K := K) (τ := ZMod T)) ∈ W := Submonoid.subset_closure (by simp)
  obtain ⟨u, hu, eu⟩ := reading_without_trace (shows (K := K) (τ := ZMod T) ^ T) (fun s => (s.c, (0 : K)))
    W m1 (Submonoid.subset_closure (by simp))
  obtain ⟨v, hv, ev⟩ := reading_without_trace (shows (K := K) (τ := ZMod T) ^ T) (fun s => ((0 : K), s.c))
    W m1 (Submonoid.subset_closure (by simp))
  refine ⟨beside turn ^ 3 * (v * (beside turn * u)), mul_mem (pow_mem m2 _) (mul_mem hv (mul_mem m2 hu)),
    fun s e => ?_⟩
  have t1 : ∀ e : K × K, beside (turn (K := K) (τ := ZMod T)) (s, e) = (⟨s.c, s.p, -s.x, s.d, s.t⟩, e) :=
    fun _ => rfl
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, eu, t1, ev, beside_pow,
    one_round, one_round]
  refine Prod.ext ?_ ?_
  · change (⟨s.c, - -s.x, - -s.p, s.d, s.t⟩ : Pair K (ZMod T)) = s
    rw [neg_neg, neg_neg]
  · change e + (s.c + s.x, 0) + (0, s.c + s.p) = _
    rw [add_assoc]; simp

/-! ### Count without limit -/

/-- With whole numbers as counts nothing returns: take ANY contacts that never lower the token's count
(all contacts without this token, for instance, and all copying), and any succession of them in which this
token is shown at least once. No state comes back. -/
theorem never_returns {R : Type*} (count : R → ℤ) (menu : Set (R → R)) (h : ∀ f ∈ menu, ∀ s, count s ≤ count (f s))
    (sh : R → R) (hs : ∀ s, count (sh s) = count s + 1) (w : List (R → R)) (hw : ∀ f ∈ w, f = sh ∨ f ∈ menu)
    (one : sh ∈ w) (s : R) : w.foldl (fun r f => f r) s ≠ s := by
  have up : ∀ (w : List (R → R)), (∀ f ∈ w, f = sh ∨ f ∈ menu) → ∀ s, count s ≤ count (w.foldl (fun r f => f r) s) := by
    intro w
    induction w with
    | nil => intro _ s; exact le_rfl
    | cons f w ih =>
      intro hw s
      refine le_trans ?_ (ih (fun g hg => hw g (List.mem_cons_of_mem _ hg)) (f s))
      rcases hw f List.mem_cons_self with rfl | hf
      · rw [hs]; omega
      · exact h f hf s
  have strict : ∀ (w : List (R → R)), (∀ f ∈ w, f = sh ∨ f ∈ menu) → sh ∈ w → ∀ s,
      count s < count (w.foldl (fun r f => f r) s) := by
    intro w
    induction w with
    | nil => intro _ h; exact absurd h (by simp)
    | cons f w ih =>
      intro hw one s
      have hw' : ∀ g ∈ w, g = sh ∨ g ∈ menu := fun g hg => hw g (List.mem_cons_of_mem _ hg)
      rcases List.mem_cons.1 one with rfl | one
      · have := up w hw' (sh s)
        rw [hs] at this; simp only [List.foldl_cons]; omega
      · refine lt_of_le_of_lt ?_ (ih hw' one (f s))
        rcases hw f List.mem_cons_self with rfl | hf
        · rw [hs]; omega
        · exact h f hf s
  intro e
  have := strict w hw one s
  rw [e] at this
  exact lt_irrefl _ this

/-- KICK's show and turn meet these conditions. -/
theorem shows_counts (s : Pair K ℤ) : (shows s).t = s.t + 1 ∧ (turn s).t = s.t := by
  constructor
  · rw [shows_apply]; split_ifs <;> rfl
  · rfl

/-- In particular no number of repetitions of `show` undoes it, on any state. -/
theorem shows_never_undone (n : ℕ) (s : Pair K ℤ) : (shows ^ n) (shows s) ≠ s := by
  intro e
  have run : ∀ (n : ℕ) (s : Pair K ℤ), ((shows ^ n) s).t = s.t + n := by
    intro n
    induction n with
    | zero => intro s; simp
    | succ n ih => intro s; rw [pow_succ', Equiv.Perm.mul_apply, (shows_counts _).1, ih]; push_cast; ring
  have := congrArg Pair.t e
  rw [run, (shows_counts _).1] at this
  omega

end Undo

#print axioms Undo.undone_by_repeating
#print axioms Undo.reading_without_trace
#print axioms Undo.one_round
#print axioms Undo.both_digits
#print axioms Undo.both_digits_without_trace
#print axioms Undo.never_returns
#print axioms Undo.shows_never_undone
