import FiniteReach
set_option linter.unusedSectionVars false
namespace FiniteReach
open Finset
noncomputable section
/-! # Part X4. Choices made inside. Uses line B1's file `FiniteReach.lean` (bound, quantum_large, reach, IsLocal, ReadsOnly). -/
section Inside

/-- summing out all copies but the picked one -/
theorem pick {L I X : Type*} [Fintype L] [Fintype I] [Fintype X] [DecidableEq L] [DecidableEq I] [DecidableEq X] (K : L → I → X → ℝ)
    (hK : ∀ l i, ∑ x, K l i x = 1) (β : L → I) (g : (L → X) → ℝ) :
    ∑ T : L → I → X, (∏ l, ∏ i, K l i (T l i)) * g (fun l => T l (β l))
      = ∑ t : L → X, (∏ l, K l (β l) (t l)) * g t := by
  have one : ∀ l (x : X), ∑ u : I → X, (∏ i, K l i (u i)) * (if u (β l) = x then 1 else 0) = K l (β l) x := by
    intro l x
    have e : ∀ u : I → X, (∏ i, K l i (u i)) * (if u (β l) = x then (1:ℝ) else 0)
        = ∏ i, (K l i (u i) * (if i = β l then (if u i = x then 1 else 0) else 1)) := by
      intro u; rw [Finset.prod_mul_distrib, Finset.prod_ite_eq' Finset.univ (β l)]; simp
    simp_rw [e]
    rw [← Fintype.prod_sum (fun i y => K l i y * (if i = β l then (if y = x then (1:ℝ) else 0) else 1))]
    rw [Finset.prod_eq_single (β l)]
    · simp
    · intro i _ hi; simp [hi, hK]
    · simp
  have dl : ∀ y : L → X, g y = ∑ t : L → X, g t * ∏ l, (if y l = t l then (1:ℝ) else 0) := by
    intro y
    rw [Finset.sum_eq_single y]
    · simp
    · intro t _ ht
      obtain ⟨l, hl⟩ := Function.ne_iff.1 ht
      rw [Finset.prod_eq_zero (Finset.mem_univ l) (by simp [Ne.symm hl]), mul_zero]
    · simp
  have ex : ∀ T : L → I → X, (∏ l, ∏ i, K l i (T l i)) * g (fun l => T l (β l))
      = ∑ t : L → X, (∏ l, ∏ i, K l i (T l i)) * (g t * ∏ l, (if T l (β l) = t l then (1:ℝ) else 0)) := by
    intro T; rw [dl (fun l => T l (β l)), Finset.mul_sum]
  rw [Finset.sum_congr rfl fun T _ => ex T, Finset.sum_comm]
  refine Finset.sum_congr rfl fun t _ => ?_
  have e : ∀ T : L → I → X, (∏ l, ∏ i, K l i (T l i)) * (g t * ∏ l, (if T l (β l) = t l then (1:ℝ) else 0))
      = g t * ∏ l, ((∏ i, K l i (T l i)) * (if T l (β l) = t l then 1 else 0)) := by
    intro T; rw [Finset.prod_mul_distrib]; ring
  simp_rw [e]
  rw [← Finset.mul_sum, ← Fintype.prod_sum (fun l (u : I → X) => (∏ i, K l i (u i)) * (if u (β l) = t l then (1:ℝ) else 0))]
  simp_rw [one]; ring

variable {V Q L I : Type*} [Fintype V] [Fintype Q] [Fintype L] [Fintype I] [DecidableEq V] [DecidableEq Q] [DecidableEq L] [DecidableEq I]
/-- chance of a start with independent cells -/
def P (p : V → Q → ℝ) (s : V → Q) : ℝ := ∏ v, p v (s v)
/-- cells of the source of laboratory `l` from `t l`, all other cells from `s`. `o v = some l`: cell `v` belongs to the source of `l` -/
def glue (o : V → Option L) (s : V → Q) (t : L → V → Q) (v : V) : Q := (o v).elim (s v) (fun l => t l v)
/-- as `glue`, for one laboratory only -/
def put (o : V → Option L) (l : L) (t s : V → Q) (v : V) : Q := if o v = some l then t v else s v
open Classical in
def ind (q : Prop) : ℝ := if q then 1 else 0

theorem P_sum (p : V → Q → ℝ) (p1 : ∀ v, ∑ q, p v q = 1) : ∑ s, P p s = 1 := by
  unfold P; rw [← Fintype.prod_sum (fun v q => p v q)]; simp [p1]

/-- drawing the sources again changes nothing for an independent start -/
theorem resample (p : V → Q → ℝ) (p1 : ∀ v, ∑ q, p v q = 1) (o : V → Option L) (H : (V → Q) → ℝ) :
    ∑ s, ∑ t : L → V → Q, P p s * (∏ l, P p (t l)) * H (glue o s t) = ∑ s, P p s * H s := by
  have h : ∑ T : V → Option L → Q, (∏ v, ∏ i, p v (T v i)) * H (fun v => T v (o v)) = ∑ s, P p s * H s :=
    pick (L := V) (I := Option L) (X := Q) (fun v _ q => p v q) (fun v _ => p1 v) o H
  rw [← h]
  rw [← Fintype.sum_prod_type' (fun s (t : L → V → Q) => P p s * (∏ l, P p (t l)) * H (glue o s t))]
  let e : ((V → Q) × (L → V → Q)) ≃ (V → Option L → Q) :=
    { toFun := fun x v κ => κ.elim (x.1 v) (fun l => x.2 l v)
      invFun := fun T => (fun v => T v none, fun l v => T v (some l))
      left_inv := fun x => rfl
      right_inv := fun T => by funext v κ; cases κ <;> rfl }
  refine Fintype.sum_equiv e _ _ fun x => ?_
  have h1 : (∏ v, ∏ i, p v (e x v i)) = P p x.1 * ∏ l, P p (x.2 l) := by
    have a : ∀ v, ∏ i, p v (e x v i) = p v (x.1 v) * ∏ l, p v (x.2 l v) := fun v => Fintype.prod_option _
    rw [Finset.prod_congr rfl fun v _ => a v, Finset.prod_mul_distrib, Finset.prod_comm]; rfl
  have h2 : H (fun v => e x v (o v)) = H (glue o x.1 x.2) := rfl
  rw [← h2, ← h1]

/-- a closed world: start with independent cells, instructions `σ l` made inside from `l`'s own source and from cells in no source;
given all cells outside its source, each instruction value `i` has a fixed chance `c l i` -/
structure Closed (p : V → Q → ℝ) (o : V → Option L) (σ : L → (V → Q) → I) (c : L → I → ℝ) : Prop where
  p0 : ∀ v q, 0 ≤ p v q
  p1 : ∀ v, ∑ q, p v q = 1
  reads : ∀ l s s', (∀ v, o v = none ∨ o v = some l → s v = s' v) → σ l s = σ l s'
  fixed : ∀ l i s, P p s ≠ 0 → ∑ t, P p t * ind (σ l (put o l t s) = i) = c l i

/-- the runs in which the instructions are `β` -/
def ev (σ : L → (V → Q) → I) (β : L → I) (s : V → Q) : ℝ := ∏ l, ind (σ l s = β l)
/-- average of `f` over the runs in which the instructions come out as `β` -/
def condE (p : V → Q → ℝ) (σ : L → (V → Q) → I) (β : L → I) (f : (V → Q) → ℝ) : ℝ :=
  (∑ s, P p s * (ev σ β s * f s)) / ∑ s, P p s * ev σ β s

/-- weight of a common start: rest `s`, and one copy of every source for every instruction value -/
def Kw (p : V → Q → ℝ) (o : V → Option L) (σ : L → (V → Q) → I) (c : L → I → ℝ) (s : V → Q) (l : L) (i : I) (t : V → Q) : ℝ :=
  if c l i = 0 ∨ P p s = 0 then P p t else P p t * ind (σ l (put o l t s) = i) / c l i
def Wt (p : V → Q → ℝ) (o : V → Option L) (σ : L → (V → Q) → I) (c : L → I → ℝ) (x : (V → Q) × (L → I → V → Q)) : ℝ :=
  P p x.1 * ∏ l, ∏ i, Kw p o σ c x.1 l i (x.2 l i)
/-- the start that is met when the instructions are `β` -/
def meet (o : V → Option L) (β : L → I) (x : (V → Q) × (L → I → V → Q)) : V → Q := glue o x.1 (fun l => x.2 l (β l))

variable {p : V → Q → ℝ} {o : V → Option L} {σ : L → (V → Q) → I} {c : L → I → ℝ}
theorem ind0 (q : Prop) : 0 ≤ ind q := by unfold ind; split_ifs <;> norm_num
theorem P0 (h : ∀ v q, 0 ≤ p v q) (s : V → Q) : 0 ≤ P p s := Finset.prod_nonneg fun v _ => h v _
theorem Kw_sum (h : Closed p o σ c) (s : V → Q) (l : L) (i : I) : ∑ t, Kw p o σ c s l i t = 1 := by
  unfold Kw
  by_cases hc : c l i = 0 ∨ P p s = 0
  · simp only [hc, if_true]; exact P_sum p h.p1
  · simp only [hc, if_false]
    push Not at hc
    rw [← Finset.sum_div, h.fixed l i s hc.2, div_self hc.1]
theorem c0 (h : Closed p o σ c) (l : L) (i : I) : 0 ≤ c l i := by
  have : ∃ s, P p s ≠ 0 := by
    by_contra hh; push Not at hh
    have := P_sum p h.p1; simp [hh] at this
  obtain ⟨s, hs⟩ := this
  rw [← h.fixed l i s hs]
  exact Finset.sum_nonneg fun t _ => mul_nonneg (P0 h.p0 t) (ind0 _)
theorem Wt0 (h : Closed p o σ c) (x) : 0 ≤ Wt p o σ c x := by
  refine mul_nonneg (P0 h.p0 _) (Finset.prod_nonneg fun l _ => Finset.prod_nonneg fun i _ => ?_)
  unfold Kw; split_ifs
  · exact P0 h.p0 _
  · exact div_nonneg (mul_nonneg (P0 h.p0 _) (ind0 _)) (c0 h l i)

theorem Wt_avg (h : Closed p o σ c) (β : L → I) (hβ : ∀ l, c l (β l) ≠ 0) (F : (V → Q) → ℝ) :
    ∑ x, Wt p o σ c x * F (meet o β x) = (∑ s, P p s * (ev σ β s * F s)) / ∏ l, c l (β l) := by
  rw [Fintype.sum_prod_type]
  rw [← resample p h.p1 o (fun s => ev σ β s * F s), Finset.sum_div]
  refine Finset.sum_congr rfl fun s _ => ?_
  have k := pick (Kw p o σ c s) (Kw_sum h s) β (fun t => F (glue o s t))
  have e1 : ∀ T : L → I → V → Q, Wt p o σ c (s, T) * F (meet o β (s, T))
      = P p s * ((∏ l, ∏ i, Kw p o σ c s l i (T l i)) * F (glue o s fun l => T l (β l))) := by
    intro T; simp only [Wt, meet]; ring
  simp_rw [e1]
  rw [← Finset.mul_sum, k]
  by_cases hs : P p s = 0
  · simp [hs]
  rw [Finset.mul_sum, Finset.sum_div]
  refine Finset.sum_congr rfl fun t _ => ?_
  have e2 : ∀ l, Kw p o σ c s l (β l) (t l) = P p (t l) * ind (σ l (glue o s t) = β l) / c l (β l) := by
    intro l
    have : σ l (put o l (t l) s) = σ l (glue o s t) := h.reads l _ _ (by
      intro v hv; rcases hv with hv | hv <;> simp [put, glue, hv])
    simp [Kw, hβ l, hs, this]
  simp_rw [e2]
  rw [Finset.prod_div_distrib, Finset.prod_mul_distrib]
  unfold ev; ring

/-- **Choices made inside = choices made from outside on one common start.** -/
theorem inside_is_outside (h : Closed p o σ c) :
    (∀ x, 0 ≤ Wt p o σ c x) ∧ ∑ x, Wt p o σ c x = 1 ∧
    ∀ β : L → I, (∀ l, c l (β l) ≠ 0) → ∀ F, condE p σ β F = av (Wt p o σ c) (fun x => F (meet o β x)) := by
  refine ⟨Wt0 h, ?_, ?_⟩
  · rw [Fintype.sum_prod_type]
    simp only [Wt, ← Finset.mul_sum]
    have : ∀ s : V → Q, ∑ T : L → I → V → Q, ∏ l, ∏ i, Kw p o σ c s l i (T l i) = 1 := by
      intro s
      rw [← Fintype.prod_sum (fun l (u : I → V → Q) => ∏ i, Kw p o σ c s l i (u i))]
      refine Finset.prod_eq_one fun l _ => ?_
      rw [← Fintype.prod_sum (fun i t => Kw p o σ c s l i t)]
      exact Finset.prod_eq_one fun i _ => Kw_sum h s l i
    simp [this, P_sum p h.p1]
  · intro β hβ F
    have hn : ∏ l, c l (β l) ≠ 0 := Finset.prod_ne_zero_iff.2 fun l _ => hβ l
    have n : ∑ s, P p s * ev σ β s = ∏ l, c l (β l) := by
      have a := Wt_avg h β hβ (fun _ => 1)
      have w1 : ∑ x, Wt p o σ c x = 1 := by
        rw [Fintype.sum_prod_type]
        simp only [Wt, ← Finset.mul_sum]
        have : ∀ s : V → Q, ∑ T : L → I → V → Q, ∏ l, ∏ i, Kw p o σ c s l i (T l i) = 1 := by
          intro s
          rw [← Fintype.prod_sum (fun l (u : I → V → Q) => ∏ i, Kw p o σ c s l i (u i))]
          refine Finset.prod_eq_one fun l _ => ?_
          rw [← Fintype.prod_sum (fun i t => Kw p o σ c s l i t)]
          exact Finset.prod_eq_one fun i _ => Kw_sum h s l i
        simp [this, P_sum p h.p1]
      simp only [mul_one] at a
      rw [w1, eq_div_iff hn] at a; linarith
    unfold condE av
    rw [n, Wt_avg h β hβ F]
end Inside

/-! ## The joined theorem -/
section Joined
inductive Lb | A | D | B | C
deriving DecidableEq
instance : Fintype Lb := ⟨{.A, .D, .B, .C}, by intro x; cases x <;> simp⟩
/-- instructions: `some q` = ask question `q` early, `none` = anything else, for instance wait -/
def instr (x w : Option Bool) (y z : Option Bool) : Lb → Option Bool
  | .A => x | .D => w | .B => y | .C => z
variable {V Q : Type*} [Fintype V] [Fintype Q] [DecidableEq V] [DecidableEq Q]
/-- `f` reads no cell of the source of laboratory `l` -/
def Blind {β : Type*} (o : V → Option Lb) (l : Lb) (f : (V → Q) → β) : Prop :=
  ∀ s s', (∀ v, o v ≠ some l → s v = s' v) → f s = f s'
theorem blind_meet {β : Type*} {o : V → Option Lb} {l : Lb} {f : (V → Q) → β} (h : Blind o l f) (u u' : Lb → Option Bool)
    (hu : ∀ m, m ≠ l → u m = u' m) (x : (V → Q) × (Lb → Option Bool → V → Q)) : f (meet o u x) = f (meet o u' x) := by
  refine h _ _ fun v hv => ?_
  unfold meet glue
  cases ho : o v with
  | none => rfl
  | some m => simp only [Option.elim]; rw [hu m (fun e => hv (by rw [ho, e]))]

/-- **The sum in a closed world**: no quantum table assumed. If the sum exceeds 7 when B or C waits, some question is visible by (sum - 7)/16. -/
theorem closed_sum {p : V → Q → ℝ} {o : V → Option Lb} {σ : Lb → (V → Q) → Option Bool} {c : Lb → Option Bool → ℝ}
    (h : Closed p o σ c) (a d b r : (V → Q) → Bool)
    (aB : Blind o .B a) (aC : Blind o .C a) (dB : Blind o .B d) (dC : Blind o .C d) (bC : Blind o .C b) (rB : Blind o .B r)
    (hc : ∀ l i, c l (some i) ≠ 0) (hcB : c .B none ≠ 0) (hcC : c .C none ≠ 0) (η : ℝ)
    (silA : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |condE p σ (instr (some true) (some false) (some y) (some z)) (fun s => f (d s, b s, r s))
        - condE p σ (instr (some false) (some false) (some y) (some z)) (fun s => f (d s, b s, r s))| ≤ η)
    (silD : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |condE p σ (instr (some false) (some true) (some y) (some z)) (fun s => f (a s, b s, r s))
        - condE p σ (instr (some false) (some false) (some y) (some z)) (fun s => f (a s, b s, r s))| ≤ η) :
    Sval (fun x w y f => condE p σ (instr (some x) (some w) (some y) none) (fun s => f (a s) (d s) (b s)))
         (fun x w z f => condE p σ (instr (some x) (some w) none (some z)) (fun s => f (a s) (d s) (r s))) ≤ 7 + 16 * η := by
  obtain ⟨w0, w1, w2⟩ := inside_is_outside h
  have nz : ∀ x w y z l, c l (instr (some x) (some w) y z l) ≠ 0 := by
    intro x w y z l
    cases l
    · exact hc _ _
    · exact hc _ _
    · cases y; exacts [hcB, hc _ _]
    · cases z; exacts [hcC, hc _ _]
  have ea : ∀ x w y z l, a (meet o (instr (some x) (some w) y z) l) = a (meet o (instr (some x) (some w) none none) l) := by
    intro x w y z l
    rw [blind_meet aB _ (instr (some x) (some w) none z) (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm),
      blind_meet aC _ (instr (some x) (some w) none none) (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm)]
  have ed : ∀ x w y z l, d (meet o (instr (some x) (some w) y z) l) = d (meet o (instr (some x) (some w) none none) l) := by
    intro x w y z l
    rw [blind_meet dB _ (instr (some x) (some w) none z) (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm),
      blind_meet dC _ (instr (some x) (some w) none none) (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm)]
  have eb : ∀ x w y z l, b (meet o (instr (some x) (some w) y z) l) = b (meet o (instr (some x) (some w) y none) l) := by
    intro x w y z l
    exact blind_meet bC _ _ (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm) l
  have er : ∀ x w y z l, r (meet o (instr (some x) (some w) y z) l) = r (meet o (instr (some x) (some w) none z) l) := by
    intro x w y z l
    exact blind_meet rB _ _ (by intro m hm; cases m <;> first | rfl | exact absurd rfl hm) l
  have cv := fun x w y z F => w2 (instr (some x) (some w) y z) (nz x w y z) F
  have key := bound (Wt p o σ c) w0 w1 η
    (fun x w l => a (meet o (instr (some x) (some w) none none) l)) (fun x w l => d (meet o (instr (some x) (some w) none none) l))
    (fun x w y l => b (meet o (instr (some x) (some w) (some y) none) l)) (fun x w z l => r (meet o (instr (some x) (some w) none (some z)) l))
    (fun y z f hf => by
      have t := silA y z f hf
      rw [cv, cv] at t
      simpa only [ed _ _ (some y) (some z), eb _ _ _ (some z), er _ _ (some y) _] using t)
    (fun y z f hf => by
      have t := silD y z f hf
      rw [cv, cv] at t
      simpa only [ea _ _ (some y) (some z), eb _ _ _ (some z), er _ _ (some y) _] using t)
  have e1 : ∀ x w y (f : Bool → Bool → Bool → ℝ), av (Wt p o σ c) (fun l => f (a (meet o (instr (some x) (some w) none none) l))
      (d (meet o (instr (some x) (some w) none none) l)) (b (meet o (instr (some x) (some w) (some y) none) l))) = condE p σ (instr (some x) (some w) (some y) none) (fun s => f (a s) (d s) (b s)) := by
    intro x w y f
    rw [cv]
    simp only [ea _ _ (some y) none, ed _ _ (some y) none]
  have e2 : ∀ x w z (f : Bool → Bool → Bool → ℝ), av (Wt p o σ c) (fun l => f (a (meet o (instr (some x) (some w) none none) l))
      (d (meet o (instr (some x) (some w) none none) l)) (r (meet o (instr (some x) (some w) none (some z)) l))) = condE p σ (instr (some x) (some w) none (some z)) (fun s => f (a s) (d s) (r s)) := by
    intro x w z f
    rw [cv]
    simp only [ea _ _ none (some z), ed _ _ none (some z)]
  simp only [e1, e2] at key
  exact key

/-- **Closed world, choices made inside, limited reach, quantum when connected ⇒ visible signal.** -/
theorem closed_must_signal {p : V → Q → ℝ} {o : V → Option Lb} {σ : Lb → (V → Q) → Option Bool} {c : Lb → Option Bool → ℝ}
    (h : Closed p o σ c) (a d b r : (V → Q) → Bool)
    (aB : Blind o .B a) (aC : Blind o .C a) (dB : Blind o .B d) (dC : Blind o .C d) (bC : Blind o .C b) (rB : Blind o .B r)
    (hc : ∀ l i, c l (some i) ≠ 0) (hcB : c .B none ≠ 0) (hcC : c .C none ≠ 0) (η : ℝ)
    (hqB : ∀ x w y f, condE p σ (instr (some x) (some w) (some y) none) (fun s => f (a s) (d s) (b s)) = qB x w y f)
    (hqC : ∀ x w z f, condE p σ (instr (some x) (some w) none (some z)) (fun s => f (a s) (d s) (r s)) = qC x w z f)
    (silA : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |condE p σ (instr (some true) (some false) (some y) (some z)) (fun s => f (d s, b s, r s))
        - condE p σ (instr (some false) (some false) (some y) (some z)) (fun s => f (d s, b s, r s))| ≤ η)
    (silD : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |condE p σ (instr (some false) (some true) (some y) (some z)) (fun s => f (a s, b s, r s))
        - condE p σ (instr (some false) (some false) (some y) (some z)) (fun s => f (a s, b s, r s))| ≤ η) :
    1/40 < η := by
  have key := closed_sum h a d b r aB aC dB dC bC rB hc hcB hcC η silA silD
  simp only [hqB, hqC] at key
  have := quantum_large
  linarith

/-- the past of a record: which start cells can matter for the cells `O` after `k` ticks -/
theorem past_spec {N : V → Set V} {F : (V → Q) → V → Q} (hF : IsLocal N F) (O : Set V) (k : ℕ) (s s' : V → Q)
    (h : ∀ v ∈ reach N O k, s v = s' v) : ∀ v ∈ O, F^[k] s v = F^[k] s' v := by
  have : ∀ t ≤ k, ∀ v ∈ reach N O (k - t), F^[t] s v = F^[t] s' v := by
    intro t
    induction t with
    | zero => intro _ v hv; exact h v hv
    | succ t ih =>
      intro ht v hv
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      refine hF v _ _ fun u hu => ih (by omega) u ?_
      have : k - t = (k - (t+1)) + 1 := by omega
      rw [this]; exact ⟨v, hv, hu⟩
  intro v hv; exact this k le_rfl v (by simpa [reach] using hv)
/-- A record read in the cells `O` at tick `k` is blind to a source that its past does not meet. -/
theorem blind_of_past {N : V → Set V} {F : (V → Q) → V → Q} (hF : IsLocal N F) (O : Set V) (k : ℕ) (rd : (V → Q) → Bool)
    (hr : ReadsOnly O rd) (o : V → Option Lb) (l : Lb) (hp : ∀ v ∈ reach N O k, o v ≠ some l) :
    Blind o l (fun s => rd (F^[k] s)) :=
  fun s s' h => hr _ _ (past_spec hF O k s s' fun v hv => h v (hp v hv))
end Joined

/-! ## Any law at all: what a silent world with this table must contain -/
section AnyLaw
variable {Λ : Type*} [Fintype Λ]
/-- No cells, no law: `a x w β γ l` etc. are arbitrary records in the run with start `l`. If the tables are quantum whenever C or B
waits and no question is visible with advantage 1/40, then in a run of positive chance some record depends on an instruction of B or C
that it should not notice. -/
theorem silent_needs_influence {IB IC : Type*} (p : Λ → ℝ) (hp : ∀ l, 0 ≤ p l) (h1 : ∑ l, p l = 1)
    (a d b c : Bool → Bool → IB → IC → Λ → Bool) (eB : Bool → IB) (eC : Bool → IC) (lB : IB) (lC : IC)
    (hqB : ∀ x w y f, av p (fun l => f (a x w (eB y) lC l) (d x w (eB y) lC l) (b x w (eB y) lC l)) = qB x w y f)
    (hqC : ∀ x w z f, av p (fun l => f (a x w lB (eC z) l) (d x w lB (eC z) l) (c x w lB (eC z) l)) = qC x w z f)
    (hsA : ∀ y z, Near p (1/40)
      (fun l => (d true false (eB y) (eC z) l, b true false (eB y) (eC z) l, c true false (eB y) (eC z) l))
      (fun l => (d false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l)))
    (hsD : ∀ y z, Near p (1/40)
      (fun l => (a false true (eB y) (eC z) l, b false true (eB y) (eC z) l, c false true (eB y) (eC z) l))
      (fun l => (a false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l))) :
    ∃ l, 0 < p l ∧ ∃ x w β β' γ γ', a x w β γ l ≠ a x w β' γ' l ∨ d x w β γ l ≠ d x w β' γ' l ∨
      b x w β γ l ≠ b x w β γ' l ∨ c x w β γ l ≠ c x w β' γ l := by
  by_contra hno
  push Not at hno
  have av' : ∀ f g : Λ → ℝ, (∀ l, 0 < p l → f l = g l) → av p f = av p g := fun f g h =>
    Finset.sum_congr rfl fun l _ => by
      rcases (hp l).lt_or_eq with h0 | h0
      · rw [h l h0]
      · simp [← h0]
  have ha := fun x w β γ l h0 => (hno l h0 x w β lB γ lC).1
  have hd := fun x w β γ l h0 => (hno l h0 x w β lB γ lC).2.1
  have hb := fun x w β γ l h0 => (hno l h0 x w β β γ lC).2.2.1
  have hc := fun x w β γ l h0 => (hno l h0 x w β lB γ γ).2.2.2
  have key := bound p hp h1 (1/40) (fun x w l => a x w lB lC l) (fun x w l => d x w lB lC l)
    (fun x w y l => b x w (eB y) lC l) (fun x w z l => c x w lB (eC z) l)
    (fun y z f hf => by
      have t1 : av p (fun l => f (d true false (eB y) (eC z) l, b true false (eB y) (eC z) l, c true false (eB y) (eC z) l))
          = av p (fun l => f (d true false lB lC l, b true false (eB y) lC l, c true false lB (eC z) l)) :=
        av' _ _ fun l h0 => by simp only [hd true false (eB y) (eC z) l h0, hb true false (eB y) (eC z) l h0, hc true false (eB y) (eC z) l h0]
      have t2 : av p (fun l => f (d false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l))
          = av p (fun l => f (d false false lB lC l, b false false (eB y) lC l, c false false lB (eC z) l)) :=
        av' _ _ fun l h0 => by simp only [hd false false (eB y) (eC z) l h0, hb false false (eB y) (eC z) l h0, hc false false (eB y) (eC z) l h0]
      have t := hsA y z f hf
      beta_reduce at t ⊢
      rw [← t1, ← t2]; exact t)
    (fun y z f hf => by
      have t1 : av p (fun l => f (a false true (eB y) (eC z) l, b false true (eB y) (eC z) l, c false true (eB y) (eC z) l))
          = av p (fun l => f (a false true lB lC l, b false true (eB y) lC l, c false true lB (eC z) l)) :=
        av' _ _ fun l h0 => by simp only [ha false true (eB y) (eC z) l h0, hb false true (eB y) (eC z) l h0, hc false true (eB y) (eC z) l h0]
      have t2 : av p (fun l => f (a false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l))
          = av p (fun l => f (a false false lB lC l, b false false (eB y) lC l, c false false lB (eC z) l)) :=
        av' _ _ fun l h0 => by simp only [ha false false (eB y) (eC z) l h0, hb false false (eB y) (eC z) l h0, hc false false (eB y) (eC z) l h0]
      have t := hsD y z f hf
      beta_reduce at t ⊢
      rw [← t1, ← t2]; exact t)
  have e1 : ∀ x w y (f : Bool → Bool → Bool → ℝ), av p (fun l => f (a x w lB lC l) (d x w lB lC l) (b x w (eB y) lC l)) = qB x w y f := by
    intro x w y f; rw [← hqB]; exact av' _ _ fun l h0 => by simp only [ha x w (eB y) lC l h0, hd x w (eB y) lC l h0]
  have e2 : ∀ x w z (f : Bool → Bool → Bool → ℝ), av p (fun l => f (a x w lB lC l) (d x w lB lC l) (c x w lB (eC z) l)) = qC x w z f := by
    intro x w z f; rw [← hqC]; exact av' _ _ fun l h0 => by simp only [ha x w lB (eC z) l h0, hd x w lB (eC z) l h0]
  simp only [e1, e2] at key
  have := quantum_large
  linarith
end AnyLaw

/-! ## Starts with any probability law, for example infinitely many cells -/
section Meas
open MeasureTheory
/-- **Bound for any probability space of starts.** -/
theorem bound_measure {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (η : ℝ)
    (a d : Bool → Bool → Ω → Bool) (b c : Bool → Bool → Bool → Ω → Bool)
    (ma : ∀ x w, Measurable (a x w)) (md : ∀ x w, Measurable (d x w)) (mb : ∀ x w y, Measurable (b x w y)) (mc : ∀ x w z, Measurable (c x w z))
    (silA : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |(∫ l, f (d true false l, b true false y l, c true false z l) ∂μ) - ∫ l, f (d false false l, b false false y l, c false false z l) ∂μ| ≤ η)
    (silD : ∀ y z (f : Bool × Bool × Bool → ℝ), (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
      |(∫ l, f (a false true l, b false true y l, c false true z l) ∂μ) - ∫ l, f (a false false l, b false false y l, c false false z l) ∂μ| ≤ η) :
    Sval (fun x w y f => ∫ l, f (a x w l) (d x w l) (b x w y l) ∂μ)
         (fun x w z f => ∫ l, f (a x w l) (d x w l) (c x w z l) ∂μ) ≤ 7 + 16 * η := by
  let Tb := (Bool × Bool → Bool) × (Bool × Bool → Bool) × (Bool × Bool × Bool → Bool) × (Bool × Bool × Bool → Bool)
  let T : Ω → Tb := fun l => (fun i => a i.1 i.2 l, fun i => d i.1 i.2 l, fun i => b i.1 i.2.1 i.2.2 l, fun i => c i.1 i.2.1 i.2.2 l)
  have mT : Measurable T := by
    refine Measurable.prodMk (measurable_pi_iff.2 fun i => ma _ _) (Measurable.prodMk (measurable_pi_iff.2 fun i => md _ _)
      (Measurable.prodMk (measurable_pi_iff.2 fun i => mb _ _ _) (measurable_pi_iff.2 fun i => mc _ _ _)))
  have : IsProbabilityMeasure (μ.map T) := Measure.isProbabilityMeasure_map mT.aemeasurable
  let q : Tb → ℝ := fun t => (μ.map T).real {t}
  have e : ∀ g : Tb → ℝ, ∫ l, g (T l) ∂μ = av q g := by
    intro g
    rw [← integral_map (φ := T) mT.aemeasurable (measurable_of_finite g).aestronglyMeasurable, integral_fintype Integrable.of_finite]
    rfl
  have q1 : ∑ t, q t = 1 := by have := e (fun _ => 1); simpa [av] using this.symm
  have key := bound q (fun t => measureReal_nonneg) q1 η (fun x w t => t.1 (x, w)) (fun x w t => t.2.1 (x, w))
    (fun x w y t => t.2.2.1 (x, w, y)) (fun x w z t => t.2.2.2 (x, w, z))
    (fun y z f hf => by have := silA y z f hf; rwa [e (fun t => f (t.2.1 (true, false), t.2.2.1 (true, false, y), t.2.2.2 (true, false, z))),
      e (fun t => f (t.2.1 (false, false), t.2.2.1 (false, false, y), t.2.2.2 (false, false, z)))] at this)
    (fun y z f hf => by have := silD y z f hf; rwa [e (fun t => f (t.1 (false, true), t.2.2.1 (false, true, y), t.2.2.2 (false, true, z))),
      e (fun t => f (t.1 (false, false), t.2.2.1 (false, false, y), t.2.2.2 (false, false, z)))] at this)
  have eB : ∀ x w y (f : Bool → Bool → Bool → ℝ), ∫ l, f (a x w l) (d x w l) (b x w y l) ∂μ = av q (fun t => f (t.1 (x, w)) (t.2.1 (x, w)) (t.2.2.1 (x, w, y))) :=
    fun x w y f => e (fun t => f (t.1 (x, w)) (t.2.1 (x, w)) (t.2.2.1 (x, w, y)))
  have eC : ∀ x w z (f : Bool → Bool → Bool → ℝ), ∫ l, f (a x w l) (d x w l) (c x w z l) ∂μ = av q (fun t => f (t.1 (x, w)) (t.2.1 (x, w)) (t.2.2.2 (x, w, z))) :=
    fun x w z f => e (fun t => f (t.1 (x, w)) (t.2.1 (x, w)) (t.2.2.2 (x, w, z)))
  simp only [eB, eC]
  exact key
end Meas
end
end FiniteReach
#print axioms FiniteReach.inside_is_outside
#print axioms FiniteReach.closed_sum
#print axioms FiniteReach.closed_must_signal
#print axioms FiniteReach.blind_of_past
#print axioms FiniteReach.silent_needs_influence
#print axioms FiniteReach.bound_measure
