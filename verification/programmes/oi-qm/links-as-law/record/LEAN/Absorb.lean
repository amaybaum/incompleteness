import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Set.Insert
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Option
import Mathlib.Logic.Equiv.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
set_option linter.unusedSectionVars false

/-! # No signals for every adaptive plan, from conditions on the law alone.
Every act uses one fresh hidden digit `u` (chance `p u`): `act u z = (new state, result)`.
In each round A acts (choosing by all A's results so far), then B (choosing by all B's results so far). Waiting is an act. -/
namespace Absorb
open Finset
variable {Z V U W α β P O : Type*} [Fintype Z] [DecidableEq Z] [Fintype U] [Fintype W] [Fintype P] [DecidableEq P]
  [DecidableEq O]

/-- chance that B's next results are the list, when A follows plan `σ` and B plan `τ`; `ha hb`: results so far, last first -/
def chance (pA : U → ℚ) (pB : W → ℚ) (A : α → U → Z → Z × P) (B : β → W → Z → Z × O) (σ : List P → α) (τ : List O → β) :
    List O → List P → List O → Z → ℚ
  | [], _, _, _ => 1
  | o :: l, ha, hb, z => ∑ u, pA u * ∑ w, pB w * if (B (τ hb) w (A (σ ha) u z).1).2 = o then
      chance pA pB A B σ τ l ((A (σ ha) u z).2 :: ha) (o :: hb) (B (τ hb) w (A (σ ha) u z).1).1 else 0

/-- the same when A does nothing at all -/
def alone (pB : W → ℚ) (B : β → W → Z → Z × O) (τ : List O → β) : List O → List O → Z → ℚ
  | [], _, _ => 1
  | o :: l, hb, z => ∑ w, pB w * if (B (τ hb) w z).2 = o then alone pB B τ l (o :: hb) (B (τ hb) w z).1 else 0

/-- chances of the hidden states after an act with result `o` (not divided by the chance of `o`) -/
def next {U O : Type*} [Fintype U] [DecidableEq O] (p : U → ℚ) (f : U → Z → Z × O) (o : O) (m : Z → ℚ) (z' : Z) : ℚ :=
  ∑ z, ∑ u, if f u z = (z', o) then m z * p u else 0

/-- "the secret digits are even": the chances don't change under the relabellings in `H` -/
def Even (H : Set (Equiv.Perm Z)) (m : Z → ℚ) : Prop := ∀ h ∈ H, ∀ z, m (h z) = m z

/-- **The conditions on the law.** `v`: the part of the hidden state on which B's acts can ever depend.
`H`: relabellings of secret digits. `N`: changes that A can cause on B's side. -/
structure Law (pA : U → ℚ) (pB : W → ℚ) (A : α → U → Z → Z × P) (B : β → W → Z → Z × O) (v : Z → V)
    (H : Set (Equiv.Perm Z)) (N : Set (Z → Z)) : Prop where
  /-- acts of both sides keep the secret digits even, whatever the result -/
  keepA : ∀ a o m, Even H m → Even H (next pA (A a) o m)
  keepB : ∀ b o m, Even H m → Even H (next pB (B b) o m)
  /-- B's results and B's part afterwards depend only on B's part before (and the fresh digit) -/
  own : ∀ b w z z', v z = v z' → (B b w z).2 = (B b w z').2 ∧ v (B b w z).1 = v (B b w z').1
  /-- on B's part an act of A is one of the changes `N` -/
  change : ∀ a, ∃ n ∈ N, ∀ u z, v (A a u z).1 = v (n z)
  /-- **absorption**: at every act of B a change by A looks like a mere relabelling of secret digits, up to another change in `N` -/
  absorb : ∀ n ∈ N, ∀ b, ∃ h ∈ H, ∃ n' ∈ N, ∀ w z,
    (B b w (n z)).2 = (B b w (h z)).2 ∧ v (B b w (n z)).1 = v (n' (B b w (h z)).1)

theorem next_sum {U O : Type*} [Fintype U] [DecidableEq O] (p : U → ℚ) (f : U → Z → Z × O) (o : O) (m F : Z → ℚ) :
    ∑ z', next p f o m z' * F z' = ∑ z, m z * ∑ u, p u * if (f u z).2 = o then F (f u z).1 else 0 := by
  simp only [next, sum_mul, mul_sum]
  rw [sum_comm]; refine sum_congr rfl fun z _ => ?_
  rw [sum_comm]; refine sum_congr rfl fun u _ => ?_
  by_cases h : (f u z).2 = o
  · rw [sum_eq_single (f u z).1]
    · have e : f u z = ((f u z).1, o) := Prod.ext rfl h
      rw [if_pos e, if_pos h]; ring
    · intro z' _ hz; rw [if_neg fun e => hz (by rw [e])]; ring
    · simp
  · rw [if_neg h]; simp only [mul_zero]
    exact sum_eq_zero fun z' _ => by rw [if_neg fun e => h (by rw [e])]; ring

section
variable {pA : U → ℚ} {pB : W → ℚ} {A : α → U → Z → Z × P} {B : β → W → Z → Z × O} {v : Z → V}
    {H : Set (Equiv.Perm Z)} {N : Set (Z → Z)}

theorem alone_own (L : Law pA pB A B v H N) (τ : List O → β) (l hb : List O) (z z' : Z) (e : v z = v z') :
    alone pB B τ l hb z = alone pB B τ l hb z' := by
  induction l generalizing hb z z' with
  | nil => rfl
  | cons o l ih =>
    refine sum_congr rfl fun w _ => ?_
    obtain ⟨h1, h2⟩ := L.own (τ hb) w z z' e
    rw [h1, ih _ _ _ h2]

theorem alone_change (L : Law pA pB A B v H N) (τ : List O → β) (l hb : List O) (m : Z → ℚ) (hm : Even H m) (n : Z → Z) (hn : n ∈ N) :
    ∑ z, m z * alone pB B τ l hb (n z) = ∑ z, m z * alone pB B τ l hb z := by
  induction l generalizing hb m n with
  | nil => rfl
  | cons o l ih =>
    obtain ⟨h, hh, n', hn', ab⟩ := L.absorb n hn (τ hb)
    let G : Z → ℚ := fun z => ∑ w, pB w * if (B (τ hb) w z).2 = o then alone pB B τ l (o :: hb) (n' (B (τ hb) w z).1) else 0
    have e1 : ∀ z, alone pB B τ (o :: l) hb (n z) = G (h z) := by
      intro z
      refine sum_congr rfl fun w _ => ?_
      obtain ⟨a1, a2⟩ := ab w z
      rw [a1, alone_own L τ l (o :: hb) _ _ a2]
    calc ∑ z, m z * alone pB B τ (o :: l) hb (n z) = ∑ z, m (h z) * G (h z) :=
          sum_congr rfl fun z _ => by rw [e1, hm h hh]
      _ = ∑ z, m z * G z := Equiv.sum_comp h fun z => m z * G z
      _ = ∑ z', next pB (B (τ hb)) o m z' * alone pB B τ l (o :: hb) (n' z') :=
          (next_sum pB (B (τ hb)) o m fun z' => alone pB B τ l (o :: hb) (n' z')).symm
      _ = ∑ z', next pB (B (τ hb)) o m z' * alone pB B τ l (o :: hb) z' := ih _ _ (L.keepB _ _ _ hm) n' hn'
      _ = _ := next_sum pB (B (τ hb)) o m fun z' => alone pB B τ l (o :: hb) z'

/-- **No signals.** Whatever A's plan, B's chances are those with A doing nothing: for every plan of B, any number of rounds. -/
theorem no_signals (L : Law pA pB A B v H N) (one : ∑ u, pA u = 1) (m : Z → ℚ) (start : Even H m) (σ : List P → α) (τ : List O → β)
    (l : List O) (ha : List P) (hb : List O) :
    ∑ z, m z * chance pA pB A B σ τ l ha hb z = ∑ z, m z * alone pB B τ l hb z := by
  induction l generalizing ha hb m with
  | nil => rfl
  | cons o l ih =>
    let F : P → Z → ℚ := fun r z => ∑ w, pB w * if (B (τ hb) w z).2 = o then chance pA pB A B σ τ l (r :: ha) (o :: hb) (B (τ hb) w z).1 else 0
    have split : ∀ F : P → Z → ℚ, ∑ z, m z * ∑ u, pA u * F (A (σ ha) u z).2 (A (σ ha) u z).1
        = ∑ r, ∑ z', next pA (A (σ ha)) r m z' * F r z' := by
      intro F; simp only [next_sum]; rw [sum_comm]; refine sum_congr rfl fun z _ => ?_
      rw [← mul_sum, sum_comm]; congr 1; refine sum_congr rfl fun u _ => ?_
      rw [← mul_sum]; congr 1; rw [sum_ite_eq]; simp
    obtain ⟨n, hn, hc⟩ := L.change (σ ha)
    calc ∑ z, m z * chance pA pB A B σ τ (o :: l) ha hb z = ∑ r, ∑ z', next pA (A (σ ha)) r m z' * F r z' := split F
      _ = ∑ r, ∑ z', next pA (A (σ ha)) r m z' * alone pB B τ (o :: l) hb z' := sum_congr rfl fun r _ => by
          have k := L.keepA (σ ha) r m start
          simp only [F]
          rw [← next_sum pB (B (τ hb)) o _ fun z => chance pA pB A B σ τ l (r :: ha) (o :: hb) z, ih _ (L.keepB _ _ _ k)]
          exact next_sum pB (B (τ hb)) o _ fun z => alone pB B τ l (o :: hb) z
      _ = ∑ z, m z * ∑ u, pA u * alone pB B τ (o :: l) hb (A (σ ha) u z).1 := (split fun _ => alone pB B τ (o :: l) hb).symm
      _ = ∑ z, m z * alone pB B τ (o :: l) hb (n z) := sum_congr rfl fun z _ => by
          congr 1; rw [sum_congr rfl fun u _ => by rw [alone_own L τ (o :: l) hb _ _ (hc u z)], ← sum_mul, one, one_mul]
      _ = _ := alone_change L τ _ _ m start n hn

/-- two plans of A can't be told apart -/
theorem plans_equal (L : Law pA pB A B v H N) (one : ∑ u, pA u = 1) (m : Z → ℚ) (start : Even H m) (σ σ' : List P → α) (τ : List O → β)
    (l : List O) : ∑ z, m z * chance pA pB A B σ τ l [] [] z = ∑ z, m z * chance pA pB A B σ' τ l [] [] z := by
  rw [no_signals L one m start, no_signals L one m start]
end

/-! ## Example with `S = 4`. State: link present?, A's two answer digits, B's two answer digits.
Asking `q` gives the digit `q`, replaces the other digit of the same side by the fresh digit, and if the link is present
adds `q` to the far side's digit 1 and cuts the link. `none` is waiting. -/
abbrev St := Bool × (Bool × Bool) × (Bool × Bool)
def ask (q u : Bool) (d : Bool × Bool) : Bool × Bool := if q then (u, d.2) else (d.1, u)
def read (q : Bool) (d : Bool × Bool) : Bool := if q then d.2 else d.1
def kick (L q : Bool) (d : Bool × Bool) : Bool × Bool := (d.1, xor d.2 (L && q))
def actA : Option Bool → Bool → St → St × Bool
  | none, _, z => (z, false)
  | some q, u, (L, s, t) => ((false, ask q u s, kick L q t), read q s)
def actB : Option Bool → Bool → St → St × Bool
  | none, _, z => (z, false)
  | some q, u, (L, s, t) => ((false, kick L q s, ask q u t), read q t)
def half : Bool → ℚ := fun _ => 1/2
/-- start: link present, all four digits equal, 0 or 1 with chance 1/2 -/
def start : St → ℚ := fun (L, s, t) => if L ∧ s.1 = s.2 ∧ t.1 = t.2 ∧ s.1 = t.1 then 1/2 else 0

/-- relabelling: if the link is present, turn all four digits round -/
def flip : Equiv.Perm St where
  toFun := fun (L, s, t) => (L, (xor s.1 L, xor s.2 L), (xor t.1 L, xor t.2 L))
  invFun := fun (L, s, t) => (L, (xor s.1 L, xor s.2 L), (xor t.1 L, xor t.2 L))
  left_inv := by decide
  right_inv := by decide
def secret : Set (Equiv.Perm St) := {Equiv.refl _, flip}
def chB : Set (St → St) := {id, fun (L, s, t) => (L, s, kick L true t)}
def chA : Set (St → St) := {id, fun (L, s, t) => (L, kick L true s, t)}

theorem even_iff (m : St → ℚ) : Even secret m ↔ ∀ z, m (flip z) = m z := by
  constructor
  · intro h; exact h flip (Or.inr rfl)
  · rintro h g (rfl | rfl)
    · intro _; rfl
    · exact h

theorem keep (f : Bool → St → St × Bool) (o : Bool) (h : (∀ u z, f u z = (z, false)) ∨ ∀ u z, (f u z).1.1 = false) (m : St → ℚ)
    (hm : Even secret m) : Even secret (next half f o m) := by
  rw [even_iff] at *
  rcases h with h | h
  · intro z
    have e : ∀ z', next half f o m z' = if o = false then m z' else 0 := by
      intro z'; simp only [next, h, Prod.mk.injEq]
      rw [sum_eq_single z']
      · by_cases ho : false = o
        · subst ho; simp [half]; ring
        · simp [ho, Ne.symm ho]
      · intro z _ hz; simp [hz]
      · simp
    rw [e, e, hm]
  · intro z
    rcases z with ⟨_ | _, s, t⟩
    · congr 1; simp [flip]
    · have e : ∀ s t, next half f o m (true, s, t) = 0 := by
        intro s t; refine sum_eq_zero fun z _ => sum_eq_zero fun u _ => if_neg fun e => ?_
        have := h u z; rw [e] at this; simp at this
      show next half f o m (true, _, _) = _
      rw [e, e]

theorem start_even : Even secret start := by rw [even_iff]; decide +kernel

/-- B can't see A -/
theorem lawAB : Law half half actA actB (fun z => z.2.2) secret chB where
  keepA := fun a o m hm => keep _ o (by cases a with
    | none => exact Or.inl fun _ _ => rfl
    | some q => exact Or.inr fun _ _ => rfl) m hm
  keepB := fun a o m hm => keep _ o (by cases a with
    | none => exact Or.inl fun _ _ => rfl
    | some q => exact Or.inr fun _ _ => rfl) m hm
  own := by decide +kernel
  change := by
    intro a
    rcases a with _ | _ | _
    · exact ⟨id, Or.inl rfl, by decide +kernel⟩
    · exact ⟨id, Or.inl rfl, by decide +kernel⟩
    · exact ⟨_, Or.inr rfl, by decide +kernel⟩
  absorb := by
    intro n hn b
    rcases hn with rfl | rfl
    · exact ⟨Equiv.refl _, Or.inl rfl, id, Or.inl rfl, fun _ _ => ⟨rfl, rfl⟩⟩
    · rcases b with _ | _ | _
      · exact ⟨Equiv.refl _, Or.inl rfl, _, Or.inr rfl, by decide +kernel⟩
      · exact ⟨Equiv.refl _, Or.inl rfl, id, Or.inl rfl, by decide +kernel⟩
      · exact ⟨flip, Or.inr rfl, id, Or.inl rfl, by decide +kernel⟩

/-- A can't see B -/
theorem lawBA : Law half half actB actA (fun z => z.2.1) secret chA where
  keepA := lawAB.keepB
  keepB := lawAB.keepA
  own := by decide +kernel
  change := by
    intro a
    rcases a with _ | _ | _
    · exact ⟨id, Or.inl rfl, by decide +kernel⟩
    · exact ⟨id, Or.inl rfl, by decide +kernel⟩
    · exact ⟨_, Or.inr rfl, by decide +kernel⟩
  absorb := by
    intro n hn b
    rcases hn with rfl | rfl
    · exact ⟨Equiv.refl _, Or.inl rfl, id, Or.inl rfl, fun _ _ => ⟨rfl, rfl⟩⟩
    · rcases b with _ | _ | _
      · exact ⟨Equiv.refl _, Or.inl rfl, _, Or.inr rfl, by decide +kernel⟩
      · exact ⟨Equiv.refl _, Or.inl rfl, id, Or.inl rfl, by decide +kernel⟩
      · exact ⟨flip, Or.inr rfl, id, Or.inl rfl, by decide +kernel⟩

theorem half_one : ∑ u, half u = 1 := by decide +kernel
theorem example_AB (σ σ' τ : List Bool → Option Bool) (l : List Bool) :
    ∑ z, start z * chance half half actA actB σ τ l [] [] z = ∑ z, start z * chance half half actA actB σ' τ l [] [] z :=
  plans_equal lawAB half_one start start_even σ σ' τ l
theorem example_BA (σ σ' τ : List Bool → Option Bool) (l : List Bool) :
    ∑ z, start z * chance half half actB actA σ τ l [] [] z = ∑ z, start z * chance half half actB actA σ' τ l [] [] z :=
  plans_equal lawBA half_one start start_even σ σ' τ l

def sgn (r : Bool) : ℚ := if r then -1 else 1
/-- mean of the product of the results, first side `F` asks `x`, then `G` asks `y` -/
def corr (F G : Option Bool → Bool → St → St × Bool) (x y : Bool) : ℚ :=
  ∑ z, ∑ u, ∑ w, start z * half u * half w * (sgn (F (some x) u z).2 * sgn (G (some y) w (F (some x) u z).1).2)
def S (F G : Option Bool → Bool → St → St × Bool) : ℚ := corr F G false false + corr F G false true + corr F G true false - corr F G true true
theorem value_four : S actA actB = 4 ∧ S actB actA = 4 := by decide +kernel

/-! ## Control: the same law, but asking doesn't disturb the asker's other digit. Then A signals. -/
def calmA : Option Bool → Bool → St → St × Bool
  | none, _, z => (z, false)
  | some q, _, (L, s, t) => ((false, s, kick L q t), read q s)
def calmB : Option Bool → Bool → St → St × Bool
  | none, _, z => (z, false)
  | some q, _, (L, s, t) => ((false, kick L q s, t), read q t)
/-- B asks 0, then 1 -/
def both : List Bool → Option Bool | [] => some false | _ => some true
theorem control : ∑ z, start z * chance half half calmA calmB (fun _ => some false) both [false, true] [] [] z = 0 ∧
    ∑ z, start z * chance half half calmA calmB (fun _ => some true) both [false, true] [] [] z = 1/2 := by decide +kernel
/-- so the condition fails for it, whatever relabellings and changes one tries -/
theorem control_no_law {V : Type*} (v : St → V) (H : Set (Equiv.Perm St)) (N : Set (St → St)) (hs : Even H start) : ¬ Law half half calmA calmB v H N := by
  intro L
  have := plans_equal L half_one start hs (fun _ => some false) (fun _ => some true) both [false, true]
  rw [control.1, control.2] at this; norm_num at this
end Absorb
#print axioms Absorb.no_signals
#print axioms Absorb.plans_equal
#print axioms Absorb.example_AB
#print axioms Absorb.example_BA
#print axioms Absorb.value_four
#print axioms Absorb.control
#print axioms Absorb.control_no_law
