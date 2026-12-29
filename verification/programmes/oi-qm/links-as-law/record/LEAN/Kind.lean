import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! # The reversal belongs to the kind of a single cell (idea: ALT, result 1).
Any set of cells `I`. A question gives each cell `(x, p)` in `Z2 x Z2`. `b u v`: sign in result(u)·result(v) = (-1)^b · result(u+v).
`f i`: which results the turn of cell `i` (exchange of x and p) flips. -/
namespace Kind
abbrev K := ZMod 2
variable {I : Type*} [DecidableEq I]
abbrev Q (I : Type*) := I → K × K
def x (i : I) : Q I := Pi.single i (1, 0)
def p (i : I) : Q I := Pi.single i (0, 1)
def turn (i : I) (u : Q I) : Q I := fun k => if k = i then ((u k).2, (u k).1) else u k
/-- sign of the usual square of nine questions on the cells `i`, `j`: (xx·pp) against (xp·px) -/
def reversal (b : Q I → Q I → K) (i j : I) : K := b (x i + x j) (p i + p j) + b (x i + p j) (p i + x j)
/-- number (mod 2) of the answers x, p, y of cell `i` that its turn flips -/
def flips (f : I → Q I → K) (i : I) : K := f i (x i) + f i (p i) + f i (x i + p i)

/-- premises, only those used: products in either order agree; answers of separate cells add up; a turn keeps products up to its
flips; it doesn't flip answers of another cell -/
structure World (b : Q I → Q I → K) (f : I → Q I → K) : Prop where
  comm : ∀ i j, i ≠ j → b (x i + p j) (p i + x j) = b (p i + x j) (x i + p j)
  separate : ∀ i j, i ≠ j → ∀ c d, b (Pi.single i c) (Pi.single j d) = 0
  turns : ∀ i j, i ≠ j → ∀ w ∈ [(x i, x j), (p i, p j), (x i + p i, x j + p j), (x i + x j, p i + p j)],
    b (turn i w.1) (turn i w.2) = b w.1 w.2 + f i w.1 + f i w.2 + f i (w.1 + w.2)
  own : ∀ i j, i ≠ j → ∀ c, f i (Pi.single j c) = 0

theorem two : (2 : K) = 0 := by decide
theorem turn_add (i : I) (u v : Q I) : turn i (u + v) = turn i u + turn i v := by
  funext k; simp only [turn, Pi.add_apply]; split_ifs <;> rfl
theorem turn_x (i : I) : turn i (x i) = p i := by
  funext k; by_cases h : k = i
  · subst h; simp [turn, x, p]
  · simp [turn, x, p, h]
theorem turn_p (i : I) : turn i (p i) = x i := by
  funext k; by_cases h : k = i
  · subst h; simp [turn, x, p]
  · simp [turn, x, p, h]
theorem turn_far {i j : I} (h : i ≠ j) (c : K × K) : turn i (Pi.single j c) = Pi.single j c := by
  funext k; by_cases g : k = i
  · subst g; simp [turn, h]
  · simp [turn, g]
theorem y_single (j : I) : x j + p j = Pi.single j (1, 1) := by rw [x, p, ← Pi.single_add]; rfl

/-- **Reversal exactly if the turn flips an odd number of x, p, y** -/
theorem reversal_is_flips {b : Q I → Q I → K} {f : I → Q I → K} (W : World b f) {i j : I} (h : i ≠ j) :
    reversal b i j = flips f i := by
  have t1 := W.turns i j h (x i, x j) (by simp)
  have t2 := W.turns i j h (p i, p j) (by simp)
  have t3 := W.turns i j h (x i + p i, x j + p j) (by simp)
  have t4 := W.turns i j h (x i + x j, p i + p j) (by simp)
  have fx : turn i (x j) = x j := turn_far h _
  have fp : turn i (p j) = p j := turn_far h _
  simp only [turn_add, turn_x, turn_p, fx, fp] at t1 t2 t3 t4
  have s1 : b (p i) (x j) = 0 := W.separate i j h _ _
  have s2 : b (x i) (x j) = 0 := W.separate i j h _ _
  have s3 : b (x i) (p j) = 0 := W.separate i j h _ _
  have s4 : b (p i) (p j) = 0 := W.separate i j h _ _
  have s5 : b (x i + p i) (x j + p j) = 0 := by rw [y_single, y_single]; exact W.separate i j h _ _
  have o1 : f i (x j) = 0 := W.own i j h _
  have o2 : f i (p j) = 0 := W.own i j h _
  have o3 : f i (x j + p j) = 0 := by rw [y_single]; exact W.own i j h _
  have e : x i + x j + (p i + p j) = x i + p i + (x j + p j) := by abel
  rw [s1, s2, o1] at t1; rw [s3, s4, o2] at t2; rw [add_comm (p i) (x i), s5, o3] at t3
  rw [e, ← W.comm i j h] at t4
  unfold reversal flips
  linear_combination t4 - t1 - t2 - t3 + (b (x i + x j) (p i + p j) - f i (x i) - f i (p i) - f i (x i + p i)) * two

/-- **All cells are of the same kind**, so the reversal is the same for all pairs -/
theorem one_kind {b : Q I → Q I → K} {f : I → Q I → K} (W : World b f) (i j : I) : flips f i = flips f j := by
  by_cases h : i = j
  · rw [h]
  rw [← reversal_is_flips W h, ← reversal_is_flips W (Ne.symm h)]
  unfold reversal
  rw [add_comm (x j) (x i), add_comm (p j) (p i), add_comm (x j) (p i), add_comm (p j) (x i), W.comm i j h]
theorem one_reversal {b : Q I → Q I → K} {f : I → Q I → K} (W : World b f) {i j k l : I} (h : i ≠ j) (g : k ≠ l) :
    reversal b i j = reversal b k l := by
  rw [reversal_is_flips W h, reversal_is_flips W g, one_kind W i k]

/-! ## Controls: both kinds exist (two cells) -/
/-- result(x,p) = i^(xp) X^x Z^p on each cell; a turn flips y -/
def quantum (u v : Q (Fin 2)) : K :=
  let e := fun a b : K × K => a.1.val * a.2.val + b.1.val * b.2.val + 2 * a.2.val * b.1.val + 3 * ((a.1 + b.1).val * (a.2 + b.2).val)
  if (e (u 0) (v 0) + e (u 1) (v 1)) % 4 = 2 then 1 else 0
def yFlip (i : Fin 2) (u : Q (Fin 2)) : K := (u i).1 * (u i).2
theorem control_quantum : World quantum yFlip ∧ reversal quantum 0 1 = 1 ∧ flips yFlip 0 = 1 := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩ <;> decide +kernel
theorem control_ordinary : World (I := Fin 2) (fun _ _ => 0) (fun _ _ => 0) ∧ reversal (I := Fin 2) (fun _ _ => 0) 0 1 = 0 :=
  ⟨⟨fun _ _ _ => rfl, fun _ _ _ _ _ => rfl, fun _ _ _ _ _ => by simp, fun _ _ _ _ => rfl⟩, by simp [reversal]⟩
end Kind
#print axioms Kind.reversal_is_flips
#print axioms Kind.one_kind
#print axioms Kind.one_reversal
#print axioms Kind.control_quantum
#print axioms Kind.control_ordinary
