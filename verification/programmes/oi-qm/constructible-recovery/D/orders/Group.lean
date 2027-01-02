import Pool

namespace Profiles
open Orders

def idx (n r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if U n k < r then idx n r k else k+1

def group (n j : Nat) := idx n (2^n - j) n

theorem range_aux (n r t : Nat) (h : U n t < r) (top : r ≤ 2^n) :
    let k := idx n r t
    k ≤ t ∧ U n k < r ∧ r ≤ count n k + U n k := by
  induction t with
  | zero =>
    have y := totU n
    simp only [idx,start]
    omega
  | succ t ih =>
    simp only [idx]
    split
    · rename_i l; have x := ih l; omega
    · rw [←unext]
      omega

theorem range_rank {n j : Nat} (h : j < 2^n) :
    let k := group n j
    k ≤ n ∧ U n k < 2^n-j ∧ 2^n-j ≤ count n k + U n k :=
  range_aux n (2^n-j) n (by rw [(zeros n n (by omega)).1]; omega) (by omega)

theorem decU {n i j : Nat} (h : i < j) : count n j + U n j ≤ U n i := by
  induction j with
  | zero => omega
  | succ j ih =>
    rw [← unext]
    by_cases u : i = j
    · subst i; exact Nat.le_refl _
    · have k := ih (by omega)
      omega

theorem rank_eq (n j k : Nat) (lo : U n k < 2^n-j)
    (hi : 2^n-j ≤ count n k + U n k) : group n j = k := by
  have u := range_rank (n:=n) (j:=j) (by omega)
  by_cases g : group n j < k
  · have a := decU (n:=n) g
    omega
  by_cases g' : k < group n j
  · have a := decU (n:=n) g'
    omega
  omega

def cell (n j : Nat) := w n (group n j)

theorem mono_w {n i j : Nat} (ij : i ≤ j) (jn : j ≤ n) : w n j ≤ w n i := by
  induction j with
  | zero => have x : i = 0 := by omega
            subst i; exact Nat.le_refl _
  | succ k ih =>
    by_cases h : i = k+1
    · subst i; exact Nat.le_refl _
    have u := ih (by omega) (by omega)
    have b := wstep n k jn
    omega

theorem mono_cell {n i j : Nat} (ij : i < j) (h : j < 2^n) : cell n j ≤ cell n i := by
  have u := range_rank (n:=n) (j:=i) (by omega)
  have v := range_rank h
  apply mono_w _ v.1
  by_cases s : group n j < group n i
  · have x := decU (n:=n) s
    omega
  omega

theorem span (n k : Nat) : count n k + U n k ≤ 2^n := by
  have h := totU n
  by_cases p : k = 0
  · subst k; rw [start]; omega
  have s := decU (i:=0) (n:=n) (j:=k) (by omega)
  omega

theorem strip (n k t : Nat) (c : t ≤ count n k) :
    pref (cell n) (2^n-(count n k + U n k)+t) =
    pref (cell n) (2^n-(count n k + U n k)) + t * w n k := by
  induction t with
  | zero => simp
  | succ t ih =>
    have z := span n k
    rw [← Nat.add_assoc,pref,ih (by omega),Nat.succ_mul t,← Nat.add_assoc]
    unfold cell
    rw [rank_eq n (2^n-(count n k + U n k)+t) k (by omega) (by omega)]

theorem strip_start (n k : Nat) :
    pref (cell n) (2^n-(count n k + U n k)) + (count n k * w n k + R n k) = 20^n := by
  induction k with
  | zero =>
    rw [start,totU,Nat.sub_self,pref,Nat.zero_add,Nat.one_mul]
    simpa [w] using totR n
  | succ k ih =>
    rw [← unext,← rnext]
    have move := strip n k (count n k) (Nat.le_refl _)
    have z := span n k
    rw [show 2^n-(count n k+U n k)+count n k = 2^n-U n k by omega] at move
    rw [move,Nat.add_assoc]
    exact ih

theorem strip_mass (n : Nat) : pref (cell n) (2^n) = 20^n := by
  have h := strip_start n (n+1)
  have z := zeros n (n+1) (by omega)
  simpa [empty n (n+1) (by omega),z.1,z.2] using h

theorem portion {n j : Nat} (h : j < 2^n) :
    let k := group n j
    pref (cell n) j + ((2^n-j-U n k)*w n k + R n k) = 20^n := by
  let k := group n j
  have x := range_rank h
  change k ≤ n ∧ U n k < 2^n-j ∧ 2^n-j ≤ count n k + U n k at x
  have y := span n k
  let t := j - (2^n-(count n k + U n k))
  have z : t ≤ count n k := by unfold t; omega
  have d := strip n k t z
  have e := strip_start n k
  rw [show 2^n-(count n k + U n k)+t = j by unfold t; omega] at d
  have part : t + (2^n-j-U n k) = count n k := by unfold t; omega
  have u := congrArg (fun a => a * w n k) part
  simp only [Nat.add_mul] at u
  change _ + ((2^n-j-U n k)*w n k + R n k) = 20^n
  omega

def scale (n : Nat) := 2^n * factorial (2^n)
def law (n j : Nat) := scale n * cell n j

theorem mul_pref (n t : Nat) : pref (law n) t = scale n * pref (cell n) t := by
  induction t with
  | zero => simp [pref]
  | succ t ih => simp only [pref,ih,Nat.mul_add]; rfl

theorem distribution (n : Nat) : Target n (scale n) (den n) (law n) := by
  constructor
  · rw [mul_pref,strip_mass]; rfl
  · rfl
  · intro i j g h; exact Nat.mul_le_mul_left _ (mono_cell g h)
  · have h := totU n
    have f : group n 0 = 0 := rank_eq n 0 0 (by omega) (by rw [start]; omega)
    simp [law,cell,f,w]
  · intro j jp jm
    let k := group n j
    let t := 2^n-j - (U n k+1)
    have h : k ≤ n ∧ U n k < 2^n-j ∧ 2^n-j ≤ count n k + U n k := range_rank jm
    have l : 1 ≤ k := by
      have y := totU n
      by_cases r : k = 0
      · rw [r] at h
        omega
      omega
    refine ⟨k,t,l,h.1,rfl,by unfold V t; omega,?_⟩
    have u : pref (cell n) j + ((2^n-j-U n k)*w n k + R n k) = 20^n := portion jm
    rw [mul_pref,show den n = scale n * 20^n from rfl, ← u,Nat.mul_add,Nat.add_sub_cancel_left]
    rw [show 2^n-j-U n k = t+1 by unfold t; omega,Nat.succ_mul t]
    unfold W
    rw [show t * w n k + w n k + R n k = R n k + w n k + t*w n k by omega]

/-- All lengths, no hypotheses about the profile or hazards. -/
theorem exact_orders (n : Nat) : Runs (2^n) (full n) (law n) :=
  compile (distribution n) (book_counts n)

end Profiles
