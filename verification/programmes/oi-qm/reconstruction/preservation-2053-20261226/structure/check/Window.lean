import Payload
open N1 Payload
namespace Window

def start (f g : Slice) : Start := fun k => if k then g else f

theorem step (s : Start) (k : Nat) :
    history s (k+2) = drive (history s k) (history s (k+1)) := by
  funext p
  rw [history]
  rfl

theorem invert (b : Bool) (l : List Bool) : update (update b l) l = b := by
  generalize h : update b l = c
  cases b <;> cases c <;> simp [update] at * <;> omega

theorem possible (n : Nat) (a b : Slice) :
    ∃ s : Start, history s n = a ∧ history s (n+1) = b := by
  induction n generalizing a b with
  | zero => exact ⟨start a b,rfl,rfl⟩
  | succ n ih =>
    obtain ⟨s,h,k⟩ := ih (drive b a) a
    refine ⟨s,k,?_⟩
    rw [step, h, k]
    funext p
    exact invert _ _

theorem rebase (s : Start) (n k : Nat) :
    history (start (history s n) (history s (n+1))) k = history s (n+k) := by
  let t := start (history s n) (history s (n+1))
  have both (j : Nat) : history t j = history s (n+j) ∧
      history t (j+1) = history s (n+j+1) := by
    induction j with
    | zero => exact ⟨rfl,rfl⟩
    | succ j ih =>
      refine ⟨ih.2, ?_⟩
      change history t (j+2) = history s (n+j+2)
      rw [step, step s (n+j), ih.1, ih.2]
  exact (both k).1

def pair (x y u v : Bool) := start (box false x u false) (box false y v false)

theorem path (x y u v : Bool) :
    let h := history (pair x y u v)
    h 2 = box (y && v) x u (y && v) ∧
    h 3 = box (x && u) (y ^^ (y && v)) (v ^^ (y && v)) (x && u) ∧
    h 4 = box (y && v) (x ^^ (x && u)) (u ^^ (x && u)) (y && v) ∧
    h 5 = box (x && u) y v (x && u) ∧
    h 6 = box false x u false := by
  let h := history (pair x y u v)
  have h0 : h 0 = box false x u false := rfl
  have h1 : h 1 = box false y v false := rfl
  have recu (k : Nat) : h (k+2) = drive (h k) (h (k+1)) := step _ _
  have h2 : h 2 = box (y && v) x u (y && v) := by
    rw [recu 0,h0,h1,rule]
    cases x <;> cases y <;> cases u <;> cases v <;> rfl
  have h3 : h 3 = box (x && u) (y ^^ (y && v)) (v ^^ (y && v)) (x && u) := by
    rw [recu 1,h1,h2,rule]
    cases x <;> cases y <;> cases u <;> cases v <;> rfl
  have h4 : h 4 = box (y && v) (x ^^ (x && u)) (u ^^ (x && u)) (y && v) := by
    rw [recu 2,h2,h3,rule]
    cases x <;> cases y <;> cases u <;> cases v <;> rfl
  have h5 : h 5 = box (x && u) y v (x && u) := by
    rw [recu 3,h3,h4,rule]
    cases x <;> cases y <;> cases u <;> cases v <;> rfl
  refine ⟨h2,h3,h4,h5,?_⟩
  change h 6 = _
  rw [recu 4,h4,h5,rule]
  cases x <;> cases y <;> cases u <;> cases v <;> rfl

end Window
