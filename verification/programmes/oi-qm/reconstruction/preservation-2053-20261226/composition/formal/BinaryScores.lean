import BinaryChannel

/- Four signs on one common sample. Positivity is used in the score
   inequalities. Independence and fairness of the labels imply the much
   weaker zero product moment sufficient for those inequalities. -/
open Lean.Grind Std Exclusion FiniteRun BinaryChannel
open AddCommGroup AddCommMonoid OrderedRing
namespace BinaryScores
variable {X Y R : Type} [CommRing R]

def corr (m : Run X R) (u v : X → R) : R := m.eval (fun z => u z * v z)
def both (u v : X → R) (z : X) := u z * v z
def signs (u : X → R) : Prop := ∀ z, u z = 1 ∨ u z = -1

theorem eval_sub (m : Run X R) (f g : X → R) :
    m.eval (fun z => f z - g z) = m.eval f - m.eval g := by
  have h := m.plus (fun z => f z - g z) g
  simp only [sub_add_cancel] at h
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def positive (m : Run X R) : Prop :=
  ∀ f, (∀ x, 0 ≤ f x) → 0 ≤ m.eval f

theorem positive_table (t : Space X) (g : X → R) (h : ∀ x, 0 ≤ g x) :
    positive (table t g) :=
  fun _ hf => positive_total _ _ (fun x => mul_nonneg (h x) (hf x))

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem positive_bind (m : Run X R) (k : X → Run Y R)
    (hm : positive m) (hk : ∀ x, positive (k x)) : positive (bind m k) :=
  fun f hf => hm _ fun x => hk x f hf

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem positive_push (m : Run X R) (k : X → Y)
    (hm : positive m) : positive (push m k) :=
  fun _ hf => hm _ fun x => hf (k x)

theorem unit_error {u x : R} (hu : u = 1 ∨ u = -1) (hx : x = 1 ∨ x = -1) :
    0 ≤ 1 - u*x := by
  rcases hu with rfl|rfl <;> rcases hx with rfl|rfl <;> grind

theorem diagonal (m : Run X R) (p : positive m) (norm : mass m = 1)
    (u v x y : X → R) (su : signs u) (sv : signs v) (sx : signs x) (sy : signs y) :
    corr m u x + corr m v y - 1 ≤ corr m (both u v) (both x y) := by
  have h := p (fun z => (1 + both u v z * both x y z) - u z * x z - v z * y z)
    (by
      intro z
      have := mul_nonneg (unit_error (su z) (sx z)) (unit_error (sv z) (sy z))
      unfold both
      grind)
  rw [eval_sub, eval_sub, Run.plus] at h
  unfold mass at norm
  unfold corr
  grind

theorem off_diag (m : Run X R) (p : positive m) (norm : mass m = 1)
    (u v y : X → R) (su : signs u) (sv : signs v) (sy : signs y) (uv : corr m u v = 0) :
    -(1 - corr m v y) ≤ corr m u y ∧ corr m u y ≤ 1 - corr m v y := by
  have h (t : R) (st : t = 1 ∨ t = -1) :
      0 ≤ 1 - corr m v y + t * (corr m u y - corr m u v) := by
    have a := p (fun z => 1 - v z * y z + t * (u z * y z - u z * v z))
      (by
        intro z
        have su' := su z
        have sv' := sv z
        have sy' := sy z
        rcases su' with h|h <;> rcases sv' with k|k <;> rcases sy' with n|n <;>
          rcases st with rfl|rfl <;> rw [h,k,n] <;> grind)
    rw [Run.plus, eval_sub, Run.mult, eval_sub] at a
    unfold mass at norm
    rw [norm] at a
    exact a
  have l := h 1 (.inl rfl)
  have r := h (-1) (.inr rfl)
  rw [uv] at l r
  grind

/-- The two cross terms may have either sign. -/
theorem lower (a b r s c : R) (d : a+b-1 ≤ c)
    (hr : -(1-b) ≤ r ∧ r ≤ 1-b) (hs : -(1-a) ≤ s ∧ s ≤ 1-a)
    (above : 1 < a+b) :
    0 < (a+b-1)^2 ∧ (a+b-1)^2 ≤ c*(a*b-r*s) := by
  have i := mul_nonneg (show 0 ≤ (1-b)-r by grind) (show 0 ≤ (1-a)+s by grind)
  have j := mul_nonneg (show 0 ≤ (1-b)+r by grind) (show 0 ≤ (1-a)-s by grind)
  have e : 0 ≤ a*b-r*s-(a+b-1) := by grind
  have f := mul_nonneg (show 0 ≤ c by grind) e
  have g := mul_nonneg (show 0 ≤ c-(a+b-1) by grind) (show 0 ≤ a+b-1 by grind)
  exact ⟨sq_pos (by grind), by rw [Semiring.pow_two]; grind⟩

theorem bounds (m : Run X R) (p : positive m) (norm : mass m = 1)
    (u v x y : X → R) (su : signs u) (sv : signs v) (sx : signs x) (sy : signs y)
    (uv : corr m u v = 0) :
    let a := corr m u x
    let b := corr m v y
    let r := corr m u y
    let s := corr m v x
    let c := corr m (both u v) (both x y)
    a+b-1 ≤ c ∧ (-(1-b) ≤ r ∧ r ≤ 1-b) ∧ (-(1-a) ≤ s ∧ s ≤ 1-a) := by
  have vu : corr m v u = 0 := by
    unfold corr at *
    simpa only [CommSemiring.mul_comm] using uv
  exact ⟨diagonal m p norm u v x y su sv sx sy, off_diag m p norm u v y su sv sy uv,
    off_diag m p norm v u x sv su sx vu⟩

end BinaryScores
