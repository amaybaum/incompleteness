import E2
import Mathlib.Tactic.Ring

/-!
# Deletion audit for the exterior history test

The coordinates from E2 are multiplied by 20. Divide the integer products by
400 to obtain counts and by 16000 to obtain joint probabilities with the guess.
There is no joint refinement of both fresh questions asserted here.
-/

namespace Drop
open HistoryCertificate

def sub (x y : V) : V :=
  ⟨x.l-y.l, x.r-y.r, x.u-y.u, x.a-y.a, x.d-y.d, x.b-y.b, x.c-y.c⟩
def zero : V := ⟨0,0,0,0,0,0,0⟩

private theorem sym (x y : V) : ip x y = ip y x := by
  unfold ip
  ring
private theorem minus (x y z : V) : ip (sub x y) z = ip x z - ip y z := by
  simp only [ip, sub]
  ring
private theorem plus (x y z : V) :
    ip (add x y) z = ip x z + ip y z := by
  simp only [ip, add]
  ring

/-- Resolve a word with one fresh question. Index 2 is the residual word. -/
def part (g w : Fin 2) (i : Fin 3) (u : Bool) : V :=
  if u then piece g w i else sub (word i) (piece g w i)

theorem diagonal (g w : Fin 2) (i j : Fin 3) (u v : Bool) :
    ip (part g w i u) (part g w j v) =
      if i = j ∧ u = v then 400 * (if u then plusMass g w i else mass i - plusMass g w i)
      else 0 := by
  have h := mixed g w i j
  have h' := mixed g w j i
  have rem (x y z : V) : ip x (sub y z) = ip x y - ip x z := by
    rw [sym, minus, sym y x, sym z x]
  have flip : ip (word i) (piece g w j) = if j = i then 400 * plusMass g w j else 0 :=
    (sym _ _).trans h'.2.1
  by_cases e : i = j
  · subst j
    cases u <;> cases v <;>
      simp [part, minus, rem, h.1, h.2.1, h.2.2.1, flip]
    ring
  · cases u <;> cases v <;>
      simp [part, minus, rem, h.1, h.2.1, h.2.2.1, flip, e, Ne.symm e]

abbrev Test := Fin 3 → Bool → Bool
def takePart (g w : Fin 2) (P : Test) (i : Fin 3) (u : Bool) : V :=
  if P i u then part g w i u else zero
def grouped (g w : Fin 2) (P : Test) : V :=
  total fun i => add (takePart g w P i true) (takePart g w P i false)

/-- When the fine answer is ignored, either wing gives the same old vector. -/
theorem old (g w : Fin 2) (b : Fin 3 → Bool) :
    grouped g w (fun i _ => b i) = total (fun i => if b i then word i else zero) := by
  unfold grouped
  congr 1
  funext i
  cases h : b i
  · simp [takePart, h, zero, add]
  · simp only [takePart, h, if_true, part, Bool.false_eq_true, if_false]
    generalize word i = x
    generalize piece g w i = y
    cases x
    cases y
    simp [add, sub]

theorem grouped_zero (g w : Fin 2) (P Q : Test)
    (disjoint : ∀ i u, P i u = true → Q i u = true → False) :
    ip (grouped g w P) (grouped g w Q) = 0 := by
  have fine (i j : Fin 3) (u v : Bool) :
      ip (takePart g w P i u) (takePart g w Q j v) = 0 := by
    unfold takePart
    split
    · rename_i a
      split
      · rename_i b
        rw [diagonal, if_neg]
        rintro ⟨rfl, rfl⟩
        exact disjoint _ _ a b
      · simp [ip, zero]
    · simp [ip, zero]
  have row (i : Fin 3) (u : Bool) : ip (grouped g w Q) (takePart g w P i u) = 0 := by
    have h (j : Fin 3) (v : Bool) := (sym _ _).trans (fine i j u v)
    simp only [grouped, total, plus, h, add_zero]
  have col (i : Fin 3) (u : Bool) := (sym _ _).trans (row i u)
  change ip (total fun i => add (takePart g w P i true) (takePart g w P i false))
    (grouped g w Q) = 0
  rw [total, plus, plus, plus, plus, plus]
  simp only [col, add_zero]

/-- The shared answer is the first test. Neither the remote answer nor
the choice of remote test is fixed. This includes either orientation. -/
def leaf (shared remote : Test) (a b : Bool) : Test :=
  fun i u => (shared i u == a) && (remote i u == b)

theorem shared_conflict (g w : Fin 2) (x y z : Test) (a b a' b' : Bool)
    (h : a ≠ a') :
    ip (grouped g w (leaf x y a b)) (grouped g w (leaf x z a' b')) = 0 := by
  apply grouped_zero
  intro i u h1 h2
  simp only [leaf, Bool.and_eq_true, beq_iff_eq] at h1 h2
  exact h (h1.1.symm.trans h2.1)

/-- The new pair still uses the original E2 marginals. This checks the
two missing links in the exhibited common lift, with both products in
integer coordinates. Only the first was the named diagnostic. -/
theorem missing :
    ip (part 0 0 0 false) (total (piece 0 1)) = -320 ∧
    ip (part 1 1 0 false) (total (piece 1 0)) = -320 := by
  decide +kernel

#print axioms diagonal
#print axioms old
#print axioms shared_conflict
#print axioms missing

end Drop
