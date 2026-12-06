import Mathlib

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

#print axioms BornParity.adjacent_images_trivial
#print axioms BornParity.common_image_trivial_of_even
#print axioms BornParity.ones_mem_Img_of_odd
#print axioms BornParity.common_image_trivial_iff_even
