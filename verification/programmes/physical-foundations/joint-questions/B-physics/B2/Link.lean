/-! THE FAR LINK: what the four ways out of Bell's theorem cost in one run, and what silence needs.  Core Lean; finite checks by `decide`. -/
namespace Link
/-- value of a run for the four setting pairs: answers a x, b x y (b may depend on the far setting x) -/
def sg (b : Bool) : Int := if b then -1 else 1
def run (a : Bool → Bool) (b : Bool → Bool → Bool) : Int :=
  sg (a false) * sg (b false false) + sg (a false) * sg (b false true) + sg (a true) * sg (b true false) - sg (a true) * sg (b true true)
def fn (u v : Bool) : Bool → Bool := fun x => if x then v else u
/-- 1. *Order.*  Hidden state s (all digits included).  A and B are the two contacts; each gives an answer and a new state. -/
structure Two (S : Type) where
  A : S → Bool → Bool × S
  B : S → Bool → Bool × S
/-- in every single run the results don't show which contact came first -/
def NoOrder {S} (T : Two S) : Prop := ∀ s x y,
  ((T.A s x).1, (T.B (T.A s x).2 y).1) = ((T.A (T.B s y).2 x).1, (T.B s y).1)
theorem run_local : ∀ a0 a1 b0 b1 : Bool, run (fn a0 a1) (fun _ => fn b0 b1) ≤ 2 := by decide
/-- **No order at the level of the digits: at most 2 in every run**, far influence or not.  So S > 2 needs runs in which the order decides the results. -/
theorem no_order_bound {S} (T : Two S) (h : NoOrder T) (s : S) :
    run (fun x => (T.A s x).1) (fun x y => (T.B (T.A s x).2 y).1) ≤ 2 := by
  have e : ∀ x y, (T.B (T.A s x).2 y).1 = (T.B s y).1 := fun x y => congrArg Prod.snd (h s x y)
  have g := run_local (T.A s false).1 (T.A s true).1 (T.B s false).1 (T.B s true).1
  simp only [run, e]; simpa [run, fn] using g
/-- 2. *Reach.*  A run is worth more than 2 only if some answer of B changes with A's setting.  So the share of such runs is at least (S - 2)/2. -/
theorem reach : ∀ a0 a1 p q r t : Bool, run (fn a0 a1) (fun x => if x then fn r t else fn p q) ≤ (if p = r ∧ q = t then 2 else 4) := by decide
/-- 3. *Dropped runs.*  Answers 1, -1, or 0 for "not counted", fixed by the own setting: still at most 2, lost runs included.  If every setting pair keeps a share k: S k ≤ 2. -/
def v (i : Fin 3) : Int := (i.val : Int) - 1
theorem dropped : ∀ a0 a1 b0 b1 : Fin 3, v a0 * v b0 + v a0 * v b1 + v a1 * v b0 - v a1 * v b1 ≤ 2 := by decide
/-- 4. *Doubled laboratories.*  Shared bit l.  Asked x, laboratory A goes on as two: one with answer false, one with true.  Likewise B.  Nothing far is used.
A carries (x, answer), B (y, answer); when two of them come together they go to the one they fit. -/
def fits (x a y b : Bool) : Bool := (a ^^ b) == (x && y)
/-- every life of A meets exactly one life of B, and the other way round, for all settings; every life is counted; each pair of meeting lives has the S = 4 rule -/
theorem lives : ∀ x y : Bool, (∀ a, ∃ b, fits x a y b = true ∧ ∀ b', fits x a y b' = true → b' = b) ∧
    (∀ b, ∃ a, fits x a y b = true ∧ ∀ a', fits x a' y b = true → a' = a) := by decide
/-- 5. *One contact sees nothing, two do.*  A near carrier is open with a hidden bit u, or settled at v.  A far act turns u over.
Asking an open carrier shows the fair digit d and settles it at u xor d; asking a settled one shows v. -/
inductive C | op (u : Bool) | se (v : Bool) deriving DecidableEq
def far : C → C | .op u => .op (!u) | .se v => .se v
def ask : C → Bool → Bool × C | .op u, d => (d, .se (u ^^ d)) | .se v, _ => (v, .se v)
def cnt (f : Bool → Bool) : Nat := (f false).toNat + (f true).toNat
theorem one_contact_blind : ∀ (s : C) (b : Bool), cnt (fun d => (ask (far s) d).1 == b) = cnt (fun d => (ask s d).1 == b) := by
  intro s b; cases s <;> rename_i u <;> cases u <;> cases b <;> decide
/-- two contacts in a row: the two answers agree or differ according to u, hence according to the far act, with certainty -/
def two (s : C) (d e : Bool) : Bool := (ask s d).1 ^^ (ask (ask s d).2 e).1
theorem two_contacts_see : ∀ d e, two (.op false) d e = false ∧ two (far (.op false)) d e = true := by decide
#print axioms no_order_bound
#print axioms reach
#print axioms dropped
#print axioms lives
#print axioms one_contact_blind
#print axioms two_contacts_see
end Link
