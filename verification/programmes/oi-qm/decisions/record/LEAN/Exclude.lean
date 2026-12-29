import KickBase
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-! # One decision contact opens a record

Cells, gate, turn, shift and shows are those of KICK (`Kick.gate`, `Kick.turn`, `Kick.shift`, `Kick.swapIn`): a cell is
a pair `(x, p)`; a show makes `x` a fact and exchanges `p` with the unknown digit of a fresh token.
Added: ONE more kind of contact, `X e`, `e` names the cells it acts on. -/
namespace Exclude
open Finset

section World
variable {K J T E : Type*} [Field K] [DecidableEq J] [DecidableEq T]

/-- contacts: the pairing-keeping ones of KICK, and the additional one -/
inductive Act (K J E : Type*)
  | gate (a b : J) (ne : a ≠ b) (α β : K)
  | turn (a : J)
  | shift (a : J) (c : K × K)
  | extra (e : E)

def Act.run (X : E → (J → K × K) → J → K × K) : Act K J E → (J → K × K) → J → K × K
  | .gate a b _ α β => Kick.gate a b α β
  | .turn a => Kick.turn a
  | .shift a c => Kick.shift a c
  | .extra e => X e

/-- a step of a plan: a contact, or cell `i` is shown with token `k` -/
inductive Step (K J T E : Type*)
  | act (m : Act K J E)
  | look (i : J) (k : T)

/-- **the facts a plan produces.** `used`: tokens already spent (a spent token does nothing). -/
def facts (X : E → (J → K × K) → J → K × K) : List (Step K J T E) → Finset T → Kick.Now K J T → List K
  | [], _, _ => []
  | .act m :: l, used, z => facts X l used (m.run X z.1, z.2)
  | .look i k :: l, used, z =>
    if k ∈ used then facts X l used z else (z.1 i).1 :: facts X l (insert k used) (Kick.swapIn i k z)

def acts (X : E → (J → K × K) → J → K × K) : List (Act K J E) → (J → K × K) → J → K × K
  | [], z => z
  | m :: l, z => acts X l (m.run X z)

theorem acts_append (X : E → (J → K × K) → J → K × K) (l l' : List (Act K J E)) (z : J → K × K) :
    acts X (l ++ l') z = acts X l' (acts X l z) := by
  induction l generalizing z with
  | nil => rfl
  | cons m l ih => exact ih _

theorem facts_acts (X : E → (J → K × K) → J → K × K) (l : List (Act K J E)) (l' : List (Step K J T E)) (used : Finset T)
    (z : Kick.Now K J T) : facts X (l.map .act ++ l') used z = facts X l' used (acts X l z.1, z.2) := by
  induction l generalizing z with
  | nil => rfl
  | cons m l ih => exact ih _

/-- many shifts, one after the other -/
theorem acts_shifts {ι : Type*} (X : E → (J → K × K) → J → K × K) (w : ι → J) (s : ι → K × K) (l : List ι)
    (z : J → K × K) (i : J) : acts X (l.map fun j => .shift (w j) (s j)) z i
      = z i + (l.map fun j => if i = w j then s j else 0).sum := by
  induction l generalizing z with
  | nil => simp [acts]
  | cons j l ih =>
    rw [List.map_cons, acts, ih, List.map_cons, List.sum_cons, ← add_assoc]
    congr 1
    simp only [Act.run, Kick.shift]
    split_ifs <;> simp

theorem pick {ι A : Type*} [AddMonoid A] (w : ι → J) (s : ι → A) (l : List ι) (nd : l.Nodup)
    (inj : ∀ a ∈ l, ∀ b ∈ l, w a = w b → a = b) (j : ι) (hj : j ∈ l) :
    (l.map fun i => if w j = w i then s i else 0).sum = s j := by
  induction l with
  | nil => simp at hj
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    rw [List.map_cons, List.sum_cons]
    by_cases e : j = a
    · subst e
      rw [if_pos rfl, List.sum_eq_zero, add_zero]
      intro y hy
      obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hy
      exact if_neg fun f => nd.1 (by rw [inj j (by simp) i (by simp [hi]) f]; exact hi)
    · have hl : j ∈ l := by simpa [e] using hj
      rw [if_neg fun f => e (inj j hj a (by simp) f), zero_add]
      exact ih nd.2 (fun a ha b hb => inj a (by simp [ha]) b (by simp [hb])) hl

/-- the start: one record (cell `inl ()`) with both digits open, helpers with known `x0` and open partner digit, tokens with
open digits -/
def begin_ {H : Type*} (x0 : H → K) (o : Kick.Open K Unit H T) : Kick.Now K (Unit ⊕ H) T :=
  (Sum.elim o.1 fun h => (x0 h, o.2.1 h), o.2.2)

/-- **The limit falls:** one plan, one way to read its facts, and for EVERY start both digits of the record come out right. -/
def Opens {H : Type*} [DecidableEq H] (X : E → ((Unit ⊕ H) → K × K) → (Unit ⊕ H) → K × K) (T : Type*) [DecidableEq T]
    (x0 : H → K) : Prop :=
  ∃ (l : List (Step K (Unit ⊕ H) T E)) (read : List K → K × K),
    ∀ o : Kick.Open K Unit H T, read (facts X l ∅ (begin_ x0 o)) = o.1 ()

/-! ## Control: without the additional contact the limit stands -/
def toPlan : List (Step K J T Empty) → Kick.Plan K J T
  | [] => .stop
  | .act (.gate a b ne α β) :: l => .gate a b ne α β (toPlan l)
  | .act (.turn a) :: l => .turn a (toPlan l)
  | .act (.shift a c) :: l => .shift a c (toPlan l)
  | .look i k :: l => .shows i k fun _ => toPlan l

theorem same_facts (X : Empty → (J → K × K) → J → K × K) (l : List (Step K J T Empty)) (used : Finset T)
    (z : Kick.Now K J T) : facts X l used z = Kick.run (toPlan l) used z := by
  induction l generalizing used z with
  | nil => rfl
  | cons s l ih =>
    rcases s with (⟨a, b, ne, α, β⟩ | a | ⟨a, c⟩ | e) | ⟨i, k⟩
    · exact ih _ _
    · exact ih _ _
    · exact ih _ _
    · exact e.elim
    · simp only [facts, toPlan, Kick.run]
      split_ifs
      · simp [ih]
      · simp [ih]

/-- **Control, for every plan of KICK (it may react to all facts): never.** Any finite field, any number of helpers, tokens. -/
theorem pairing_never_opens [Finite K] {H : Type*} [Fintype H] [DecidableEq H] [Fintype T] (x0 : H → K)
    (t : Kick.Plan K (Unit ⊕ H) T) (read : List K → K × K) :
    ¬ ∀ o : Kick.Open K Unit H T, read (Kick.run t ∅ (begin_ x0 o)) = o.1 () := by
  intro all
  have st : ∀ o : Kick.Open K Unit H T, Kick.start LinearMap.id x0 o = begin_ x0 o := by
    intro o
    refine Prod.ext (funext fun j => ?_) rfl
    rcases j with u | h <;> simp [Kick.start, begin_, Kick.raw, Kick.val_ex, Kick.val_ep]
  let o0 : Kick.Open K Unit H T := (fun _ => 0, fun _ => 0, fun _ => 0)
  let h0 := Kick.run t ∅ (begin_ x0 o0)
  have k := Kick.kick_after_history (N := Unit) (H := H) (T := T) (K := K) LinearMap.id (fun _ _ => rfl) (fun _ => ⟨rfl, rfl⟩)
    x0 t h0 (fun _ => read h0)
  simp only [st] at k
  have e : {o : Kick.Open K Unit H T | Kick.run t ∅ (begin_ x0 o) = h0 ∧ o.1 = fun _ => read h0}
      = {o | Kick.run t ∅ (begin_ x0 o) = h0} := by
    ext o
    refine ⟨fun h => h.1, fun h => ⟨h, funext fun _ => ?_⟩⟩
    rw [← all o]; exact congrArg read h
  rw [e, Fintype.card_unit, pow_one] at k
  have pos : 0 < {o : Kick.Open K Unit H T | Kick.run t ∅ (begin_ x0 o) = h0}.ncard :=
    (Set.ncard_pos (Set.toFinite _)).2 ⟨o0, rfl⟩
  have two : 1 < Nat.card K := Finite.one_lt_card
  nlinarith

theorem pairing_keeps_limit [Finite K] {H : Type*} [Fintype H] [DecidableEq H] [Fintype T] (x0 : H → K)
    (X : Empty → ((Unit ⊕ H) → K × K) → (Unit ⊕ H) → K × K) : ¬ Opens X T x0 := by
  rintro ⟨l, read, all⟩
  exact pairing_never_opens x0 (toPlan l) read fun o => by rw [← same_facts X]; exact all o
end World

/-! ## 1. The three-cell contact, every prime `q` -/
section Three
variable {K J : Type*} [Field K] [DecidableEq J]

/-- **Three-cell contact** from `S = x_a x_b x_c`: every `x` stays, `p_i -= ∂S/∂x_i`. Acts only on three different cells. -/
def triple (e : J × J × J) (z : J → K × K) : J → K × K := fun i =>
  if e.1 ≠ e.2.1 ∧ e.1 ≠ e.2.2 ∧ e.2.1 ≠ e.2.2 then
    ((z i).1, (z i).2 - ((if i = e.1 then (z e.2.1).1 * (z e.2.2).1 else 0) + (if i = e.2.1 then (z e.1).1 * (z e.2.2).1 else 0)
      + (if i = e.2.2 then (z e.1).1 * (z e.2.1).1 else 0)))
  else z i

/-- `x_c += x_a x_b`, made of turns and one three-cell contact -/
def mul (a b c : J) : List (Act K J (J × J × J)) := [.turn c, .extra (a, b, c), .turn c, .turn c, .turn c]
/-- `x_c -= x_a x_b` -/
def unmul (a b c : J) : List (Act K J (J × J × J)) := [.turn c, .turn c, .turn c, .extra (a, b, c), .turn c]

theorem mul_eff {a b c : J} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (z : J → K × K) : acts triple (mul a b c) z = fun i =>
    if i = c then ((z c).1 + (z a).1 * (z b).1, (z c).2) else if i = a then ((z a).1, (z a).2 - (z c).2 * (z b).1)
    else if i = b then ((z b).1, (z b).2 - (z c).2 * (z a).1) else z i := by
  funext i
  by_cases h1 : i = c
  · subst h1; simp [acts, mul, Act.run, Kick.turn, triple, ab, ac, bc, ac.symm, bc.symm]; ring
  · by_cases h2 : i = a
    · subst h2; simp [acts, mul, Act.run, Kick.turn, triple, ab, ac, bc]; ring
    · by_cases h3 : i = b
      · subst h3; simp [acts, mul, Act.run, Kick.turn, triple, ab, ab.symm, ac, bc]; ring
      · simp [acts, mul, Act.run, Kick.turn, triple, ab, ac, bc, h1, h2, h3]

theorem unmul_eff {a b c : J} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (z : J → K × K) : acts triple (unmul a b c) z = fun i =>
    if i = c then ((z c).1 - (z a).1 * (z b).1, (z c).2) else if i = a then ((z a).1, (z a).2 + (z c).2 * (z b).1)
    else if i = b then ((z b).1, (z b).2 + (z c).2 * (z a).1) else z i := by
  funext i
  by_cases h1 : i = c
  · subst h1; simp [acts, unmul, Act.run, Kick.turn, triple, ab, ac, bc, ac.symm, bc.symm]
  · by_cases h2 : i = a
    · subst h2; simp [acts, unmul, Act.run, Kick.turn, triple, ab, ac, bc]; ring
    · by_cases h3 : i = b
      · subst h3; simp [acts, unmul, Act.run, Kick.turn, triple, ab, ab.symm, ac, bc]; ring
      · simp [acts, unmul, Act.run, Kick.turn, triple, ab, ac, bc, h1, h2, h3]

/-- the chain `w (j+1) += x_r * w j` for `j < m` -/
def up (r : J) (w : ℕ → J) : ℕ → List (Act K J (J × J × J))
  | 0 => []
  | m + 1 => up r w m ++ mul r (w m) (w (m + 1))
/-- the chain undone from `w m` downwards -/
def down (r : J) (w : ℕ → J) : ℕ → List (Act K J (J × J × J))
  | 0 => []
  | m + 1 => unmul r (w m) (w (m + 1)) ++ down r w m

variable (r : J) (w : ℕ → J) (n : ℕ) (hr : ∀ j ≤ n + 1, r ≠ w j) (hw : ∀ i ≤ n + 1, ∀ j ≤ n + 1, w i = w j → i = j)
include hr hw

theorem up_eff (x p : K) (c : ℕ → K) (z : J → K × K) (zr : z r = (x, p))
    (zw : ∀ j ≤ n + 1, z (w j) = (if j = 0 then 1 else 0, c j)) : ∀ m ≤ n + 1,
    acts triple (up r w m) z r = (x, p - ∑ j ∈ range m, c (j + 1) * x ^ j) ∧
    ∀ j ≤ n + 1, acts triple (up r w m) z (w j) = (if j ≤ m then x ^ j else 0, if j < m then c j - c (j + 1) * x else c j)
  | 0, _ => by
    refine ⟨by simp [up, acts, zr], fun j hj => ?_⟩
    rcases j with _ | j <;> simp [up, acts, zw _ hj]
  | m + 1, hm => by
    obtain ⟨h1, h2⟩ := up_eff x p c z zr zw m (by omega)
    have d1 := hr m (by omega)
    have d2 := hr (m + 1) hm
    have d3 : w m ≠ w (m + 1) := fun e => by have := hw _ (by omega) _ hm e; omega
    rw [up, acts_append, mul_eff d1 d2 d3]
    have a := h2 m (by omega)
    have b := h2 (m + 1) hm
    simp only [le_refl, if_true, lt_irrefl, if_false] at a
    simp only [show ¬ m + 1 ≤ m by omega, show ¬ m + 1 < m by omega, if_false] at b
    refine ⟨?_, fun j hj => ?_⟩
    · simp only [if_neg d2, if_true, h1, a, b, sum_range_succ]
      exact Prod.ext rfl (by simp; ring)
    · by_cases e1 : j = m + 1
      · subst e1
        simp only [if_true, a, b, h1, le_refl, lt_irrefl, if_false]
        exact Prod.ext (by simp [pow_succ']) rfl
      · have n1 : w j ≠ w (m + 1) := fun e => e1 (hw _ hj _ hm e)
        by_cases e2 : j = m
        · subst e2
          simp only [if_neg n1, if_neg (hr j hj).symm, if_true, a, b, h1, show j ≤ j + 1 by omega, show j < j + 1 by omega]
        · have n2 : w j ≠ w m := fun e => e2 (hw _ hj _ (by omega) e)
          simp only [if_neg n1, if_neg (hr j hj).symm, if_neg n2, h2 j hj]
          congr 1 <;> congr 1 <;> simp <;> omega

/-- undoing the chain -/
theorem down_eff (x p C : K) (c : ℕ → K) : ∀ (m d : ℕ) (_ : m + d = n) (z : J → K × K)
    (_ : z r = (x, p - ∑ j ∈ range m, c (j + 1) * x ^ j - (d + 1 : ℕ) * C * x ^ n))
    (_ : ∀ j ≤ m, (z (w j)).1 = x ^ j) (_ : ∀ j < m, (z (w j)).2 = c j - c (j + 1) * x)
    (_ : (z (w m)).2 = c m - C * x ^ (d + 1)),
    acts triple (down r w m) z r = (x, p - (n + 1 : ℕ) * C * x ^ n) ∧ acts triple (down r w m) z (w (n + 1)) = z (w (n + 1))
  | 0, d, hd, z, h1, _, _, _ => by
    have : d = n := by omega
    subst this
    exact ⟨by simpa [down, acts] using h1, rfl⟩
  | m + 1, d, hd, z, h1, h2, h3, h4 => by
    have d1 := hr m (by omega)
    have d2 := hr (m + 1) (by omega)
    have d3 : w m ≠ w (m + 1) := fun e => by have := hw _ (by omega) _ (by omega) e; omega
    have far : ∀ j ≤ n + 1, j ≠ m + 1 → w j ≠ w (m + 1) := fun j hj e f => e (hw _ hj _ (by omega) f)
    have far' : ∀ j ≤ n + 1, j ≠ m → w j ≠ w m := fun j hj e f => e (hw _ hj _ (by omega) f)
    have a1 := h2 m (by omega)
    rw [down, acts_append, unmul_eff d1 d2 d3]
    have k := down_eff x p C c m (d + 1) (by omega) (acts triple (unmul r (w m) (w (m + 1))) z)
    rw [unmul_eff d1 d2 d3] at k
    have k' := k ?_ ?_ ?_ ?_
    · refine ⟨k'.1, k'.2.trans ?_⟩
      simp only [if_neg (far (n + 1) le_rfl (by omega)), if_neg (hr (n + 1) le_rfl).symm,
        if_neg (far' (n + 1) le_rfl (by omega))]
    · simp only [if_neg d2, if_true, h1, h4, a1, sum_range_succ]
      refine Prod.ext rfl ?_
      have e : x ^ n = x ^ (d + 1) * x ^ m := by rw [← pow_add]; congr 1; omega
      simp only [e]; push_cast; ring
    · intro j hj
      simp only [if_neg (far j (by omega) (by omega)), if_neg (hr j (by omega)).symm]
      split_ifs with e
      · show (z (w m)).1 = x ^ j
        rw [← e]; exact h2 j (by omega)
      · exact h2 j (by omega)
    · intro j hj
      simp only [if_neg (far j (by omega) (by omega)), if_neg (hr j (by omega)).symm, if_neg (far' j (by omega) (by omega))]
      exact h3 j (by omega)
    · simp only [if_neg d3, if_neg d1.symm, if_true, h1, h4, h3 m (by omega)]
      ring

/-- after chain and undoing: the record is back except for `(n+1) C x^n` on its `p`; helper `w (n+1)` has `x^(n+1)` -/
theorem chain (x p : K) (c : ℕ → K) (z : J → K × K) (zr : z r = (x, p))
    (zw : ∀ j ≤ n + 1, z (w j) = (if j = 0 then 1 else 0, c j)) :
    acts triple (up r w (n + 1) ++ down r w n) z r = (x, p - (n + 1 : ℕ) * c (n + 1) * x ^ n) ∧
    (acts triple (up r w (n + 1) ++ down r w n) z (w (n + 1))).1 = x ^ (n + 1) := by
  obtain ⟨h1, h2⟩ := up_eff r w n hr hw x p c z zr zw (n + 1) le_rfl
  rw [acts_append]
  have k := down_eff r w n hr hw x p (c (n + 1)) c n 0 rfl (acts triple (up r w (n + 1)) z)
    (by rw [h1, sum_range_succ]; exact Prod.ext rfl (by simp; ring))
    (fun j hj => by rw [h2 j (by omega), if_pos (by omega)])
    (fun j hj => by rw [h2 j (by omega)]; exact if_pos (by omega))
    (by rw [h2 n (by omega), if_pos (by omega)]; simp)
  exact ⟨k.1, by rw [k.2, h2 (n + 1) le_rfl, if_pos le_rfl]⟩
end Three

/-- **Three-cell contact: the limit falls for every prime `q`.** At least `q+1` helpers of which only `x` is known (`x0`),
two fresh tokens. One fixed plan; its facts are exactly the record's two digits. -/
theorem triple_opens (q : ℕ) [Fact q.Prime] {H T : Type*} [DecidableEq H] [DecidableEq T] (w : ℕ → H)
    (hw : ∀ i ≤ q, ∀ j ≤ q, w i = w j → i = j) (k1 k2 : T) (hk : k1 ≠ k2) (x0 : H → ZMod q) :
    ∃ l : List (Step (ZMod q) (Unit ⊕ H) T ((Unit ⊕ H) × (Unit ⊕ H) × (Unit ⊕ H))), ∀ o : Kick.Open (ZMod q) Unit H T,
      facts triple l ∅ (begin_ x0 o) = [(o.1 ()).1, (o.1 ()).2] := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, by have := (Fact.out : q.Prime).pos; omega⟩
  let r : Unit ⊕ H := .inl ()
  let v : ℕ → Unit ⊕ H := fun j => .inr (w j)
  let prep : List (Act (ZMod (n + 1)) (Unit ⊕ H) ((Unit ⊕ H) × (Unit ⊕ H) × (Unit ⊕ H))) :=
    (List.range (n + 2)).map fun j => .shift (v j) ((if j = 0 then 1 else 0) - x0 (w j), 0)
  refine ⟨(prep ++ (up r v (n + 1) ++ down r v n)).map .act ++ [.look (v (n + 1)) k1, .act (.turn r), .look r k2], fun o => ?_⟩
  rw [facts_acts, acts_append]
  have hv : ∀ i ≤ n + 1, ∀ j ≤ n + 1, v i = v j → i = j := fun i hi j hj e => hw i hi j hj (Sum.inr_injective e)
  have hr : ∀ j ≤ n + 1, r ≠ v j := fun j _ => by simp [r, v]
  have pr : acts triple prep (begin_ x0 o).1 r = ((o.1 ()).1, (o.1 ()).2) := by
    simp only [prep]
    rw [acts_shifts]; simp [r, v, begin_]
  have pw : ∀ j ≤ n + 1, acts triple prep (begin_ x0 o).1 (v j) = (if j = 0 then 1 else 0, o.2.1 (w j)) := by
    intro j hj
    simp only [prep]
    rw [acts_shifts, pick v (fun i => ((if i = 0 then 1 else 0) - x0 (w i), (0 : ZMod (n + 1)))) _ List.nodup_range
      (fun a ha b hb => hv a (by simp at ha; omega) b (by simp at hb; omega)) j (by simp; omega)]
    simp [begin_, v]
  obtain ⟨a, b⟩ := chain r v n hr hv _ _ (fun j => o.2.1 (w j)) _ pr pw
  have ch : ((n + 1 : ℕ) : ZMod (n + 1)) = 0 := ZMod.natCast_self _
  rw [ch, zero_mul, zero_mul, sub_zero] at a
  rw [ZMod.pow_card] at b
  have ne : r ≠ v (n + 1) := hr _ le_rfl
  simp [facts, Act.run, Kick.turn, Kick.swapIn, ne, hk.symm, a, b]

theorem triple_opens' (q : ℕ) [Fact q.Prime] {H T : Type*} [DecidableEq H] [DecidableEq T] (w : ℕ → H)
    (hw : ∀ i ≤ q, ∀ j ≤ q, w i = w j → i = j) (k1 k2 : T) (hk : k1 ≠ k2) (x0 : H → ZMod q) :
    Opens (K := ZMod q) triple T x0 := by
  obtain ⟨l, hl⟩ := triple_opens q w hw k1 k2 hk x0
  exact ⟨l, fun f => (f.headD 0, f.tail.headD 0), fun o => by rw [hl o]; rfl⟩

/-! ## 2. A contact that only acts when its controls say so (`q = 2`) -/
section Guarded
variable {J : Type*} [DecidableEq J] {n : ℕ}

open Classical in
/-- **Guarded contact** from `S = f(x of the n controls) * x_a * x_b`, `f` ANY function of the controls: every `x` stays,
`p_i -= ∂S/∂x_i` (for a control: the difference of `f` between control 1 and control 0). Only on different cells. -/
noncomputable def guarded (f : (Fin n → ZMod 2) → ZMod 2) (e : (Fin n → J) × J × J) (z : J → ZMod 2 × ZMod 2) :
    J → ZMod 2 × ZMod 2 := fun i =>
  if Function.Injective e.1 ∧ (∀ j, e.1 j ≠ e.2.1 ∧ e.1 j ≠ e.2.2) ∧ e.2.1 ≠ e.2.2 then
    ((z i).1, (z i).2 - ((if i = e.2.1 then f (fun j => (z (e.1 j)).1) * (z e.2.2).1 else 0)
      + (if i = e.2.2 then f (fun j => (z (e.1 j)).1) * (z e.2.1).1 else 0)
      + ∑ j, if i = e.1 j then (f (Function.update (fun j => (z (e.1 j)).1) j 1)
          - f (Function.update (fun j => (z (e.1 j)).1) j 0)) * ((z e.2.1).1 * (z e.2.2).1) else 0))
  else z i

/-- a function of bits that isn't constant changes somewhere under ONE flip -/
theorem one_flip (f : (Fin n → ZMod 2) → ZMod 2) (u v : Fin n → ZMod 2) (h : f u ≠ f v) :
    ∃ (g : Fin n → ZMod 2) (i : Fin n), f (Function.update g i 1) ≠ f (Function.update g i 0) := by
  by_contra no
  push Not at no
  have any : ∀ (g : Fin n → ZMod 2) (i : Fin n) (a b : ZMod 2), f (Function.update g i a) = f (Function.update g i b) := by
    intro g i a b
    have := no g i
    fin_cases a <;> fin_cases b <;> first | rfl | exact this | exact this.symm
  have all : ∀ S : Finset (Fin n), f (S.piecewise u v) = f v := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp
    | insert i S _ ih =>
      rw [Finset.piecewise_insert, any _ i _ (S.piecewise u v i), Function.update_eq_self, ih]
  exact h (by simpa using all univ)

theorem say : ∀ (F : ZMod 2 → ZMod 2) (_ : F 1 ≠ F 0) (a : ZMod 2), F (a + F 0) = a := by decide

theorem say2 : ∀ (a b : ZMod 2) (_ : a ≠ b), a - b = 1 := by decide

/-- **Guards don't help.** For EVERY number `n` of controls and EVERY guard `f` that isn't constant the limit falls: one
fixed plan, `n + 1` helpers of which only `x` is known, three fresh tokens. -/
theorem guarded_opens (f : (Fin n → ZMod 2) → ZMod 2) (u v : Fin n → ZMod 2) (h : f u ≠ f v)
    {H T : Type*} [DecidableEq H] [DecidableEq T] (c : Fin n → H) (hc : Function.Injective c) (b : H) (hb : ∀ j, c j ≠ b)
    (k1 k2 k3 : T) (h12 : k1 ≠ k2) (h13 : k1 ≠ k3) (h23 : k2 ≠ k3) (x0 : H → ZMod 2) :
    Opens (K := ZMod 2) (guarded f) T x0 := by
  obtain ⟨g, i, flip⟩ := one_flip f u v h
  let r : Unit ⊕ H := .inl ()
  let B : Unit ⊕ H := .inr b
  let C : Fin n → Unit ⊕ H := fun j => .inr (c j)
  have rB : r ≠ B := by simp [r, B]
  have Cr : ∀ j, C j ≠ r := fun j => by simp [r, C]
  have CB : ∀ j, C j ≠ B := fun j => by simp [B, C, hb]
  have Ci : Function.Injective C := fun a a' e => hc (Sum.inr_injective e)
  let prep : List (Act (ZMod 2) (Unit ⊕ H) ((Fin n → Unit ⊕ H) × (Unit ⊕ H) × (Unit ⊕ H))) :=
    (List.finRange n).map fun j => .shift (C j) ((if j = i then 0 else g j) - x0 (c j), 0)
  let mid : List (Act (ZMod 2) (Unit ⊕ H) ((Fin n → Unit ⊕ H) × (Unit ⊕ H) × (Unit ⊕ H))) :=
    [.shift B (- x0 b, 0), .gate B r rB.symm 1 0, .turn (C i), .shift (C i) (f (Function.update g i 0), 0)]
  let last : List (Act (ZMod 2) (Unit ⊕ H) ((Fin n → Unit ⊕ H) × (Unit ⊕ H) × (Unit ⊕ H))) :=
    [.extra (C, r, B), .turn (C i), .turn r, .turn B]
  refine ⟨(prep ++ (mid ++ last)).map .act
    ++ [.look (C i) k1, .look r k2, .look B k3],
    fun l => (l.headD 0, l.tail.headD 0 + l.tail.tail.headD 0), fun o => ?_⟩
  rw [facts_acts, acts_append, acts_append]
  set z1 := acts (guarded f) prep (begin_ x0 o).1 with hz1
  have pr : z1 r = o.1 () := by
    rw [hz1, acts_shifts]; simp [r, C, begin_]
  have pB : z1 B = (x0 b, o.2.1 b) := by
    have : ∀ j, ¬ b = c j := fun j e => hb j e.symm
    rw [hz1, acts_shifts]; simp [B, C, begin_, this]
  have pC : ∀ j, z1 (C j) = (if j = i then 0 else g j, o.2.1 (c j)) := by
    intro j
    rw [hz1, acts_shifts, pick C (fun j => ((if j = i then 0 else g j) - x0 (c j), (0 : ZMod 2))) _ (List.nodup_finRange n)
      (fun a _ b _ e => Ci e) j (by simp)]
    simp [begin_, C]
  set z2 := acts (guarded f) mid z1 with hz2
  have qr : z2 r = ((o.1 ()).1, (o.1 ()).2 - o.2.1 b) := by
    rw [hz2]; simp [acts, mid, Act.run, Kick.shift, Kick.gate, Kick.turn, rB, (Cr i).symm, pr, pB]
  have qB : z2 B = ((o.1 ()).1, o.2.1 b) := by
    rw [hz2]; simp [acts, mid, Act.run, Kick.shift, Kick.gate, Kick.turn, rB, rB.symm, (CB i).symm, pr, pB, CharTwo.add_self_eq_zero]
  have qC : ∀ j, (z2 (C j)).1 = Function.update g i (o.2.1 (c i) + f (Function.update g i 0)) j := by
    intro j
    rw [hz2]
    by_cases e : j = i
    · subst e; simp [acts, mid, Act.run, Kick.shift, Kick.gate, Kick.turn, Cr, CB, pC]
    · have e' : C j ≠ C i := fun k => e (Ci k)
      simp [acts, mid, Act.run, Kick.shift, Kick.gate, Kick.turn, Cr, CB, pC, e, e']
  have qi : (z2 (C i)).2 = 0 := by
    rw [hz2]; simp [acts, mid, Act.run, Kick.shift, Kick.gate, Kick.turn, Cr, CB, pC]
  have vec : (fun j => (z2 (C j)).1) = Function.update g i (o.2.1 (c i) + f (Function.update g i 0)) := funext qC
  have val : f (Function.update g i (o.2.1 (c i) + f (Function.update g i 0))) = o.2.1 (c i) :=
    say (fun y => f (Function.update g i y)) flip _
  have dif : f (Function.update g i 1) - f (Function.update g i 0) = 1 := say2 _ _ flip
  have cond : Function.Injective C ∧ (∀ j, C j ≠ r ∧ C j ≠ B) ∧ r ≠ B := ⟨Ci, fun j => ⟨Cr j, CB j⟩, rB⟩
  have er : guarded f (C, r, B) z2 r = ((o.1 ()).1, (o.1 ()).2 - o.2.1 b - o.2.1 (c i) * (o.1 ()).1) := by
    simp only [guarded, if_pos cond, vec, val, qr, qB, if_true, if_neg rB]
    simp [fun j => (Cr j).symm]
  have eB : guarded f (C, r, B) z2 B = ((o.1 ()).1, o.2.1 b - o.2.1 (c i) * (o.1 ()).1) := by
    simp only [guarded, if_pos cond, vec, val, qr, qB, if_true, if_neg rB.symm]
    simp [fun j => (CB j).symm]
  have eC : (guarded f (C, r, B) z2 (C i)).2 = - ((o.1 ()).1 * (o.1 ()).1) := by
    have one : ∀ j, (C i = C j) ↔ i = j := fun j => ⟨fun e => Ci e, fun e => by rw [e]⟩
    simp only [guarded, if_pos cond, vec, qr, qB, if_neg (Cr i), if_neg (CB i), one, sum_ite_eq, mem_univ, if_true,
      Function.update_idem, dif, qi]
    ring
  simp only [last, acts, Act.run, facts, Kick.turn, Kick.swapIn, er, eB, eC, if_true, if_neg rB, if_neg rB.symm, if_neg (Cr i),
    if_neg (Cr i).symm, if_neg (CB i), if_neg (CB i).symm, notMem_empty, if_false, mem_insert, h12.symm, h13.symm, h23.symm, or_false,
    List.headD, List.tail]
  generalize o.1 () = y
  generalize o.2.1 b = β
  generalize o.2.1 (c i) = a
  revert y β a; decide

/-- "acts only if all controls are 1", any number `n ≥ 1` of controls -/
def allOne (v : Fin n → ZMod 2) : ZMod 2 := if ∀ j, v j = 1 then 1 else 0
/-- "acts only if all controls agree", any number `n ≥ 2` of controls -/
def allEqual (v : Fin n → ZMod 2) : ZMod 2 := if ∀ j k, v j = v k then 1 else 0

theorem copies_all_one (hn : 1 ≤ n) {H T : Type*} [DecidableEq H] [DecidableEq T] (c : Fin n → H)
    (hc : Function.Injective c) (b : H) (hb : ∀ j, c j ≠ b)
    (k1 k2 k3 : T) (h12 : k1 ≠ k2) (h13 : k1 ≠ k3) (h23 : k2 ≠ k3) (x0 : H → ZMod 2) :
    Opens (K := ZMod 2) (guarded (allOne (n := n))) T x0 :=
  guarded_opens _ (fun _ => 1) (fun _ => 0)
    (by
      unfold allOne
      rw [if_pos fun _ => rfl, if_neg fun h => zero_ne_one (h ⟨0, hn⟩)]
      exact one_ne_zero) c hc b hb k1 k2 k3 h12 h13 h23 x0

theorem copies_all_equal (hn : 2 ≤ n) {H T : Type*} [DecidableEq H] [DecidableEq T] (c : Fin n → H)
    (hc : Function.Injective c) (b : H) (hb : ∀ j, c j ≠ b)
    (k1 k2 k3 : T) (h12 : k1 ≠ k2) (h13 : k1 ≠ k3) (h23 : k2 ≠ k3) (x0 : H → ZMod 2) :
    Opens (K := ZMod 2) (guarded (allEqual (n := n))) T x0 :=
  guarded_opens _ (fun _ => 1) (fun j => if j = ⟨0, by omega⟩ then 1 else 0)
    (by
      have : ¬ ∀ j k : Fin n, (if j = ⟨0, by omega⟩ then (1 : ZMod 2) else 0) = if k = ⟨0, by omega⟩ then 1 else 0 :=
        fun h => absurd (h ⟨0, by omega⟩ ⟨1, by omega⟩) (by simp)
      simp [allEqual, this]) c hc b hb k1 k2 k3 h12 h13 h23 x0
end Guarded

/-- Side remark: ONE cell of bits is too small for a decision: each of the 24 rearrangements of its 4 states is affine. -/
theorem one_cell_no_decision : ∀ σ : Equiv.Perm (ZMod 2 × ZMod 2), ∃ a b c a' b' c' : ZMod 2, ∀ x p : ZMod 2,
    σ (x, p) = (a * x + b * p + c, a' * x + b' * p + c') := by decide +kernel

/-- **Both together, smallest world**: bits, one record, three helpers, two tokens: with KICK's contacts alone no plan, with
the three-cell contact added there is one. -/
theorem border_of_decision (x0 : Fin 3 → ZMod 2) :
    (∀ (t : Kick.Plan (ZMod 2) (Unit ⊕ Fin 3) (Fin 2)) (read : List (ZMod 2) → ZMod 2 × ZMod 2),
      ¬ ∀ o : Kick.Open (ZMod 2) Unit (Fin 3) (Fin 2), read (Kick.run t ∅ (begin_ x0 o)) = o.1 ()) ∧
    Opens (K := ZMod 2) triple (Fin 2) x0 :=
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  ⟨fun t read => pairing_never_opens x0 t read,
    triple_opens' 2 (fun j => Fin.ofNat 3 j) (by decide) 0 1 (by decide) x0⟩
end Exclude

#print axioms Exclude.triple_opens
#print axioms Exclude.guarded_opens
#print axioms Exclude.copies_all_one
#print axioms Exclude.copies_all_equal
#print axioms Exclude.pairing_never_opens
#print axioms Exclude.pairing_keeps_limit
#print axioms Exclude.border_of_decision
#print axioms Exclude.one_cell_no_decision
