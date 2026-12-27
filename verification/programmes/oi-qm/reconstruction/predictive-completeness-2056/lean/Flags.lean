import Predict

/-!
Single-use CHSH control and an exact shared flag. Neither hypothesis implies
the other. The flag operation is represented at the level of expected scores.
-/

namespace Predict

open SignCut Label

theorem except_one (f : Five Int) (q : Int) (j : Label)
    (h : ∀ i, i ≠ j → f i ≤ q) : total f - f j ≤ 4*q := by
  have ht := total_mono (f := fun i => if i = j then q else f i)
    (g := fun _ => q) (by
      intro i
      by_cases he : i = j
      · simp [he]
      · simpa only [if_neg he] using h i he)
  rw [replace_one f (fun _ => q) j, total_const] at ht
  omega

theorem except_two (f : Five Int) (q : Int) (i j : Label) (hne : j ≠ i)
    (h : ∀ k, k ≠ i → k ≠ j → f k ≤ q) :
    total f - f i - f j ≤ 3*q := by
  have ht := except_one (fun k => if k = i then q else f k) q j (by
    intro k hkj
    by_cases he : k = i
    · simp [he]
    · simpa only [if_neg he] using h k he hkj)
  rw [replace_one f (fun _ => q) i, if_neg hne] at ht
  omega

namespace Branch

def row (r : Branch) (i : Label) := total (r.corr i)
def col (r : Branch) (j : Label) := total (fun i => r.corr i j)
def whole (r : Branch) := total r.row

theorem sum_col (r : Branch) : total r.col = r.whole := by
  simp only [row, col, whole, total]
  omega

theorem off_whole (r : Branch) : r.off = r.whole - r.diag := by
  have he (j : Label) :
      total (fun i => if i = j then 0 else r.corr i j) = r.col j - r.corr j j := by
    rw [replace_one (fun i => r.corr i j) (fun _ => 0) j, Int.add_zero]
    rfl
  simp only [off, he, total_sub, sum_col, diag]

/-- The 60 orientations needed here, a subset of the ordinary CHSH family. -/
def controls (r : Branch) : Prop :=
  ∀ i j k, j ≠ i → k ≠ i → k ≠ j →
    r.corr i k + r.corr j i + r.corr j k - r.corr i i ≤ 2*r.mass

theorem sum_k (r : Branch) (h : r.controls) (i j : Label) (hne : j ≠ i) :
    r.row i + r.row j - 4*r.corr i i - r.corr i j + 2*r.corr j i - r.corr j j ≤
      6*r.mass := by
  have ht := except_two (fun k => r.corr i k + r.corr j i + r.corr j k - r.corr i i)
    (2*r.mass) i j hne (fun k => h i j k hne)
  rw [total_sub, total_const, total_add, total_add, total_const] at ht
  unfold row
  omega

theorem sum_jk (r : Branch) (h : r.controls) (i : Label) :
    2*r.row i + 2*r.col i + r.whole - 16*r.corr i i - r.diag ≤ 24*r.mass := by
  have ht := except_one (fun j => r.row i + r.row j - 4*r.corr i i - r.corr i j
    + 2 * r.corr j i - r.corr j j) (6*r.mass) i (r.sum_k h i)
  rw [total_sub, total_add, total_sub, total_sub, total_add, total_const,
    total_const, total_mul] at ht
  change 5*r.row i + r.whole - 5*(4*r.corr i i) - r.row i + 2*r.col i - r.diag -
    (r.row i + r.row i - 4*r.corr i i - r.corr i i + 2*r.corr i i - r.corr i i)
    ≤ 4*(6*r.mass) at ht
  omega

theorem chsh_average (r : Branch) (h : r.controls) :
    3*r.off - 4*r.diag ≤ 40*r.mass := by
  have ht := total_mono
    (f := fun i => 2*r.row i + 2*r.col i + r.whole - 16*r.corr i i - r.diag)
    (g := fun _ => 24*r.mass) (r.sum_jk h)
  rw [total_sub, total_sub, total_add, total_add, total_mul, total_mul,
    total_const, total_mul, total_const, total_const, sum_col] at ht
  rw [off_whole]
  simp only [whole, diag] at ht ⊢
  omega

/-- Only the branches outside the fully fixed class require this extra test. -/
def checked (r : Branch) : Prop := bias r.x ≠ 5*r.mass → r.controls

theorem checked_score (r : Branch) (h : r.checked) :
    15*r.off - 24*r.diag + 40*r.fixedMass ≤ 220*r.mass := by
  unfold fixedMass
  split
  · rename_i hf
    have hl := r.local_bound (r.all_fixed.mp hf)
    omega
  · rename_i hu
    have hc := r.chsh_average (h hu)
    have hd := r.diag_lower
    omega

/-- Common fixed reports score 25 per unit. Leave all other branches alone. -/
def modified (r : Branch) : Int := if bias r.x = 5*r.mass then 25*r.mass else r.S

theorem flag_gain (r : Branch) :
    5*r.S + 10*r.fixedMass - 5*r.mass - r.diag ≤ 5*r.modified := by
  unfold modified fixedMass S
  split
  · rename_i hf
    have hl := r.local_bound (r.all_fixed.mp hf)
    omega
  · have hd := r.diag_lower
    omega

end Branch

open Branch

/-- Sum unnormalized counts over a finite list of record values. -/
def pooled (f : Branch → Int) : List Branch → Int
  | [] => 0
  | r :: rs => f r + pooled f rs

theorem population (rs : List Branch) (j : Label) :
    (5*pooled off rs - 8*pooled diag rs + 32*pooled (fun r => r.hits j) rs ≤
      220*pooled mass rs) ∧
    (5*pooled off rs - 8*pooled diag rs + 80*pooled fixedMass rs ≤
      140*pooled mass rs) ∧
    (5*(2*pooled off rs - 3*pooled diag rs) + 10*pooled fixedMass rs -
      5*pooled mass rs - pooled diag rs ≤ 5*pooled modified rs) := by
  induction rs with
  | nil => simp [pooled]
  | cons r rs ih =>
    have hg := r.score_guess j
    have hf := r.score_fixed
    have hm := r.flag_gain
    simp only [pooled, L, S] at hg hf hm ⊢
    omega

theorem population_checked (rs : List Branch) (h : ∀ r ∈ rs, r.checked) :
    15*pooled off rs - 24*pooled diag rs + 40*pooled fixedMass rs ≤
      220*pooled mass rs := by
  induction rs with
  | nil => simp [pooled]
  | cons r rs ih =>
    have hr := r.checked_score (h r (by simp))
    have hs := ih (fun u hu => h u (List.mem_cons_of_mem r hu))
    simp only [pooled]
    omega

/-- Only the two pooled product sums are required for the specialization. -/
def endpoint (rs : List Branch) : Prop :=
  11*pooled off rs = 100*pooled mass rs ∧ 11*pooled diag rs = -25*pooled mass rs

theorem endpoint_bounds (rs : List Branch) (j : Label) (h : endpoint rs) :
    (44*pooled (fun r => r.hits j) rs ≤ 43*(5*pooled mass rs)) ∧
    (22*pooled fixedMass rs ≤ 21*pooled mass rs) ∧
    ((∀ r ∈ rs, r.checked) → 11*pooled fixedMass rs ≤ 8*pooled mass rs) ∧
    (pooled modified rs ≤ 25*pooled mass rs →
      11*pooled fixedMass rs ≤ 3*pooled mass rs) := by
  have hp := population rs j
  unfold endpoint at h
  refine ⟨by omega, by omega, ?_, ?_⟩
  · intro hc
    have hb := population_checked rs hc
    omega
  · intro hm
    omega

theorem half_bounds (rs : List Branch) (j : Label)
    (ho : pooled off rs = 10*pooled mass rs)
    (hd : 2*pooled diag rs = -5*pooled mass rs) :
    16*pooled (fun r => r.hits j) rs ≤ 15*(5*pooled mass rs) ∧
    8*pooled fixedMass rs ≤ 7*pooled mass rs := by
  have hp := population rs j
  omega

#check Branch.chsh_average
#check Branch.flag_gain
#check population
#check population_checked
#check endpoint_bounds
#check half_bounds
#print axioms Branch.chsh_average
#print axioms Branch.flag_gain
#print axioms population
#print axioms population_checked
#print axioms endpoint_bounds
#print axioms half_bounds

/-! Imperfect flags. The Boolean is part of each pre-input record.
This allows identical tables with different tags. Error and matched
agreement below are joint counts on marked branches, without conditioning
on the event that a branch was marked. -/

abbrev Tagged := List (Bool × Branch)

def original (xs : Tagged) := xs.map Prod.snd

def marked : Tagged → List Branch
  | [] => []
  | (f,r) :: xs => if f then r :: marked xs else marked xs

def replaced : Tagged → Int
  | [] => 0
  | (f,r) :: xs => (if f then 25*r.mass else r.S) + replaced xs

def matched (rs : List Branch) := 5*pooled mass rs + pooled diag rs

def errors (ys : List Branch) (j : Label) :=
  5*pooled mass ys - pooled (fun r => r.hits j) ys

theorem imperfect_gain (xs : Tagged) (j : Label) :
    matched (marked xs) ≤ matched (original xs) ∧
    5*(2*pooled off (original xs) - 3*pooled diag (original xs)) +
    10*pooled mass (marked xs) - matched (marked xs) - 64*errors (marked xs) j ≤
      5*replaced xs := by
  induction xs with
  | nil => simp [matched, marked, original, errors, pooled, replaced]
  | cons tag xs ih =>
    obtain ⟨f,r⟩ := tag
    have hd := r.diag_lower
    have hg := r.score_guess j
    unfold L at hg
    cases f <;> simp [matched, marked, original, errors, pooled, replaced, S] at ih ⊢ <;> omega

theorem imperfect_chsh (xs : Tagged) (j : Label)
    (h : ∀ r, (false,r) ∈ xs → r.controls) :
    15*pooled off (original xs) - 20*pooled diag (original xs) +
      40*pooled mass (marked xs) ≤ 200*pooled mass (original xs) +
      4*matched (marked xs) + 96*errors (marked xs) j := by
  induction xs with
  | nil => simp [matched, marked, original, errors, pooled]
  | cons tag xs ih =>
    obtain ⟨f,r⟩ := tag
    have hi := ih (fun s hs => h s (List.mem_cons_of_mem _ hs))
    cases f
    · have hc := r.chsh_average (h r (by simp))
      simp [matched, marked, original, errors, pooled] at hi ⊢
      omega
    · have hg := r.score_guess j
      unfold L at hg
      simp [matched, marked, original, errors, pooled] at hi ⊢
      omega

theorem imperfect_endpoint (xs : Tagged) (j : Label) (he : endpoint (original xs)) :
    (replaced xs ≤ 25*pooled mass (original xs) →
      55*pooled mass (marked xs) ≤ 15*pooled mass (original xs) + 352*errors (marked xs) j) ∧
    ((∀ r, (false,r) ∈ xs → r.controls) →
      55*pooled mass (marked xs) ≤ 40*pooled mass (original xs) + 132*errors (marked xs) j) := by
  have hg := imperfect_gain xs j
  simp only [matched, endpoint] at he hg
  constructor
  · intro hm
    omega
  · intro hc
    have hb := imperfect_chsh xs j hc
    unfold matched at hb
    omega

#check imperfect_gain
#check imperfect_chsh
#check imperfect_endpoint
#print axioms imperfect_gain
#print axioms imperfect_chsh
#print axioms imperfect_endpoint

end Predict
