import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Function.Basic
import Mathlib.Tactic.Ring
/-!
# A record read back for ever, with no visible return

A junction on a line gets a pair of bits `(b, u)` from the left in every tick and sends a pair to the right.  Visible at the
junction are a sample `x` and a change flag `d`; hidden is a latch `h`.  One tick (`step`):

  `x' = b`,  `d' = h xor x`,  `h' = x`,  sent out: `(d, u xor d)`.

* `undo`, `redo` : the step has a two-sided inverse, for all contents of the line.
* `sample`, `readback`, `used`, `sensitive` : the junction stores the sample, compares it one tick later with the next one, and sends out a
  bit that the result of the comparison flips.  This goes on for ever.
* `recover` : the readings at ticks 1 and 2 together give the sample at tick 0.
* `later`, `erased` : from tick 3 on the visible pair depends on the supply `b` alone, not on the start of the junction.

With `N` ticks of supply there are finitely many starts `Start N` (visible pair, latch, supply), each counted once: independent fair bits.

* `rooted_even` : among the starts with a given visible pair `v`, exactly a quarter show the pair `p` at tick `t`, for every
  `v`, every `p` and every `1 ≤ t ≤ N`.  So the visible pair at any one later tick tells nothing about the visible start.
* `past_even` : among the starts that show `p` at tick `t`, exactly half had the sample `k` at tick `t - 1`, for both `k`.
* `past_decides` : given the visible pair at tick `t`, the sample at tick `t - 1` fixes the next flag, and the two samples give
  opposite flags.  With `past_even` this is one full bit of dependence on the past beyond the visible present, at every tick.

Not stated: the law on the infinite line; an entropy or a Markov condition in general form; what happens under unfair bits or if
the line is closed (then the motion returns); that a given dynamics contains such a junction.
-/
open Finset
namespace SustainedReadback

abbrev Pair := Bool × Bool
abbrev Tape := ℕ → Pair

structure World where
  v : Pair
  h : Bool
  feed : Tape
  out : Tape

def push (a : Pair) (s : Tape) : Tape
  | 0 => a
  | n+1 => s n
def pop (s : Tape) : Tape := fun n => s (n+1)
theorem restore (s : Tape) : push (s 0) (pop s) = s := by funext n; cases n <;> rfl

/-- what is sent: the flag, and the target `u` flipped by the flag -/
def act (d u : Bool) : Pair := (d, u ^^ d)
def step (w : World) : World :=
  ⟨((w.feed 0).1, w.h ^^ w.v.1), w.v.1, pop w.feed, push (act w.v.2 (w.feed 0).2) w.out⟩
def back (w : World) : World :=
  ⟨(w.h, (w.out 0).1), w.v.2 ^^ w.h, push (w.v.1, (w.out 0).2 ^^ (w.out 0).1) w.feed, pop w.out⟩

theorem cancel (a b : Bool) : ((a ^^ b) ^^ b) = a := by cases a <;> cases b <;> rfl

theorem undo (w : World) : back (step w) = w := by
  obtain ⟨v, h, f, o⟩ := w
  change World.mk (v.1, v.2) ((h ^^ v.1) ^^ v.1) (push ((f 0).1, ((f 0).2 ^^ v.2) ^^ v.2) (pop f)) o = _
  rw [cancel, cancel]; exact congrArg (fun s => World.mk v h s o) (restore f)

theorem redo (w : World) : step (back w) = w := by
  obtain ⟨v, h, f, o⟩ := w
  change World.mk (v.1, (v.2 ^^ h) ^^ h) h f (push ((o 0).1, ((o 0).2 ^^ (o 0).1) ^^ (o 0).1) (pop o)) = _
  rw [cancel, cancel]; exact congrArg (fun s => World.mk v h f s) (restore o)

def run (w : World) : ℕ → World
  | 0 => w
  | t+1 => step (run w t)

theorem feed_at (w : World) (t j : ℕ) : (run w t).feed j = w.feed (j+t) := by
  induction t generalizing j with
  | zero => rfl
  | succ t ih => change (run w t).feed (j+1) = _; rw [ih, show j + 1 + t = j + (t + 1) by ring]

theorem sample (w : World) (t : ℕ) : (run w (t+1)).v.1 = (w.feed t).1 := by
  change ((run w t).feed 0).1 = _; rw [feed_at, Nat.zero_add]

/-- The flag compares the two samples before it. -/
theorem readback (w : World) (t : ℕ) : (run w (t+2)).v.2 = ((run w t).v.1 ^^ (run w (t+1)).v.1) := rfl

/-- The comparison is sent out and applied to the target supplied at tick `t + 2`. -/
theorem used (w : World) (t : ℕ) :
    (run w (t+3)).out 0 = act ((run w t).v.1 ^^ (run w (t+1)).v.1) (w.feed (t+2)).2 := by
  change act _ ((run w (t+2)).feed 0).2 = _; rw [feed_at, Nat.zero_add]; rfl

theorem sensitive (x u : Bool) : (act (false ^^ x) u).2 ≠ (act (true ^^ x) u).2 := by cases x <;> cases u <;> decide

theorem first (w : World) : (run w 1).v = ((w.feed 0).1, w.h ^^ w.v.1) := rfl
theorem second (w : World) : (run w 2).v = ((w.feed 1).1, w.v.1 ^^ (w.feed 0).1) := rfl
theorem later (w : World) (t : ℕ) : (run w (t+3)).v = ((w.feed (t+2)).1, (w.feed t).1 ^^ (w.feed (t+1)).1) :=
  Prod.ext (sample w (t+2)) (by rw [readback w (t+1), sample w t, sample w (t+1)])

theorem erased (w z : World) (t : ℕ) (hf : w.feed = z.feed) : (run w (t+3)).v = (run z (t+3)).v := by rw [later, later, hf]

/-- Two readings together still hold the first sample. -/
theorem recover (w : World) : ((run w 2).v.2 ^^ (run w 1).v.1) = w.v.1 := cancel w.v.1 (run w 1).v.1

/-! ### Counting -/

/-- visible pair, latch, `N` ticks of supply -/
abbrev Start (N : ℕ) := Pair × Bool × (Fin N → Pair)

variable {N : ℕ}
/-- The start in the line; `rest` and `out` are arbitrary and play no part up to tick `N`. -/
def world (rest out : Tape) (s : Start N) : World := ⟨s.1, s.2.1, fun n => if h : n < N then s.2.2 ⟨n, h⟩ else rest n, out⟩

/-- latch, sample, then the supply: tick `t ≥ 1` shows bit `t + 1`, and the xor of the bits `t - 1` and `t` -/
def bit (w : World) : ℕ → Bool
  | 0 => w.h
  | 1 => w.v.1
  | n+2 => (w.feed n).1

theorem visible (w : World) (t : ℕ) : (run w t).v.1 = bit w (t+1) ∧ (run w (t+1)).v = (bit w (t+2), bit w t ^^ bit w (t+1)) := by
  constructor
  · cases t with
    | zero => rfl
    | succ t => exact sample w t
  · match t with
    | 0 => rfl
    | 1 => rfl
    | t+2 => exact later w t

/-- flips bit `n` by `c` -/
def bump (n : ℕ) (c : Bool) (s : Start N) : Start N :=
  match n with
  | 0 => (s.1, s.2.1 ^^ c, s.2.2)
  | 1 => ((s.1.1 ^^ c, s.1.2), s.2.1, s.2.2)
  | n+2 => (s.1, s.2.1, fun i => if i.val = n then ((s.2.2 i).1 ^^ c, (s.2.2 i).2) else s.2.2 i)

theorem bump_bump (n : ℕ) (c : Bool) (s : Start N) : bump n c (bump n c s) = s := by
  match n with
  | 0 => simp [bump]
  | 1 => simp [bump]
  | n+2 =>
    refine Prod.ext rfl (Prod.ext rfl (funext fun i => ?_))
    by_cases h : i.val = n <;> simp [bump, h]

theorem bump_root (n : ℕ) (c : Bool) (s : Start N) (h : n ≠ 1) : (bump n c s).1 = s.1 := by
  match n with
  | 0 => rfl
  | 1 => exact absurd rfl h
  | n+2 => rfl

theorem bit_bump (rest out : Tape) (n m : ℕ) (hn : n < N + 2) (c : Bool) (s : Start N) :
    bit (world rest out (bump n c s)) m = if m = n then (bit (world rest out s) m ^^ c) else bit (world rest out s) m := by
  match n, m with
  | 0, 0 | 0, 1 | 1, 0 | 1, 1 | n+2, 0 | n+2, 1 => simp [bit, world, bump]
  | 0, m+2 | 1, m+2 => simp [bit, world, bump]
  | n+2, m+2 =>
    by_cases h : m = n
    · subst h; simp [bit, world, bump, show m < N by omega]
    · by_cases k : m < N <;> simp [bit, world, bump, h, k]

/-- If the starts in `R` can be moved one to one from any value of `V` to any other, all values are equally frequent. -/
theorem even {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α] (R : Ω → Prop) [DecidablePred R] (V : Ω → α)
    (e : α → α → Ω → Ω) (inj : ∀ p q, Function.Injective (e p q)) (mv : ∀ p q ω, R ω → V ω = p → R (e p q ω) ∧ V (e p q ω) = q) (p : α) :
    Fintype.card α * #{ω | R ω ∧ V ω = p} = #{ω | R ω} := by
  have le (p q : α) : #{ω | R ω ∧ V ω = p} ≤ #{ω | R ω ∧ V ω = q} :=
    card_le_card_of_injOn (e p q) (fun ω h => by
      simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at h ⊢; exact mv p q ω h.1 h.2) (inj p q).injOn
  have split := card_eq_sum_card_fiberwise (f := V) (s := ({ω | R ω} : Finset Ω)) (t := univ) fun _ _ => mem_univ _
  simp only [filter_filter] at split
  rw [split, sum_congr rfl fun q _ => le_antisymm (le q p) (le p q), sum_const, card_univ]; rfl

/-- **Every visible start gives the same law, and it is uniform**, at every tick from 1 on. -/
theorem rooted_even (rest out : Tape) (t : ℕ) (ht : t < N) (v p : Pair) :
    4 * #{s : Start N | s.1 = v ∧ (run (world rest out s) (t+1)).v = p} = #{s : Start N | s.1 = v} := by
  -- bit t + 2 moves the sample; bit t, or bit 2 if t = 1, moves the flag
  let j := if t = 1 then 2 else t
  have hj : j ≠ 1 ∧ j ≠ t + 2 ∧ j < N + 2 ∧ (j = t ∨ j = t + 1) := by simp only [j]; split_ifs <;> omega
  refine even (fun s : Start N => s.1 = v) (fun s => (run (world rest out s) (t+1)).v)
    (fun p q s => bump (t+2) (p.1 ^^ q.1) (bump j (p.2 ^^ q.2) s)) (fun p q => ?_) (fun p q s hs hp => ⟨?_, ?_⟩) p
  · exact (Function.Involutive.injective (bump_bump _ _)).comp (Function.Involutive.injective (bump_bump _ _))
  · rw [bump_root _ _ _ (by omega), bump_root _ _ _ hj.1, hs]
  · rw [(visible _ t).2] at hp ⊢
    subst hp
    simp only [bit_bump rest out _ _ (show t + 2 < N + 2 by omega), bit_bump rest out _ _ hj.2.2.1]
    rcases hj with ⟨-, h2, -, h | h⟩ <;> rw [h] <;> simp <;>
      rcases q with ⟨_ | _, _ | _⟩ <;> cases bit (world rest out s) t <;> cases bit (world rest out s) (t+1) <;> rfl

/-- **The visible present leaves the last sample open**: the pair at tick `t + 1` and the sample at tick `t` take their eight values equally often. -/
theorem past_even (rest out : Tape) (t : ℕ) (ht : t < N) (p : Pair) (k : Bool) :
    8 * #{s : Start N | (run (world rest out s) (t+1)).v = p ∧ (run (world rest out s) t).v.1 = k} = Fintype.card (Start N) := by
  have := even (fun _ : Start N => True) (fun s => ((run (world rest out s) (t+1)).v, (run (world rest out s) t).v.1))
    (fun p q s => bump (t+2) (p.1.1 ^^ q.1.1) (bump (t+1) (p.2 ^^ q.2) (bump t ((p.1.2 ^^ q.1.2) ^^ (p.2 ^^ q.2)) s)))
    (fun p q => (Function.Involutive.injective (bump_bump _ _)).comp ((Function.Involutive.injective (bump_bump _ _)).comp
      (Function.Involutive.injective (bump_bump _ _)))) (fun p q s _ hp => ⟨trivial, ?_⟩) (p, k)
  · simpa [Prod.ext_iff] using this
  · rw [(visible _ t).2, (visible _ t).1] at hp ⊢
    subst hp
    simp only [bit_bump rest out _ _ (show t + 2 < N + 2 by omega), bit_bump rest out _ _ (show t + 1 < N + 2 by omega),
      bit_bump rest out _ _ (show t < N + 2 by omega)]
    simp only [if_true, show t ≠ t + 1 by omega, show t ≠ t + 2 by omega, show t + 1 ≠ t by omega, show t + 1 ≠ t + 2 by omega,
      show t + 2 ≠ t by omega, show t + 2 ≠ t + 1 by omega, if_false]
    generalize bit (world rest out s) t = a, bit (world rest out s) (t+1) = b, bit (world rest out s) (t+2) = c
    revert a b c q; decide

/-- **It decides the next flag**: different samples at tick `t`, same visible pair at tick `t + 1`, opposite flags at tick `t + 2`. -/
theorem past_decides (w z : World) (t : ℕ) (now : (run w (t+1)).v = (run z (t+1)).v) (past : (run w t).v.1 ≠ (run z t).v.1) :
    (run w (t+2)).v.2 ≠ (run z (t+2)).v.2 := by
  rw [readback, readback, now]; exact fun h => past (by simpa using h)
end SustainedReadback
#print axioms SustainedReadback.undo
#print axioms SustainedReadback.redo
#print axioms SustainedReadback.sample
#print axioms SustainedReadback.readback
#print axioms SustainedReadback.used
#print axioms SustainedReadback.sensitive
#print axioms SustainedReadback.later
#print axioms SustainedReadback.erased
#print axioms SustainedReadback.recover
#print axioms SustainedReadback.rooted_even
#print axioms SustainedReadback.past_even
#print axioms SustainedReadback.past_decides
