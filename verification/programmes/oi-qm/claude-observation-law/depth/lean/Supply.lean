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

lemma nbr_coeff (b : L d R) (x : Fin d → ℤ) : (nbr d R 1 * b).coeff x =
    ∑ i, (b.coeff (x + Pi.single i 1) + b.coeff (x - Pi.single i 1)) := by
  have hs : ∀ (s : Finset (Fin d)) (g : Fin d → L d R),
      (∑ i ∈ s, g i).coeff x = ∑ i ∈ s, (g i).coeff x := fun s g =>
    map_sum (AddMonoidHom.mk' (fun a : L d R => a.coeff x) fun a b => by simp) g s
  rw [nbr, Finset.sum_mul, hs]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [add_mul, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, AddMonoidAlgebra.coeff_single_mul_apply,
    AddMonoidAlgebra.coeff_single_mul_apply, add_comm]
  simp only [Nat.cast_one, one_smul, neg_neg, one_mul]
  congr 2 <;> abel

/-! ### Known sets -/

/-- Half known: any two quantities of `K` have pairing zero. -/
def Commuting (K : AddSubgroup (Qy d R)) : Prop := ∀ u ∈ K, ∀ v ∈ K, w u v = 0

/-- Everything spanned by the translates of `u` by multiples of `N` cells, at all time steps. -/
def Known (N : ℕ) (u : Qy d R) : AddSubgroup (Qy d R) :=
  AddSubgroup.closure {v | ∃ (n : Fin d → ℤ) (s : ℤ), v = sh ((N : ℤ) • n) ((back ^ s) u)}

lemma sh_add_right (n : Fin d → ℤ) (u v : Qy d R) : sh n (u + v) = sh n u + sh n v := smul_add _ _ _

lemma sh_sh (m n : Fin d → ℤ) (u : Qy d R) : sh m (sh n u) = sh (m + n) u := by
  simp only [sh, smul_smul, AddMonoidAlgebra.single_mul_single, one_mul]

lemma back_sh (s : ℤ) (n : Fin d → ℤ) (u : Qy d R) : (back ^ s) (sh n u) = sh n ((back ^ s) u) :=
  map_smul _ _ _

lemma known_mem (N : ℕ) (u : Qy d R) (n : Fin d → ℤ) (s : ℤ) :
    sh ((N : ℤ) • n) ((back ^ s) u) ∈ Known N u := AddSubgroup.subset_closure ⟨n, s, rfl⟩

lemma known_self (N : ℕ) (u : Qy d R) : u ∈ Known N u := by
  have := known_mem N u 0 0
  rwa [smul_zero, sh_zero, zpow_zero] at this

lemma known_step (N : ℕ) (u : Qy d R) (t : ℤ) {v : Qy d R} (hv : v ∈ Known N u) :
    (back ^ t) v ∈ Known N u := by
  induction hv using AddSubgroup.closure_induction with
  | mem v h =>
    obtain ⟨n, s, rfl⟩ := h
    rw [back_sh, ← LinearEquiv.mul_apply, ← zpow_add]
    exact known_mem N u n _
  | zero => rw [map_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
  | neg a _ ha => rw [map_neg]; exact neg_mem ha

lemma known_shift (N : ℕ) (u : Qy d R) (m : Fin d → ℤ) {v : Qy d R} (hv : v ∈ Known N u) :
    sh ((N : ℤ) • m) v ∈ Known N u := by
  induction hv using AddSubgroup.closure_induction with
  | mem v h =>
    obtain ⟨n, s, rfl⟩ := h
    rw [sh_sh, ← smul_add]
    exact known_mem N u _ _
  | zero => rw [sh, smul_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [sh_add_right]; exact add_mem ha hb
  | neg a _ ha => rw [sh, smul_neg]; exact neg_mem ha

/-- If `u` commutes with all its translates by multiples of `N` at all times, `Known N u` commutes. -/
lemma known_commuting (N : ℕ) (u : Qy d R)
    (h : ∀ (s : ℤ) (n : Fin d → ℤ), w u (sh ((N : ℤ) • n) ((back ^ s) u)) = 0) :
    Commuting (Known N u) := by
  have key : ∀ (n m : Fin d → ℤ) (s r : ℤ),
      w (sh ((N : ℤ) • n) ((back ^ s) u)) (sh ((N : ℤ) • m) ((back ^ r) u)) = 0 := fun n m s r => by
    have h1 : (back ^ r) u = (back ^ s) ((back ^ (r - s)) u) := by
      rw [← LinearEquiv.mul_apply, ← zpow_add, add_sub_cancel]
    have h2 := h (r - s) (m - n)
    rw [w_sh] at h2 ⊢
    rw [h1, sh, H_smul_left, H_pow, AddMonoidAlgebra.coeff_single_mul_apply, one_mul, ← h2]
    congr 1; rw [smul_sub]; abel
  have wadd : ∀ a b c : Qy d R, w a (b + c) = w a b + w a c := fun a b c => by
    simp [w_eq, H_add_right]
  have wadd' : ∀ a b c : Qy d R, w (a + b) c = w a c + w b c := fun a b c => by
    simp [w_eq, H_add_left]
  intro x hx y hy
  let P : Qy d R → AddSubgroup (Qy d R) := fun g => (AddMonoidHom.mk' (w g) (wadd g)).ker
  let P' : Qy d R → AddSubgroup (Qy d R) := fun g =>
    (AddMonoidHom.mk' (fun a => w a g) fun a b => wadd' a b g).ker
  have h1 : ∀ (n : Fin d → ℤ) (s : ℤ), y ∈ P (sh ((N : ℤ) • n) ((back ^ s) u)) := fun n s =>
    (AddSubgroup.closure_le _).2 (by rintro _ ⟨m, r, rfl⟩; exact key n m s r) hy
  exact (AddSubgroup.closure_le (K := P' y)).2 (by rintro _ ⟨n, s, rfl⟩; exact h1 n s) hx

/-- If the values of all quantities of `K` are given, those of all quantities spanned later are
given too: two states which agree on `Known N u` agree, at every time `t`, forwards or backwards, on
every quantity of `Known N u`; in particular on `u` and its translates by multiples of `N`. -/
theorem known_forever (N : ℕ) (u : Qy d R) (s s' : Cf d R)
    (h : ∀ k ∈ Known N u, val k s = val k s') (t : ℤ) :
    ∀ k ∈ Known N u, val k (FZ t s) = val k (FZ t s') := fun k hk => by
  rw [val_pow, val_pow]; exact h _ (known_step N u t hk)

/-- A commuting set with a non-zero member leaves something open: some state gives every quantity of
`K` the value zero, as the zero state does, but gives a certain quantity `v` a non-zero value. -/
theorem something_unknown (K : AddSubgroup (Qy d R)) (hK : Commuting K) {u : Qy d R} (hu : u ∈ K)
    (hu0 : u ≠ 0) : ∃ (s : Cf d R) (v : Qy d R), (∀ k ∈ K, val k s = 0) ∧ val v s ≠ 0 := by
  have hv : ∀ v, val v ((u.2.coeff, fun x => 0 - u.1.coeff x) : Cf d R) = w v u := fun v => by
    simp only [val, w, dot_sub_right]
    have : dot v.2 (fun _ => (0 : R)) = 0 := by simp [dot]
    rw [this]; ring
  refine ⟨(u.2.coeff, fun x => 0 - u.1.coeff x), ?_⟩
  simp only [hv]
  by_contra hcon
  push Not at hcon
  have h0 := fun v => hcon v fun k hk => hK k hk u hu
  apply hu0
  ext x
  · have := h0 (0, AddMonoidAlgebra.single x 1)
    simpa [w, dot_single, dot_zero] using this
  · have := h0 (AddMonoidAlgebra.single x 1, 0)
    simpa [w, dot_single, dot_zero] using this

/-! ### T3 (1): the finite test -/

section test
variable {p : ℕ} [hp : Fact p.Prime]

lemma nbr_pow (k : ℕ) : nbr d (ZMod p) 1 ^ p ^ k = nbr d (ZMod p) (p ^ k) := by
  have : CharP (L d (ZMod p)) p :=
    charP_of_injective_algebraMap (algebraMap (ZMod p) (L d (ZMod p))).injective p
  simp [nbr, sum_pow_char_pow, add_pow_char_pow, AddMonoidAlgebra.single_pow]

/-- For `q = p` prime and `N = p ^ k`: `N` steps forwards plus `N` steps backwards is the sum of the
`2d` shifts by `N` cells. -/
theorem back_pow_add (k : ℕ) (v : Qy d (ZMod p)) :
    (back ^ ((p ^ k : ℕ) : ℤ)) v + (back ^ (-((p ^ k : ℕ) : ℤ))) v
      = ∑ i, (sh (((p ^ k : ℕ) : ℤ) • Pi.single i 1) v + sh (-(((p ^ k : ℕ) : ℤ) • Pi.single i 1)) v) := by
  let E := Module.End (L d (ZMod p)) (Qy d (ZMod p))
  have : CharP E p := charP_of_injective_algebraMap (algebraMap (ZMod p) E).injective p
  let f : E := (back : Qy d (ZMod p) ≃ₗ[_] _).toLinearMap
  let f' : E := (back : Qy d (ZMod p) ≃ₗ[_] _).symm.toLinearMap
  have hc : Commute f f' := by
    have h1 : f * f' = 1 := LinearMap.ext fun v => by exact back.apply_symm_apply v
    have h2 : f' * f = 1 := LinearMap.ext fun v => by exact back.symm_apply_apply v
    exact h1.trans h2.symm
  have hs : f + f' = algebraMap (L d (ZMod p)) E (nbr d (ZMod p) 1) := by
    refine LinearMap.ext fun v => ?_
    show back v + back.symm v = nbr d (ZMod p) 1 • v
    ext1
    · show -v.2 + (v.2 + nbr d (ZMod p) 1 * v.1) = _; simp
    · show v.1 + nbr d (ZMod p) 1 * v.2 + -v.1 = _; simp
  have hp1 : ∀ (n : ℕ) v, (f ^ n) v = (back ^ (n : ℤ)) v := fun n => by
    induction n with
    | zero => intro v; rfl
    | succ n ih =>
      intro v
      rw [pow_succ, Nat.cast_succ, zpow_add_one]; exact ih _
  have hp2 : ∀ (n : ℕ) v, (f' ^ n) v = (back ^ (-(n : ℤ))) v := fun n => by
    induction n with
    | zero => intro v; rfl
    | succ n ih =>
      intro v
      rw [pow_succ, Nat.cast_succ, neg_add, ← sub_eq_add_neg, zpow_sub_one]; exact ih _
  have h := add_pow_char_pow_of_commute (p := p) (n := k) hc
  rw [hs, ← map_pow, nbr_pow] at h
  have h' := LinearMap.congr_fun h v
  rw [LinearMap.add_apply, hp1, hp2] at h'
  rw [← h']
  show nbr d (ZMod p) (p ^ k) • v = _
  simp only [nbr, Finset.sum_smul, add_smul, sh]

/-- **T3 (1), the finite test.** `p` prime, `N = p ^ k`, any `d`. If the quantity `u` has pairing zero
with its translates by all multiples of `N` cells for the time steps `0, 1, ..., N`, then it has
pairing zero with them for every time step `s`, forwards or backwards.
What it does NOT state: that such a `u ≠ 0` exists; nothing for composite `q`. -/
theorem finite_test (k : ℕ) (u : Qy d (ZMod p))
    (h : ∀ s : ℕ, s ≤ p ^ k → ∀ n : Fin d → ℤ,
      w u (sh (((p ^ k : ℕ) : ℤ) • n) ((back ^ (s : ℤ)) u)) = 0) (s : ℤ) (n : Fin d → ℤ) :
    w u (sh (((p ^ k : ℕ) : ℤ) • n) ((back ^ s) u)) = 0 := by
  set N := p ^ k with hN
  have hN0 : 0 < N := pow_pos hp.out.pos k
  have wadd : ∀ a b c : Qy d (ZMod p), w a (b + c) = w a b + w a c := fun a b c => by
    simp [w_eq, H_add_right]
  have wsum : ∀ (a : Qy d (ZMod p)) (g : Fin d → Qy d (ZMod p)), w a (∑ i, g i) = ∑ i, w a (g i) :=
    fun a g => map_sum (AddMonoidHom.mk' (w a) (wadd a)) g _
  -- from time `r` to time `-r`
  have hneg : ∀ r : ℤ, (∀ n : Fin d → ℤ, w u (sh ((N : ℤ) • n) ((back ^ r) u)) = 0) →
      ∀ n : Fin d → ℤ, w u (sh ((N : ℤ) • n) ((back ^ (-r)) u)) = 0 := fun r hr n => by
    have h1 := hr (-n)
    rw [w_sh] at h1 ⊢
    have h2 : H u ((back ^ (-r)) u) = H ((back ^ r) u) u := by
      rw [← H_pow r u, ← LinearEquiv.mul_apply, ← zpow_add, add_neg_cancel]; simp
    rw [h2, H_swap, AddMonoidAlgebra.coeff_neg, Finsupp.neg_apply, flip_coeff, ← smul_neg, h1,
      neg_zero]
  have hnat : ∀ r : ℕ, ∀ n : Fin d → ℤ, w u (sh ((N : ℤ) • n) ((back ^ (r : ℤ)) u)) = 0 := by
    intro r
    induction r using Nat.strong_induction_on with
    | _ r ih =>
      intro n
      rcases le_or_gt r N with hr | hr
      · exact h r hr n
      have h1 := back_pow_add k ((back ^ ((r : ℤ) - N)) u)
      rw [← hN, ← LinearEquiv.mul_apply, ← LinearEquiv.mul_apply, ← zpow_add, ← zpow_add] at h1
      have h2 : w u (sh ((N : ℤ) • n) ((back ^ (-(N : ℤ) + ((r : ℤ) - N))) u)) = 0 := by
        rcases le_total (2 * N) r with h3 | h3
        · rw [show -(N : ℤ) + ((r : ℤ) - N) = ((r - 2 * N : ℕ) : ℤ) by omega]
          exact ih _ (by omega) n
        · rw [show -(N : ℤ) + ((r : ℤ) - N) = -((2 * N - r : ℕ) : ℤ) by omega]
          exact hneg _ (ih _ (by omega)) n
      have h3 : ∀ m : Fin d → ℤ, w u (sh ((N : ℤ) • m) ((back ^ ((r : ℤ) - N)) u)) = 0 := fun m => by
        rw [show (r : ℤ) - N = ((r - N : ℕ) : ℤ) by omega]
        exact ih _ (by omega) m
      have h4 := congrArg (fun v => w u (sh ((N : ℤ) • n) v)) h1
      simp only [sh_add_right, wadd, h2, add_zero, add_sub_cancel] at h4
      rw [h4, sh, Finset.smul_sum, wsum]
      refine Finset.sum_eq_zero fun i _ => ?_
      change w u (sh _ _) = 0
      rw [sh_add_right, wadd, sh_sh, sh_sh, ← smul_add, ← smul_neg, ← smul_add, h3, h3, add_zero]
  rcases Int.eq_nat_or_neg s with ⟨r, rfl | rfl⟩
  · exact hnat r n
  · exact hneg _ (hnat r) n

/-- **T3 (1), the consequence.** Under the finite test, the set `Known N u` is half known, contains
`u`, is mapped into itself by the rule at all time steps and by the shifts by multiples of `N`. -/
theorem standing_supply (k : ℕ) (u : Qy d (ZMod p))
    (h : ∀ s : ℕ, s ≤ p ^ k → ∀ n : Fin d → ℤ,
      w u (sh (((p ^ k : ℕ) : ℤ) • n) ((back ^ (s : ℤ)) u)) = 0) :
    Commuting (Known (p ^ k) u) ∧ u ∈ Known (p ^ k) u ∧
      (∀ (t : ℤ), ∀ v ∈ Known (p ^ k) u, (back ^ t) v ∈ Known (p ^ k) u) ∧
      ∀ (n : Fin d → ℤ), ∀ v ∈ Known (p ^ k) u,
        sh (((p ^ k : ℕ) : ℤ) • n) v ∈ Known (p ^ k) u :=
  ⟨known_commuting _ u (finite_test k u h), known_self _ u, fun t _ hv => known_step _ u t hv,
    fun n _ hv => known_shift _ u n hv⟩

end test

/-! ### T4: an explicit example -/

section example2

/-- The quantity `x_{t-1}(0,1) + x_{t-1}(1,0)`, for contents modulo 2 in the plane. -/
def u₀ : Qy 2 (ZMod 2) := (AddMonoidAlgebra.single ![0, 1] 1 + AddMonoidAlgebra.single ![1, 0] 1, 0)

lemma val_u₀ (s : Cf 2 (ZMod 2)) : val u₀ s = s.1 ![0, 1] + s.1 ![1, 0] := by
  simp [val, u₀, dot_add, dot_single, dot_zero]

lemma odd_coeff (m n : Fin 2 → ℤ) (c : ZMod 2) (h : m 0 % 2 = 1 ∨ (m 0 + m 1) % 2 = 1) :
    (AddMonoidAlgebra.single m c : L 2 (ZMod 2)).coeff (((2 : ℕ) : ℤ) • n) = 0 := by
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply, if_neg]
  rintro rfl
  simp only [Pi.smul_apply, smul_eq_mul, Nat.cast_ofNat] at h
  omega

lemma u₀_test (s : ℕ) (hs : s ≤ 2 ^ 1) (n : Fin 2 → ℤ) :
    w u₀ (sh (((2 ^ 1 : ℕ) : ℤ) • n) ((back ^ (s : ℤ)) u₀)) = 0 := by
  rw [w_sh, pow_one]
  have h1 : (back u₀) = (0, u₀.1) := by simp [back_apply, u₀]
  have hs' : s = 0 ∨ s = 1 ∨ s = 2 := by omega
  rcases hs' with rfl | rfl | rfl
  · simp [H, u₀]
  · rw [Nat.cast_one, zpow_one, h1]
    simp only [H, u₀, zero_mul, sub_zero, map_add, flip_single, add_mul, mul_add,
      AddMonoidAlgebra.single_mul_single, mul_one, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      add_neg_cancel]
    rw [odd_coeff (![1, 0] + -![0, 1]) n 1 (by simp), odd_coeff (![0, 1] + -![1, 0]) n 1 (by simp)]
    rw [zero_add, add_zero]; exact CharTwo.add_self_eq_zero _
  · have h2 : (back ^ ((2 : ℕ) : ℤ)) u₀ = (-u₀.1, nbr 2 (ZMod 2) 1 * u₀.1) := by
      rw [zpow_natCast, pow_two, LinearEquiv.mul_apply, h1, back_apply]; simp
    rw [h2]
    simp only [H, u₀, zero_mul, sub_zero, map_add, map_mul, flip_nbr, flip_single]
    simp only [nbr, Fin.sum_univ_two, add_mul, mul_add, AddMonoidAlgebra.single_mul_single, mul_one,
      AddMonoidAlgebra.coeff_add, Finsupp.add_apply]
    have p0 : (Pi.single 0 1 : Fin 2 → ℤ) = ![1, 0] := by decide
    have p1 : (Pi.single 1 1 : Fin 2 → ℤ) = ![0, 1] := by decide
    simp only [← add_assoc, p0, p1]
    repeat rw [odd_coeff _ n _ (by simp)]
    simp

/-- **T4.** Contents modulo 2 in the plane. Let `K = Known 2 u₀` be spanned by
`u₀ = x_{t-1}(0,1) + x_{t-1}(1,0)`, its translates by even numbers of cells along both axes, and all
these at all time steps. Then `u₀` is not zero and lies in `K`; any two members of `K` have pairing
zero; `K` is mapped into itself by the rule (at every time step, also backwards) and by the even
shifts; and for any two states which agree on `K` now, every translate of `u₀` by an even shift has
the same value in both at EVERY time `t`. So whoever knows the values of `K` once knows `u₀` for ever.
What it does NOT state: how such a start comes about, or that `u₀` is constant in time. -/
theorem example_known_forever :
    u₀ ≠ 0 ∧ u₀ ∈ Known 2 u₀ ∧ Commuting (Known 2 u₀) ∧
      (∀ (t : ℤ), ∀ v ∈ Known 2 u₀, (back ^ t) v ∈ Known 2 u₀) ∧
      (∀ (n : Fin 2 → ℤ), ∀ v ∈ Known 2 u₀, sh ((2 : ℤ) • n) v ∈ Known 2 u₀) ∧
      ∀ s s' : Cf 2 (ZMod 2), (∀ k ∈ Known 2 u₀, val k s = val k s') →
        ∀ (t : ℤ) (n : Fin 2 → ℤ),
          val (sh ((2 : ℤ) • n) u₀) (FZ t s) = val (sh ((2 : ℤ) • n) u₀) (FZ t s') := by
  have h := standing_supply (p := 2) (d := 2) 1 u₀ u₀_test
  rw [pow_one] at h
  refine ⟨fun h0 => ?_, h.2.1, h.1, h.2.2.1, fun n v hv => h.2.2.2 n v hv, fun s s' hs t n => ?_⟩
  · have := val_u₀ (Pi.single ![0, 1] 1, 0)
    rw [h0] at this
    simp [val, dot_zero] at this
  · exact known_forever 2 u₀ s s' hs t _ (h.2.2.2 n u₀ h.2.1)

end example2

/-! ### T1: the common start empties the boxes (`d ≥ 2`) -/

/-- A run of the rule, contents in any abelian group, whose values are zero at one time `τ` and which
fits at the times `τ - t + 1` and `τ - t` into a box of width `W ≤ 2 t - 2` (along two axes `a ≠ b`),
is zero everywhere. -/
theorem zero_slice {G : Type*} [AddCommGroup G] (v : ℤ → (Fin d → ℤ) → G)
    (hv : ∀ t x, v (t + 1) x = ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x)
    {a b : Fin d} (hab : a ≠ b) (W t : ℕ) (hW : W + 2 ≤ 2 * t) (τ : ℤ) (hz : ∀ x, v τ x = 0)
    (f0 : {x | v (τ - t + 1) x ≠ 0}.Finite) (f1 : {x | v (τ - t) x ≠ 0}.Finite)
    (h0 : ∀ x y, (v (τ - t + 1) x ≠ 0 ∨ v (τ - t) x ≠ 0) → (v (τ - t + 1) y ≠ 0 ∨ v (τ - t) y ≠ 0) →
      x a - y a < W ∧ x b - y b < W) (s : ℤ) (x : Fin d → ℤ) : v s x = 0 := by
  have hodd : ∀ j : ℕ, (∀ x, v (τ + j) x = -v (τ - j) x) ∧
      ∀ x, v (τ + (j + 1 : ℕ)) x = -v (τ - (j + 1 : ℕ)) x := fun j => by
    induction j with
    | zero =>
      refine ⟨fun x => by simp [hz], fun x => ?_⟩
      have := hv τ x
      simp only [hz, add_zero, Finset.sum_const_zero, zero_sub] at this
      simpa using this
    | succ j ih =>
      refine ⟨ih.2, fun x => ?_⟩
      have h1 := hv (τ + (j + 1 : ℕ)) x
      have h2 := hv (τ - (j + 1 : ℕ)) x
      rw [show τ + ((j + 1 : ℕ) : ℤ) - 1 = τ + (j : ℕ) by push_cast; ring] at h1
      rw [show τ - ((j + 1 : ℕ) : ℤ) + 1 = τ - (j : ℕ) by push_cast; ring] at h2
      rw [show τ + ((j + 1 + 1 : ℕ) : ℤ) = τ + ((j + 1 : ℕ) : ℤ) + 1 by push_cast; ring,
        show τ - ((j + 1 + 1 : ℕ) : ℤ) = τ - ((j + 1 : ℕ) : ℤ) - 1 by push_cast; ring, h1, ih.1 x, h2]
      simp only [ih.2, ← neg_add, Finset.sum_neg_distrib]
      abel
  have e1 : ∀ y, v (τ - t + 1 + (2 * t - 1 : ℕ)) y = -v (τ - t) y := fun y => by
    rw [show τ - t + 1 + ((2 * t - 1 : ℕ) : ℤ) = τ + t by omega]; exact (hodd t).1 y
  have e2 : ∀ y, v (τ - t + 1 + (2 * t - 1 : ℕ) - 1) y = -v (τ - t + 1) y := fun y => by
    have := (hodd (t - 1)).1 y
    rwa [show τ + ((t - 1 : ℕ) : ℤ) = τ - t + 1 + ((2 * t - 1 : ℕ) : ℤ) - 1 by omega,
      show τ - ((t - 1 : ℕ) : ℤ) = τ - t + 1 by omega] at this
  refine fronts v hv hab W W (2 * t - 1) (by omega) (τ - t + 1) f0 (by simpa using f1)
    (by simpa using h0) (fun x y hx hy => ?_) s x
  rw [e1, e2, neg_ne_zero, neg_ne_zero] at hx hy
  exact h0 x y hx.symm hy.symm

/-- **T1, `d ≥ 2`.** Contents in any commutative ring, e.g. `ZMod q` for any `q`. Suppose that at the
start only the current values are known. Let `u ≠ 0` be a quantity in a box covering at most `W` cells
along two axes `a ≠ b`, and `W ≤ 2 t - 2`. Then `u`, read after `t` steps, is not known: two states
with the same current values at all cells give it different values.
What it does NOT state: `d = 1`; quantities of a general abelian group (for runs in any abelian group
see `zero_slice`); that the value is evenly distributed. -/
theorem box_not_known {a b : Fin d} (hab : a ≠ b) (W t : ℕ) (hW : W + 2 ≤ 2 * t) (u : Qy d R)
    (hu : u ≠ 0)
    (hbox : ∀ x y, (u.1.coeff x ≠ 0 ∨ u.2.coeff x ≠ 0) → (u.1.coeff y ≠ 0 ∨ u.2.coeff y ≠ 0) →
      x a - y a < W ∧ x b - y b < W) :
    ∃ s s' : Cf d R, s.2 = s'.2 ∧ val u (FZ t s) ≠ val u (FZ t s') := by
  let v : ℤ → (Fin d → ℤ) → R := fun j x => ((back ^ j) u).2.coeff x
  have hprev : ∀ j : ℤ, ((back ^ j) u).1 = -((back ^ (j - 1)) u).2 := fun j => by
    have : (back ^ j) u = back ((back ^ (j - 1)) u) := by
      rw [← LinearEquiv.mul_apply, ← zpow_one_add]; congr 2; ring
    rw [this]; rfl
  have hv : ∀ j x, v (j + 1) x =
      ∑ i, (v j (x + Pi.single i 1) + v j (x - Pi.single i 1)) - v (j - 1) x := fun j x => by
    have : (back ^ (j + 1)) u = back ((back ^ j) u) := by
      rw [← LinearEquiv.mul_apply, ← zpow_one_add]; congr 2; ring
    show ((back ^ (j + 1)) u).2.coeff x = _
    rw [this, back_apply, hprev j, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, nbr_coeff]
    simp only [AddMonoidAlgebra.coeff_neg, Finsupp.neg_apply, v]; ring
  have v0 : ∀ x, v 0 x = u.2.coeff x := fun x => rfl
  have v1 : ∀ x, v (-1) x = -u.1.coeff x := fun x => by
    have := hprev 0
    rw [zpow_zero] at this
    show ((back ^ (-1 : ℤ)) u).2.coeff x = _
    rw [show u.1 = -((back ^ (-1 : ℤ)) u).2 from this]; simp
  by_cases hz : ((back ^ (t : ℤ)) u).1 = 0
  · exfalso
    have t0 : (t : ℤ) - 1 - t + 1 = 0 := by ring
    have t1 : (t : ℤ) - 1 - t = -1 := by ring
    have hall := zero_slice v hv hab W t hW (t - 1)
      (fun x => by
        have h := hprev t
        rw [hz] at h
        show ((back ^ ((t : ℤ) - 1)) u).2.coeff x = 0
        rw [neg_eq_zero.1 h.symm]; rfl)
      (by rw [t0]; exact u.2.coeff.hasFiniteSupport.subset fun x hx => by simpa [v0] using hx)
      (by rw [t1]; exact u.1.coeff.hasFiniteSupport.subset fun x hx => by simpa [v1] using hx)
      (fun x y hx hy => by
        rw [t0, t1, v0, v1, neg_ne_zero] at hx hy
        exact hbox x y hx.symm hy.symm)
    apply hu
    ext x
    · have := hall (-1) x
      rw [v1] at this
      simpa using this
    · simpa [v0] using hall 0 x
  · obtain ⟨x, hx⟩ : ∃ x, ((back ^ (t : ℤ)) u).1.coeff x ≠ 0 := by
      by_contra hcon
      push Not at hcon
      exact hz (by ext x; exact hcon x)
    refine ⟨(Pi.single x 1, 0), 0, rfl, ?_⟩
    rw [val_pow, val_pow]
    have h1 : ∀ a : L d R, dot a (Pi.single x 1) = a.coeff x := fun a => by
      simp [dot, Finsupp.sum, Pi.single_apply]
    have h2 : ∀ a : L d R, dot a (0 : (Fin d → ℤ) → R) = 0 := fun a => by simp [dot]
    simp only [val, h1, h2, Prod.fst_zero, Prod.snd_zero, add_zero]
    exact hx

/-! ### T5: two memories -/

/-- `u` uses only values at cells of `C`. -/
def On (C : Set (Fin d → ℤ)) (u : Qy d R) : Prop := ∀ x ∉ C, u.1.coeff x = 0 ∧ u.2.coeff x = 0

lemma w_disjoint {C C' : Set (Fin d → ℤ)} (h : Disjoint C C') {u v : Qy d R} (hu : On C u)
    (hv : On C' v) : w u v = 0 := by
  have key : ∀ a f : L d R, (∀ x ∉ C, a.coeff x = 0) → (∀ x ∉ C', f.coeff x = 0) →
      dot a f.coeff = 0 := fun a f ha hf => Finset.sum_eq_zero fun x _ => by
    by_cases hx : x ∈ C
    · show a.coeff x * f.coeff x = 0
      rw [hf x (Set.disjoint_left.1 h hx), mul_zero]
    · show a.coeff x * f.coeff x = 0
      rw [ha x hx, zero_mul]
  rw [w, key _ _ (fun x hx => (hu x hx).1) fun x hx => (hv x hx).2,
    key _ _ (fun x hx => (hu x hx).2) fun x hx => (hv x hx).1, sub_zero]

/-- **T5, two memories.** Contents in any commutative ring, any `d`. `K` (the known quantities at the
time in question) is half known. `D`, `C`, `C'` are pairwise disjoint sets of cells. A quantity `u`
of `D` is known through the memory `C`: `u - r ∈ K` for a record `r` in `C`; likewise `u'` of `D`
through `C'`. Then `u` and `u'` have pairing zero.
What it does NOT state: anything for memories that overlap each other or `D`; that records exist. -/
theorem two_memories {K : AddSubgroup (Qy d R)} (hK : Commuting K) {D C C' : Set (Fin d → ℤ)}
    (h1 : Disjoint D C) (h2 : Disjoint D C') (h3 : Disjoint C C') {u u' r r' : Qy d R}
    (hu : On D u) (hu' : On D u') (hr : On C r) (hr' : On C' r') (hk : u - r ∈ K)
    (hk' : u' - r' ∈ K) : w u u' = 0 := by
  have h := hK _ hk _ hk'
  have e : ∀ a b c e : Qy d R, H (a - b) (c - e) = H a c - H a e - H b c + H b e := fun a b c e => by
    simp only [H, Prod.fst_sub, Prod.snd_sub, map_sub]; ring
  have a1 := w_disjoint h2 hu hr'
  have a2 := w_disjoint h1.symm hr hu'
  have a3 := w_disjoint h3 hr hr'
  rw [w_eq] at h a1 a2 a3 ⊢
  rw [e] at h
  simpa [a1, a2, a3] using h

/-! ### T3 (2): existence for every prime, by counting -/

section existence
variable {p : ℕ} [hp : Fact p.Prime]

/-- Chevalley-Warning for quadratic forms without constant term. -/
lemma quad_zero {σ J : Type} [Fintype σ] [Fintype J] (M : J → σ → σ → ZMod p)
    (h : 2 * Fintype.card J < Fintype.card σ) :
    ∃ x : σ → ZMod p, x ≠ 0 ∧ ∀ j, ∑ a, ∑ b, x a * x b * M j a b = 0 := by
  classical
  let f : J → MvPolynomial σ (ZMod p) := fun j =>
    ∑ a, ∑ b, MvPolynomial.X a * MvPolynomial.X b * MvPolynomial.C (M j a b)
  have hdeg : ∀ j, (f j).totalDegree ≤ 2 := fun j => by
    refine MvPolynomial.totalDegree_finsetSum_le fun a _ =>
      MvPolynomial.totalDegree_finsetSum_le fun b _ => ?_
    refine (MvPolynomial.totalDegree_mul _ _).trans ?_
    rw [MvPolynomial.totalDegree_C, add_zero]
    refine (MvPolynomial.totalDegree_mul _ _).trans ?_
    rw [MvPolynomial.totalDegree_X, MvPolynomial.totalDegree_X]
  have hf : ∀ (x : σ → ZMod p) j, MvPolynomial.eval x (f j) = ∑ a, ∑ b, x a * x b * M j a b :=
    fun x j => by simp [f, map_sum]
  have hsum : ∑ j ∈ (Finset.univ : Finset J), (f j).totalDegree < Fintype.card σ :=
    lt_of_le_of_lt (Finset.sum_le_card_nsmul _ _ 2 fun j _ => hdeg j)
      (by rw [Finset.card_univ, smul_eq_mul, mul_comm]; exact h)
  have hdvd := char_dvd_card_solutions_of_sum_lt (K := ZMod p) p hsum
  let S := {x : σ → ZMod p // ∀ j ∈ (Finset.univ : Finset J), MvPolynomial.eval x (f j) = 0}
  let z : S := ⟨0, fun j _ => by rw [hf]; simp⟩
  have hone : 1 < Fintype.card S :=
    lt_of_lt_of_le hp.out.one_lt (Nat.le_of_dvd (Fintype.card_pos_iff.2 ⟨z⟩) (by convert hdvd))
  have : Nontrivial S := Fintype.one_lt_card_iff_nontrivial.1 hone
  obtain ⟨y, hy⟩ := exists_ne z
  exact ⟨y.1, fun h0 => hy (Subtype.ext h0), fun j => by rw [← hf]; exact y.2 j (Finset.mem_univ _)⟩

/-- All coefficients of `u` sit at cells `x` with `lo ≤ x i ≤ hi`. -/
def Within (i : Fin d) (lo hi : ℤ) (u : Qy d R) : Prop :=
  ∀ x, (x i < lo ∨ hi < x i) → u.1.coeff x = 0 ∧ u.2.coeff x = 0

lemma within_back {i : Fin d} {lo hi : ℤ} {u : Qy d R} (h : Within i lo hi u) :
    Within i (lo - 1) (hi + 1) (back u) := fun x hx => by
  have hc : ∀ j : Fin d, (Pi.single j (1 : ℤ) : Fin d → ℤ) i = 0 ∨
      (Pi.single j (1 : ℤ) : Fin d → ℤ) i = 1 := fun j => by
    rcases eq_or_ne i j with rfl | hij
    · right; simp
    · left; simp [hij]
  have h0 := h x (by omega)
  refine ⟨by simp [back_apply, h0.2], ?_⟩
  rw [back_apply, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, h0.1, zero_add, nbr_coeff]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [(h (x + Pi.single j 1) (by rw [Pi.add_apply]; rcases hc j with e | e <;> rw [e] <;> omega)).2,
    (h (x - Pi.single j 1) (by rw [Pi.sub_apply]; rcases hc j with e | e <;> rw [e] <;> omega)).2,
    add_zero]

lemma within_pow {i : Fin d} {lo hi : ℤ} {u : Qy d R} (h : Within i lo hi u) (s : ℕ) :
    Within i (lo - s) (hi + s) ((back ^ (s : ℤ)) u) := by
  induction s with
  | zero => simpa using h
  | succ s ih =>
    have := within_back ih
    rw [← LinearEquiv.mul_apply, ← zpow_one_add] at this
    rw [show (((s + 1 : ℕ) : ℤ)) = 1 + (s : ℤ) by push_cast; ring,
      show lo - (1 + (s : ℤ)) = lo - s - 1 by ring, show hi + (1 + (s : ℤ)) = hi + s + 1 by ring]
    exact this

/-- One unknown coefficient: cell `c` of a box, older slice (`inl`) or present slice (`inr`). -/
def unit {M : ℕ} : (Fin d → Fin M) ⊕ (Fin d → Fin M) → Qy d R
  | Sum.inl c => (AddMonoidAlgebra.single (fun i => ((c i : ℕ) : ℤ)) 1, 0)
  | Sum.inr c => (0, AddMonoidAlgebra.single (fun i => ((c i : ℕ) : ℤ)) 1)

lemma unit_within {M : ℕ} (a : (Fin d → Fin M) ⊕ (Fin d → Fin M)) (i : Fin d) :
    ∃ c : ℤ, 0 ≤ c ∧ c < M ∧ Within i c c (unit a : Qy d R) := by
  rcases a with c | c <;>
  · refine ⟨((c i : ℕ) : ℤ), by positivity, by exact_mod_cast (c i).2, fun x hx => ?_⟩
    have : (fun i => ((c i : ℕ) : ℤ)) ≠ x := by rintro rfl; simp at hx
    simp [unit, this]

lemma H_far {i : Fin d} {c lo hi : ℤ} {u v : Qy d R} (hu : Within i c c u) (hv : Within i lo hi v)
    (y : Fin d → ℤ) (hy : c - y i < lo ∨ hi < c - y i) : (H u v).coeff y = 0 := by
  rw [← w_sh]
  have key : ∀ a f : L d R, (∀ x, (x i < c ∨ c < x i) → a.coeff x = 0) →
      (∀ x, (x i < lo ∨ hi < x i) → f.coeff x = 0) →
      dot a (AddMonoidAlgebra.single y (1 : R) * f).coeff = 0 := fun a f ha hf =>
    Finset.sum_eq_zero fun x _ => by
      show a.coeff x * _ = 0
      by_cases hx : x i = c
      · rw [AddMonoidAlgebra.coeff_single_mul_apply, one_mul, hf, mul_zero]
        rw [Pi.add_apply, Pi.neg_apply, hx]; omega
      · rw [ha x (by omega), zero_mul]
  show dot u.1 (AddMonoidAlgebra.single y (1 : R) * v.2).coeff
    - dot u.2 (AddMonoidAlgebra.single y (1 : R) * v.1).coeff = 0
  rw [key _ _ (fun x hx => (hu x hx).1) fun x hx => (hv x hx).2,
    key _ _ (fun x hx => (hu x hx).2) fun x hx => (hv x hx).1, sub_zero]

/-- **T3 (2), with an explicit inequality.** `p` prime, `N = p ^ k`, any `d` and `m`. If
`(N + 1) (2 m + 1) ^ d < (m N) ^ d`, there is a quantity `u ≠ 0` that passes the finite test, hence
has pairing zero with all its translates by multiples of `N` at all time steps.
What it does NOT state: what `u` looks like; nothing for composite contents. -/
theorem exists_of_count (d k m : ℕ) (h : (p ^ k + 1) * (2 * m + 1) ^ d < (m * p ^ k) ^ d) :
    ∃ u : Qy d (ZMod p), u ≠ 0 ∧ ∀ s : ℕ, s ≤ p ^ k → ∀ n : Fin d → ℤ,
      w u (sh (((p ^ k : ℕ) : ℤ) • n) ((back ^ (s : ℤ)) u)) = 0 := by
  set N := p ^ k with hN
  have hN0 : 0 < N := pow_pos hp.out.pos k
  let σ := (Fin d → Fin (m * N)) ⊕ (Fin d → Fin (m * N))
  let J := Fin (N + 1) × (Fin d → Fin (2 * m + 1))
  let sft : (Fin d → Fin (2 * m + 1)) → Fin d → ℤ := fun j i => ((j i : ℕ) : ℤ) - m
  let co : ℕ → (Fin d → ℤ) → σ → σ → ZMod p := fun s n a b =>
    (H (unit a) ((back ^ (s : ℤ)) (unit b : Qy d (ZMod p)))).coeff ((N : ℤ) • n)
  obtain ⟨x, hx0, hx⟩ := quad_zero (σ := σ) (J := J) (fun j => co j.1 (sft j.2)) (by
    simp only [σ, J, Fintype.card_prod, Fintype.card_sum, Fintype.card_fin, Fintype.card_fun]
    omega)
  let u : Qy d (ZMod p) := ∑ a, (AddMonoidAlgebra.single 0 (x a) : L d (ZMod p)) • unit a
  have hsumL : ∀ (g : σ → Qy d (ZMod p)) v, H (∑ a, g a) v = ∑ a, H (g a) v := fun g v =>
    map_sum (AddMonoidHom.mk' (fun a => H a v) fun a b => H_add_left a b v) g _
  have hsumR : ∀ (g : σ → Qy d (ZMod p)) v, H v (∑ a, g a) = ∑ a, H v (g a) := fun g v =>
    map_sum (AddMonoidHom.mk' (H v) (H_add_right v)) g _
  have hcs : ∀ (g : σ → L d (ZMod p)) y, (∑ a, g a).coeff y = ∑ a, (g a).coeff y := fun g y =>
    map_sum (AddMonoidHom.mk' (fun a : L d (ZMod p) => a.coeff y) fun a b => by simp) g _
  have hquad : ∀ (s : ℕ) (n : Fin d → ℤ), w u (sh ((N : ℤ) • n) ((back ^ (s : ℤ)) u)) =
      ∑ a, ∑ b, x a * x b * co s n a b := fun s n => by
    rw [w_sh]
    simp only [u, map_sum, map_smul]
    rw [hsumL, hcs]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [hsumR, hcs]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [H_smul_left, H_smul_right, flip_single, AddMonoidAlgebra.coeff_single_mul_apply,
      AddMonoidAlgebra.coeff_single_mul_apply]
    simp [co, mul_assoc]
  refine ⟨u, fun hu0 => hx0 ?_, fun s hs n => ?_⟩
  · have inj : ∀ c c' : Fin d → Fin (m * N),
        ((fun i => ((c i : ℕ) : ℤ)) = fun i => ((c' i : ℕ) : ℤ)) ↔ c = c' := fun c c' =>
      ⟨fun e => funext fun i => Fin.ext (by exact_mod_cast congrFun e i), fun e => by rw [e]⟩
    have h1 : ∀ c, u.1.coeff (fun i => ((c i : ℕ) : ℤ)) = x (Sum.inl c) := fun c => by
      have e : ∀ (g : σ → Qy d (ZMod p)) y, (∑ a, g a).1.coeff y = ∑ a, (g a).1.coeff y := fun g y =>
        map_sum (AddMonoidHom.mk' (fun a : Qy d (ZMod p) => a.1.coeff y) fun a b => by simp) g _
      rw [show u = ∑ a, (AddMonoidAlgebra.single 0 (x a) : L d (ZMod p)) • unit a from rfl, e,
        Fintype.sum_sum_type]
      simp [unit, AddMonoidAlgebra.single_mul_single, Finsupp.single_apply, inj]
    have h2 : ∀ c, u.2.coeff (fun i => ((c i : ℕ) : ℤ)) = x (Sum.inr c) := fun c => by
      have e : ∀ (g : σ → Qy d (ZMod p)) y, (∑ a, g a).2.coeff y = ∑ a, (g a).2.coeff y := fun g y =>
        map_sum (AddMonoidHom.mk' (fun a : Qy d (ZMod p) => a.2.coeff y) fun a b => by simp) g _
      rw [show u = ∑ a, (AddMonoidAlgebra.single 0 (x a) : L d (ZMod p)) • unit a from rfl, e,
        Fintype.sum_sum_type]
      simp [unit, AddMonoidAlgebra.single_mul_single, Finsupp.single_apply, inj]
    funext a
    rcases a with c | c
    · rw [← h1, hu0]; rfl
    · rw [← h2, hu0]; rfl
  · rw [hquad]
    by_cases hn : ∀ i, -(m : ℤ) ≤ n i ∧ n i ≤ m
    · have h1 := hx (⟨s, by omega⟩, fun i => ⟨(n i + m).toNat, by have := hn i; omega⟩)
      have h2 : sft (fun i => ⟨(n i + m).toNat, by have := hn i; omega⟩) = n := by
        funext i
        have := hn i
        show (((n i + m).toNat : ℕ) : ℤ) - m = n i
        omega
      simp only [h2] at h1
      exact h1
    · push Not at hn
      obtain ⟨i, hi⟩ := hn
      refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => ?_
      obtain ⟨c, hc0, hc1, hc⟩ := unit_within (R := ZMod p) a i
      obtain ⟨c', hc0', hc1', hc'⟩ := unit_within (R := ZMod p) b i
      have : co s n a b = 0 := H_far hc (within_pow hc' s) _ (by
        rw [Pi.smul_apply, smul_eq_mul]
        push_cast at hc1 hc1'
        have hs' : (s : ℤ) ≤ N := by exact_mod_cast hs
        have hNz : (0 : ℤ) < N := by exact_mod_cast hN0
        by_cases hlt : n i < -(m : ℤ)
        · right
          have : (N : ℤ) * n i ≤ N * (-(m : ℤ) - 1) := mul_le_mul_of_nonneg_left (by omega) hNz.le
          nlinarith
        · left
          have h3 := hi (by omega)
          have : (N : ℤ) * (m + 1) ≤ N * n i := mul_le_mul_of_nonneg_left (by omega) hNz.le
          nlinarith)
      rw [this, mul_zero]

/-- **T3 (2).** For every prime `p`, every `d ≥ 2` and every period `N = p ^ k ≥ 6` (so for `N = p ^ 3`
in any case) there is a quantity `u ≠ 0` whose `Known N u` is half known, contains `u`, and is mapped
into itself by the rule at all time steps and by all shifts by multiples of `N`. By `known_forever`
the values of `Known N u` now fix `u` and these translates at all times.
What it does NOT state: that a start of this kind arises by itself; nothing for composite contents or
other periods. The bound `N ≥ 4` for `d ≥ 3` is not stated here. -/
theorem exists_standing_supply (d k : ℕ) (hd : 2 ≤ d) (hN : 6 ≤ p ^ k) :
    ∃ u : Qy d (ZMod p), u ≠ 0 ∧ Commuting (Known (p ^ k) u) ∧ u ∈ Known (p ^ k) u ∧
      (∀ (t : ℤ), ∀ v ∈ Known (p ^ k) u, (back ^ t) v ∈ Known (p ^ k) u) ∧
      ∀ (n : Fin d → ℤ), ∀ v ∈ Known (p ^ k) u,
        sh (((p ^ k : ℕ) : ℤ) • n) v ∈ Known (p ^ k) u := by
  obtain ⟨u, hu, h⟩ := exists_of_count (p := p) d k 4 (by
    obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_le hd
    generalize p ^ k = N at hN
    have h1 : 9 ^ e ≤ (4 * N) ^ e := Nat.pow_le_pow_left (by omega) e
    have h2 : (N + 1) * 81 < (4 * N) ^ 2 := by nlinarith
    calc (N + 1) * (2 * 4 + 1) ^ (2 + e) = (N + 1) * 81 * 9 ^ e := by rw [pow_add]; ring
      _ < (4 * N) ^ 2 * 9 ^ e := Nat.mul_lt_mul_of_pos_right h2 (by positivity)
      _ ≤ (4 * N) ^ 2 * (4 * N) ^ e := Nat.mul_le_mul_left _ h1
      _ = (4 * N) ^ (2 + e) := by rw [pow_add])
  exact ⟨u, hu, standing_supply k u h⟩

end existence

/-- The same count for contents modulo 5 in the plane with period 5 (`m = 25`), below the bound `6`. -/
theorem exists_five : ∃ u : Qy 2 (ZMod 5), u ≠ 0 ∧ Commuting (Known (5 ^ 1) u) :=
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  let ⟨u, hu, h⟩ := exists_of_count (p := 5) 2 1 25 (by norm_num)
  ⟨u, hu, (standing_supply 1 u h).1⟩

end Supply

#print axioms Supply.w_pow
#print axioms Supply.val_pow
#print axioms Supply.back_pow_add
#print axioms Supply.finite_test
#print axioms Supply.standing_supply
#print axioms Supply.known_forever
#print axioms Supply.something_unknown
#print axioms Supply.example_known_forever
#print axioms Supply.zero_slice
#print axioms Supply.box_not_known
#print axioms Supply.two_memories
#print axioms Supply.exists_of_count
#print axioms Supply.exists_standing_supply
#print axioms Supply.exists_five
