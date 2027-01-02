import Log
/-! EX against E2's `Log.lean` (core Lean). What is missing there: an honest clock, the law of the throw, a second reader, a theory with S = 4; and the trade-off for a way at 60°. -/
open Logs
namespace Clock
/-- E2's tick is the number of ALL acts so far. So A's contents after meeting B depend on whether somebody, far away, has looked at M: a far influence in the sense of "own contents". -/
theorem leak : con Model.who [.C] 0 0 = some .C ∧ con Model.who [.C, .look false] 0 0 = none := by decide
variable {A S V : Type}
/-- Repair: a schedule with empty ticks (`none`). -/
def who' (who : A → List Nat) : Option A → List Nat | none => [] | some a => who a
def act' (act : A → S → S) : Option A → S → S | none => id | some a => act a
def plain' (plain : A → Prop) : Option A → Prop | none => True | some a => plain a
/-- With empty ticks nothing leaks: an act that body i hasn't heard of may be replaced by an empty tick; the contents of i are the same. -/
theorem unheard (who : A → List Nat) (a : A) (h : List (Option A)) : ∀ (g : List (Option A)) (i : Nat),
    con (who' who) (g ++ some a :: h) i h.length = none → con (who' who) (g ++ some a :: h) i = con (who' who) (g ++ none :: h) i := by
  intro g; induction g with
  | nil =>
    intro i e; change step (who' who) h.length (some a) (con (who' who) h) i h.length = none at e
    change step (who' who) h.length (some a) (con (who' who) h) i = step (who' who) h.length none (con (who' who) h) i
    have q : i ∉ who' who (some a) := by intro q; simp [step, q] at e
    rw [(own (who' who) _ _ _ (con (who' who) h) i).1 q, (own (who' who) _ none _ (con (who' who) h) i).1 (by simp [who'])]
  | cons b g ih =>
    intro i e
    have len : (g ++ some a :: h).length = (g ++ none :: h).length := by simp
    show step (who' who) (g ++ some a :: h).length b (con (who' who) (g ++ some a :: h)) i = step (who' who) (g ++ none :: h).length b (con (who' who) (g ++ none :: h)) i
    rw [len]
    by_cases q : i ∈ who' who b
    · refine (own (who' who) _ b _ _ i).2 q (fun k hk => ih k ?_)
      simp only [List.cons_append, con, step, q, ite_true] at e
      rw [ite_eq_right (by simp; omega)] at e
      exact joined_none.1 e k hk
    · rw [(own (who' who) _ b _ (con (who' who) (g ++ none :: h)) i).1 q, (own (who' who) _ b (con (who' who) (g ++ none :: h)) (con (who' who) (g ++ none :: h)) i).1 q]
      simp only [List.cons_append, con, step, q, ite_false] at e; exact ih i e
/-- and E2's theorem holds on every such schedule -/
theorem observer' (who : A → List Nat) (act : A → S → S) (plain : A → Prop) (w : S → V)
    (swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s))
    (keeps : ∀ b, plain b → ∀ s, w (act b s) = w s) (s₀ : S) (h : List (Option A)) (i : Nat) (asks : ∀ a, some a ∈ h → ¬ plain a → i ∈ who a) :
    w (run (act' act) h s₀) = w (read (act' act) (con (who' who) h i) h.length s₀) := by
  refine one_observer (who' who) (act' act) (plain' plain) w ?_ ?_ s₀ h i ?_
  · intro a b pb d s; cases a <;> cases b <;> simp only [act', id]; exact swap _ _ pb d s
  · intro b pb s; cases b <;> simp only [act', id]; exact keeps _ pb s
  · intro a m pa; cases a with
    | none => exact absurd trivial pa
    | some a => exact asks a m pa
end Clock

namespace Throw
variable {A S V : Type}
/-- **The law of the throw.** A question a is put. Those who meet join their logs and compute two weights from them: before the answer, and with the answer a.
Both are the true weights, if every earlier noted answer is known to one of those who meet. So a die thrown with their quotient gives the joint counts. -/
theorem throw (who : A → List Nat) (act : A → S → S) (plain : A → Prop) (w : S → V)
    (swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s))
    (keeps : ∀ b, plain b → ∀ s, w (act b s) = w s) (s₀ : S) (h : List A) (a : A)
    (known : ∀ t b, at_ h t = some b → ¬ plain b → ∃ k ∈ who a, con who h k t ≠ none) :
    let L := joined (who a) (con who h)
    w (run act h s₀) = w (read act L h.length s₀) ∧ w (act a (run act h s₀)) = w (act a (read act L h.length s₀)) :=
  ⟨from_logs who act plain swap s₀ h (who a) w (fun b pb _ s => keeps b pb s) known,
   from_logs who act plain swap s₀ h (who a) (fun s => w (act a s)) (fun b pb d s => by show w (act a (act b s)) = _; rw [swap a b pb d]; exact keeps b pb _) known⟩
open Model
/-- in E2's model the two chances of every question add up to 1 (16 = the factor of a noted answer), and no weight is negative -/
theorem full (u : St) : 16 * w u = w (act (.int false) u) + w (act (.int true) u) ∧ 16 * w u = w (act (.way false) u) + w (act (.way true) u) ∧
    16 * w u = w (act (.look false) u) + w (act (.look true) u) ∧ 16 * w u = w (act (.right false) u) + w (act (.right true) u) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [act, w] <;> grind
theorem nonneg (u : St) : 0 ≤ w u := by
  have sq : ∀ z : Int, 0 ≤ z * z := fun z => by rcases Int.le_total 0 z with h | h
                                                · exact Int.mul_nonneg h h
                                                · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have a := sq (u false false false); have b := sq (u false false true); have c := sq (u false true false); have d := sq (u false true true)
  have e := sq (u true false false); have f := sq (u true false true); have g := sq (u true true false); have h := sq (u true true true)
  unfold w; omega
/-- a copy that is later asked at right angles, the answer being ignored, still divides: "never touched" is more than needed -/
theorem asked_after (h : List Act) (f : free h) :
    w (act (.right false) (run act h (run act [.K, .C] s₀))) + w (act (.right true) (run act h (run act [.K, .C] s₀)))
      = w (run act h (act (.way false) (run act [.C] s₀))) + w (run act h (act (.way true) (run act [.C] s₀))) := by
  rw [← (full _).2.2.2, copy_divides h f]
end Throw

/-! ## The second reader, in E2's own model: O (3) asks A, O' (4) asks M -/
namespace Two
open Model
def who2 : Act → List Nat | .look _ => [2,4] | .right _ => [2,4] | a => who a
/-- neither reader has heard of the other's question, in either order, for all four pairs -/
theorem apart : ∀ f ∈ [Act.int, Act.way], ∀ g ∈ [Act.look, Act.right], ∀ x y : Bool,
    con who2 [f x, g y, .C, .K, .C] 3 3 = none ∧ con who2 [f x, g y, .C, .K, .C] 4 4 = none ∧ con who2 [g y, f x, .C, .K, .C] 4 3 = none ∧ con who2 [g y, f x, .C, .K, .C] 3 4 = none := by decide
def sg (x : Bool) : Int := if x then -1 else 1
/-- each reader's die is thrown from the log at hand (weights of 64 each, products of 4096) -/
def own2 (f g : Bool → Act) : Int :=
  ([false, true].map fun x => ([false, true].map fun y => sg x * sg y * w (read act (con who2 [f x, g y, .C, .K, .C] 3) 5 s₀) * w (read act (con who2 [f x, g y, .C, .K, .C] 4) 5 s₀)).sum).sum
/-- the same world of logs: with ONE reader S = 9/4 (`Model.observer`, `eraser`); with two readers and a die each S = 1/4 + 1/8 + 0 − 0 = 3/8 -/
theorem three_eighths : own2 .way .look = 1024 ∧ own2 .int .look = 512 ∧ own2 .int .right = 0 ∧ own2 .way .right = 0 := by decide
end Two

/-! ## "S = 4 included": an example, which E2 doesn't give -/
namespace Box
inductive Act | turn (side : Bool) | ask (side x a : Bool) deriving DecidableEq
structure St where (fa fb : Bool) (ra rb : Option (Bool × Bool))
def who : Act → List Nat | .turn s => [if s then 1 else 0] | .ask s _ _ => [if s then 1 else 0, 2]
def act : Act → St → St
  | .turn false, u => { u with fa := !u.fa } | .turn true, u => { u with fb := !u.fb }
  | .ask false x a, u => { u with ra := some (x, xor a u.fa) } | .ask true y b, u => { u with rb := some (y, xor b u.fb) }
def plain : Act → Prop | .turn _ => True | _ => False
/-- doubled at every noted answer; both asked once: a ⊕ b = xy for sure -/
def w (u : St) : Nat := match u.ra, u.rb with | some (x, a), some (y, b) => if xor a b = (x && y) then 2 else 0 | _, _ => 1
theorem observer (h : List Act) (s : St) : w (run act h s) = w (read act (con who h 2) h.length s) :=
  one_observer who act plain w (by
    intro a b pb d s; cases b <;> simp only [plain] at pb; rename_i q; cases a with
      | turn p => cases p <;> cases q <;> first | rfl | (simp [who] at d)
      | ask p x c => cases p <;> cases q <;> first | (simp [who] at d; done) | rfl)
    (by intro b pb s; cases b <;> simp only [plain] at pb; rename_i q; cases q <;> rfl) s h 2 (by intro a _ pa; cases a <;> simp [plain, who] at pa ⊢)
theorem four : ∀ x y a b : Bool, w (run act [.ask true y b, .ask false x a] ⟨false, false, none, none⟩) = if xor a b = (x && y) then 2 else 0 := by decide
end Box

/-! ## Record against return, for a way that is NOT at right angles to the old question -/
namespace Slant
/-- E2's own row "partial record kept, overlap 3/5": old answer 17/20, so E2's V (average of s·x) is 7/10; D = 4/5. V² + D² = 113/100. -/
theorem row : (2 * (17/20 : Rat) - 1) * (2 * (17/20) - 1) + (4/5) * (4/5) = 113/100 ∧ (113/100 : Rat) > 1 := by constructor <;> grind
/-- What remains. c: cosine, t: sine² of the angle (60°: ½, ¾). In each group the body has the way average z and the average √t·y at right angles to it, inside the disc: t·y² + z² ≤ 1;
its old-question average is c·z + t·y. `a i` = ±1 is the start, `m i` = ±1 the note. If the way average comes back unchanged (Σ q a z = c), the old answer comes back with average c² + t·V, and t·V² + D² ≤ 1. -/
theorem slanted (c t : Rat) (q y z a m : Fin 4 → Rat) (q0 : ∀ i, 0 ≤ q i) (q1 : q 0 + q 1 + q 2 + q 3 = 1) (a1 : ∀ i, a i * a i = 1) (m1 : ∀ i, m i * m i = 1)
    (disc : ∀ i, t * (y i * y i) + z i * z i ≤ 1) (t0 : 0 ≤ t)
    (back : q 0 * (a 0 * z 0) + q 1 * (a 1 * z 1) + q 2 * (a 2 * z 2) + q 3 * (a 3 * z 3) = c) :
    let V := q 0 * (a 0 * y 0) + q 1 * (a 1 * y 1) + q 2 * (a 2 * y 2) + q 3 * (a 3 * y 3)
    let D := q 0 * (m 0 * z 0) + q 1 * (m 1 * z 1) + q 2 * (m 2 * z 2) + q 3 * (m 3 * z 3)
    (q 0 * (a 0 * (c * z 0 + t * y 0)) + q 1 * (a 1 * (c * z 1 + t * y 1)) + q 2 * (a 2 * (c * z 2 + t * y 2)) + q 3 * (a 3 * (c * z 3 + t * y 3)) = c * c + t * V) ∧ t * (V * V) + D * D ≤ 1 := by
  intro V D
  refine ⟨by grind, ?_⟩
  have sq : ∀ r : Rat, 0 ≤ r * r := fun r => by
    rcases Rat.le_total (a := 0) (b := r) with h | h
    · exact Rat.mul_nonneg h h
    · have := Rat.mul_nonneg (show 0 ≤ -r by grind) (show 0 ≤ -r by grind); grind
  have g : ∀ i, 2 * (t * (V * (a i * y i)) + D * (m i * z i)) ≤ t * (V * V) + D * D + 1 := by
    intro i
    have p := Rat.mul_nonneg t0 (sq (V - a i * y i)); have r := sq (D - m i * z i); have d := disc i
    have e1 : (a i * y i) * (a i * y i) = y i * y i := by have := a1 i; grind
    have e2 : (m i * z i) * (m i * z i) = z i * z i := by have := m1 i; grind
    have e3 : (V - a i * y i) * (V - a i * y i) = V * V - 2 * (V * (a i * y i)) + y i * y i := by rw [← e1]; grind
    have e4 : (D - m i * z i) * (D - m i * z i) = D * D - 2 * (D * (m i * z i)) + z i * z i := by rw [← e2]; grind
    rw [e3] at p; rw [e4] at r
    have e5 : t * (V * V - 2 * (V * (a i * y i)) + y i * y i) = t * (V * V) - 2 * (t * (V * (a i * y i))) + t * (y i * y i) := by grind
    rw [e5] at p
    grind
  have k := fun i => Rat.mul_le_mul_of_nonneg_left (g i) (q0 i)
  have k0 := k 0; have k1 := k 1; have k2 := k 2; have k3 := k 3
  have s : 2 * (t * (V * V) + D * D) ≤ (q 0 + q 1 + q 2 + q 3) * (t * (V * V) + D * D + 1) := by grind
  rw [q1] at s; grind
end Slant

/-! ## Three ways with marks that really tell the way, own contents, third-order term ½ -/
namespace Key
set_option maxRecDepth 4000
/-- the body goes one way g; each way has a bit, their sum is even. A mark on way i notes whether the body came by and replaces the bit of way i by a coin. Yes = even sum. Counts out of 96. -/
def runs : List (Nat × Nat) := (List.range 3).flatMap fun g => (List.range 32).map fun n => (g, n)
def yes (mark : Fin 3 → Bool) (n : Nat) : Bool := let a := n.testBit 0; let b := n.testBit 1
  !(xor (xor (if mark 0 then n.testBit 2 else a) (if mark 1 then n.testBit 3 else b)) (if mark 2 then n.testBit 4 else xor a b))
def count (mark : Fin 3 → Bool) (p : Nat → Bool) : Nat := runs.countP fun (g, n) => p g && yes mark n
/-- open 1; way i marked ½ (and mark i fires in ⅓ of the runs, with yes in half of them); all marked ½: 1 − 3/2 + 1 = ½ -/
theorem third : count (fun _ => false) (fun _ => true) = 96 ∧ (∀ i, count (fun j => j == i) (fun _ => true) = 48) ∧ count (fun _ => true) (fun _ => true) = 48 ∧
    (∀ i : Fin 3, count (fun j => j == i) (fun g => g == i.val) = 16) := by decide
end Key
#print axioms Clock.leak
#print axioms Clock.unheard
#print axioms Clock.observer'
#print axioms Throw.throw
#print axioms Throw.full
#print axioms Throw.nonneg
#print axioms Throw.asked_after
#print axioms Two.apart
#print axioms Two.three_eighths
#print axioms Box.observer
#print axioms Box.four
#print axioms Slant.slanted
#print axioms Key.third
