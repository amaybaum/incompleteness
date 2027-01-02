import Mathlib

/-!
# Rounding residues are exactly evenly spread and independent (D14/PROOFS.md, Theorem 1)

Rule on `ℤ^d`, `d ≥ 1`, whole numbers without wrap: `x(t+1) = ⌊(S x(t) + 1)/3⌋ - x(t-1)`, `S` the
sum over the `2d` neighbours.  The rounding error at a cell depends only on `S x(t)` mod 3.
Instead of following base-3 digits, the proof adds `3^t u` to the start: this changes no residue
before tick `t` and adds `S^(t+1) u` to the residues of tick `t`.
-/

namespace GravityWhiteResidues

variable {d : ℕ}

/-- Sum over the `2d` neighbours. -/
def nb {R : Type*} [AddCommGroup R] (x : (Fin d → ℤ) → R) (n : Fin d → ℤ) : R :=
  ∑ i, (x (n + Pi.single i 1) + x (n - Pi.single i 1))

/-- `(x(t), x(t-1))` from the start `(x, y)`. -/
def orb (x y : (Fin d → ℤ) → ℤ) : ℕ → ((Fin d → ℤ) → ℤ) × ((Fin d → ℤ) → ℤ)
  | 0 => (x, y)
  | t + 1 => (fun n => (nb (orb x y t).1 n + 1) / 3 - (orb x y t).2 n, (orb x y t).1)

/-- The residue `S x(t)` mod 3, which fixes the rounding error at tick `t`. -/
def res (x y : (Fin d → ℤ) → ℤ) (t : ℕ) (n : Fin d → ℤ) : ZMod 3 := (nb (orb x y t).1 n : ℤ)

/-! ### 1. Adding `3^T u` to the start -/

lemma nb_add_mul (x w : (Fin d → ℤ) → ℤ) (c : ℤ) (n : Fin d → ℤ) :
    nb (fun m => x m + c * w m) n = nb x n + c * nb w n := by
  simp only [nb, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

lemma nb_cast (w : (Fin d → ℤ) → ℤ) (n : Fin d → ℤ) :
    ((nb w n : ℤ) : ZMod 3) = nb (fun m => (w m : ZMod 3)) n := by
  simp [nb]

/-- **Digit lemma, as a perturbation.**  If the start `x` is changed to `x + 3^T u`, then for
`s ≤ T` the state `x(s)` changes by `3^(T-s) w` with `w = S^s u` mod 3. -/
theorem perturb (x y u : (Fin d → ℤ) → ℤ) (T s : ℕ) (hs : s ≤ T) :
    ∃ w w' : (Fin d → ℤ) → ℤ,
      (orb (fun n => x n + 3 ^ T * u n) y s).1 = (fun n => (orb x y s).1 n + 3 ^ (T - s) * w n) ∧
      (orb (fun n => x n + 3 ^ T * u n) y s).2
        = (fun n => (orb x y s).2 n + 3 ^ (T - s + 1) * w' n) ∧
      ∀ n, (w n : ZMod 3) = nb^[s] (fun m => (u m : ZMod 3)) n := by
  induction s with
  | zero => exact ⟨u, 0, by simp [orb], by simp [orb], fun n => rfl⟩
  | succ s ih =>
    obtain ⟨w, w', h1, h2, h3⟩ := ih (by omega)
    obtain ⟨k, hk⟩ : ∃ k, T - s = k + 1 := ⟨T - s - 1, by omega⟩
    have hk' : T - (s + 1) = k := by omega
    rw [hk] at h1 h2
    refine ⟨fun n => nb w n - 9 * w' n, w, ?_, ?_, fun n => ?_⟩
    · funext n
      simp only [orb, h1, h2, nb_add_mul, hk']
      have : (nb (orb x y s).1 n + 3 ^ (k + 1) * nb w n + 1) / 3
          = (nb (orb x y s).1 n + 1) / 3 + 3 ^ k * nb w n := by
        rw [show nb (orb x y s).1 n + 3 ^ (k + 1) * nb w n + 1
          = nb (orb x y s).1 n + 1 + 3 ^ k * nb w n * 3 by ring,
          Int.add_mul_ediv_right _ _ (by norm_num)]
      rw [this]; ring
    · simp only [orb, h1, hk']
    · have nine : (9 : ZMod 3) = 0 := by decide
      rw [Function.iterate_succ_apply', ← funext h3]
      push_cast
      rw [nb_cast, nine, zero_mul, sub_zero]

/-- Adding `3^t u` changes no residue before tick `t` ... -/
lemma res_before (x y u : (Fin d → ℤ) → ℤ) {s t : ℕ} (h : s < t) :
    res (fun n => x n + 3 ^ t * u n) y s = res x y s := by
  obtain ⟨w, -, h1, -⟩ := perturb x y u t s h.le
  obtain ⟨k, hk⟩ : ∃ k, t - s = k + 1 := ⟨t - s - 1, by omega⟩
  have three : (3 : ZMod 3) = 0 := by decide
  funext n
  rw [res, h1, nb_add_mul, hk, pow_succ]
  push_cast
  rw [three, mul_zero, zero_mul, add_zero, res]

/-- ... and adds `S^(t+1) u` to the residues of tick `t`. -/
lemma res_at (x y u : (Fin d → ℤ) → ℤ) (t : ℕ) (n : Fin d → ℤ) :
    res (fun n => x n + 3 ^ t * u n) y t n
      = res x y t n + nb^[t + 1] (fun m => (u m : ZMod 3)) n := by
  obtain ⟨w, -, h1, -, h3⟩ := perturb x y u t t le_rfl
  rw [res, h1, nb_add_mul, Nat.sub_self, pow_zero, one_mul]
  push_cast
  rw [nb_cast w, funext h3, Function.iterate_succ_apply', res]

/-! ### 2. `S^(t+1)` takes every pattern on finitely many cells -/

/-- `S` as a Laurent polynomial over the field with three elements. -/
noncomputable def P (d : ℕ) : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ) :=
  ∑ i, (AddMonoidAlgebra.single (Pi.single i 1) 1 + AddMonoidAlgebra.single (-Pi.single i 1) 1)

lemma coeff_P_mul (u : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ)) :
    ⇑(P d * u).coeff = nb ⇑u.coeff := by
  funext n
  rw [P, Finset.sum_mul, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, nb]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [add_mul, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
    AddMonoidAlgebra.coeff_single_mul_apply, AddMonoidAlgebra.coeff_single_mul_apply, one_mul,
    one_mul, neg_neg, add_comm, add_comm _ n, add_comm _ n, sub_eq_add_neg]

lemma coeff_P_pow_mul (t : ℕ) (u : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ)) :
    ⇑(P d ^ t * u).coeff = nb^[t] ⇑u.coeff := by
  induction t with
  | zero => rw [pow_zero, one_mul]; rfl
  | succ t ih => rw [pow_succ', mul_assoc, coeff_P_mul, ih, Function.iterate_succ_apply']

lemma P_ne_zero (hd : 0 < d) : P d ≠ 0 := by
  intro h
  have h1 : (P d).coeff (Pi.single ⟨0, hd⟩ 1) = 0 := by rw [h]; rfl
  have e1 : ∀ i : Fin d, (Pi.single i 1 : Fin d → ℤ) = Pi.single ⟨0, hd⟩ 1 ↔ i = ⟨0, hd⟩ := by
    refine fun i => ⟨fun h => ?_, fun h => by rw [h]⟩
    by_contra hi
    have := congrFun h i
    simp [hi] at this
  have e2 : ∀ i : Fin d, (-Pi.single i 1 : Fin d → ℤ) ≠ Pi.single ⟨0, hd⟩ 1 := by
    intro i h
    have := congrFun h i
    by_cases hi : i = ⟨0, hd⟩
    · subst hi; simp at this
    · simp [hi] at this
  rw [P, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at h1
  simp [Finsupp.single_apply, e1, e2] at h1

/-- **No zero divisors, hence every pattern.**  Multiplication by a nonzero Laurent polynomial over
the field with three elements takes every pattern of values on a finite set of cells. -/
theorem every_pattern {Q : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ)} (hQ : Q ≠ 0)
    (C : Finset (Fin d → ℤ)) (v : C → ZMod 3) :
    ∃ u : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ), ∀ n : C, (Q * u).coeff n = v n := by
  classical
  let L : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ) →ₗ[ZMod 3] (C → ZMod 3) :=
    { toFun := fun u n => (Q * u).coeff n
      map_add' := fun u w => by funext n; simp [mul_add]
      map_smul' := fun c u => by funext n; simp }
  suffices h : LinearMap.range L = ⊤ by
    obtain ⟨u, hu⟩ := LinearMap.range_eq_top.1 h v
    exact ⟨u, fun n => congrFun hu n⟩
  by_contra hne
  obtain ⟨f, hf0, hf⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
  set c : C → ZMod 3 := fun n => f (Pi.single n 1) with hc
  have fv : ∀ v, f v = ∑ n, v n * c n := fun v => by
    conv_lhs => rw [← Finset.univ_sum_single v]
    rw [map_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [hc, ← smul_eq_mul, ← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]
  set Q' : AddMonoidAlgebra (ZMod 3) (Fin d → ℤ) :=
    ∑ n : C, AddMonoidAlgebra.single (-(n : Fin d → ℤ)) (c n) with hQ'
  have z : Q' * Q = 0 := by
    ext m
    have h1 : f (L (AddMonoidAlgebra.single (-m) 1)) = 0 := hf ⟨_, rfl⟩
    rw [fv] at h1
    rw [hQ', Finset.sum_mul, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply,
      AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply, ← h1]
    refine Finset.sum_congr rfl fun n _ => ?_
    change _ = (Q * AddMonoidAlgebra.single (-m) 1).coeff n * c n
    rw [AddMonoidAlgebra.coeff_single_mul_apply, AddMonoidAlgebra.coeff_mul_single_apply, neg_neg,
      neg_neg, mul_one, mul_comm]
  have z' : Q' = 0 := (mul_eq_zero.1 z).resolve_right hQ
  refine hf0 (LinearMap.ext fun v => ?_)
  rw [fv, LinearMap.zero_apply]
  refine Finset.sum_eq_zero fun n _ => ?_
  have h1 : Q'.coeff (-(n : Fin d → ℤ)) = c n := by
    rw [hQ', AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply,
      Finset.sum_eq_single_of_mem n (Finset.mem_univ _)]
    · simp
    · intro m _ hm
      rw [AddMonoidAlgebra.coeff_single, Finsupp.single_eq_of_ne]
      exact fun h => hm (Subtype.ext (neg_injective h).symm)
  rw [← h1, z', AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply, mul_zero]

/-! ### 3. Counting -/

/-- The start: a given state `X`, plus on the finite set `B` the numbers `f` mod `3^T`, written as
`0, …, 3^T - 1`. -/
def start (T : ℕ) (B : Finset (Fin d → ℤ)) (X : (Fin d → ℤ) → ℤ) (f : B → ZMod (3 ^ T))
    (n : Fin d → ℤ) : ℤ :=
  X n + if h : n ∈ B then ((f ⟨n, h⟩).val : ℤ) else 0

/-- Shifting `f` by `3^t u` acts on the residues before `T` like adding `3^t u` to the start. -/
lemma res_shift {T t s : ℕ} (hs : s < T) (B : Finset (Fin d → ℤ)) (X Y u : (Fin d → ℤ) → ℤ)
    (hu : ∀ n ∉ B, u n = 0) (f : B → ZMod (3 ^ T)) :
    res (start T B X (f + fun n : B => ((3 ^ t * u n : ℤ) : ZMod (3 ^ T)))) Y s
      = res (fun n => start T B X f n + 3 ^ t * u n) Y s := by
  have : NeZero (3 ^ T) := ⟨by positivity⟩
  have h : ∀ n, ∃ k : ℤ, start T B X (f + fun n : B => ((3 ^ t * u n : ℤ) : ZMod (3 ^ T))) n
      = start T B X f n + 3 ^ t * u n + 3 ^ T * k := by
    intro n
    by_cases hn : n ∈ B
    · simp only [start, dif_pos hn, Pi.add_apply]
      set g := f ⟨n, hn⟩
      have h1 : ((g.val + 3 ^ t * u n : ℤ) : ZMod (3 ^ T))
          = (((g + ((3 ^ t * u n : ℤ) : ZMod (3 ^ T))).val : ℤ) : ZMod (3 ^ T)) := by
        rw [Int.cast_add, Int.cast_natCast, Int.cast_natCast, ZMod.natCast_zmod_val,
          ZMod.natCast_zmod_val]
      obtain ⟨k, hk⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 h1
      refine ⟨k, ?_⟩
      rw [show ((3 ^ T : ℕ) : ℤ) = 3 ^ T by norm_num] at hk
      linear_combination hk
    · exact ⟨0, by simp [start, hn, hu n hn]⟩
  choose k hk using h
  rw [funext hk]
  exact res_before _ Y k hs

/-- **Exactly even and independent residues.**  `d ≥ 1`; `C` a finite set of cells, `T` a number of
ticks.  There is a finite set `B₀` of cells such that for every finite `B ⊇ B₀` and *any* given
`X`, `Y`: when the start `x(0) = X + f` runs through all `f : B → {0, …, 3^T-1}`, with
`x(-1) = Y`, every pattern of residues `S x(t)` mod 3 on `C × {0, …, T-1}` occurs equally often,
namely in the fraction `3^(-|C| T)` of all starts.  So the rounding errors are evenly spread and
independent in space and time, up to tick `T`.
**Not stated:** anything after `T` ticks, on a finite torus, or for starts not spread over `3^T`;
independence of the residues from `x` itself (D14's second claim). -/
theorem white_residues (hd : 0 < d) (C : Finset (Fin d → ℤ)) (T : ℕ) :
    ∃ B₀ : Finset (Fin d → ℤ), ∀ B, B₀ ⊆ B → ∀ (X Y : (Fin d → ℤ) → ℤ)
      (r : ℕ → C → ZMod 3),
      3 ^ (C.card * T) * Nat.card {f : B → ZMod (3 ^ T) //
          ∀ t < T, ∀ n : C, res (start T B X f) Y t n = r t n}
        = Nat.card (B → ZMod (3 ^ T)) := by
  classical
  have : NeZero (3 ^ T) := ⟨by positivity⟩
  have pat := fun t => every_pattern (pow_ne_zero (t + 1) (P_ne_zero hd)) C
  choose u hu using pat
  refine ⟨(Finset.range T).biUnion fun t => Finset.univ.biUnion fun v => (u t v).coeff.support,
    fun B hB X Y r => ?_⟩
  -- a whole-number shift for each pattern
  have shift : ∀ t < T, ∀ v : C → ZMod 3, ∃ g : B → ZMod (3 ^ T), ∀ f : B → ZMod (3 ^ T),
      (∀ s < t, res (start T B X (f + g)) Y s = res (start T B X f) Y s) ∧
      ∀ n : C, res (start T B X (f + g)) Y t n = res (start T B X f) Y t n + v n := by
    intro t ht v
    set w : (Fin d → ℤ) → ℤ := fun n => (((u t v).coeff n).val : ℤ) with hw
    have w0 : ∀ n ∉ B, w n = 0 := by
      intro n hn
      have : n ∉ (u t v).coeff.support := fun h => hn (hB (Finset.mem_biUnion.2
        ⟨t, Finset.mem_range.2 ht, Finset.mem_biUnion.2 ⟨v, Finset.mem_univ _, h⟩⟩))
      simp [hw, Finsupp.notMem_support_iff.1 this]
    have wc : (fun m => (w m : ZMod 3)) = (u t v).coeff := by
      funext m
      rw [hw]
      simp only [Int.cast_natCast, ZMod.natCast_zmod_val]
    refine ⟨fun n => ((3 ^ t * w n : ℤ) : ZMod (3 ^ T)), fun f => ⟨fun s hs => ?_, fun n => ?_⟩⟩
    · rw [res_shift (hs.trans ht) B X Y w w0 f, res_before _ _ _ hs]
    · rw [res_shift ht B X Y w w0 f, res_at, wc, ← coeff_P_pow_mul, hu t v n]
  let A : ℕ → Finset (B → ZMod (3 ^ T)) := fun t =>
    Finset.univ.filter fun f => ∀ s < t, ∀ n : C, res (start T B X f) Y s n = r s n
  have count : ∀ t ≤ T, 3 ^ (C.card * t) * (A t).card = Fintype.card (B → ZMod (3 ^ T)) := by
    intro t
    induction t with
    | zero => intro _; simp [A]
    | succ t ih =>
      intro ht
      have fib : ∀ v : C → ZMod 3,
          ((A t).filter fun f => (fun n : C => res (start T B X f) Y t n) = v).card
            = (A (t + 1)).card := by
        intro v
        obtain ⟨g, hg⟩ := shift t (by omega) (r t - v)
        refine Finset.card_equiv (Equiv.addRight g) fun f => ?_
        simp only [A, Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_addRight]
        constructor
        · rintro ⟨h1, h2⟩ s hs n
          rcases Nat.lt_succ_iff_lt_or_eq.1 hs with h | rfl
          · rw [(hg f).1 s h]; exact h1 s h n
          · rw [(hg f).2 n, congrFun h2 n, Pi.sub_apply, add_sub_cancel]
        · intro h
          refine ⟨fun s hs n => ?_, funext fun n => ?_⟩
          · rw [← (hg f).1 s hs]; exact h s (by omega) n
          · have := h t (by omega) n
            rw [(hg f).2 n, Pi.sub_apply] at this
            linear_combination this
      have := Finset.card_eq_sum_card_fiberwise (s := A t) (t := Finset.univ)
        (f := fun f => fun n : C => res (start T B X f) Y t n) (fun _ _ => Finset.mem_univ _)
      simp only [fib, Finset.sum_const, Finset.card_univ, Fintype.card_fun, ZMod.card,
        Fintype.card_coe, smul_eq_mul] at this
      have ih' := ih (by omega)
      rw [this] at ih'
      rw [← ih', mul_add, mul_one, pow_add, mul_assoc]
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_subtype]
  exact count T le_rfl

/-- The rounding error `⌊(s+1)/3⌋ - s/3`, times 3, is fixed by `s` mod 3: it is 0, -1, 1 for
`s = 0, 1, 2` mod 3. -/
theorem rounding_error (s : ℤ) :
    3 * ((s + 1) / 3) - s = if s % 3 = 0 then 0 else if s % 3 = 1 then -1 else 1 := by
  split_ifs <;> omega

end GravityWhiteResidues

#print axioms GravityWhiteResidues.perturb
#print axioms GravityWhiteResidues.every_pattern
#print axioms GravityWhiteResidues.white_residues
#print axioms GravityWhiteResidues.rounding_error
