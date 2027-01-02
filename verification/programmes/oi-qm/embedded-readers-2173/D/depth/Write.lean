import Std
/-!
A permanent NEW record has a starting boundary. Pack possible boundaries
along one trajectory before averaging under a stationary reference.
Here the clock unit can itself be one full readout period.
-/
namespace Write

abbrev Path := Nat → Nat

def Starts (x : Path) (h i : Nat) :=
  x i ≠ x (i+1) ∧ ∀ j, i < j → j ≤ i+h → x j = x (i+1)

theorem separated {x : Path} {h i j : Nat} (a : Starts x h i)
    (b : Starts x h j) (lt : i < j) : i+h ≤ j := by
  by_cases bad : i+h ≤ j
  · exact bad
  exact False.elim <| b.1 ((a.2 j lt (by omega)).trans (a.2 (j+1) (by omega) (by omega)).symm)

open Classical in
noncomputable def vote (h i : Nat) (x : Path) : Nat := if Starts x h i then 1 else 0

theorem zero (l : List Nat) (f : Nat → Nat) (hz : ∀ j ∈ l, f j = 0) :
    (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.map_cons,List.sum_cons,hz x (by simp),ih (fun j m => hz j (List.mem_cons_of_mem x m)),Nat.add_zero]

theorem temporal (x : Path) (h : Nat) (times : List Nat)
    (uniq : times.Nodup) (thin : ∀ i ∈ times, i < h) :
    (times.map fun i => vote h i x).sum ≤ 1 := by
  induction times with
  | nil => simp
  | cons i times ih =>
    rw [List.map_cons,List.sum_cons]
    have tail := ih (List.nodup_cons.mp uniq).2 (by
      intro j m
      exact thin j (List.mem_cons_of_mem i m))
    by_cases hit : Starts x h i
    · have hz : ∀ j ∈ times, vote h j x = 0 := by
        intro j m
        have ne : i ≠ j := by
          intro eq
          exact (List.nodup_cons.mp uniq).1 (eq.symm ▸ m)
        have hi := thin i (by simp)
        have hj := thin j (List.mem_cons_of_mem i m)
        have miss : ¬ Starts x h j := by
          intro q
          by_cases lt : i < j
          · have := separated hit q lt
            omega
          · have := separated q hit (by omega)
            omega
        simp [vote,miss]
      have sz : (times.map fun j => vote h j x).sum = 0 := by
        exact zero times _ hz
      rw [sz]
      simp [vote,hit]
    · simpa [vote,hit] using tail

theorem factor {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    omega

theorem population (xs : List Path) (h : Nat) (times : List Nat)
    (uniq : times.Nodup) (thin : ∀ i ∈ times, i < h) :
    (times.map fun i => (xs.map (vote h i)).sum).sum ≤ xs.length := by
  induction xs with
  | nil =>
    simp
    exact zero times _ (fun _ _ => rfl)
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [factor times (fun i => vote h i x) (fun i => (xs.map (vote h i)).sum)]
    have := temporal x h times uniq thin
    omega

theorem window (xs : List Path) (h n : Nat)
    (stationary : ∀ i < h, (xs.map (vote h i)).sum = n) :
    h*n ≤ xs.length := by
  have bound := population xs h (List.range h) List.nodup_range
    (fun _ m => List.mem_range.mp m)
  have eq (l : List Nat) (less : ∀ i ∈ l, i < h) :
      (l.map fun i => (xs.map (vote h i)).sum).sum = l.length*n := by
    induction l with
    | nil => simp
    | cons j l ih =>
      rw [List.map_cons,List.sum_cons,stationary j (less j (by simp)),
        ih (fun i m => less i (List.mem_cons_of_mem j m)), List.length_cons, Nat.succ_mul]
      omega
  rwa [eq _ (fun _ m => List.mem_range.mp m), List.length_range] at bound

end Write
