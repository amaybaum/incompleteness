import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Rat
/-!
Silence of a parted world for every finite plan.  State s; a near question q gives answer b with chance c s q b and leaves n s q b.
A far move m has up to two outcomes with weights w m s a and states t m s a (a question, or an act with one outcome).
-/
namespace Parted
structure Law (S N F : Type) where
  c : S → N → Bool → ℚ
  n : S → N → Bool → S
  w : F → S → Bool → ℚ
  t : F → S → Bool → S
  one : ∀ m s, w m s false + w m s true = 1
  /-- far move and near question can be exchanged, outcome by outcome -/
  ex : ∀ m s q a b, w m s a * c (t m s a) q b = c s q b * w m (n s q b) a
  st : ∀ m s q a b, w m s a * c (t m s a) q b ≠ 0 → n (t m s a) q b = t m (n s q b) a
variable {S N F : Type} (L : Law S N F)
/-- a plan: next move chosen by one's own earlier outcomes -/
inductive Plan (X : Type) | stop | go (q : X) (f : Bool → Plan X)
/-- chance that the near record is r when nothing happens far away -/
def alone : S → Plan N → List Bool → ℚ
  | _, .stop, [] => 1
  | s, .go q f, b :: r => L.c s q b * alone (L.n s q b) (f b) r
  | _, _, _ => 0
/-- the same with a far plan; the schedule says whose turn it is (true = far).  When the schedule is over the near plan is finished. -/
def both : List Bool → S → Plan F → Plan N → List Bool → ℚ
  | [], s, _, B, r => alone L s B r
  | true :: l, s, A, B, r => match A with
    | .stop => both l s .stop B r
    | .go m g => L.w m s false * both l (L.t m s false) (g false) B r + L.w m s true * both l (L.t m s true) (g true) B r
  | false :: l, s, A, B, r => match B, r with
    | .stop, [] => 1
    | .go q f, b :: r => L.c s q b * both l (L.n s q b) A (f b) r
    | _, _ => 0
/-- one far move changes nothing -/
theorem one_move (m : F) (B : Plan N) : ∀ (s : S) (r : List Bool),
    L.w m s false * alone L (L.t m s false) B r + L.w m s true * alone L (L.t m s true) B r = alone L s B r := by
  induction B with
  | stop => intro s r; cases r with
    | nil => show L.w m s false * 1 + L.w m s true * 1 = 1; rw [mul_one, mul_one]; exact L.one m s
    | cons b r => show L.w m s false * 0 + L.w m s true * 0 = 0; ring
  | go q f ih => intro s r; cases r with
    | nil => show L.w m s false * 0 + L.w m s true * 0 = 0; ring
    | cons b r =>
      have key : ∀ a, L.w m s a * (L.c (L.t m s a) q b * alone L (L.n (L.t m s a) q b) (f b) r) =
          L.c s q b * (L.w m (L.n s q b) a * alone L (L.t m (L.n s q b) a) (f b) r) := by
        intro a
        by_cases z : L.w m s a * L.c (L.t m s a) q b = 0
        · have z' := L.ex m s q a b; rw [z] at z'
          rw [← mul_assoc, z, ← mul_assoc, ← z', zero_mul, zero_mul]
        · rw [L.st m s q a b z, ← mul_assoc, L.ex, mul_assoc]
      show L.w m s false * (L.c (L.t m s false) q b * alone L (L.n (L.t m s false) q b) (f b) r) +
        L.w m s true * (L.c (L.t m s true) q b * alone L (L.n (L.t m s true) q b) (f b) r) = L.c s q b * alone L (L.n s q b) (f b) r
      rw [key, key, ← mul_add, ih b (L.n s q b) r]
/-- **Silence for every finite plan.**  Whatever the far side does, at whatever times, choosing by its own outcomes, the near record has the same law. -/
theorem silent (l : List Bool) : ∀ (s : S) (A : Plan F) (B : Plan N) (r : List Bool), both L l s A B r = alone L s B r := by
  induction l with
  | nil => intros; rfl
  | cons z l ih =>
    intro s A B r
    cases z with
    | true => cases A with
      | stop => exact ih s .stop B r
      | go m g =>
        show L.w m s false * both L l (L.t m s false) (g false) B r + L.w m s true * both L l (L.t m s true) (g true) B r = _
        rw [ih, ih]; exact one_move L m B s r
    | false => cases B with
      | stop => cases r <;> rfl
      | go q f => cases r with
        | nil => rfl
        | cons b r => show L.c s q b * both L l (L.n s q b) A (f b) r = L.c s q b * alone L (L.n s q b) (f b) r; rw [ih]
#print axioms silent
end Parted
