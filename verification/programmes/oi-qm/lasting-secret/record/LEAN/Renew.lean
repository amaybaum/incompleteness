import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Logic.Equiv.Basic
import Mathlib.Logic.Equiv.Prod
import Mathlib.Logic.Equiv.Fintype
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Rat
set_option linter.unusedSectionVars false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false

/-! # Endless secrecy with a finite hidden part
Pictures `S`, shown digits `Z`, `c s z` = in how many of the `N` hidden cases picture `s` shows `z`.
An act changes the picture by a permutation. What stays the same or changes in a fixed way is given by
`before a z` (old digits) and `later a z'` (new digits): the machine must make them equal in every single case. -/
namespace Renew
open Finset
section general
variable {G S Z K V M M' : Type*} [Fintype Z] [DecidableEq Z] [DecidableEq K] [DecidableEq V] [Fintype M] [Fintype M']

/-- number of hidden cases in which `f` of the shown digits is `k` -/
def tot (f : Z → K) (w : Z → ℕ) (k : K) : ℕ := ∑ z, if f z = k then w z else 0

/-- a reading takes each `z` exactly `w z` times -/
def Reads (r : M → Z) (w : Z → ℕ) : Prop := ∀ z, (univ.filter fun m => r m = z).card = w z

theorem reading (w : Z → ℕ) (N : ℕ) (h : ∑ z, w z = N) : ∃ r : Fin N → Z, Reads r w := by
  have e : Fin N ≃ Σ z, Fin (w z) := Fintype.equivOfCardEq (by simp [h])
  refine ⟨fun m => (e m).1, fun z => ?_⟩
  rw [card_filter, e.sum_comp (fun p : Σ z, Fin (w z) => if p.1 = z then 1 else 0), Fintype.sum_sigma]
  exact (sum_eq_single z (fun b _ hb => by simp [hb]) (by simp)).trans (by simp)

theorem count (r : M → Z) (w : Z → ℕ) (h : Reads r w) (f : Z → K) (k : K) :
    (univ.filter fun m => f (r m) = k).card = tot f w k := by
  calc _ = ∑ m, ∑ z, if r m = z then (if f z = k then 1 else 0) else 0 := by rw [card_filter]; exact sum_congr rfl fun m _ => by simp
    _ = ∑ z, ∑ m, if r m = z then (if f z = k then 1 else 0) else 0 := sum_comm
    _ = tot f w k := by
      refine sum_congr rfl fun z _ => ?_
      rw [← h z, card_filter]; split_ifs <;> simp

/-- **One act, "exactly if".** Hidden cases can be matched one to one so that everything kept is kept in every single case,
exactly if the sums over the kept digits agree. -/
theorem match_iff (r r' : M → Z) (w w' : Z → ℕ) (h : Reads r w) (h' : Reads r' w') (f f' : Z → K) :
    (∃ σ : Equiv.Perm M, ∀ m, f' (r' (σ m)) = f (r m)) ↔ ∀ k, tot f w k = tot f' w' k := by
  classical
  constructor
  · rintro ⟨σ, hσ⟩ k
    rw [← count r w h, ← count r' w' h', card_filter, card_filter, ← Equiv.sum_comp σ fun m => if f' (r' m) = k then 1 else 0]
    simp only [hσ]
  · intro e
    have q : ∀ k, Nonempty ({m // f (r m) = k} ≃ {m // f' (r' m) = k}) := fun k =>
      ⟨Fintype.equivOfCardEq (by rw [Fintype.card_subtype, Fintype.card_subtype, count r w h, count r' w' h', e])⟩
    exact ⟨Equiv.ofFiberEquiv (f := fun m => f (r m)) (g := fun m => f' (r' m)) fun k => (q k).some,
      fun m => Equiv.ofFiberEquiv_map (f := fun m => f (r m)) (g := fun m => f' (r' m)) _ m⟩

/-- data of the claim -/
structure World (G S Z K : Type*) [Fintype Z] [DecidableEq Z] [DecidableEq K] where
  N : ℕ
  c : S → Z → ℕ
  sum : ∀ s, ∑ z, c s z = N
  g : G → Equiv.Perm S
  before : G → Z → K
  later : G → Z → K
  keep : ∀ a s k, tot (before a) (c s) k = tot (later a) (c (g a s)) k

/-- the hidden machine: states `(s, m)`, a fixed reading, one-to-one acts -/
structure Machine (W : World G S Z K) where
  look : S × Fin W.N → Z
  even : ∀ s, Reads (fun m => look (s, m)) (W.c s)
  F : G → Equiv.Perm (S × Fin W.N)
  pic : ∀ a p, (F a p).1 = W.g a p.1
  kept : ∀ a p, W.later a (look (F a p)) = W.before a (look p)

theorem machine_exists (W : World G S Z K) : Nonempty (Machine W) := by
  choose r hr using fun s => reading (W.c s) W.N (W.sum s)
  choose σ hσ using fun a s => (match_iff (r s) (r (W.g a s)) _ _ (hr s) (hr _) (W.before a) (W.later a)).2 (W.keep a s)
  exact ⟨⟨fun p => r p.1 p.2, hr, fun a => Equiv.prodShear (W.g a) (σ a), fun _ _ => rfl, fun a p => hσ a p.1 p.2⟩⟩

/-- picture after a list of acts -/
def pics (W : World G S Z K) : List G → S → S
  | [], s => s
  | a :: l, s => pics W l (W.g a s)
/-- hidden state after a list of acts -/
def run {W : World G S Z K} (H : Machine W) : List G → S × Fin W.N → S × Fin W.N
  | [], p => p
  | a :: l, p => run H l (H.F a p)

theorem run_pic {W : World G S Z K} (H : Machine W) (l : List G) (p) : (run H l p).1 = pics W l p.1 := by
  induction l generalizing p with
  | nil => rfl
  | cons a l ih => simp [run, pics, ih, H.pic]
theorem run_inj {W : World G S Z K} (H : Machine W) (l : List G) : Function.Injective (run H l) := by
  induction l with
  | nil => exact fun _ _ h => h
  | cons a l ih => exact fun p q h => (H.F a).injective (ih h)

/-- **Nothing is used up.** After ANY list of acts, over the `N` hidden cases, the shown digits come out exactly as the picture says. -/
theorem endless {W : World G S Z K} (H : Machine W) (l : List G) (s : S) : Reads (fun m => H.look (run H l (s, m))) (W.c (pics W l s)) := by
  intro z
  have e : ∀ m, run H l (s, m) = (pics W l s, (run H l (s, m)).2) := fun m => Prod.ext (run_pic H l (s, m)) rfl
  have inj : Function.Injective fun m => (run H l (s, m)).2 := fun m m' h =>
    (Prod.mk.inj (run_inj H l ((e m).trans ((congrArg (Prod.mk _) h).trans (e m').symm)))).2
  let τ := Equiv.ofBijective _ (Finite.injective_iff_bijective.1 inj)
  rw [← H.even (pics W l s) z, card_filter, card_filter, ← τ.sum_comp fun m => if H.look (pics W l s, m) = z then 1 else 0]
  exact sum_congr rfl fun m _ => by
    show (if H.look (run H l (s, m)) = z then 1 else 0) = if H.look (pics W l s, (run H l (s, m)).2) = z then 1 else 0
    rw [← e]

/-- one act doesn't change the counts of anything it keeps -/
theorem view_same (W : World G S Z K) (a : G) (v : Z → V) (h : K → V) (h1 : ∀ z, v z = h (W.before a z)) (h2 : ∀ z, v z = h (W.later a z))
    (s : S) (k : V) : tot v (W.c (W.g a s)) k = tot v (W.c s) k := by
  obtain ⟨H⟩ := machine_exists W
  have e := (match_iff _ _ _ _ (H.even s) (H.even (W.g a s)) (W.before a) (W.later a)).2 (W.keep a s)
  obtain ⟨σ, hσ⟩ := e
  exact ((match_iff _ _ _ _ (H.even s) (H.even (W.g a s)) v v).1 ⟨σ, fun m => (h2 _).trans ((congrArg h (hσ m)).trans (h1 _).symm)⟩ k).symm

/-- **No signals, any list, acts of both sides in any order.** `A` marks A's acts, `v` is what B sees.
Needed besides the condition on single acts: on pictures, A's and B's acts can be exchanged. -/
theorem no_signal (W : World G S Z K) (A : G → Bool) (v : Z → V)
    (one : ∀ a, A a = true → ∃ h : K → V, (∀ z, v z = h (W.before a z)) ∧ ∀ z, v z = h (W.later a z))
    (comm : ∀ a b, A a = true → A b = false → ∀ s, W.g a (W.g b s) = W.g b (W.g a s)) (l : List G) (s : S) (k : V) :
    tot v (W.c (pics W l s)) k = tot v (W.c (pics W (l.filter fun a => !A a) s)) k := by
  have past : ∀ a, A a = true → ∀ (l : List G) s, pics W (l.filter fun a => !A a) (W.g a s) = W.g a (pics W (l.filter fun a => !A a) s) := by
    intro a ha l; induction l with
    | nil => intro s; rfl
    | cons b l ih => intro s; cases hb : A b <;> simp [hb, pics, ih, ← comm a b ha]
  induction l generalizing s with
  | nil => rfl
  | cons a l ih =>
    cases ha : A a
    · simp [ha, pics, ih]
    · obtain ⟨h, h1, h2⟩ := one a ha
      simp only [pics, ih, ha, List.filter_cons, Bool.not_true, Bool.false_eq_true, if_false]
      rw [past a ha, view_same W a v h h1 h2]

/-- the same for the hidden machine: number of hidden cases in which B sees `k` -/
theorem no_signal_machine (W : World G S Z K) (H : Machine W) (A : G → Bool) (v : Z → V)
    (one : ∀ a, A a = true → ∃ h : K → V, (∀ z, v z = h (W.before a z)) ∧ ∀ z, v z = h (W.later a z))
    (comm : ∀ a b, A a = true → A b = false → ∀ s, W.g a (W.g b s) = W.g b (W.g a s)) (l l' : List G)
    (same : (l.filter fun a => !A a) = l'.filter fun a => !A a) (s : S) (k : V) :
    (univ.filter fun m => v (H.look (run H l (s, m))) = k).card = (univ.filter fun m => v (H.look (run H l' (s, m))) = k).card := by
  rw [count _ _ (endless H l s), count _ _ (endless H l' s), no_signal W A v one comm, no_signal W A v one comm l', same]
end general

/-! ## Control: without exchangeable acts the claim is false -/
/-- three pictures, one digit at B. A's act (`true`) exchanges pictures 0 and 1, which look alike; B's act exchanges 1 and 2. -/
def bad : World Bool (Fin 3) Bool Bool where
  N := 1
  c := fun s z => if (z = decide (s = 2)) then 1 else 0
  sum := by decide +kernel
  g := fun a => if a then Equiv.swap 0 1 else Equiv.swap 1 2
  before := fun a z => if a then z else false
  later := fun a z => if a then z else false
  keep := by decide +kernel
theorem control_order : tot id (bad.c (pics bad [true, false] 0)) true = 1 ∧ tot id (bad.c (pics bad [false] 0)) true = 0 := by decide +kernel

/-! ## Example with S = 4: turns and copying onto a note cell INSIDE the world, both sides -/
/-- one side: which question is set, and whether the note took the answer to question 0, to question 1 -/
abbrev Side := Bool × Bool × Bool
/-- the question to which the link answers -/
def q : Side → Bool
  | (x, false, false) => x
  | (_, true, false) => false
  | (_, false, true) => true
  | (x, true, true) => !x
/-- shown digits (cell, note) from link digit `e` and free digit `r` -/
def sh : Side → Bool → Bool → Bool × Bool
  | (_, false, false), e, _ => (e, false)
  | (x, true, false), e, r => (if x then r else e, e)
  | (x, false, true), e, r => (if x then e else r, e)
  | (_, true, true), e, r => (r, xor r e)
def turn (s : Side) : Side := (!s.1, s.2)
def copy : Side → Side
  | (x, k0, k1) => if x then (x, k0, !k1) else (x, !k0, k1)
abbrev Hid := Bool × Bool × Bool
abbrev Show := (Bool × Bool) × (Bool × Bool)
def rd (s : Side × Side) (m : Hid) : Show := (sh s.1 m.1 m.2.1, sh s.2 (xor m.1 (q s.1 && q s.2)) m.2.2)
/-- acts: (at A?, copy?) -/
def act (a : Bool × Bool) (s : Side × Side) : Side × Side :=
  let f := if a.2 then copy else turn
  if a.1 then (f s.1, s.2) else (s.1, f s.2)
theorem act_act : ∀ a s, act a (act a s) = s := by decide +kernel
/-- what an act fixes: a turn keeps all but its cell; copying adds the cell's digit to the note and keeps all else -/
def bef (a : Bool × Bool) (z : Show) : Show :=
  if a.1 then ((if a.2 then (z.1.1, xor z.1.2 z.1.1) else (false, z.1.2)), z.2) else (z.1, (if a.2 then (z.2.1, xor z.2.2 z.2.1) else (false, z.2.2)))
def lat (a : Bool × Bool) (z : Show) : Show :=
  if a.2 then z else if a.1 then ((false, z.1.2), z.2) else (z.1, (false, z.2.2))
/-- matching of the hidden digits; copying needs none -/
def mv (a : Bool × Bool) (s : Side × Side) (m : Hid) : Hid :=
  if a.2 then m else
    let d := (q s.1 && q s.2) != (q (act a s).1 && q (act a s).2)
    if a.1 then (xor m.1 d, xor m.2.1 (d && s.1.2.1 && s.1.2.2), m.2.2) else (m.1, m.2.1, xor m.2.2 (d && s.2.2.1 && s.2.2.2))
theorem mv_mv : ∀ a s m, mv a s (mv a s m) = m := by decide +kernel
theorem mv_keeps : ∀ a s m, lat a (rd (act a s) (mv a s m)) = bef a (rd s m) := by decide +kernel

def strong : World (Bool × Bool) (Side × Side) Show Show where
  N := 8
  c := fun s z => (univ.filter fun m => rd s m = z).card
  sum := fun s => by
    have := Finset.card_eq_sum_card_fiberwise (f := rd s) (s := univ) (t := univ) (fun _ _ => mem_univ _)
    rw [← this]; decide
  g := fun a => ⟨act a, act a, act_act a, act_act a⟩
  before := bef
  later := lat
  keep := fun a s => (match_iff (rd s) (rd (act a s)) _ _ (fun _ => rfl) (fun _ => rfl) (bef a) (lat a)).1
    ⟨⟨mv a s, mv a s, mv_mv a s, mv_mv a s⟩, mv_keeps a s⟩

/-- B's cell and note never show anything about A's acts, for every list of turns and copyings of both sides -/
theorem strong_secret_B (H : Machine strong) (l l' : List (Bool × Bool)) (same : (l.filter fun a => !a.1) = l'.filter fun a => !a.1) (s k) :
    (univ.filter fun m => (H.look (run H l (s, m))).2 = k).card = (univ.filter fun m => (H.look (run H l' (s, m))).2 = k).card :=
  no_signal_machine strong H Prod.fst Prod.snd (fun a ha => ⟨Prod.snd, by revert a; decide +kernel, by revert a; decide +kernel⟩)
    (show ∀ a b : Bool × Bool, a.1 = true → b.1 = false → ∀ s, act a (act b s) = act b (act a s) by decide +kernel) l l' same s k
/-- and the other way round -/
theorem strong_secret_A (H : Machine strong) (l l' : List (Bool × Bool)) (same : (l.filter fun a => !!a.1) = l'.filter fun a => !!a.1) (s k) :
    (univ.filter fun m => (H.look (run H l (s, m))).1 = k).card = (univ.filter fun m => (H.look (run H l' (s, m))).1 = k).card :=
  no_signal_machine strong H (fun a => !a.1) Prod.fst (fun a ha => ⟨Prod.fst, by revert a; decide +kernel, by revert a; decide +kernel⟩)
    (show ∀ a b : Bool × Bool, (!a.1) = true → (!b.1) = false → ∀ s, act a (act b s) = act b (act a s) by decide +kernel) l l' same s k

def sgn (b : Bool) : ℤ := if b then -1 else 1
def blank : Side × Side := ((false, false, false), (false, false, false))
/-- question set by turning once or not at all; then `more` -/
def plan (x y : Bool) (more : List (Bool × Bool)) : List (Bool × Bool) :=
  (if x then [(true, false)] else []) ++ (if y then [(false, false)] else []) ++ more
/-- 8 times Bell's value, read from cells (`f`,`h` pick the digits) after `plan` -/
def bell8 (f h : Show → Bool) (more : List (Bool × Bool)) : ℤ :=
  ∑ x, ∑ y, sgn (x && y) * ∑ z, (strong.c (pics strong (plan x y more) blank) z : ℤ) * (sgn (f z) * sgn (h z))
theorem strong_four : bell8 (fun z => z.1.1) (fun z => z.2.1) [] = 8 * 4 := by decide +kernel
/-- also from the notes, after both cells were copied and then turned again -/
theorem strong_four_notes : bell8 (fun z => z.1.2) (fun z => z.2.2) [(true, true), (false, true), (true, false), (false, false)] = 8 * 4 := by decide +kernel
/-- control: the digits aren't constant; each digit of B alone is even -/
theorem control_even : ∀ s, tot (fun z : Show => z.2.1) (strong.c s) true = 4 := by decide +kernel
end Renew
#print axioms Renew.match_iff
#print axioms Renew.machine_exists
#print axioms Renew.endless
#print axioms Renew.no_signal_machine
#print axioms Renew.control_order
#print axioms Renew.strong_secret_B
#print axioms Renew.strong_secret_A
#print axioms Renew.strong_four
#print axioms Renew.strong_four_notes
