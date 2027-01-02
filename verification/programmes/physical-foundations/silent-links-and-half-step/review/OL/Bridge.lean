import Mathlib
import Depth
import Links
/-! OL: the bridge that DA2 left to prose. Exact law with fine digits, one plan for the WHOLE world
(who meets next may depend on all earlier results, carriers may change hands, any number of parties).
`Drop S t t'`: `t'` is `t` without some contacts; a carrier touched by a dropped contact is never used
again by a kept one, and kept decisions don't use dropped results. -/
open MeasureTheory Finset
open scoped ENNReal
namespace OL
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [DecidableEq I]

abbrev Pr (I : Type*) := {e : I × I // e.1 ≠ e.2}
/-- plan of the whole world; `out x`: the notes of the reader we ask about -/
inductive Tree (I X : Type*) | out (x : X) | meet (e : Pr I) (k : Fin 4 → Tree I X)

section Exact
variable {S X : Type*} (res : S → Pr I → ZMod 4 → Fin 4) (nxt : S → Pr I → Fin 4 → S)

/-- deterministic run: the result is read from the coarse state and the SUM of two upper digits;
both strings move up -/
def run : Tree I X → S → DA2.Fine I → X
  | .out x, _, _ => x
  | .meet e k, s, u =>
    let v := res s e (u e.1.1 0 + u e.1.2 0)
    run (k v) (nxt s e v) (DA2.meet e.1 u).2

/-- chance of result `v`: number of digits that give it, over 4 -/
noncomputable def w (s : S) (e : Pr I) (v : Fin 4) : ℝ≥0∞ := ((univ.filter fun d => res s e d = v).card : ℝ≥0∞) / 4

noncomputable def val (f : X → ℝ≥0∞) : Tree I X → S → ℝ≥0∞
  | .out x, _ => f x
  | .meet e k, s => ∑ v, w res s e v * val f (k v) (nxt s e v)

lemma sum_two (F : ZMod 4 → ℝ≥0∞) : ∑ d : DA2.Two, (Fintype.card DA2.Two : ℝ≥0∞)⁻¹ * F (d.1 + d.2) = ∑ d, F d / 4 := by
  rw [Fintype.sum_prod_type]
  have h : ∀ a : ZMod 4, ∑ b, (Fintype.card DA2.Two : ℝ≥0∞)⁻¹ * F (a + b) = ∑ b, (Fintype.card DA2.Two : ℝ≥0∞)⁻¹ * F b :=
    fun a => Equiv.sum_comp (Equiv.addLeft a) fun b => (Fintype.card DA2.Two : ℝ≥0∞)⁻¹ * F b
  simp only [h, sum_const, card_univ, ← mul_sum]
  have c : (Fintype.card DA2.Two : ℝ≥0∞) = 4 * 4 := by simp [ZMod.card]; norm_num
  rw [c, ENNReal.mul_inv (by simp) (by simp), nsmul_eq_mul, ZMod.card, ← mul_assoc, ← mul_assoc, Nat.cast_ofNat,
    ENNReal.mul_inv_cancel (by simp) (by simp), one_mul, mul_sum]
  exact sum_congr rfl fun d _ => by rw [ENNReal.div_eq_inv_mul]

lemma sum_w (s : S) (e : Pr I) (F : Fin 4 → ℝ≥0∞) : ∑ d, F (res s e d) / 4 = ∑ v, w res s e v * F v := by
  rw [← sum_fiberwise univ (fun d => res s e d)]
  refine sum_congr rfl fun v _ => ?_
  rw [sum_congr rfl fun d hd => by rw [(mem_filter.1 hd).2], sum_const, nsmul_eq_mul, w]
  simp only [ENNReal.div_eq_inv_mul]; ring

/-- **Exact = coarse**, for every plan of the whole world and from every coarse start. General in `S`, `res`, `nxt`:
any chance law with quarters is copied by a deterministic law plus strings read once. -/
theorem exact (f : X → ℝ≥0∞) : ∀ (t : Tree I X) (s : S),
    (Measurable fun u => f (run res nxt t s u)) ∧ ∫⁻ u, f (run res nxt t s u) ∂(DA2.mu I) = val res nxt f t s := by
  intro t
  induction t with
  | out x => intro s; simp only [run, val]; exact ⟨measurable_const, by simp⟩
  | meet e k ih =>
    intro s
    let g : DA2.Two × DA2.Fine I → ℝ≥0∞ := fun x =>
      f (run res nxt (k (res s e (x.1.1 + x.1.2))) (nxt s e (res s e (x.1.1 + x.1.2))) x.2)
    have hg : Measurable g := measurable_from_prod_countable_right fun d => (ih (res s e (d.1 + d.2)) (nxt s e (res s e (d.1 + d.2)))).1
    have h := DA2.meet_even e.1 e.2
    refine ⟨hg.comp h.measurable, ?_⟩
    have h1 : ∫⁻ u, g (DA2.meet e.1 u) ∂(DA2.mu I) = ∫⁻ x, g x ∂((DA2.even DA2.Two).prod (DA2.mu I)) :=
      h.lintegral_comp hg
    have : SFinite (DA2.even DA2.Two) := by unfold DA2.even; infer_instance
    show ∫⁻ u, g (DA2.meet e.1 u) ∂(DA2.mu I) = _
    rw [h1, lintegral_prod _ hg.aemeasurable, DA2.even, lintegral_smul_measure, lintegral_count, tsum_fintype,
      smul_eq_mul, mul_sum, val, ← sum_w]
    rw [← sum_two fun d => val res nxt f (k (res s e d)) (nxt s e (res s e d))]
    exact sum_congr rfl fun d _ => by rw [← (ih _ _).2]
end Exact

/-! ### Law L -/
open DA2L
abbrev Sta (I : Type*) := {s : St I D6 // Ok s}
/-- the digit shown as a result -/
def dig (d : ZMod 4) : Fin 4 := d
/-- result of a contact in law L -/
def resL (x : ℕ) (s : Sta I) (e : Pr I) (d : ZMod 4) : Fin 4 := if s.1.p e.1.1 = e.1.2 then tab x (s.1.g e.1.1) (dig d) else dig d
def nxtL (s : Sta I) (e : Pr I) (v : Fin 4) : Sta I := ⟨put hv e.1.1 e.1.2 v s.1, put_ok hv e.2 v s.2⟩
abbrev chL (x : ℕ) (s : Sta I) (e : Pr I) (v : Fin 4) : ℚ := ch (qx x) (1/4) hv e.1.1 e.1.2 v s.1

lemma unl (P : Prop) [Decidable P] (h : ¬P) (F : ZMod 4 → Fin 4) (v : Fin 4) :
    (univ.filter fun d => (if P then F d else dig d) = v).card = 1 := by
  have a : ∀ v : Fin 4, (univ.filter fun d => dig d = v).card = 1 := by decide
  simp only [if_neg h]; exact a v

lemma w_eq (x : Fin 5) (s : Sta I) (e : Pr I) (v : Fin 4) :
    w (resL x.val) s e v = ENNReal.ofReal ((chL x s e v : ℚ) : ℝ) := by
  have key : ((univ.filter fun d => resL x.val s e d = v).card : ℚ) / 4 = chL x s e v := by
    unfold chL ch resL
    by_cases h : s.1.p e.1.1 = e.1.2
    · simp only [h, if_true]; exact tab_right x _ v
    · rw [if_neg h]
      exact (congrArg (fun n : ℕ => (n : ℚ) / 4) (unl _ h (fun d => tab x.val (s.1.g e.1.1) (dig d)) v)).trans (by norm_num)
  rw [← key, w]; push_cast
  rw [ENNReal.ofReal_div_of_pos (by norm_num), ENNReal.ofReal_natCast]; norm_num

lemma ch_nn (x : Fin 5) (s : Sta I) (e : Pr I) (v : Fin 4) : 0 ≤ ((chL x s e v : ℚ) : ℝ) := by
  have : 0 ≤ chL x.val s e v := by
    unfold chL ch; split_ifs
    · exact (world_ok x).2.2.2.2 _
    · norm_num
  exact_mod_cast this

lemma w_sum (x : Fin 5) (s : Sta I) (e : Pr I) : ∑ v, w (resL x.val) s e v = 1 := by
  have := sum_w (resL x.val) s e fun _ => 1
  simp only [mul_one] at this
  rw [← this, sum_const, card_univ, ZMod.card, nsmul_eq_mul, Nat.cast_ofNat]
  exact ENNReal.mul_div_cancel (by simp) (by simp)

def Apart (e f : Pr I) : Prop := e.1.1 ≠ f.1.1 ∧ e.1.1 ≠ f.1.2 ∧ e.1.2 ≠ f.1.1 ∧ e.1.2 ≠ f.1.2

lemma w_comm (x : Fin 5) (s : Sta I) {e f : Pr I} (h : Apart e f) (v u : Fin 4) :
    w (resL x.val) s e v * w (resL x.val) (nxtL s e v) f u = w (resL x.val) s f u * w (resL x.val) (nxtL s f u) e v := by
  simp only [w_eq]
  rw [← ENNReal.ofReal_mul (ch_nn ..), ← ENNReal.ofReal_mul (ch_nn ..), ← Rat.cast_mul, ← Rat.cast_mul]
  have := ch_comm (qx x.val) (1/4) hv (world_ok x).1 (world_ok x).2.1 e.2 f.2 h.1 h.2.1 h.2.2.1 h.2.2.2 v u s.2
  exact congrArg _ (congrArg _ this)

lemma nxt_comm (s : Sta I) {e f : Pr I} (h : Apart e f) (v u : Fin 4) :
    nxtL (nxtL s e v) f u = nxtL (nxtL s f u) e v :=
  Subtype.ext (put_comm hv e.2 f.2 h.1 h.2.1 h.2.2.1 h.2.2.2 v u s.2)

variable {X : Type*}
/-- no contact of the plan touches a carrier in `T` -/
inductive Avoid (T : Set I) : Tree I X → Prop
  | out x : Avoid T (.out x)
  | meet e k : e.1.1 ∉ T → e.1.2 ∉ T → (∀ v, Avoid T (k v)) → Avoid T (.meet e k)

lemma Avoid.mono {T T' : Set I} (h : T' ⊆ T) {t : Tree I X} (a : Avoid T t) : Avoid T' t := by
  induction a with
  | out x => exact .out x
  | meet e k h1 h2 _ ih => exact .meet e k (fun z => h1 (h z)) (fun z => h2 (h z)) ih

/-- one contact, followed by ANY plan that doesn't use its result or its two carriers, changes nothing -/
theorem idle (x : Fin 5) (f : X → ℝ≥0∞) (e : Pr I) {t : Tree I X} (a : Avoid {e.1.1, e.1.2} t) :
    ∀ s : Sta I, ∑ v, w (resL x.val) s e v * val (resL x.val) nxtL f t (nxtL s e v) = val (resL x.val) nxtL f t s := by
  induction a with
  | out y => intro s; simp only [val, ← sum_mul, w_sum, one_mul]
  | meet g k h1 h2 _ ih =>
    intro s
    have ap : Apart e g := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at h1 h2
      exact ⟨Ne.symm h1.1, Ne.symm h2.1, Ne.symm h1.2, Ne.symm h2.2⟩
    simp only [val, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun u _ => ?_
    rw [← ih u (nxtL s g u), mul_sum]
    refine sum_congr rfl fun v _ => ?_
    rw [← mul_assoc, ← mul_assoc, w_comm x s ap, nxt_comm s ap]

/-- `T` = carriers touched by contacts dropped so far -/
inductive Drop : Set I → Tree I X → Tree I X → Prop
  | out T x : Drop T (.out x) (.out x)
  | keep T e k k' : e.1.1 ∉ T → e.1.2 ∉ T → (∀ v, Drop T (k v) (k' v)) → Drop T (.meet e k) (.meet e k')
  | drop T e k t' : (∀ v, Drop (T ∪ {e.1.1, e.1.2}) (k v) t') → Drop T (.meet e k) t'

lemma Drop.avoid {T : Set I} {t t' : Tree I X} (h : Drop T t t') : Avoid T t' := by
  induction h with
  | out T x => exact .out x
  | keep T e k k' h1 h2 _ ih => exact .meet e k' h1 h2 ih
  | drop T e k t' _ ih => exact (ih 0).mono Set.subset_union_left

theorem drop_val (x : Fin 5) (f : X → ℝ≥0∞) {T : Set I} {t t' : Tree I X} (h : Drop T t t') :
    ∀ s : Sta I, val (resL x.val) nxtL f t s = val (resL x.val) nxtL f t' s := by
  induction h with
  | out T y => intro s; rfl
  | keep T e k k' _ _ _ ih => intro s; simp only [val, ih]
  | drop T e k t' h ih =>
    intro s
    simp only [val, ih]
    exact idle x f e ((h 0).avoid.mono Set.subset_union_right) s

/-- **Silence of the exact deterministic law, whole-world plans.** -/
theorem silent_exact (x : Fin 5) (f : X → ℝ≥0∞) {t t' : Tree I X} (h : Drop ∅ t t') (s : Sta I) :
    ∫⁻ u, f (run (resL x.val) nxtL t s u) ∂(DA2.mu I) = ∫⁻ u, f (run (resL x.val) nxtL t' s u) ∂(DA2.mu I) := by
  rw [(exact _ _ f t s).2, (exact _ _ f t' s).2, drop_val x f h s]

/-! ### Two sides with plans of their own, any order (`true` = A's turn): B's notes -/
inductive Own (A : Set I) | stop | ask (e : Pr I) (h1 : e.1.1 ∈ A) (h2 : e.1.2 ∈ A) (k : Fin 4 → Own A)

def both (A B : Set I) : List Bool → Own A → Own B → List (Fin 4) → Tree I (List (Fin 4))
  | [], _, _, n => .out n
  | true :: l, .stop, q, n => both A B l .stop q n
  | true :: l, .ask e _ _ k, q, n => .meet e fun v => both A B l (k v) q n
  | false :: l, p, .stop, n => both A B l p .stop n
  | false :: l, p, .ask e _ _ k, n => .meet e fun v => both A B l p (k v) (v :: n)

lemma both_drop {A B : Set I} (hAB : Disjoint A B) : ∀ (l : List Bool) (p : Own A) (q : Own B) (n) (T : Set I), T ⊆ A →
    Drop T (both A B l p q n) (both A B l .stop q n) := by
  intro l
  induction l with
  | nil => intro p q n T _; exact .out _ _
  | cons b l ih =>
    intro p q n T hT
    cases b with
    | true =>
      cases p with
      | stop => exact ih _ q n T hT
      | ask e h1 h2 k =>
        refine .drop T e _ _ fun v => ih (k v) q n _ ?_
        rintro a (h | rfl | rfl)
        exacts [hT h, h1, h2]
    | false =>
      cases q with
      | stop => exact ih p _ n T hT
      | ask e h1 h2 k =>
        have ne : ∀ a, a ∈ B → a ∉ T := fun a hb ha => Set.disjoint_left.1 hAB (hT ha) hb
        exact .keep T e _ _ (ne _ h1) (ne _ h2) fun v => ih p (k v) (v :: n) T hT

/-- **Law L, fine digits counted: no message.** Same order `l`, any two plans of A: B's notes have the same law. -/
theorem no_message_exact (x : Fin 5) {A B : Set I} (hAB : Disjoint A B) (l : List Bool) (p p' : Own A) (q : Own B)
    (N : List (Fin 4) → ℝ≥0∞) (s : Sta I) :
    ∫⁻ u, N (run (resL x.val) nxtL (both A B l p q []) s u) ∂(DA2.mu I) =
      ∫⁻ u, N (run (resL x.val) nxtL (both A B l p' q []) s u) ∂(DA2.mu I) := by
  rw [silent_exact x N (both_drop hAB l p q [] ∅ (Set.empty_subset _)) s,
    silent_exact x N (both_drop hAB l p' q [] ∅ (Set.empty_subset _)) s]

#print axioms exact
#print axioms silent_exact
#print axioms no_message_exact
end OL
