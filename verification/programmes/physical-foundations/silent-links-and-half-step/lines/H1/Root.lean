import Mathlib
/-- **Memory for equal parts.** If n = 2^k equal steps of one map f make a disturbance K that moves every content and undoes itself,
the number of contents is a multiple of 2^(k+1). -/
theorem parts_need_memory {A : Type} [Fintype A] (f K : A → A) (k : ℕ) (h : f^[2 ^ k] = K)
    (K2 : ∀ a, K (K a) = a) (Kne : ∀ a, K a ≠ a) : 2 ^ (k + 1) ∣ Fintype.card A := by
  classical
  have per : f^[2 ^ (k + 1)] = id := by
    funext a; rw [pow_succ, mul_two, Function.iterate_add_apply, h]; exact K2 a
  have b : Function.Bijective f := by
    have p : 0 < 2 ^ (k + 1) := by positivity
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero p.ne'
    rw [hm] at per
    refine Function.bijective_iff_has_inverse.mpr ⟨f^[m], fun a => ?_, fun a => ?_⟩
    · rw [← Function.iterate_succ_apply, per]; rfl
    · rw [← Function.iterate_succ_apply' f, per]; rfl
  let σ : Equiv.Perm A := Equiv.ofBijective f b
  have pw : ∀ (n : ℕ) (a : A), (σ ^ n) a = f^[n] a := by
    intro n a; rw [← Equiv.Perm.iterate_eq_pow]; rfl
  have mp : ∀ a, Function.minimalPeriod f a = 2 ^ (k + 1) := by
    intro a
    refine Function.minimalPeriod_eq_prime_pow (p := 2) ?_ ?_
    · intro hh; exact Kne a (by rw [← h]; exact hh)
    · show f^[2 ^ (k + 1)] a = a; rw [per]; rfl
  have st : ∀ a : A, MulAction.stabilizer (Subgroup.zpowers σ) a = ⊥ := by
    intro a; rw [Subgroup.eq_bot_iff_forall]; rintro ⟨g, hg⟩ hs
    obtain ⟨n, rfl⟩ := (mem_powers_iff_mem_zpowers.mpr hg : g ∈ Submonoid.powers σ)
    have : f^[n] a = a := by rw [← pw]; exact hs
    have dv : 2 ^ (k + 1) ∣ n := by rw [← mp a]; exact Function.IsPeriodicPt.minimalPeriod_dvd this
    obtain ⟨c, rfl⟩ := dv
    apply Subtype.ext; ext x
    show (σ ^ (2 ^ (k + 1) * c)) x = x
    rw [pw, Function.iterate_mul, per]; simp
  rcases isEmpty_or_nonempty A with he | ⟨⟨a0⟩⟩
  · simp
  have ord : 2 ^ (k + 1) ∣ Nat.card (Subgroup.zpowers σ) := by
    rw [Nat.card_zpowers]
    have : f^[orderOf σ] a0 = a0 := by rw [← pw, pow_orderOf_eq_one]; rfl
    rw [← mp a0]; exact Function.IsPeriodicPt.minimalPeriod_dvd this
  have c := Nat.card_congr (MulAction.selfEquivSigmaOrbitsQuotientStabilizer (Subgroup.zpowers σ) A)
  rw [← Nat.card_eq_fintype_card, c, Nat.card_sigma]
  refine Finset.dvd_sum fun ω _ => ?_
  rw [st, ← Subgroup.index_eq_card, Subgroup.index_bot]; exact ord
/-- The Y answer kept at every step: the bound holds for the contents with each value of Y. -/
theorem parts_need_memory_in_each_class {A : Type} [Fintype A] [DecidableEq A] (f K : A → A) (y : A → Bool) (k : ℕ) (h : f^[2 ^ k] = K)
    (K2 : ∀ a, K (K a) = a) (Kne : ∀ a, K a ≠ a) (hy : ∀ a, y (f a) = y a) (v : Bool) :
    2 ^ (k + 1) ∣ Fintype.card {a // y a = v} := by
  let g : {a // y a = v} → {a // y a = v} := fun a => ⟨f a, by rw [hy]; exact a.2⟩
  have it : ∀ n (a : {a // y a = v}), (g^[n] a : A) = f^[n] a := by
    intro n; induction n with
    | zero => intro a; rfl
    | succ n ih => intro a; rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ih]
  refine parts_need_memory g (g^[2 ^ k]) k rfl (fun a => ?_) (fun a e => ?_)
  · apply Subtype.ext; rw [it, it, h]; exact K2 _
  · have := congrArg Subtype.val e; rw [it, h] at this; exact Kne _ this
#print axioms parts_need_memory
#print axioms parts_need_memory_in_each_class
