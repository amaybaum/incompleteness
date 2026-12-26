import Witnesses

/-!
The CHSH witnesses pass both signs for every permutation of the selected
settings. Quantifying over ordered pairs puts the odd coefficient at any
corner. The two rows must be distinct, as must the two columns.
-/

namespace Predict.Witnesses
open Branch SignCut Label

def orientations (r : Branch) : Prop :=
  ∀ i j k l, i ≠ j → k ≠ l →
    let q := r.corr i k + r.corr i l + r.corr j k - r.corr j l
    (-2*r.mass ≤ q ∧ q ≤ 2*r.mass)

def safe (rs : List Branch) := ∀ r ∈ rs, orientations r

theorem safe_checked {rs : List Branch} (h : safe rs) : ∀ r ∈ rs, r.checked := by
  intro r hr _ i j k hji hki _
  have hc := (h r hr j i k i hji hki).2
  omega

theorem safe_append {rs ss : List Branch} (h : safe rs) (h' : safe ss) :
    safe (rs ++ ss) := by
  intro r hr
  rcases List.mem_append.mp hr with hr | hr
  · exact h r hr
  · exact h' r hr

theorem determined_safe (n : Nat) (x y : Five Bool) : orientations (determined n x y) := by
  intro i j k l _ _
  simp only [corr, mass, determined]
  cases x i <;> cases x j <;> cases y k <;> cases y l <;>
    simp [point, Cell.prod] <;> omega

theorem aligned_safe (n : Nat) : safe (aligned n) := by
  simp [safe, aligned, determined_safe]

theorem lists_safe : safe lists := by
  simp [safe, lists, pair, determined_safe]

theorem residual_corr (u v w z : Nat) (h : u+v=w+z) (i j : Label) :
    (residual u v w z h).corr i j =
      if i = j then 2*(u : Int)-2*v else 2*(w : Int)-2*z := by
  simp only [corr, residual]
  split <;> simp only [Cell.prod, fair] <;> omega

theorem ch_tail_safe : orientations (residual 0 6 4 2 rfl) := by
  intro i j k l hij _
  have hb (s t : Label) :
      -12 ≤ (residual 0 6 4 2 rfl).corr s t ∧ (residual 0 6 4 2 rfl).corr s t ≤ 4 := by
    rw [residual_corr]
    split <;> decide
  have hs : -8 ≤ (residual 0 6 4 2 rfl).corr i k + (residual 0 6 4 2 rfl).corr j k := by
    rw [residual_corr, residual_corr]
    by_cases he : i = k
    · have hne : j ≠ k := fun h => hij (he.trans h.symm)
      rw [if_pos he, if_neg hne]
      decide
    · rw [if_neg he]
      split <;> decide
  have hm : (residual 0 6 4 2 rfl).mass = 12 := rfl
  have h1 := hb i k
  have h2 := hb i l
  have h3 := hb j k
  have h4 := hb j l
  omega

theorem extra_tail_safe : orientations (residual 2 6 6 2 rfl) := by
  intro i j k l _ _
  have hb (s t : Label) :
      -8 ≤ (residual 2 6 6 2 rfl).corr s t ∧ (residual 2 6 6 2 rfl).corr s t ≤ 8 := by
    rw [residual_corr]
    split <;> decide
  have hm : (residual 2 6 6 2 rfl).mass = 16 := rfl
  have h1 := hb i k
  have h2 := hb i l
  have h3 := hb j k
  have h4 := hb j l
  omega

theorem ch_safe : safe ch := by
  apply safe_append (safe_append (aligned_safe _) lists_safe)
  simp [safe, ch_tail_safe]

theorem extra_safe : safe extra := by
  apply safe_append (safe_append (aligned_safe _) lists_safe)
  simp [safe, extra_tail_safe]

theorem ns_not_safe : ¬ safe ns := by
  intro h
  have hr : residual 0 2 2 0 rfl ∈ ns := by simp [ns]
  have hx := (h _ hr b a c a (by decide) (by decide)).2
  exact (by decide : ¬ ((residual 0 2 2 0 rfl).corr b c +
    (residual 0 2 2 0 rfl).corr b a + (residual 0 2 2 0 rfl).corr a c -
    (residual 0 2 2 0 rfl).corr a a ≤ 2*(residual 0 2 2 0 rfl).mass)) hx

#check safe_checked
#check ch_safe
#check extra_safe
#check ns_not_safe
#print axioms safe_checked
#print axioms ch_safe
#print axioms extra_safe
#print axioms ns_not_safe

/-- Both tag values occur. The same fair endpoint table is used for each.
The Boolean tag need not be a truthful claim of full predictability. -/
def noisy : Tagged :=
  [(true, residual 3 8 8 3 rfl), (false, residual 3 8 8 3 rfl)]

theorem noisy_example :
    endpoint (original noisy) ∧ pooled mass (original noisy) = 44 ∧
    pooled mass (marked noisy) = 22 ∧ matched (marked noisy) = 60 ∧
    errors (marked noisy) a = 55 ∧ replaced noisy = 25*44 ∧
    (∀ r, (false,r) ∈ noisy → r.controls) := by
  refine ⟨by unfold endpoint; decide, by decide, by decide, by decide, by decide,
    by decide, ?_⟩
  intro r hr
  simp [noisy] at hr
  subst r
  intro i j k _ _ _
  have hb (s t : Label) :
      -10 ≤ (residual 3 8 8 3 rfl).corr s t ∧ (residual 3 8 8 3 rfl).corr s t ≤ 10 := by
    rw [residual_corr]
    split <;> decide
  have hm : (residual 3 8 8 3 rfl).mass = 22 := rfl
  have h1 := hb i k
  have h2 := hb j i
  have h3 := hb j k
  have h4 := hb i i
  omega

#check noisy_example
#print axioms noisy_example
end Predict.Witnesses
