import Mathlib
import Export
/-! V2.  The outside as a register of the observer's own past states.
A path = first state of the world and the observer's states x t just AFTER the errors of tick t (newest first).  The outside sees nothing else of the observer:
the next state of the world is U t (outside, x t).  Any error law K, any reversible steps, any finite outside, any correlations at the start. -/
set_option linter.unusedSectionVars false
namespace Past
open Finset Forget Export
variable {E O Ω A B : Type*} [Fintype E] [Fintype O] [Fintype Ω] [Fintype A] [Fintype B]

/-! ### Entropy of functions on a finite sample space -/
open Classical in
/-- law of the quantity a, for weights w -/
noncomputable def law (w : Ω → ℝ) (a : Ω → A) (x : A) : ℝ := ∑ ω with a ω = x, w ω
/-- entropy of the quantity a -/
noncomputable def ent (w : Ω → ℝ) (a : Ω → A) : ℝ := H (law w a)
/-- what a and b tell about each other; the same for one who knows c -/
noncomputable def tell (w : Ω → ℝ) (a : Ω → A) (b : Ω → B) : ℝ := ent w a + ent w b - ent w fun ω => (a ω, b ω)
noncomputable def tellGiven {C : Type*} [Fintype C] (w : Ω → ℝ) (a : Ω → A) (b : Ω → B) (c : Ω → C) : ℝ :=
  ent w (fun ω => (a ω, c ω)) + ent w (fun ω => (b ω, c ω)) - ent w (fun ω => (a ω, b ω, c ω)) - ent w c

theorem law_nonneg (w : Ω → ℝ) (hw : ∀ ω, 0 ≤ w ω) (a : Ω → A) (x) : 0 ≤ law w a x := sum_nonneg fun _ _ => hw _
theorem law_test (w : Ω → ℝ) (a : Ω → A) (φ : A → ℝ) : ∑ x, law w a x * φ x = ∑ ω, w ω * φ (a ω) := by
  classical
  unfold law
  rw [← sum_fiberwise univ a fun ω => w ω * φ (a ω)]
  refine sum_congr rfl fun x _ => ?_
  rw [sum_mul]; refine sum_congr (by congr) fun ω h => ?_
  rw [(mem_filter.1 h).2]
theorem law_total (w : Ω → ℝ) (a : Ω → A) : ∑ x, law w a x = ∑ ω, w ω := by simpa using law_test w a fun _ => 1
theorem law_comp (w : Ω → ℝ) (a : Ω → A) (g : A → B) : law (law w a) g = law w (g ∘ a) := by
  classical
  funext y
  have := law_test w a fun x => if g x = y then 1 else 0
  simp only [mul_ite, mul_one, mul_zero, ← sum_filter] at this
  unfold law at this ⊢; convert this using 2
  ext ω; simp

theorem ent_fun_le (w : Ω → ℝ) (hw : ∀ ω, 0 ≤ w ω) (a : Ω → A) (g : A → B) : ent w (g ∘ a) ≤ ent w a := by
  classical
  unfold ent; rw [← law_comp]
  set p := law w a with hp
  have p0 : ∀ x, 0 ≤ p x := law_nonneg w hw a
  unfold H law
  rw [neg_le_neg_iff, ← sum_fiberwise univ g fun x => p x * Real.log (p x)]
  refine sum_le_sum fun y _ => ?_
  rw [sum_mul]
  refine (le_of_eq (sum_congr (by congr) fun _ _ => rfl)).trans (sum_le_sum fun x hx => ?_)
  rcases (p0 x).eq_or_lt with h | h
  · rw [← h]; simp
  · exact mul_le_mul_of_nonneg_left (Real.log_le_log h (single_le_sum (f := p) (fun _ _ => p0 _) hx)) h.le

theorem ent_congr (w : Ω → ℝ) (hw : ∀ ω, 0 ≤ w ω) (a : Ω → A) (b : Ω → B) (g : A → B) (h : ∀ ω, b ω = g (a ω)) : ent w b ≤ ent w a := by
  have : b = g ∘ a := funext h
  rw [this]; exact ent_fun_le w hw a g

theorem ent_pair_le [Nonempty A] [Nonempty B] (w : Ω → ℝ) (hw : ∀ ω, 0 ≤ w ω) (one : ∑ ω, w ω = 1) (a : Ω → A) (b : Ω → B) :
    ent w (fun ω => (a ω, b ω)) ≤ ent w a + ent w b := by
  set f := law w fun ω => (a ω, b ω) with hf
  have f1 : ∑ p, f p = 1 := by rw [hf, law_total, one]
  have m := marg_le f (law_nonneg w hw _)
  have c := chain f
  have ha : (fun x => ∑ y, f (x, y)) = law w a := by
    classical
    funext x; have := congrFun (law_comp w (fun ω => (a ω, b ω)) Prod.fst) x
    have e : (Prod.fst ∘ fun ω => (a ω, b ω)) = a := rfl
    rw [e] at this; rw [← this]; unfold law; rw [sum_filter, Fintype.sum_prod_type]; simp [hf, law]
  have hb : (fun y => ∑ x, f (x, y)) = law w b := by
    classical
    funext y; have := congrFun (law_comp w (fun ω => (a ω, b ω)) Prod.snd) y
    have e : (Prod.snd ∘ fun ω => (a ω, b ω)) = b := rfl
    rw [e] at this; rw [← this]; unfold law; rw [sum_filter, Fintype.sum_prod_type_right]; simp [hf, law]
  rw [ha] at c; rw [hb] at m
  have h1 : (Fintype.card A : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h2 : (Fintype.card B : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [J_eq f f1, J_eq _ (by rw [law_total, one]), Fintype.card_prod, Nat.cast_mul, Real.log_mul h1 h2] at c
  rw [J_eq _ (by rw [law_total, one])] at m
  unfold ent; linarith

/-! ### The path -/
variable (K : O → O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ)
/-- the world after T ticks, from its first state and the observer's states after the errors -/
def now : (T : ℕ) → (E × O) × (Fin T → O) → E × O
  | 0, p => p.1
  | T+1, p => U T ((now T (p.1, Fin.tail p.2)).1, p.2 0)
/-- weight of a path -/
noncomputable def path : (T : ℕ) → (E × O) × (Fin T → O) → ℝ
  | 0, p => f p.1
  | T+1, p => path T (p.1, Fin.tail p.2) * K (now U T (p.1, Fin.tail p.2)).2 (p.2 0)

theorem split (T : ℕ) (φ : (E × O) × (Fin (T+1) → O) → ℝ) :
    ∑ p, φ p = ∑ p : (E × O) × (Fin T → O), ∑ x : O, φ (p.1, Fin.cons x p.2) := by
  rw [Fintype.sum_prod_type (f := φ), Fintype.sum_prod_type (f := fun p : (E × O) × (Fin T → O) => ∑ x : O, φ (p.1, Fin.cons x p.2))]
  refine sum_congr rfl fun s _ => ?_
  have := (Fin.consEquiv (fun _ : Fin (T+1) => O)).sum_comp fun x : Fin (T+1) → O => φ (s, x)
  rw [← this, Fintype.sum_prod_type, sum_comm]; rfl

/-- the paths carry exactly the world of Export.lean -/
theorem path_test : ∀ (T : ℕ) (φ : E × O → ℝ), ∑ p, path K U f T p * φ (now U T p) = ∑ s, world K U f T s * φ s
  | 0, φ => by simp [path, now, world, Fintype.sum_prod_type]
  | T+1, φ => by
    rw [split]
    simp only [path, now, Fin.tail_cons, Fin.cons_zero, mul_assoc, ← mul_sum]
    rw [path_test T fun s => ∑ x, K s.2 x * φ (U T (s.1, x))]
    show _ = ∑ s, onB K (world K U f T) ((U T).symm s) * φ s
    rw [← Equiv.sum_comp (U T) fun s => onB K (world K U f T) ((U T).symm s) * φ s, Fintype.sum_prod_type, Fintype.sum_prod_type]
    simp only [Equiv.symm_apply_apply]
    refine sum_congr rfl fun e _ => ?_
    show _ = ∑ x, (∑ o, world K U f T (e, o) * K o x) * φ (U T (e, x))
    simp only [mul_sum, sum_mul]; rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem path_law (T : ℕ) : law (path K U f T) (now U T) = world K U f T := by
  classical
  funext s
  have := path_test K U f T fun r => if r = s then 1 else 0
  simp only [mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true] at this
  unfold law; rw [sum_filter, ← this]; exact sum_congr rfl fun p _ => by congr

theorem path_nonneg (hK : ∀ x y, 0 ≤ K x y) (hf : ∀ p, 0 ≤ f p) : ∀ T p, 0 ≤ path K U f T p
  | 0, _ => hf _
  | T+1, _ => mul_nonneg (path_nonneg hK hf T _) (hK _ _)

/-- **Only through its states.**  First state of the outside and the observer's states after the errors fix the outside for ever (and, after one tick, the whole world). -/
def follow : (T : ℕ) → E × (Fin (T+1) → O) → E × O
  | 0, r => U 0 (r.1, r.2 0)
  | T+1, r => U (T+1) ((follow T (r.1, Fin.tail r.2)).1, r.2 0)
theorem now_follow : ∀ T (p : (E × O) × (Fin (T+1) → O)), now U (T+1) p = follow U T (p.1.1, p.2)
  | 0, _ => rfl
  | T+1, p => by
    show U (T+1) ((now U (T+1) (p.1, Fin.tail p.2)).1, p.2 0) = _
    rw [now_follow T]; rfl

/-- **The outside must hold information about past states of the observer that the observer itself no longer has.**
x = the observer's states just after the errors at ticks 0 … T-1.  What the outside tells about x to somebody who already sees the observer:
at least (1-κ) J0 per tick, minus one amount log|O|. -/
theorem past_states_outside [Nonempty E] [Nonempty O] {κ} (k1 : κ ≤ 1) (h : Noise κ K) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1)
    (T : ℕ) (J0 : ℝ) (keep : ∀ t < T+1, J0 ≤ knowO (world K U f t)) :
    (T+1) * ((1-κ) * J0) - Real.log (Fintype.card O) ≤
      tellGiven (path K U f (T+1)) (fun p => (now U (T+1) p).1) (fun p => p.2) (fun p => (now U (T+1) p).2) := by
  set w := path K U f (T+1) with hw
  have w0 : ∀ p, 0 ≤ w p := path_nonneg K U f h.nonneg hf _
  have w1 : ∑ p, w p = 1 := by
    have := path_test K U f (T+1) fun _ => 1
    simp only [mul_one] at this; rw [hw, this, world_total h, one]
  -- entropy of the start of the outside
  have start : ent w (fun p => p.1.1) = H fun e => ∑ o, f (e, o) := by
    have key : ∀ T (φ : E × O → ℝ), ∑ p, path K U f T p * φ p.1 = ∑ s, f s * φ s := by
      intro T φ; induction T with
      | zero => simp [path, Fintype.sum_prod_type]
      | succ T ih =>
        rw [split]; simp only [path, Fin.tail_cons, Fin.cons_zero, mul_right_comm _ _ (φ _), ← mul_sum, h.total, mul_one]; exact ih
    unfold ent; congr 1; funext e
    classical
    have := key (T+1) fun s => if s.1 = e then 1 else 0
    simp only [mul_ite, mul_one, mul_zero] at this
    unfold law; rw [sum_filter]; refine Eq.trans ?_ (this.trans ?_)
    · exact sum_congr rfl fun p _ => by congr
    · rw [Fintype.sum_prod_type, Fintype.sum_eq_single e (fun e' ne => by simp [ne])]; simp
  -- the triple is a function of (first outside, x)
  have triple : ent w (fun p => ((now U (T+1) p).1, p.2, (now U (T+1) p).2)) ≤ ent w (fun p => p.1.1) + ent w (fun p => p.2) :=
    (ent_congr w w0 (fun p => (p.1.1, p.2)) _ (fun r => ((follow U T r).1, r.2, (follow U T r).2)) fun p => by simp only [now_follow]).trans
      (ent_pair_le w w0 w1 _ _)
  have xo : ent w (fun p => p.2) ≤ ent w (fun p => (p.2, (now U (T+1) p).2)) := ent_congr w w0 _ _ Prod.fst fun _ => rfl
  have whole : ent w (fun p => ((now U (T+1) p).1, (now U (T+1) p).2)) = H (world K U f (T+1)) := by
    unfold ent; rw [← path_law K U f (T+1)]
  have obs : ent w (fun p => (now U (T+1) p).2) ≤ Real.log (Fintype.card O) := by
    have a := J_nonneg (law w fun p => (now U (T+1) p).2) (law_nonneg w w0 _)
    rw [J_eq _ (by rw [law_total, w1])] at a; unfold ent; linarith
  -- production
  have prod : H (fun e => ∑ o, f (e, o)) + (T+1) * ((1-κ) * J0) ≤ H (world K U f (T+1)) := by
    have a := losses h U f hf (T+1)
    have b : ((T+1 : ℕ) : ℝ) * J0 ≤ ∑ t ∈ range (T+1), condO (world K U f t) := by
      have := card_nsmul_le_sum (range (T+1)) (fun t => condO (world K U f t)) J0 fun t ht =>
        (keep t (mem_range.1 ht)).trans (knowO_le_condO _ (world_nonneg h U f hf t))
      simpa using this
    have b' := mul_le_mul_of_nonneg_left b (show 0 ≤ 1-κ by linarith)
    have x0 := J_eq f one
    have x1 := J_eq (world K U f (T+1)) (by rw [world_total h, one])
    -- entropy of the first outside is at most that of the first world
    have m : H (fun e => ∑ o, f (e, o)) ≤ H f := by
      have := ent_fun_le f hf id Prod.fst
      have i : law f (id : E × O → E × O) = f := by
        classical
        funext s; simp [law, filter_eq']
      have j : law f (Prod.fst ∘ (id : E × O → E × O)) = fun e => ∑ o, f (e, o) := by
        classical
        funext e; unfold law; rw [sum_filter, Fintype.sum_prod_type, Fintype.sum_eq_single e (fun e' ne => by simp [ne])]; simp
      unfold ent at this; rwa [i, j] at this
    push_cast at b'; nlinarith
  rw [start] at triple
  unfold tellGiven; rw [whole]; linarith

/-- the same without conditioning: outside and past states -/
theorem outside_is_register [Nonempty E] [Nonempty O] (hK : ∀ x y, 0 ≤ K x y) (hf : ∀ p, 0 ≤ f p) (T : ℕ) (w1 : ∑ p, path K U f (T+1) p = 1) :
    ent (path K U f (T+1)) (fun p => (now U (T+1) p).1) - ent (path K U f (T+1)) (fun p => p.1.1) ≤
      tell (path K U f (T+1)) (fun p => (now U (T+1) p).1) (fun p => p.2) := by
  have w0 := path_nonneg K U f hK hf (T+1)
  have a : ent (path K U f (T+1)) (fun p => ((now U (T+1) p).1, p.2)) ≤ _ :=
    (ent_congr _ w0 (fun p => (p.1.1, p.2)) _ (fun r => ((follow U T r).1, r.2)) fun p => by simp only [now_follow]).trans (ent_pair_le _ w0 w1 _ _)
  unfold tell; linarith

/-- n two-valued cells, each replaced by a random value with probability d per tick -/
theorem past_states_outside_cells [Nonempty E] {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n : ℕ) (U : ℕ → Equiv.Perm (E × (Fin n → Bool))) (f : E × (Fin n → Bool) → ℝ)
    (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (T : ℕ) (J0 : ℝ) (keep : ∀ t < T+1, J0 ≤ knowO (world (all (fresh Bool d) n) U f t)) :
    (T+1) * (d*(2-d) * J0) - n * Real.log 2 ≤
      tellGiven (path (all (fresh Bool d) n) U f (T+1)) (fun p => (now U (T+1) p).1) (fun p => p.2) (fun p => (now U (T+1) p).2) := by
  have := past_states_outside (all (fresh Bool d) n) U f (κ := (1-d)^2) (by nlinarith) (all_noise (sq_nonneg _) (by nlinarith) (fresh_bool h0 h1) n) hf one T J0 keep
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin, Nat.cast_pow, Nat.cast_ofNat, Real.log_pow] at this
  have e : 1 - (1-d)^2 = d*(2-d) := by ring
  rwa [e] at this
end Past
#print axioms Past.past_states_outside
#print axioms Past.past_states_outside_cells
#print axioms Past.outside_is_register
