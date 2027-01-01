import Std

/-!
A one-sided radius-one law on the half-line. At tick zero the reader
at site zero sees the same symbol for all labels. Characterize the
families it can separate from the record through a given deadline.
-/
namespace VisibleCollapse.Completion

variable {A L : Type}

def run (rule : A → A → A) (x : Nat → A) : Nat → Nat → A
  | 0 => x
  | t + 1 => fun i => rule (run rule x t i) (run rule x t (i + 1))

theorem cone (rule : A → A → A) (x y : Nat → A) (n t i : Nat)
    (same : ∀ j, j ≤ n → x j = y j) (inside : i + t ≤ n) :
    run rule x t i = run rule y t i := by
  induction t generalizing i with
  | zero => exact same i (by omega)
  | succ t ih =>
    simp only [run]
    rw [ih i (by omega), ih (i + 1) (by omega)]

theorem shift (x : Nat → A) (t i : Nat) :
    run (fun _ b => b) x t i = x (i + t) := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih =>
    simp only [run]
    rw [ih (i + 1), show i + 1 + t = i + (t + 1) by omega]

def separates (n : Nat) (rule : A → A → A) (seed : L → Nat → A) : Prop :=
  ∀ u v, (∀ t, 0 < t → t ≤ n → run rule (seed u) t 0 = run rule (seed v) t 0) → u = v

theorem capacity (n : Nat) (blank : A) :
    (∃ (rule : A → A → A) (seed : L → Nat → A),
      (∀ u, seed u 0 = blank) ∧ separates n rule seed) ↔
    (∃ code : L → Fin n → A, ∀ u v, code u = code v → u = v) := by
  constructor
  · rintro ⟨rule, seed, init, distinguish⟩
    refine ⟨fun u j => seed u (j.val + 1), ?_⟩
    intro u v eq
    apply distinguish u v
    intro t _ ht
    refine cone rule (seed u) (seed v) n t 0 ?_ (by omega)
    intro j hj
    cases j with
    | zero => exact (init u).trans (init v).symm
    | succ j => exact congrFun eq (⟨j, by omega⟩ : Fin n)
  · rintro ⟨code, inject⟩
    let seed : L → Nat → A := fun u j =>
      match j with
      | 0 => blank
      | i + 1 => if h : i < n then code u ⟨i, h⟩ else blank
    refine ⟨fun _ b => b, seed, fun _ => rfl, ?_⟩
    intro u v eq
    apply inject u v
    funext j
    have h := eq (j.val + 1) (by omega) (by omega)
    rw [shift, shift, Nat.zero_add] at h
    simpa [seed, j.isLt] using h

#print axioms VisibleCollapse.Completion.capacity
end VisibleCollapse.Completion
