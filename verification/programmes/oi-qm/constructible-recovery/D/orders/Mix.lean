import Std
/-!
Finite shared orders. All counts have a common denominator.
An instruction (i,j,d) means exchange the names i,j with probability 1/d.
A trace is read in chronological order, before the label is supplied.
-/
namespace Orders

abbrev Row := Nat → Nat

def pref (a : Row) : Nat → Nat
  | 0 => 0
  | n+1 => pref a n + a n

def exchange (i j k : Nat) := if k = i then j else if k = j then i else k

def decInc (a : Row) (i j k : Nat) :=
  if k = i then a k - 1 else if k = j then a k + 1 else a k

def debt (a b : Row) (m : Nat) := pref (fun k => b k - a k) m

inductive Runs (m : Nat) : Row → Row → Prop where
  | same {a b} : (∀ k, k < m → a k = b k) → Runs m a b
  | lottery {a b c} (i j d : Nat) : i < j → j < m → 0 < d →
    (∀ k, k < m → d * b k = (d - 1) * a k + a (exchange i j k)) →
    Runs m b c → Runs m a c

theorem exchange_twice (i j k : Nat) : exchange i j (exchange i j k) = k := by
  unfold exchange
  repeat' first | omega | split

theorem one_coin (a : Row) (i j : Nat) (_ij : i < j) (big : a j + 2 ≤ a i) :
    let d := a i - a j
    ∀ k, d * decInc a i j k = (d - 1) * a k + a (exchange i j k) := by
  intro d k
  have e : a i = d + a j := by unfold d; omega
  have dpos : 0 < d := by omega
  have h₁ : (d - 1) * a k + a k = d * a k := by
    simpa [Nat.sub_add_cancel dpos] using (Nat.add_mul (d - 1) 1 (a k)).symm
  by_cases x : k = i
  · subst k
    simp only [decInc,exchange,if_true,Nat.mul_sub,Nat.mul_one]
    omega
  by_cases y : k = j
  · subst k
    simp only [decInc,exchange,if_neg x,if_true,Nat.mul_add,Nat.mul_one]
    omega
  simp only [decInc,exchange,if_neg x,if_neg y,h₁]

theorem least_bad (a b : Row) (m : Nat) (d : 0 < debt a b m) :
    ∃ j, j < m ∧ a j < b j ∧ ∀ i, i < j → b i ≤ a i := by
  induction m with
  | zero => simp [debt,pref] at d
  | succ m ih =>
    by_cases h : 0 < debt a b m
    · obtain ⟨j,u,v,w⟩ := ih h
      exact ⟨j, by omega, v, w⟩
    have z : ∀ i, i < m → b i ≤ a i := by
      clear d ih
      induction m with
      | zero => intro i hi; omega
      | succ t step =>
        intro i hi
        simp only [debt,pref] at h
        by_cases q : i = t
        · subst i; omega
        exact step (by unfold debt; omega) i (by omega)
    exact ⟨m, by omega, by simp only [debt,pref] at h d; omega, z⟩

theorem surplus (a b : Row) (j : Nat) (p : pref b j < pref a j) :
    ∃ i, i < j ∧ b i < a i := by
  induction j with
  | zero => simp [pref] at p
  | succ t ih =>
    by_cases q : b t < a t
    · exact ⟨t, by omega, q⟩
    simp only [pref] at p
    obtain ⟨i,u,v⟩ := ih (by omega)
    exact ⟨i, by omega, v⟩

theorem prefix_move (a : Row) (i j : Nat) (pos : 0 < a i) (ij : i < j) (t : Nat) :
    pref (decInc a i j) t + (if i < t ∧ t ≤ j then 1 else 0) = pref a t := by
  induction t with
  | zero => simp [pref]
  | succ t ih =>
    simp only [pref,decInc]
    by_cases eq : t = i
    · subst t; simp only [if_true]; split at ih <;> split <;> omega
    simp only [if_neg eq]
    split at ih <;> (repeat' first | omega | split)

theorem drop_debt (a b : Row) (i j : Nat) (x : b i < a i) (y : a j < b j) (m : Nat) :
    debt (decInc a i j) b m + (if j < m then 1 else 0) = debt a b m := by
  have ne : i ≠ j := by intro q; subst i; omega
  induction m with
  | zero => simp [debt,pref]
  | succ t ih =>
    simp only [debt,pref] at ih ⊢
    rw [show decInc a i j t = (if t = i then a t - 1 else if t = j then a t + 1 else a t) from rfl]
    by_cases u : t = i
    · subst t
      simp only [if_true]
      split at ih <;> split <;> omega
    by_cases v : t = j
    · subst t; simp only [if_neg u,if_true]
      split at ih <;> split <;> omega
    simp only [if_neg u,if_neg v]
    split at ih <;> split <;> omega

theorem equal_done (a b : Row) (m : Nat) (d : debt a b m = 0)
    (e : pref a m = pref b m) : ∀ i, i < m → a i = b i := by
  induction m with
  | zero => intro i h; omega
  | succ t ih =>
    simp only [debt,pref] at d e
    have ge : pref b t ≤ pref a t := by
      have h : pref (fun k => b k - a k) t = 0 := by omega
      clear d e ih
      induction t with
      | zero => simp [pref]
      | succ j ih =>
        simp only [pref] at h ⊢
        have u := ih (by omega)
        omega
    intro i hi
    by_cases x : i = t
    · subst i; omega
    exact ih (by unfold debt; omega) (by omega) i (by omega)

theorem extend (a b : Row) (i t : Nat) (it : i < t) (x : b i < a i)
    (h : ∀ k, k < t → b k ≤ a k) : pref b t < pref a t := by
  have aux : ∀ r, r ≤ t → pref b r + (if i < r then 1 else 0) ≤ pref a r := by
    intro r
    induction r with
    | zero => simp [pref]
    | succ k ih =>
      intro hk
      have u := ih (by omega)
      have v := h k (by omega)
      simp only [pref]
      by_cases e : i = k
      · subst k; split at u <;> split <;> omega
      split at u <;> split <;> omega
  have g := aux t (Nat.le_refl t)
  rw [if_pos it] at g
  omega

theorem construct {m : Nat} (a b : Row)
    (desc : ∀ i j, i < j → j < m → b j ≤ b i)
    (major : ∀ t, t ≤ m → pref b t ≤ pref a t)
    (mass : pref a m = pref b m) : Runs m a b := by
  suffices ∀ r, ∀ v, debt v b m = r → (∀ t, t ≤ m → pref b t ≤ pref v t) →
      pref v m = pref b m → Runs m v b from this _ a rfl major mass
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    intro v eq dom total
    by_cases z : debt v b m = 0
    · exact .same (equal_done v b m z total)
    obtain ⟨j,jm,short,early⟩ := least_bad v b m (by omega)
    have hj := dom (j+1) jm
    simp only [pref] at hj
    obtain ⟨i,ij,long⟩ := surplus v b j (by omega)
    have gap := desc i j ij jm
    have next := drop_debt v b i j long short m
    rw [if_pos jm] at next
    have update := prefix_move v i j (by omega) ij
    refine .lottery (b := decInc v i j) i j (v i - v j) ij jm (by omega)
      (fun k _ => one_coin v i j ij (by omega) k) ?_
    refine ih _ (by rw [← eq]; exact Nat.lt_of_succ_le (Nat.le_of_eq next)) _ rfl ?_ ?_
    · intro t ht
      have u := update t
      split at u
      · rename_i h
        have pos := extend v b i t h.1 long (fun k hk => early k (by omega))
        omega
      · have e := dom t ht
        omega
    · have h := update m
      split at h <;> omega

end Orders
