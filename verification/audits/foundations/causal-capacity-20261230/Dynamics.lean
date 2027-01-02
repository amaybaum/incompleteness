import Capacity
import Closure

namespace CausalDynamics
open CausalCapacity CausalClosure
variable {X A : Type} (step : X → A → X) (read : X → Bool)

def observe (x : X) : List A → Bool
  | [] => read x
  | a::w => observe (step x a) w

def short (k : Nat) (x : X) (w : { w : List A // w.length < k }) : Bool :=
  observe step read x w.val

theorem agree {k : Nat} {x y : X} (e : short step read k x = short step read k y) :
    same step read k x y := by
  induction k generalizing x y with
  | zero => trivial
  | succ k ih =>
    exact ⟨congrFun e ⟨[], Nat.zero_lt_succ _⟩,
      fun a => ih (funext fun w => congrFun e ⟨a::w.val, Nat.succ_lt_succ w.property⟩)⟩

theorem bounded {k : Nat} (cap : Ceiling (short step read k) k) : Bound step read k := by
  obtain ⟨enc, out, ok⟩ := (criterion _ _).mp cap
  intro xs hp
  have h := List.pairwise_iff_getElem.mp hp
  apply fin_le (fun i => enc (xs.get i))
  intro i j eq
  have e := agree step read ((ok _).symm.trans ((congrArg out eq).trans (ok _)))
  apply Classical.byContradiction
  intro ne
  rcases Fin.lt_or_lt_of_ne ne with lt | gt
  · exact h i j i.isLt j.isLt lt e
  · exact h j i j.isLt i.isLt gt (rev step read e)

def Machine (k : Nat) : Prop :=
  ∃ (enc : X → Fin k) (out : Fin k → Bool) (next : Fin k → A → Fin k),
    (∀ x, out (enc x) = read x) ∧ (∀ x a, next (enc x) a = enc (step x a))

/-- A k-state deterministic factor exists iff no k+1 starts can be separated by
    at most k experiments, each with fewer than k actions before its binary read. -/
theorem test (k : Nat) : Ceiling (short step read k) k ↔ Machine step read k := by
  classical
  constructor
  · intro cap
    have b := bounded step read cap
    obtain ⟨code, out, ok⟩ := (criterion _ _).mp cap
    let existsCode (p : {w : List A // w.length < k} → Bool) := ∃ i, out i = p
    have hex (x : X) : existsCode (short step read k x) := ⟨code x, ok x⟩
    let enc := fun x => Classical.choose (hex x)
    have sound (x : X) : out (enc x) = short step read k x := Classical.choose_spec (hex x)
    have unique {x y : X} (e : short step read k x = short step read k y) : enc x = enc y := by
      unfold enc
      exact (show ∀ p q, p = q → ∀ (h : existsCode p) (g : existsCode q),
        Classical.choose h = Classical.choose g from fun p q he => by
          subst q
          exact fun _ _ => rfl) _ _ e _ _
    have consistent {x y : X} (e : enc x = enc y) : same step read (k+1) x y :=
      closes step read b x y (agree step read ((sound x).symm.trans ((congrArg out e).trans (sound y))))
    have toShort {n : Nat} {x y : X} (g : same step read n x y) :
        short step read n x = short step read n y := by
      induction n generalizing x y with
      | zero => exact funext fun w => False.elim (Nat.not_lt_zero _ w.property)
      | succ n ih =>
        funext ⟨w,hw⟩
        cases w with
        | nil => exact g.1
        | cons a w => exact congrFun (ih (g.2 a)) ⟨w, Nat.lt_of_succ_lt_succ hw⟩
    let R (i : Fin k) := ∃ x, enc x = i
    let get (i : Fin k) := if h : R i then read (Classical.choose h) else false
    let move (i : Fin k) (a : A) := if h : R i then enc (step (Classical.choose h) a) else i
    refine ⟨enc, get, move, ?_, ?_⟩
    · intro x
      have h : R (enc x) := ⟨x, rfl⟩
      unfold get
      rw [dite_eq_left h]
      exact (consistent (Classical.choose_spec h)).1
    · intro x a
      have h : R (enc x) := ⟨x, rfl⟩
      unfold move
      rw [dite_eq_left h]
      exact unique (toShort ((consistent (Classical.choose_spec h)).2 a))
  · rintro ⟨enc,out,next,rd,mv⟩
    apply (criterion _ _).mpr
    refine ⟨enc, short next out k, fun x => funext fun ⟨w,_⟩ => ?_⟩
    suffices ∀ (v : List A) (z : X), observe next out (enc z) v = observe step read z v from this w x
    intro v
    induction v with
    | nil => exact rd
    | cons a v ih => intro z; simp only [observe, mv, ih]

#print axioms test
end CausalDynamics

namespace CausalDynamics
open CausalCapacity
variable {X A : Type} (step : X → A → X) (read : X → Bool)

def times {Y : Type} (f : Y → Y) : Nat → Y → Y
  | 0, y => y
  | n+1, y => times f n (f y)

theorem split {Y : Type} (f : Y → Y) (m n : Nat) (y : Y) :
    times f (m+n) y = times f m (times f n y) := by
  induction n generalizing y with
  | zero => rfl
  | succ n ih => exact ih (f y)

def period : Nat → Nat
  | 0 => 1
  | k+1 => period k * (k+1)

theorem positive (k : Nat) : 0 < period k := by
  induction k with
  | zero => exact Nat.zero_lt_one
  | succ k ih => exact Nat.mul_pos ih (Nat.succ_pos k)

theorem divides {d k : Nat} (h : 0 < d) (le : d ≤ k) : d ∣ period k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [period]
    by_cases e : d = k+1
    · rw [e]; exact Nat.dvd_mul_left _ _
    exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

/-- Surjectivity is required only for the action being repeated. -/
theorem returnAll {k : Nat} (cap : Ceiling (short step read k) k) (a : A)
    (onto : Function.Surjective (fun x => step x a)) (x : X) :
    read (times (fun y => step y a) (period k) x) = read x := by
  classical
  obtain ⟨enc, out, next, rd, mv⟩ := (test step read k).mp cap
  let f := fun y => step y a
  let g := fun y => Classical.choose (onto y)
  let t := fun i => next i a
  have right (y : X) : f (g y) = y := Classical.choose_spec (onto y)
  have follow (m : Nat) (y : X) : times t m (enc y) = enc (times f m y) := by
    induction m generalizing y with
    | zero => rfl
    | succ m ih =>
      change times t m (next (enc y) a) = _
      rw [mv]
      exact ih (f y)
  have rewind (m : Nat) (y : X) : times f m (times g m y) = y := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [Nat.add_comm m 1, split g, Nat.add_comm 1 m]
      change times f m (f (g (times g m y))) = y
      rw [right, ih]
  let code := fun i : Fin (k+1) => enc (times g i.val x)
  have coll : ∃ i j : Fin (k+1), i < j ∧ code i = code j := by
    apply Classical.byContradiction
    intro h
    have inj : Function.Injective code := by
      intro i j eq
      apply Classical.byContradiction
      intro ne
      rcases Fin.lt_or_lt_of_ne ne with lt | gt
      · exact h ⟨i,j,lt,eq⟩
      · exact h ⟨j,i,gt,eq.symm⟩
    have := fin_le code inj
    omega
  obtain ⟨i,j,lt,eq⟩ := coll
  let d := j.val - i.val
  have loop : times t d (enc x) = enc x := by
    have e := congrArg (times t j.val) eq
    change times t j.val (enc (times g i.val x)) = times t j.val (enc (times g j.val x)) at e
    rw [follow _ (times g j.val x), rewind] at e
    rw [show j.val = d + i.val by omega, split, follow, rewind] at e
    exact e
  have many (n : Nat) : times t (d*n) (enc x) = enc x := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Nat.mul_succ, split, loop, ih]
  obtain ⟨m,hm⟩ := divides (d := d) (k := k) (by omega) (by omega)
  have e := many m
  rw [← hm, follow] at e
  exact (rd _).symm.trans ((congrArg out e).trans (rd _))

#print axioms positive
#print axioms returnAll
end CausalDynamics
