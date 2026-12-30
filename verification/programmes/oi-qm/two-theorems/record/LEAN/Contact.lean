import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option linter.unusedVariables false

/-! # From the reciprocal contact to the joint measurement, and to 2√2
Answers are bits: `s false = 1`, `s true = -1`. No quantum formula is used, and it is not assumed that the two agreements X1X2 and P1P2 can be asked together. -/
namespace Contact
open Finset
def s (b : Bool) : ℝ := if b then -1 else 1

/-- What is assumed about A's two cells and the contact. `Pair`: the states of her two cells, whatever they are; nothing about their shape is assumed.
`xx`, `pp`: averages of the products X1X2, P1P2. `t a b`: chance of the answers a to X2 and b to P1, two questions to two DIFFERENT cells, asked together. -/
structure Theory (Pair : Type*) where
  xx : Pair → ℝ
  pp : Pair → ℝ
  x2 : Pair → ℝ
  p1 : Pair → ℝ
  t : Bool → Bool → Pair → ℝ
  /-- questions to different cells can be asked together: no negative chance, total 1, and the right single averages -/
  pos : ∀ a b r, 0 ≤ t a b r
  one : ∀ r, ∑ a, ∑ b, t a b r = 1
  tx : ∀ r, ∑ a, ∑ b, t a b r * s a = x2 r
  tp : ∀ r, ∑ a, ∑ b, t a b r * s b = p1 r
  /-- the contact -/
  C : Pair → Pair
  /-- copy: X2 afterwards is X1X2 before -/
  copy : ∀ r, x2 (C r) = xx r
  /-- reciprocity: P1 afterwards is P1P2 before -/
  back : ∀ r, p1 (C r) = pp r

/-- joint table of (a, b, B's product); `W` = table of (a, b), the same for all of B's questions -/
structure Joint (W : Bool → Bool → ℝ) (u v : ℝ) where
  w : Bool → Bool → Bool → ℝ
  pos : ∀ a b c, 0 ≤ w a b c
  same : ∀ a b, w a b true + w a b false = W a b
  aB : ∑ a, ∑ b, ∑ c, w a b c * (s a * s c) = u
  bB : ∑ a, ∑ b, ∑ c, w a b c * (s b * s c) = v

/-- **The contact measures both agreements at once**, also when the cells are linked with a distant B.
B asked something; outcome `o` has chance `l o`, sign `c o`, and leaves A's pair in the state `r o` (any states). -/
def joint {Pair O : Type*} [Fintype O] (T : Theory Pair) (l : O → ℝ) (hl : ∀ o, 0 ≤ l o) (c : O → Bool) (r : O → Pair) :
    Joint (fun a b => ∑ o, l o * T.t a b (T.C (r o))) (∑ o, l o * (T.xx (r o) * s (c o))) (∑ o, l o * (T.pp (r o) * s (c o))) where
  w a b k := ∑ o, if c o = k then l o * T.t a b (T.C (r o)) else 0
  pos a b k := sum_nonneg fun o _ => by split_ifs; exacts [mul_nonneg (hl o) (T.pos _ _ _), le_rfl]
  same a b := by rw [← sum_add_distrib]; exact sum_congr rfl fun o _ => by cases c o <;> simp
  aB := by
    have h : ∀ o, T.xx (r o) = _ := fun o => (T.copy (r o)).symm.trans (T.tx _).symm
    simp only [Fintype.sum_bool, sum_mul, ← sum_add_distrib] at h ⊢
    refine sum_congr rfl fun o _ => ?_
    rw [h o]; cases c o <;> simp [s] <;> ring
  bB := by
    have h : ∀ o, T.pp (r o) = _ := fun o => (T.back (r o)).symm.trans (T.tp _).symm
    simp only [Fintype.sum_bool, sum_mul, ← sum_add_distrib] at h ⊢
    refine sum_congr rfl fun o _ => ?_
    rw [h o]; cases c o <;> simp [s] <;> ring

theorem bounds {W u v} (t : Joint W u v) : u + v ≤ 2 * (W true true + W false false) ∧ u - v ≤ 2 * (W true false + W false true) := by
  obtain ⟨w, pos, same, h1, h2⟩ := t
  simp only [Fintype.sum_bool, s, if_true, Bool.false_eq_true, if_false] at h1 h2
  constructor <;> linarith [pos true true true, pos true true false, pos true false true, pos true false false, pos false true true, pos false true false,
    pos false false true, pos false false false, same true true, same true false, same false true, same false false]

/-! ## Two alike independent links -/
/-- One link, as A's cell sees it: B asks question q (one of two) and gets answer c with chance `l q c`; A's cell is then in the state `r q c`. -/
structure Link (Cell : Type*) where
  l : Bool → Bool → ℝ
  pos : ∀ q c, 0 ≤ l q c
  one : ∀ q, l q true + l q false = 1
  r : Bool → Bool → Cell
/-- average of A's answer times B's answer; `f` = average of A's question in a state -/
def Link.e {Cell : Type*} (L : Link Cell) (f : Cell → ℝ) (q : Bool) : ℝ := ∑ c, L.l q c * (f (L.r q c) * s c)
/-- A's table for (X2, P1) after the contact, when B asks q at one cell and q' at the other -/
def table {Cell Pair : Type*} (T : Theory Pair) (prod : Cell → Cell → Pair) (L : Link Cell) (q q' a b : Bool) : ℝ :=
  ∑ o : Bool × Bool, (L.l q o.1 * L.l q' o.2) * T.t a b (T.C (prod (L.r q o.1) (L.r q' o.2)))

theorem product_average {Cell Pair : Type*} (prod : Cell → Cell → Pair) (L : Link Cell) (f : Cell → ℝ) (F : Pair → ℝ) (h : ∀ u v, F (prod u v) = f u * f v) (q q' : Bool) :
    ∑ o : Bool × Bool, (L.l q o.1 * L.l q' o.2) * (F (prod (L.r q o.1) (L.r q' o.2)) * s (xor o.1 o.2)) = L.e f q * L.e f q' := by
  simp only [h, Link.e, Fintype.sum_prod_type, Fintype.sum_bool, s]; simp; ring

/-- **Theorem A.** `x`, `p`: averages of X and P of one cell. `prod`: the two cells side by side, independent.
`quiet`: A's table after the contact doesn't tell what B asked. -/
theorem ceiling {Cell Pair : Type*} (T : Theory Pair) (x p : Cell → ℝ) (prod : Cell → Cell → Pair)
    (hx : ∀ u v, T.xx (prod u v) = x u * x v) (hp : ∀ u v, T.pp (prod u v) = p u * p v) (L : Link Cell)
    (quiet : ∀ q q' a b, table T prod L q q' a b = table T prod L false false a b) :
    (L.e x false + L.e x true) ^ 2 + (L.e p false - L.e p true) ^ 2 ≤ 4 ∧ |L.e x false + L.e x true + L.e p false - L.e p true| ≤ 2 * √2 := by
  have J : ∀ q q', Nonempty (Joint (table T prod L false false) (L.e x q * L.e x q') (L.e p q * L.e p q')) := fun q q' => by
    rw [← product_average prod L x T.xx hx, ← product_average prod L p T.pp hp, ← funext fun a => funext fun b => quiet q q' a b]
    exact ⟨joint T (fun o : Bool × Bool => L.l q o.1 * L.l q' o.2) (fun o => mul_nonneg (L.pos _ _) (L.pos _ _)) (fun o => xor o.1 o.2) fun o => prod (L.r q o.1) (L.r q' o.2)⟩
  have tot : table T prod L false false true true + table T prod L false false true false + table T prod L false false false true + table T prod L false false false false = 1 := by
    simp only [table, ← sum_add_distrib]
    have : ∀ r, T.t true true r + T.t true false r + T.t false true r + T.t false false r = 1 := fun r => by
      have := T.one r; simp only [Fintype.sum_bool] at this; linarith
    refine (sum_congr rfl fun o _ => show _ = L.l false o.1 * L.l false o.2 by rw [← mul_add, ← mul_add, ← mul_add, this, mul_one]).trans ?_
    simp only [Fintype.sum_prod_type, Fintype.sum_bool]; nlinarith [L.one false]
  obtain ⟨a⟩ := J false false; obtain ⟨b⟩ := J true true; obtain ⟨c⟩ := J false true
  have h : (L.e x false + L.e x true) ^ 2 + (L.e p false - L.e p true) ^ 2 ≤ 4 := by nlinarith [(bounds a).1, (bounds b).1, (bounds c).2]
  refine ⟨h, ?_⟩
  have q : (2 * √2) ^ 2 = 8 := by rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  exact abs_le_of_sq_le_sq (by rw [q]; nlinarith [sq_nonneg ((L.e x false + L.e x true) - (L.e p false - L.e p true))]) (by positivity)

/-- `quiet` follows from no signals in ONE link (B's question doesn't change the mixture of A's cell), if side by side, contact and table respect mixtures. -/
theorem quiet_of_mixtures {V V2 : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup V2] [Module ℝ V2] (T : Theory V2) (C : V2 →ₗ[ℝ] V2) (hC : ∀ r, T.C r = C r)
    (t : Bool → Bool → V2 →ₗ[ℝ] ℝ) (ht : ∀ a b r, T.t a b r = t a b r) (prod : V →ₗ[ℝ] V →ₗ[ℝ] V2) (L : Link V)
    (still : ∀ q, ∑ c, L.l q c • L.r q c = ∑ c, L.l false c • L.r false c) (q q' a b : Bool) :
    table T (fun u v => prod u v) L q q' a b = table T (fun u v => prod u v) L false false a b := by
  have : ∀ q q', table T (fun u v => prod u v) L q q' a b = t a b (C (prod (∑ c, L.l q c • L.r q c) (∑ c, L.l q' c • L.r q' c))) := fun q q' => by
    simp only [table, hC, ht, Fintype.sum_prod_type, Fintype.sum_bool, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; ring
  rw [this, this, still q, still q']

/-! ## Controls -/
/-- the premises can be met: two cells with two bits each, X2 becomes X1X2 and P1 becomes P1P2. A state is a list of the four bits (x1, p1, x2, p2). -/
def bits : Theory ((Bool × Bool) × (Bool × Bool)) where
  xx r := s r.1.1 * s r.2.1
  pp r := s r.1.2 * s r.2.2
  x2 r := s r.2.1
  p1 r := s r.1.2
  t a b r := if a = r.2.1 ∧ b = r.1.2 then 1 else 0
  pos a b r := by split_ifs <;> norm_num
  one := by rintro ⟨⟨a, b⟩, c, d⟩; simp only [Fintype.sum_bool]; cases b <;> cases c <;> simp
  tx := by rintro ⟨⟨a, b⟩, c, d⟩; cases b <;> cases c <;> simp
  tp := by rintro ⟨⟨a, b⟩, c, d⟩; cases b <;> cases c <;> simp
  C r := ((r.1.1, xor r.1.2 r.2.2), (xor r.1.1 r.2.1, r.2.2))
  copy := by rintro ⟨⟨a, b⟩, c, d⟩; cases a <;> cases c <;> simp [s]
  back := by rintro ⟨⟨a, b⟩, c, d⟩; cases b <;> cases d <;> simp [s]
/-- both bits known to B, whatever he asks: S = 2, and all premises of the theorem hold -/
noncomputable def shared : Link (Bool × Bool) := ⟨fun _ _ => 1/2, fun _ _ => by norm_num, fun _ => by norm_num, fun _ c => (c, c)⟩
theorem shared_ok : (∀ q q' a b, table bits (fun u v => (u, v)) shared q q' a b = table bits (fun u v => (u, v)) shared false false a b) ∧
    shared.e (fun u => s u.1) false + shared.e (fun u => s u.1) true + shared.e (fun u => s u.2) false - shared.e (fun u => s u.2) true = 2 := by
  constructor
  · intro q q' a b; rfl
  · simp [Link.e, shared, s]; norm_num
/-- a link with S = 4: X equals B's answer; P equals it for his first question and is opposite for his second -/
noncomputable def strong : Link (Bool × Bool) := ⟨fun _ _ => 1/2, fun _ _ => by norm_num, fun _ => by norm_num, fun q c => (c, xor c q)⟩
/-- it doesn't signal in X or P alone, but one contact between two copies makes the signal visible: exactly the premise `quiet` fails -/
theorem strong_signals : strong.e (fun u => s u.1) false + strong.e (fun u => s u.1) true + strong.e (fun u => s u.2) false - strong.e (fun u => s u.2) true = 4 ∧
    (∀ q, ∑ c, strong.l q c * s (strong.r q c).1 = 0) ∧ (∀ q, ∑ c, strong.l q c * s (strong.r q c).2 = 0) ∧
    table bits (fun u v => (u, v)) strong false false false true = 0 ∧ table bits (fun u v => (u, v)) strong false true false true = 1/2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [Link.e, strong, s]; norm_num
  · intro q; simp [strong, s]
  · intro q; cases q <;> simp [strong, s]
  · simp [table, strong, bits]
  · simp [table, strong, bits, Fintype.sum_prod_type]; try norm_num
/-! ## The ceiling is reached under exactly these premises -/
/-- a small model: a cell has averages (x, p) in the unit disc. A pair carries xx, pp and the table of (X2, P1) with averages x2, p1 and x2p1 = h. -/
structure DPair where
  (xx pp x2 p1 h : ℝ)
  tab : ∀ a b, 0 ≤ 1 + s a * x2 + s b * p1 + s a * s b * h
  sum : ∀ a b, 0 ≤ 1 + s a * xx + s b * pp
abbrev Disc := {v : ℝ × ℝ // v.1 ^ 2 + v.2 ^ 2 ≤ 1}
noncomputable def discs : Theory DPair where
  xx r := r.xx
  pp r := r.pp
  x2 r := r.x2
  p1 r := r.p1
  t a b r := (1 + s a * r.x2 + s b * r.p1 + s a * s b * r.h) / 4
  pos a b r := div_nonneg (r.tab a b) (by norm_num)
  one r := by simp [s]; ring
  tx r := by simp [s]; ring
  tp r := by simp [s]; ring
  C r := ⟨0, 0, r.xx, r.pp, 0, fun a b => by have := r.sum a b; linarith, fun a b => by simp⟩
  copy r := rfl
  back r := rfl
def side (u v : Disc) : DPair where
  xx := u.1.1 * v.1.1
  pp := u.1.2 * v.1.2
  x2 := v.1.1
  p1 := u.1.2
  h := v.1.1 * u.1.2
  tab a b := by
    have h1 := abs_le.1 (abs_le_of_sq_le_sq (show v.1.1 ^ 2 ≤ 1 ^ 2 by nlinarith [v.2, sq_nonneg v.1.2]) (by norm_num))
    have h2 := abs_le.1 (abs_le_of_sq_le_sq (show u.1.2 ^ 2 ≤ 1 ^ 2 by nlinarith [u.2, sq_nonneg u.1.1]) (by norm_num))
    have : 0 ≤ (1 + s a * v.1.1) * (1 + s b * u.1.2) := mul_nonneg (by cases a <;> simp [s] <;> linarith) (by cases b <;> simp [s] <;> linarith)
    linarith
  sum a b := by
    have h1 := u.2; have h2 := v.2
    cases a <;> cases b <;> simp only [s, if_true, Bool.false_eq_true, if_false] <;>
      nlinarith [sq_nonneg (u.1.1 + v.1.1), sq_nonneg (u.1.2 + v.1.2), sq_nonneg (u.1.1 - v.1.1), sq_nonneg (u.1.2 - v.1.2)]
theorem half : (√2 / 2) * (√2 / 2) = 1 / 2 := by nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
theorem ss (b : Bool) : s b * s b = 1 := by cases b <;> simp [s]
noncomputable def best : Link Disc := ⟨fun _ _ => 1/2, fun _ _ => by norm_num, fun _ => by norm_num, fun q c => ⟨(s c * (√2 / 2), s c * s q * (√2 / 2)), by
  have := half; have := ss c; have := ss q
  have e : (s c * (√2 / 2)) ^ 2 + (s c * s q * (√2 / 2)) ^ 2 = (s c * s c) * ((√2 / 2) * (√2 / 2)) * (1 + s q * s q) := by ring
  rw [e, ss, ss, half]; norm_num⟩⟩
/-- all premises of `ceiling` hold and S = 2√2 -/
theorem reached : (∀ u v, discs.xx (side u v) = u.1.1 * v.1.1) ∧ (∀ u v, discs.pp (side u v) = u.1.2 * v.1.2) ∧
    (∀ q q' a b, table discs side best q q' a b = table discs side best false false a b) ∧
    best.e (fun u => u.1.1) false + best.e (fun u => u.1.1) true + best.e (fun u => u.1.2) false - best.e (fun u => u.1.2) true = 2 * √2 := by
  refine ⟨fun _ _ => rfl, fun _ _ => rfl, fun q q' a b => ?_, ?_⟩
  · have : ∀ q q', table discs side best q q' a b = 1 / 4 := fun q q' => by
      simp only [table, discs, side, best, Fintype.sum_prod_type, Fintype.sum_bool, show s true = -1 from rfl, show s false = 1 from rfl]; ring
    rw [this, this]
  · simp only [Link.e, best, Fintype.sum_bool, show s true = -1 from rfl, show s false = 1 from rfl]; ring
end Contact
#print axioms Contact.joint
#print axioms Contact.ceiling
#print axioms Contact.quiet_of_mixtures
#print axioms Contact.shared_ok
#print axioms Contact.strong_signals
#print axioms Contact.reached
