import SupA
open Finset BasicRuleFronts
noncomputable section
namespace Supply
variable {d : ℕ} {R : Type*} [CommRing R]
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

end Supply
