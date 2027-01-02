import Mathlib.Data.ZMod.Basic
import Mathlib.Probability.ProbabilityMassFunction.Constructions
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
set_option linter.unusedVariables false

/-! # Two separated worlds, and why questions in different worlds can be asked together
A state is `(now, before)`. The law is `next n = f n now - before n`; `f n` looks only at neighbours, which have the other colour. -/
namespace Worlds
variable {V K : Type*}

abbrev State (V K : Type*) := (V → K) × (V → K)

/-- one step of a second-order law -/
def step [Sub K] (f : V → (V → K) → K) (z : State V K) : State V K := (fun n => f n z.1 - z.2 n, z.1)
def run [Sub K] (f : V → (V → K) → K) : ℕ → State V K → State V K
  | 0, z => z
  | t + 1, z => step f (run f t z)

/-- what the law at `n` reads: only sites of the other colour -/
def Coloured (c : V → ZMod 2) (f : V → (V → K) → K) : Prop :=
  ∀ n u u', (∀ m, c m = c n + 1 → u m = u' m) → f n u = f n u'

/-- `z`, `z'` hold the same digits of world `s` at time `t`: world `s` has the digit "now" where colour + time = s, the digit "before" elsewhere -/
def Same (c : V → ZMod 2) (s : ZMod 2) (t : ℕ) (z z' : State V K) : Prop :=
  ∀ n, (c n + t = s → z.1 n = z'.1 n) ∧ (c n + t = s + 1 → z.2 n = z'.2 n)

theorem two (a : ZMod 2) : a + 1 + 1 = a := by revert a; decide

/-- **(a) Each world runs on its own**, for ever, over any set of values with a subtraction, for any `f`. -/
theorem worlds [Sub K] {c : V → ZMod 2} {f : V → (V → K) → K} (hf : Coloured c f) (s : ZMod 2) {z z' : State V K}
    (h : Same c s 0 z z') (t : ℕ) : Same c s t (run f t z) (run f t z') := by
  induction t with
  | zero => exact h
  | succ t ih =>
    intro n
    refine ⟨fun e => ?_, fun e => ?_⟩
    · push_cast at e
      have e2 : c n + t = s + 1 := by rw [← e, ← add_assoc, two]
      show f n _ - _ = f n _ - _
      rw [(ih n).2 e2, hf n _ (run f t z').1 fun m hm => (ih m).1 (by rw [hm, add_right_comm, e2, two])]
    · push_cast at e
      exact (ih n).1 (add_right_cancel (b := 1) (by rw [← e, add_assoc]))

/-- start that takes world 0 from `a` and world 1 from `b` -/
def mix (c : V → ZMod 2) (a b : State V K) : State V K :=
  (fun n => if c n = 0 then a.1 n else b.1 n, fun n => if c n = 0 then b.2 n else a.2 n)
/-- record cells `R` start as in `r`, all others as in `a` -/
def put (R : V → Prop) [DecidablePred R] (r a : State V K) : State V K :=
  (fun n => if R n then r.1 n else a.1 n, fun n => if R n then r.2 n else a.2 n)

theorem mix_left (c : V → ZMod 2) (R : V → Prop) [DecidablePred R] (r a b : State V K) :
    Same c 0 0 (put R r (mix c a b)) (put R r a) := by
  intro n; constructor <;> intro e <;> simp [put, mix] at * <;> simp [e]
theorem mix_right (c : V → ZMod 2) (R : V → Prop) [DecidablePred R] (r a b : State V K) :
    Same c 1 0 (put R r (mix c a b)) (put R r b) := by
  intro n
  have t : (1 : ZMod 2) + 1 = 0 := by decide
  constructor <;> intro e <;> simp [put, mix, t] at * <;> simp [e]

/-- an outcome read at time `t` in world `s`: any function of the digits of this world -/
def ReadsIn (c : V → ZMod 2) (s : ZMod 2) (t : ℕ) {O : Type*} (g : State V K → O) : Prop :=
  ∀ z z', Same c s t z z' → g z = g z'

section joint
variable [Sub K] {c : V → ZMod 2} {f : V → (V → K) → K} (hf : Coloured c f) (R : V → Prop) [DecidablePred R]
  {X P : Type*} {tx tp : ℕ} {gx : State V K → X} {gp : State V K → P} (hx : ReadsIn c 0 tx gx) (hp : ReadsIn c 1 tp gp)
include hf hx hp

/-- one mixed start gives, for every record, the outcome that `a` gives in world 0 AND the one that `b` gives in world 1 -/
theorem both (a b r : State V K) : gx (run f tx (put R r (mix c a b))) = gx (run f tx (put R r a)) ∧
    gp (run f tp (put R r (mix c a b))) = gp (run f tp (put R r b)) :=
  ⟨hx _ _ (worlds hf 0 (mix_left c R r a b) tx), hp _ _ (worlds hf 1 (mix_right c R r a b) tp)⟩

/-- **(b) Joint procedure, definite starts.** -/
theorem joint_start {x : State V K → X} {p : State V K → P} {a b : State V K}
    (ha : ∀ r, gx (run f tx (put R r a)) = x r) (hb : ∀ r, gp (run f tp (put R r b)) = p r) :
    ∃ m, ∀ r, gx (run f tx (put R r m)) = x r ∧ gp (run f tp (put R r m)) = p r :=
  ⟨mix c a b, fun r => by rw [(both hf R hx hp a b r).1, (both hf R hx hp a b r).2]; exact ⟨ha r, hb r⟩⟩

/-- **(b) Joint procedure, distributions.** Instruments start with chances `μ` (procedure for x) or `ν` (procedure for p), independent of the record.
The record has any chances `ρ` and may be linked with something distant `Far`. One instrument distribution, the independent mixture, gives
x's outcome together with the distant thing exactly as `μ` does, and p's exactly as `ν` does. -/
theorem joint_chances {Far : Type*} (μ ν : PMF (State V K)) :
    ∃ m : PMF (State V K), ∀ ρ : PMF (State V K × Far),
      (ρ.bind fun r => m.map fun i => (gx (run f tx (put R r.1 i)), r.2)) = (ρ.bind fun r => μ.map fun i => (gx (run f tx (put R r.1 i)), r.2)) ∧
      (ρ.bind fun r => m.map fun i => (gp (run f tp (put R r.1 i)), r.2)) = (ρ.bind fun r => ν.map fun i => (gp (run f tp (put R r.1 i)), r.2)) := by
  refine ⟨μ.bind fun a => ν.map fun b => mix c a b, fun ρ => ⟨?_, ?_⟩⟩
  · congr 1; funext r
    rw [PMF.map_bind]
    simp only [PMF.map_comp, Function.comp_def, (both hf R hx hp _ _ r.1).1]
    simp only [PMF.map, Function.comp_def, PMF.bind_const]
  · congr 1; funext r
    rw [PMF.map_bind]
    simp only [PMF.map_comp, Function.comp_def, (both hf R hx hp _ _ r.1).2, PMF.bind_const]
end joint

/-! ## The two laws on the cubic lattice -/
abbrev Site := ℤ × ℤ × ℤ
def colour (n : Site) : ZMod 2 := (n.1 + n.2.1 + n.2.2 : ℤ)
/-- sum over the six neighbours -/
def six {M : Type*} [Add M] (h : Site → M) (n : Site) : M :=
  h (n.1 + 1, n.2.1, n.2.2) + h (n.1 - 1, n.2.1, n.2.2) + h (n.1, n.2.1 + 1, n.2.2) + h (n.1, n.2.1 - 1, n.2.2)
    + h (n.1, n.2.1, n.2.2 + 1) + h (n.1, n.2.1, n.2.2 - 1)
def additive (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := six u n
/-- floor((sum + 1) / 3); the sum is taken with values 0..q-1 -/
def rounded (q : ℕ) (n : Site) (u : Site → ZMod q) : ZMod q := ((six (fun m => (u m).val) n + 1) / 3 : ℕ)

theorem six_congr {K M : Type*} [Add M] (φ : K → M) (n : Site) (u u' : Site → K) (h : ∀ m, colour m = colour n + 1 → u m = u' m) :
    six (fun m => φ (u m)) n = six (fun m => φ (u' m)) n := by
  have e : (-1 : ZMod 2) = 1 := by decide
  have k : ∀ m : Site, m.1 + m.2.1 + m.2.2 = n.1 + n.2.1 + n.2.2 + 1 ∨ m.1 + m.2.1 + m.2.2 = n.1 + n.2.1 + n.2.2 - 1 → u m = u' m := by
    intro m hm
    refine h m ?_
    unfold colour
    rcases hm with hm | hm <;> rw [hm] <;> push_cast
    · rfl
    · rw [sub_eq_add_neg, e]
  unfold six
  simp only []
  rw [k (n.1 + 1, _, _) (.inl (by ring)), k (n.1 - 1, _, _) (.inr (by ring)), k (_, n.2.1 + 1, _) (.inl (by ring)),
    k (_, n.2.1 - 1, _) (.inr (by ring)), k (_, _, n.2.2 + 1) (.inl (by ring)), k (_, _, n.2.2 - 1) (.inr (by ring))]
theorem additive_coloured (q : ℕ) : Coloured colour (additive q) := fun n u u' h => six_congr id n u u' h
theorem rounded_coloured (q : ℕ) : Coloured colour (rounded q) := fun n u u' h => by
  unfold rounded; rw [six_congr ZMod.val n u u' h]

/-- control: the hypothesis isn't empty, a law that reads the site itself fails it -/
example : ¬ Coloured colour (fun n (u : Site → ZMod 2) => u n) := fun h => by
  have := h (0, 0, 0) (fun m => if m = (0, 0, 0) then 1 else 0) (fun _ => 0) fun m hm => if_neg fun e => by
    rw [e] at hm; revert hm; decide
  revert this; decide
end Worlds
#print axioms Worlds.worlds
#print axioms Worlds.joint_start
#print axioms Worlds.joint_chances
#print axioms Worlds.additive_coloured
#print axioms Worlds.rounded_coloured
