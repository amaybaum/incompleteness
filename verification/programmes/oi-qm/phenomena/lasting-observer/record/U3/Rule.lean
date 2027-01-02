import Mathlib
import Export
/-! U3.  The same bound for a second-order rule, outside and observer acting on each other, errors only on the value just written in the observer's cells.
State ((eu, ev), a, b): older and newer slice of the outside, older and newer slice of the observer. -/
set_option linter.unusedSectionVars false
namespace Rule
open Finset Forget Export
variable {E V : Type*} [Fintype E] [Fintype V] [AddCommGroup E] [AddCommGroup V]

/-- errors on the newer slice b, then x(t+1) = F(x(t)) - x(t-1) everywhere; FE, FO: any functions of the whole newer slice -/
noncomputable def tick (K : V → V → ℝ) (FE : E → V → E) (FO : E → V → V) (w : ((E × E) × V) × V → ℝ) : ((E × E) × V) × V → ℝ :=
  fun s => onB K w (((FE s.1.1.1 s.1.2 - s.1.1.2, s.1.1.1), FO s.1.1.1 s.1.2 - s.2), s.1.2)

/-- the step as a bijection -/
def step (FE : E → V → E) (FO : E → V → V) : ((E × E) × V) × V ≃ ((E × E) × V) × V where
  toFun s := (((FE s.1.1.1 s.1.2 - s.1.1.2, s.1.1.1), FO s.1.1.1 s.1.2 - s.2), s.1.2)
  invFun r := (((r.1.1.2, FE r.1.1.2 r.2 - r.1.1.1), r.2), FO r.1.1.2 r.2 - r.1.2)
  left_inv s := by simp
  right_inv r := by simp

/-- knowledge about both slices of the observer for one who sees the outside / for nobody else -/
noncomputable def condV (w : ((E × E) × V) × V → ℝ) : ℝ := ∑ e, J fun p : V × V => w ((e, p.1), p.2)
noncomputable def knowV (w : ((E × E) × V) × V → ℝ) : ℝ := J fun p : V × V => ∑ e, w ((e, p.1), p.2)
noncomputable def knowOut (w : ((E × E) × V) × V → ℝ) : ℝ := J fun e : E × E => ∑ p : V × V, w ((e, p.1), p.2)

theorem split (w : ((E × E) × V) × V → ℝ) : J w = knowOut w + condV w := by
  rw [← J_equiv (Equiv.prodAssoc (E × E) V V).symm w, chain]; rfl

variable {κ : ℝ} {K : V → V → ℝ} (h : Noise κ K) (FE : E → V → E) (FO : E → V → V)
include h
theorem tick_nonneg (w : ((E × E) × V) × V → ℝ) (hw : ∀ s, 0 ≤ w s) (s) : 0 ≤ tick K FE FO w s := app_nonneg h _ (fun _ => hw _) _
theorem tick_total (w : ((E × E) × V) × V → ℝ) : ∑ s, tick K FE FO w s = ∑ s, w s := by
  have : ∑ s, tick K FE FO w s = ∑ s, onB K w s := (step FE FO).sum_comp (onB K w)
  rw [this, Fintype.sum_prod_type (f := onB K w), Fintype.sum_prod_type (f := w)]
  exact sum_congr rfl fun a _ => app_total h fun b => w (a, b)

/-- **Two ticks lose at least (1-κ) times the knowledge about the whole observer (both slices).** -/
theorem two_ticks (k : κ ≤ 1) (FE' : E → V → E) (FO' : E → V → V) (w : ((E × E) × V) × V → ℝ) (hw : ∀ s, 0 ≤ w s) :
    J (tick K FE' FO' (tick K FE FO w)) ≤ J w - (1-κ) * condV w := by
  set w1 := tick K FE FO w with hw1
  have n0 : ∀ s, 0 ≤ onB K w s := fun s => app_nonneg h _ (fun _ => hw _) _
  have A : J w1 ≤ κ * J w + (1-κ) * J (fun p => ∑ b, w (p, b)) := (J_equiv (step FE FO) (onB K w)).trans_le (onB_le h w hw)
  have B : J (tick K FE' FO' w1) ≤ κ * J w1 + (1-κ) * J (fun p => ∑ b, w1 (p, b)) :=
    (J_equiv (step FE' FO') (onB K w1)).trans_le (onB_le h w1 (tick_nonneg h FE FO w hw))
  have C := chain w1
  -- what is known of the slice written now, given all the rest, is at least what was known of the older slice given the outside
  have D : ∑ e, J (fun a => ∑ b, w ((e, a), b)) ≤ ∑ p, J (fun b => w1 (p, b)) := by
    have d1 : ∑ p, J (fun b => w1 (p, b)) = ∑ e, ∑ b, J (fun a => onB K w ((e, a), b)) := by
      rw [Fintype.sum_prod_type, sum_comm, sum_comm (f := fun (e : E × E) (b : V) => J fun a => onB K w ((e, a), b))]
      refine sum_congr rfl fun b _ => ?_
      let g : E × E ≃ E × E := { toFun := fun e => (FE e.1 b - e.2, e.1), invFun := fun r => (r.2, FE r.2 b - r.1), left_inv := fun e => by simp, right_inv := fun r => by simp }
      rw [← g.sum_comp (fun e => J fun a => onB K w ((e, a), b))]
      refine sum_congr rfl fun e _ => ?_
      exact J_equiv (Equiv.subLeft (FO e.1 b)) fun a => onB K w ((g e, a), b)
    rw [d1]
    refine sum_le_sum fun e _ => ?_
    have m := marg_le (fun q : V × V => onB K w ((e, q.2), q.1)) fun _ => n0 _
    refine le_trans (le_of_eq ?_) m
    congr 1; funext a; exact (app_total h fun b => w ((e, a), b)).symm
  have S := split w
  have F := chain fun p : (E × E) × V => ∑ b, w (p, b)
  have F' : J (fun e : E × E => ∑ a, ∑ b, w ((e, a), b)) = knowOut w := by unfold knowOut; simp only [Fintype.sum_prod_type]
  rw [F'] at F
  have D' := mul_le_mul_of_nonneg_left D (show 0 ≤ 1-κ by linarith)
  have e1 : J (fun p => ∑ b, w1 (p, b)) = J w1 - ∑ p, J (fun b => w1 (p, b)) := by linarith
  have e2 : J (fun p => ∑ b, w (p, b)) = knowOut w + ∑ e, J (fun a => ∑ b, w ((e, a), b)) := F
  have e3 : condV w = J w - knowOut w := by linarith
  rw [e1] at B; rw [e2] at A; rw [e3]; nlinarith

noncomputable def run (K : V → V → ℝ) (FE : ℕ → E → V → E) (FO : ℕ → E → V → V) (w : ((E × E) × V) × V → ℝ) : ℕ → ((E × E) × V) × V → ℝ
  | 0 => w
  | t+1 => tick K (FE t) (FO t) (run K FE FO w t)
theorem run_nonneg (FE : ℕ → E → V → E) (FO : ℕ → E → V → V) (w : ((E × E) × V) × V → ℝ) (hw : ∀ s, 0 ≤ w s) : ∀ t s, 0 ≤ run K FE FO w t s
  | 0 => hw
  | t+1 => tick_nonneg h _ _ _ (run_nonneg FE FO w hw t)
theorem run_total (FE : ℕ → E → V → E) (FO : ℕ → E → V → V) (w : ((E × E) × V) × V → ℝ) : ∀ t, ∑ s, run K FE FO w t s = ∑ s, w s
  | 0 => rfl
  | t+1 => (tick_total h _ _ _).trans (run_total FE FO w t)

/-- **B1 for second-order rules with a reacting outside.** If both slices of the observer are known to at least J0 at the even ticks 0, 2, …, 2m-2,
the entropy of the outside (both slices) has risen by at least m (1-κ) J0 - log(number of observer states) after 2m ticks. -/
theorem second_order_export (k : κ ≤ 1) (FE : ℕ → E → V → E) (FO : ℕ → E → V → V) (w : ((E × E) × V) × V → ℝ) (hw : ∀ s, 0 ≤ w s) (one : ∑ s, w s = 1)
    (m : ℕ) (J0 : ℝ) (keep : ∀ i < m, J0 ≤ knowV (run K FE FO w (2*i))) :
    m * ((1-κ) * J0) - Real.log (Fintype.card (V × V)) ≤
      H (fun e : E × E => ∑ p : V × V, run K FE FO w (2*m) ((e, p.1), p.2)) - H (fun e : E × E => ∑ p : V × V, w ((e, p.1), p.2)) := by
  have L : J (run K FE FO w (2*m)) + m * ((1-κ) * J0) ≤ J w := by
    induction m with
    | zero => simp [run]
    | succ m ih =>
      have a := two_ticks h (FE (2*m)) (FO (2*m)) k (FE (2*m+1)) (FO (2*m+1)) (run K FE FO w (2*m)) (run_nonneg h FE FO w hw _)
      have b : knowV (run K FE FO w (2*m)) ≤ condV (run K FE FO w (2*m)) :=
        marg_le (fun q : (E × E) × (V × V) => run K FE FO w (2*m) ((q.1, q.2.1), q.2.2)) fun _ => run_nonneg h FE FO w hw _ _
      have c := mul_le_mul_of_nonneg_left ((keep m (by omega)).trans b) (show 0 ≤ 1-κ by linarith)
      have d := ih fun i hi => keep i (by omega)
      have e : J (run K FE FO w (2*(m+1))) ≤ J (run K FE FO w (2*m)) - (1-κ) * condV (run K FE FO w (2*m)) := a
      push_cast; linarith
  have tot : ∀ v : ((E × E) × V) × V → ℝ, ∑ s, v s = 1 → ∑ e : E × E, ∑ p : V × V, v ((e, p.1), p.2) = 1 := fun v hv => by
    rw [← hv, ← (Equiv.prodAssoc (E × E) V V).symm.sum_comp v]
    exact (Fintype.sum_prod_type (f := fun q : (E × E) × (V × V) => v ((q.1, q.2.1), q.2.2))).symm
  have t1 : ∑ s, run K FE FO w (2*m) s = 1 := (run_total h FE FO w _).trans one
  have s0 := split w
  have s1 := split (run K FE FO w (2*m))
  have c0 : condV w ≤ Real.log (Fintype.card (V × V)) :=
    condO_le (fun q : (E × E) × (V × V) => w ((q.1, q.2.1), q.2.2)) (fun _ => hw _) (by rw [Fintype.sum_prod_type (f := fun q : (E × E) × (V × V) => w ((q.1, q.2.1), q.2.2))]; exact tot w one)
  have c1 : 0 ≤ condV (run K FE FO w (2*m)) := sum_nonneg fun _ _ => J_nonneg _ fun _ => run_nonneg h FE FO w hw _ _
  have x0 : knowOut w = _ := J_eq _ (tot w one)
  have x1 : knowOut (run K FE FO w (2*m)) = _ := J_eq _ (tot _ t1)
  rw [x0] at s0; rw [x1] at s1; linarith

omit h in
/-- the rounded rule: observer cells at `o i`, outside cells at `e j` (any finite region, say larger than all signals can cross), cells beyond with prescribed values `far t` -/
noncomputable def newVal (q : ℕ) {nE nO : ℕ} (e : Fin nE → ℤ × ℤ × ℤ) (o : Fin nO → ℤ × ℤ × ℤ) (far : ℤ × ℤ × ℤ → ZMod q)
    (x : Fin nE → ZMod q) (y : Fin nO → ZMod q) (r : ℤ × ℤ × ℤ) : ZMod q :=
  open Classical in
  let val (s : ℤ × ℤ × ℤ) : ℕ := (if h : ∃ i, o i = s then y h.choose else if h : ∃ j, e j = s then x h.choose else far s).val
  (((∑ s ∈ ({(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)} : Finset (ℤ × ℤ × ℤ)), val (r + s)) + 1) / 3 : ℕ)

omit h in
/-- **B1 in the rounded rule**, two values, errors (random value with probability d) on everything written in the n observer cells: d J0 per TWO ticks (d(2-d) J0 with the sharp factor of `fresh_bool`). -/
theorem rounded_export {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) {nE n : ℕ} (e : Fin nE → ℤ × ℤ × ℤ) (o : Fin n → ℤ × ℤ × ℤ) (far : ℕ → ℤ × ℤ × ℤ → ZMod 2)
    (w : (((Fin nE → ZMod 2) × (Fin nE → ZMod 2)) × (Fin n → ZMod 2)) × (Fin n → ZMod 2) → ℝ) (hw : ∀ s, 0 ≤ w s) (one : ∑ s, w s = 1) (m : ℕ) (J0 : ℝ)
    (keep : ∀ i < m, J0 ≤ knowV (run (all (fresh (ZMod 2) d) n) (fun t x y j => newVal 2 e o (far t) x y (e j)) (fun t x y i => newVal 2 e o (far t) x y (o i)) w (2*i))) :
    m * (d * J0) - 2 * n * Real.log 2 ≤
      H (fun x : (Fin nE → ZMod 2) × (Fin nE → ZMod 2) => ∑ p : (Fin n → ZMod 2) × (Fin n → ZMod 2),
        run (all (fresh (ZMod 2) d) n) (fun t x y j => newVal 2 e o (far t) x y (e j)) (fun t x y i => newVal 2 e o (far t) x y (o i)) w (2*m) ((x, p.1), p.2))
      - H (fun x : (Fin nE → ZMod 2) × (Fin nE → ZMod 2) => ∑ p : (Fin n → ZMod 2) × (Fin n → ZMod 2), w ((x, p.1), p.2)) := by
  have N := all_noise (by linarith) (by linarith) (fresh_noise (A := ZMod 2) h0.le h1) n
  have := second_order_export N (by linarith) (fun t x y j => newVal 2 e o (far t) x y (e j)) (fun t x y i => newVal 2 e o (far t) x y (o i)) w hw one m J0 keep
  have c : Real.log (Fintype.card ((Fin n → ZMod 2) × (Fin n → ZMod 2))) = 2 * n * Real.log 2 := by
    simp [Fintype.card_prod, ZMod.card]; rw [← pow_add, Real.log_pow]; push_cast; ring
  rw [c] at this
  have e : 1 - (1 - d) = d := by ring
  rwa [e] at this
end Rule
#print axioms Rule.two_ticks
#print axioms Rule.second_order_export
#print axioms Rule.rounded_export
