import OIBridge.BasicRuleFronts

/-!
# Standing supply under the basic rule

The rule: `x_{t+1} = A x_t - x_{t-1}` on `ℤ^d`, `A` the sum over the `2d` neighbours (`bstep`, imported).
A state `(p, y) : Cf d R` holds the values one step ago and now, at all cells (no finiteness).
A *quantity* `u = (a, b)` is a finite linear combination `∑ a(x) p(x) + ∑ b(x) y(x)` of these values
(`val`). The finite coefficient lists `a, b` are stored as Laurent polynomials, `single x r` standing
for the coefficient `r` at cell `x`; so multiplication by `single n 1` is the shift by `n` cells.
`w` is the pairing of two quantities; `u, v` *commute* if `w u v = 0`.
`back u` is the quantity which, read now, equals `u` read one step later (`val_back`).
-/

open Finset BasicRuleFronts

noncomputable section

namespace Supply

variable {d : ℕ} {R : Type*} [CommRing R]

/-- Finite coefficient lists on `ℤ^d` (Laurent polynomials in `d` variables). -/
abbrev L (d : ℕ) (R : Type*) [CommRing R] := AddMonoidAlgebra R (Fin d → ℤ)

/-- Quantities: coefficients of the values one step ago, and of the values now. -/
abbrev Qy (d : ℕ) (R : Type*) [CommRing R] := L d R × L d R

/-- `∑ x, a(x) f(x)`, a finite sum. -/
def dot (a : L d R) (f : (Fin d → ℤ) → R) : R := a.coeff.sum fun x c => c * f x

/-- The value of the quantity `u` in the state `s`. -/
def val (u : Qy d R) (s : Cf d R) : R := dot u.1 s.1 + dot u.2 s.2

/-- The pairing kept by the rule: `∑ (a b' - b a')`. -/
def w (u v : Qy d R) : R := dot u.1 v.2.coeff - dot u.2 v.1.coeff

/-- Shift by `n` cells. -/
def sh (n : Fin d → ℤ) (u : Qy d R) : Qy d R := (AddMonoidAlgebra.single n (1 : R) : L d R) • u

/-- The sum of the `2d` shifts by `N` cells along the axes. -/
def nbr (d : ℕ) (R : Type*) [CommRing R] (N : ℕ) : L d R :=
  ∑ i, (AddMonoidAlgebra.single ((N : ℤ) • Pi.single i 1) 1
    + AddMonoidAlgebra.single (-((N : ℤ) • Pi.single i 1)) 1)

/-- One step of the rule, seen on quantities. -/
def back : Qy d R ≃ₗ[L d R] Qy d R where
  toFun u := (-u.2, u.1 + nbr d R 1 * u.2)
  invFun u := (u.2 + nbr d R 1 * u.1, -u.1)
  left_inv u := by ext1 <;> simp
  right_inv u := by ext1 <;> simp
  map_add' u v := by ext1 <;> simp <;> ring
  map_smul' c u := by ext1 <;> simp <;> ring

lemma back_apply (u : Qy d R) : back u = (-u.2, u.1 + nbr d R 1 * u.2) := rfl

/-! ### Linear bookkeeping -/

lemma dot_add (a b : L d R) (f) : dot (a + b) f = dot a f + dot b f := by
  unfold dot
  rw [AddMonoidAlgebra.coeff_add]
  exact Finsupp.sum_add_index' (by simp) (by intros; ring)

lemma dot_single (x : Fin d → ℤ) (c : R) (f) : dot (AddMonoidAlgebra.single x c) f = c * f x := by
  simp [dot, AddMonoidAlgebra.coeff_single, Finsupp.sum_single_index]

lemma dot_zero (f : (Fin d → ℤ) → R) : dot (0 : L d R) f = 0 := by simp [dot]

lemma dot_neg (a : L d R) (f) : dot (-a) f = -dot a f := by
  have := dot_add (-a) a f
  rw [neg_add_cancel, dot_zero] at this
  exact eq_neg_of_add_eq_zero_left this.symm

lemma dot_sub_right (a : L d R) (f g : (Fin d → ℤ) → R) :
    dot a (fun x => f x - g x) = dot a f - dot a g := by
  simp [dot, Finsupp.sum, mul_sub, Finset.sum_sub_distrib]

/-- Reading the mirror image. -/
def flip : L d R →+* L d R :=
  AddMonoidAlgebra.mapDomainRingHom R (negAddMonoidHom : (Fin d → ℤ) →+ (Fin d → ℤ))

lemma flip_single (x : Fin d → ℤ) (c : R) :
    flip (AddMonoidAlgebra.single x c) = AddMonoidAlgebra.single (-x) c := by
  simp [flip, AddMonoidAlgebra.mapDomain_single]

lemma flip_coeff (a : L d R) (x : Fin d → ℤ) : (flip a).coeff x = a.coeff (-x) := by
  induction a using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single y c => simp [flip_single, Finsupp.single_apply, neg_eq_iff_eq_neg]

lemma flip_flip (a : L d R) : flip (flip a) = a := by
  ext x; simp [flip_coeff]

lemma flip_nbr (N : ℕ) : flip (nbr d R N) = nbr d R N := by
  simp only [nbr, map_sum, map_add, flip_single, neg_neg]
  exact Finset.sum_congr rfl fun i _ => add_comm _ _

lemma dot_shift (a b : L d R) (n : Fin d → ℤ) :
    dot a (AddMonoidAlgebra.single n 1 * b).coeff = (a * flip b).coeff n := by
  induction a using AddMonoidAlgebra.induction_linear with
  | zero => simp [dot_zero]
  | add a a' ha hb => simp [dot_add, ha, hb, add_mul]
  | single y c =>
    rw [dot_single, AddMonoidAlgebra.coeff_single_mul_apply,
      AddMonoidAlgebra.coeff_single_mul_apply, flip_coeff]
    simp [add_comm]

/-- All pairings of `u` with the translates of `v` at once. -/
def H (u v : Qy d R) : L d R := u.1 * flip v.2 - u.2 * flip v.1

lemma w_sh (u v : Qy d R) (n : Fin d → ℤ) : w u (sh n v) = (H u v).coeff n := by
  simp only [w, sh, H, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, dot_shift,
    AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply]

lemma sh_zero (u : Qy d R) : sh 0 u = u := by
  simp [sh, ← AddMonoidAlgebra.one_def]

lemma w_eq (u v : Qy d R) : w u v = (H u v).coeff 0 := by rw [← w_sh, sh_zero]

lemma H_smul_left (c : L d R) (u v : Qy d R) : H (c • u) v = c * H u v := by
  simp only [H, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma H_smul_right (c : L d R) (u v : Qy d R) : H u (c • v) = flip c * H u v := by
  simp only [H, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_mul]; ring

lemma H_swap (u v : Qy d R) : H v u = -flip (H u v) := by
  simp only [H, map_sub, map_mul, flip_flip]; ring

lemma H_add_right (u v v' : Qy d R) : H u (v + v') = H u v + H u v' := by
  simp only [H, Prod.fst_add, Prod.snd_add, map_add]; ring

lemma H_add_left (u u' v : Qy d R) : H (u + u') v = H u v + H u' v := by
  simp only [H, Prod.fst_add, Prod.snd_add]; ring

lemma H_back (u v : Qy d R) : H (back u) (back v) = H u v := by
  simp only [H, back_apply, map_add, map_neg, map_mul, flip_nbr]; ring

lemma H_pow (s : ℤ) (u v : Qy d R) : H ((back ^ s) u) ((back ^ s) v) = H u v := by
  let G : Subgroup (Qy d R ≃ₗ[L d R] Qy d R) :=
    { carrier := {g | ∀ u v, H (g u) (g v) = H u v}
      one_mem' := fun _ _ => rfl
      mul_mem' := fun {g h} hg hh u v => (hg _ _).trans (hh u v)
      inv_mem' := fun {g} hg u v => by
        have := hg (g⁻¹ u) (g⁻¹ v)
        rw [← LinearEquiv.mul_apply, ← LinearEquiv.mul_apply, mul_inv_cancel] at this
        exact this.symm }
  exact (G.zpow_mem (show back ∈ G from H_back) s) u v

/-- **The rule keeps the pairing**, at every time step `s`, forwards or backwards. -/
theorem w_pow (s : ℤ) (u v : Qy d R) : w ((back ^ s) u) ((back ^ s) v) = w u v := by
  rw [w_eq, w_eq, H_pow]

/-! ### What `back` means for values -/

lemma dot_nbr (b : L d R) (f : (Fin d → ℤ) → R) :
    dot (nbr d R 1 * b) f = dot b fun x => ∑ i, (f (x + Pi.single i 1) + f (x - Pi.single i 1)) := by
  induction b using AddMonoidAlgebra.induction_linear with
  | zero => simp [dot_zero]
  | add a a' ha hb => simp [dot_add, ha, hb, mul_add]
  | single y c =>
    have hs : ∀ (s : Finset (Fin d)) (g : Fin d → L d R), dot (∑ i ∈ s, g i) f = ∑ i ∈ s, dot (g i) f :=
      fun s g => map_sum (AddMonoidHom.mk' (fun a => dot a f) fun a b => dot_add a b f) g s
    rw [dot_single, nbr, Finset.sum_mul, hs, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [add_mul, dot_add, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single,
      dot_single, dot_single]
    simp [mul_add, add_comm, sub_eq_add_neg]

/-- `u` read after one step of the rule equals `back u` read now. -/
theorem val_back (u : Qy d R) (s : Cf d R) : val u (bstep s) = val (back u) s := by
  simp only [val, back_apply, bstep, dot_add, dot_neg, dot_nbr, dot_sub_right]; ring

/-- `u` read `t` steps later (`t` any whole number) equals `back ^ t u` read now. -/
theorem val_pow (t : ℤ) (u : Qy d R) (s : Cf d R) : val u (FZ t s) = val ((back ^ t) u) s := by
  have h1 : ∀ (t : ℤ) u (s : Cf d R), val u (FZ (t + 1) s) = val (back u) (FZ t s) := fun t u s => by
    rw [add_comm, FZ_add, FZ_one]; exact val_back u _
  induction t using Int.induction_on generalizing u with
  | zero => simp [FZ_zero]
  | succ n ih => rw [h1, ih, zpow_add_one]; rfl
  | pred n ih =>
    have := h1 (-n - 1) (back⁻¹ u) s
    rw [sub_add_cancel, ih, ← LinearEquiv.mul_apply back, mul_inv_cancel, ← LinearEquiv.mul_apply,
      ← zpow_sub_one] at this
    exact this.symm

end Supply
