import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
set_option linter.unusedVariables false

/-! # Reciprocity of the additive rule, exact, for every single state; and its catch
next n = (sum over the neighbours of n) - before n. Any graph with finitely many neighbours, digits in any commutative group. -/
namespace Give
open Finset
variable {V K : Type*} [AddCommGroup K]
abbrev State (V K : Type*) := (V → K) × (V → K)
section link
variable [DecidableEq V] (G : SimpleGraph V) [G.LocallyFinite]
def step (z : State V K) : State V K := (fun n => ∑ m ∈ G.neighborFinset n, z.1 m - z.2 n, z.1)
/-- X and P before the step (r gives X, s gives P) -/
def Xr (r : V) (z : State V K) : K := z.1 r
def Pr (r : V) (z : State V K) : K := - z.2 r
def Xs (s : V) (z : State V K) : K := - z.2 s
def Ps (s : V) (z : State V K) : K := z.1 s
/-- X and P after the step -/
def Xr' (r : V) (z : State V K) : K := z.2 r
def Pr' (r : V) (z : State V K) : K := z.1 r
def Xs' (s : V) (z : State V K) : K := z.1 s
def Ps' (s : V) (z : State V K) : K := z.2 s
/-- the other neighbours of `n`, without `m` -/
def rest (n m : V) (z : State V K) : K := ∑ k ∈ (G.neighborFinset n).erase m, z.1 k

/-- **One step over one link r-s carries X from r to s and P from s to r**, and leaves X at r and P at s. An identity for every state of the whole
world: it doesn't matter whether the cells are independent or linked with others. -/
theorem reciprocal (r s : V) (link : G.Adj r s) (z : State V K) :
    Xs' s (step G z) = Xs s z + Xr r z + rest G s r z ∧ Pr' r (step G z) = Pr r z + Ps s z + rest G r s z ∧
    Xr' r (step G z) = Xr r z ∧ Ps' s (step G z) = Ps s z := by
  have a : r ∈ G.neighborFinset s := by simpa using link.symm
  have b : s ∈ G.neighborFinset r := by simpa using link
  refine ⟨?_, ?_, rfl, rfl⟩
  · show ∑ m ∈ G.neighborFinset s, z.1 m - z.2 s = - z.2 s + z.1 r + ∑ k ∈ (G.neighborFinset s).erase r, z.1 k
    rw [← add_sum_erase _ _ a]; abel
  · show ∑ m ∈ G.neighborFinset r, z.1 m - z.2 r = - z.2 r + z.1 s + ∑ k ∈ (G.neighborFinset r).erase s, z.1 k
    rw [← add_sum_erase _ _ b]; abel
/-- control: without a link neither transfer takes place: the change is only the other neighbours' part -/
theorem no_link (r s : V) (link : ¬ G.Adj r s) (z : State V K) :
    Xs' s (step G z) = Xs s z + rest G s r z ∧ Pr' r (step G z) = Pr r z + rest G r s z := by
  have a : r ∉ G.neighborFinset s := fun h => link ((G.mem_neighborFinset s r).1 h).symm
  have b : s ∉ G.neighborFinset r := by simpa using link
  constructor
  · show ∑ m ∈ G.neighborFinset s, z.1 m - z.2 s = - z.2 s + ∑ k ∈ (G.neighborFinset s).erase r, z.1 k
    rw [erase_eq_of_notMem a]; abel
  · show ∑ m ∈ G.neighborFinset r, z.1 m - z.2 r = - z.2 r + ∑ k ∈ (G.neighborFinset r).erase s, z.1 k
    rw [erase_eq_of_notMem b]; abel
end link

/-! ## The catch: on a two-coloured lattice the two transfers lie in different worlds, and each world can be changed without the other -/
section worlds
/-- a law that may differ from site to site and from moment to moment -/
def runT (F : ℕ → V → (V → K) → K) : ℕ → State V K → State V K
  | 0, z => z
  | t + 1, z => (fun n => F t n (runT F t z).1 - (runT F t z).2 n, (runT F t z).1)
/-- `F t n` reads only sites of the other colour -/
def Coloured (c : V → ZMod 2) (F : ℕ → V → (V → K) → K) : Prop := ∀ t n u u', (∀ m, c m = c n + 1 → u m = u' m) → F t n u = F t n u'
/-- same digits of world `s` at time `t` -/
def Same (c : V → ZMod 2) (s : ZMod 2) (t : ℕ) (z z' : State V K) : Prop := ∀ n, (c n + t = s → z.1 n = z'.1 n) ∧ (c n + t = s + 1 → z.2 n = z'.2 n)
/-- **Two laws that agree on the updates of world `s`** (sites with colour + time + 1 = s) **give the same world `s` for ever**, whatever
they do in the other world. -/
theorem other_law {c : V → ZMod 2} {F F' : ℕ → V → (V → K) → K} (hF : Coloured c F) (s : ZMod 2) (agree : ∀ t n, c n + (t + 1 : ℕ) = s → F t n = F' t n)
    {z z' : State V K} (h : Same c s 0 z z') (t : ℕ) : Same c s t (runT F t z) (runT F' t z') := by
  have two : ∀ a : ZMod 2, a + 1 + 1 = a := by decide
  induction t with
  | zero => exact h
  | succ t ih =>
    intro n
    refine ⟨fun e => ?_, fun e => ?_⟩
    · have e2 : c n + t = s + 1 := by rw [← e]; push_cast; rw [← add_assoc, two]
      show F t n _ - _ = F' t n _ - _
      rw [(ih n).2 e2, ← agree t n e, hF t n _ (runT F' t z').1 fun m hm => (ih m).1 (by rw [hm, add_right_comm, e2, two])]
    · push_cast at e
      exact (ih n).1 (add_right_cancel (b := 1) (by rw [← e, add_assoc]))
/-- the receiving digits of the two transfers over one link, X at s and P at r, always lie in different worlds -/
theorem transfers_apart {c : V → ZMod 2} {r s : V} (h : c s = c r + 1) (t : ℕ) : c s + (t + 1 : ℕ) = (c r + (t + 1 : ℕ)) + 1 := by rw [h]; ring
/-- **One transfer without the other:** change the law at r's updates' world in any way (for example make it zero there); from the same start, the
digit that receives X at s is the same as before. -/
theorem X_without_P {c : V → ZMod 2} {F F' : ℕ → V → (V → K) → K} (hF : Coloured c F) (s : V) (t : ℕ)
    (agree : ∀ t' n, c n + (t' + 1 : ℕ) = c s + t → F t' n = F' t' n) (z : State V K) : (runT F t z).1 s = (runT F' t z).1 s :=
  (other_law hF (c s + t) agree (fun n => ⟨fun _ => rfl, fun _ => rfl⟩) t s).1 rfl
end worlds
end Give
#print axioms Give.reciprocal
#print axioms Give.no_link
#print axioms Give.other_law
#print axioms Give.X_without_P
