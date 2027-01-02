import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # A finite hidden store runs dry

`Ω`: the states of the store, finitely many. `Q`: what can be asked of it, `A`: the answers. Any sets. -/
namespace Drain
open Finset

variable {Ω Q A : Type*}

/-- `read q s`: answer and next state of the store, any rule (one-to-one or not; the store may also move by
itself, that is part of the rule). `ask`: the observers' common strategy, the next question as any function
of all answers so far. The result after `n` readings: all answers, and the store. -/
def go (read : Q → Ω → A × Ω) (ask : List A → Q) (ω : Ω) : ℕ → List A × Ω
  | 0 => ([], ω)
  | n + 1 => ((go read ask ω n).1 ++ [(read (ask (go read ask ω n).1) (go read ask ω n).2).1],
      (read (ask (go read ask ω n).1) (go read ask ω n).2).2)

/-- the `n`-th answer when the store starts in `ω` -/
def answer (read : Q → Ω → A × Ω) (ask : List A → Q) (ω : Ω) (n : ℕ) : A :=
  (read (ask (go read ask ω n).1) (go read ask ω n).2).1

variable [Fintype Ω] [DecidableEq A] (read : Q → Ω → A × Ω) (ask : List A → Q)

/-- the starts that fit the first `n` answers that the start `ω` gives -/
def fits (ω : Ω) (n : ℕ) : Finset Ω := univ.filter fun ω' => (go read ask ω' n).1 = (go read ask ω n).1

/-- what fits after one more answer: what fitted before and gives this answer -/
theorem fits_succ (ω : Ω) (n : ℕ) :
    fits read ask ω (n + 1) = (fits read ask ω n).filter fun ω' => answer read ask ω' n = answer read ask ω n := by
  ext ω'
  rw [Finset.mem_filter, fits, fits, Finset.mem_filter, Finset.mem_filter]
  simp only [Finset.mem_univ, true_and]
  change (go read ask ω' n).1 ++ [answer read ask ω' n] = (go read ask ω n).1 ++ [answer read ask ω n] ↔ _
  constructor
  · intro h
    have := List.append_inj' h rfl
    exact ⟨this.1, by simpa using this.2⟩
  · rintro ⟨h1, h2⟩; rw [h2, h1]

theorem fits_pos (ω : Ω) (n : ℕ) : 1 ≤ (fits read ask ω n).card :=
  Finset.card_pos.2 ⟨ω, by simp [fits]⟩

/-- **A finite store runs dry.** Take any history (start `ω`). If at each of the first `m` readings the
answer that came had at most the share `θ` among the starts that fitted until then, then `M θ^m ≥ 1`,
`M` the number of states. -/
theorem runs_dry (ω : Ω) (θ : ℝ) (h0 : 0 ≤ θ) (m : ℕ)
    (h : ∀ i < m, ((fits read ask ω (i + 1)).card : ℝ) ≤ θ * (fits read ask ω i).card) :
    1 ≤ (Fintype.card Ω : ℝ) * θ ^ m := by
  have key : ∀ i ≤ m, ((fits read ask ω i).card : ℝ) ≤ Fintype.card Ω * θ ^ i := by
    intro i
    induction i with
    | zero => intro _; simpa using Finset.card_le_univ (fits read ask ω 0)
    | succ i ih =>
      intro hi
      calc _ ≤ θ * (fits read ask ω i).card := h i (by omega)
        _ ≤ θ * (Fintype.card Ω * θ ^ i) := mul_le_mul_of_nonneg_left (ih (by omega)) h0
        _ = _ := by ring
  exact le_trans (by exact_mod_cast fits_pos read ask ω m) (key m le_rfl)

/-- the same with logarithms: `m ≤ log M / log (1/θ)` -/
theorem runs_dry_log (ω : Ω) (θ : ℝ) (h0 : 0 < θ) (h1 : θ < 1) (m : ℕ)
    (h : ∀ i < m, ((fits read ask ω (i + 1)).card : ℝ) ≤ θ * (fits read ask ω i).card) :
    (m : ℝ) ≤ Real.log (Fintype.card Ω) / Real.log (1 / θ) := by
  have a := runs_dry read ask ω θ h0.le m h
  have M : (0 : ℝ) < Fintype.card Ω := by exact_mod_cast Fintype.card_pos_iff.2 ⟨ω⟩
  have l := Real.log_nonneg a
  rw [Real.log_mul M.ne' (pow_pos h0 m).ne', Real.log_pow] at l
  have n : Real.log θ < 0 := Real.log_neg h0 h1
  rw [one_div, Real.log_inv, le_div_iff₀ (by linarith)]
  linarith

/-- **In EVERY history** some answer comes that was likelier than `θ` beforehand, at the latest among the
first `m` readings, as soon as `M θ^m < 1`. -/
theorem some_answer_expected (θ : ℝ) (h0 : 0 ≤ θ) (m : ℕ) (h : (Fintype.card Ω : ℝ) * θ ^ m < 1) (ω : Ω) :
    ∃ i < m, θ * (fits read ask ω i).card < (fits read ask ω (i + 1)).card := by
  by_contra n
  push Not at n
  exact absurd (runs_dry read ask ω θ h0 m n) (not_le.2 h)

/-- **Digits.** `N` hidden digits with `q ≥ 2` values each: at most `N` readings along a history can have
an evenly uncertain answer (share at most `1/q`). -/
theorem digits (q N : ℕ) (hq : 2 ≤ q) (hM : Fintype.card Ω = q ^ N) (ω : Ω) (m : ℕ)
    (h : ∀ i < m, q * (fits read ask ω (i + 1)).card ≤ (fits read ask ω i).card) : m ≤ N := by
  have q0 : (0 : ℝ) < q := by exact_mod_cast (by omega : 0 < q)
  have := runs_dry read ask ω (1 / q) (by positivity) m fun i hi => by
    have := h i hi
    rw [one_div, inv_mul_eq_div, le_div_iff₀ q0]
    exact_mod_cast (by rwa [mul_comm] at this : (fits read ask ω (i + 1)).card * q ≤ _)
  rw [hM, one_div, inv_pow, Nat.cast_pow, ← div_eq_mul_inv, one_le_div (pow_pos q0 m)] at this
  exact (Nat.pow_le_pow_iff_right (show 1 < q by omega)).1 (by exact_mod_cast this)

/-- so among any `N + 1` readings of any history one answer was likelier than `1/q` beforehand -/
theorem digits_expected (q N : ℕ) (hq : 2 ≤ q) (hM : Fintype.card Ω = q ^ N) (ω : Ω) :
    ∃ i < N + 1, (fits read ask ω i).card < q * (fits read ask ω (i + 1)).card := by
  by_contra n
  push Not at n
  have := digits read ask q N hq hM ω (N + 1) n
  omega

/-- **If any doubt at all counts**: along a history, the readings whose answer wasn't certain beforehand
(something dropped out) are at most `M - 1` in number, wherever they stand. With `N` digits that is
`q ^ N - 1`, not `N`. -/
theorem any_doubt (ω : Ω) (n : ℕ) :
    ((range n).filter fun i => (fits read ask ω (i + 1)).card < (fits read ask ω i).card).card
      + 1 ≤ Fintype.card Ω := by
  have key : ((range n).filter fun i => (fits read ask ω (i + 1)).card < (fits read ask ω i).card).card
      + (fits read ask ω n).card ≤ Fintype.card Ω := by
    induction n with
    | zero => simpa using Finset.card_le_univ (fits read ask ω 0)
    | succ n ih =>
      have le : (fits read ask ω (n + 1)).card ≤ (fits read ask ω n).card := by
        rw [fits_succ]; exact Finset.card_filter_le _ _
      rw [Finset.range_add_one, Finset.filter_insert]
      split_ifs with h
      · rw [Finset.card_insert_of_notMem (by simp)]; omega
      · omega
  have := fits_pos read ask ω n
  omega

/-! ### Reached, and a control -/

/-- that is reached too: "is it state 0?", "is it state 1?", ... asked of a store with four states: if the
answer is always no, three answers in a row were in doubt -/
theorem reached_slowly : ∀ i : Fin 4, (fits (fun (q : ℕ) (s : Fin 4) => (decide (s.val = q), s)) List.length
    (3 : Fin 4) i.val).card = 4 - i.val := by decide

/-- two bits that change places at every reading; the answer is the first -/
def two : Unit → Bool × Bool → Bool × (Bool × Bool) := fun _ s => (s.1, (s.2, s.1))

/-- **The bound is reached**: two even answers from two hidden bits, whatever the start; the third answer
is then known (nothing drops out any more). -/
theorem reached : ∀ ω, (fits two (fun _ => ()) ω 0).card = 4 ∧ (fits two (fun _ => ()) ω 1).card = 2 ∧
    (fits two (fun _ => ()) ω 2).card = 1 ∧ (fits two (fun _ => ()) ω 3).card = 1 := by decide

omit [Fintype Ω] [DecidableEq A] in
/-- **Control: an endless store never runs dry.** Store: an endless row of digits, each reading gives the
first and moves the row. For every `n`, every list of `n` answers and every further answer `a` there is a
start that gives exactly these. -/
theorem control_endless (a0 : A) (l : List A) :
    ∃ ω : ℕ → A, (go (fun (_ : Unit) (s : ℕ → A) => (s 0, fun i => s (i + 1))) (fun _ => ()) ω l.length).1 = l := by
  refine ⟨fun i => l.getD i a0, ?_⟩
  have key : ∀ n ≤ l.length, go (fun (_ : Unit) (s : ℕ → A) => (s 0, fun i => s (i + 1))) (fun _ => ())
      (fun i => l.getD i a0) n = (l.take n, fun i => l.getD (i + n) a0) := by
    intro n
    induction n with
    | zero => intro _; simp [go]
    | succ n ih =>
      intro hn
      rw [go, ih (by omega)]
      refine Prod.ext ?_ (funext fun i => ?_)
      · have : n < l.length := by omega
        change l.take n ++ [l.getD (0 + n) a0] = l.take (n + 1)
        rw [Nat.zero_add, show l.getD n a0 = l[n] by simp [List.getD_eq_getElem?_getD, this], ← List.take_concat_get' l n this]
      · change l.getD (i + 1 + n) a0 = l.getD (i + (n + 1)) a0
        congr 1; omega
  rw [key _ le_rfl]; simp

end Drain

#print axioms Drain.runs_dry
#print axioms Drain.runs_dry_log
#print axioms Drain.some_answer_expected
#print axioms Drain.digits
#print axioms Drain.digits_expected
#print axioms Drain.any_doubt
#print axioms Drain.reached
#print axioms Drain.reached_slowly
#print axioms Drain.control_endless
