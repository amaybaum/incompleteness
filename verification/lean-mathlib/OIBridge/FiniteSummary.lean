import Mathlib.Data.Set.Card
import Mathlib.SetTheory.Cardinal.NatCard
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-!
# When a finite summary answers every experiment on a deterministic system

`X` is any set of states, `A` any set of actions, `step x a` the state after action `a`, `read x` the visible value.
Neither `X` nor `A` nor the set of visible values needs to be finite.  A test is a finite list `w` of actions followed by one reading;
`observe step read x w` is its result from the start `x`.  Different tests are run from the same start, each on its own copy.

* `FewAnswers step read k` : for every list `L` of at most `k` tests, each with fewer than `k` actions, the starts give at
  most `k` different lists of results.
* `Machine step read k` : there is a summary with `k` values that gives the visible value and is updated by every action from
  its own value alone.  By `predict` it then gives the result of every test of every length.

* `test` : `FewAnswers step read k ↔ Machine step read k`.
* `returnAll` : if `FewAnswers step read k` holds and the action `a` reaches every state, then `a` repeated `k!` times
  gives back the visible value of every start.
* `criterion` : the same finite test for a table of answers without dynamics; `sharp` : there `k` questions can be
  necessary, even if each question may depend on the answers before.
* `unbounded` : the table "is it `q`?" on the natural numbers has no finite summary.
* `chsh_of_means`, `joint_answers_chsh` : the known easy half of Fine's theorem.  If a start `z`, with one law for all settings,
  fixes both answers of one wing, and the answers of the other wing do not depend on the question asked here, then
  `|S| ≤ 2`.  So under these two conditions and `|S| > 2` no summary of one wing's own start, of any size, supplies both of its answers.

Not stated: that a physical system passes the test (it is a condition on all starts, not on a sample of them); that the
summary is a record held by an observer; anything about random dynamics; that `k!` is the least common return time.
-/
open Finset
namespace FiniteSummary

section table
variable {X Q V : Type*} (read : X → Q → V)

def Summary (k : ℕ) : Prop := ∃ (enc : X → Fin k) (out : Fin k → Q → V), ∀ x, out (enc x) = read x

/-- `k+1` starts with different answers are told apart by at most `k` questions. -/
theorem separate {k : ℕ} (xs : Fin (k+1) → X) (h : Function.Injective fun i => read (xs i)) :
    ∃ qs : List Q, qs.length ≤ k ∧ Function.Injective fun i => qs.map (read (xs i)) := by
  induction k with
  | zero => exact ⟨[], le_rfl, fun i j _ => Fin.ext (by omega)⟩
  | succ k ih =>
    obtain ⟨qs, len, sep⟩ := ih (fun i => xs i.succ) fun _ _ e => Fin.succ_inj.mp (h e)
    by_cases col : ∃ i : Fin (k+1), qs.map (read (xs 0)) = qs.map (read (xs i.succ))
    · obtain ⟨i, hi⟩ := col
      obtain ⟨q, hq⟩ : ∃ q, read (xs 0) q ≠ read (xs i.succ) q := by
        by_contra hn; push Not at hn
        exact Fin.succ_ne_zero i (h (funext hn)).symm
      have fresh (j : Fin (k+1)) : (q :: qs).map (read (xs 0)) ≠ (q :: qs).map (read (xs j.succ)) := fun e => by
        obtain ⟨head, tail⟩ := List.cons.inj e
        have ij := sep (hi.symm.trans tail)
        subst j; exact hq head
      refine ⟨q :: qs, by simpa using len, fun a b => ?_⟩
      induction a using Fin.cases <;> induction b using Fin.cases
      · exact fun _ => rfl
      · exact fun e => (fresh _ e).elim
      · exact fun e => (fresh _ e.symm).elim
      · exact fun e => congrArg Fin.succ (sep (List.cons.inj e).2)
    · refine ⟨qs, Nat.le_succ_of_le len, fun a b => ?_⟩
      induction a using Fin.cases <;> induction b using Fin.cases
      · exact fun _ => rfl
      · exact fun e => (col ⟨_, e⟩).elim
      · exact fun e => (col ⟨_, e.symm⟩).elim
      · exact fun e => congrArg Fin.succ (sep e)

/-- at most `k` values, or `k+1` starts with different values -/
theorem values {Y : Type*} (f : X → Y) (k : ℕ) :
    (Set.range f).encard ≤ k ↔ ∀ xs : Fin (k+1) → X, ¬ Function.Injective fun i => f (xs i) := by
  constructor
  · intro h xs inj
    have a := (Set.encard_le_encard (Set.range_comp_subset_range xs f)).trans h
    rw [← Set.image_univ, Function.Injective.encard_image (f := f ∘ xs) inj, Set.encard_univ] at a
    simp only [ENat.card_eq_coe_fintype_card, Fintype.card_fin] at a
    exact absurd (by exact_mod_cast a) (Nat.not_succ_le_self k)
  · intro h
    by_contra hn
    obtain ⟨t, ts, tc⟩ := Set.exists_subset_encard_eq (s := Set.range f) (k := ((k+1 : ℕ) : ℕ∞))
      (by push_cast; exact Order.add_one_le_of_lt (not_le.1 hn))
    have fin : t.Finite := Set.finite_of_encard_eq_coe tc
    have nc : Nat.card t = k+1 := by
      rw [Nat.card_coe_set_eq, Set.ncard, tc]; rfl
    have := fin.to_subtype
    let e := (Finite.equivFinOfCardEq nc).symm
    choose g hg using fun i => ts (e i).2
    refine h g fun i j ij => e.injective (Subtype.ext ?_)
    simpa only [hg] using ij

theorem summary_iff [Nonempty V] (k : ℕ) : (Set.range read).encard ≤ k ↔ Summary read k := by
  constructor
  · intro h
    have fin : (Set.range read).Finite := Set.finite_of_encard_le_coe h
    have := fin.to_subtype
    have c : Nat.card (Set.range read) ≤ k := by
      rw [Nat.card_coe_set_eq]
      exact_mod_cast (fin.cast_ncard_eq).trans_le h
    let e := Finite.equivFin (Set.range read)
    refine ⟨fun x => Fin.castLE c (e ⟨read x, x, rfl⟩),
      fun i => if hi : i.val < Nat.card (Set.range read) then (e.symm ⟨i, hi⟩).1 else fun _ => Classical.arbitrary V,
      fun x => ?_⟩
    beta_reduce; rw [dif_pos (show (Fin.castLE c (e ⟨read x, x, rfl⟩)).val < _ from (e _).isLt)]
    exact congrArg Subtype.val (e.symm_apply_apply _)
  · rintro ⟨enc, out, ok⟩
    refine (values read k).2 fun xs inj => ?_
    have := Fintype.card_le_of_injective (fun i => enc (xs i)) fun i j e => inj (by
      simpa only [ok] using congrArg out e)
    simp at this

/-- **A finite test for a finite summary.** -/
theorem criterion [Nonempty V] (k : ℕ) :
    (∀ qs : List Q, qs.length ≤ k → (Set.range fun x => qs.map (read x)).encard ≤ k) ↔ Summary read k := by
  rw [← summary_iff]
  constructor
  · intro h
    refine (values read k).2 fun xs inj => ?_
    obtain ⟨qs, len, sep⟩ := separate read xs inj
    exact (values _ k).1 (h qs len) xs sep
  · intro h qs _
    refine (values _ k).2 fun xs sep => (values read k).1 h xs fun i j e => sep ?_
    exact congrArg (fun r => qs.map r) e

/-- The table "is it `q`?" has no finite summary. -/
theorem unbounded (k : ℕ) : ¬ Summary (fun n q : ℕ => decide (n = q)) k := by
  rintro ⟨enc, out, ok⟩
  have := Fintype.card_le_of_injective (fun i : Fin (k+1) => enc i.val) fun i j e => by
    have v := congrFun ((ok i.val).symm.trans ((congrArg out e).trans (ok j.val))) j.val
    exact Fin.ext (by simpa using v)
  simp at this

/-- A finite plan of questions, each of which may depend on the answers before. -/
inductive Tree (Q : Type*) where
  | stop
  | ask (q : Q) (next : Bool → Tree Q)

def transcript (r : Q → Bool) : Tree Q → List Bool
  | .stop => []
  | .ask q next => r q :: transcript r (next (r q))

/-- the questions asked if every answer is no -/
def zeroPath : Tree Q → List Q
  | .stop => []
  | .ask q next => q :: zeroPath (next false)

theorem missed (t : Tree Q) (r : Q → Bool) (h : ∀ q ∈ zeroPath t, r q = false) :
    transcript r t = transcript (fun _ => false) t := by
  induction t with
  | stop => rfl
  | ask q next ih =>
    have hq : r q = false := h q (by simp [zeroPath])
    simp only [transcript, hq]
    exact congrArg (List.cons false) (ih false fun a ha => h a (by simp [zeroPath, ha]))

/-- A plan that tells "always no" from each of the `k` tables "yes at `i` alone" asks `k` questions when all answers are no. -/
theorem sharp {k : ℕ} (t : Tree (Fin k))
    (ok : ∀ i : Fin k, transcript (fun q => decide (q = i)) t ≠ transcript (fun _ => false) t) : k ≤ (zeroPath t).length := by
  have sub : List.finRange k ⊆ zeroPath t := fun i _ => by
    by_contra hn
    exact ok i (missed t _ fun q hq => by simpa using fun e : q = i => hn (e ▸ hq))
  simpa using (List.nodup_finRange k).length_le_of_subset sub
end table

section dynamics
variable {X A V : Type*} (step : X → A → X) (read : X → V)

/-- the visible value after the actions `w` -/
def observe (x : X) : List A → V
  | [] => read x
  | a :: w => observe (step x a) w

/-- at most `k` different lists of results for any at most `k` tests with fewer than `k` actions each -/
def FewAnswers (k : ℕ) : Prop := ∀ L : List (List A), L.length ≤ k → (∀ w ∈ L, w.length < k) →
  (Set.range fun x => L.map (observe step read x)).encard ≤ k

/-- a summary with `k` values that gives the reading and is updated by each action -/
def Machine (k : ℕ) : Prop := ∃ (enc : X → Fin k) (out : Fin k → V) (next : Fin k → A → Fin k),
  (∀ x, out (enc x) = read x) ∧ ∀ x a, next (enc x) a = enc (step x a)

/-- Such a summary gives the result of every test, of any length. -/
theorem predict {k : ℕ} (enc : X → Fin k) (out : Fin k → V) (next : Fin k → A → Fin k) (rd : ∀ x, out (enc x) = read x)
    (mv : ∀ x a, next (enc x) a = enc (step x a)) (w : List A) (x : X) : observe next out (enc x) w = observe step read x w := by
  induction w generalizing x with
  | nil => exact rd x
  | cons a w ih => simp only [observe, mv, ih]

/-- no test with fewer than `n` actions tells `x` from `y` -/
def Same (n : ℕ) (x y : X) : Prop := ∀ w : List A, w.length < n → observe step read x w = observe step read y w
def Stable (n : ℕ) : Prop := ∀ x y, Same step read n x y → Same step read (n+1) x y

theorem same_succ {n : ℕ} {x y : X} :
    Same step read (n+1) x y ↔ read x = read y ∧ ∀ a, Same step read n (step x a) (step y a) := by
  refine ⟨fun h => ⟨h [] (by simp), fun a w hw => h (a :: w) (by simpa using hw)⟩, fun h w hw => ?_⟩
  cases w with
  | nil => exact h.1
  | cons a w => exact h.2 a w (by simpa using hw)

theorem propagate {n : ℕ} (h : Stable step read n) : Stable step read (n+1) := fun _ _ g =>
  (same_succ step read).2 ⟨((same_succ step read).1 g).1, fun a => h _ _ (((same_succ step read).1 g).2 a)⟩

/-- As long as longer tests tell more, there are more than `n` starts that tests with fewer than `n` actions tell apart. -/
theorem growth {n : ℕ} (h : ¬ Stable step read n) :
    ∃ xs : Fin (n+1) → X, ∀ i j, Same step read n (xs i) (xs j) → i = j := by
  induction n with
  | zero =>
    unfold Stable at h; push Not at h
    obtain ⟨x, -⟩ := h
    exact ⟨fun _ => x, fun i j _ => Fin.ext (by omega)⟩
  | succ n ih =>
    have hs : ¬ Stable step read n := fun g => h (propagate step read g)
    obtain ⟨xs, sep⟩ := ih hs
    have short {x y} (e : Same step read (n+1) x y) : Same step read n x y := fun w hw => e w (by omega)
    obtain ⟨z, hz⟩ : ∃ z, ∀ i, ¬ Same step read (n+1) z (xs i) := by
      unfold Stable at hs; push Not at hs
      obtain ⟨x, y, e, ne⟩ := hs
      by_contra hn; push Not at hn
      obtain ⟨i, hi⟩ := hn x
      obtain ⟨j, hj⟩ := hn y
      have ij : i = j := sep i j fun w hw => ((short hi w hw).symm.trans (e w hw)).trans (short hj w hw)
      subst ij
      exact ne fun w hw => (hi w hw).trans (hj w hw).symm
    refine ⟨Fin.cases z xs, fun a b => ?_⟩
    induction a using Fin.cases <;> induction b using Fin.cases
    · exact fun _ => rfl
    · exact fun e => (hz _ e).elim
    · exact fun e => (hz _ fun w hw => (e w hw).symm).elim
    · exact fun e => congrArg Fin.succ (sep _ _ (short e))

/-- **Finite test.**  A summary with `k` values that every action updates exists exactly if any at most `k` tests with fewer
than `k` actions each give at most `k` different lists of results over all starts. -/
theorem test [Nonempty V] (k : ℕ) : FewAnswers step read k ↔ Machine step read k := by
  constructor
  · intro h
    obtain ⟨enc₀, out₀, ok₀⟩ := (criterion (fun x (w : {w : List A // w.length < k}) => observe step read x w.1) k).1 fun qs hq => by
      simpa [List.map_map, Function.comp_def] using h (qs.map Subtype.val) (by simpa using hq) (by simp +contextual)
    have same {x y} (e : enc₀ x = enc₀ y) : Same step read k x y := fun w hw =>
      congrFun ((ok₀ x).symm.trans ((congrArg out₀ e).trans (ok₀ y))) ⟨w, hw⟩
    have stable : Stable step read k := by
      by_contra hn
      obtain ⟨xs, sep⟩ := growth step read hn
      have := Fintype.card_le_of_injective (fun i => enc₀ (xs i)) fun i j e => sep i j (same e)
      simp at this
    -- one chosen start for every class
    let rep : X → X := fun x => Classical.choose (⟨x, fun _ _ => rfl⟩ : ∃ y, Same step read k x y)
    let sound (x : X) : Same step read k x (rep x) := Classical.choose_spec (⟨x, fun _ _ => rfl⟩ : ∃ y, Same step read k x y)
    have repEq {x y} (e : Same step read k x y) : rep x = rep y := by
      have : (fun z => Same step read k x z) = fun z => Same step read k y z := funext fun z =>
        propext ⟨fun g w hw => (e w hw).symm.trans (g w hw), fun g w hw => (e w hw).trans (g w hw)⟩
      simp only [rep]; congr 1
    let enc := fun x => enc₀ (rep x)
    have back {x y} (e : enc x = enc y) : Same step read (k+1) x y := stable x y fun w hw =>
      ((sound x w hw).trans (same e w hw)).trans (sound y w hw).symm
    classical
    refine ⟨enc, fun i => if h : ∃ x, enc x = i then read h.choose else Classical.arbitrary V,
      fun i a => if h : ∃ x, enc x = i then enc (step h.choose a) else i, fun x => ?_, fun x a => ?_⟩
    · have hx : ∃ y, enc y = enc x := ⟨x, rfl⟩
      beta_reduce; rw [dif_pos hx]
      exact ((same_succ step read).1 (back hx.choose_spec)).1
    · have hx : ∃ y, enc y = enc x := ⟨x, rfl⟩
      beta_reduce; rw [dif_pos hx]
      exact congrArg enc₀ (repEq (((same_succ step read).1 (back hx.choose_spec)).2 a))
  · rintro ⟨enc, out, next, rd, mv⟩ L _ _
    refine (values _ k).2 fun xs sep => ?_
    have := Fintype.card_le_of_injective (fun i => enc (xs i)) fun i j e => sep (by
      refine congrArg (fun r => L.map r) (funext fun w => ?_)
      rw [← predict step read enc out next rd mv, ← predict step read enc out next rd mv]; exact congrArg (observe next out · w) e)
    simp at this

/-- **Common return.**  Only the repeated action has to reach every state. -/
theorem returnAll [Nonempty V] {k : ℕ} (few : FewAnswers step read k) (a : A) (onto : Function.Surjective fun x => step x a) (x : X) :
    read ((fun y => step y a)^[k.factorial] x) = read x := by
  obtain ⟨enc, out, next, rd, mv⟩ := (test step read k).1 few
  let t : Set.range enc → Set.range enc := fun i => ⟨next i.1 a, by
    obtain ⟨_, y, rfl⟩ := i; exact ⟨step y a, (mv y a).symm⟩⟩
  have ts : Function.Surjective t := by
    rintro ⟨_, y, rfl⟩
    obtain ⟨z, hz⟩ := onto y
    exact ⟨⟨enc z, z, rfl⟩, Subtype.ext (by simpa [t, mv] using congrArg enc hz)⟩
  have ti := Finite.injective_iff_surjective.2 ts
  have follow (m : ℕ) (y : X) : (t^[m] ⟨enc y, y, rfl⟩).1 = enc ((fun y => step y a)^[m] y) := by
    induction m generalizing y with
    | zero => rfl
    | succ m ih =>
      simp only [Function.iterate_succ, Function.comp]
      rw [← ih]; congr 2; exact Subtype.ext (mv y a)
  classical
  let e : Set.range enc := ⟨enc x, x, rfl⟩
  have pos : 0 < Function.minimalPeriod t e := Function.minimalPeriod_pos_of_mem_periodicPts (ti.mem_periodicPts e)
  have le : Function.minimalPeriod t e ≤ k := by
    have := (Function.minimalPeriod_le_card (f := t) (x := e)).trans (Fintype.card_subtype_le _)
    simpa using this
  have fix : t^[k.factorial] e = e := Function.isPeriodicPt_iff_minimalPeriod_dvd.2 (Nat.dvd_factorial pos le)
  have := (follow k.factorial x).symm.trans (congrArg Subtype.val fix)
  rw [← rd, this, rd]
end dynamics

section wings
variable {Z : Type*} [Fintype Z]
/-- `a0 a1` : this wing's two answers given the start `z`; `b0 b1` : the far answers, or their means given `z`, each in a run of its own. -/
theorem chsh_of_means (μ : Z → ℝ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (a0 a1 b0 b1 : Z → ℝ)
    (ha0 : ∀ z, |a0 z| ≤ 1) (ha1 : ∀ z, |a1 z| ≤ 1) (hb0 : ∀ z, |b0 z| ≤ 1) (hb1 : ∀ z, |b1 z| ≤ 1) :
    |∑ z, μ z * (a0 z * b0 z) + ∑ z, μ z * (a0 z * b1 z) + ∑ z, μ z * (a1 z * b0 z) - ∑ z, μ z * (a1 z * b1 z)| ≤ 2 := by
  have key (z : Z) : |a0 z * b0 z + a0 z * b1 z + a1 z * b0 z - a1 z * b1 z| ≤ 2 := by
    have h1 : |a0 z * (b0 z + b1 z)| ≤ |b0 z + b1 z| := by
      rw [abs_mul]; exact mul_le_of_le_one_left (abs_nonneg _) (ha0 z)
    have h2 : |a1 z * (b0 z - b1 z)| ≤ |b0 z - b1 z| := by
      rw [abs_mul]; exact mul_le_of_le_one_left (abs_nonneg _) (ha1 z)
    have h3 : |b0 z + b1 z| + |b0 z - b1 z| ≤ 2 := by
      obtain ⟨p, q⟩ := abs_le.1 (hb0 z); obtain ⟨r, s⟩ := abs_le.1 (hb1 z)
      cases abs_cases (b0 z + b1 z) <;> cases abs_cases (b0 z - b1 z) <;> linarith
    calc _ = |a0 z * (b0 z + b1 z) + a1 z * (b0 z - b1 z)| := by congr 1; ring
      _ ≤ _ := (abs_add_le _ _).trans (by linarith)
  calc _ = |∑ z, μ z * (a0 z * b0 z + a0 z * b1 z + a1 z * b0 z - a1 z * b1 z)| := by
        simp only [mul_add, mul_sub, sum_add_distrib, sum_sub_distrib]
    _ ≤ ∑ z, μ z * 2 := (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun z _ => by
        rw [abs_mul, abs_of_nonneg (pos z)]; exact mul_le_mul_of_nonneg_left (key z) (pos z))
    _ = 2 := by rw [← sum_mul, one, one_mul]

/-- **Known (easy half of Fine's theorem).**  Both answers of both wings fixed by one start with one law: the CHSH value is at most 2 in size. -/
theorem joint_answers_chsh (μ : Z → ℝ) (pos : ∀ z, 0 ≤ μ z) (one : ∑ z, μ z = 1) (a0 a1 b0 b1 : Z → ℝ)
    (ha0 : ∀ z, a0 z = 1 ∨ a0 z = -1) (ha1 : ∀ z, a1 z = 1 ∨ a1 z = -1)
    (hb0 : ∀ z, b0 z = 1 ∨ b0 z = -1) (hb1 : ∀ z, b1 z = 1 ∨ b1 z = -1) :
    |∑ z, μ z * (a0 z * b0 z) + ∑ z, μ z * (a0 z * b1 z) + ∑ z, μ z * (a1 z * b0 z) - ∑ z, μ z * (a1 z * b1 z)| ≤ 2 := by
  have u {r : ℝ} (h : r = 1 ∨ r = -1) : |r| ≤ 1 := by rcases h with rfl | rfl <;> simp
  exact chsh_of_means μ pos one a0 a1 b0 b1 (fun z => u (ha0 z)) (fun z => u (ha1 z)) (fun z => u (hb0 z)) fun z => u (hb1 z)
end wings
end FiniteSummary
#print axioms FiniteSummary.criterion
#print axioms FiniteSummary.sharp
#print axioms FiniteSummary.unbounded
#print axioms FiniteSummary.predict
#print axioms FiniteSummary.test
#print axioms FiniteSummary.returnAll
#print axioms FiniteSummary.chsh_of_means
#print axioms FiniteSummary.joint_answers_chsh
