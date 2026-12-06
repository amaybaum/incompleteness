import ForwardOrder
import Mathlib.Analysis.Convex.DoublyStochasticMatrix

/-!
# Intervened statistics of a reversible description: the necessity side (#1741, REV-OBS)

Setting: finite `V`, `H`, an update `G : V × H → V × H`, an intervention alphabet `A` acting on the
visible coordinate by `τ : A → V → V`, and the uniform prior on `H`. An experiment of horizon `K` is a
root `x`, a word `a_1 … a_K` and the record `X_0 = x, X_1, …, X_K`; before step `k` the intervention
`a_k` maps the visible coordinate, then the update acts (`run`, `record`). Its statistics are the
rooted laws `law G τ w x r`, the probability of the record `r` under the uniform prior.

`𝔈_perm`: every `τ a` is a permutation of `V`. `𝔈_reset`: `τ a` is any map (writes); the passive
experiment is the word of identity letters. A reversible description is a bijection `φ` of a finite
`V × H'` with the uniform prior on `H'`, read under the same `τ` (`Matches F φ K`).

Contents.
* `marg_mem_doublyStochastic`: the visible marginal of any bijection of `V × H'` under the uniform
  prior is doubly stochastic; `run_bijective`, `intervened_marginal_doublyStochastic`: hence every
  intervened marginal of a uniform-prior bijection, for every word with bijective letters (the
  plan's necessity lemma, every carrier size).
* `sum_cnt_cons_bijective`: for a uniform-prior bijection and a bijective first letter, the
  root-summed count of the record after the first step is the rooted count of the remaining word
  (stationarity of the uniform measure). `StatCond F τ K` is that identity for `F`'s own
  statistics; `statCond_of_matches`: every `F` matched at horizon `K` by some uniform-prior finite
  bijection satisfies it; `not_matches_of_not_statCond`: its failure separates `F` from every
  reversible description, every carrier size.
* Named models: the six-state map fails `StatCond` at `K = 2` in `𝔈_perm` (step, flip, step) and
  in `𝔈_reset` (step, reset to `0`, step), with intervened marginal `[[1,0],[2/3,1/3]]`; the probe
  `F(x,h) = g(h)` fails it at `K = 2` with the passive word; both are matched at `K = 1`.
* Passive controls (plan §6): G ⇒ E1; E2 ⇒ E1; the swap `(x,h) ↦ (h,x)` and the six-state map
  satisfy E2 (reflection matrices); a constant map fails E1; `Γ_t = J/2` for `t = 1, 2, 3` fails
  E2; the T5 threshold lemma and NR ⇒ FI∞ ∧ W4. Specialization to bijections through REV-FR's
  `toForward`: `rootedMap_uniform_doublyStochastic`, `nr_of_bijective`.

Scope: finite carriers, rooted preparations, the uniform prior.
-/

namespace OIBridge
namespace InterventionNecessity

open Finset Matrix ForwardRootedReturn ForwardChannel ForwardOrder

section Experiments

variable {V H A : Type*}

/-- The state after the word `w`: before each step its letter maps the visible coordinate. -/
def run (G : V × H → V × H) (τ : A → V → V) : List A → V × H → V × H
  | [], z => z
  | a :: w, z => run G τ w (G (τ a z.1, z.2))

/-- The visible record of the word `w` from `z`: the root, then the visible value after each step. -/
def record (G : V × H → V × H) (τ : A → V → V) : List A → V × H → List V
  | [], z => [z.1]
  | a :: w, z => z.1 :: record G τ w (G (τ a z.1, z.2))

theorem record_cons (G : V × H → V × H) (τ : A → V → V) (a : A) (w : List A) (z : V × H) :
    record G τ (a :: w) z = z.1 :: record G τ w (G (τ a z.1, z.2)) := rfl

theorem record_head (G : V × H → V × H) (τ : A → V → V) :
    ∀ (w : List A) (z : V × H), ∃ r, record G τ w z = z.1 :: r
  | [], _ => ⟨[], rfl⟩
  | _ :: _, _ => ⟨_, rfl⟩

variable [Fintype H] [DecidableEq V]

/-- The rooted law of the record `r` of the word `w` from the root `x`, uniform prior on `H`. -/
noncomputable def law (G : V × H → V × H) (τ : A → V → V) (w : List A) (x : V) (r : List V) : ℚ :=
  ((univ.filter fun h : H => record G τ w (x, h) = r).card : ℚ) / Fintype.card H

/-- A reversible description `φ` on `V × H'` reproduces `F`'s statistics up to horizon `K`. -/
def Matches {H' : Type*} [Fintype H'] (F : V × H → V × H) (φ : Equiv.Perm (V × H'))
    (τ : A → V → V) (K : ℕ) : Prop :=
  ∀ w : List A, w.length ≤ K → ∀ x : V, ∀ r : List V, law φ τ w x r = law F τ w x r

/-- The count of hidden values with a given record. -/
def cnt (G : V × H → V × H) (τ : A → V → V) (w : List A) (x : V) (r : List V) : ℕ :=
  (univ.filter fun h : H => record G τ w (x, h) = r).card

/-- **Stationarity condition** at horizon `K`, in counts: for every bijective first letter `a` and
every word `a :: w` of length at most `K`, the root-summed count of the record `y :: u` after the
first step equals the count of the record `y :: u` of `w` from the root `y`. -/
def StatCond [Fintype V] (F : V × H → V × H) (τ : A → V → V) (K : ℕ) : Prop :=
  ∀ a : A, Function.Bijective (τ a) → ∀ w : List A, w.length + 1 ≤ K → ∀ y : V, ∀ u : List V,
    ∑ x : V, cnt F τ (a :: w) x (x :: y :: u) = cnt F τ w y (y :: u)

end Experiments

/-! ### The doubly stochastic lemma -/

section Marginal

variable {V H' : Type*} [Fintype V] [DecidableEq V] [Fintype H'] [Nonempty H']

/-- The visible marginal of a map of `V × H'` under the uniform prior on `H'`. -/
noncomputable def marg (W : V × H' → V × H') : Matrix V V ℝ :=
  fun x y => ((univ.filter fun h : H' => (W (x, h)).1 = y).card : ℝ) / Fintype.card H'

omit [Nonempty H'] in
theorem marg_rowsum_count (W : V × H' → V × H') (x : V) :
    ∑ y : V, ((univ.filter fun h : H' => (W (x, h)).1 = y).card : ℝ) = Fintype.card H' := by
  have : ∑ y : V, (univ.filter fun h : H' => (W (x, h)).1 = y).card = Fintype.card H' := by
    rw [← Finset.card_eq_sum_card_fiberwise (f := fun h => (W (x, h)).1) (fun _ _ => mem_univ _)]
    rfl
  exact_mod_cast this

omit [Nonempty H'] in
theorem marg_colsum_count (W : Equiv.Perm (V × H')) (y : V) :
    ∑ x : V, ((univ.filter fun h : H' => (W (x, h)).1 = y).card : ℝ) = Fintype.card H' := by
  have key : ∑ x : V, (univ.filter fun h : H' => (W (x, h)).1 = y).card =
      (univ.filter fun z : V × H' => (W z).1 = y).card := by
    rw [Finset.card_filter, Fintype.sum_prod_type]
    simp only [Finset.card_filter]
  have key2 : (univ.filter fun z : V × H' => (W z).1 = y).card =
      (univ.filter fun z : V × H' => z.1 = y).card := by
    rw [Finset.card_filter, Finset.card_filter]
    exact Equiv.sum_comp W (fun z => if z.1 = y then 1 else 0)
  have key3 : (univ.filter fun z : V × H' => z.1 = y).card = Fintype.card H' := by
    rw [Finset.card_filter, Fintype.sum_prod_type]
    simp only [Finset.sum_boole]
    rw [Finset.sum_eq_single y]
    · simp
    · intro x _ hx; simp [hx]
    · intro h; exact absurd (mem_univ y) h
  rw [← Nat.cast_sum, key, key2, key3]

/-- **The doubly stochastic lemma.** The visible marginal of every bijection of `V × H'` under the
uniform prior on `H'` is doubly stochastic. -/
theorem marg_mem_doublyStochastic (W : Equiv.Perm (V × H')) :
    marg (W : V × H' → V × H') ∈ doublyStochastic ℝ V := by
  have hc : (Fintype.card H' : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [mem_doublyStochastic_iff_sum]
  refine ⟨fun x y => by unfold marg; positivity, fun x => ?_, fun y => ?_⟩
  · simp only [marg, ← Finset.sum_div, marg_rowsum_count, div_self hc]
  · simp only [marg, ← Finset.sum_div, marg_colsum_count, div_self hc]

variable {A : Type*}

omit [Fintype V] [DecidableEq V] [Fintype H'] [Nonempty H'] in
/-- The run of a word is a bijection when the update and every letter used are bijective. -/
theorem run_bijective (φ : Equiv.Perm (V × H')) (τ : A → V → V) :
    ∀ w : List A, (∀ a ∈ w, Function.Bijective (τ a)) →
      Function.Bijective (run (φ : V × H' → V × H') τ w)
  | [], _ => by
      show Function.Bijective (fun z => z)
      exact Function.bijective_id
  | a :: w, hw => by
      have ha := hw a (List.mem_cons_self ..)
      have hrest := run_bijective φ τ w fun b hb => hw b (List.mem_cons_of_mem a hb)
      have hstep : Function.Bijective (fun z : V × H' => φ (τ a z.1, z.2)) :=
        φ.bijective.comp (Function.bijective_iff_has_inverse.2
          ⟨fun z => ((Equiv.ofBijective _ ha).symm z.1, z.2),
            fun z => Prod.ext ((Equiv.ofBijective _ ha).symm_apply_apply z.1) rfl,
            fun z => Prod.ext ((Equiv.ofBijective _ ha).apply_symm_apply z.1) rfl⟩)
      exact hrest.comp hstep

/-- **Necessity lemma (plan §5, P1).** Every intervened visible marginal of a uniform-prior
bijection, for every word whose letters are bijections of `V` (in particular every word of `𝔈_perm`),
is doubly stochastic, for every carrier size. -/
theorem intervened_marginal_doublyStochastic (φ : Equiv.Perm (V × H')) (τ : A → V → V)
    (w : List A) (hw : ∀ a ∈ w, Function.Bijective (τ a)) :
    marg (run (φ : V × H' → V × H') τ w) ∈ doublyStochastic ℝ V :=
  marg_mem_doublyStochastic (Equiv.ofBijective _ (run_bijective φ τ w hw))

end Marginal

/-! ### Stationarity of the uniform measure -/

section Stationarity

variable {V H A : Type*} [Fintype V] [DecidableEq V] [Fintype H]

theorem sum_cnt_eq_card (G : V × H → V × H) (τ : A → V → V) (w : List A) (y : V) (u : List V)
    (a : A) :
    ∑ x : V, cnt G τ (a :: w) x (x :: y :: u) =
      (univ.filter fun z : V × H => record G τ w (G (τ a z.1, z.2)) = y :: u).card := by
  rw [Finset.card_filter, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [cnt, Finset.card_filter]
  refine Finset.sum_congr rfl fun h _ => ?_
  simp [record_cons]

theorem cnt_eq_card (G : V × H → V × H) (τ : A → V → V) (w : List A) (y : V) (u : List V) :
    cnt G τ w y (y :: u) = (univ.filter fun z : V × H => record G τ w z = y :: u).card := by
  rw [Finset.card_filter, Fintype.sum_prod_type, cnt, Finset.card_filter]
  rw [Finset.sum_eq_single y]
  · intro x _ hx
    refine Finset.sum_eq_zero fun h _ => ?_
    obtain ⟨r, hr⟩ := record_head G τ w (x, h)
    rw [hr]
    simp only [List.cons.injEq]
    rw [if_neg]
    rintro ⟨h1, -⟩
    exact hx h1
  · intro h; exact absurd (mem_univ y) h

/-- **Stationarity (counts).** For a bijection and a bijective first letter, the root-summed count
of the record `y :: u` after the first step equals the count of the record `y :: u` of the rest of
the word from the root `y`. -/
theorem sum_cnt_cons_bijective (φ : Equiv.Perm (V × H)) (τ : A → V → V) (a : A)
    (ha : Function.Bijective (τ a)) (w : List A) (y : V) (u : List V) :
    ∑ x : V, cnt (φ : V × H → V × H) τ (a :: w) x (x :: y :: u) = cnt (φ : V × H → V × H) τ w y (y :: u) := by
  rw [sum_cnt_eq_card, cnt_eq_card]
  let e : Equiv.Perm (V × H) :=
    (Equiv.prodCongr (Equiv.ofBijective _ ha) (Equiv.refl H)).trans φ
  have he : ∀ z : V × H, e z = φ (τ a z.1, z.2) := fun z => rfl
  rw [Finset.card_filter, Finset.card_filter]
  simp_rw [← he]
  exact Equiv.sum_comp e (fun z => if record (φ : V × H → V × H) τ w z = y :: u then 1 else 0)

/-- Every bijection satisfies the stationarity condition at every horizon. -/
theorem statCond_of_bijective (φ : Equiv.Perm (V × H)) (τ : A → V → V) (K : ℕ) :
    StatCond (φ : V × H → V × H) τ K :=
  fun a ha w _ y u => sum_cnt_cons_bijective φ τ a ha w y u

omit [Fintype V] in
theorem law_eq_cnt_div (G : V × H → V × H) (τ : A → V → V) (w : List A) (x : V) (r : List V) :
    law G τ w x r = (cnt G τ w x r : ℚ) / Fintype.card H := rfl

/-- **Necessity of stationarity.** If some uniform-prior bijection of a finite nonempty `V × H'`
reproduces `F`'s statistics up to horizon `K`, then `F`'s statistics satisfy the stationarity
condition at `K`. -/
theorem statCond_of_matches [Nonempty H] {H' : Type*} [Fintype H'] [Nonempty H']
    (F : V × H → V × H) (φ : Equiv.Perm (V × H')) (τ : A → V → V) (K : ℕ)
    (hm : Matches F φ τ K) : StatCond F τ K := by
  intro a ha w hw y u
  have hH : (Fintype.card H : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hH' : (Fintype.card H' : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h1 : ∀ x, (cnt F τ (a :: w) x (x :: y :: u) : ℚ) =
      (cnt (φ : V × H' → V × H') τ (a :: w) x (x :: y :: u) : ℚ) * Fintype.card H /
        Fintype.card H' := by
    intro x
    have := hm (a :: w) (by simpa using hw) x (x :: y :: u)
    rw [law_eq_cnt_div, law_eq_cnt_div] at this
    field_simp at this ⊢
    linarith
  have h2 : (cnt F τ w y (y :: u) : ℚ) =
      (cnt (φ : V × H' → V × H') τ w y (y :: u) : ℚ) * Fintype.card H / Fintype.card H' := by
    have := hm w (by omega) y (y :: u)
    rw [law_eq_cnt_div, law_eq_cnt_div] at this
    field_simp at this ⊢
    linarith
  have hs := sum_cnt_cons_bijective φ τ a ha w y u
  have : (∑ x : V, (cnt F τ (a :: w) x (x :: y :: u) : ℚ)) = (cnt F τ w y (y :: u) : ℚ) := by
    simp_rw [h1, h2, ← Finset.sum_div, ← Finset.sum_mul]
    rw [← hs]
    push_cast
    rfl
  exact_mod_cast this

/-- **Exact separation.** If `F`'s statistics fail the stationarity condition at horizon `K`, no
uniform-prior bijection of any finite nonempty `V × H'` reproduces them up to `K`. -/
theorem not_matches_of_not_statCond [Nonempty H] (F : V × H → V × H) (τ : A → V → V) (K : ℕ)
    (h : ¬ StatCond F τ K) (H' : Type*) [Fintype H'] [Nonempty H'] (φ : Equiv.Perm (V × H')) :
    ¬ Matches F φ τ K :=
  fun hm => h (statCond_of_matches F φ τ K hm)

end Stationarity


/-! ### Named models -/

section Models

/-- The intervention alphabet of `𝔈_perm` on `Fin 2`: letter `0` the identity, letter `1` the flip. -/
def permτ : Fin 2 → Fin 2 → Fin 2 := fun a v => if a = 0 then v else flip v

/-- The intervention alphabet of `𝔈_reset` on `Fin 2`: letter `0` the identity, letters `1`, `2`
the writes of `0` and `1`. -/
def resetτ : Fin 3 → Fin 2 → Fin 2 := fun a v => if a = 0 then v else if a = 1 then 0 else 1

theorem permτ_bijective (a : Fin 2) : Function.Bijective (permτ a) := by
  revert a; decide

theorem resetτ_zero_bijective : Function.Bijective (resetτ 0) := by decide

/-- The six-state map, hidden values `a, b, c = 0, 1, 2`: `(0,a),(0,b) ↦ (0,a)`, `(0,c) ↦ (1,a)`,
`(1,a) ↦ (0,c)`, `(1,b),(1,c) ↦ (1,b)`. -/
def six : Fin 2 × Fin 3 → Fin 2 × Fin 3 := fun z =>
  if z.1 = 0 then (if z.2 = 2 then (1, 0) else (0, 0))
  else (if z.2 = 0 then (0, 2) else (1, 1))

/-- The probe `F(x,h) = g(h)`, `g(a) = (0,b)`, `g(b) = (1,a)`, hidden values `a, b = 0, 1`. -/
def probe : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => if z.2 = 0 then (0, 1) else (1, 0)

/-- **Six-state map, `𝔈_perm`, horizon 2.** The experiment (step, flip, step) violates the
stationarity condition: from the roots `0, 1` the records `(X_1, X_2) = (0, 0)` occur `2 + 0` times
out of `3 + 3`, while from the root `0` the record of (flip, step) is `(0, 0)` once out of `3`. -/
theorem six_cnt_perm :
    (∑ x : Fin 2, cnt six permτ [0, 1] x [x, 0, 0]) = 2 ∧ cnt six permτ [1] 0 [0, 0] = 1 := by
  decide

theorem six_not_statCond_perm : ¬ StatCond six permτ 2 := by
  intro h
  have := h 0 (permτ_bijective 0) [1] (by simp) 0 [0]
  rw [six_cnt_perm.1, six_cnt_perm.2] at this
  exact absurd this (by decide)

/-- The intervened marginal of the six-state map under (step, flip, step), in counts out of `3`:
`[[3, 0], [2, 1]]`, i.e. `[[1, 0], [2/3, 1/3]]`. -/
theorem six_marginal_counts :
    ((univ.filter fun h : Fin 3 => (run six permτ [0, 1] (0, h)).1 = 0).card = 3) ∧
    ((univ.filter fun h : Fin 3 => (run six permτ [0, 1] (0, h)).1 = 1).card = 0) ∧
    ((univ.filter fun h : Fin 3 => (run six permτ [0, 1] (1, h)).1 = 0).card = 2) ∧
    ((univ.filter fun h : Fin 3 => (run six permτ [0, 1] (1, h)).1 = 1).card = 1) := by
  decide

/-- The six-state map's intervened marginal under (step, flip, step) is not doubly stochastic. -/
theorem six_marginal_not_doublyStochastic :
    marg (run six permτ [0, 1]) ∉ doublyStochastic ℝ (Fin 2) := by
  rw [mem_doublyStochastic_iff_sum]
  rintro ⟨-, -, hcol⟩
  have h0 := hcol 0
  simp only [marg, Fin.sum_univ_two] at h0
  obtain ⟨a, -, c, -⟩ := six_marginal_counts
  rw [a, c] at h0
  norm_num at h0

/-- **Six-state map, `𝔈_reset`, horizon 2.** The experiment (step, reset to `0`, step) violates
the stationarity condition: the records `(X_1, X_2) = (1, 0)` occur `1 + 2` times, while from the
root `1` the record of (reset to `0`, step) is `(1, 0)` twice. -/
theorem six_cnt_reset :
    (∑ x : Fin 2, cnt six resetτ [0, 1] x [x, 1, 0]) = 3 ∧ cnt six resetτ [1] 1 [1, 0] = 2 := by
  decide

theorem six_not_statCond_reset : ¬ StatCond six resetτ 2 := by
  intro h
  have := h 0 resetτ_zero_bijective [1] (by simp) 1 [0]
  rw [six_cnt_reset.1, six_cnt_reset.2] at this
  exact absurd this (by decide)

/-- **Probe, horizon 2, any interventions.** The probe ignores its visible input, so its records do
not depend on the interventions. For every alphabet and every bijective first letter `a` and every
second letter `b`, the records `(X_1, X_2) = (0, 1)` occur once from each root, twice in all, while
from the root `0` the record of `b` is `(0, 1)` once. -/
theorem probe_cnt {A : Type*} (τ : A → Fin 2 → Fin 2) (a b : A) :
    (∑ x : Fin 2, cnt probe τ [a, b] x [x, 0, 1]) = 2 ∧ cnt probe τ [b] 0 [0, 1] = 1 := by
  have h1 : ∀ x : Fin 2, cnt probe τ [a, b] x [x, 0, 1] =
      (univ.filter fun h : Fin 2 => [x, (probe (0, h)).1, (probe (0, (probe (0, h)).2)).1] =
        [x, 0, 1]).card := fun x => rfl
  have h2 : cnt probe τ [b] 0 [0, 1] =
      (univ.filter fun h : Fin 2 => [(0 : Fin 2), (probe (0, h)).1] = [0, 1]).card := rfl
  rw [h2, Fin.sum_univ_two, h1, h1]
  decide

theorem probe_not_statCond {A : Type*} (τ : A → Fin 2 → Fin 2) (a b : A)
    (ha : Function.Bijective (τ a)) : ¬ StatCond probe τ 2 := by
  intro h
  have := h a ha [b] (by simp) 0 [1]
  rw [(probe_cnt τ a b).1, (probe_cnt τ a b).2] at this
  exact absurd this (by decide)

end Models

/-! ### Horizon one -/

section HorizonOne

variable {V H A : Type*} [Fintype V] [DecidableEq V] [Fintype H]

omit [Fintype V] in
theorem cnt_pair (f : H → V) (x : V) (r : List V) :
    (univ.filter fun h : H => [x, f h] = r).card =
      match r with
      | [x', v] => if x' = x then (univ.filter fun h : H => f h = v).card else 0
      | _ => 0 := by
  rcases r with _ | ⟨x', _ | ⟨v, _ | ⟨_, _⟩⟩⟩ <;> simp
  split_ifs with hx
  · subst hx; simp
  · simp only [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro h _ hh
    exact hx hh.1.symm

omit [Fintype V] in
theorem cnt_root (G : V × H → V × H) (τ : A → V → V) (x : V) (r : List V) :
    cnt G τ [] x r = (univ.filter fun _ : H => [x] = r).card := rfl

omit [Fintype V] in
/-- **Horizon one.** If `F` and `φ` on the same `V × H` have the same one-step counts from every
root, they have the same statistics up to horizon `1` under every intervention alphabet. -/
theorem matches_one_of_counts (F : V × H → V × H) (φ : Equiv.Perm (V × H)) (τ : A → V → V)
    (h : ∀ x v, (univ.filter fun g : H => (F (x, g)).1 = v).card =
      (univ.filter fun g : H => (φ (x, g)).1 = v).card) :
    Matches F φ τ 1 := by
  intro w hw x r
  rw [law_eq_cnt_div, law_eq_cnt_div]
  congr 1
  rcases w with _ | ⟨a, _ | ⟨b, w⟩⟩
  · rfl
  · have e1 : ∀ G : V × H → V × H, cnt G τ [a] x r =
        (univ.filter fun g : H => [x, (G (τ a x, g)).1] = r).card := fun G => rfl
    rw [e1, e1, cnt_pair, cnt_pair]
    rcases r with _ | ⟨x', _ | ⟨v, _ | ⟨_, _⟩⟩⟩ <;> try rfl
    simp only
    rw [h]
  · simp at hw

/-- The bijection matching the six-state map at horizon `1`: `(x, 0) ↦ (1 − x, 0)`, other points
fixed. -/
def sixOne : Fin 2 × Fin 3 → Fin 2 × Fin 3 := fun z => if z.2 = 0 then (flip z.1, 0) else z

theorem sixOne_bijective : Function.Bijective sixOne := by decide

/-- The bijection matching the probe at horizon `1`: `(x, h) ↦ (x + h, h)`. -/
def probeOne : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.1 + z.2, z.2)

theorem probeOne_bijective : Function.Bijective probeOne := by decide

/-- The six-state map is matched at horizon `1` in every intervention family. -/
theorem six_matches_one {A : Type*} (τ : A → Fin 2 → Fin 2) :
    Matches six (Equiv.ofBijective sixOne sixOne_bijective) τ 1 :=
  matches_one_of_counts _ _ τ (by decide)

/-- The probe is matched at horizon `1` in every intervention family. -/
theorem probe_matches_one {A : Type*} (τ : A → Fin 2 → Fin 2) :
    Matches probe (Equiv.ofBijective probeOne probeOne_bijective) τ 1 :=
  matches_one_of_counts _ _ τ (by decide)

end HorizonOne

/-! ### Passive conditions and the plan's controls -/

section Passive

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [Nonempty H]

/-- The forward realization of `F` with the uniform prior on `H`. -/
noncomputable def uniformReal (F : V × H → V × H) : ForwardRootedRealization V H where
  step := F
  prior := fun _ => 1 / Fintype.card H
  prior_nonneg := fun _ => by positivity
  prior_sum := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    have : (Fintype.card H : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    field_simp

omit [Fintype V] in
theorem uniformReal_map (F : V × H → V × H) (t : ℕ) :
    forwardRootedMap (uniformReal F) t = marg (F^[t]) := by
  ext x y
  show (∑ h : H, if (F^[t] (x, h)).1 = y then (1 / Fintype.card H : ℝ) else 0) = _
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul, marg]
  ring

omit [Fintype V] [DecidableEq V] in
theorem uniformReal_full (F : V × H → V × H) (h : H) : 0 < (uniformReal F).prior h := by
  show (0 : ℝ) < 1 / Fintype.card H
  have : (0 : ℝ) < Fintype.card H := by exact_mod_cast Fintype.card_pos
  positivity

/-- E1: under the uniform prior every `Γ_t`, `t ≥ 1`, is doubly stochastic (read for any prior). -/
def E1 (R : ForwardRootedRealization V H) : Prop :=
  ∀ t : ℕ, 1 ≤ t → forwardRootedMap R t ∈ doublyStochastic ℝ V

/-- E2: some unitary `U` has `Γ_t(x,y) = |(U^t)_{xy}|²` for every `t`. -/
def E2 (R : ForwardRootedRealization V H) : Prop :=
  ∃ U ∈ Matrix.unitaryGroup V ℂ, ∀ t : ℕ, ∀ x y, forwardRootedMap R t x y = Complex.normSq ((U ^ t) x y)

/-- E2_K: the same for `t ≤ K`. -/
def E2K (R : ForwardRootedRealization V H) (K : ℕ) : Prop :=
  ∃ U ∈ Matrix.unitaryGroup V ℂ, ∀ t : ℕ, t ≤ K → ∀ x y,
    forwardRootedMap R t x y = Complex.normSq ((U ^ t) x y)

/-- NR: `Γ_t` comes arbitrarily close to `1` at arbitrarily late times. -/
def NR (R : ForwardRootedRealization V H) : Prop :=
  ∀ N : ℕ, ∀ ε : ℝ, 0 < ε → ∃ t, N ≤ t ∧ ∀ x y, |forwardRootedMap R t x y - (1 : Matrix V V ℝ) x y| < ε

/-- Rec (record prong): visibly distinct states are never merged. -/
def Rec (F : V × H → V × H) : Prop := ∀ x x' : V, ∀ g g' : H, x ≠ x' → F (x, g) ≠ F (x', g')

/-- Red (reducedness convention): distinct prepared hidden values have different visible trajectories
from some root. -/
def Red (R : ForwardRootedRealization V H) : Prop :=
  ∀ g g' : H, 0 < R.prior g → 0 < R.prior g' → g ≠ g' →
    ∃ x : V, ∃ t : ℕ, (R.step^[t] (x, g)).1 ≠ (R.step^[t] (x, g')).1

/-- **Control: G ⇒ E1.** A bijective update with the uniform prior has every `Γ_t` doubly
stochastic. -/
theorem e1_of_bijective (φ : Equiv.Perm (V × H)) : E1 (uniformReal (φ : V × H → V × H)) := by
  intro t _
  rw [uniformReal_map, ← Equiv.Perm.coe_pow]
  exact marg_mem_doublyStochastic (φ ^ t)

omit [Nonempty H] in
/-- A unistochastic matrix is doubly stochastic. -/
theorem unistochastic_mem {U : Matrix V V ℂ} (hU : U ∈ Matrix.unitaryGroup V ℂ) :
    Matrix.of (fun x y => Complex.normSq (U x y)) ∈ doublyStochastic ℝ V := by
  rw [mem_doublyStochastic_iff_sum]
  simp only [Matrix.of_apply]
  refine ⟨fun x y => Complex.normSq_nonneg _, fun x => ?_, fun y => ?_⟩
  · have h := congrFun (congrFun (Matrix.mem_unitaryGroup_iff.1 hU) x) x
    rw [Matrix.mul_apply, Matrix.one_apply_eq] at h
    have : ((∑ y, Complex.normSq (U x y) : ℝ) : ℂ) = 1 := by
      rw [← h]
      push_cast
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [Matrix.star_apply, Complex.star_def, Complex.mul_conj]
    exact_mod_cast this
  · have h := congrFun (congrFun (Matrix.mem_unitaryGroup_iff'.1 hU) y) y
    rw [Matrix.mul_apply, Matrix.one_apply_eq] at h
    have : ((∑ x, Complex.normSq (U x y) : ℝ) : ℂ) = 1 := by
      rw [← h]
      push_cast
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Matrix.star_apply, Complex.star_def, mul_comm, Complex.mul_conj]
    exact_mod_cast this

omit [Nonempty H] in
/-- **Control: E2 ⇒ E1.** -/
theorem e1_of_e2 (R : ForwardRootedRealization V H) (h : E2 R) : E1 R := by
  obtain ⟨U, hU, hΓ⟩ := h
  intro t _
  have : forwardRootedMap R t = Matrix.of fun x y => Complex.normSq ((U ^ t) x y) := by
    ext x y; exact hΓ t x y
  rw [this]
  exact unistochastic_mem (pow_mem hU t)

omit [Fintype V] [Nonempty H] in
/-- **T5, threshold.** If every diagonal entry of `Γ_n` exceeds `1 − p(h)` for every prepared `h`,
then `Γ_n = 1`. -/
theorem rooted_one_of_diag_close (R : ForwardRootedRealization V H) (n : ℕ)
    (h : ∀ x : V, ∀ g : H, 0 < R.prior g → 1 - R.prior g < forwardRootedMap R n x x) :
    forwardRootedMap R n = 1 := by
  classical
  have key : ∀ x : V, ∀ g : H, 0 < R.prior g → (R.step^[n] (x, g)).1 = x := by
    intro x g hg
    by_contra hne
    have hle : forwardRootedMap R n x x ≤ 1 - R.prior g := by
      show (∑ h : H, if (R.step^[n] (x, h)).1 = x then R.prior h else 0) ≤ _
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ g), if_neg hne, zero_add, ← R.prior_sum,
        ← Finset.add_sum_erase _ _ (Finset.mem_univ g), add_sub_cancel_left]
      refine Finset.sum_le_sum fun h _ => ?_
      split_ifs
      · exact le_refl _
      · exact R.prior_nonneg h
    linarith [h x g hg]
  ext a j
  show (∑ h : H, if (R.step^[n] (a, h)).1 = j then R.prior h else 0) = (1 : Matrix V V ℝ) a j
  have hterm : ∀ h : H, (if (R.step^[n] (a, h)).1 = j then R.prior h else 0) =
      (if a = j then R.prior h else 0) := by
    intro h
    rcases (R.prior_nonneg h).lt_or_eq with hp | hp
    · rw [key a h hp]
    · rw [← hp]; split_ifs <;> rfl
  rw [Finset.sum_congr rfl fun h _ => hterm h]
  by_cases haj : a = j
  · subst haj; simp [R.prior_sum]
  · simp [haj]

omit [Fintype V] [Nonempty H] in
/-- **NR ⇒ FI∞ ∧ W4** on a finite carrier (the threshold lemma at the least prepared weight, then
O5). -/
theorem fiInfty_w4_of_nr (R : ForwardRootedRealization V H) (h : NR R) :
    FIInfty R ∧ W4 R := by
  have hS : (univ.filter fun g : H => 0 < R.prior g).Nonempty := by
    by_contra hne
    rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at hne
    have : ∑ g : H, R.prior g ≤ 0 := Finset.sum_nonpos fun g _ => not_lt.1 (hne (mem_univ g))
    linarith [R.prior_sum]
  set m := (univ.filter fun g : H => 0 < R.prior g).inf' hS R.prior with hm
  have hm0 : 0 < m := by
    rw [hm, Finset.lt_inf'_iff]
    intro g hg; exact (Finset.mem_filter.1 hg).2
  have hmle : ∀ g, 0 < R.prior g → m ≤ R.prior g := fun g hg =>
    Finset.inf'_le _ (Finset.mem_filter.2 ⟨mem_univ g, hg⟩)
  have late : ∀ N : ℕ, ∃ t, N ≤ t ∧ forwardRootedMap R t = 1 := by
    intro N
    obtain ⟨t, hNt, hclose⟩ := h N m hm0
    refine ⟨t, hNt, rooted_one_of_diag_close R t fun x g hg => ?_⟩
    have := hclose x x
    rw [Matrix.one_apply_eq] at this
    have := (abs_lt.1 this).1
    linarith [hmle g hg]
  refine ⟨fun s hs => ?_, ?_⟩
  · obtain ⟨t, hst, ht⟩ := late s
    exact fiAt_of_w4 R ht hst
  · obtain ⟨t, h1t, ht⟩ := late 1
    exact ⟨t, h1t, ht⟩

omit [Fintype V] [Nonempty H] in
/-- E2_K with a return `Γ_n = 1`, `1 ≤ n ≤ K`, gives W4 and, by O5, FI_s for every `s ≤ n`. -/
theorem w4_fi_of_e2K_return (R : ForwardRootedRealization V H) {n : ℕ} (hn : 1 ≤ n)
    (hret : forwardRootedMap R n = 1) : W4 R ∧ ∀ s, s ≤ n → FIAt R s :=
  ⟨⟨n, hn, hret⟩, fun _ hs => fiAt_of_w4 R hret hs⟩

end Passive

/-! ### Unitary witnesses and the `J/2` obstruction -/

section Unitary

open Complex ComplexConjugate

/-- The real reflection `[[s, r], [r, −s]]`. -/
noncomputable def refl (s r : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.of (Matrix.vecCons (Matrix.vecCons (s : ℂ) (Matrix.vecCons (r : ℂ) Matrix.vecEmpty))
    (Matrix.vecCons (Matrix.vecCons (r : ℂ) (Matrix.vecCons (-(s : ℂ)) Matrix.vecEmpty))
      Matrix.vecEmpty))

theorem refl_mul_self (s r : ℝ) (h : s ^ 2 + r ^ 2 = 1) : refl s r * refl s r = 1 := by
  have h' : (s : ℂ) ^ 2 + (r : ℂ) ^ 2 = 1 := by exact_mod_cast h
  rw [refl, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e1 : (s : ℂ) * s + r * r = 1 := by linear_combination h'
  have e2 : (r : ℂ) * r + -s * -s = 1 := by linear_combination h'
  have e3 : (s : ℂ) * r + r * -s = 0 := by ring
  have e4 : (r : ℂ) * s + -s * r = 0 := by ring
  rw [e1, e2, e3, e4]

theorem refl_star (s r : ℝ) : star (refl s r) = refl s r := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [refl, Matrix.star_apply]

theorem refl_mem_unitary (s r : ℝ) (h : s ^ 2 + r ^ 2 = 1) :
    refl s r ∈ Matrix.unitaryGroup (Fin 2) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff, refl_star, refl_mul_self s r h]

theorem refl_pow (s r : ℝ) (h : s ^ 2 + r ^ 2 = 1) (k : ℕ) :
    refl s r ^ (2 * k) = 1 ∧ refl s r ^ (2 * k + 1) = refl s r := by
  have h2 : refl s r ^ (2 * k) = 1 := by
    rw [pow_mul, sq, refl_mul_self s r h, one_pow]
  exact ⟨h2, by rw [pow_succ, h2, one_mul]⟩

theorem normSq_refl (s r : ℝ) (i j : Fin 2) :
    normSq (refl s r i j) = if i = j then s ^ 2 else r ^ 2 := by
  fin_cases i <;> fin_cases j <;> simp [refl, normSq_ofReal, sq]

theorem normSq_one (i j : Fin 2) :
    normSq ((1 : Matrix (Fin 2) (Fin 2) ℂ) i j) = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp

/-- **The `J/2` obstruction.** No `2 × 2` unitary has `|(U^t)_{01}|² = 1/2` at `t = 1, 2, 3`. -/
theorem not_unitary_halves (U : Matrix (Fin 2) (Fin 2) ℂ) (hU : U ∈ Matrix.unitaryGroup (Fin 2) ℂ)
    (h1 : normSq (U 0 1) = 1 / 2) (h2 : normSq ((U ^ 2) 0 1) = 1 / 2)
    (h3 : normSq ((U ^ 3) 0 1) = 1 / 2) : False := by
  have e2 : (U ^ 2) 0 1 = U 0 0 * U 0 1 + U 0 1 * U 1 1 := by
    rw [pow_two, Matrix.mul_apply, Fin.sum_univ_two]
  have e3 : (U ^ 3) 0 1 = (U 0 0 * U 0 0 + U 0 1 * U 1 0) * U 0 1 +
      (U 0 0 * U 0 1 + U 0 1 * U 1 1) * U 1 1 := by
    rw [pow_succ, Matrix.mul_apply, Fin.sum_univ_two, e2, pow_two, Matrix.mul_apply,
      Fin.sum_univ_two]
  have hrow := Matrix.mem_unitaryGroup_iff.1 hU
  have r0 := congrFun (congrFun hrow 0) 0
  have r1 := congrFun (congrFun hrow 1) 1
  have r01 := congrFun (congrFun hrow 0) 1
  simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_apply, Complex.star_def,
    Matrix.one_apply_eq, Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide)] at r0 r1 r01
  have r01' := congrArg (starRingEnd ℂ) r01
  simp only [map_add, map_mul, Complex.conj_conj, map_zero] at r01'
  set a := U 0 0
  set b := U 0 1
  set c := U 1 0
  set d := U 1 1
  have hb : b * conj b = 1 / 2 := by
    rw [Complex.mul_conj, h1]; push_cast; ring
  have hb2 : (a * b + b * d) * conj (a * b + b * d) = 1 / 2 := by
    rw [Complex.mul_conj, ← e2, h2]; push_cast; ring
  have hb3 : ((a * a + b * c) * b + (a * b + b * d) * d) *
      conj ((a * a + b * c) * b + (a * b + b * d) * d) = 1 / 2 := by
    rw [Complex.mul_conj, ← e3, h3]; push_cast; ring
  simp only [map_add, map_mul] at hb2 hb3
  set ca := conj a
  set cb := conj b
  set cc := conj c
  set cd := conj d
  have eT : (a + d) * (ca + cd) = 1 := by
    linear_combination 2 * hb2 - 2 * (a + d) * (ca + cd) * hb
  have eD : (a * d - b * c) * (ca + cd) = a + d := by
    linear_combination d * r0 + a * r1 - b * r01' - c * r01
  have eX : ((a + d) ^ 2 - (a * d - b * c)) * ((ca + cd) ^ 2 - (ca * cd - cb * cc)) = 0 := by
    linear_combination ((a + d) * (ca + cd) - (a * d - b * c) * (ca * cd - cb * cc)) * eT +
      ((ca * cd - cb * cc) * (a + d) - (ca + cd)) * eD
  have eX1 : ((a + d) ^ 2 - (a * d - b * c)) * ((ca + cd) ^ 2 - (ca * cd - cb * cc)) = 1 := by
    linear_combination 2 * hb3 - 2 * (((a + d) ^ 2 - (a * d - b * c)) *
      ((ca + cd) ^ 2 - (ca * cd - cb * cc))) * hb
  have := eX.symm.trans eX1
  norm_num at this

end Unitary

/-! ### Passive verdict models -/

section PassiveModels

open Complex

/-- **Visible simulation.** A relation that is reflexive, preserves the visible coordinate and is
carried along by `F` on the left and `G` on the right gives equal visible trajectories. -/
theorem visible_sim {V H : Type*} (F G : V × H → V × H) (Rel : V × H → V × H → Prop)
    (hrefl : ∀ z, Rel z z) (hvis : ∀ z z', Rel z z' → z.1 = z'.1)
    (hstep : ∀ z z', Rel z z' → Rel (F z) (G z')) (t : ℕ) (z : V × H) :
    (F^[t] z).1 = (G^[t] z).1 := by
  have : ∀ t z z', Rel z z' → Rel (F^[t] z) (G^[t] z') := by
    intro t
    induction t with
    | zero => intro z z' h; exact h
    | succ n ih =>
        intro z z' h
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
        exact hstep _ _ (ih z z' h)
  exact hvis _ _ (this t z z (hrefl z))

theorem iterate_two_mul_of_involutive {α : Type*} (f : α → α) (hf : ∀ z, f (f z) = z) (k : ℕ) :
    f^[2 * k] = id := by
  rw [Function.iterate_mul]
  have : f^[2] = id := funext fun z => hf z
  rw [this, Function.iterate_id]

theorem marg_id {H : Type*} [Fintype H] [Nonempty H] (x y : Fin 2) :
    marg (id : Fin 2 × H → Fin 2 × H) x y = if x = y then 1 else 0 := by
  have hc : (Fintype.card H : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold marg
  by_cases hxy : x = y
  · subst hxy; simp [hc]
  · simp [hxy]

/-- **E2 for an involution.** An involutive update on `Fin 2 × H` whose one-step marginal is
`[[s², r²], [r², s²]]` satisfies E2 with the reflection `[[s, r], [r, −s]]`. -/
theorem e2_of_involution {H : Type*} [Fintype H] [Nonempty H] (F : Fin 2 × H → Fin 2 × H)
    (hinv : ∀ z, F (F z) = z) (s r : ℝ) (hsr : s ^ 2 + r ^ 2 = 1)
    (hm : ∀ x y, marg F x y = if x = y then s ^ 2 else r ^ 2) : E2 (uniformReal F) := by
  refine ⟨refl s r, refl_mem_unitary s r hsr, fun t x y => ?_⟩
  rw [uniformReal_map]
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' t
  · rw [iterate_two_mul_of_involutive _ hinv, (refl_pow s r hsr k).1, normSq_one, marg_id]
  · rw [Function.iterate_succ', iterate_two_mul_of_involutive _ hinv, Function.comp_id,
      (refl_pow s r hsr k).2, normSq_refl, hm]

/-- The swap `(x,h) ↦ (h,x)` on `Fin 2 × Fin 2`. -/
def swapF : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.2, z.1)

/-- **Control: the necessity lemma for the swap under every word of `𝔈_perm`.** -/
theorem swap_intervened_doublyStochastic (w : List (Fin 2)) :
    marg (run swapF permτ w) ∈ doublyStochastic ℝ (Fin 2) :=
  intervened_marginal_doublyStochastic (Equiv.ofBijective swapF (by decide)) permτ w
    fun a _ => permτ_bijective a

/-- **Control: the swap is bijective and satisfies E2 with the Hadamard reflection.** -/
theorem swap_e2 : Function.Bijective swapF ∧ E2 (uniformReal swapF) := by
  have hs : Real.sqrt (1 / 2) ^ 2 = 1 / 2 := Real.sq_sqrt (by norm_num)
  refine ⟨by decide, e2_of_involution swapF (fun _ => rfl) _ _ (by rw [hs]; norm_num) ?_⟩
  have hc : ∀ x y : Fin 2, (univ.filter fun h : Fin 2 => (swapF (x, h)).1 = y).card = 1 := by
    decide
  intro x y
  simp only [marg, hc, hs, Fintype.card_fin]
  split_ifs <;> norm_num

/-- The reversible partner of the six-state map: `(0,c) ↔ (1,a)`, every other state fixed. -/
def sixPartner : Fin 2 × Fin 3 → Fin 2 × Fin 3 := fun z =>
  if z = (0, 2) then (1, 0) else if z = (1, 0) then (0, 2) else z

/-- The six-state map and its partner have equal visible trajectories from every state. -/
theorem six_visible_eq (t : ℕ) (z : Fin 2 × Fin 3) : (six^[t] z).1 = (sixPartner^[t] z).1 := by
  refine visible_sim six sixPartner
    (fun z z' => z = z' ∨ (z = (0, 0) ∧ z' = (0, 1)) ∨ (z = (1, 1) ∧ z' = (1, 2)))
    (fun z => Or.inl rfl) ?_ ?_ t z
  · intro z z'; revert z z'; decide
  · intro z z'; revert z z'; decide

theorem six_map_eq (t : ℕ) :
    forwardRootedMap (uniformReal six) t = forwardRootedMap (uniformReal sixPartner) t := by
  rw [uniformReal_map, uniformReal_map]
  ext x y
  simp only [marg, six_visible_eq]

/-- **The six-state map satisfies E2, Red and Rec with full support, and is not bijective**, so it
fails W2s (FR-3) and G. -/
theorem six_e2_red_rec :
    E2 (uniformReal six) ∧ Red (uniformReal six) ∧ Rec six ∧ (∀ h, 0 < (uniformReal six).prior h) ∧
      ¬ Function.Bijective six ∧ ¬ ReturnsOnSupport (uniformReal six) := by
  have hs : Real.sqrt (2 / 3) ^ 2 = 2 / 3 := Real.sq_sqrt (by norm_num)
  have hr : Real.sqrt (1 / 3) ^ 2 = 1 / 3 := Real.sq_sqrt (by norm_num)
  have hnb : ¬ Function.Bijective six := by decide
  have hfull : ∀ h, 0 < (uniformReal six).prior h := uniformReal_full six
  refine ⟨?_, ?_, by unfold Rec; decide, hfull, hnb, fun h => hnb ((fr3_full_support _ hfull).1 h)⟩
  · have hP : E2 (uniformReal sixPartner) := by
      refine e2_of_involution sixPartner (by decide) (Real.sqrt (2 / 3)) (Real.sqrt (1 / 3))
        (by rw [hs, hr]; norm_num) ?_
      have hc : ∀ x y : Fin 2, (univ.filter fun h : Fin 3 => (sixPartner (x, h)).1 = y).card =
          if x = y then 2 else 1 := by decide
      intro x y
      simp only [marg, hc, hs, hr, Fintype.card_fin]
      split_ifs <;> norm_num
    obtain ⟨U, hU, hΓ⟩ := hP
    exact ⟨U, hU, fun t x y => by rw [six_map_eq]; exact hΓ t x y⟩
  · intro g g' _ _ hne
    have : ∀ g g' : Fin 3, g ≠ g' → ∃ x : Fin 2, (six (x, g)).1 ≠ (six (x, g')).1 := by decide
    obtain ⟨x, hx⟩ := this g g' hne
    exact ⟨x, 1, hx⟩

/-- A constant map. -/
def constF : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun _ => (0, 0)

/-- **Control: a constant map fails E1.** -/
theorem const_not_e1 : ¬ E1 (uniformReal constF) := by
  intro h
  have h1 := (mem_doublyStochastic_iff_sum.1 (h 1 le_rfl)).2.2 1
  rw [uniformReal_map] at h1
  have hc : ∀ x : Fin 2, (univ.filter fun h : Fin 2 => (constF^[1] (x, h)).1 = 1).card = 0 := by
    decide
  simp only [marg, hc, Fin.sum_univ_two] at h1
  norm_num at h1

/-- The probe's trajectory: `probe^[t] (0, b)` alternates between `(0, b)` and `(1, a)`. -/
theorem probe_iterate (t : ℕ) : probe^[t] (0, 1) = if Even t then (0, 1) else (1, 0) := by
  induction t with
  | zero => simp
  | succ n ih =>
      rw [Function.iterate_succ_apply', ih]
      by_cases hn : Even n
      · simp [hn, Nat.even_add_one, probe]
      · simp [hn, Nat.even_add_one, probe]

theorem probe_count (t : ℕ) (x y : Fin 2) :
    (univ.filter fun h : Fin 2 => (probe^[t + 1] (x, h)).1 = y).card = 1 := by
  have e : ∀ h : Fin 2, probe^[t + 1] (x, h) = probe^[t] (if h = 0 then (0, 1) else (1, 0)) := by
    intro h; rw [Function.iterate_succ_apply]; rfl
  have e1 : probe^[t] (1, 0) = probe^[t + 1] (0, 1) := by
    rw [Function.iterate_succ_apply]; rfl
  simp only [e]
  have key : ∀ (p q : Fin 2 × Fin 2), p.1 ≠ q.1 →
      (univ.filter fun h : Fin 2 => (if h = 0 then p else q).1 = y).card = 1 := by
    intro p q hpq
    revert hpq; revert p q; revert y; decide
  have hsplit : ∀ h : Fin 2, probe^[t] (if h = 0 then (0, 1) else (1, 0)) =
      if h = 0 then probe^[t] (0, 1) else probe^[t] (1, 0) := by
    intro h; split_ifs <;> rfl
  simp only [hsplit]
  apply key
  rw [e1, probe_iterate, probe_iterate]
  by_cases ht : Even t
  · simp [ht, Nat.even_add_one]
  · simp [ht, Nat.even_add_one]

theorem probe_map (t : ℕ) (ht : 1 ≤ t) (x y : Fin 2) :
    forwardRootedMap (uniformReal probe) t x y = 1 / 2 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' ht
  rw [uniformReal_map]
  simp only [marg, probe_count, Fintype.card_fin]
  norm_num

/-- **E1 countermodel.** The probe satisfies E1 under the uniform prior with full support, fails
FI_1 (hence every FI_t, FI∞, W2s and G) and W4, and fails E2. -/
theorem probe_e1_facts :
    E1 (uniformReal probe) ∧ (∀ h, 0 < (uniformReal probe).prior h) ∧
      ¬ FIAt (uniformReal probe) 1 ∧ ¬ FIInfty (uniformReal probe) ∧
      ¬ ReturnsOnSupport (uniformReal probe) ∧ ¬ Function.Bijective probe ∧
      ¬ W4 (uniformReal probe) ∧ ¬ E2 (uniformReal probe) := by
  have hfull := uniformReal_full (V := Fin 2) probe
  have hfi1 : ¬ FIAt (uniformReal probe) 1 := by
    intro h
    have := h 0 (hfull 0) (a₁ := 0) (a₂ := 1) rfl
    exact absurd this (by decide)
  have hfiinf : ¬ FIInfty (uniformReal probe) := fun h => hfi1 (h 1 le_rfl)
  have hw2 : ¬ ReturnsOnSupport (uniformReal probe) :=
    fun h => hfiinf (fiInfty_of_returnsOnSupport _ h)
  refine ⟨fun t ht => ?_, hfull, hfi1, hfiinf, hw2,
    fun hb => hw2 (returnsOnSupport_of_bijective _ hb), ?_, ?_⟩
  · rw [mem_doublyStochastic_iff_sum]
    refine ⟨fun x y => by rw [probe_map t ht]; norm_num, fun x => ?_, fun y => ?_⟩ <;>
      simp [probe_map t ht]
  · rintro ⟨n, hn, h1⟩
    have := congrFun (congrFun h1 0) 0
    rw [probe_map n hn, Matrix.one_apply_eq] at this
    norm_num at this
  · rintro ⟨U, hU, hΓ⟩
    refine not_unitary_halves U hU ?_ ?_ ?_
    · have := hΓ 1 0 1; rw [probe_map 1 le_rfl, pow_one] at this; exact this.symm
    · have := hΓ 2 0 1; rw [probe_map 2 (by norm_num)] at this; exact this.symm
    · have := hΓ 3 0 1; rw [probe_map 3 (by norm_num)] at this; exact this.symm

/-- The hidden merge `(x, h) ↦ (x, a)` on `Fin 2 × Fin 2`. -/
def hidMerge : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun z => (z.1, 0)

theorem hidMerge_iterate (t : ℕ) (z : Fin 2 × Fin 2) : (hidMerge^[t] z).1 = z.1 := by
  induction t generalizing z with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, ih]; rfl

theorem hidMerge_map (t : ℕ) : forwardRootedMap (uniformReal hidMerge) t = 1 := by
  rw [uniformReal_map]
  ext x y
  simp only [marg, hidMerge_iterate]
  rw [Matrix.one_apply]
  by_cases hxy : x = y
  · subst hxy; simp
  · simp [hxy]

/-- **E2, NR and E2_K countermodel at full support.** The hidden merge has `Γ_t = 1` for every `t`,
so it satisfies E2 (with `U = 1`), NR, every E2_K with return, FI∞ and W4, and Rec; it is not
bijective, so it fails W2s (FR-3) and G; it fails Red. -/
theorem hidMerge_facts :
    E2 (uniformReal hidMerge) ∧ NR (uniformReal hidMerge) ∧ FIInfty (uniformReal hidMerge) ∧
      W4 (uniformReal hidMerge) ∧ Rec hidMerge ∧ (∀ h, 0 < (uniformReal hidMerge).prior h) ∧
      ¬ Function.Bijective hidMerge ∧ ¬ ReturnsOnSupport (uniformReal hidMerge) ∧
      ¬ Red (uniformReal hidMerge) := by
  have hfull := uniformReal_full (V := Fin 2) hidMerge
  have hnb : ¬ Function.Bijective hidMerge := by decide
  have hnr : NR (uniformReal hidMerge) := by
    intro N ε hε
    exact ⟨N, le_rfl, fun x y => by rw [hidMerge_map]; simpa using hε⟩
  refine ⟨⟨1, one_mem _, fun t x y => ?_⟩, hnr, (fiInfty_w4_of_nr _ hnr).1,
    (fiInfty_w4_of_nr _ hnr).2, by unfold Rec; decide, hfull, hnb,
    fun h => hnb ((fr3_full_support _ hfull).1 h), ?_⟩
  · rw [hidMerge_map, one_pow, normSq_one, Matrix.one_apply]
  · intro hred
    obtain ⟨x, t, ht⟩ := hred 0 1 (hfull 0) (hfull 1) (by decide)
    exact ht (show (hidMerge^[t] (x, 0)).1 = (hidMerge^[t] (x, 1)).1 by
      rw [hidMerge_iterate, hidMerge_iterate])

theorem chain_map (K s : ℕ) (hs : s ≤ K) : forwardRootedMap (ForwardOrder.chain K) s = 1 := by
  ext x y
  rw [ForwardOrder.chain, deltaRealization_map, ForwardOrder.chainStep_iterate K x s hs,
    Matrix.one_apply]

/-- **E2_K with return does not force FI∞.** For every `K`, the chain of REV-MIN satisfies E2_K
(with `U = 1`) and `Γ_1 = 1`, and fails FI_{K+1}. -/
theorem chain_e2K (K : ℕ) (hK : 1 ≤ K) :
    E2K (ForwardOrder.chain K) K ∧ forwardRootedMap (ForwardOrder.chain K) 1 = 1 ∧
      ¬ FIAt (ForwardOrder.chain K) (K + 1) ∧ ¬ FIInfty (ForwardOrder.chain K) := by
  refine ⟨⟨1, one_mem _, fun t ht x y => ?_⟩, chain_map K 1 hK,
    (ForwardOrder.fi_strict_countermodel K).2.1, (ForwardOrder.fi_strict_countermodel K).2.2.1⟩
  rw [chain_map K t ht, one_pow, normSq_one, Matrix.one_apply]

end PassiveModels

/-! ### Specialization to bijective realizations (plan §6) -/

section Specialization

variable {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [Nonempty H]

/-- A uniform-prior bijection as a rooted realization in the sense of `CausalReadback`. -/
noncomputable def uniformRooted (φ : Equiv.Perm (V × H)) : CausalReadback.RootedRealization V H where
  step := φ
  prior := (uniformReal (φ : V × H → V × H)).prior
  prior_nonneg := (uniformReal (φ : V × H → V × H)).prior_nonneg
  prior_sum := (uniformReal (φ : V × H → V × H)).prior_sum

omit [Fintype V] [DecidableEq V] in
theorem uniformRooted_toForward (φ : Equiv.Perm (V × H)) :
    (uniformRooted φ).toForward = uniformReal (φ : V × H → V × H) := rfl

/-- **Control (specialization): G ⇒ E1 on the existing rooted maps.** Restricted to a bijection,
E1 is a statement about `CausalReadback.rootedMap`, reached through `toForward`. -/
theorem rootedMap_uniform_doublyStochastic (φ : Equiv.Perm (V × H)) (t : ℕ) (ht : 1 ≤ t) :
    CausalReadback.rootedMap (uniformRooted φ) t ∈ doublyStochastic ℝ V := by
  rw [← forwardRootedMap_toForward, uniformRooted_toForward]
  exact e1_of_bijective φ t ht

/-- **Control (specialization): every uniform-prior bijection satisfies NR**, by REV-FR's FR-1
through `toForward`. -/
theorem nr_of_bijective (φ : Equiv.Perm (V × H)) : NR (uniformReal (φ : V × H → V × H)) := by
  rw [← uniformRooted_toForward]
  obtain ⟨hL, -, -, hper⟩ :=
    fr1_support_return _ (returnsOnSupport_toForward (uniformRooted φ))
  set L := supportReturnTime (uniformRooted φ).toForward
  have hmul : ∀ k : ℕ, forwardRootedMap (uniformRooted φ).toForward (k * L) = 1 := by
    intro k
    induction k with
    | zero => simpa using forwardRootedMap_zero _
    | succ k ih => rw [Nat.succ_mul, hper, ih]
  intro N ε hε
  refine ⟨(N + 1) * L, ?_, fun x y => ?_⟩
  · nlinarith
  · rw [hmul]; simpa using hε

end Specialization

end InterventionNecessity
end OIBridge

#print axioms OIBridge.InterventionNecessity.record_cons
#print axioms OIBridge.InterventionNecessity.record_head
#print axioms OIBridge.InterventionNecessity.marg_rowsum_count
#print axioms OIBridge.InterventionNecessity.marg_colsum_count
#print axioms OIBridge.InterventionNecessity.marg_mem_doublyStochastic
#print axioms OIBridge.InterventionNecessity.run_bijective
#print axioms OIBridge.InterventionNecessity.intervened_marginal_doublyStochastic
#print axioms OIBridge.InterventionNecessity.sum_cnt_eq_card
#print axioms OIBridge.InterventionNecessity.cnt_eq_card
#print axioms OIBridge.InterventionNecessity.sum_cnt_cons_bijective
#print axioms OIBridge.InterventionNecessity.statCond_of_bijective
#print axioms OIBridge.InterventionNecessity.law_eq_cnt_div
#print axioms OIBridge.InterventionNecessity.statCond_of_matches
#print axioms OIBridge.InterventionNecessity.not_matches_of_not_statCond
#print axioms OIBridge.InterventionNecessity.permτ_bijective
#print axioms OIBridge.InterventionNecessity.resetτ_zero_bijective
#print axioms OIBridge.InterventionNecessity.six_cnt_perm
#print axioms OIBridge.InterventionNecessity.six_not_statCond_perm
#print axioms OIBridge.InterventionNecessity.six_marginal_counts
#print axioms OIBridge.InterventionNecessity.six_marginal_not_doublyStochastic
#print axioms OIBridge.InterventionNecessity.six_cnt_reset
#print axioms OIBridge.InterventionNecessity.six_not_statCond_reset
#print axioms OIBridge.InterventionNecessity.probe_cnt
#print axioms OIBridge.InterventionNecessity.probe_not_statCond
#print axioms OIBridge.InterventionNecessity.cnt_pair
#print axioms OIBridge.InterventionNecessity.cnt_root
#print axioms OIBridge.InterventionNecessity.matches_one_of_counts
#print axioms OIBridge.InterventionNecessity.sixOne_bijective
#print axioms OIBridge.InterventionNecessity.probeOne_bijective
#print axioms OIBridge.InterventionNecessity.six_matches_one
#print axioms OIBridge.InterventionNecessity.probe_matches_one
#print axioms OIBridge.InterventionNecessity.uniformReal_map
#print axioms OIBridge.InterventionNecessity.uniformReal_full
#print axioms OIBridge.InterventionNecessity.e1_of_bijective
#print axioms OIBridge.InterventionNecessity.unistochastic_mem
#print axioms OIBridge.InterventionNecessity.e1_of_e2
#print axioms OIBridge.InterventionNecessity.rooted_one_of_diag_close
#print axioms OIBridge.InterventionNecessity.fiInfty_w4_of_nr
#print axioms OIBridge.InterventionNecessity.w4_fi_of_e2K_return
#print axioms OIBridge.InterventionNecessity.refl_mul_self
#print axioms OIBridge.InterventionNecessity.refl_star
#print axioms OIBridge.InterventionNecessity.refl_mem_unitary
#print axioms OIBridge.InterventionNecessity.refl_pow
#print axioms OIBridge.InterventionNecessity.normSq_refl
#print axioms OIBridge.InterventionNecessity.normSq_one
#print axioms OIBridge.InterventionNecessity.not_unitary_halves
#print axioms OIBridge.InterventionNecessity.visible_sim
#print axioms OIBridge.InterventionNecessity.iterate_two_mul_of_involutive
#print axioms OIBridge.InterventionNecessity.marg_id
#print axioms OIBridge.InterventionNecessity.e2_of_involution
#print axioms OIBridge.InterventionNecessity.swap_intervened_doublyStochastic
#print axioms OIBridge.InterventionNecessity.swap_e2
#print axioms OIBridge.InterventionNecessity.six_visible_eq
#print axioms OIBridge.InterventionNecessity.six_map_eq
#print axioms OIBridge.InterventionNecessity.six_e2_red_rec
#print axioms OIBridge.InterventionNecessity.const_not_e1
#print axioms OIBridge.InterventionNecessity.probe_iterate
#print axioms OIBridge.InterventionNecessity.probe_count
#print axioms OIBridge.InterventionNecessity.probe_map
#print axioms OIBridge.InterventionNecessity.probe_e1_facts
#print axioms OIBridge.InterventionNecessity.hidMerge_iterate
#print axioms OIBridge.InterventionNecessity.hidMerge_map
#print axioms OIBridge.InterventionNecessity.hidMerge_facts
#print axioms OIBridge.InterventionNecessity.chain_map
#print axioms OIBridge.InterventionNecessity.chain_e2K
#print axioms OIBridge.InterventionNecessity.uniformRooted_toForward
#print axioms OIBridge.InterventionNecessity.rootedMap_uniform_doublyStochastic
#print axioms OIBridge.InterventionNecessity.nr_of_bijective
