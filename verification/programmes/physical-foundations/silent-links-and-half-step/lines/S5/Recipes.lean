import Mathlib
/-! Recipes for a message, and where the thing that decides about a link may lie. -/
open Finset
namespace Recipes

/-- **Sender knows.** `b r x` is the far answer when the hidden digits are `r` and the sender asks `x`.
If it depends on `x`, whoever knows `r` before asking writes any bit `m` into the far answer. -/
theorem sender_writes {R : Type*} (b : R → Bool → Bool) (live : ∀ r, b r false ≠ b r true) :
    ∃ choose : R → Bool → Bool, ∀ r m, b r (choose r m) = m := by
  refine ⟨fun r m => if b r false = m then false else true, fun r m => ?_⟩
  have := live r
  by_cases h : b r false = m
  · simp [h]
  · simp only [h, if_false]
    cases h1 : b r false <;> cases h2 : b r true <;> cases m <;> simp_all

/-- **Twins.** Two pairs with the same digits, known to nobody. The second is asked with setting 0.
The far answers agree always if the first is asked with 0, and differ exactly on the states
where the link acts if it is asked with 1. -/
theorem twins {R : Type*} [Fintype R] (w : R → ℝ) (b : R → Bool → Bool) :
    (∑ r, w r * (if b r false = b r false then 0 else 1)) = 0 ∧
    (∑ r, w r * (if b r true = b r false then 0 else 1 : ℝ))
      = ∑ r, if b r false ≠ b r true then w r else 0 := by
  constructor
  · simp
  · refine sum_congr rfl fun r _ => ?_
    by_cases h : b r true = b r false
    · simp [h]
    · simp [h, Ne.symm h]

/-- **Upstream head / spent digits.** One-to-one contact of a blank note (value `n0`) with a digit `d`,
after which the note tells `d`: then the cell the digit came from has a value fixed by the note. -/
theorem spent_is_known {D N : Type*} (c : N × D → N × D) (n0 : N)
    (tells : ∀ d d', (c (n0, d)).1 = (c (n0, d')).1 → d = d') :
    ∃ g : N → D → Prop, (∀ n, ∀ e e', g n e → g n e' → e = e') ∧ ∀ d, g (c (n0, d)).1 (c (n0, d)).2 := by
  refine ⟨fun n e => ∃ d, (c (n0, d)).1 = n ∧ (c (n0, d)).2 = e, ?_, fun d => ⟨d, rfl, rfl⟩⟩
  rintro n e e' ⟨d, h1, h2⟩ ⟨d', h1', h2'⟩
  have := tells d d' (h1.trans h1'.symm)
  subst this; rw [← h2, ← h2']

/-- **Cutting the link.** `p x y` is the chance that the two answers agree, link whole; `q` link cut.
`E = 2p - 1`. If `S` is above 2 whole and at most 2 cut, one chance moves by at least `(S-2)/8`. -/
theorem cut_shows (p q : Fin 2 → Fin 2 → ℝ) (s : ℝ)
    (hp : s ≤ (2*p 0 0-1) + (2*p 0 1-1) + (2*p 1 0-1) - (2*p 1 1-1))
    (hq : (2*q 0 0-1) + (2*q 0 1-1) + (2*q 1 0-1) - (2*q 1 1-1) ≤ 2) :
    ∃ x y, (s - 2) / 8 ≤ |p x y - q x y| := by
  by_contra h
  push Not at h
  have a := (abs_lt.1 (h 0 0)); have b := (abs_lt.1 (h 0 1))
  have c := (abs_lt.1 (h 1 0)); have d := (abs_lt.1 (h 1 1))
  linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2]

/-- **Finitely many digits do not name a partner.** Halves of `k` cells with `q` values:
among more than `q^k * q^k` pairs two have the same contents in both halves. So the contents of the
halves are the same whether these two are linked straight or crossed. -/
theorem partner_not_in_halves (q k n : ℕ) (hn : (q ^ k) * (q ^ k) < n)
    (A B : Fin n → (Fin k → Fin q)) : ∃ i j, i ≠ j ∧ A i = A j ∧ B i = B j := by
  have : Fintype.card ((Fin k → Fin q) × (Fin k → Fin q)) < Fintype.card (Fin n) := by
    simpa using hn
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun i => (A i, B i)) this
  exact ⟨i, j, hij, congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- **OI's class.** `next = f (present) - before`. If the digit at `j` makes a difference to `f i`
for the present surroundings, the values of `i` at the next and the previous tick tell the two apart. -/
theorem end_is_read {I A : Type*} [AddGroup A] (f : I → (I → A) → A) (i : I)
    (now now' before before' : I → A) (hb : before i = before' i) (h : f i now ≠ f i now') :
    f i now - before i ≠ f i now' - before' i := by
  rw [hb]; exact fun e => h (sub_left_injective e)

/-- OI's explicit rule (SM 3.1), one step: a site is always read by its right neighbour. -/
theorem ring_read {A : Type*} [AddCommGroup A] (left right old new : A) (h : new = left + right - old) :
    left = new + old - right := by subst h; abel

/-- **Where the deciding cell may lie.** Ordinary news travels at one speed. Suppose that for every
meeting place `Z`, news of an act at `X` is there no later than news from both ends `A`, `B`.
In Euclidean geometry that holds exactly if `X` lies on the straight segment between the ends. -/
theorem straight {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B X : V) :
    (∀ Z, dist X Z ≤ max (dist A Z) (dist B Z)) ↔ X ∈ segment ℝ A B := by
  constructor
  · intro h
    by_contra hX
    have hne : (segment ℝ A B).Nonempty := ⟨A, left_mem_segment ℝ A B⟩
    have hcp : IsCompact (segment ℝ A B) := by
      rw [segment_eq_image]
      exact isCompact_Icc.image (by fun_prop)
    obtain ⟨P, hP, hmin⟩ := exists_norm_eq_iInf_of_complete_convex hne hcp.isComplete
      (convex_segment A B) X
    have hin := (norm_eq_iInf_iff_real_inner_le_zero (convex_segment A B) hP).1 hmin
    have hr : 0 < ‖X - P‖ := norm_pos_iff.2 (fun e => hX (by rw [sub_eq_zero.1 e]; exact hP))
    set r := ‖X - P‖ with hrdef
    set t : ℝ := (‖A - P‖ ^ 2 + ‖B - P‖ ^ 2) / r ^ 2 with ht
    have t0 : 0 ≤ t := by positivity
    have tr : t * r ^ 2 = ‖A - P‖ ^ 2 + ‖B - P‖ ^ 2 := by rw [ht]; field_simp
    have far : ∀ C ∈ segment ℝ A B, ‖C - P‖ ^ 2 ≤ t * r ^ 2 →
        dist C (P - t • (X - P)) < dist X (P - t • (X - P)) := by
      intro C hC hle
      have e1 : dist X (P - t • (X - P)) = (1 + t) * r := by
        rw [dist_eq_norm, show X - (P - t • (X - P)) = (1 + t) • (X - P) by module,
          norm_smul, Real.norm_of_nonneg (by linarith)]
      have e2 : dist C (P - t • (X - P)) ^ 2 = ‖C - P‖ ^ 2 + 2 * t * inner ℝ (X - P) (C - P)
          + t ^ 2 * r ^ 2 := by
        rw [dist_eq_norm, show C - (P - t • (X - P)) = (C - P) + t • (X - P) by module,
          norm_add_sq_real, norm_smul, inner_smul_right, real_inner_comm, Real.norm_of_nonneg t0]
        ring
      have e3 := hin C hC
      rw [e1]
      apply lt_of_pow_lt_pow_left₀ 2 (by positivity)
      rw [e2]
      nlinarith [mul_nonneg t0 (neg_nonneg.2 e3), pow_pos hr 2]
    have h1 := far A (left_mem_segment ℝ A B) (by rw [tr]; nlinarith [sq_nonneg ‖B - P‖])
    have h2 := far B (right_mem_segment ℝ A B) (by rw [tr]; nlinarith [sq_nonneg ‖A - P‖])
    exact absurd (h (P - t • (X - P))) (not_le.2 (max_lt h1 h2))
  · intro hX Z
    have := (convex_closedBall Z (max (dist A Z) (dist B Z))).segment_subset
      (Metric.mem_closedBall.2 (le_max_left _ _)) (Metric.mem_closedBall.2 (le_max_right _ _)) hX
    exact Metric.mem_closedBall.1 this

/-- **Closed for `T` ticks.** A law whose reading sets may depend on the state: `N x i` are the cells
that `i` reads in state `x`. `L t` is the part still known after `t` ticks (it may shrink). If each cell of
`L (t+1)` reads only `L t`, links included, then the start inside `L 0` fixes `L t` for all these ticks:
whatever the rest of the world is. So the same start gives the same hidden digits. -/
theorem closed_region {I A : Type*} (F : (I → A) → (I → A)) (N : (I → A) → I → Set I)
    (reads : ∀ x y i, (∀ j ∈ N x i, x j = y j) → F x i = F y i)
    (L : ℕ → Set I) (x y : I → A) (h0 : ∀ i ∈ L 0, x i = y i) (T : ℕ)
    (stay : ∀ t < T, ∀ i ∈ L (t+1), N (F^[t] x) i ⊆ L t) :
    ∀ t ≤ T, ∀ i ∈ L t, F^[t] x i = F^[t] y i := by
  intro t; induction t with
  | zero => intro _ i hi; simpa using h0 i hi
  | succ t ih =>
    intro ht i hi
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    exact reads _ _ _ fun j hj => ih (by omega) j (stay t (by omega) i hi hj)

end Recipes
#print axioms Recipes.sender_writes
#print axioms Recipes.twins
#print axioms Recipes.spent_is_known
#print axioms Recipes.cut_shows
#print axioms Recipes.partner_not_in_halves
#print axioms Recipes.end_is_read
#print axioms Recipes.ring_read
#print axioms Recipes.straight
#print axioms Recipes.closed_region
