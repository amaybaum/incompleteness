import Mathlib

/-!
# Parity characterization, forced commutativity and confinement on the ring

Ring update `(p, c) ↦ (c, A c - p)` on `ZMod L` sites with coefficients in a commutative ring.

* Target 2: the common image `ℓ_t` of the single-site directions on the time-`t` slice is trivial
  at every time for even rings (and the infinite chain `L = 0`), and contains the all-ones vector
  at time `h` for `L = 2h + 1`; for `L ≥ 3` it is trivial at all times exactly when `L` is even.
* Target 3 (`BornParity.T3`): the support lemma, and the operator form of T3 over any module:
  under the weakest HM instance and DQ (i) at the relevant times, with `n ≥ 3`, readouts at times
  with `ℓ_t = 0` commute on the support of the free preparation, and on its `U`-orbit.
  `ring_readouts_commute` instantiates it on even rings.
* Target 4: translations in `ℓ_t` leave the counting law at `t` of every single-site
  preparation unchanged.
-/

namespace BornParity

variable {R : Type*} [CommRing R] {L : ℕ}

/-- Translation: `(τ k f) j = f (j - k)`. -/
def τ (k : ZMod L) (f : ZMod L → R) : ZMod L → R := fun j => f (j - k)

/-- The ring drive: `(nb f) j = f (j - 1) + f (j + 1)`. -/
def nb (f : ZMod L → R) : ZMod L → R := fun j => f (j - 1) + f (j + 1)

/-- Point mass at `k`. -/
def δ (k : ZMod L) : ZMod L → R := fun j => if j = k then 1 else 0

/-- Chebyshev columns: `u 0 = 0`, `u 1 = δ 0`, `u (n+2) = nb (u (n+1)) - u n`;
`u (t+1) = S_t(A) δ_0`. -/
def u : ℕ → ZMod L → R
  | 0 => 0
  | 1 => δ 0
  | (n + 2) => nb (u (n + 1)) - u n

@[simp] theorem u_zero : (u 0 : ZMod L → R) = 0 := rfl
@[simp] theorem u_one : (u 1 : ZMod L → R) = δ 0 := rfl
theorem u_succ_succ (n : ℕ) : (u (n + 2) : ZMod L → R) = nb (u (n + 1)) - u n := rfl

theorem δ_sub (k a j : ZMod L) : (δ k (j - a) : R) = δ (k + a) j := by
  simp only [δ, sub_eq_iff_eq_add]

theorem δ_add (k a j : ZMod L) : (δ k (j + a) : R) = δ (k - a) j := by
  simp only [δ, eq_sub_iff_add_eq]

theorem δ_neg (k j : ZMod L) : (δ k (-j) : R) = δ (-k) j := by
  simp only [δ, neg_eq_iff_eq_neg]

theorem nb_δ (k : ZMod L) : (nb (δ k) : ZMod L → R) = δ (k + 1) + δ (k - 1) := by
  funext j; simp [nb, δ_sub, δ_add]

/-- Reflection symmetry of the columns. -/
theorem u_neg (n : ℕ) (j : ZMod L) : (u n (-j) : R) = u n j := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => rfl
    | 1, _ => simp [δ_neg]
    | (n + 2), ih =>
      simp only [u_succ_succ, Pi.sub_apply, nb]
      have e1 : -j - 1 = -(j + 1) := by ring
      have e2 : -j + 1 = -(j - 1) := by ring
      rw [e1, e2, ih (n + 1) (by omega) (j + 1), ih (n + 1) (by omega) (j - 1), ih n (by omega) j]
      ring

/-- Lemma P: `u (n+1) j = u n (j - 1) + δ (-n) j`. -/
theorem u_succ_left (n : ℕ) (j : ZMod L) :
    (u (n + 1) j : R) = u n (j - 1) + δ (-(n : ZMod L)) j := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp
    | 1, _ =>
      simp only [u_succ_succ, Pi.sub_apply, nb, u_one, u_zero, Pi.zero_apply, δ_sub, δ_add,
        sub_zero, Nat.cast_one, zero_add, zero_sub]
    | (n + 2), ih =>
      rw [u_succ_succ (n + 1), Pi.sub_apply, nb, ih (n + 1) (by omega) (j + 1), δ_add]
      have e2 : j + 1 - 1 = j := by ring
      have e4 : -((n + 1 : ℕ) : ZMod L) - 1 = -((n + 2 : ℕ) : ZMod L) := by push_cast; ring
      rw [e2, e4]
      ring


/-- Lemma P mirrored: `u (n+1) j = u n (j + 1) + δ n j`. -/
theorem u_succ_right (n : ℕ) (j : ZMod L) :
    (u (n + 1) j : R) = u n (j + 1) + δ (n : ZMod L) j := by
  have h := u_succ_left (R := R) n (-j)
  rw [show -j - 1 = -(j + 1) by ring, δ_neg, neg_neg, u_neg, u_neg] at h
  exact h

/-- Second difference: `u n j - u n (j - 2) = δ (1 - n) j - δ (n + 1) j`. -/
theorem u_sub_two (n : ℕ) (j : ZMod L) :
    (u n j : R) - u n (j - 2) = δ (1 - (n : ZMod L)) j - δ ((n : ZMod L) + 1) j := by
  have h1 := u_succ_right (R := R) n (j - 1)
  have h2 := u_succ_left (R := R) n (j - 1)
  rw [show j - 1 + 1 = j by ring, δ_sub] at h1
  rw [show j - 1 - 1 = j - 2 by ring, δ_sub, show -(n : ZMod L) + 1 = 1 - n by ring] at h2
  linear_combination h2 - h1

omit [CommRing R] in
/-- Period two from two reflection symmetries (Lemma S). -/
theorem period_two_of_sym {K : Type*} (g : ZMod L → K) (hg : ∀ j, g (-j) = g j)
    (hs : ∀ j, g (-j - 1) = g (j - 1)) (j : ZMod L) : g (j + 2) = g j := by
  have h1 := hs (-j - 1)
  have e1 : (-(-j - 1) - 1 : ZMod L) = j := by ring
  have e2 : (-j - 1 - 1 : ZMod L) = -(j + 2) := by ring
  rw [e1, e2, hg] at h1
  exact h1.symm

/-- Parity of a site, for even `L`. -/
def par (h2 : 2 ∣ L) : ZMod L →+* ZMod 2 := ZMod.castHom h2 (ZMod 2)

omit [CommRing R] in
theorem ne_of_par_ne (h2 : 2 ∣ L) {x y : ZMod L} (h : par h2 x ≠ par h2 y) : x ≠ y := by
  rintro rfl; exact h rfl

/-- The column `u n` vanishes off the sites of parity `n + 1`. -/
theorem u_parity (h2 : 2 ∣ L) (n : ℕ) (j : ZMod L)
    (hj : par h2 j ≠ (n : ZMod 2) + 1) : (u n j : R) = 0 := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => rfl
    | 1, _ =>
      simp only [u_one, δ]
      rw [if_neg]
      rintro rfl
      apply hj
      rw [map_zero]
      decide
    | (n + 2), ih =>
      simp only [u_succ_succ, Pi.sub_apply, nb]
      have hp : par h2 j ≠ (n : ZMod 2) + 1 := by
        intro h; apply hj; rw [h]; push_cast
        generalize (n : ZMod 2) = c; revert c; decide
      have a1 : par h2 (j - 1) ≠ ((n + 1 : ℕ) : ZMod 2) + 1 := by
        rw [map_sub, map_one]; push_cast
        generalize (n : ZMod 2) = c at hp ⊢; generalize par h2 j = p at hp ⊢
        revert p c; decide
      have a2 : par h2 (j + 1) ≠ ((n + 1 : ℕ) : ZMod 2) + 1 := by
        rw [map_add, map_one]; push_cast
        generalize (n : ZMod 2) = c at hp ⊢; generalize par h2 j = p at hp ⊢
        revert p c; decide
      rw [ih (n + 1) (by omega) (j - 1) a1, ih (n + 1) (by omega) (j + 1) a2,
        ih n (by omega) j hp]
      ring

/-- Coefficient extraction (even `L`): if `b • u (n+1) - a • u n` has period two, then `b = 0`
unless `-n = n + 2`, and `a = 0` unless `1 - n = n + 1`. -/
theorem coef_vanish (h2 : 2 ∣ L) (n : ℕ) (a b : R)
    (hper : ∀ j : ZMod L, (b * u (n + 1) (j + 2) - a * u n (j + 2) : R)
      = b * u (n + 1) j - a * u n j) :
    (-(n : ZMod L) ≠ (n : ZMod L) + 2 → b = 0) ∧
      (1 - (n : ZMod L) ≠ (n : ZMod L) + 1 → a = 0) := by
  have key : ∀ j : ZMod L,
      b * (δ (1 - ((n + 1 : ℕ) : ZMod L)) j - δ (((n + 1 : ℕ) : ZMod L) + 1) j)
        - a * (δ (1 - (n : ZMod L)) j - δ ((n : ZMod L) + 1) j) = (0 : R) := by
    intro j
    have h := hper (j - 2)
    rw [show j - 2 + 2 = j by ring] at h
    have s1 := u_sub_two (R := R) (n + 1) j
    have s0 := u_sub_two (R := R) n j
    linear_combination h - b * s1 + a * s0
  have c1 : (1 - ((n + 1 : ℕ) : ZMod L)) = -(n : ZMod L) := by push_cast; ring
  have c2 : (((n + 1 : ℕ) : ZMod L) + 1) = (n : ZMod L) + 2 := by push_cast; ring
  have q1 : -(n : ZMod L) ≠ 1 - n := by
    apply ne_of_par_ne h2
    simp only [map_neg, map_sub, map_natCast, map_one]
    generalize (n : ZMod 2) = c; revert c; decide
  have q2 : -(n : ZMod L) ≠ n + 1 := by
    apply ne_of_par_ne h2
    simp only [map_neg, map_add, map_natCast, map_one]
    generalize (n : ZMod 2) = c; revert c; decide
  have q3 : 1 - (n : ZMod L) ≠ n + 2 := by
    apply ne_of_par_ne h2
    simp only [map_sub, map_add, map_natCast, map_one, map_ofNat]
    generalize (n : ZMod 2) = c; revert c; decide
  refine ⟨fun hne => ?_, fun hne => ?_⟩
  · have k := key (-(n : ZMod L))
    rw [c1, c2] at k
    simp only [δ, if_true, if_neg hne, if_neg q1, if_neg q2] at k
    linear_combination k
  · have k := key (1 - (n : ZMod L))
    rw [c1, c2] at k
    simp only [δ, if_true, if_neg hne, if_neg q1.symm, if_neg q3] at k
    linear_combination -k

/-- Two parity supports force zero: `g = c • u n` and `g = c' • τ (-1) (u n)` give `g = 0`. -/
theorem zero_of_two_shifts (h2 : 2 ∣ L) (n : ℕ) (g : ZMod L → R) (c c' : R)
    (hg : ∀ j, g j = c * u n j) (hh : ∀ j, g j = c' * u n (j + 1)) (j : ZMod L) : g j = 0 := by
  by_cases hp : par h2 j = (n : ZMod 2) + 1
  · rw [hh, u_parity h2 n (j + 1), mul_zero]
    rw [map_add, map_one, hp]
    generalize (n : ZMod 2) = c; revert c; decide
  · rw [hg, u_parity h2 n j hp, mul_zero]

/-! ### The ring update and the images of single-site directions -/

/-- The ring update `(p, c) ↦ (c, A c - p)` with `A` the nearest-neighbour drive. -/
def stepR (x : ZMod L → R × R) : ZMod L → R × R :=
  fun j => ((x j).2, (x (j - 1)).2 + (x (j + 1)).2 - (x j).1)

/-- A configuration supported at site `i`, with previous value `a` and current value `b`. -/
def single (i : ZMod L) (a b : R) : ZMod L → R × R := fun j => (a * δ i j, b * δ i j)

/-- The image at time `t` of the directions supported at site `i`, read on the current slice. -/
def Img (i : ZMod L) (t : ℕ) : Set (ZMod L → R) :=
  {g | ∃ a b : R, (fun j => ((stepR^[t] (single i a b)) j).2) = g}

theorem cur_two_step (x : ZMod L → R × R) (t : ℕ) (j : ZMod L) :
    ((stepR^[t + 2] x) j).2 =
      ((stepR^[t + 1] x) (j - 1)).2 + ((stepR^[t + 1] x) (j + 1)).2 - ((stepR^[t] x) j).2 := by
  rw [Function.iterate_succ_apply' stepR (t + 1), Function.iterate_succ_apply' stepR t]
  rfl

/-- Closed form of the current slice of a single-site direction. -/
theorem cur_single (i : ZMod L) (a b : R) (t : ℕ) (j : ZMod L) :
    ((stepR^[t] (single i a b)) j).2 = b * u (t + 1) (j - i) - a * u t (j - i) := by
  induction t using Nat.strong_induction_on generalizing j with
  | _ t ih =>
    match t, ih with
    | 0, _ =>
      simp only [Function.iterate_zero, id, single, u_one, u_zero, Pi.zero_apply, mul_zero,
        sub_zero, δ_sub, zero_add]
    | 1, _ =>
      have f1 : (u 1 (j - i - 1) : R) = δ (i + 1) j := by
        rw [u_one, δ_sub, δ_sub]; congr 1; ring
      have f2 : (u 1 (j - i + 1) : R) = δ (i - 1) j := by
        rw [u_one, δ_add, δ_sub]; congr 1; ring
      have f3 : (u 1 (j - i) : R) = δ i j := by
        rw [u_one, δ_sub, zero_add]
      simp only [Function.iterate_one, stepR, single, u_succ_succ, Pi.sub_apply, nb, zero_add,
        u_zero, Pi.zero_apply, sub_zero, f1, f2, f3, δ_sub, δ_add]
      ring
    | (t + 2), ih =>
      rw [cur_two_step, ih (t + 1) (by omega), ih (t + 1) (by omega), ih t (by omega),
        u_succ_succ (t + 1), u_succ_succ t]
      simp only [Pi.sub_apply, nb]
      rw [show j - 1 - i = j - i - 1 by ring, show j + 1 - i = j - i + 1 by ring]
      ring

theorem mem_Img (i : ZMod L) (t : ℕ) (g : ZMod L → R) :
    g ∈ Img i t ↔ ∃ a b : R, ∀ j, g j = b * u (t + 1) (j - i) - a * u t (j - i) := by
  constructor
  · rintro ⟨a, b, rfl⟩
    exact ⟨a, b, fun j => cur_single i a b t j⟩
  · rintro ⟨a, b, h⟩
    exact ⟨a, b, funext fun j => (cur_single i a b t j).trans (h j).symm⟩

/-! ### Even rings: the common image is trivial -/

/-- Even ring (or the infinite chain `L = 0`), any commutative coefficient ring: the images of
two adjacent sites meet only in zero, at every time. -/
theorem adjacent_images_trivial (h2 : 2 ∣ L) (hL : (2 : ZMod L) ≠ 0) (t : ℕ)
    (g : ZMod L → R) (h0 : g ∈ Img 0 t) (h1 : g ∈ Img (-1) t) : g = 0 := by
  obtain ⟨a, b, hg⟩ := (mem_Img 0 t g).1 h0
  obtain ⟨a', b', hh⟩ := (mem_Img (-1) t g).1 h1
  simp only [sub_zero] at hg
  simp only [sub_neg_eq_add] at hh
  have sym : ∀ j, g (-j) = g j := by
    intro j; rw [hg, hg, u_neg, u_neg]
  have shf : ∀ j, g (j - 1) = b' * u (t + 1) j - a' * u t j := by
    intro j; rw [hh, show j - 1 + 1 = j by ring]
  have sym' : ∀ j, g (-j - 1) = g (j - 1) := by
    intro j; rw [shf, shf, u_neg, u_neg]
  have per := period_two_of_sym g sym sym'
  have cv := coef_vanish h2 t a b (fun j => by rw [← hg, ← hg]; exact per j)
  have cv' := coef_vanish h2 t a' b' (fun j => by
    rw [← shf, ← shf, show j + 2 - 1 = (j - 1) + 2 by ring]; exact per (j - 1))
  funext j
  by_cases d1 : -(t : ZMod L) = t + 2
  · have d2 : 1 - (t : ZMod L) ≠ t + 1 := by
      intro d2; apply hL; linear_combination d2 - d1
    have ha := cv.2 d2
    have ha' := cv'.2 d2
    apply zero_of_two_shifts h2 (t + 1) g b b'
    · intro k; rw [hg, ha]; ring
    · intro k; rw [hh, ha']; ring
  · have hb := cv.1 d1
    have hb' := cv'.1 d1
    by_cases d2 : 1 - (t : ZMod L) = t + 1
    · apply zero_of_two_shifts h2 t g (-a) (-a')
      · intro k; rw [hg, hb]; ring
      · intro k; rw [hh, hb']; ring
    · rw [hg, hb, cv.2 d2]; simp

/-- Corollary: for even `L` the common image of all sites is trivial at every time. -/
theorem common_image_trivial_of_even (h2 : 2 ∣ L) (hL : (2 : ZMod L) ≠ 0) (t : ℕ)
    (g : ZMod L → R) (hall : ∀ i, g ∈ Img i t) : g = 0 :=
  adjacent_images_trivial h2 hL t g (hall 0) (hall (-1))

/-! ### Odd rings: a nonzero common image at time `h` -/

theorem δ_cast (k j : ZMod L) : (δ k j : R) = ((δ k j : ℤ) : R) := by
  simp only [δ]; split_ifs <;> simp

/-- The columns over `R` are the images of the integer columns. -/
theorem u_cast (n : ℕ) (j : ZMod L) : (u n j : R) = ((u n j : ℤ) : R) := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp
    | 1, _ => simp only [u_one]; exact δ_cast 0 j
    | (n + 2), ih =>
      simp only [u_succ_succ, Pi.sub_apply, nb]
      rw [ih (n + 1) (by omega), ih (n + 1) (by omega), ih n (by omega)]
      push_cast; ring

theorem sum_u [NeZero L] (n : ℕ) : (∑ j : ZMod L, (u n j : R)) = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp
    | 1, _ => simp [δ]
    | (n + 2), ih =>
      simp only [u_succ_succ, Pi.sub_apply, nb, Finset.sum_sub_distrib, Finset.sum_add_distrib]
      have s1 : (∑ j : ZMod L, (u (n + 1) (j - 1) : R)) = ∑ j, u (n + 1) j :=
        Fintype.sum_equiv (Equiv.subRight 1) _ _ (fun _ => rfl)
      have s2 : (∑ j : ZMod L, (u (n + 1) (j + 1) : R)) = ∑ j, u (n + 1) j :=
        Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)
      rw [s1, s2, ih (n + 1) (by omega), ih n (by omega)]
      push_cast; ring

/-- On the odd ring `L = 2h+1`, `u (h+1) + u h` is the all-ones vector. -/
theorem u_pair_eq_one (h : ℕ) (j : ZMod (2 * h + 1)) :
    (u (h + 1) j + u h j : R) = 1 := by
  set D : ZMod (2 * h + 1) → ℤ := fun j => u (h + 1) j + u h j with hD
  have hz : ((2 * h + 1 : ℕ) : ZMod (2 * h + 1)) = 0 := ZMod.natCast_self _
  have e1 : (1 : ZMod (2 * h + 1)) - ((h + 1 : ℕ) : ZMod (2 * h + 1)) = (h : ZMod _) + 1 := by
    push_cast at hz ⊢; linear_combination -hz
  have e2 : (1 : ZMod (2 * h + 1)) - (h : ZMod _) = (h : ZMod _) + 2 := by
    push_cast at hz ⊢; linear_combination -hz
  have e4 : (((h + 1 : ℕ) : ZMod (2 * h + 1)) + 1) = (h : ZMod _) + 2 := by push_cast; ring
  have per : ∀ k, D (k + 2) = D k := by
    intro k
    have a1 := u_sub_two (R := ℤ) (L := 2 * h + 1) (h + 1) (k + 2)
    have a0 := u_sub_two (R := ℤ) (L := 2 * h + 1) h (k + 2)
    rw [show k + 2 - 2 = k by ring, e1, e4] at a1
    rw [show k + 2 - 2 = k by ring, e2] at a0
    simp only [hD]
    linear_combination a1 + a0
  have perk : ∀ m : ℕ, D (2 * (m : ZMod (2 * h + 1))) = D 0 := by
    intro m
    induction m with
    | zero => simp
    | succ m ihm => rw [← ihm, ← per (2 * (m : ZMod (2 * h + 1)))]; congr 1; push_cast; ring
  have const : ∀ k, D k = D 0 := by
    intro k
    have hk : k = 2 * (((((h + 1 : ℕ) : ZMod (2 * h + 1)) * k).val : ℕ) : ZMod (2 * h + 1)) := by
      rw [ZMod.natCast_zmod_val, ← mul_assoc]
      have : (2 : ZMod (2 * h + 1)) * ((h + 1 : ℕ) : ZMod _) = 1 := by
        push_cast at hz ⊢; linear_combination hz
      rw [this, one_mul]
    rw [hk, perk]
  have hsum : (∑ k : ZMod (2 * h + 1), D k) = 2 * h + 1 := by
    simp only [hD, Finset.sum_add_distrib, sum_u]; push_cast; ring
  have hsum' : (∑ k : ZMod (2 * h + 1), D k) = (2 * h + 1) * D 0 := by
    rw [Finset.sum_congr rfl (fun k _ => const k), Finset.sum_const, Finset.card_univ,
      ZMod.card, nsmul_eq_mul]; push_cast; ring
  have d0 : D 0 = 1 := by
    have hpos : (2 * (h : ℤ) + 1) ≠ 0 := by omega
    have := hsum'.symm.trans hsum
    have : (2 * (h : ℤ) + 1) * (D 0 - 1) = 0 := by linear_combination this
    rcases mul_eq_zero.1 this with h' | h'
    · exact absurd h' hpos
    · linear_combination h'
  have dj : D j = 1 := (const j).trans d0
  rw [u_cast, u_cast (R := R) h]
  have : ((u (h + 1) j : ℤ) : R) + ((u h j : ℤ) : R) = ((D j : ℤ) : R) := by
    simp only [hD]; push_cast; ring
  rw [this, dj, Int.cast_one]

/-- Odd ring `L = 2h+1`: the all-ones vector lies in the image of every site at time `h`. -/
theorem ones_mem_Img_of_odd (h : ℕ) (i : ZMod (2 * h + 1)) :
    (fun _ => (1 : R)) ∈ Img i h := by
  rw [mem_Img]
  refine ⟨-1, 1, fun j => ?_⟩
  have := u_pair_eq_one (R := R) h (j - i)
  show (1 : R) = _
  linear_combination -this

/-! ### Characterization -/

/-- For `L ≥ 3` and a nontrivial commutative coefficient ring, the common image of all
single-site directions is trivial at every time exactly when `L` is even. -/
theorem common_image_trivial_iff_even [Nontrivial R] (hL3 : 3 ≤ L) :
    (∀ (t : ℕ) (g : ZMod L → R), (∀ i, g ∈ Img i t) → g = 0) ↔ Even L := by
  constructor
  · intro H
    by_contra hodd
    rw [Nat.not_even_iff_odd] at hodd
    obtain ⟨h, rfl⟩ := hodd
    have := H h (fun _ => (1 : R)) (fun i => ones_mem_Img_of_odd h i)
    exact one_ne_zero (congrFun this 0)
  · intro he
    have h2 : 2 ∣ L := even_iff_two_dvd.1 he
    have hL : (2 : ZMod L) ≠ 0 := by
      intro h0
      have : ((2 : ℕ) : ZMod L) = 0 := by exact_mod_cast h0
      rw [ZMod.natCast_eq_zero_iff] at this
      have := Nat.le_of_dvd (by norm_num) this
      omega
    intro t g hall
    exact common_image_trivial_of_even h2 hL t g hall

end BornParity

namespace BornParity.T3

open scoped ComplexOrder MatrixOrder

set_option linter.unusedSectionVars false

open Matrix in
/-- Support lemma: a projector whose expectation in a positive semidefinite `ρ` equals the trace
of `ρ` acts as the identity on the range of `ρ`. -/
theorem support_fixed {n 𝕜 : Type*} [Fintype n] [DecidableEq n] [RCLike 𝕜]
    {ρ E : Matrix n n 𝕜} (hρ : ρ.PosSemidef) (hE : Eᴴ = E) (hEE : E * E = E)
    (htr : (ρ * E).trace = ρ.trace) : E * ρ = ρ := by
  set F : Matrix n n 𝕜 := 1 - E with hF
  have hFh : Fᴴ = F := by rw [hF, conjTranspose_sub, conjTranspose_one, hE]
  have hFF : F * F = F := by
    rw [hF, sub_mul, mul_sub, mul_sub, hEE, one_mul, mul_one, one_mul]; abel
  have htrF : (ρ * F).trace = 0 := by
    rw [hF, mul_sub, mul_one, trace_sub, htr, sub_self]
  obtain ⟨B, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hρ.nonneg
  rw [star_eq_conjTranspose] at htrF ⊢
  have h1 : (Bᴴ * B * F).trace = ((B * F)ᴴ * (B * F)).trace := by
    rw [conjTranspose_mul, hFh]
    calc (Bᴴ * B * F).trace = (Bᴴ * B * F * F).trace := by rw [mul_assoc _ F F, hFF]
      _ = (F * (Bᴴ * B * F)).trace := by rw [trace_mul_comm]
      _ = (F * Bᴴ * (B * F)).trace := by simp only [mul_assoc]
  rw [h1, trace_conjTranspose_mul_self_eq_zero_iff] at htrF
  have h2 : Bᴴ * B * F = 0 := by rw [mul_assoc, htrF, mul_zero]
  have h3 : F * (Bᴴ * B) = 0 := by
    have := congrArg conjTranspose h2
    rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose, hFh,
      conjTranspose_zero] at this
    simpa only [mul_assoc] using this
  rw [hF, sub_mul, one_mul, sub_eq_zero] at h3
  exact h3.symm

open Matrix in
/-- The support lemma on the range of `ρ`: a certain event fixes every vector of the support. -/
theorem support_fixed_range {n 𝕜 : Type*} [Fintype n] [DecidableEq n] [RCLike 𝕜]
    {ρ E : Matrix n n 𝕜} (hρ : ρ.PosSemidef) (hE : Eᴴ = E) (hEE : E * E = E)
    (htr : (ρ * E).trace = ρ.trace) (w : n → 𝕜) (hw : w ∈ LinearMap.range (Matrix.toLin' ρ)) :
    Matrix.toLin' E w = w := by
  obtain ⟨v, rfl⟩ := hw
  rw [Matrix.toLin'_apply, Matrix.toLin'_apply, Matrix.mulVec_mulVec,
    support_fixed hρ hE hEE htr]

/-! ### Projective measurements and events -/

/-- A projective measurement with finitely many outcomes on an `R`-module `H`. -/
structure PVM (R H Y : Type*) [CommRing R] [AddCommGroup H] [Module R H] [Fintype Y] where
  P : Y → Module.End R H
  idem : ∀ y, P y * P y = P y
  orth : ∀ y y', y ≠ y' → P y * P y' = 0
  total : ∑ y, P y = 1

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H]

namespace PVM

variable {Y : Type*} [Fintype Y] [DecidableEq Y] (Q : PVM R H Y)

/-- The projector of an event `B`. -/
def ev (B : Finset Y) : Module.End R H := ∑ y ∈ B, Q.P y

theorem ev_mul_P {B : Finset Y} {y : Y} (hy : y ∈ B) : Q.ev B * Q.P y = Q.P y := by
  rw [ev, Finset.sum_mul, Finset.sum_eq_single y (fun b _ hb => Q.orth b y hb)
    (fun h => absurd hy h), Q.idem]

theorem ev_mul_P_of_not {B : Finset Y} {y : Y} (hy : y ∉ B) : Q.ev B * Q.P y = 0 := by
  rw [ev, Finset.sum_mul]
  exact Finset.sum_eq_zero fun b hb => Q.orth b y (by rintro rfl; exact hy hb)

theorem P_mul_ev_of_not {B : Finset Y} {y : Y} (hy : y ∉ B) : Q.P y * Q.ev B = 0 := by
  rw [ev, Finset.mul_sum]
  exact Finset.sum_eq_zero fun b hb => Q.orth y b (by rintro rfl; exact hy hb)

theorem ev_mul_ev (B B' : Finset Y) : Q.ev B * Q.ev B' = Q.ev (B ∩ B') := by
  rw [ev, ev, ev, Finset.mul_sum, ← Finset.sum_filter_add_sum_filter_not B' (· ∈ B)]
  rw [Finset.sum_eq_zero (s := Finset.filter (fun y => y ∉ B) B')
    (fun y hy => by rw [← ev, Q.ev_mul_P_of_not (Finset.mem_filter.1 hy).2]), add_zero]
  rw [Finset.sum_congr rfl (fun y hy => by rw [← ev, Q.ev_mul_P (Finset.mem_filter.1 hy).2])]
  congr 1
  ext y; simp [and_comm]

theorem ev_univ : Q.ev Finset.univ = 1 := Q.total

theorem ev_singleton (y : Y) : Q.ev {y} = Q.P y := Finset.sum_singleton _ _

theorem ev_compl (B : Finset Y) : Q.ev Bᶜ = 1 - Q.ev B := by
  rw [← Q.ev_univ, ev, ev, ev, ← Finset.sum_compl_add_sum B]; abel

theorem ev_idem (B : Finset Y) : Q.ev B * Q.ev B = Q.ev B := by
  rw [Q.ev_mul_ev, Finset.inter_self]

theorem sum_apply (w : H) : ∑ y, Q.P y w = w := by
  rw [← LinearMap.sum_apply, Q.total, Module.End.one_apply]

end PVM

/-! ### Linear-algebra helpers -/

/-- `E` acts on `M` as the identity or as zero. -/
def Acts01 (E : Module.End R H) (M : Submodule R H) : Prop :=
  (∀ w ∈ M, E w = w) ∨ (∀ w ∈ M, E w = 0)

theorem Acts01.comm {E F : Module.End R H} {M : Submodule R H} (hE : Acts01 E M)
    (hF : Acts01 F M) : ∀ w ∈ M, E (F w) = F (E w) := by
  intro w hw
  rcases hE with hE | hE <;> rcases hF with hF | hF <;> simp [hE w hw, hF w hw]

theorem Acts01.mapsTo {E : Module.End R H} {M : Submodule R H} (hE : Acts01 E M) :
    ∀ w ∈ M, E w ∈ M := by
  intro w hw
  rcases hE with hE | hE
  · rw [hE w hw]; exact hw
  · rw [hE w hw]; exact M.zero_mem

theorem eq_on_iSup {κ : Type*} (M : κ → Submodule R H) (φ ψ : Module.End R H)
    (h : ∀ k, ∀ w ∈ M k, φ w = ψ w) : ∀ w ∈ ⨆ k, M k, φ w = ψ w := by
  intro w hw
  exact Submodule.iSup_induction M (motive := fun w => φ w = ψ w) hw h (by simp)
    (fun x y hx hy => by simp [map_add, hx, hy])

theorem mapsTo_iSup {κ : Type*} (M : κ → Submodule R H) (E : Module.End R H)
    (h : ∀ k, ∀ w ∈ M k, E w ∈ M k) : ∀ w ∈ ⨆ k, M k, E w ∈ ⨆ k, M k := by
  intro w hw
  exact Submodule.iSup_induction M (motive := fun w => E w ∈ ⨆ k, M k) hw
    (fun k w hw => Submodule.mem_iSup_of_mem k (h k w hw)) (by simp)
    (fun x y hx hy => by rw [map_add]; exact add_mem hx hy)

/-! ### The model class -/

variable {ι A : Type*} [Fintype ι] [DecidableEq ι] [Fintype A] [DecidableEq A]

/-- Points of the free fibre of the single-site preparation at `i` through `x`. -/
def fib (i : ι) (x : ι → A × A) : Set (ι → A × A) := {x' | ∀ k, k ≠ i → x' k = x k}

theorem mem_fib_symm {i : ι} {x x' : ι → A × A} (h : x' ∈ fib i x) : x ∈ fib i x' :=
  fun k hk => (h k hk).symm

theorem fib_trans {i : ι} {x x' x'' : ι → A × A} (h : x' ∈ fib i x) (h' : x'' ∈ fib i x') :
    x'' ∈ fib i x := fun k hk => (h' k hk).trans (h k hk)

/-- The data of T3. `Q t` is the readout at time `t` with slice map `f t`; `Supp i x` is the
support of the single-site preparation free at `i` through `x`; `S` is the support of the fully
free preparation. `hm` is the weakest instance of HM; `det` is DQ (i) at the times in `T`,
in the form delivered by `support_fixed`: an event certain on a preparation acts as the
identity on its support. -/
structure Model (R H ι A : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Fintype ι] [DecidableEq ι] [Fintype A] [DecidableEq A] where
  Q : ℕ → PVM R H (ι → A)
  f : ℕ → (ι → A × A) → (ι → A)
  T : Set ℕ
  Supp : ι → (ι → A × A) → Submodule R H
  S : Submodule R H
  hm : ∀ i, S = ⨆ x, Supp i x
  det : ∀ t ∈ T, ∀ (B : Finset (ι → A)) (i : ι) (x : ι → A × A),
    (∀ x' ∈ fib i x, f t x' ∈ B) → ∀ w ∈ Supp i x, (Q t).ev B w = w

namespace Model

variable (M : Model R H ι A)

theorem det0 {t : ℕ} (ht : t ∈ M.T) {B : Finset (ι → A)} {i : ι} {x : ι → A × A}
    (h : ∀ x' ∈ fib i x, M.f t x' ∉ B) : ∀ w ∈ M.Supp i x, (M.Q t).ev B w = 0 := by
  intro w hw
  have := M.det t ht Bᶜ i x (fun x' hx' => Finset.mem_compl.2 (h x' hx')) w hw
  rw [PVM.ev_compl, LinearMap.sub_apply, Module.End.one_apply, sub_eq_self] at this
  exact this

/-- An event at time `t` whose occurrence depends only on the coordinates off site `i`. -/
def OffDep (t : ℕ) (i : ι) (B : Finset (ι → A)) : Prop :=
  ∀ x x', x' ∈ fib i x → (M.f t x' ∈ B ↔ M.f t x ∈ B)

theorem acts01_of_offDep {t : ℕ} (ht : t ∈ M.T) {i : ι} {B : Finset (ι → A)}
    (hB : M.OffDep t i B) (x : ι → A × A) : Acts01 ((M.Q t).ev B) (M.Supp i x) := by
  by_cases hx : M.f t x ∈ B
  · exact Or.inl (M.det t ht B i x fun x' hx' => (hB x x' hx').2 hx)
  · exact Or.inr (M.det0 ht fun x' hx' h => hx ((hB x x' hx').1 h))

theorem supp_le (i : ι) (x : ι → A × A) : M.Supp i x ≤ M.S := by
  rw [M.hm i]; exact le_iSup (M.Supp i) x

theorem mapsTo_S {t : ℕ} (ht : t ∈ M.T) {i : ι} {B : Finset (ι → A)}
    (hB : M.OffDep t i B) : ∀ w ∈ M.S, (M.Q t).ev B w ∈ M.S := by
  rw [M.hm i]
  exact mapsTo_iSup _ _ fun x => (M.acts01_of_offDep ht hB x).mapsTo

/-- T3 (c), general form: two events that depend only on the coordinates off a common site
commute on `S`. -/
theorem comm_S {s t : ℕ} (hs : s ∈ M.T) (ht : t ∈ M.T) {i : ι} {B B' : Finset (ι → A)}
    (hB : M.OffDep s i B) (hB' : M.OffDep t i B') :
    ∀ w ∈ M.S, (M.Q s).ev B ((M.Q t).ev B' w) = (M.Q t).ev B' ((M.Q s).ev B w) := by
  rw [M.hm i]
  exact eq_on_iSup _ ((M.Q s).ev B * (M.Q t).ev B') ((M.Q t).ev B' * (M.Q s).ev B)
    fun x => (M.acts01_of_offDep hs hB x).comm (M.acts01_of_offDep ht hB' x)

end Model

theorem PVM.sum_coord {Y : Type*} [Fintype Y] (Q : PVM R H (ι → Y)) [DecidableEq Y] (k : ι) :
    ∑ a, Q.ev (Finset.univ.filter fun z => z k = a) = 1 := by
  rw [← Q.ev_univ]
  exact Finset.sum_fiberwise Finset.univ (fun z => z k) Q.P

theorem PVM.ev_forall_fixed {Y : Type*} [Fintype Y] [DecidableEq Y] (Q : PVM R H (ι → Y))
    (g : ι → Y) (w : H) (K : Finset ι)
    (h : ∀ k ∈ K, Q.ev (Finset.univ.filter fun z => z k = g k) w = w) :
    Q.ev (Finset.univ.filter fun z => ∀ k ∈ K, z k = g k) w = w := by
  induction K using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true,
      Finset.filter_true, Q.ev_univ, Module.End.one_apply]
  | insert k0 K hk0 ih =>
    have e : (Finset.univ.filter fun z : ι → Y => ∀ k ∈ insert k0 K, z k = g k) =
        (Finset.univ.filter fun z => z k0 = g k0) ∩
          (Finset.univ.filter fun z => ∀ k ∈ K, z k = g k) := by
      ext z; simp
    rw [e, ← Q.ev_mul_ev, Module.End.mul_apply,
      ih (fun k hk => h k (Finset.mem_insert_of_mem hk)), h k0 (Finset.mem_insert_self _ _)]

namespace Model

variable (M : Model R H ι A)

/-- The event `z k = a` for the readout at time `t`. -/
def coordEv (t : ℕ) (k : ι) (a : A) : Module.End R H :=
  (M.Q t).ev (Finset.univ.filter fun z => z k = a)

/-- Joint eigenspace of the coordinate readouts inside `S`: `c_k = (x k).2` read at `t0` and
`p_k = (x k).1` read at `t1`, for every site `k`. -/
def Spt (t0 t1 : ℕ) (x : ι → A × A) : Submodule R H :=
  M.S ⊓ ⨅ k, (LinearMap.eqLocus (M.coordEv t0 k (x k).2) LinearMap.id ⊓
    LinearMap.eqLocus (M.coordEv t1 k (x k).1) LinearMap.id)

theorem coordEv_idem (t : ℕ) (k : ι) (a : A) (w : H) :
    M.coordEv t k a (M.coordEv t k a w) = M.coordEv t k a w := by
  rw [← Module.End.mul_apply, coordEv, PVM.ev_idem]

theorem coordEv_comm (t : ℕ) (k l : ι) (a b : A) (w : H) :
    M.coordEv t k a (M.coordEv t l b w) = M.coordEv t l b (M.coordEv t k a w) := by
  simp only [coordEv, ← Module.End.mul_apply, PVM.ev_mul_ev, Finset.inter_comm]

theorem sum_coordEv (t : ℕ) (k : ι) (w : H) : ∑ a, M.coordEv t k a w = w := by
  simp only [coordEv, ← LinearMap.sum_apply, PVM.sum_coord, Module.End.one_apply]

theorem mem_Spt {t0 t1 : ℕ} {x : ι → A × A} {w : H} :
    w ∈ M.Spt t0 t1 x ↔ w ∈ M.S ∧
      ∀ k, M.coordEv t0 k (x k).2 w = w ∧ M.coordEv t1 k (x k).1 w = w := by
  simp [Spt, Submodule.mem_inf, Submodule.mem_iInf, LinearMap.mem_eqLocus]

section readable

variable {M} {t0 t1 : ℕ} (h0 : t0 ∈ M.T) (h1 : t1 ∈ M.T)
  (hc : ∀ x, M.f t0 x = fun k => (x k).2) (hp : ∀ x, M.f t1 x = fun k => (x k).1)

include hc in
theorem offDep_c {i k : ι} (hik : i ≠ k) (a : A) :
    M.OffDep t0 i (Finset.univ.filter fun z => z k = a) := by
  intro x x' hx'
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hc, hx' k (Ne.symm hik)]

include hp in
theorem offDep_p {i k : ι} (hik : i ≠ k) (b : A) :
    M.OffDep t1 i (Finset.univ.filter fun z => z k = b) := by
  intro x x' hx'
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hp, hx' k (Ne.symm hik)]

include h0 h1 hc hp in
/-- T3 (c): for `n ≥ 3` the coordinate readouts `c_k` at `t0` and `p_l` at `t1` commute on `S`. -/
theorem coord_comm (hn3 : ∀ k l : ι, ∃ i, i ≠ k ∧ i ≠ l) (k l : ι) (a b : A) :
    ∀ w ∈ M.S, M.coordEv t0 k a (M.coordEv t1 l b w) = M.coordEv t1 l b (M.coordEv t0 k a w) := by
  obtain ⟨i, hik, hil⟩ := hn3 k l
  exact M.comm_S h0 h1 (offDep_c hc hik a) (offDep_p hp hil b)

include h0 h1 hc hp in
/-- T3 (c), decomposition: for `n ≥ 3`, `S` is spanned by the joint eigenspaces of the
coordinate readouts. -/
theorem S_le_iSup_Spt [Nonempty ι] (hn3 : ∀ k l : ι, ∃ i, i ≠ k ∧ i ≠ l) :
    M.S ≤ ⨆ x, M.Spt t0 t1 x := by
  intro w hw
  obtain i0 : ι := Classical.arbitrary ι
  rw [M.hm i0] at hw
  refine Submodule.iSup_induction _ (motive := fun w => w ∈ ⨆ x, M.Spt t0 t1 x) hw ?_
    (Submodule.zero_mem _) (fun _ _ => Submodule.add_mem _)
  intro x w hw
  have hwS := M.supp_le i0 x hw
  obtain ⟨j, hj, -⟩ := hn3 i0 i0
  have mc : ∀ a, ∀ v ∈ M.S, M.coordEv t0 i0 a v ∈ M.S :=
    fun a => M.mapsTo_S h0 (offDep_c hc hj a)
  have mp : ∀ b, ∀ v ∈ M.S, M.coordEv t1 i0 b v ∈ M.S :=
    fun b => M.mapsTo_S h1 (offDep_p hp hj b)
  have hexp : w = ∑ a, ∑ b, M.coordEv t0 i0 a (M.coordEv t1 i0 b w) := by
    simp_rw [← map_sum, M.sum_coordEv]
  rw [hexp]
  refine Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => ?_
  apply Submodule.mem_iSup_of_mem (Function.update x i0 (b, a))
  rw [mem_Spt]
  refine ⟨mc a _ (mp b w hwS), fun k => ?_⟩
  by_cases hk : k = i0
  · subst hk
    simp only [Function.update_self]
    constructor
    · rw [M.coordEv_idem]
    · rw [← coord_comm h0 h1 hc hp hn3 k k a b _ (mp b w hwS), M.coordEv_idem]
  · simp only [Function.update_of_ne hk]
    constructor
    · have hcw : M.coordEv t0 k (x k).2 w = w := by
        refine M.det t0 h0 _ i0 x (fun x' hx' => ?_) w hw
        simp [hc, hx' k hk]
      rw [M.coordEv_comm, coord_comm h0 h1 hc hp hn3 k i0 _ b w hwS, hcw]
    · have hpw : M.coordEv t1 k (x k).1 w = w := by
        refine M.det t1 h1 _ i0 x (fun x' hx' => ?_) w hw
        simp [hp, hx' k hk]
      rw [← coord_comm h0 h1 hc hp hn3 i0 k a _ _ (mp b w hwS), M.coordEv_comm, hpw]

/-- The condition `ℓ_t = 0` in slice form: a slice value reachable from `x` within every
single-site fibre is the slice of `x`. -/
def EllTrivial (t : ℕ) : Prop :=
  ∀ (x : ι → A × A) (y : ι → A), (∀ i, ∃ x' ∈ fib i x, M.f t x' = y) → y = M.f t x

include h0 h1 hc hp in
/-- T3 (d): if `ℓ_t = 0` and DQ (i) holds at `t`, the readout at `t` acts on each joint
eigenspace `Spt x` as the indicator of `f t x`. -/
theorem P_on_Spt {t : ℕ} (ht : t ∈ M.T) (hℓ : M.EllTrivial t) (x : ι → A × A)
    (w : H) (hw : w ∈ M.Spt t0 t1 x) (y : ι → A) :
    (M.Q t).P y w = if y = M.f t x then w else 0 := by
  classical
  rw [mem_Spt] at hw
  obtain ⟨hwS, hwk⟩ := hw
  let a : ι → Finset (ι → A) := fun i => Finset.univ.filter fun y => ∃ x' ∈ fib i x, M.f t x' = y
  have hG : ∀ i, (M.Q t).ev (a i) w = w := by
    intro i
    let Bc : Finset (ι → A) := Finset.univ.filter fun z => ∀ k ∈ Finset.univ.erase i, z k = (x k).2
    let Bp : Finset (ι → A) := Finset.univ.filter fun z => ∀ k ∈ Finset.univ.erase i, z k = (x k).1
    have hCw : (M.Q t0).ev Bc w = w :=
      PVM.ev_forall_fixed _ (fun k => (x k).2) w _ fun k _ => (hwk k).1
    have hPw : (M.Q t1).ev Bp w = w :=
      PVM.ev_forall_fixed _ (fun k => (x k).1) w _ fun k _ => (hwk k).2
    have hBc : M.OffDep t0 i Bc := by
      intro z z' hz'
      simp only [Bc, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hc]
      exact forall_congr' fun k => by
        constructor
        · intro h hk; rw [← h hk, hz' k hk.1]
        · intro h hk; rw [← h hk, hz' k hk.1]
    have hBp : M.OffDep t1 i Bp := by
      intro z z' hz'
      simp only [Bp, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hp]
      exact forall_congr' fun k => by
        constructor
        · intro h hk; rw [← h hk, hz' k hk.1]
        · intro h hk; rw [← h hk, hz' k hk.1]
    have key : ∀ u ∈ M.S, (M.Q t).ev (a i) ((M.Q t0).ev Bc ((M.Q t1).ev Bp u)) =
        (M.Q t0).ev Bc ((M.Q t1).ev Bp u) := by
      rw [M.hm i]
      refine eq_on_iSup _ ((M.Q t).ev (a i) * (M.Q t0).ev Bc * (M.Q t1).ev Bp)
        ((M.Q t0).ev Bc * (M.Q t1).ev Bp) fun x'' u hu => ?_
      simp only [Module.End.mul_apply]
      by_cases hpx : M.f t1 x'' ∈ Bp
      · have hPu : (M.Q t1).ev Bp u = u :=
          M.det t1 h1 Bp i x'' (fun z hz => (hBp x'' z hz).2 hpx) u hu
        rw [hPu]
        by_cases hcx : M.f t0 x'' ∈ Bc
        · have hCu : (M.Q t0).ev Bc u = u :=
            M.det t0 h0 Bc i x'' (fun z hz => (hBc x'' z hz).2 hcx) u hu
          rw [hCu]
          have hx : x'' ∈ fib i x := by
            intro k hk
            simp only [Bc, Bp, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hc,
              hp] at hcx hpx
            exact Prod.ext (hpx k ⟨hk, trivial⟩) (hcx k ⟨hk, trivial⟩)
          refine M.det t ht (a i) i x'' (fun z hz => ?_) u hu
          simp only [a, Finset.mem_filter, Finset.mem_univ, true_and]
          exact ⟨z, fib_trans hx hz, rfl⟩
        · rw [M.det0 h0 (fun z hz h => hcx ((hBc x'' z hz).1 h)) u hu, map_zero]
      · rw [M.det0 h1 (fun z hz h => hpx ((hBp x'' z hz).1 h)) u hu, map_zero, map_zero]
    have := key w hwS
    rwa [hPw, hCw] at this
  have hz : ∀ y', y' ≠ M.f t x → (M.Q t).P y' w = 0 := by
    intro y' hy'
    by_cases hall : ∀ i, y' ∈ a i
    · exact absurd (hℓ x y' fun i => by simpa [a] using hall i) hy'
    · simp only [not_forall] at hall
      obtain ⟨i, hi⟩ := hall
      rw [← hG i, ← Module.End.mul_apply, PVM.P_mul_ev_of_not _ hi, LinearMap.zero_apply]
  split_ifs with hy
  · subst hy
    have := (M.Q t).sum_apply w
    rwa [Finset.sum_eq_single (M.f t x) (fun y' _ hy' => hz y' hy') (by simp)] at this
  · exact hz y hy

include h0 h1 hc hp in
/-- T3, kernel form. For `n ≥ 3`, under HM (weakest instance) and DQ (i) at the times in `T`
(which contain `t0`, where the `c` coordinates are read, and `t1`, where the `p` coordinates are
read), the readouts at any two times `s, t ∈ T` with `ℓ_s = ℓ_t = 0` commute on `S`. -/
theorem readouts_commute [Nonempty ι] (hn3 : ∀ k l : ι, ∃ i, i ≠ k ∧ i ≠ l) {s t : ℕ}
    (hs : s ∈ M.T) (ht : t ∈ M.T) (hℓs : M.EllTrivial s) (hℓt : M.EllTrivial t)
    (y y' : ι → A) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  intro w hw
  have hacts : ∀ {r} (hr : r ∈ M.T) (hℓ : M.EllTrivial r) (z : ι → A) x,
      Acts01 ((M.Q r).P z) (M.Spt t0 t1 x) := by
    intro r hr hℓ z x
    by_cases hz : z = M.f r x
    · exact Or.inl fun v hv => by rw [P_on_Spt h0 h1 hc hp hr hℓ x v hv, if_pos hz]
    · exact Or.inr fun v hv => by rw [P_on_Spt h0 h1 hc hp hr hℓ x v hv, if_neg hz]
  exact eq_on_iSup _ ((M.Q s).P y * (M.Q t).P y') ((M.Q t).P y' * (M.Q s).P y)
    (fun x => (hacts hs hℓs y x).comm (hacts ht hℓt y' x)) w
    (S_le_iSup_Spt h0 h1 hc hp hn3 hw)

end readable

end Model

/-! ### T3 (e): from `S` to the `U`-orbit of `S` -/

/-- Heisenberg-picture operator `U^{-t} X U^t`. -/
def heis (U : (Module.End R H)ˣ) (t : ℕ) (X : Module.End R H) : Module.End R H :=
  ((U⁻¹ ^ t : (Module.End R H)ˣ) : Module.End R H) * X * ((U ^ t : (Module.End R H)ˣ) : Module.End R H)

theorem heis_shift (U : (Module.End R H)ˣ) (r m : ℕ) (X : Module.End R H) :
    heis U r X * ((U ^ m : (Module.End R H)ˣ) : Module.End R H) =
      ((U ^ m : (Module.End R H)ˣ) : Module.End R H) * heis U (r + m) X := by
  have e1 : ((U ^ r : (Module.End R H)ˣ) : Module.End R H) * ↑(U ^ m) = ↑(U ^ (r + m)) := by
    rw [← Units.val_mul, ← pow_add]
  have e2 : ((U ^ m : (Module.End R H)ˣ) : Module.End R H) * ↑(U⁻¹ ^ (r + m)) = ↑(U⁻¹ ^ r) := by
    rw [← Units.val_mul, inv_pow, inv_pow, pow_add, mul_inv_rev, ← mul_assoc, mul_inv_cancel,
      one_mul]
  simp only [heis]
  rw [mul_assoc, e1, ← e2]; simp only [mul_assoc]

/-- T3 (e): if the readouts `U^{-t} P U^t` commute on `S` at all pairs of times, they commute on
`⨆ m, U^m S`. -/
theorem commute_on_orbit {Y : Type*} (P : Y → Module.End R H) (U : (Module.End R H)ˣ)
    (S : Submodule R H)
    (hS : ∀ (s t : ℕ) (y y' : Y), ∀ w ∈ S,
      heis U s (P y) (heis U t (P y') w) = heis U t (P y') (heis U s (P y) w))
    (s t : ℕ) (y y' : Y) :
    ∀ w ∈ ⨆ m : ℕ, S.map ((U ^ m : (Module.End R H)ˣ) : Module.End R H),
      heis U s (P y) (heis U t (P y') w) = heis U t (P y') (heis U s (P y) w) := by
  refine eq_on_iSup _ (heis U s (P y) * heis U t (P y')) (heis U t (P y') * heis U s (P y))
    fun m w hw => ?_
  obtain ⟨v, hv, rfl⟩ := Submodule.mem_map.1 hw
  have := hS (s + m) (t + m) y y' v hv
  have l1 : (heis U s (P y) * heis U t (P y')) (((U ^ m : (Module.End R H)ˣ) : Module.End R H) v)
      = ((U ^ m : (Module.End R H)ˣ) : Module.End R H)
          (heis U (s + m) (P y) (heis U (t + m) (P y') v)) := by
    rw [← Module.End.mul_apply, mul_assoc, heis_shift, ← mul_assoc, heis_shift]
    simp only [Module.End.mul_apply]
  have l2 : (heis U t (P y') * heis U s (P y)) (((U ^ m : (Module.End R H)ˣ) : Module.End R H) v)
      = ((U ^ m : (Module.End R H)ˣ) : Module.End R H)
          (heis U (t + m) (P y') (heis U (s + m) (P y) v)) := by
    rw [← Module.End.mul_apply, mul_assoc, heis_shift, ← mul_assoc, heis_shift]
    simp only [Module.End.mul_apply]
  rw [l1, l2, this]

end BornParity.T3

/-! ## The ring as an instance of T3, and T4 confinement -/

namespace BornParity

variable {R : Type*} [CommRing R] {L : ℕ}

theorem stepR_add (x z : ZMod L → R × R) : stepR (x + z) = stepR x + stepR z := by
  funext j; simp only [stepR, Pi.add_apply, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk]
  congr 1; ring

theorem iterate_add (t : ℕ) (x z : ZMod L → R × R) :
    stepR^[t] (x + z) = stepR^[t] x + stepR^[t] z := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      Function.iterate_succ_apply', ih, stepR_add]

/-- The slice map of the ring at time `t`. -/
def slice (t : ℕ) (x : ZMod L → R × R) : ZMod L → R := fun j => ((stepR^[t] x) j).2

theorem sub_eq_single (i : ZMod L) (x x' : ZMod L → R × R) (h : ∀ k, k ≠ i → x' k = x k) :
    x' - x = single i ((x' i).1 - (x i).1) ((x' i).2 - (x i).2) := by
  funext k
  by_cases hk : k = i
  · subst hk; ext <;> simp [single, δ]
  · ext <;> simp [single, δ, hk, h k hk]

theorem slice_fib (t : ℕ) (i : ZMod L) (x x' : ZMod L → R × R) (h : ∀ k, k ≠ i → x' k = x k) :
    slice t x' - slice t x ∈ Img i t := by
  refine ⟨(x' i).1 - (x i).1, (x' i).2 - (x i).2, ?_⟩
  rw [← sub_eq_single i x x' h]
  funext j
  have := congrFun (iterate_add (R := R) t x (x' - x)) j
  rw [add_sub_cancel] at this
  simp only [slice, Pi.sub_apply, this, Pi.add_apply, Prod.snd_add]
  ring

/-- For even `L`, the ring's slice maps satisfy the hypothesis `ℓ_t = 0` of T3 at every `t`. -/
theorem ring_ellTrivial (h2 : 2 ∣ L) (hL : (2 : ZMod L) ≠ 0) (t : ℕ) (x : ZMod L → R × R)
    (y : ZMod L → R) (hy : ∀ i, ∃ x', (∀ k, k ≠ i → x' k = x k) ∧ slice t x' = y) :
    y = slice t x := by
  have h0 := common_image_trivial_of_even h2 hL t (y - slice t x) fun i => by
    obtain ⟨x', hx', rfl⟩ := hy i
    exact slice_fib t i x x' hx'
  exact sub_eq_zero.1 h0

/-- The inverse update `(p, c) ↦ (A p - c, p)`. -/
def stepInv (x : ZMod L → R × R) : ZMod L → R × R :=
  fun j => ((x (j - 1)).1 + (x (j + 1)).1 - (x j).2, (x j).1)

/-- The update as a permutation of the configuration space. -/
def stepPerm : Equiv.Perm (ZMod L → R × R) where
  toFun := stepR
  invFun := stepInv
  left_inv x := by funext j; simp only [stepR, stepInv]; ext <;> simp
  right_inv x := by funext j; simp only [stepR, stepInv]; ext <;> simp

/-- Over a finite coefficient ring the update is periodic, and the `p` coordinates are read on
the slice at time `P - 1`. -/
theorem exists_period [Fintype R] [DecidableEq R] [NeZero L] :
    ∃ P, 0 < P ∧ ∀ x : ZMod L → R × R, slice (P - 1) x = fun k => (x k).1 := by
  refine ⟨orderOf (stepPerm (R := R) (L := L)), orderOf_pos _, fun x => ?_⟩
  have hP := pow_orderOf_eq_one (stepPerm (R := R) (L := L))
  have hx : stepR^[orderOf (stepPerm (R := R) (L := L))] x = x := by
    have h1 : (⇑(stepPerm (R := R) (L := L) ^ orderOf (stepPerm (R := R) (L := L)))) x = x := by
      rw [hP]; rfl
    rw [Equiv.Perm.coe_pow] at h1
    exact h1
  obtain ⟨m, hm⟩ : ∃ m, orderOf (stepPerm (R := R) (L := L)) = m + 1 :=
    Nat.exists_eq_succ_of_ne_zero (orderOf_pos _).ne'
  rw [hm] at hx ⊢
  funext k
  conv_rhs => rw [← hx]
  rw [Function.iterate_succ_apply']
  rfl

theorem three_sites (hL3 : 3 ≤ L) [NeZero L] (k l : ZMod L) : ∃ i, i ≠ k ∧ i ≠ l := by
  by_contra H
  simp only [not_exists, not_and_or, not_not] at H
  have hsub : (Finset.univ : Finset (ZMod L)) ⊆ {k, l} := fun i _ => by
    rcases H i with h | h <;> simp [h]
  have := Finset.card_le_card hsub
  rw [Finset.card_univ, ZMod.card] at this
  have := this.trans (Finset.card_insert_le _ _)
  simp at this
  omega

theorem two_ne_zero_of_three_le (hL3 : 3 ≤ L) : (2 : ZMod L) ≠ 0 := by
  intro h0
  have : ((2 : ℕ) : ZMod L) = 0 := by exact_mod_cast h0
  rw [ZMod.natCast_eq_zero_iff] at this
  have := Nat.le_of_dvd (by norm_num) this
  omega

/-- T3 instantiated on the ring. For even `L ≥ 4`, a finite commutative coefficient ring, HM
(weakest instance) and DQ (i) at every time, the readouts at any two times commute on the
support `S` of the fully free preparation, for a module `H` over any commutative ring `𝕜`. -/
theorem ring_readouts_commute [Fintype R] [DecidableEq R] [NeZero L] {𝕜 H : Type*} [CommRing 𝕜]
    [AddCommGroup H] [Module 𝕜 H] (he : Even L) (hL3 : 3 ≤ L) (M : T3.Model 𝕜 H (ZMod L) R)
    (hf : M.f = slice) (hT : ∀ t, t ∈ M.T) (s t : ℕ) (y y' : ZMod L → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  have h2 : 2 ∣ L := even_iff_two_dvd.1 he
  have hL := two_ne_zero_of_three_le hL3
  obtain ⟨P, -, hP⟩ := exists_period (R := R) (L := L)
  have hc : ∀ x, M.f 0 x = fun k => (x k).2 := fun x => by rw [hf]; rfl
  have hp : ∀ x, M.f (P - 1) x = fun k => (x k).1 := fun x => by rw [hf]; exact hP x
  have hℓ : ∀ r, M.EllTrivial r := fun r x y hy => by
    rw [hf] at hy ⊢
    exact ring_ellTrivial h2 hL r x y fun i => by
      obtain ⟨x', hx', e⟩ := hy i
      exact ⟨x', hx', e⟩
  exact T3.Model.readouts_commute (hT 0) (hT (P - 1)) hc hp (three_sites hL3) (hT s) (hT t)
    (hℓ s) (hℓ t) y y'

/-- The same on `K = ⨆ m, U^m S`, for readouts of the form `U^{-t} P_y U^t`. -/
theorem ring_readouts_commute_K [Fintype R] [DecidableEq R] [NeZero L] {𝕜 H : Type*} [CommRing 𝕜]
    [AddCommGroup H] [Module 𝕜 H] (he : Even L) (hL3 : 3 ≤ L) (M : T3.Model 𝕜 H (ZMod L) R)
    (hf : M.f = slice) (hT : ∀ t, t ∈ M.T) (P : (ZMod L → R) → Module.End 𝕜 H)
    (U : (Module.End 𝕜 H)ˣ) (hQ : ∀ t y, (M.Q t).P y = T3.heis U t (P y))
    (s t : ℕ) (y y' : ZMod L → R) :
    ∀ w ∈ ⨆ m : ℕ, M.S.map ((U ^ m : (Module.End 𝕜 H)ˣ) : Module.End 𝕜 H),
      (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  simp only [hQ]
  refine T3.commute_on_orbit P U M.S (fun s t y y' w hw => ?_) s t y y'
  have := ring_readouts_commute he hL3 M hf hT s t y y' w hw
  simpa only [hQ] using this

/-- T4 confinement: for a translation `d` in the image of the site-`i` directions at time `t`,
the counting law at `t` of each single-site preparation free at `i` is invariant under `+ d`. -/
theorem law_invariant [Fintype R] [DecidableEq R] [NeZero L] (t : ℕ) (i : ZMod L)
    (d : ZMod L → R) (hd : d ∈ Img i t) (x : ZMod L → R × R) (y : ZMod L → R) :
    (Finset.univ.filter fun x' : ZMod L → R × R =>
        (∀ k, k ≠ i → x' k = x k) ∧ slice t x' = y).card =
      (Finset.univ.filter fun x' : ZMod L → R × R =>
        (∀ k, k ≠ i → x' k = x k) ∧ slice t x' = y + d).card := by
  obtain ⟨a, b, rfl⟩ := hd
  have hs : ∀ x', slice t (x' + single i a b) =
      slice t x' + fun j => ((stepR^[t] (single i a b)) j).2 := by
    intro x'; funext j; simp only [slice, iterate_add, Pi.add_apply, Prod.snd_add]
  have hsi : ∀ k, k ≠ i → single i a b k = (0 : R × R) := by
    intro k hk; simp [single, δ, hk]
  refine Finset.card_nbij' (fun x' => x' + single i a b) (fun x' => x' - single i a b)
    ?_ ?_ (fun x' _ => by simp) (fun x' _ => by simp)
  · intro x' hx'
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hx' ⊢
    refine ⟨fun k hk => by simp [hsi k hk, hx'.1 k hk], by rw [hs, hx'.2]⟩
  · intro x' hx'
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hx' ⊢
    refine ⟨fun k hk => by simp [hsi k hk, hx'.1 k hk], ?_⟩
    have := hs (x' - single i a b)
    rw [sub_add_cancel, hx'.2] at this
    exact (add_right_cancel this).symm

/-- T4 for the common image: a translation in `ℓ_t` (the image of every site) leaves the counting
law at `t` of every single-site preparation unchanged. -/
theorem law_invariant_ell [Fintype R] [DecidableEq R] [NeZero L] (t : ℕ) (d : ZMod L → R)
    (hd : ∀ i, d ∈ Img i t) (i : ZMod L) (x : ZMod L → R × R) (y : ZMod L → R) :
    (Finset.univ.filter fun x' : ZMod L → R × R =>
        (∀ k, k ≠ i → x' k = x k) ∧ slice t x' = y).card =
      (Finset.univ.filter fun x' : ZMod L → R × R =>
        (∀ k, k ≠ i → x' k = x k) ∧ slice t x' = y + d).card :=
  law_invariant t i d (hd i) x y

end BornParity

#print axioms BornParity.common_image_trivial_of_even
#print axioms BornParity.adjacent_images_trivial
#print axioms BornParity.ones_mem_Img_of_odd
#print axioms BornParity.common_image_trivial_iff_even
#print axioms BornParity.T3.support_fixed
#print axioms BornParity.T3.support_fixed_range
#print axioms BornParity.T3.Model.S_le_iSup_Spt
#print axioms BornParity.T3.Model.P_on_Spt
#print axioms BornParity.T3.Model.readouts_commute
#print axioms BornParity.T3.commute_on_orbit
#print axioms BornParity.ring_readouts_commute
#print axioms BornParity.ring_readouts_commute_K
#print axioms BornParity.law_invariant
#print axioms BornParity.law_invariant_ell
