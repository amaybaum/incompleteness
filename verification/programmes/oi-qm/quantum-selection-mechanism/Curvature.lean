import Std

/- The entries concern one ordered pair a,b before sign symmetrization.
   pos and neg stand for 20 times the two second derivatives. -/
namespace Curvature

structure Entry where
  aa : Rat
  bb : Rat
  ab : Rat
  cross : Rat
  pos : Rat
  neg : Rat

def Valid (e : Entry) (slack : Rat) : Prop :=
  e.pos = e.aa - 3*e.bb + 2*e.ab + 6*e.cross ∧
  e.neg = e.aa - 3*e.bb - 2*e.ab + 6*e.cross ∧
  -slack ≤ e.pos ∧ -slack ≤ e.neg

def total (f : Entry → Rat) : List Entry → Rat
 | [] => 0
 | e :: l => f e + total f l

theorem budget (l : List Entry) (s : Rat)
    (valid : ∀ e ∈ l, Valid e s) :
    3*total Entry.bb l ≤ total Entry.aa l + 6*total Entry.cross l +
      total (fun _ => s) l := by
  induction l with
  | nil => simp [total] <;> grind only
  | cons e l ih =>
    have he := valid e (by simp)
    obtain ⟨h₁,h₂,h₃,h₄⟩ := he
    have hb := ih (by
      intro x hx
      exact valid x (by simp [hx]))
    simp only [total]
    grind only

/-- The three identities are the two diagonal multiplicity counts and
    the squared tensor norm identity. If all tested derivatives are at
    least -s/20, their total slack must cover this deficit. -/
theorem deficit (l : List Entry) (s r k : Rat)
    (valid : ∀ e ∈ l, Valid e s)
    (ha : total Entry.aa l = k*r)
    (hb : total Entry.bb l = k*r)
    (hc : total Entry.cross l = r) :
    2*(k-3)*r ≤ total (fun _ => s) l := by
  have h := budget l s valid
  have e : 2*(k-3)*r = 2*(k*r) - 6*r := by grind
  grind only

/-- k counts the other axes per input axis. -/
theorem noContact (l : List Entry) (r k : Rat)
    (hr : 0 < r) (hk : 4 ≤ k)
    (ha : total Entry.aa l = k*r)
    (hb : total Entry.bb l = k*r)
    (hc : total Entry.cross l = r) :
    ¬ (∀ e ∈ l, Valid e 0) := by
  intro valid
  have h := deficit l 0 r k valid ha hb hc
  have zero : ∀ xs, total (fun _ => 0) xs = 0 := by
    intro xs
    induction xs with
    | nil => rfl
    | cons e xs ih => simp [total, ih] <;> grind only
  rw [zero] at h
  have hj : 2 ≤ 2*(k-3) := by grind
  have hp := Rat.mul_le_mul_of_nonneg_right hj (Rat.le_of_lt hr)
  grind only

#print axioms budget
#print axioms deficit
#print axioms noContact
end Curvature
