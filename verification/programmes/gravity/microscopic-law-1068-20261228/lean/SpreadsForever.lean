import BasicRuleForgets

/-!
# Every finite pattern spreads for ever (basic rule, `d ≥ 2`)

`spreads` : a non-zero solution of `v (t+1) = S v(t) - v (t-1)` on `ℤ^d`, `d ≥ 2`, with finite support and
values in any abelian group of finite exponent (e.g. `ZMod q`, `q ≥ 1`), has more than `K` cells in the
support of the pair `v t`, `v (t-1)` for all but finitely many ticks `t`, for every `K`. So the number of
cells tends to infinity along *all* times, forwards and backwards.

The proof is elementary. Modulo a prime `p` the restriction of a solution to the ticks `p t + r` and the
cells `p n + s` is again a solution (`child`). The fronts give an integer `k` with bounded size for each
solution (`fronts_exist`), and if few cells are occupied at tick `T`, then `2 T ≡ k` modulo a high power
of `p` (`key`). This can't hold for `T` and `T - 1`.

What is NOT stated: no rate; nothing for `d = 1`, where it is false; nothing for one slice alone, where it
is false as well (for `ZMod p` the solution that starts with `2`, `S` has `2 d` cells at the ticks `p^m`).
-/

open Finset

namespace SpreadsForever
open BasicRuleForgets

/-! ### Modulo a prime: the rule at distance `p` -/

section frob
variable {p : ℕ} [Fact p.Prime] {W R ι : Type*} [AddCommGroup W] [AddCommGroup R]
  [Module (ZMod p) R] [Fintype ι]

/-- Shifts as linear maps. -/
def sh : Multiplicative W →* Module.End (ZMod p) (W → R) where
  toFun u :=
    { toFun := fun g x => g (x + u.toAdd)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  map_one' := LinearMap.ext fun g => funext fun x => by
    show g (x + 0) = g x
    rw [add_zero]
  map_mul' u u' := LinearMap.ext fun g => funext fun x => by
    show g (x + (u.toAdd + u'.toAdd)) = g (x + u.toAdd + u'.toAdd)
    rw [add_assoc]

/-- A linear equation with coefficients `±1` between shifted copies holds also for `p`-fold shifts. -/
lemma frob (a b : W) (st : ι → W) (g : W → R)
    (h : ∀ x, g (x + a) + g (x + b) - ∑ l, g (x + st l) = 0) (x : W) :
    g (x + p • a) + g (x + p • b) - ∑ l, g (x + p • st l) = 0 := by
  let Φ : AddMonoidAlgebra (ZMod p) W →ₐ[ZMod p] Module.End (ZMod p) (W → R) :=
    AddMonoidAlgebra.lift _ _ _ sh
  have act : ∀ (u : W) (g : W → R) (x : W),
      Φ (AddMonoidAlgebra.single u 1) g x = g (x + u) := fun u g x => by
    have : Φ (AddMonoidAlgebra.single u 1) = (1 : ZMod p) • sh (Multiplicative.ofAdd u) :=
      AddMonoidAlgebra.lift_single _ _ _
    rw [this, one_smul]; rfl
  have acts : ∀ (a b : W) (st : ι → W) (x : W),
      Φ (AddMonoidAlgebra.single a 1 + AddMonoidAlgebra.single b 1 -
        ∑ l, AddMonoidAlgebra.single (st l) 1) g x =
        g (x + a) + g (x + b) - ∑ l, g (x + st l) := fun a b st x => by
    rw [map_sub, map_add, map_sum, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.sum_apply,
      Pi.sub_apply, Pi.add_apply, Finset.sum_apply, act, act]
    simp only [act]
  have hch : CharP (AddMonoidAlgebra (ZMod p) W) p :=
    charP_of_injective_algebraMap (algebraMap (ZMod p) (AddMonoidAlgebra (ZMod p) W)).injective p
  have h2 : (AddMonoidAlgebra.single a (1 : ZMod p) + AddMonoidAlgebra.single b 1 -
      ∑ l, AddMonoidAlgebra.single (st l) 1) ^ p =
      AddMonoidAlgebra.single (p • a) 1 + AddMonoidAlgebra.single (p • b) 1 -
        ∑ l, AddMonoidAlgebra.single (p • st l) 1 := by
    rw [sub_pow_char, add_pow_char, sum_pow_char]
    simp only [AddMonoidAlgebra.single_pow, one_pow]
  have h1 : Φ (AddMonoidAlgebra.single a 1 + AddMonoidAlgebra.single b 1 -
      ∑ l, AddMonoidAlgebra.single (st l) 1) g = 0 := funext fun x => (acts a b st x).trans (h x)
  rw [← acts, ← h2]
  have h3 : ∀ e : AddMonoidAlgebra (ZMod p) W, Φ e g = 0 → Φ (e ^ p) g = 0 := fun e he => by
    have h4 : e ^ p = e ^ (p - 1) * e := by
      rw [← pow_succ, Nat.sub_add_cancel (Fact.out : p.Prime).one_le]
    rw [h4, map_mul, Module.End.mul_apply, he, map_zero]
  rw [h3 _ h1]; rfl

/-- The ticks `p t + r` and the cells `p n + s` of a solution form a solution. -/
lemma child {st : ι → W} {v : ℤ → W → R} (hv : Run st v) (r : ℤ) (s : W) :
    Run st fun t n => v (p * t + r) (p • n + s) := fun t n => by
  have h := frob (p := p) (W := ℤ × W) (1, 0) (-1, 0) (fun l => (0, st l)) (fun y => v y.1 y.2)
    (fun x => by
      have h := hv x.1 x.2
      simp only [Prod.fst_add, Prod.snd_add, add_zero]
      rw [h, ← sub_eq_add_neg]; abel) (p * t + r, p • n + s)
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_zero, add_zero,
    nsmul_eq_mul, mul_one, mul_neg] at h
  show v (p * (t + 1) + r) (p • n + s) =
    ∑ l, v (p * t + r) (p • (n + st l) + s) - v (p * (t - 1) + r) (p • n + s)
  rw [show (p : ℤ) * (t + 1) + r = p * t + r + p by ring,
    show (p : ℤ) * (t - 1) + r = p * t + r + -p by ring]
  have e : ∀ l, p • (n + st l) + s = p • n + s + p • st l := fun l => by rw [nsmul_add]; abel
  simp only [e]
  rw [eq_sub_iff_add_eq]
  exact sub_eq_zero.1 h

end frob

/-! ### Fronts -/

section fr
variable {d : ℕ} {R : Type*} [AddCommGroup R] {a b : Fin d} {C : ℕ} {v : ℤ → (Fin d → ℤ) → R}

/-- Non-zero solutions whose start lies in the box of radius `C` along the axes `a` and `b`. -/
structure Cl (a b : Fin d) (C : ℕ) (v : ℤ → (Fin d → ℤ) → R) : Prop where
  run : Run hop v
  fin : ∀ t, {x | v t x ≠ 0}.Finite
  box : ∀ x, (v 0 x ≠ 0 ∨ v (-1) x ≠ 0) → |x a| ≤ C ∧ |x b| ≤ C
  ne : ∃ x, v 0 x ≠ 0 ∨ v (-1) x ≠ 0

lemma ne_at (hv : Run hop v) (t : ℤ) {t' : ℤ} {x' : Fin d → ℤ} (h : v t' x' ≠ 0) :
    ∃ x, v t x ≠ 0 ∨ v (t - 1) x ≠ 0 := by
  by_contra hne
  push Not at hne
  exact h (zero_all hv (fun x => (hne x).1) (fun x => (hne x).2) t' x')

lemma Cl.ne' (h : Cl a b C v) (t : ℤ) : ∃ x, v t x ≠ 0 ∨ v (t - 1) x ≠ 0 := by
  obtain ⟨x, hx | hx⟩ := h.ne
  · exact ne_at h.run t hx
  · exact ne_at h.run t hx

lemma Cl.rev (h : Cl a b C v) : Cl a b C fun s => v (0 - 1 - s) where
  run := h.run.rev 0
  fin t := h.fin _
  box x hx := h.box x (by
    rw [show (0 : ℤ) - 1 - 0 = -1 by norm_num, show (0 : ℤ) - 1 - -1 = 0 by norm_num] at hx
    exact hx.symm)
  ne := by
    obtain ⟨x, hx⟩ := h.ne
    exact ⟨x, by
      rw [show (0 : ℤ) - 1 - 0 = -1 by norm_num, show (0 : ℤ) - 1 - -1 = 0 by norm_num]
      exact hx.symm⟩

/-- Influence travels one cell per tick, in both directions of time. -/
lemma bd (hv : Run hop v) (f : (Fin d → ℤ) →+ ℤ) (hf : ∀ l, -1 ≤ f (hop l)) {M : ℤ}
    (h : ∀ x, (v 0 x ≠ 0 ∨ v (-1) x ≠ 0) → f x ≤ M) (t : ℤ) (x : Fin d → ℤ) (hx : v t x ≠ 0) :
    f x ≤ M + |t| := by
  rcases le_total 0 t with ht | ht
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le ht
    have := (speed hv f hf (t := 0) (a := M) (fun x hx => h x (Or.inl hx))
      (fun x hx => h x (Or.inr (by simpa using hx))) n).1 x (by rwa [zero_add])
    rwa [abs_of_nonneg ht]
  · rcases eq_or_lt_of_le ht with rfl | ht'
    · have := h x (Or.inl hx); simpa using this
    · obtain ⟨n, hn⟩ : ∃ n : ℕ, t = -1 - n := ⟨(-1 - t).toNat, by omega⟩
      have := (speed (hv.rev 0) f hf (t := 0) (a := M)
        (fun x hx => h x (Or.inr (by simpa using hx)))
        (fun x hx => h x (Or.inl (by simpa using hx))) n).1 x (by
          rwa [show (0 : ℤ) - 1 - (0 + n) = t by omega])
      rw [abs_of_nonpos ht]; omega

lemma Cl.wide (h : Cl a b C v) (t : ℤ) (x : Fin d → ℤ) (hx : v t x ≠ 0) :
    |x a| ≤ C + |t| ∧ |x b| ≤ C + |t| := by
  have key : ∀ j : Fin d, (∀ x, (v 0 x ≠ 0 ∨ v (-1) x ≠ 0) → |x j| ≤ C) → |x j| ≤ C + |t| :=
    fun j hj => by
      have h1 := bd h.run (co j) (ax_co j).ge (M := C) (fun x hx => (abs_le.1 (hj x hx)).2) t x hx
      have h2 := bd h.run (-co j) (ax_neg j).ge (M := C) (fun x hx => by
        have := (abs_le.1 (hj x hx)).1
        rw [AddMonoidHom.neg_apply]; show -(x j) ≤ _; omega) t x hx
      rw [AddMonoidHom.neg_apply] at h2
      change x j ≤ _ at h1
      change -(x j) ≤ _ at h2
      exact abs_le.2 ⟨by omega, h1⟩
  exact ⟨key a fun x hx => (h.box x hx).1, key b fun x hx => (h.box x hx).2⟩

/-- `m` is the largest coordinate along `a` in the support of `u`. -/
def Top (a : Fin d) (u : (Fin d → ℤ) → R) (m : ℤ) : Prop :=
  (∃ x, u x ≠ 0 ∧ x a = m) ∧ ∀ x, u x ≠ 0 → x a ≤ m

/-- From tick `6 C + 6` on, the front along `a` moves out by one cell per tick. Needs a second axis. -/
lemma front_fwd (hab : a ≠ b) (h : Cl a b C v) :
    ∃ A : ℤ, |A| ≤ 13 * C + 12 ∧ ∀ t : ℕ, 6 * C + 6 ≤ t → Top a (v t) (t + A) := by
  have hv := h.run
  have hpair : ∀ t : ℤ, 1 ≤ t → ∀ x, (v t x ≠ 0 ∨ v (t - 1) x ≠ 0) →
      |x a| ≤ C + t ∧ |x b| ≤ C + t := fun t ht x hx => by
    rcases hx with hx | hx
    · have := h.wide t x hx; rwa [abs_of_nonneg (by omega : 0 ≤ t)] at this
    · have := h.wide (t - 1) x hx
      rw [abs_of_nonneg (by omega : 0 ≤ t - 1)] at this
      exact ⟨by omega, by omega⟩
  have hfin : ∀ t : ℤ, {x | v t x ≠ 0 ∨ v (t - 1) x ≠ 0}.Finite := fun t => (h.fin t).union (h.fin _)
  obtain ⟨t₁, ht₁⟩ : ∃ t₁ : ℤ, t₁ = 6 * C + 6 := ⟨_, rfl⟩
  obtain ⟨N, hN, hN'⟩ := turn hv (co a) (ax_co a) t₁ (hfin _) (h.ne' _)
  rcases hN' with hf | hb
  · refine ⟨N - t₁, ?_, fun t ht => ?_⟩
    · obtain ⟨x, hx⟩ := h.ne' t₁
      have e1 := hN x hx
      have e2 := abs_le.1 (hpair t₁ (by omega) x hx).1
      obtain ⟨y, hy, hy'⟩ := hf 0
      have e3 := abs_le.1 (hpair t₁ (by omega) y (Or.inl (by simpa using hy))).1
      change x a ≤ N at e1
      change y a = _ at hy'
      push_cast at hy'
      exact abs_le.2 ⟨by omega, by omega⟩
    · obtain ⟨s, hs⟩ : ∃ s : ℕ, (t : ℤ) = t₁ + s := ⟨t - (6 * C + 6), by omega⟩
      rw [hs]
      constructor
      · obtain ⟨y, hy, hy'⟩ := hf s
        exact ⟨y, hy, by change y a = _ at hy'; omega⟩
      · intro x hx
        have := (speed hv (co a) (ax_co a).ge (fun x hx => hN x (Or.inl hx))
          (fun x hx => hN x (Or.inr hx)) s).1 x hx
        change x a ≤ _ at this; omega
  · exfalso
    have hNs : N ≤ -5 * C - 5 := by
      obtain ⟨y, hy, hy'⟩ := hb (6 * C + 5)
      rw [show t₁ - 1 - ((6 * C + 5 : ℕ) : ℤ) = 0 by push_cast; omega] at hy
      have := abs_le.1 (h.box y (Or.inl hy)).1
      change y a = _ at hy'
      push_cast at hy'; omega
    obtain ⟨g, hg, N₀, hN₀, hgo⟩ : ∃ g : (Fin d → ℤ) →+ ℤ, (g = co b ∨ g = -co b) ∧ ∃ N₀ : ℤ,
        -(2 * C + 2) ≤ N₀ ∧ ∀ s : ℕ, ∃ y, v ((C + 2 : ℤ) + s) y ≠ 0 ∧ g y = N₀ + s := by
      obtain ⟨N1, b1, c1⟩ := turn hv (co b) (ax_co b) (C + 2) (hfin _) (h.ne' _)
      obtain ⟨N2, b2, c2⟩ := turn hv (-co b) (ax_neg b) (C + 2) (hfin _) (h.ne' _)
      obtain ⟨x, hx⟩ := h.ne' (C + 2)
      have e0 := abs_le.1 (hpair (C + 2) (by omega) x hx).2
      have e1 := b1 x hx
      have e2 := b2 x hx
      rw [AddMonoidHom.neg_apply] at e2
      change x b ≤ _ at e1
      change -(x b) ≤ _ at e2
      rcases c1 with c1 | c1
      · exact ⟨_, Or.inl rfl, N1, by omega, c1⟩
      rcases c2 with c2 | c2
      · exact ⟨_, Or.inr rfl, N2, by omega, c2⟩
      exfalso
      obtain ⟨y1, h1, h1'⟩ := c1 (C + 1)
      obtain ⟨y2, h2, h2'⟩ := c2 (C + 1)
      rw [show (C + 2 : ℤ) - 1 - ((C + 1 : ℕ) : ℤ) = 0 by push_cast; ring] at h1 h2
      have e3 := abs_le.1 (h.box y1 (Or.inl h1)).2
      have e4 := abs_le.1 (h.box y2 (Or.inl h2)).2
      rw [AddMonoidHom.neg_apply] at h2'
      change y1 b = _ at h1'
      change -(y2 b) = _ at h2'
      push_cast at h1' h2'
      omega
    obtain ⟨y, hy, hy'⟩ := hgo (5 * C + 4)
    rw [show (C + 2 : ℤ) + ((5 * C + 4 : ℕ) : ℤ) = t₁ by push_cast; omega] at hy
    have e1 := hN y (Or.inl hy)
    have e2 := bd hv (-co a + g) (cross hab (-co a) g (Or.inr rfl) hg) (M := 2 * C) (fun x hx => by
      have e3 := abs_le.1 (h.box x hx).1
      have e4 := abs_le.1 (h.box x hx).2
      rcases hg with rfl | rfl
      · show -(x a) + x b ≤ _; omega
      · show -(x a) + -(x b) ≤ _; omega) t₁ y hy
    rw [AddMonoidHom.add_apply, AddMonoidHom.neg_apply, hy', abs_of_nonneg (by omega)] at e2
    push_cast at e2
    omega

/-- The two fronts along `a`: `t + A` for late ticks `t`, `t + B` for early ticks `-t`. -/
def Fr (a : Fin d) (C : ℕ) (v : ℤ → (Fin d → ℤ) → R) (A B : ℤ) : Prop :=
  ∀ t : ℕ, 6 * C + 7 ≤ t → Top a (v t) (t + A) ∧ Top a (v (-t)) (t + B)

lemma fronts_exist (hab : a ≠ b) (h : Cl a b C v) :
    ∃ A B : ℤ, |B - A| ≤ 26 * C + 25 ∧ Fr a C v A B := by
  obtain ⟨A, hA, hA'⟩ := front_fwd hab h
  obtain ⟨B, hB, hB'⟩ := front_fwd hab h.rev
  refine ⟨A, B - 1, ?_, fun t ht => ⟨hA' t (by omega), ?_⟩⟩
  · have := abs_le.1 hA; have := abs_le.1 hB
    exact abs_le.2 ⟨by omega, by omega⟩
  · have := hB' (t - 1) (by omega)
    rw [show (0 : ℤ) - 1 - ((t - 1 : ℕ) : ℤ) = -t by omega,
      show ((t - 1 : ℕ) : ℤ) + B = t + (B - 1) by omega] at this
    exact this

/-! ### Passing to residue classes -/

/-- Residues modulo `p`. -/
def Rs (p : ℕ) (s : Fin d → ℤ) : Prop := ∀ i, 0 ≤ s i ∧ s i < p

/-- The part of `v` on the ticks `p t + r` and the cells `p n + s`. -/
def ch (p : ℕ) (v : ℤ → (Fin d → ℤ) → R) (r : ℕ) (s : Fin d → ℤ) : ℤ → (Fin d → ℤ) → R :=
  fun t n => v (p * t + r) (p • n + s)

variable {p : ℕ}

lemma split (hp : 0 < p) (x : Fin d → ℤ) : ∃ s n, Rs p s ∧ x = p • n + s := by
  have h : (p : ℤ) ≠ 0 := by omega
  refine ⟨fun i => x i % p, fun i => x i / p, fun i => ⟨Int.emod_nonneg _ h,
    Int.emod_lt_of_pos _ (by omega)⟩, ?_⟩
  funext i
  simp only [Pi.add_apply, Pi.smul_apply, nsmul_eq_mul]
  exact (Int.mul_ediv_add_emod _ _).symm

lemma inj (hp : 0 < p) (s : Fin d → ℤ) : Function.Injective fun n : Fin d → ℤ => p • n + s :=
  fun n n' h => by
    funext i
    have := congrFun h i
    simp only [Pi.add_apply, Pi.smul_apply, add_left_inj] at this
    rw [nsmul_eq_mul, nsmul_eq_mul] at this
    exact mul_left_cancel₀ (by exact_mod_cast hp.ne') this

lemma ch_Cl [hp : Fact p.Prime] [Module (ZMod p) R] (hC : 3 ≤ C) (h : Cl a b C v) {r : ℕ} (hr : r < p)
    {s : Fin d → ℤ} (hs : Rs p s) {t : ℤ} {n : Fin d → ℤ} (hne : ch p v r s t n ≠ 0) :
    Cl a b C (ch p v r s) where
  run := child h.run r s
  fin t := (h.fin (p * t + r)).preimage (inj hp.out.pos s).injOn
  box n hn := by
    have hp2 : (2 : ℤ) ≤ p := by exact_mod_cast hp.out.two_le
    have h1 : |(p • n + s) a| ≤ C + p ∧ |(p • n + s) b| ≤ C + p := by
      rcases hn with hn | hn
      · have := h.wide _ _ hn
        have e : |(p : ℤ) * 0 + r| ≤ p := abs_le.2 ⟨by omega, by omega⟩
        exact ⟨this.1.trans (by omega), this.2.trans (by omega)⟩
      · have := h.wide _ _ hn
        have e : |(p : ℤ) * (-1) + r| ≤ p := abs_le.2 ⟨by omega, by omega⟩
        exact ⟨this.1.trans (by omega), this.2.trans (by omega)⟩
    have key : ∀ j : Fin d, |(p • n + s) j| ≤ C + p → |n j| ≤ C := fun j hj => by
      have h2 : (p • n + s) j = p * n j + s j := by
        rw [Pi.add_apply, Pi.smul_apply, nsmul_eq_mul]
      rw [h2] at hj
      obtain ⟨h3, h4⟩ := abs_le.1 hj
      obtain ⟨h5, h6⟩ := hs j
      have hC' : (3 : ℤ) ≤ C := by exact_mod_cast hC
      refine abs_le.2 ⟨?_, ?_⟩
      · by_contra hlt
        nlinarith [mul_nonneg (show (0 : ℤ) ≤ p by omega) (show 0 ≤ -(C : ℤ) - 1 - n j by omega),
          mul_nonneg (show (0 : ℤ) ≤ p - 2 by omega) (show (0 : ℤ) ≤ C - 3 by omega)]
      · by_contra hlt
        nlinarith [mul_nonneg (show (0 : ℤ) ≤ p by omega) (show 0 ≤ n j - (C : ℤ) - 1 by omega),
          mul_nonneg (show (0 : ℤ) ≤ p - 2 by omega) (show (0 : ℤ) ≤ C - 3 by omega)]
    exact ⟨key a h1.1, key b h1.2⟩
  ne := by
    have h1 := ne_at (child h.run r s) 0 hne
    rw [zero_sub] at h1
    exact h1

/-- If all non-zero parts have the same difference `k` of fronts, `v` has `p k + 2 r`. -/
lemma fr_step (hp : 2 ≤ p) {r : ℕ} (hr : r < p) {A B k : ℤ} (hF : Fr a C v A B)
    (hk : ∀ s, Rs p s → (∃ t n, ch p v r s t n ≠ 0) → ∃ A', Fr a C (ch p v r s) A' (A' + k)) :
    B - A = p * k + 2 * r := by
  have hp0 : 0 < p := by omega
  obtain ⟨t, ht⟩ : ∃ t : ℕ, t = 6 * C + 8 := ⟨_, rfl⟩
  have big : t + r ≤ p * t := by nlinarith
  have big' : p * (t - 1) + p = p * t := by
    obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
    simp; ring
  have big2 : t - 1 ≤ p * (t - 1) := Nat.le_mul_of_pos_left _ hp0
  obtain ⟨⟨x1, x1n, x1a⟩, up1⟩ := (hF (p * t + r) (by omega)).1
  obtain ⟨⟨x2, x2n, x2a⟩, up2⟩ := (hF (p * t - r) (by omega)).2
  have c1 : ((p * t + r : ℕ) : ℤ) = p * (t : ℤ) + r := by push_cast; ring
  have c2 : -((p * t - r : ℕ) : ℤ) = p * (-(t : ℤ)) + r := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have c3 : ((p * t - r : ℕ) : ℤ) = p * (t : ℤ) - r := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [c1] at x1n x1a up1
  rw [c2] at x2n up2
  rw [c3] at x2a up2
  have co' : ∀ n s : Fin d → ℤ, (p • n + s) a = p * n a + s a := fun n s => by
    rw [Pi.add_apply, Pi.smul_apply, nsmul_eq_mul]
  have hpz : (0 : ℤ) ≤ p := by omega
  have main : ∀ x, (v (p * (t : ℤ) + r) x ≠ 0 ∨ v (p * (-(t : ℤ)) + r) x ≠ 0) → ∃ M : ℤ,
      M ≤ A + r ∧ M + p * k ≤ B - r ∧
      (v (p * (t : ℤ) + r) x ≠ 0 → x a ≤ p * t + M) ∧
      (v (p * (-(t : ℤ)) + r) x ≠ 0 → x a ≤ p * t + M + p * k) := fun x hx => by
    obtain ⟨s, n, hs, rfl⟩ := split hp0 x
    obtain ⟨A', hA'⟩ := hk s hs (hx.elim (fun h => ⟨t, n, h⟩) fun h => ⟨-t, n, h⟩)
    obtain ⟨⟨⟨n1, h1, h1'⟩, u1⟩, ⟨n2, h2, h2'⟩, u2⟩ := hA' t (by omega)
    have e1 := up1 _ h1
    have e2 := up2 _ h2
    rw [co', h1'] at e1
    rw [co', h2'] at e2
    refine ⟨p * A' + s a, by linarith, by linarith, fun h => ?_, fun h => ?_⟩
    · rw [co']
      have := mul_le_mul_of_nonneg_left (u1 n h) hpz
      linarith
    · rw [co']
      have := mul_le_mul_of_nonneg_left (u2 n h) hpz
      linarith
  obtain ⟨M, m1, m2, m3, -⟩ := main x1 (Or.inl x1n)
  obtain ⟨M', m1', m2', -, m3'⟩ := main x2 (Or.inr x2n)
  have := m3 x1n
  have := m3' x2n
  linarith

lemma count_one (hp : 0 < p) (hfin : ∀ t, {x | v t x ≠ 0}.Finite) (r : ℕ) (s : Fin d → ℤ) (t : ℤ) :
    {n | ch p v r s t n ≠ 0}.ncard ≤ {x | v (p * t + r) x ≠ 0}.ncard := by
  rw [← Set.ncard_image_of_injective _ (inj hp s)]
  exact Set.ncard_le_ncard (by rintro _ ⟨n, hn, rfl⟩; exact hn) (hfin _)

lemma count_two (hp : 0 < p) (hfin : ∀ t, {x | v t x ≠ 0}.Finite) (r : ℕ) {s s' : Fin d → ℤ}
    (hs : Rs p s) (hs' : Rs p s') (hss : s ≠ s') (t : ℤ) :
    {n | ch p v r s t n ≠ 0}.ncard + {n | ch p v r s' t n ≠ 0}.ncard ≤
      {x | v (p * t + r) x ≠ 0}.ncard := by
  have f1 : ∀ s, {n | ch p v r s t n ≠ 0}.Finite := fun s => (hfin _).preimage (inj hp s).injOn
  rw [← Set.ncard_image_of_injective {n | ch p v r s t n ≠ 0} (inj hp s),
    ← Set.ncard_image_of_injective {n | ch p v r s' t n ≠ 0} (inj hp s'),
    ← Set.ncard_union_eq ?_ ((f1 s).image _) ((f1 s').image _)]
  · refine Set.ncard_le_ncard ?_ (hfin _)
    rintro _ (⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩) <;> exact hn
  · rw [Set.disjoint_left]
    rintro _ ⟨n, -, rfl⟩ ⟨n', -, h⟩
    refine hss (funext fun i => ?_)
    have h1 := congrFun h i
    simp only [Pi.add_apply, Pi.smul_apply] at h1
    rw [nsmul_eq_mul, nsmul_eq_mul] at h1
    have h2 := congrArg (· % (p : ℤ)) h1
    simp only [Int.mul_add_emod_self_left] at h2
    rw [Int.emod_eq_of_lt (hs i).1 (hs i).2, Int.emod_eq_of_lt (hs' i).1 (hs' i).2] at h2
    exact h2.symm

/-- **Few cells at tick `T` force `2 T ≡ B - A` modulo a high power of `p`**, uniformly on the class. -/
theorem key [hp : Fact p.Prime] [Module (ZMod p) R] (hab : a ≠ b) (hC : 3 ≤ C) (K : ℕ) : ∀ L : ℕ,
    ∃ T₀ : ℕ, ∀ v : ℤ → (Fin d → ℤ) → R, Cl a b C v → ∀ T : ℕ, T₀ ≤ T →
      {x | v T x ≠ 0}.ncard ≤ K → ∀ A B, Fr a C v A B → (p : ℤ) ^ L ∣ 2 * T - (B - A) := by
  have hp2 := hp.out.two_le
  have pos : ∀ v : ℤ → (Fin d → ℤ) → R, Cl a b C v → ∀ t : ℕ, 6 * C + 7 ≤ t →
      1 ≤ {x | v t x ≠ 0}.ncard := fun v h t ht => by
    obtain ⟨A, B, -, hF⟩ := fronts_exist hab h
    obtain ⟨⟨x, hx, -⟩, -⟩ := (hF t ht).1
    exact (Set.ncard_pos (h.fin _)).2 ⟨x, hx⟩
  induction K with
  | zero =>
    intro L
    refine ⟨6 * C + 7, fun v h T hT hK => ?_⟩
    have := pos v h T hT; omega
  | succ K ihK =>
    intro L
    induction L with
    | zero => exact ⟨0, fun _ _ _ _ _ _ _ _ => by simp⟩
    | succ L ihL =>
      obtain ⟨T₂, h2⟩ := ihL
      obtain ⟨M, hM⟩ : ∃ M, M = L + (52 * C + 51) := ⟨_, rfl⟩
      obtain ⟨T₃, h3⟩ := ihK M
      refine ⟨p * (T₂ + T₃ + (6 * C + 7) + 1), fun v h T hT hK A B hF => ?_⟩
      obtain ⟨t, r, hr, hTt⟩ : ∃ t r, r < p ∧ T = p * t + r :=
        ⟨T / p, T % p, Nat.mod_lt _ (by omega), (Nat.div_add_mod _ _).symm⟩
      have ht : T₂ + T₃ + (6 * C + 7) ≤ t := by
        by_contra hlt
        have := Nat.mul_le_mul_left p (show t + 1 ≤ T₂ + T₃ + (6 * C + 7) + 1 by omega)
        have e : p * (t + 1) = p * t + p := by ring
        omega
      have hTz : (T : ℤ) = p * (t : ℤ) + r := by rw [hTt]; push_cast; ring
      rw [hTz] at hK
      have hcl : ∀ s, Rs p s → (∃ t n, ch p v r s t n ≠ 0) → Cl a b C (ch p v r s) :=
        fun s hs ⟨t, n, hn⟩ => ch_Cl hC h hr hs hn
      obtain ⟨k, hk, hdvd⟩ : ∃ k : ℤ, (∀ s, Rs p s → (∃ t n, ch p v r s t n ≠ 0) →
          ∃ A', Fr a C (ch p v r s) A' (A' + k)) ∧ (p : ℤ) ^ L ∣ 2 * t - k := by
        by_cases two : ∃ s1 s2, s1 ≠ s2 ∧ (Rs p s1 ∧ ∃ t n, ch p v r s1 t n ≠ 0) ∧
            (Rs p s2 ∧ ∃ t n, ch p v r s2 t n ≠ 0)
        · obtain ⟨s1, s2, h12, ⟨r1, n1⟩, r2, n2⟩ := two
          have each : ∀ s, Rs p s → (∃ t n, ch p v r s t n ≠ 0) → ∃ A' B' : ℤ, |B' - A'| ≤ 26 * (C : ℤ) + 25 ∧
              Fr a C (ch p v r s) A' B' ∧ (p : ℤ) ^ M ∣ 2 * t - (B' - A') := fun s hs hn => by
            obtain ⟨s', hs', hr', hn'⟩ : ∃ s', s ≠ s' ∧ Rs p s' ∧ ∃ t n, ch p v r s' t n ≠ 0 := by
              by_cases e : s = s1
              · exact ⟨s2, e ▸ h12, r2, n2⟩
              · exact ⟨s1, e, r1, n1⟩
            have c1 := count_two (by omega) h.fin r hs hr' hs' t
            have c2 := pos _ (hcl s' hr' hn') t (by omega)
            obtain ⟨A', B', b1, b2⟩ := fronts_exist hab (hcl s hs hn)
            exact ⟨A', B', b1, b2, h3 _ (hcl s hs hn) t (by omega) (by omega) A' B' b2⟩
          obtain ⟨A1, B1, a1, a2, a3⟩ := each s1 r1 n1
          refine ⟨B1 - A1, fun s hs hn => ?_, (pow_dvd_pow _ (by omega)).trans a3⟩
          obtain ⟨A', B', b1, b2, b3⟩ := each s hs hn
          have e1 : (B' - A') - (B1 - A1) = 0 := by
            refine Int.eq_zero_of_abs_lt_dvd (m := (p : ℤ) ^ M) ?_ ?_
            · have := dvd_sub a3 b3
              rwa [show 2 * (t : ℤ) - (B1 - A1) - (2 * t - (B' - A')) = B' - A' - (B1 - A1) by ring]
                at this
            · have e2 : M < p ^ M := Nat.lt_pow_self (by omega)
              have e3 : (M : ℤ) < (p : ℤ) ^ M := by exact_mod_cast e2
              have := abs_le.1 a1
              have := abs_le.1 b1
              refine lt_trans (abs_lt.2 ⟨?_, ?_⟩) e3 <;> · rw [hM]; push_cast; omega
          exact ⟨A', by rwa [show A' + (B1 - A1) = B' by omega]⟩
        · obtain ⟨⟨x, hx, -⟩, -⟩ := (hF T (by
            have := Nat.mul_le_mul hp2 ht; omega)).1
          rw [hTz] at hx
          obtain ⟨s0, n0, hs0, rfl⟩ := split (p := p) (by omega) x
          have hn0 : ∃ t n, ch p v r s0 t n ≠ 0 := ⟨t, n0, hx⟩
          obtain ⟨A0, B0, -, hF0⟩ := fronts_exist hab (hcl s0 hs0 hn0)
          refine ⟨B0 - A0, fun s hs hn => ?_, h2 _ (hcl s0 hs0 hn0) t (by omega)
            ((count_one (by omega) h.fin r s0 t).trans hK) A0 B0 hF0⟩
          have e : s = s0 := by
            by_contra hne; exact two ⟨s, s0, hne, ⟨hs, hn⟩, hs0, hn0⟩
          subst e
          exact ⟨A0, by rwa [show A0 + (B0 - A0) = B0 by ring]⟩
      rw [fr_step hp2 hr hF hk, hTz,
        show 2 * ((p : ℤ) * t + r) - (p * k + 2 * r) = p * (2 * t - k) by ring, pow_succ, mul_comm]
      exact mul_dvd_mul_left _ hdvd

/-! ### The theorem -/

/-- Late ticks, prime exponent. -/
lemma late [hp : Fact p.Prime] [Module (ZMod p) R] (hab : a ≠ b) (hC : 3 ≤ C) (h : Cl a b C v)
    (K : ℕ) : ∃ T₀ : ℕ, ∀ T : ℕ, T₀ ≤ T → K < {x | v T x ≠ 0 ∨ v (T - 1) x ≠ 0}.ncard := by
  obtain ⟨T₀, h0⟩ := key (R := R) (p := p) hab hC K 2
  obtain ⟨A, B, -, hF⟩ := fronts_exist hab h
  refine ⟨T₀ + 1, fun T hT => ?_⟩
  by_contra hlt
  have hfin : {x | v T x ≠ 0 ∨ v (T - 1) x ≠ 0}.Finite := (h.fin _).union (h.fin _)
  have h1 := h0 v h T (by omega)
    ((Set.ncard_le_ncard (fun x hx => Or.inl hx) hfin).trans (not_lt.1 hlt)) A B hF
  have h2 := h0 v h (T - 1) (by omega)
    ((Set.ncard_le_ncard (fun x hx => Or.inr (by
      rwa [Nat.cast_sub (by omega), Nat.cast_one] at hx)) hfin).trans (not_lt.1 hlt)) A B hF
  have h3 := dvd_sub h1 h2
  rw [Nat.cast_sub (by omega), Nat.cast_one,
    show 2 * (T : ℤ) - (B - A) - (2 * (T - 1) - (B - A)) = 2 by ring] at h3
  have h4 := Int.le_of_dvd (by norm_num) h3
  have h5 : (2 : ℤ) ≤ p := by exact_mod_cast hp.out.two_le
  nlinarith

/-- All ticks, prime exponent. -/
lemma all_prime [hp : Fact p.Prime] [Module (ZMod p) R] (hab : a ≠ b) (hv : Run hop v)
    (f0 : {x | v 0 x ≠ 0}.Finite) (f1 : {x | v (-1) x ≠ 0}.Finite) (hne : ∃ t x, v t x ≠ 0) (K : ℕ) :
    {t : ℤ | {x | v t x ≠ 0 ∨ v (t - 1) x ≠ 0}.ncard ≤ K}.Finite := by
  have fin : ∀ t, {x | v t x ≠ 0}.Finite := fun t => by
    rcases le_total 0 t with ht | ht
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le ht
      have := (fin_fwd hv (t := 0) f0 (by simpa using f1) n).1
      rwa [zero_add] at this
    · obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = -n := ⟨(-t).toNat, by omega⟩
      have := (fin_fwd (hv.rev 0) (t := 0) (by simpa using f1) (by simpa using f0) n).2
      rwa [show (0 : ℤ) - 1 - (0 + n - 1) = -n by ring] at this
  obtain ⟨C, hC, hbox⟩ : ∃ C : ℕ, 3 ≤ C ∧ ∀ x, (v 0 x ≠ 0 ∨ v (-1) x ≠ 0) → |x a| ≤ C ∧ |x b| ≤ C := by
    obtain ⟨M, hM⟩ := (((f0.union f1).image fun x => (x a).natAbs + (x b).natAbs)).bddAbove
    refine ⟨M + 3, by omega, fun x hx => ?_⟩
    have := hM ⟨x, hx, rfl⟩
    simp only at this
    constructor <;> · rw [Int.abs_eq_natAbs]; omega
  obtain ⟨t', x', hx'⟩ := hne
  have h : Cl a b C v := ⟨hv, fin, hbox, by simpa using ne_at hv 0 hx'⟩
  obtain ⟨T1, h1⟩ := late (p := p) hab hC h K
  obtain ⟨T2, h2⟩ := late (p := p) hab hC h.rev K
  refine (Set.finite_Icc (-(T2 : ℤ)) T1).subset fun t ht => ?_
  have ht' : {x | v t x ≠ 0 ∨ v (t - 1) x ≠ 0}.ncard ≤ K := ht
  constructor
  · by_contra hlt
    obtain ⟨n, hn⟩ : ∃ n : ℕ, t = -n := ⟨(-t).toNat, by omega⟩
    have h3 := h2 n (by omega)
    rw [show (0 : ℤ) - 1 - n = t - 1 by omega, show (0 : ℤ) - 1 - (n - 1) = t by omega] at h3
    simp only [or_comm] at h3 ht'
    omega
  · by_contra hlt
    obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = n := ⟨t.toNat, by omega⟩
    have h3 := h1 n (by omega)
    omega

/-- **Every finite pattern spreads for ever.**
Setting: `d ≥ 2`; `R` an abelian group with `q • x = 0` for all `x`, some `q ≥ 1` (e.g. `ZMod q`, or the
characters of the pairs of values); `v` solves
`v (t+1) x = ∑ᵢ (v t (x+eᵢ) + v t (x-eᵢ)) - v (t-1) x` for all ticks `t`, positive and negative, with finite
support at the ticks `0` and `-1`, and isn't identically zero.
Statement: for every `K`, the pair `v t`, `v (t-1)` has at most `K` cells in its support for only finitely
many `t`. So the number of cells tends to infinity along all times. -/
theorem spreads {d q : ℕ} (hd : 2 ≤ d) (hq : 1 ≤ q) {R : Type*} [AddCommGroup R]
    (hR : ∀ x : R, q • x = 0) (v : ℤ → (Fin d → ℤ) → R)
    (hv : ∀ t x, v (t + 1) x = ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x)
    (f0 : {x | v 0 x ≠ 0}.Finite) (f1 : {x | v (-1) x ≠ 0}.Finite) (hne : ∃ t x, v t x ≠ 0) (K : ℕ) :
    {t : ℤ | {x | v t x ≠ 0 ∨ v (t - 1) x ≠ 0}.ncard ≤ K}.Finite := by
  have hr : Run hop v := fun t x => by
    rw [hv, Fintype.sum_prod_type]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]
  have fin : ∀ t, {x | v t x ≠ 0}.Finite := fun t => by
    rcases le_total 0 t with ht | ht
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le ht
      have := (fin_fwd hr (t := 0) f0 (by simpa using f1) n).1
      rwa [zero_add] at this
    · obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = -n := ⟨(-t).toNat, by omega⟩
      have := (fin_fwd (hr.rev 0) (t := 0) (by simpa using f1) (by simpa using f0) n).2
      rwa [show (0 : ℤ) - 1 - (0 + n - 1) = -n by ring] at this
  -- a multiple of `v` is non-zero and killed by a prime
  obtain ⟨t, x, htx⟩ := hne
  have hq' : q • v = 0 := by funext t x; exact hR _
  have hn0 : addOrderOf v ≠ 0 := fun h => by
    have := addOrderOf_dvd_of_nsmul_eq_zero hq'
    rw [h, zero_dvd_iff] at this; omega
  have hn1 : addOrderOf v ≠ 1 := fun h => by
    rw [AddMonoid.addOrderOf_eq_one_iff] at h
    exact htx (by rw [h]; rfl)
  obtain ⟨p, hp, m, hm⟩ := Nat.exists_prime_and_dvd hn1
  have hm0 : m ≠ 0 := by rintro rfl; exact hn0 (by simpa using hm)
  have hu : m • v ≠ 0 := nsmul_ne_zero_of_lt_addOrderOf hm0 (by
    rw [hm]; have := hp.two_le; nlinarith [Nat.pos_of_ne_zero hm0])
  have hpu : ∀ t x, p • (m • v t x) = 0 := fun t x => by
    have h1 : (p * m) • v = 0 := by rw [← hm]; exact addOrderOf_nsmul_eq_zero v
    have h2 := congrFun (congrFun h1 t) x
    rw [← mul_nsmul']; exact h2
  have : Fact p.Prime := ⟨hp⟩
  let R' : AddSubgroup R := (nsmulAddMonoidHom p : R →+ R).ker
  let _ : Module (ZMod p) R' := AddCommGroup.zmodModule fun x => Subtype.ext x.2
  let u : ℤ → (Fin d → ℤ) → R' := fun t x => ⟨m • v t x, hpu t x⟩
  have hvu : ∀ t x, u t x ≠ 0 → v t x ≠ 0 := fun t x h h' => h (Subtype.ext (by
    show m • v t x = 0
    rw [h', smul_zero]))
  have hrun : Run hop u := fun t x => Subtype.ext (by
    show m • v (t + 1) x = ((∑ l, u t (x + hop l) - u (t - 1) x : R') : R)
    rw [AddSubgroup.coe_sub, AddSubgroup.val_finsetSum, hr, smul_sub, Finset.smul_sum])
  have hab : (⟨0, by omega⟩ : Fin d) ≠ ⟨1, by omega⟩ := by simp
  refine (all_prime (p := p) hab hrun (f0.subset fun x hx => hvu 0 x hx)
    (f1.subset fun x hx => hvu (-1) x hx) ?_ K).subset fun t ht => ?_
  · by_contra hcon
    push Not at hcon
    exact hu (by funext t x; exact congrArg Subtype.val (hcon t x))
  · refine le_trans (Set.ncard_le_ncard (fun x hx => ?_) ((fin t).union (fin (t - 1)))) ht
    exact hx.imp (hvu t x) (hvu (t - 1) x)

end fr

end SpreadsForever

#print axioms SpreadsForever.key
#print axioms SpreadsForever.spreads
