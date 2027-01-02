import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Order.ConditionallyCompleteLattice.Indexed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false


/-! # Both contact rules meet the premises of Theorem B, for any number of cells
The definitions up to `rule` are those of `TheoremB.lean`, word for word. -/
namespace Classify
open Finset Matrix
abbrev Q := Fin 4 × Fin 4

def pi (r : Q) : Q := (![![(0,0),(1,1),(0,2),(1,3)], ![(1,0),(0,1),(1,2),(0,3)], ![(2,2),(3,3),(2,0),(3,1)], ![(3,2),(2,3),(3,0),(2,1)]] : Fin 4 → Fin 4 → Q) r.1 r.2

/-- one cell: question k has answer s (as a start), or: question k is asked and answer s looked for -/
def cs (k : Fin 4) (s : ℝ) (q : Fin 4) : ℝ := if q = 0 then 1 else if q = k then s else 0

def pm (s : ℝ) : Prop := s = 1 ∨ s = -1

theorem cs_zero (k x : Fin 4) (s : ℝ) (h : ¬ (x = 0 ∨ x = k)) : cs k s x = 0 := by
  unfold cs; rw [not_or] at h; simp [h.1, h.2]

/-- the prescribed rows: total; X1, X2 (copy); P2, P1 (reciprocity). The other eleven are open. -/
structure Rows (C : Matrix Q Q ℝ) : Prop where
  c0 : ∀ c, C (0,0) c = if c = (0,0) then 1 else 0
  x1 : ∀ c, C (1,0) c = if c = (1,0) then 1 else 0
  x2 : ∀ c, C (0,1) c = if c = (1,1) then 1 else 0
  p2 : ∀ c, C (0,2) c = if c = (0,2) then 1 else 0
  p1 : ∀ c, C (2,0) c = if c = (2,2) then 1 else 0


theorem pm_mul {a b : ℝ} (ha : pm a) (hb : pm b) : pm (a * b) := by rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [pm]

theorem pm_sq {a : ℝ} (ha : pm a) : a * a = 1 := by rcases ha with rfl | rfl <;> norm_num


/-! # Any number of cells
A state of n cells is its table: one number for each choice of "nothing, X, P or Y" at every cell (separate questions fix the state).
The contact acts on two of the cells and leaves the questions put to the others alone. -/
abbrev Table (n : ℕ) := (Fin n → Fin 4) → ℝ
def act {n} (M : Matrix Q Q ℝ) (i j : Fin n) (σ : Table n) : Table n := fun k => ∑ c : Q, M (k i, k j) c * σ (Function.update (Function.update k i c.1) j c.2)
/-- bring one more, independent cell, on which question k0 has answer s and the other two are even -/
def bring {n} (σ : Table n) (k0 : Fin 4) (s : ℝ) : Table (n + 1) := fun k => σ (fun i => k i.castSucc) * cs k0 s (k (Fin.last n))
/-- the turn of one cell: X and P change places, Y goes to e times Y -/
def tn (a : Fin 4) : Fin 4 := if a = 1 then 2 else if a = 2 then 1 else a
def turn {n} (e : ℝ) (i : Fin n) (σ : Table n) : Table n := fun k => (if k i = 3 then e else 1) * σ (Function.update k i (tn (k i)))
/-- all tables that can be made. `Tn e`: the turn with Y -> eY is allowed (perhaps none is) -/
inductive Made (Tn : ℝ → Prop) (C : Matrix Q Q ℝ) : ∀ n, Table n → Prop
  | nothing : Made Tn C 0 fun _ => 1
  | turn {n σ e} {i : Fin n} : Tn e → Made Tn C n σ → Made Tn C n (turn e i σ)
  | bring {n σ k0 s} : Made Tn C n σ → k0 ≠ 0 → pm s → Made Tn C (n + 1) (bring σ k0 s)
  | contact {n σ} {i j : Fin n} : Made Tn C n σ → i ≠ j → Made Tn C n (act C i j σ)
/-- the table of two of the cells, the others not asked -/
def pr {n} (i j : Fin n) (σ : Table n) : Q → ℝ := fun c => σ fun m => if m = i then c.1 else if m = j then c.2 else 0
/-- **no negative chance**: 4 times the chance of answers s, t when k is asked at cell i and l at cell j -/
def NoNeg (Tn : ℝ → Prop) (C : Matrix Q Q ℝ) : Prop := ∀ n σ, Made Tn C n σ → ∀ i j : Fin n, i ≠ j → ∀ k l : Fin 4, k ≠ 0 → l ≠ 0 → ∀ s t, pm s → pm t →
  0 ≤ pr i j σ (0,0) + s * pr i j σ (k,0) + t * pr i j σ (0,l) + s * t * pr i j σ (k,l)


def bs (x : Bool) : ℝ := if x then -1 else 1
theorem bs_xor (x y : Bool) : bs (xor x y) = bs x * bs y := by cases x <;> cases y <;> simp [bs]
theorem bs_pm (x : Bool) : pm (bs x) := by cases x <;> simp [bs, pm]

/-- the two rules: every question goes to one question along `pi`; all signs plus, except P1X2 -> u Y1Y2 (and back) -/
def rule (u : ℝ) : Matrix Q Q ℝ := fun r c => if c = pi r then (if r = (2,1) ∨ r = (3,3) then u else 1) else 0

/-! # Both rules occur
For any number of cells, contacts and turns the ordinary and the quantum rule give no negative chance. A table is kept as: all entries are 0, 1 or -1, and two entries
that are not 0 fix the entry of their product, up to a sign counted by `e1` (0: digits; 1, 2, 3: the factors i, -1, -i in products of Pauli matrices). -/
abbrev Z := ZMod 4
/-- product of two questions to one cell: X times P is Y, and so on -/
def mu (a b : Fin 4) : Fin 4 := (![![0,1,2,3], ![1,0,3,2], ![2,3,0,1], ![3,2,1,0]] : Fin 4 → Fin 4 → Fin 4) a b
def e1 (q : Bool) (a b : Fin 4) : Z := if q then (![![0,0,0,0], ![0,0,1,3], ![0,3,0,1], ![0,1,3,0]] : Fin 4 → Fin 4 → Z) a b else 0
def dbl (b : Bool) : Z := if b then 2 else 0
/-- the minus sign of a rule -/
def ms (q : Bool) (r : Q) : Bool := if r = (2,1) ∨ r = (3,3) then q else false
def mt (q : Bool) (a : Fin 4) : Bool := if a = 3 then q else false
theorem dbl_xor : ∀ a b, dbl (xor a b) = dbl a + dbl b := by decide +kernel
theorem e1_z : ∀ q a, e1 q a a = 0 ∧ e1 q 0 a = 0 ∧ e1 q a 0 = 0 := by decide +kernel
theorem mu_z : ∀ a, mu a a = 0 ∧ mu 0 a = a ∧ mu a 0 = a := by decide +kernel
theorem mu_c : ∀ a b, mu a (mu a b) = b := by decide +kernel
theorem pi_mu : ∀ a b a' b', pi (mu a a', mu b b') = (mu (pi (a,b)).1 (pi (a',b')).1, mu (pi (a,b)).2 (pi (a',b')).2) := by decide +kernel
theorem pi_e : ∀ q a b a' b', e1 q (pi (a,b)).1 (pi (a',b')).1 + e1 q (pi (a,b)).2 (pi (a',b')).2 =
    e1 q a a' + e1 q b b' + (dbl (ms q (a,b)) + dbl (ms q (a',b')) + dbl (ms q (mu a a', mu b b'))) := by decide +kernel
theorem tn_mu : ∀ a b, tn (mu a b) = mu (tn a) (tn b) := by decide +kernel
theorem tn_e : ∀ q a b, e1 q (tn a) (tn b) = e1 q a b + (dbl (mt q a) + dbl (mt q b) + dbl (mt q (mu a b))) := by decide +kernel

def ee {n} (q : Bool) (k l : Fin n → Fin 4) : Z := ∑ m, e1 q (k m) (l m)
def mm {n} (k l : Fin n → Fin 4) : Fin n → Fin 4 := fun m => mu (k m) (l m)
structure Inv (q : Bool) {n} (σ : Table n) : Prop where
  tot : σ (fun _ => 0) = 1
  val : ∀ k, σ k = 0 ∨ σ k = 1 ∨ σ k = -1
  prod : ∀ k l, σ k ≠ 0 → σ l ≠ 0 → ∀ b, ee q k l = dbl b → σ (mm k l) = bs b * (σ k * σ l)
theorem bs_sq (b : Bool) : bs b * bs b = 1 := by cases b <;> simp [bs]
theorem Inv.move {q n} {σ σ' : Table n} (h : Inv q σ) (θ : (Fin n → Fin 4) → Fin n → Fin 4) (s : (Fin n → Fin 4) → Bool) (e : ∀ k, σ' k = bs (s k) * σ (θ k))
    (t0 : θ (fun _ => 0) = fun _ => 0) (s0 : s (fun _ => 0) = false) (tm : ∀ k l, θ (mm k l) = mm (θ k) (θ l))
    (te : ∀ k l, ee q (θ k) (θ l) = ee q k l + (dbl (s k) + dbl (s l) + dbl (s (mm k l)))) : Inv q σ' where
  tot := by rw [e, t0, s0, h.tot]; simp [bs]
  val k := by rw [e]; rcases h.val (θ k) with h | h | h <;> rw [h] <;> cases s k <;> simp [bs]
  prod k l hk hl b hb := by
    rw [e] at hk hl
    have := h.prod (θ k) (θ l) (right_ne_zero_of_mul hk) (right_ne_zero_of_mul hl) (xor b (xor (xor (s k) (s l)) (s (mm k l)))) (by rw [te, hb, dbl_xor, dbl_xor, dbl_xor])
    rw [e, e k, e l, tm, this, bs_xor, bs_xor, bs_xor]
    linear_combination (bs b * bs (s k) * bs (s l) * σ (θ k) * σ (θ l)) * bs_sq (s (mm k l))
theorem split {n} {i j : Fin n} (h : i ≠ j) (f g : Fin n → Z) (d : Z) (o : ∀ m, m ≠ i → m ≠ j → f m = g m) (p : f i + f j = g i + g j + d) : ∑ m, f m = ∑ m, g m + d := by
  have : ∑ m, (f m - g m) = (f i - g i) + (f j - g j) := sum_eq_add i j h (fun m _ hm => by rw [o m hm.1 hm.2, sub_self]) (by simp) (by simp)
  rw [sum_sub_distrib] at this; linear_combination this + p
def th {n} (i j : Fin n) (k : Fin n → Fin 4) : Fin n → Fin 4 := Function.update (Function.update k i (pi (k i, k j)).1) j (pi (k i, k j)).2
theorem th_i {n} {i j : Fin n} (h : i ≠ j) (k) : th i j k i = (pi (k i, k j)).1 := by rw [th, Function.update_of_ne h, Function.update_self]
theorem th_j {n} {i j : Fin n} (k) : th i j k j = (pi (k i, k j)).2 := by rw [th, Function.update_self]
theorem th_o {n} {i j m : Fin n} (h1 : m ≠ i) (h2 : m ≠ j) (k) : th i j k m = k m := by rw [th, Function.update_of_ne h2, Function.update_of_ne h1]
theorem Inv.contact {q n} {σ : Table n} (h : Inv q σ) {i j : Fin n} (hij : i ≠ j) : Inv q (act (rule (bs q)) i j σ) := by
  refine h.move (th i j) (fun k => ms q (k i, k j)) (fun k => ?_) ?_ rfl (fun k l => ?_) (fun k l => ?_)
  · simp only [act, rule, ite_mul, zero_mul]; rw [sum_ite_eq']; simp only [mem_univ, if_true]
    unfold ms; split_ifs <;> rfl
  · funext m
    by_cases h2 : m = j
    · subst h2; rw [th_j]; rfl
    · by_cases h1 : m = i
      · subst h1; rw [th_i hij]; rfl
      · rw [th_o h1 h2]
  · funext m
    by_cases h2 : m = j
    · subst h2; simp only [mm, th_j]; rw [pi_mu]
    · by_cases h1 : m = i
      · subst h1; simp only [mm, th_i hij]; rw [pi_mu]
      · simp only [mm, th_o h1 h2]
  · refine split hij _ _ _ (fun m h1 h2 => by rw [th_o h1 h2, th_o h1 h2]) ?_
    simp only [th_i hij, th_j]; exact pi_e q _ _ _ _
theorem Inv.turn {q n} {σ : Table n} (h : Inv q σ) (i : Fin n) : Inv q (turn (bs q) i σ) := by
  refine h.move (fun k => Function.update k i (tn (k i))) (fun k => mt q (k i)) (fun k => ?_) ?_ rfl (fun k l => ?_) (fun k l => ?_)
  · refine congrArg (fun x : ℝ => x * σ (Function.update k i (tn (k i)))) ?_; unfold mt; split_ifs <;> rfl
  · funext m; by_cases h1 : m = i
    · subst h1; rw [Function.update_self]; rfl
    · rw [Function.update_of_ne h1]
  · funext m; by_cases h1 : m = i
    · subst h1; simp only [mm, Function.update_self, tn_mu]
    · simp only [mm, Function.update_of_ne h1]
  · have : ∑ m, (e1 q (Function.update k i (tn (k i)) m) (Function.update l i (tn (l i)) m) - e1 q (k m) (l m)) = _ :=
      sum_eq_single i (fun m _ h1 => by rw [Function.update_of_ne h1, Function.update_of_ne h1, sub_self]) (by simp)
    rw [sum_sub_distrib, Function.update_self, Function.update_self, tn_e] at this
    simp only [ee, mm]; linear_combination this
theorem Inv.bring {q n} {σ : Table n} (h : Inv q σ) {k0 : Fin 4} (hk : k0 ≠ 0) {s : ℝ} (hs : pm s) : Inv q (bring σ k0 s) where
  tot := by simp only [Classify.bring]; rw [h.tot]; simp [cs]
  val k := by
    have : cs k0 s (k (Fin.last n)) = 0 ∨ cs k0 s (k (Fin.last n)) = 1 ∨ cs k0 s (k (Fin.last n)) = -1 := by
      unfold cs; rcases hs with rfl | rfl <;> split_ifs <;> simp
    simp only [Classify.bring]
    rcases h.val (fun i => k i.castSucc) with a | a | a <;> rcases this with b | b | b <;> rw [a, b] <;> simp
  prod k l a b c hc := by
    simp only [Classify.bring] at a b ⊢
    have z : ∀ x, cs k0 s x ≠ 0 → x = 0 ∨ x = k0 := fun x hx => by by_contra hn; exact hx (cs_zero _ _ _ hn)
    have ka := z _ (right_ne_zero_of_mul a); have kb := z _ (right_ne_zero_of_mul b)
    have e0 : e1 q (k (Fin.last n)) (l (Fin.last n)) = 0 := by
      rcases ka with r | r <;> rcases kb with r' | r' <;> rw [r, r'] <;> simp [e1_z]
    have m0 : cs k0 s (mu (k (Fin.last n)) (l (Fin.last n))) = cs k0 s (k (Fin.last n)) * cs k0 s (l (Fin.last n)) := by
      have c0 : cs k0 s 0 = 1 := by simp [cs]
      have c1 : cs k0 s k0 = s := by simp [cs, hk]
      rcases ka with r | r <;> rcases kb with r' | r' <;> rw [r, r'] <;> simp [mu_z, c0, c1, pm_sq hs]
    rw [ee, Fin.sum_univ_castSucc, e0, add_zero] at hc
    have := h.prod _ _ (left_ne_zero_of_mul a) (left_ne_zero_of_mul b) c hc
    change σ (mm (fun i => k i.castSucc) fun i => l i.castSucc) * cs k0 s (mu _ _) = _
    rw [this, m0]; ring
theorem Inv.made {q n} {σ : Table n} (h : Made (· = bs q) (rule (bs q)) n σ) : Inv q σ := by
  induction h with
  | nothing => exact ⟨rfl, fun _ => .inr (.inl rfl), fun k l _ _ b hb => by
      have : b = false := by
        cases b
        · rfl
        · exact absurd hb (by simp only [ee, univ_eq_empty, sum_empty]; decide)
      subst this; simp [bs]⟩
  | turn he _ ih => subst he; exact ih.turn _
  | bring _ hk hs ih => exact ih.bring hk hs
  | contact _ hij ih => exact ih.contact hij
theorem nonneg_three {a b c s t : ℝ} (hs : pm s) (ht : pm t) (ha : a = 0 ∨ a = 1 ∨ a = -1) (hb : b = 0 ∨ b = 1 ∨ b = -1) (hc : c = 0 ∨ c = 1 ∨ c = -1)
    (h1 : a ≠ 0 → b ≠ 0 → c = a * b) (h2 : a ≠ 0 → c ≠ 0 → b = a * c) (h3 : b ≠ 0 → c ≠ 0 → a = b * c) : 0 ≤ 1 + s * a + t * b + s * t * c := by
  have pz : ∀ {x : ℝ}, x = 0 ∨ x = 1 ∨ x = -1 → x ≠ 0 → pm x := fun h h0 => h.resolve_left h0
  have one : ∀ {x y : ℝ}, pm x → pm y → 0 ≤ 1 + x * y := fun hx hy => by rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> norm_num
  by_cases a0 : a = 0
  · by_cases b0 : b = 0
    · subst a0; subst b0
      by_cases c0 : c = 0
      · subst c0; norm_num
      · linarith [one (pm_mul hs ht) (pz hc c0)]
    · have c0 : c = 0 := by by_contra c0; have := h3 b0 c0; rw [a0] at this; exact mul_ne_zero b0 c0 this.symm
      rw [a0, c0]; linarith [one ht (pz hb b0)]
  · by_cases b0 : b = 0
    · have c0 : c = 0 := by by_contra c0; have := h2 a0 c0; rw [b0] at this; exact mul_ne_zero a0 c0 this.symm
      rw [b0, c0]; linarith [one hs (pz ha a0)]
    · rw [h1 a0 b0]; linarith [mul_nonneg (one hs (pz ha a0)) (one ht (pz hb b0))]
/-- **Both rules meet all premises, for any number of cells, with their turn.** -/
theorem both (q : Bool) : Rows (rule (bs q)) ∧ NoNeg (· = bs q) (rule (bs q)) := by
  refine ⟨⟨fun c => rfl, fun c => rfl, fun c => rfl, fun c => rfl, fun c => rfl⟩, fun n σ hσ i j hij k l _ _ s t hs ht => ?_⟩
  have I := Inv.made hσ
  let K : Q → Fin n → Fin 4 := fun c m => if m = i then c.1 else if m = j then c.2 else 0
  have ez : ∀ c d : Q, e1 q c.1 d.1 = 0 → e1 q c.2 d.2 = 0 → ee q (K c) (K d) = dbl false := fun c d h1 h2 =>
    sum_eq_zero fun m _ => by simp only [K]; split_ifs <;> simp [h1, h2, e1_z]
  have mz : ∀ c d : Q, mm (K c) (K d) = K (mu c.1 d.1, mu c.2 d.2) := fun c d => funext fun m => by simp only [mm, K]; split_ifs <;> simp [mu_z]
  have P : ∀ c d : Q, e1 q c.1 d.1 = 0 → e1 q c.2 d.2 = 0 → pr i j σ c ≠ 0 → pr i j σ d ≠ 0 → pr i j σ (mu c.1 d.1, mu c.2 d.2) = pr i j σ c * pr i j σ d := fun c d h1 h2 h3 h4 => by
    have := I.prod (K c) (K d) h3 h4 false (ez c d h1 h2); rw [mz] at this; rw [show bs false = 1 from rfl, one_mul] at this; exact this
  have p00 : pr i j σ (0,0) = 1 := (congrArg σ (funext fun m => by split_ifs <;> rfl)).trans I.tot
  rw [p00]
  refine nonneg_three hs ht (I.val _) (I.val _) (I.val _) (fun a b => ?_) (fun a b => ?_) (fun a b => ?_)
  · have := P (k,0) (0,l) (e1_z _ _).2.2 (e1_z _ _).2.1 a b; simpa [mu_z] using this
  · have := P (k,0) (k,l) (e1_z _ _).1 (e1_z _ _).2.1 a b; simpa [mu_z] using this
  · have := P (0,l) (k,l) (e1_z _ _).2.1 (e1_z _ _).1 a b; simpa [mu_z] using this
theorem fewer {T T' : ℝ → Prop} (h : ∀ e, T e → T' e) {C : Matrix Q Q ℝ} (g : NoNeg T' C) : NoNeg T C := fun n σ hσ => g n σ (by
  induction hσ with
  | nothing => exact .nothing
  | bring _ hk hs ih => exact .bring ih hk hs
  | turn he _ ih => exact .turn (h _ he) ih
  | contact _ hij ih => exact .contact ih hij)
end Classify
#print axioms Classify.both
#print axioms Classify.fewer
