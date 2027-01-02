import Entry

/- The observed signature itself can be packed more tightly than the
   union of two starts. This uses stationary counts of the signature. -/
namespace Window
open Write Entry

def event (h i : Nat) (x : Path) := freshFor h (fun j => x (i+j))

theorem gap {x : Path} {h i j : Nat} (a : event h i x) (b : event h j x)
    (apart : i+2 ≤ j) : i+h ≤ j := by
  by_cases ok : i+h ≤ j
  · exact ok
  have p := a.2 (j-i) (by omega) (by omega)
  have q := a.2 (j+2-i) (by omega) (by omega)
  have d := b.1
  simp only [Nat.add_zero] at p q d
  rw [show i+(j-i)=j by omega] at p
  rw [show i+(j+2-i)=j+2 by omega] at q
  exact False.elim <| d (p.trans q.symm)

theorem noTriple {x : Path} {h i j k : Nat} (h2 : 2 ≤ h) (ij : i < j)
    (jk : j < k) (kh : k ≤ h)
    (a : event h i x) (b : event h j x) (c : event h k x) : False := by
  have f := gap a b
  have g := gap b c
  have ji : j = i+1 := by omega
  have ki : k = i+2 := by omega
  have p := a.2 3 (by omega) (by omega)
  have q := b.2 3 (by omega) (by omega)
  have d := c.1
  dsimp only at p q d
  rw [show j+2=i+3 by omega,show j+3=k+2 by omega] at q
  rw [show k+0=i+2 by omega] at d
  exact d (p.symm.trans q.symm)

open Classical in
noncomputable def mark (h i : Nat) (x : Path) : Nat := if event h i x then 1 else 0

theorem pack (x : Path) (h : Nat) (h2 : 2 ≤ h) :
    ((List.range (h+1)).map (fun i => mark h i x)).sum ≤ 2 := by
  classical
  let test := fun i => decide (event h i x)
  have size (l : List Nat) :
      (l.map (fun i => mark h i x)).sum = (l.filter test).length := by
    induction l with
    | nil => simp
    | cons i l ih =>
      rw [List.map_cons, List.sum_cons, ih]
      by_cases y : event h i x <;> simp [mark, test, y, Nat.add_comm]
  rw [size]
  have sorted := List.pairwise_lt_range (n:=h+1) |>.filter test
  have all (i) (m : i ∈ (List.range (h+1)).filter test) : i ≤ h ∧ event h i x := by
    have p := List.mem_filter.mp m
    exact ⟨Nat.le_of_lt_succ (List.mem_range.mp p.1),of_decide_eq_true p.2⟩
  generalize (List.range (h+1)).filter test = l at sorted all ⊢
  match l with
  | [] | [_] | [_,_] => simp
  | i::j::k::rest =>
    have ij := (List.pairwise_cons.mp sorted).1 j (by simp)
    have jk := (List.pairwise_cons.mp (List.pairwise_cons.mp sorted).2).1 k (by simp)
    exact False.elim (noTriple h2 ij jk (all k (by simp)).1
      (all i (by simp)).2 (all j (by simp)).2 (all k (by simp)).2)

theorem count (xs : List Path) (h : Nat) (h2 : 2 ≤ h) :
    ((List.range (h+1)).map (fun i => (xs.map (mark h i)).sum)).sum ≤ 2*xs.length := by
  induction xs with
  | nil =>
    simp
    exact Write.zero _ _ (fun _ _ => rfl)
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    rw [Write.factor _ (fun i => mark h i x) (fun i => (xs.map (mark h i)).sum)]
    have := pack x h h2
    omega

theorem sharper (xs : List Path) (h n : Nat) (h2 : 2 ≤ h)
    (stationary : ∀ i ≤ h, (xs.map (mark h i)).sum = n) :
    (h+1)*n ≤ 2*xs.length := by
  have bound := count xs h h2
  have eq (l : List Nat) (less : ∀ i ∈ l, i ≤ h) :
      (l.map fun i => (xs.map (mark h i)).sum).sum = l.length*n := by
    induction l with
    | nil => simp
    | cons j l ih =>
      rw [List.map_cons,List.sum_cons,stationary j (less j (by simp)),
        ih (fun i m => less i (List.mem_cons_of_mem j m)),List.length_cons,Nat.succ_mul]
      omega
  rwa [eq _ (fun _ m => Nat.le_of_lt_succ (List.mem_range.mp m)),List.length_range] at bound

#print axioms sharper
end Window
