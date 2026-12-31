import Mathlib
/-! W4.  Recovery against survival, for any device with a finite number of states.  No law of the world is assumed, reversible or not.
O = states of the device, I = what can arrive in one tick.  The outside may react: arrivals are any function of the whole start of the world. -/
namespace Recover
open Finset

variable {O I : Type*}

/-- state after a word of arrivals -/
def run (δ : O → I → O) : O → List I → O := List.foldl δ

/-! ## 1. Bandwidth: what is new and what is old share one door -/

/-- **Window law.**  Ω = possible starts of the world, `st` = state of the device at the beginning of a window, `arr` = what arrives in the window, always a member
of the set Wk of arrival words the device tolerates.  If the facts `m` (old or new) can be read from device and arrivals at the end, there are at most |O|·|Wk| of them. -/
theorem window [Fintype O] {Ω A M : Type*} [Fintype M] (st : Ω → O) (arr : Ω → A) (Wk : Finset A)
    (tol : ∀ ω, arr ω ∈ Wk) (m : Ω → M) (all : Function.Surjective m) (read : O → A → M) (ok : ∀ ω, read (st ω) (arr ω) = m ω) :
    Fintype.card M ≤ Fintype.card O * Wk.card := by
  classical
  have : (univ : Finset M) ⊆ ((univ : Finset O) ×ˢ Wk).image fun p => read p.1 p.2 := by
    intro x _
    obtain ⟨ω, rfl⟩ := all x
    exact mem_image.2 ⟨(st ω, arr ω), mem_product.2 ⟨mem_univ _, tol ω⟩, ok ω⟩
  calc Fintype.card M = (univ : Finset M).card := rfl
    _ ≤ _ := card_le_card this
    _ ≤ _ := card_image_le
    _ = _ := by rw [card_product, card_univ]

/-- N old free bits and n new free bits in one window: 2^(N+n) ≤ |O|·|Wk|. -/
theorem old_and_new [Fintype O] {Ω A : Type*} {N n : ℕ} (st : Ω → O) (arr : Ω → A) (Wk : Finset A) (tol : ∀ ω, arr ω ∈ Wk)
    (old : Ω → Fin N → Bool) (new : Ω → Fin n → Bool) (all : Function.Surjective fun ω => (old ω, new ω))
    (read : O → A → (Fin N → Bool) × (Fin n → Bool)) (ok : ∀ ω, read (st ω) (arr ω) = (old ω, new ω)) :
    2 ^ (N + n) ≤ Fintype.card O * Wk.card := by
  have h := window st arr Wk tol _ all read ok
  simpa [pow_add] using h

/-- **Who takes in new bits at the full tolerated rate gets back at most what it carries.** -/
theorem full_rate [Fintype O] {Ω A : Type*} {N n : ℕ} (st : Ω → O) (arr : Ω → A) (Wk : Finset A) (tol : ∀ ω, arr ω ∈ Wk)
    (old : Ω → Fin N → Bool) (new : Ω → Fin n → Bool) (all : Function.Surjective fun ω => (old ω, new ω))
    (read : O → A → (Fin N → Bool) × (Fin n → Bool)) (ok : ∀ ω, read (st ω) (arr ω) = (old ω, new ω)) (full : Wk.card ≤ 2 ^ n) :
    2 ^ N ≤ Fintype.card O := by
  have h := old_and_new st arr Wk tol old new all read ok
  rw [pow_add] at h
  exact Nat.le_of_mul_le_mul_right (h.trans (Nat.mul_le_mul_left _ full)) (by positivity)

/-- **Revisit law.**  Bits per tick: r new, w tolerated, C carried.  If at every time t > 0 all of the share f of the history (f·r·t bits) is seen again
before time κt, then κ - 1 ≥ f·r/(w - r); so r < w.  (`h` is `old_and_new` in logarithms.) -/
theorem revisit {f r w C κ : ℝ} (hf : 0 < f) (hr : 0 < r) (hκ : 1 < κ)
    (h : ∀ t : ℝ, 0 < t → f*r*t + r*((κ-1)*t) ≤ C + w*((κ-1)*t)) : r < w ∧ f*r/(w-r) ≤ κ-1 := by
  have key : f*r ≤ (w-r)*(κ-1) := by
    by_contra c
    push Not at c
    obtain ⟨t, ht⟩ := exists_gt (max 0 (C/(f*r-(w-r)*(κ-1))))
    have h1 := h t (lt_of_le_of_lt (le_max_left _ _) ht)
    have h2 := (div_lt_iff₀ (by linarith)).1 (lt_of_le_of_lt (le_max_right _ _) ht)
    nlinarith
  have p : 0 < f*r := mul_pos hf hr
  have q : 0 < w - r := by
    by_contra c; push Not at c
    nlinarith
  exact ⟨by linarith, (div_le_iff₀ q).2 (by linarith)⟩

/-- **Fixed patience.**  If whatever is fetched must come within a fixed time (w·L bits at most, C carried), the share of a history of t·r bits goes to 0. -/
theorem patience {r w C L : ℝ} (hr : 0 < r) (f : ℝ → ℝ) (h : ∀ t, 0 < t → 0 ≤ f t ∧ f t * r * t ≤ C + w*L) :
    Filter.Tendsto f Filter.atTop (nhds 0) := by
  have u : Filter.Tendsto (fun t : ℝ => (C+w*L)/r * t⁻¹) Filter.atTop (nhds 0) := by simpa using tendsto_inv_atTop_zero.const_mul ((C+w*L)/r)
  refine squeeze_zero' ?_ ?_ u
  · filter_upwards [Filter.eventually_gt_atTop 0] with t ht using (h t ht).1
  · filter_upwards [Filter.eventually_gt_atTop 0] with t ht
    have := (h t ht).2
    rw [← div_eq_mul_inv, div_div, le_div_iff₀ (mul_pos hr ht)]; linarith

/-- **On demand.**  The question i arrives at tick t.  Within τ ticks only the part B of the world within distance τ can take part (speed limit), so the answer is a
function of B at tick t and of i.  If every one of N free old bits is answered rightly, 2^N ≤ number of states of B. -/
theorem on_demand {Ω B : Type*} [Fintype B] {N : ℕ} (near : Ω → B) (old : Ω → Fin N → Bool) (all : Function.Surjective old)
    (answer : B → Fin N → Bool) (ok : ∀ ω i, answer (near ω) i = old ω i) : 2 ^ N ≤ Fintype.card B := by
  have : Function.Surjective answer := fun h => by
    obtain ⟨ω, rfl⟩ := all h
    exact ⟨near ω, funext (ok ω)⟩
  simpa using Fintype.card_le_of_surjective _ this

/-- **A distant fact cannot even be named inside.**  More dates than states: two dated facts are the same state. -/
theorem no_name [Fintype O] {D : Type*} [Fintype D] (more : Fintype.card O < Fintype.card D) (s : D → O) : ∃ i j, i ≠ j ∧ s i = s j :=
  Fintype.exists_ne_map_eq_of_card_lt s more

/-! ## 2. Endless function among unknown arrivals means function under every arrival; and then the past cannot be certified -/

/-- a law for arrivals: chance of the next arrival, given everything that arrived before.  It may react to the device in any way
(the state is a function of the start and the arrivals). -/
structure Law (I : Type*) [Fintype I] (d : ℝ) where
  μ : List I → I → ℝ
  one : ∀ h, ∑ i, μ h i = 1
  /-- nothing is ever excluded: each arrival has chance at least d -/
  low : ∀ h i, d ≤ μ h i

variable [Fintype I] {d : ℝ}
/-- chance of the word u after h -/
def pr (P : Law I d) : List I → List I → ℝ
  | _, [] => 1
  | h, i :: u => P.μ h i * pr P (h ++ [i]) u
theorem pr_low (P : Law I d) (hd : 0 ≤ d) : ∀ (u h : List I), d ^ u.length ≤ pr P h u
  | [], h => by simp [pr]
  | i :: u, h => by
    have := pr_low P hd u (h ++ [i])
    simp only [pr, List.length_cons, pow_succ']
    exact mul_le_mul (P.low h i) this (by positivity) (hd.trans (P.low h i))

/-- the device lasts through the word u: every state on the way is good -/
def lasts (δ : O → I → O) (Good : O → Prop) (s : O) (u : List I) : Prop := ∀ v, v <+: u → Good (run δ s v)
open Classical in
/-- chance to last n more ticks, from state s after the arrivals h -/
noncomputable def surv (δ : O → I → O) (Good : O → Prop) (P : Law I d) : ℕ → List I → O → ℝ
  | 0, _, s => if Good s then 1 else 0
  | n+1, h, s => if Good s then ∑ i, P.μ h i * surv δ Good P n (h ++ [i]) (δ s i) else 0

theorem surv_le_one (δ : O → I → O) (Good : O → Prop) (P : Law I d) (hd : 0 ≤ d) : ∀ n h s, 0 ≤ surv δ Good P n h s ∧ surv δ Good P n h s ≤ 1
  | 0, h, s => by unfold surv; split <;> norm_num
  | n+1, h, s => by
    unfold surv
    split
    · refine ⟨sum_nonneg fun i _ => mul_nonneg (hd.trans (P.low h i)) (surv_le_one δ Good P hd n _ _).1, ?_⟩
      rw [← P.one h]
      exact sum_le_sum fun i _ => mul_le_of_le_one_right (hd.trans (P.low h i)) (surv_le_one δ Good P hd n _ _).2
    · norm_num

open Classical in
/-- Q = any set of states that arrivals cannot leave (for example: all states that can be reached).  If some word of length ≤ L kills, and after L ticks the chance is at most c, then it is at most (1 - d^L)·c -/
theorem one_round (δ : O → I → O) (Good : O → Prop) (P : Law I d) (hd : 0 ≤ d) (hd1 : d ≤ 1) (Q : O → Prop) (Qc : ∀ s i, Q s → Q (δ s i))
    {c : ℝ} (hc : 0 ≤ c) (n : ℕ) (later : ∀ h s, Q s → surv δ Good P n h s ≤ c) :
    ∀ (L : ℕ) (h : List I) (s : O) (u : List I), Q s → u.length ≤ L → ¬ Good (run δ s u) → surv δ Good P (n+L) h s ≤ (1 - d^L) * c := by
  have nokill : ∀ (L : ℕ) (h : List I) (s : O), Q s → surv δ Good P (n+L) h s ≤ c := by
    intro L
    induction L with
    | zero => exact later
    | succ L ih =>
      intro h s q
      rw [← Nat.add_assoc]; unfold surv
      split
      · calc ∑ i, P.μ h i * surv δ Good P (n+L) (h++[i]) (δ s i) ≤ ∑ i, P.μ h i * c :=
              sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (ih _ _ (Qc s i q)) (hd.trans (P.low h i))
          _ = c := by rw [← sum_mul, P.one, one_mul]
      · exact hc
  intro L
  induction L with
  | zero =>
    intro h s u q hu bad
    have : u = [] := List.length_eq_zero_iff.1 (by omega)
    subst this
    have b : ¬ Good s := bad
    have : surv δ Good P n h s = 0 := by cases n <;> simp [surv, b]
    simp [this]
  | succ L ih =>
    intro h s u q hu bad
    have pL : d^(L+1) ≤ 1 := pow_le_one₀ hd hd1
    rw [← Nat.add_assoc]; unfold surv
    split
    case isFalse => exact mul_nonneg (by linarith) hc
    case isTrue g =>
      cases u with
      | nil => exact absurd g bad
      | cons j u =>
        have e := ih (h++[j]) (δ s j) u (Qc s j q) (by simpa using hu) bad
        have lj := P.low h j
        have qL : (0:ℝ) ≤ d^L := by positivity
        calc ∑ i, P.μ h i * surv δ Good P (n+L) (h++[i]) (δ s i)
            ≤ ∑ i, (P.μ h i * c - if i = j then P.μ h j * (d^L*c) else 0) := by
              refine sum_le_sum fun i _ => ?_
              split
              · next e' => subst e'; nlinarith [mul_le_mul_of_nonneg_left e (hd.trans lj)]
              · simpa using mul_le_mul_of_nonneg_left (nokill L _ _ (Qc s i q)) (hd.trans (P.low h i))
          _ = c - P.μ h j * (d^L*c) := by rw [sum_sub_distrib, ← sum_mul, P.one, one_mul]; simp
          _ ≤ (1 - d^(L+1)) * c := by
              have := mul_le_mul_of_nonneg_right lj (mul_nonneg qL hc)
              rw [pow_succ']; nlinarith

/-- **Lasting for ever = lasting under everything.**  If from every state some word of at most L arrivals breaks the function, the chance to last kL ticks is
at most (1 - d^L)^k, for every law of arrivals that never excludes anything, reacting or not. -/
theorem dies (δ : O → I → O) (Good : O → Prop) (P : Law I d) (hd : 0 ≤ d) (hd1 : d ≤ 1) (Q : O → Prop) (Qc : ∀ s i, Q s → Q (δ s i)) (L : ℕ)
    (kill : ∀ s, Q s → ∃ u : List I, u.length ≤ L ∧ ¬ Good (run δ s u)) : ∀ (k : ℕ) h s, Q s → surv δ Good P (k*L) h s ≤ (1 - d^L)^k
  | 0, h, s, _ => by simpa using (surv_le_one δ Good P hd 0 h s).2
  | k+1, h, s, q => by
    obtain ⟨u, hu, bad⟩ := kill s q
    have pL : d^L ≤ 1 := pow_le_one₀ hd hd1
    have := one_round δ Good P hd hd1 Q Qc (pow_nonneg (by linarith : (0:ℝ) ≤ 1 - d^L) k) (k*L) (dies δ Good P hd hd1 Q Qc L kill k) L h s u q hu bad
    rw [Nat.succ_mul, pow_succ']; exact this

omit [Fintype I] in
/-- For finitely many states: either some state that can be reached functions under EVERY word of arrivals, or one length L of killing words serves for all. -/
theorem either [Fintype O] (δ : O → I → O) (Good : O → Prop) (Q : O → Prop) :
    (∃ s, Q s ∧ ∀ u : List I, Good (run δ s u)) ∨ ∃ L, ∀ s, Q s → ∃ u : List I, u.length ≤ L ∧ ¬ Good (run δ s u) := by
  classical
  by_cases h : ∃ s, Q s ∧ ∀ u : List I, Good (run δ s u)
  · exact Or.inl h
  · push Not at h
    have h' : ∀ s, ∃ u : List I, Q s → ¬ Good (run δ s u) := fun s => by
      by_cases q : Q s
      · obtain ⟨u, hu⟩ := h s q; exact ⟨u, fun _ => hu⟩
      · exact ⟨[], fun q' => absurd q' q⟩
    choose u hu using h'
    exact Or.inr ⟨univ.sup fun s => (u s).length, fun s q => ⟨u s, le_sup (f := fun s => (u s).length) (mem_univ s), hu s q⟩⟩

/-- **Endless function with a chance that does not fade needs a state, reachable from the start, that functions under every arrival whatsoever.** -/
theorem endless_needs_universal [Fintype O] (δ : O → I → O) (Good : O → Prop) (P : Law I d) (hd : 0 < d) (hd1 : d ≤ 1) (s0 : O) (c : ℝ) (hc : 0 < c)
    (lasting : ∀ n, c ≤ surv δ Good P n [] s0) : ∃ s, (∃ v, run δ s0 v = s) ∧ ∀ u : List I, Good (run δ s u) := by
  rcases either δ Good (fun s => ∃ v, run δ s0 v = s) with h | ⟨L, kill⟩
  · exact h
  · exfalso
    have p0 : 0 < d^L := by positivity
    have p1 : d^L ≤ 1 := pow_le_one₀ hd.le hd1
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hc (show 1 - d^L < 1 by linarith)
    have := dies δ Good P hd.le hd1 _ (fun s i ⟨v, e⟩ => ⟨v ++ [i], by rw [← e]; simp [run]⟩) L kill k [] s0 ⟨[], rfl⟩
    linarith [lasting (k*L)]

/-- **No certainty about a lost fact.**  Two pasts h, h' (with any two laws of arrivals P, P') leave the device in the same state s.  Whatever it does during the
next L ticks, the chance to answer "h'" after h plus the chance to answer "h" after h' is at least (|I|·d)^L. -/
theorem never_certain (P P' : Law I d) (hd : 0 ≤ d) (h h' : List I) (L : ℕ) (ans : (Fin L → I) → Bool) :
    ((Fintype.card I : ℝ) * d)^L ≤ ∑ u, (if ans u then pr P h (List.ofFn u) else pr P' h' (List.ofFn u)) := by
  classical
  calc ((Fintype.card I : ℝ) * d)^L = ∑ _u : Fin L → I, d^L := by simp [mul_pow]
    _ ≤ _ := sum_le_sum fun u _ => by
      have a := pr_low P hd (List.ofFn u) h
      have b := pr_low P' hd (List.ofFn u) h'
      simp only [List.length_ofFn] at a b
      split <;> assumption

/-- two such pasts exist as soon as there are more words of length n than states -/
theorem same_state [Fintype O] (δ : O → I → O) (s : O) (n : ℕ) (more : Fintype.card O < Fintype.card I ^ n) :
    ∃ u v : Fin n → I, u ≠ v ∧ ∀ w : List I, run δ s (List.ofFn u ++ w) = run δ s (List.ofFn v ++ w) := by
  classical
  obtain ⟨u, v, ne, e⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun u : Fin n → I => run δ s (List.ofFn u)) (by simpa using more)
  refine ⟨u, v, ne, fun w => ?_⟩
  simp only [run, List.foldl_append] at *
  rw [e]
omit [Fintype I] in
/-- **Silence about what is lost.**  After two pasts with different truth m ≠ m' the device is in the same state s.  If what it states about m is right under every
later arrival, in both cases, then it never states anything about m again. -/
theorem silent {M : Type*} (δ : O → I → O) (states : O → Option M) (s : O) (m m' : M) (ne : m ≠ m')
    (right : ∀ u x, states (run δ s u) = some x → x = m) (right' : ∀ u x, states (run δ s u) = some x → x = m') : ∀ u, states (run δ s u) = none := by
  intro u
  cases h : states (run δ s u) with
  | none => rfl
  | some x => exact absurd ((right u x h).symm.trans (right' u x h)) ne
end Recover
#print axioms Recover.old_and_new
#print axioms Recover.full_rate
#print axioms Recover.revisit
#print axioms Recover.patience
#print axioms Recover.on_demand
#print axioms Recover.no_name
#print axioms Recover.dies
#print axioms Recover.endless_needs_universal
#print axioms Recover.never_certain
#print axioms Recover.same_state
#print axioms Recover.silent
