import Std

/- Exact multiplicative information inequality. No logarithm or probability axioms. -/
namespace Integrated

private theorem extract (a : Nat) (xs : List Nat) (h : a ∈ xs) :
    ∃ ys : List Nat, xs.length = ys.length+1 ∧
      xs.sum = a+ys.sum ∧ xs.prod = a*ys.prod := by
  obtain ⟨l,r,rfl⟩ := List.mem_iff_append.mp h
  exact ⟨l++r, by simp; omega, by simp; omega, by simp; ac_rfl⟩

private theorem small (m : Nat) (l : List Nat) (h : ¬∃ a ∈ l, m < a) :
    l.prod ≤ m^l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.prod_cons, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm a]
    exact Nat.mul_le_mul (ih fun ⟨b,hb,lt⟩ => h ⟨b, by simp [hb],lt⟩)
      (Nat.le_of_not_gt fun lt => h ⟨a,by simp,lt⟩)

private theorem big (m : Nat) (l : List Nat) (h : ¬∃ a ∈ l, a < m) :
    l.length*m ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons,List.length_cons,Nat.succ_mul]
    have ht := ih fun ⟨b,hb,lt⟩ => h ⟨b,by simp [hb],lt⟩
    have ha := Nat.le_of_not_gt (show ¬ a < m from fun lt => h ⟨a,by simp,lt⟩)
    omega

theorem mean_product (m : Nat) (l : List Nat) (hs : l.sum ≤ l.length*m) :
    l.prod ≤ m^l.length := by
  by_cases hh : ∃ a ∈ l, m < a
  · obtain ⟨a,ha,ma⟩ := hh
    obtain ⟨t,hl,hsum,hprod⟩ := extract a l ha
    rw [hl, Nat.succ_mul, hsum] at hs
    by_cases h : ∃ b ∈ t, b < m
    · obtain ⟨b,hb,bm⟩ := h
      obtain ⟨s,ht,ts,tp⟩ := extract b t hb
      rw [ts] at hs
      have hs' : ((a-m+b)::s).sum ≤ ((a-m+b)::s).length*m := by
        simp only [List.sum_cons,List.length_cons]
        rw [← ht]
        omega
      have ih := mean_product m ((a-m+b)::s) hs'
      have hmul : a*b ≤ m*(a-m+b) := by
        have aux := Nat.mul_le_mul_left (a-m) (Nat.le_of_lt bm)
        rw [Nat.sub_mul, Nat.mul_comm (a-m)] at aux
        rw [Nat.mul_add]
        omega
      rw [hprod,tp,hl,Nat.pow_succ,Nat.mul_comm (m^t.length),ht]
      simp only [List.prod_cons,List.length_cons] at ih
      rw [← Nat.mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_right _ hmul)
        (by rw [Nat.mul_assoc]; exact Nat.mul_le_mul_left m ih)
    · have := big m t h
      omega
  · exact small m l hh
termination_by l.length
decreasing_by simp only [List.length_cons]; omega

variable {α : Type}

def mass (xs : List α) (c : α → Nat) := (xs.map c).sum
def geom (xs : List α) (c v : α → Nat) := (xs.map fun x => v x ^ c x).prod

private def trials (xs : List α) (c v : α → Nat) (s n : Nat) : List Nat :=
  xs.flatMap fun x => List.replicate (c x) ((s/c x)*n*v x)

private theorem reps (k a : Nat) :
    (List.replicate k a).sum = k*a ∧ (List.replicate k a).prod = a^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ]
    simp only [List.sum_cons,List.prod_cons,ih.1,ih.2,Nat.succ_mul,Nat.pow_succ]
    exact ⟨Nat.add_comm _ _,Nat.mul_comm _ _⟩

private theorem trial_facts (xs : List α) (c v : α → Nat) (s n : Nat)
    (hd : ∀ x ∈ xs, c x ∣ s) :
    (trials xs c v s n).length = mass xs c ∧
    (trials xs c v s n).sum = s*n*mass xs v ∧
    geom xs c c * (trials xs c v s n).prod = (s*n)^mass xs c * geom xs c v := by
  induction xs with
  | nil => simp [trials,mass,geom]
  | cons x xs ih =>
    obtain ⟨hl,hs,hp⟩ := ih fun y hy => hd y (by simp [hy])
    have hx := Nat.mul_div_cancel' (hd x (by simp))
    let a := (s/c x)*n*v x
    have ha : c x * a = s*n*v x := by
      unfold a
      rw [← Nat.mul_assoc, ← Nat.mul_assoc, hx]
    have eq : trials (x::xs) c v s n = List.replicate (c x) a ++ trials xs c v s n := by
      simp [trials,a]
    rw [eq,List.length_append,List.length_replicate,hl,List.sum_append,(reps _ _).1,
      ha,hs,List.prod_append,(reps _ _).2]
    simp only [mass,geom,List.map_cons,List.sum_cons,List.prod_cons] at *
    refine ⟨True.intro, (Nat.mul_add ..).symm, ?_⟩
    rw [Nat.pow_add]
    have e : c x ^ c x * a ^ c x = (s*n)^c x * v x ^ c x := by
      rw [← Nat.mul_pow,ha,Nat.mul_pow]
    rw [Nat.mul_mul_mul_comm, e, hp]
    ac_rfl

private theorem common (xs : List α) (c : α → Nat) (hc : ∀ x ∈ xs, 0 < c x) :
    ∃ s : Nat, 0 < s ∧ ∀ x ∈ xs, c x ∣ s := by
  induction xs with
  | nil => exact ⟨1, by decide, by simp⟩
  | cons x xs ih =>
    obtain ⟨s,hs,hd⟩ := ih fun y hy => hc y (by simp [hy])
    refine ⟨c x*s,Nat.mul_pos (hc x (by simp)) hs,?_⟩
    intro y hy
    rcases List.mem_cons.mp hy with h|h
    · rw [h]; exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_mul_left_of_dvd (hd y h) _

/-- Multiply through by all denominators in the weighted log-sum inequality.
For positive row counts c and code weights v of total at most q, N = sum c.
N^N times the product of v^c is at most q^N times the product of c^c. -/
theorem coding (xs : List α) (c v : α → Nat) (q : Nat)
    (hc : ∀ x ∈ xs, 0 < c x) (hq : mass xs v ≤ q) :
    (mass xs c)^(mass xs c) * geom xs c v ≤ q^(mass xs c) * geom xs c c := by
  obtain ⟨s,hs,hd⟩ := common xs c hc
  let n := mass xs c
  obtain ⟨hl,ht,hp⟩ := trial_facts xs c v s n hd
  have h : (trials xs c v s n).sum ≤ (trials xs c v s n).length*(s*q) := by
    rw [ht,hl]
    apply Nat.le_trans (Nat.mul_le_mul_left (s*n) hq)
    exact Nat.le_of_eq (by unfold n; ac_rfl)
  have h1 := mean_product (s*q) _ h
  rw [hl] at h1
  have h2 := Nat.mul_le_mul_left (geom xs c c) h1
  rw [hp,Nat.mul_pow,Nat.mul_pow,Nat.mul_assoc] at h2
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (n:=mass xs c) hs)
  exact Nat.le_trans h2 (Nat.le_of_eq (by ac_rfl))
#print axioms coding
end Integrated
