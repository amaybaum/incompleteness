/- Repair and limit in one theorem, q = 3. KickBase = N7/LEAN/Kick.lean, CycleBase = N7/MAIN/Cycle.lean with the
law of Kick.lean imported instead of copied (sources in N7/MAIN/L). -/
import CycleBase
import Mathlib.Algebra.Field.ZMod

namespace Cycle
open Finset Kick

/-! ## 8. Both together, q = 3 -/
section Joined
instance : Fact (Nat.Prime 3) := ⟨by decide⟩

/-- the slots: the message pair, four spare pairs, the probe pair -/
abbrev Slots := Fin 1 ⊕ Fin 5

def seats : Seats Slots where
  cell := ![.inl 0, .inr 0, .inr 1, .inr 2, .inr 3]
  probe := .inr 4
  inj := by decide
  ne := by decide

def rows (M : Fin 6 → Fin 6 → ZMod 3 × ZMod 3) (j i : Slots) : ZMod 3 × ZMod 3 :=
  M (j.elim (fun _ => 0) Fin.succ) (i.elim (fun _ => 0) Fin.succ)

/-- `x` of slot `j` in terms of the raw pairs (message, spares 1-4, probe); found by a program -/
def cx : Slots → Slots → ZMod 3 × ZMod 3 := rows
  ![![(2, 0), (0, 2), (0, 0), (0, 1), (0, 0), (0, 0)],
    ![(2, 0), (0, 0), (0, 2), (0, 0), (2, 1), (0, 0)],
    ![(2, 0), (0, 0), (0, 0), (0, 2), (0, 0), (0, 0)],
    ![(2, 0), (0, 1), (2, 0), (0, 0), (0, 2), (0, 0)],
    ![(2, 0), (0, 0), (1, 1), (0, 0), (1, 0), (0, 0)],
    ![(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (1, 0)]]
/-- `p` of slot `j` -/
def cp : Slots → Slots → ZMod 3 × ZMod 3 := rows
  ![![(0, 1), (0, 0), (0, 0), (1, 0), (1, 1), (0, 0)],
    ![(0, 1), (2, 2), (2, 0), (1, 0), (0, 0), (0, 0)],
    ![(0, 1), (0, 1), (1, 2), (2, 0), (0, 0), (0, 0)],
    ![(0, 1), (2, 0), (0, 1), (1, 2), (2, 0), (0, 0)],
    ![(0, 1), (2, 0), (0, 0), (1, 1), (0, 2), (0, 0)],
    ![(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 1)]]

set_option maxRecDepth 4000 in
theorem table_pairs : ∀ j j' : Slots,
    (∑ i, ((cx j i).1 * (cx j' i).2 - (cx j i).2 * (cx j' i).1)) = 0 ∧
    (∑ i, ((cp j i).1 * (cp j' i).2 - (cp j i).2 * (cp j' i).1)) = 0 ∧
    (∑ i, ((cx j i).1 * (cp j' i).2 - (cx j i).2 * (cp j' i).1)) = if j = j' then 1 else 0 := by
  decide +kernel

set_option maxRecDepth 4000 in
theorem table_code :
    (∀ k i, ∑ j, ((al k j : ZMod 3) • cx (seats.cell j) i + (be k j : ZMod 3) • cp (seats.cell j) i)
      = if i = .inr k.castSucc then (1, 0) else 0) ∧
    (∀ i, ∑ j, cx (seats.cell j) i = if i = .inl 0 then (1, 0) else 0) ∧
    (∀ i, ∑ j, cp (seats.cell j) i = if i = .inl 0 then (0, -1) else 0) := by
  decide +kernel

theorem probe_row : ∀ i : Slots, cx (.inr 4) i = if i = .inr 4 then (1, 0) else 0 := by decide +kernel

attribute [irreducible] cx cp

theorem pick {R : Type*} [Fintype R] [DecidableEq R] (a b : R → ZMod 3 × ZMod 3) (j : R) :
    ∑ l, ((if j = l then (1 : ZMod 3) else 0) • a l + (0 : ZMod 3) • b l) = a j ∧
    ∑ l, ((0 : ZMod 3) • b l + (if j = l then (1 : ZMod 3) else 0) • a l) = a j := by
  constructor <;> simp [ite_smul]

variable {T : Type*} [Fintype T] [DecidableEq T]

/-- **the five-cell code** as a map of digits; the probe and the tokens are left alone -/
noncomputable def code : Pull (ZMod 3) Slots T where
  toFun v
    | .inl i => ∑ j, ((v (.inl j)).1 • cx j i + (v (.inl j)).2 • cp j i)
    | .inr k => v (.inr k)
  map_add' v u := by
    funext i; rcases i with i | k
    · simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add, add_smul, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by abel
    · rfl
  map_smul' c v := by
    funext i; rcases i with i | k
    · simp only [Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_smul, RingHom.id_apply,
        Finset.smul_sum, smul_add]
    · rfl

/-- a digit of the slots alone -/
def only (r : Slots → ZMod 3 × ZMod 3) : Dig (ZMod 3) (Slots ⊕ T)
  | .inl i => r i
  | .inr _ => 0

omit [Fintype T] [DecidableEq T] in
theorem code_inl (v : Dig (ZMod 3) (Slots ⊕ T)) (i : Slots) :
    code v (.inl i) = ∑ j, ((v (.inl j)).1 • cx j i + (v (.inl j)).2 • cp j i) := rfl

omit [Fintype T] in
theorem code_e (j : Slots) : code (T := T) (ex (.inl j)) = only (cx j) ∧
    code (T := T) (ep (.inl j)) = only (cp j) := by
  constructor <;> funext i <;> rcases i with i | k
  · rw [code_inl]
    refine (Finset.sum_congr rfl fun l _ => ?_).trans (pick (fun l => cx l i) (fun l => cp l i) j).1
    rw [(ent j l).1, (ent j l).2.1]
  · change (ex (.inl j) : Dig (ZMod 3) (Slots ⊕ T)) (.inr k) = 0; simp [ex]
  · rw [code_inl]
    refine (Finset.sum_congr rfl fun l _ => ?_).trans (pick (fun l => cp l i) (fun l => cx l i) j).2
    rw [(ent j l).2.2.1, (ent j l).2.2.2]
  · change (ep (.inl j) : Dig (ZMod 3) (Slots ⊕ T)) (.inr k) = 0; simp [ep]

omit [Fintype T] in
theorem code_tok (k : T) : code (ex (.inr k)) = (ex (.inr k) : Dig (ZMod 3) (Slots ⊕ T)) ∧
    code (ep (.inr k)) = (ep (.inr k) : Dig (ZMod 3) (Slots ⊕ T)) := by
  constructor <;> funext i <;> rcases i with i | l
  · rw [code_inl]
    simp [ex]
  · rfl
  · rw [code_inl]
    simp [ep]
  · rfl

omit [DecidableEq T] in
theorem form_only (r r' : Slots → ZMod 3 × ZMod 3) :
    form (only r : Dig (ZMod 3) (Slots ⊕ T)) (only r') = ∑ i, ((r i).1 * (r' i).2 - (r i).2 * (r' i).1) := by
  rw [form_apply, Fintype.sum_sum_type]; simp [only]

theorem code_keeps : Keeps (code (T := T)) := by
  have x0 : ∀ r k, form (only r : Dig (ZMod 3) (Slots ⊕ T)) (ex (.inr k)) = 0 := fun r k => by
    rw [form_ex]; simp [only]
  have p0 : ∀ r k, form (only r : Dig (ZMod 3) (Slots ⊕ T)) (ep (.inr k)) = 0 := fun r k => by
    rw [form_ep]; rfl
  have e : form.compl₁₂ (code (T := T)) (code (T := T)) = form := by
    refine ext_e (fun i => ext_e (fun i' => ?_) fun i' => ?_) fun i => ext_e (fun i' => ?_) fun i' => ?_ <;>
      rw [LinearMap.compl₁₂_apply] <;> rcases i with j | k <;> rcases i' with j' | k' <;>
      simp only [code_e, code_tok]
    · rw [form_only, (table_pairs j j').1, form_ex, (ent _ _).2.1, neg_zero]
    · rw [x0, form_ex]; simp [ex]
    · rw [form_neg, x0, form_neg, form_ex]; simp [ex]
    · rw [form_only, (table_pairs j j').2.2, form_ep, (ent _ _).1]
    · rw [p0, form_ep]; simp [ex]
    · rw [form_neg, x0, form_neg, form_ex]; simp [ep]
    · rw [form_neg, form_only, (table_pairs j' j).2.2, form_neg, form_ep, (ent _ _).1]
    · rw [x0, form_ex]; simp [ep]
    · rw [form_neg, p0, form_neg, form_ep]; simp [ex]
    · rw [form_only, (table_pairs j j').2.1, form_ep, (ent _ _).2.2.1]
    · rw [p0, form_ep]; simp [ep]
    · rw [form_neg, p0, form_neg, form_ep]; simp [ep]
  intro v u
  exact LinearMap.congr_fun (LinearMap.congr_fun e v) u

/-- What is open at the start: the message pair, the four spare `p` and the probe's `p`, all token digits. -/
abbrev Start (T : Type*) := Open (ZMod 3) (Fin 1) (Fin 5) T

/-- **The start is a good block**, for every message `(x, p)`, all partner and token digits: the four
combined digits are 0, `X = x`, `P = -p`; the probe's `x` is 0. -/
theorem start_good (o : Start T) :
    Good seats (o.1 0).1 (-(o.1 0).2) (start code (fun _ => 0) o) := by
  let r := raw (fun _ => 0) o
  have b : ∀ j, block seats (start code (fun _ => 0) o) j
      = (val r (only (cx (seats.cell j))), val r (only (cp (seats.cell j)))) := fun j => by
    rw [← (code_e _).1, ← (code_e _).2]; rfl
  obtain ⟨t1, t2, t3⟩ := table_code
  refine ⟨?_, fun k => ?_, ?_, ?_⟩
  · change val r (code (ex (.inl (.inr 4)))) = 0
    have : code (T := T) (ex (.inl (.inr 4))) = ex (.inl (.inr 4)) := by
      rw [(code_e _).1]; funext i; rcases i with i | l
      · simp [only, probe_row, ex, Pi.single_apply]
      · simp [only, ex]
    rw [this, val_ex]; rfl
  · have : (∑ j, ((al k j : ZMod 3) • only (T := T) (cx (seats.cell j)) + (be k j : ZMod 3) • only (cp (seats.cell j))))
        = ex (.inl (.inr k.castSucc)) := by
      funext i; rw [Finset.sum_apply]; rcases i with i | l
      · refine (t1 k i).trans ?_; simp [ex, Pi.single_apply]
      · simp [only, ex]
    have := congrArg (val r) this
    rw [val_ex, map_sum] at this
    simp only [S, b]
    simp only [map_add, map_smul, smul_eq_mul] at this
    exact this
  · have : (∑ j, only (T := T) (cx (seats.cell j))) = ex (.inl (.inl 0)) := by
      funext i; rw [Finset.sum_apply]; rcases i with i | l
      · refine (t2 i).trans ?_; simp [ex, Pi.single_apply]
      · simp [only, ex]
    have := congrArg (val r) this
    rw [val_ex, map_sum] at this
    simp only [X, b]; exact this
  · have : (∑ j, only (T := T) (cp (seats.cell j))) = -ep (.inl (.inl 0)) := by
      funext i; rw [Finset.sum_apply]; rcases i with i | l
      · refine (t3 i).trans ?_
        by_cases h : i = .inl 0
        · subst h; simp [ep]
        · simp [ep, h]
      · simp [only, ep]
    have := congrArg (val r) this
    rw [map_neg, val_ep, map_sum] at this
    simp only [P, b]; exact this

/-- the tokens: four for each of `m` cycles, five for the question -/
abbrev Tokens (m : ℕ) := (Fin m × Fin 4) ⊕ Fin 5

def tokenOf (m a : ℕ) (k : Fin 4) : Tokens m := if h : a < m then .inl (⟨a, h⟩, k) else .inr 0

/-- the plan that repairs after each shift of the list and then asks -/
noncomputable def service (l : List (Fin 5 × (ZMod 3 × ZMod 3))) (Q : Question (ZMod 3)) :
    Plan (ZMod 3) Slots (Tokens l.length) :=
  cycles seats (tokenOf l.length) l 0 (ask seats Q fun k => .inr k)

/-- **One law, one start, both strengths.** Digits mod 3; five cells holding one protected pair, one
probe, `4 m + 5` tokens. Contacts: gate, turn, shift, show (Kick.lean), nothing else.
START: the block's four combined digits and the probe's `x` are 0 and known; the protected pair, the four
spare digits of the block, the probe's `p` and all token digits are open.
(a) Whatever they are: after any `m` single shifts, one before each cycle, and for any late question `Q`,
the plan `service` ends with five facts whose sum is exactly `P` or `X - 2 s P` of the start
(`X = x`, `P = -p`); all facts before tell only the shifts.
(b) For EVERY plan `t` with these contacts, steered by facts in any way: after any history `h`, any guess
`g` of the pair `(x, p)` is right in at most one third of the starts that fit: at most ONE of the two
digits becomes a fact. -/
theorem repairs_and_protects (m : ℕ) :
    (∀ (l : List (Fin 5 × (ZMod 3 × ZMod 3))) (Q : Question (ZMod 3)) (o : Start (Tokens l.length)),
      ∃ v : List (ZMod 3), run (service l Q) ∅ (start code (fun _ => 0) o)
          = (l.flatMap fun w => List.ofFn (syn w.1 w.2)) ++ v ∧
        v.length = 5 ∧ v.sum = aimed Q ((o.1 0).1, -(o.1 0).2)) ∧
    (∀ (t : Plan (ZMod 3) Slots (Tokens m)) (h : List (ZMod 3)) (g : Fin 1 → ZMod 3 × ZMod 3),
      {o : Start (Tokens m) | run t ∅ (start code (fun _ => 0) o) = h ∧ o.1 = g}.ncard * 3
        ≤ {o : Start (Tokens m) | run t ∅ (start code (fun _ => 0) o) = h}.ncard) := by
  constructor
  · intro l Q o
    refine repairs_and_answers seats names_all _ _ (tokenOf l.length) (fun k => .inr k) l Q _ (start_good o)
      ?_ (fun a b h => by simpa using h) ?_
    · intro a b k k' ha hb h
      simp only [tokenOf, dif_pos ha, dif_pos hb, Sum.inl.injEq, Prod.mk.injEq, Fin.mk.injEq] at h
      exact h
    · intro a k j ha
      simp [tokenOf, ha]
  · intro t h g
    have := kick_after_history (code (T := Tokens m)) code_keeps code_tok (fun _ => 0) t h g
    rw [Nat.card_zmod 3, Fintype.card_fin, pow_one] at this
    exact this

end Joined

end Cycle

#print axioms Cycle.code_keeps
#print axioms Cycle.start_good
#print axioms Cycle.repairs_and_protects
