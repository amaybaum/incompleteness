import MeasRec

/-!
# SPAN-K: retention span of a fixed holder under an additive update with free states

On top of `HoldsRecord` (`ObsFoundRecord`) and the definitions (M1)-(M3) of `MeasRec`. With every
state free, an additive update `φ` and an additive holder `o`, the record kernel at time `t` is
`K_t = ker (o ∘ φ^t)` and the window kernel is `G_w = K_0 + ... + K_w`.

* SK1 (`G_stab`, `holds_forever`, `SK1`): once `G` stops growing it never grows again, and a
  record held over `[s, s + ν]` is held at every later time and so at time `0`, contradicting
  (M1): the span is at most `ν - 1`.
* SK2 (`nu_le_Omega`, `span_le_Omega`, `leap_span_le`, `leap_span_le_zmod`): `ν ≤ Ω |V|`, so a
  `k`-site holder of `leap F` has span at most `2 k Ω |Q| - 1`, and `2k - 1` over `ZMod p`;
  with onto coupling, at most `1` for every `k` (`holder_three_core`, `holder_span_le_one`); with
  no coupling, no record (`holder_decoupled_not_M1`).
* SK3 (`SK3_path_k1` .. `SK3_path_k3`, `SK3_exact_k1` .. `SK3_exact_k3`): on a path with the
  holder at its last `k` sites, `k = 1, 2, 3`, the span is `2k - 1`.
* SK5 (`site_span_le_one_zmod`, `SK5b`, `SK5b_exact`): over `ZMod p` the onto hypothesis of the
  single-site bound is removable; over `(ZMod 3)²` it is necessary.
* Controls: K-k1 (`control_k1_ring`), K-PATH2 (`SK3_path_k2`, `control_path2_nu`).
-/

open ObsFound MeasRec
open scoped ArithmeticFunction.Omega

namespace SpanK

section Chain

variable {S V : Type*} [AddCommGroup S] [AddCommGroup V]

/-- The `n`-th iterate of an additive map, as an additive map. -/
def iter (φ : S →+ S) : ℕ → S →+ S
  | 0 => AddMonoidHom.id S
  | n + 1 => (iter φ n).comp φ

theorem coe_iter (φ : S →+ S) (n : ℕ) : ⇑(iter φ n) = (⇑φ)^[n] := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ⇑(iter φ n) ∘ ⇑φ = _
    rw [ih, Function.iterate_succ]

/-- The record kernel at time `t`: the states the holder `o` cannot tell from `0` at time `t`. -/
def K (φ : S →+ S) (o : S →+ V) (t : ℕ) : AddSubgroup S := (o.comp (iter φ t)).ker

/-- The window kernel `G_w = K_0 + K_1 + ... + K_w`. -/
def G (φ : S →+ S) (o : S →+ V) : ℕ → AddSubgroup S
  | 0 => K φ o 0
  | w + 1 => G φ o w ⊔ K φ o (w + 1)

theorem mem_K (φ : S →+ S) (o : S →+ V) (t : ℕ) (x : S) :
    x ∈ K φ o t ↔ o ((⇑φ)^[t] x) = 0 := by
  simp [K, coe_iter]

theorem K_zero (φ : S →+ S) (o : S →+ V) : K φ o 0 = o.ker := by
  ext x; simp [mem_K]

theorem K_succ (φ : S →+ S) (o : S →+ V) (t : ℕ) :
    K φ o (t + 1) = (K φ o t).comap φ := by
  ext x
  simp only [mem_K, AddSubgroup.mem_comap, Function.iterate_succ_apply]

theorem G_succ (φ : S →+ S) (o : S →+ V) (hφ : Function.Surjective φ) (w : ℕ) :
    G φ o (w + 1) = K φ o 0 ⊔ (G φ o w).comap φ := by
  induction w with
  | zero => simp only [G, K_succ]
  | succ w ih =>
    have e : G φ o (w + 1 + 1) = G φ o (w + 1) ⊔ K φ o (w + 1 + 1) := rfl
    rw [e, K_succ φ o (w + 1)]
    nth_rewrite 1 [ih]
    rw [sup_assoc, AddSubgroup.comap_sup_eq φ _ _ hφ]
    rfl

/-- **Stabilization.** Once the window kernel stops growing, it never grows again. -/
theorem G_stab (φ : S →+ S) (o : S →+ V) (hφ : Function.Surjective φ) (w : ℕ)
    (h : G φ o (w + 1) = G φ o w) : G φ o (w + 2) = G φ o (w + 1) := by
  rw [G_succ φ o hφ (w + 1), h, ← G_succ φ o hφ w]
  exact h

theorem G_stable_add (φ : S →+ S) (o : S →+ V) (hφ : Function.Surjective φ) (ν : ℕ)
    (h : G φ o (ν + 1) = G φ o ν) (j : ℕ) : G φ o (ν + j) = G φ o ν := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have key : ∀ i, G φ o (ν + i + 1) = G φ o (ν + i) := by
      intro i
      induction i with
      | zero => simpa using h
      | succ i ihi => exact G_stab φ o hφ (ν + i) ihi
    rw [← add_assoc, key j, ih]

theorem G_mono (φ : S →+ S) (o : S →+ V) {v w : ℕ} (h : v ≤ w) : G φ o v ≤ G φ o w := by
  induction w with
  | zero => rw [Nat.le_zero.1 h]
  | succ w ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le h) with h' | h'
    · exact (ih (Nat.lt_succ_iff.1 h')).trans le_sup_left
    · rw [h']

theorem K_le_G (φ : S →+ S) (o : S →+ V) {t w : ℕ} (h : t ≤ w) : K φ o t ≤ G φ o w := by
  refine le_trans ?_ (G_mono φ o h)
  cases t with
  | zero => exact le_rfl
  | succ t => exact le_sup_right

theorem K_le_G_stable (φ : S →+ S) (o : S →+ V) (hφ : Function.Surjective φ) (ν : ℕ)
    (h : G φ o (ν + 1) = G φ o ν) (t : ℕ) : K φ o t ≤ G φ o ν := by
  rcases le_or_gt t ν with ht | ht
  · exact K_le_G φ o ht
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le ht.le
    rw [← G_stable_add φ o hφ ν h j]
    exact K_le_G φ o le_rfl

/-- `HoldsRecord` on free states is constancy on the cosets of the record kernel. -/
theorem holds_iff_K {R : Type*} [Nonempty R] (φ : S →+ S) (o : S →+ V) (t : ℕ)
    (f : S → R) : HoldsRecord φ o Set.univ t f ↔ K φ o t ≤ stab f := by
  rw [holdsRecord_iff_pairs, ← const_cosets_iff_le_stab]
  constructor
  · intro h a a' ha
    refine h a trivial a' trivial ?_
    have := (mem_K φ o t _).1 ha
    rw [← coe_iter, map_sub, map_sub, sub_eq_zero] at this
    rw [← coe_iter]; exact this
  · intro h a _ a' _ ha
    refine h a a' ((mem_K φ o t _).2 ?_)
    rw [← coe_iter, map_sub, map_sub, coe_iter, ha, sub_self]

/-- The holder shifted by `s` steps. -/
def shift (φ : S →+ S) (o : S →+ V) (s : ℕ) : S →+ V := o.comp (iter φ s)

theorem K_shift (φ : S →+ S) (o : S →+ V) (s t : ℕ) :
    K φ (shift φ o s) t = K φ o (s + t) := by
  ext x
  simp only [mem_K, shift, AddMonoidHom.comp_apply, coe_iter]
  rw [← Function.iterate_add_apply]

theorem G_shift (φ : S →+ S) (o : S →+ V) (hφ : Function.Surjective φ) (s : ℕ) :
    ∀ w, G φ (shift φ o s) w = (G φ o w).comap (iter φ s) := by
  have hs : Function.Surjective (iter φ s) := by
    rw [coe_iter]; exact hφ.iterate s
  have Kc : ∀ t, K φ (shift φ o s) t = (K φ o t).comap (iter φ s) := by
    intro t
    ext x
    simp only [K_shift, mem_K, AddSubgroup.mem_comap, coe_iter]
    rw [← Function.iterate_add_apply, add_comm]
  intro w
  induction w with
  | zero => exact Kc 0
  | succ w ih =>
    change G φ (shift φ o s) w ⊔ K φ (shift φ o s) (w + 1) = _
    rw [ih, Kc, AddSubgroup.comap_sup_eq _ _ _ hs]
    rfl

/-- **SK1, core.** With every state free and an additive surjective update, a record held at every
time of `[s, s + ν]`, where the window kernel has stabilized at `ν`, is held at every time `t ≥ s`. -/
theorem holds_forever {R : Type*} [Nonempty R] (φ : S →+ S) (o : S →+ V)
    (hφ : Function.Surjective φ) (ν : ℕ) (hν : G φ o (ν + 1) = G φ o ν) (s : ℕ) (f : S → R)
    (H : ∀ t, s ≤ t → t ≤ s + ν → HoldsRecord φ o Set.univ t f) (t : ℕ) (ht : s ≤ t) :
    HoldsRecord φ o Set.univ t f := by
  have hν' : G φ (shift φ o s) (ν + 1) = G φ (shift φ o s) ν := by
    rw [G_shift φ o hφ s, G_shift φ o hφ s, hν]
  have hall : G φ (shift φ o s) ν ≤ stab f := by
    have : ∀ w, w ≤ ν → G φ (shift φ o s) w ≤ stab f := by
      intro w
      induction w with
      | zero =>
        intro _
        rw [show G φ (shift φ o s) 0 = K φ (shift φ o s) 0 from rfl, K_shift]
        exact (holds_iff_K φ o _ f).1 (H _ (by omega) (by omega))
      | succ w ih =>
        intro hw
        refine sup_le (ih (by omega)) ?_
        rw [K_shift]
        exact (holds_iff_K φ o _ f).1 (H _ (by omega) (by omega))
    exact this ν le_rfl
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le ht
  rw [holds_iff_K, ← K_shift]
  exact (K_le_G_stable φ _ hφ ν hν' j).trans hall

/-- A bijective additive update of a finite group has a positive period. -/
theorem exists_period [Finite S] (φ : S →+ S) (hφ : Function.Bijective φ) :
    ∃ p, 0 < p ∧ (⇑φ)^[p] = id := by
  set e : Equiv.Perm S := Equiv.ofBijective φ hφ
  have hfin : IsOfFinOrder e := isOfFinOrder_of_finite e
  refine ⟨orderOf e, hfin.orderOf_pos, ?_⟩
  have h1 : e ^ orderOf e = 1 := pow_orderOf_eq_one e
  have : (⇑(e ^ orderOf e) : S → S) = (⇑e)^[orderOf e] := Equiv.Perm.coe_pow e _
  rw [h1] at this
  exact this.symm

/-- **SK1.** Over a finite group, with every state free, a bijective additive update and an
additive holder, if (M1) holds at `s` and (M2(w)) holds, then `w + 1 ≤ ν` for every index `ν` at
which the window kernel has stabilized: the retention span is at most `ν - 1`. -/
theorem SK1 [Finite S] {T C R : Type*} [Nonempty R] (φ : S →+ S) (o : S →+ V)
    (hφ : Function.Bijective φ) (πT : S → T) (πC : S → C) (ν : ℕ)
    (hν : G φ o (ν + 1) = G φ o ν) (s w : ℕ) (f : S → R)
    (h1 : M1 φ o Set.univ πT πC s f) (h2 : M2 φ o Set.univ s w f) : w + 1 ≤ ν := by
  by_contra hlt
  obtain ⟨p, hp, hper⟩ := exists_period φ hφ
  have hall := holds_forever φ o hφ.2 ν hν s f (fun t ht1 ht2 => h2 t ht1 (by omega)) (s * p)
    (Nat.le_mul_of_pos_right s hp)
  rw [holds_mod (⇑φ) (⇑o) Set.univ f p (s * p) hper, Nat.mul_mod_left] at hall
  exact h1.2.1 hall

end Chain

section Count

variable {S V : Type*} [AddCommGroup S] [AddCommGroup V]

theorem Omega_le_of_dvd {a b : ℕ} (hb : b ≠ 0) (h : a ∣ b) : Ω a ≤ Ω b := by
  obtain ⟨c, rfl⟩ := h
  rw [ArithmeticFunction.cardFactors_mul (left_ne_zero_of_mul hb) (right_ne_zero_of_mul hb)]
  omega

theorem Omega_lt_of_dvd {a b : ℕ} (hb : b ≠ 0) (h : a ∣ b) (hne : a ≠ b) : Ω a < Ω b := by
  obtain ⟨c, rfl⟩ := h
  have ha := left_ne_zero_of_mul hb
  have hc := right_ne_zero_of_mul hb
  have hc1 : 1 < c := by
    rcases Nat.lt_or_ge 1 c with h | h
    · exact h
    · interval_cases c
      · exact absurd rfl hc
      · exact absurd (mul_one a).symm hne
  rw [ArithmeticFunction.cardFactors_mul ha hc]
  have := ArithmeticFunction.cardFactors_pos_iff_one_lt.2 hc1
  omega

/-- **Counting.** If the window kernel grows strictly at each of the steps `0, ..., ν - 1`, then
`ν ≤ Ω |V|`, the number of prime factors, with multiplicity, of the holder's alphabet size. -/
theorem nu_le_Omega [Finite S] [Finite V] (φ : S →+ S) (o : S →+ V) (ν : ℕ)
    (hstrict : ∀ w < ν, G φ o w ≠ G φ o (w + 1)) : ν ≤ Ω (Nat.card V) := by
  have hS : Nat.card S ≠ 0 := Nat.card_pos.ne'
  have hG : ∀ w, Nat.card (G φ o w) ≠ 0 := fun w => Nat.card_pos.ne'
  have grow : ∀ w ≤ ν, Ω (Nat.card (G φ o 0)) + w ≤ Ω (Nat.card (G φ o w)) := by
    intro w
    induction w with
    | zero => intro _; simp
    | succ w ih =>
      intro hw
      have hle : G φ o w ≤ G φ o (w + 1) := le_sup_left
      have hne : Nat.card (G φ o w) ≠ Nat.card (G φ o (w + 1)) := by
        intro hc
        exact hstrict w (by omega) (AddSubgroup.eq_of_le_of_card_ge hle hc.symm.le)
      have := Omega_lt_of_dvd (hG (w + 1)) (AddSubgroup.card_dvd_of_le hle) hne
      have := ih (by omega)
      omega
  have h1 := grow ν le_rfl
  have h2 : Ω (Nat.card (G φ o ν)) ≤ Ω (Nat.card S) :=
    Omega_le_of_dvd hS (AddSubgroup.card_addSubgroup_dvd_card _)
  have hsplit : Nat.card S = Nat.card o.ker * Nat.card o.range := by
    rw [← AddSubgroup.index_ker, AddSubgroup.card_mul_index]
  have hr : Nat.card o.range ∣ Nat.card V := AddSubgroup.card_addSubgroup_dvd_card _
  have hV : Nat.card V ≠ 0 := Nat.card_pos.ne'
  have h3 : Ω (Nat.card o.range) ≤ Ω (Nat.card V) := Omega_le_of_dvd hV hr
  have h0 : G φ o 0 = o.ker := K_zero φ o
  rw [hsplit, ArithmeticFunction.cardFactors_mul (by rw [← h0]; exact hG 0)
    (Nat.card_pos.ne')] at h2
  rw [h0] at h1
  omega

/-- The window kernel stabilizes. -/
theorem exists_stable [Finite S] [Finite V] (φ : S →+ S) (o : S →+ V) :
    ∃ ν, G φ o (ν + 1) = G φ o ν := by
  by_contra h
  simp only [not_exists] at h
  have := nu_le_Omega φ o (Ω (Nat.card V) + 1) (fun w _ e => h w e.symm)
  omega

/-- The stabilization index `ν`: the least `w` with `G_(w+1) = G_w`. -/
noncomputable def nu [Finite S] [Finite V] (φ : S →+ S) (o : S →+ V) : ℕ := by
  classical exact Nat.find (exists_stable φ o)

theorem nu_spec [Finite S] [Finite V] (φ : S →+ S) (o : S →+ V) :
    G φ o (nu φ o + 1) = G φ o (nu φ o) := by
  classical
  unfold nu
  convert Nat.find_spec (exists_stable φ o)

theorem nu_le_Omega' [Finite S] [Finite V] (φ : S →+ S) (o : S →+ V) :
    nu φ o ≤ Ω (Nat.card V) := by
  classical
  refine nu_le_Omega φ o _ (fun w hw heq => ?_)
  have : nu φ o ≤ w := by
    unfold nu
    convert Nat.find_min' (exists_stable φ o) heq.symm
  omega

/-- **SK2, general form.** Over a finite group with every state free, a bijective additive update
and an additive holder with finite alphabet `V`, (M1) at `s` and (M2(w)) give `w + 1 ≤ Ω |V|`. -/
theorem span_le_Omega [Finite S] [Finite V] {T C R : Type*} [Nonempty R] (φ : S →+ S)
    (o : S →+ V) (hφ : Function.Bijective φ) (πT : S → T) (πC : S → C) (s w : ℕ) (f : S → R)
    (h1 : M1 φ o Set.univ πT πC s f) (h2 : M2 φ o Set.univ s w f) : w + 1 ≤ Ω (Nat.card V) :=
  (SK1 φ o hφ πT πC (nu φ o) (nu_spec φ o) s w f h1 h2).trans (nu_le_Omega' φ o)

end Count

section Leap

open OIBridge.SecondOrderCircuit (leap curOf leapEquiv leapEquiv_apply leap_apply)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

/-- The holder `H`: the restriction of a state to the sites of `H`. -/
def holderHom (H : Set ι) : (ι → Q × Q) →+ (H → Q × Q) where
  toFun x i := x i
  map_zero' := rfl
  map_add' _ _ := rfl

theorem leap_bijective (F : (ι → Q) →+ (ι → Q)) : Function.Bijective (leapHom F) :=
  (leapEquiv ⇑F).bijective

/-- **SK2 (second-order update, general finite alphabet).** For `leap F` on finitely many sites
with every state free, a holder `H` of `k` sites meeting (M1) at `s` and (M2(w)) has
`w + 1 ≤ 2 k Ω |Q|`. -/
theorem leap_span_le [Fintype ι] [Finite Q] {T C R : Type*} [Nonempty R]
    (F : (ι → Q) →+ (ι → Q)) (H : Finset ι) (πT : (ι → Q × Q) → T) (πC : (ι → Q × Q) → C)
    (s w : ℕ) (f : (ι → Q × Q) → R)
    (h1 : M1 (leap ⇑F) (holderHom (H : Set ι)) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑F) (holderHom (H : Set ι)) Set.univ s w f) :
    w + 1 ≤ 2 * H.card * Ω (Nat.card Q) := by
  have := span_le_Omega (leapHom F) (holderHom (H : Set ι)) (leap_bijective F) πT πC s w f h1 h2
  have hH : Nat.card (H : Set ι) = H.card := by simp
  have hc : Nat.card (↥(H : Set ι) → Q × Q) = (Nat.card Q * Nat.card Q) ^ H.card := by
    rw [Nat.card_fun, Nat.card_prod, hH]
  have hQ : Nat.card Q ≠ 0 := Nat.card_pos.ne'
  have hpow : ∀ n : ℕ, Ω ((Nat.card Q * Nat.card Q) ^ n) = 2 * n * Ω (Nat.card Q) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, ArithmeticFunction.cardFactors_mul (pow_ne_zero _ (mul_ne_zero hQ hQ))
        (mul_ne_zero hQ hQ), ih, ArithmeticFunction.cardFactors_mul hQ hQ]
      ring
  rw [hc, hpow] at this
  exact this

/-- **SK2 (prime field).** Over `ZMod p`, a `k`-site holder has retention span at most `2k - 1`. -/
theorem leap_span_le_zmod [Fintype ι] (p : ℕ) [Fact p.Prime] {T C R : Type*} [Nonempty R]
    (F : (ι → ZMod p) →+ (ι → ZMod p)) (H : Finset ι) (πT : (ι → ZMod p × ZMod p) → T)
    (πC : (ι → ZMod p × ZMod p) → C) (s w : ℕ) (f : (ι → ZMod p × ZMod p) → R)
    (h1 : M1 (leap ⇑F) (holderHom (H : Set ι)) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑F) (holderHom (H : Set ι)) Set.univ s w f) :
    w + 1 ≤ 2 * H.card := by
  have := leap_span_le F H πT πC s w f h1 h2
  rwa [Nat.card_zmod, ArithmeticFunction.cardFactors_apply_prime (Fact.out), mul_one] at this

/-- **SK2, onto coupling (any `k`).** When the coupling from the rest onto the holder `H` is
jointly surjective (every value on `H` is `F b` on `H` for some `b` vanishing on `H`), a function
that the holder determines now, one step later and two steps later is constant. -/
theorem holder_three_core {R : Type*} (F : (ι → Q) →+ (ι → Q)) (H : Set ι)
    [DecidablePred (· ∈ H)]
    (hsurj : ∀ v : ι → Q, ∃ b : ι → Q, (∀ i ∈ H, b i = 0) ∧ ∀ i ∈ H, F b i = v i)
    (g : (ι → Q × Q) → R)
    (h0 : ∀ y y', (∀ i ∈ H, y i = y' i) → g y = g y')
    (h1 : ∀ y y', (∀ i ∈ H, leap ⇑F y i = leap ⇑F y' i) → g y = g y')
    (h2 : ∀ y y', (∀ i ∈ H, leap ⇑F (leap ⇑F y) i = leap ⇑F (leap ⇑F y') i) → g y = g y')
    (y y' : ι → Q × Q) : g y = g y' := by
  have hL : ∀ z w : ι → Q × Q, leap ⇑F (z + w) = leap ⇑F z + leap ⇑F w := fun z w =>
    (leapHom F).map_add z w
  let rH : (ι → Q) → (ι → Q) := fun v i => if i ∈ H then v i else 0
  have rH_in : ∀ v i, i ∈ H → rH v i = v i := fun v i hi => if_pos hi
  set δ := rH fun i => (y' i).2 - (y i).2
  set π := rH fun i => (y' i).1 - (y i).1
  set α := rH (F δ)
  obtain ⟨β, hβ0, hβ⟩ := hsurj (F (F δ) - F α - δ)
  obtain ⟨γ, hγ0, hγ⟩ := hsurj (π - α)
  set z₂ : ι → Q × Q := fun i => (α i + β i, δ i)
  set z₁ : ι → Q × Q := fun i => (π i - α i, γ i)
  set z₀ : ι → Q × Q := y' - y - z₂ - z₁
  have cz₂ : curOf z₂ = δ := rfl
  have cz₁ : curOf z₁ = γ := rfl
  have L2 : ∀ i ∈ H, leap ⇑F (leap ⇑F z₂) i = 0 := by
    intro i hi
    have c1 : curOf (leap ⇑F z₂) = F δ - (α + β) := by
      funext j; simp [curOf, leap_apply, z₂, cz₂]
    rw [leap_apply, c1, leap_apply, cz₂]
    refine Prod.ext ?_ ?_
    · simp only [z₂, Prod.fst_zero]
      have hα : α i = F δ i := rH_in _ i hi
      rw [hβ0 i hi, hα]
      abel
    · simp only [Prod.snd_zero, map_sub, map_add, Pi.sub_apply, Pi.add_apply]
      rw [hβ i hi]
      simp only [Pi.sub_apply]
      abel
  have L1 : ∀ i ∈ H, leap ⇑F z₁ i = 0 := by
    intro i hi
    rw [leap_apply, cz₁]
    refine Prod.ext ?_ ?_
    · exact hγ0 i hi
    · simp only [Prod.snd_zero, z₁]
      rw [hγ i hi]
      simp
  have Z0 : ∀ i ∈ H, z₀ i = y i - y i := by
    intro i hi
    simp only [z₀, z₂, z₁, Pi.sub_apply, sub_self]
    refine Prod.ext ?_ ?_
    · simp only [Prod.fst_sub, Prod.fst_zero]
      have hπ : π i = (y' i).1 - (y i).1 := rH_in (fun j => (y' j).1 - (y j).1) i hi
      rw [hβ0 i hi, hπ]
      abel
    · simp only [Prod.snd_sub, Prod.snd_zero]
      have hδ : δ i = (y' i).2 - (y i).2 := rH_in (fun j => (y' j).2 - (y j).2) i hi
      rw [hγ0 i hi, hδ]
      abel
  have e : y' = y + z₂ + z₁ + z₀ := by simp [z₀]
  calc g y = g (y + z₂) := h2 _ _ (fun i hi => by
          rw [hL y z₂, hL (leap ⇑F y), Pi.add_apply, L2 i hi, add_zero])
    _ = g (y + z₂ + z₁) := h1 _ _ (fun i hi => by
          rw [hL (y + z₂) z₁, Pi.add_apply, L1 i hi, add_zero])
    _ = g (y + z₂ + z₁ + z₀) := h0 _ _ (fun i hi => by
          show _ = (y + z₂ + z₁) i + z₀ i
          rw [Z0 i hi, sub_self, add_zero])
    _ = g y' := by rw [← e]

/-- **SK2, onto coupling, as a span bound.** With every state free and the coupling onto `H`
jointly surjective, no record is held by `H` at three consecutive times unless it is constant:
the retention span of `H` is at most `1`, for every number of sites. -/
theorem holder_span_le_one {R : Type*} [Nonempty R] (F : (ι → Q) →+ (ι → Q)) (H : Set ι)
    [DecidablePred (· ∈ H)]
    (hsurj : ∀ v : ι → Q, ∃ b : ι → Q, (∀ i ∈ H, b i = 0) ∧ ∀ i ∈ H, F b i = v i) (s : ℕ)
    (f : (ι → Q × Q) → R)
    (H0 : HoldsRecord (leap ⇑F) (holderHom H) Set.univ s f)
    (H1 : HoldsRecord (leap ⇑F) (holderHom H) Set.univ (s + 1) f)
    (H2 : HoldsRecord (leap ⇑F) (holderHom H) Set.univ (s + 2) f) (x x' : ι → Q × Q) :
    f x = f x' := by
  set E : Equiv.Perm (ι → Q × Q) := leapEquiv ⇑F ^ s
  have hE : ∀ z, (leap ⇑F)^[s] z = E z := by
    intro z
    simp only [E, Equiv.Perm.coe_pow]
    congr 1
  have key : ∀ k (z : ι → Q × Q), (leap ⇑F)^[s + k] (E.symm z) = (leap ⇑F)^[k] z := by
    intro k z
    rw [add_comm, Function.iterate_add_apply, hE, Equiv.apply_symm_apply]
  have gen : ∀ k, HoldsRecord (leap ⇑F) (holderHom H) Set.univ (s + k) f →
      ∀ z z', (∀ i ∈ H, ((leap ⇑F)^[k] z) i = ((leap ⇑F)^[k] z') i) →
        f (E.symm z) = f (E.symm z') := by
    intro k Hk z z' hzz
    obtain ⟨d, hd⟩ := Hk
    rw [← hd _ trivial, ← hd _ trivial, key, key]
    congr 1
    funext i
    exact hzz i i.2
  have c := holder_three_core F H hsurj (fun z => f (E.symm z))
    (fun z z' hz => gen 0 (by simpa using H0) z z' hz)
    (fun z z' hz => gen 1 H1 z z' hz)
    (fun z z' hz => gen 2 H2 z z' (by simpa using hz)) (E x) (E x')
  simpa using c

/-- **SK2, decoupled holder (any `k`).** If the rest does not couple into `H` at all (`F b`
vanishes on `H` whenever `b` does), the window kernel is stable at `ν = 0`, and `H` satisfies
(M1) at no time: its span is `-1`. -/
theorem holder_decoupled_not_M1 [Finite ι] [Finite Q] {T C R : Type*} [Nonempty R]
    (F : (ι → Q) →+ (ι → Q)) (H : Set ι)
    (hdec : ∀ b : ι → Q, (∀ i ∈ H, b i = 0) → ∀ i ∈ H, F b i = 0)
    (πT : (ι → Q × Q) → T) (πC : (ι → Q × Q) → C) (s : ℕ) (f : (ι → Q × Q) → R) :
    ¬ M1 (leap ⇑F) (holderHom H) Set.univ πT πC s f := by
  intro hM
  have hG : G (leapHom F) (holderHom H) 1 = G (leapHom F) (holderHom H) 0 := by
    refine le_antisymm (sup_le le_rfl ?_) le_sup_left
    intro x hx
    rw [mem_K] at hx
    rw [show G (leapHom F) (holderHom H) 0 = K _ _ 0 from rfl, mem_K]
    have hx' : ∀ i ∈ H, leap ⇑F x i = 0 := fun i hi => congrFun hx ⟨i, hi⟩
    have h2 : ∀ i ∈ H, (x i).2 = 0 := fun i hi => congrArg Prod.fst (hx' i hi)
    have hc : ∀ i ∈ H, F (curOf x) i = 0 := hdec _ h2
    funext i
    obtain ⟨i, hi⟩ := i
    have h1 := congrArg Prod.snd (hx' i hi)
    rw [leap_apply] at h1
    simp only [Prod.snd_zero, hc i hi, zero_sub, neg_eq_zero] at h1
    exact Prod.ext h1 (h2 i hi)
  have := SK1 (leapHom F) (holderHom H) (leap_bijective F) πT πC 0 hG s 0 f hM
    (fun t h1 h2 => by rw [show t = s by omega]; exact hM.2.2.2)
  omega

end Leap


section Controls

open OIBridge.SecondOrderCircuit (leap curOf)

/-- A single-site holder and the one-site set holder hold the same records. -/
theorem holds_site_iff {ι Q : Type} [AddCommGroup Q] {R : Type*} (φ : (ι → Q × Q) → (ι → Q × Q))
    (h : ι) (t : ℕ) (f : (ι → Q × Q) → R) (P : Set (ι → Q × Q)) :
    HoldsRecord φ (fun x => x h) P t f ↔ HoldsRecord φ (holderHom ({h} : Set ι)) P t f := by
  constructor
  · rintro ⟨d, hd⟩
    exact ⟨fun v => d (v ⟨h, Set.mem_singleton h⟩), fun z hz => hd z hz⟩
  · rintro ⟨d, hd⟩
    exact ⟨fun v => d (fun _ => v), fun z hz => by
      rw [← hd z hz]
      show d (fun _ => (φ^[t] z) h) = d (holderHom ({h} : Set ι) (φ^[t] z))
      congr 1
      funext i
      obtain ⟨i, hi⟩ := i
      rw [Set.mem_singleton_iff] at hi
      subst hi
      rfl⟩

/-- **K-k1.** The onto-coupling span bound for holders (`holder_span_le_one`), at a single ring
site, recovers MEAS-REC's `ring_site_span_le_one`, without using `site_span_le_one`. -/
theorem control_k1_ring {R : Type*} [Nonempty R] (L q : ℕ) [NeZero L] (hL : 3 ≤ L)
    (h : Fin 1 → ZMod L) (s : ℕ) (f : ((Fin 1 → ZMod L) → ZMod q × ZMod q) → R)
    (hf : M3 Set.univ f) :
    ¬ M2 (leap ⇑(waveHom 1 L q 1)) (fun x => x h) Set.univ s 2 f := by
  classical
  intro hM
  obtain ⟨x, -, x', -, hne⟩ := hf
  have tr : ∀ t, HoldsRecord (leap ⇑(waveHom 1 L q 1)) (fun x => x h) Set.univ t f →
      HoldsRecord (leap ⇑(waveHom 1 L q 1)) (holderHom ({h} : Set (Fin 1 → ZMod L)))
        Set.univ t f := fun t ht => (holds_site_iff _ h t f _).1 ht
  have hsurj : ∀ v : (Fin 1 → ZMod L) → ZMod q, ∃ b : (Fin 1 → ZMod L) → ZMod q,
      (∀ i ∈ ({h} : Set (Fin 1 → ZMod L)), b i = 0) ∧
        ∀ i ∈ ({h} : Set (Fin 1 → ZMod L)), waveHom 1 L q 1 b i = v i := by
    intro v
    obtain ⟨u, hu⟩ := ring_coupling_onto L q hL h (v h)
    refine ⟨Pi.single (h + fun _ => 1) u, fun i hi => ?_, fun i hi => ?_⟩
    · rw [Set.mem_singleton_iff] at hi
      subst hi
      exact Pi.single_eq_of_ne (ring_neighbour_ne L hL i).symm _
    · rw [Set.mem_singleton_iff] at hi
      subst hi
      exact hu
  exact hne (holder_span_le_one _ {h} hsurj s f (tr _ (hM s le_rfl (by omega)))
    (tr _ (hM (s + 1) (by omega) (by omega))) (tr _ (hM (s + 2) (by omega) le_rfl)) x x')

end Controls

section SK5a

open OIBridge.SecondOrderCircuit (leap curOf leap_apply)

/-- Over `ZMod p`, an additive map `ZMod p → ZMod p` is multiplication by its value at `1`. -/
theorem zmod_hom_eq_mul (p : ℕ) [NeZero p] (g : ZMod p →+ ZMod p) (u : ZMod p) :
    g u = u * g 1 := by
  have : ∀ n : ℕ, g (n : ZMod p) = (n : ZMod p) * g 1 := by
    intro n
    calc g (n : ZMod p) = g (n • (1 : ZMod p)) := by rw [nsmul_one]
      _ = n • g 1 := map_nsmul g n 1
      _ = (n : ZMod p) * g 1 := nsmul_eq_mul _ _
  have := this u.val
  rwa [ZMod.natCast_zmod_val] at this

/-- Over `ZMod p`, an additive self-map that is not onto is zero. -/
theorem zmod_not_surj_zero (p : ℕ) [Fact p.Prime] (g : ZMod p →+ ZMod p)
    (hns : ¬ Function.Surjective g) : ∀ u, g u = 0 := by
  by_cases h1 : g 1 = 0
  · intro u; rw [zmod_hom_eq_mul, h1, mul_zero]
  · exfalso
    exact hns fun v => ⟨v * (g 1)⁻¹, by rw [zmod_hom_eq_mul, mul_assoc, inv_mul_cancel₀ h1, mul_one]⟩

variable {ι : Type} [DecidableEq ι] [Fintype ι]

/-- **SK5(a), decoupled site.** Over `ZMod p`, if no other site couples onto `h`, the site `h`
satisfies (M1) at no time. -/
theorem decoupled_not_M1 (p : ℕ) [Fact p.Prime] {T C R : Type*} [Nonempty R]
    (F : (ι → ZMod p) →+ (ι → ZMod p)) (h : ι)
    (hns : ∀ j, j ≠ h → ¬ Function.Surjective fun u : ZMod p => F (Pi.single j u) h)
    (πT : (ι → ZMod p × ZMod p) → T) (πC : (ι → ZMod p × ZMod p) → C) (s : ℕ)
    (f : (ι → ZMod p × ZMod p) → R) :
    ¬ M1 (leap ⇑F) (fun x => x h) Set.univ πT πC s f := by
  intro hM
  have hz : ∀ j, j ≠ h → ∀ u, F (Pi.single j u) h = 0 := fun j hj =>
    zmod_not_surj_zero p ((Pi.evalAddMonoidHom (fun _ => ZMod p) h).comp
      (F.comp (AddMonoidHom.single (fun _ => ZMod p) j))) (hns j hj)
  have hF : ∀ c : ι → ZMod p, F c h = F (Pi.single h (c h)) h := by
    intro c
    conv_lhs => rw [← Finset.univ_sum_single c]
    rw [map_sum, Finset.sum_apply, Finset.sum_eq_single h]
    · intro j _ hj; exact hz j hj _
    · intro hh; exact absurd (Finset.mem_univ h) hh
  have hG : G (leapHom F) (holderHom ({h} : Set ι)) 1 = G (leapHom F) (holderHom ({h} : Set ι)) 0 := by
    refine le_antisymm (sup_le le_rfl ?_) le_sup_left
    intro x hx
    rw [mem_K] at hx
    rw [show G (leapHom F) (holderHom ({h} : Set ι)) 0 = K _ _ 0 from rfl, mem_K]
    have hx' : leap ⇑F x h = 0 := congrFun hx ⟨h, Set.mem_singleton h⟩
    rw [leap_apply] at hx'
    have h2 : (x h).2 = 0 := congrArg Prod.fst hx'
    have h1 := congrArg Prod.snd hx'
    simp only [Prod.snd_zero] at h1
    rw [hF] at h1
    have e : (curOf x) h = 0 := h2
    rw [e, Pi.single_zero, map_zero, Pi.zero_apply, zero_sub, neg_eq_zero] at h1
    funext i
    obtain ⟨i, hi⟩ := i
    rw [Set.mem_singleton_iff] at hi
    subst hi
    exact Prod.ext h1 h2
  have h1' : M1 (leapHom F) (holderHom ({h} : Set ι)) Set.univ πT πC s f :=
    ⟨hM.1, fun H => hM.2.1 ((holds_site_iff _ h 0 f _).2 H), hM.2.2.1,
      (holds_site_iff _ h s f _).1 hM.2.2.2⟩
  have := SK1 (leapHom F) (holderHom ({h} : Set ι)) (leap_bijective F) πT πC 0 hG s 0 f h1'
    (fun t h1 h2 => by
      rw [show t = s by omega]
      exact (holds_site_iff _ h s f _).1 hM.2.2.2)
  omega

/-- **SK5(a).** Over `ZMod p`, the onto-coupling hypothesis of the single-site bound is
removable: every (M1)-(M3) measurement by a single site has span at most `1`. -/
theorem site_span_le_one_zmod (p : ℕ) [Fact p.Prime] {T C R : Type*} [Nonempty R]
    (F : (ι → ZMod p) →+ (ι → ZMod p)) (h : ι)
    (πT : (ι → ZMod p × ZMod p) → T) (πC : (ι → ZMod p × ZMod p) → C) (s w : ℕ)
    (f : (ι → ZMod p × ZMod p) → R)
    (hm : Measures (leap ⇑F) (fun x => x h) Set.univ πT πC s w f) : w ≤ 1 := by
  by_cases hex : ∃ j, j ≠ h ∧ Function.Surjective fun u : ZMod p => F (Pi.single j u) h
  · obtain ⟨j, hj, hs⟩ := hex
    by_contra hw
    exact site_not_M2_two F h j hj hs s f hm.2.2
      (fun t h1 h2 => hm.2.1 t h1 (by omega))
  · push Not at hex
    exact absurd hm.1 (decoupled_not_M1 p F h hex πT πC s f)

end SK5a


section Paths

open OIBridge.SecondOrderCircuit (leap curOf leap_apply)

variable {Q : Type} [AddCommGroup Q]

/-- One-step chain: functionals with `a (t + 1) ∘ φ = a t` satisfy `a t ∘ φ^t = a 0`. -/
theorem chain_holds {S W : Type*} (φ : S → S) (a : ℕ → S → W) (N : ℕ)
    (step : ∀ t < N, ∀ y, a (t + 1) (φ y) = a t y) : ∀ t ≤ N, ∀ x, a t (φ^[t] x) = a 0 x := by
  intro t
  induction t with
  | zero => intro _ x; rfl
  | succ t ih =>
    intro ht x
    rw [Function.iterate_succ_apply', step t (by omega), ih (by omega)]

/-- A chain whose member at time `t` reads only the holder gives a record at `t`. -/
theorem holds_of_chain {S V W : Type*} (φ : S → S) (o : S → V) (a : ℕ → S → W) (N : ℕ)
    (step : ∀ t < N, ∀ y, a (t + 1) (φ y) = a t y) (t : ℕ) (ht : t ≤ N)
    (hd : ∃ d : V → W, ∀ y, d (o y) = a t y) : HoldsRecord φ o Set.univ t (a 0) := by
  obtain ⟨d, hd⟩ := hd
  exact ⟨d, fun x _ => by rw [hd, chain_holds φ a N step t ht]⟩

/-- The holder of a path on `m + 1` sites: every site but `0`. -/
def holdP (m : ℕ) : Finset (Fin (m + 1)) := Finset.univ.erase 0

theorem holdP_card (m : ℕ) : (holdP m).card = m := by
  simp [holdP, Finset.card_erase_of_mem]

/-- Extension by zero from the holder. -/
def extP {m : ℕ} (v : ↥((holdP m : Set (Fin (m + 1)))) → Q × Q) : Fin (m + 1) → Q × Q :=
  fun i => if h : i ∈ (holdP m : Set (Fin (m + 1))) then v ⟨i, h⟩ else 0

theorem extP_apply {m : ℕ} (y : Fin (m + 1) → Q × Q) (i : Fin (m + 1)) (hi : i ≠ 0) :
    extP (holderHom (holdP m : Set (Fin (m + 1))) y) i = y i := by
  have : i ∈ (holdP m : Set (Fin (m + 1))) := by simp [holdP, hi]
  simp only [extP, dif_pos this]
  rfl

/-- The recorded quantity: the previous slot of site `0`. -/
def pRec (m : ℕ) (x : Fin (m + 1) → Q × Q) : Q := (x 0).1

/-- The target projection: site `0`. -/
def pTgt (m : ℕ) (x : Fin (m + 1) → Q × Q) : Q × Q := x 0

/-- At time `0` the holder does not determine `pRec`. -/
theorem pRec_not_held [Nontrivial Q] (m : ℕ) (φ : (Fin (m + 1) → Q × Q) → (Fin (m + 1) → Q × Q)) :
    ¬ HoldsRecord φ (holderHom (holdP m : Set (Fin (m + 1)))) Set.univ 0 (pRec m) := by
  rintro ⟨d, hd⟩
  obtain ⟨a, ha⟩ := exists_ne (0 : Q)
  have e1 := hd (Pi.single 0 (a, 0)) trivial
  have e0 := hd 0 trivial
  have hh : holderHom (holdP m : Set (Fin (m + 1))) (Pi.single 0 (a, 0)) =
      holderHom (holdP m : Set (Fin (m + 1))) 0 := by
    funext i
    obtain ⟨i, hi⟩ := i
    have hi' : i ≠ 0 := by simpa [holdP] using hi
    exact Pi.single_eq_of_ne hi' _
  simp only [Function.iterate_zero, id] at e1 e0
  rw [hh, e0] at e1
  exact ha (by simpa [pRec] using e1.symm)

theorem pRec_M3 [Nontrivial Q] (m : ℕ) : M3 Set.univ (pRec (Q := Q) m) := by
  obtain ⟨a, ha⟩ := exists_ne (0 : Q)
  exact ⟨Pi.single 0 (a, 0), trivial, 0, trivial, by simpa [pRec] using ha⟩

/-- (M1)-(M3) for `pRec` on a path, from a chain held on `[s, N]`. -/
theorem path_measures [Nontrivial Q] (m : ℕ) (φ : (Fin (m + 1) → Q × Q) → (Fin (m + 1) → Q × Q))
    (a : ℕ → (Fin (m + 1) → Q × Q) → Q) (ha0 : a 0 = pRec m) (N s : ℕ) (hs : s ≤ N)
    (step : ∀ t < N, ∀ y, a (t + 1) (φ y) = a t y)
    (hd : ∀ t, s ≤ t → t ≤ N → ∀ y, a t (extP (holderHom (holdP m : Set (Fin (m + 1))) y)) = a t y) :
    Measures φ (holderHom (holdP m : Set (Fin (m + 1)))) Set.univ (pTgt m)
      (holderHom (holdP m : Set (Fin (m + 1)))) s (N - s) (pRec m) := by
  have H : ∀ t, s ≤ t → t ≤ N → HoldsRecord φ (holderHom (holdP m : Set (Fin (m + 1)))) Set.univ t
      (pRec m) := by
    intro t h1 h2
    rw [← ha0]
    exact holds_of_chain φ _ a N step t h2 ⟨fun v => a t (extP v), hd t h1 h2⟩
  refine ⟨⟨⟨fun v => v.1, fun x _ => rfl⟩, pRec_not_held m φ, pRec_not_held m φ,
    H s le_rfl hs⟩, fun t h1 h2 => H t h1 (by omega), pRec_M3 m⟩

/-! ### The path on two, three and four sites -/

def path2 : (Fin 2 → Q) →+ (Fin 2 → Q) where
  toFun u := Matrix.vecCons (u 1) (Matrix.vecCons (u 0) Matrix.vecEmpty)
  map_zero' := by funext i; fin_cases i <;> simp
  map_add' u v := by funext i; fin_cases i <;> simp

def path3 : (Fin 3 → Q) →+ (Fin 3 → Q) where
  toFun u := Matrix.vecCons (u 1) (Matrix.vecCons (u 0 + u 2) (Matrix.vecCons (u 1) Matrix.vecEmpty))
  map_zero' := by funext i; fin_cases i <;> simp
  map_add' u v := by
    funext i
    fin_cases i
    all_goals (simp; try abel)

def path4 : (Fin 4 → Q) →+ (Fin 4 → Q) where
  toFun u := Matrix.vecCons (u 1) (Matrix.vecCons (u 0 + u 2) (Matrix.vecCons (u 1 + u 3) (Matrix.vecCons (u 2) Matrix.vecEmpty)))
  map_zero' := by funext i; fin_cases i <;> simp
  map_add' u v := by funext i; fin_cases i <;> simp <;> abel

@[simp] theorem path2_apply (u : Fin 2 → Q) : path2 u = Matrix.vecCons (u 1) (Matrix.vecCons (u 0) Matrix.vecEmpty) := rfl
@[simp] theorem path3_apply (u : Fin 3 → Q) : path3 u = Matrix.vecCons (u 1) (Matrix.vecCons (u 0 + u 2) (Matrix.vecCons (u 1) Matrix.vecEmpty)) := rfl
@[simp] theorem path4_apply (u : Fin 4 → Q) : path4 u = Matrix.vecCons (u 1) (Matrix.vecCons (u 0 + u 2) (Matrix.vecCons (u 1 + u 3) (Matrix.vecCons (u 2) Matrix.vecEmpty))) := rfl

/-- Chain for `k = 1`. -/
def ch1 (y : Fin 2 → Q × Q) : ℕ → Q
  | 0 => (y 0).1
  | 1 => (y 1).1 - (y 0).2
  | 2 => -(y 1).2
  | _ => -(y 1).1

/-- Chain for `k = 2`. -/
def ch2 (y : Fin 3 → Q × Q) : ℕ → Q
  | 0 => (y 0).1
  | 1 => (y 1).1 - (y 0).2
  | 2 => (y 2).1 - (y 1).2
  | 3 => -(y 2).2
  | 4 => -(y 2).1
  | _ => (y 2).2 - (y 1).1

/-- Chain for `k = 3`. -/
def ch3 (y : Fin 4 → Q × Q) : ℕ → Q
  | 0 => (y 0).1
  | 1 => (y 1).1 - (y 0).2
  | 2 => (y 2).1 - (y 1).2
  | 3 => (y 3).1 - (y 2).2
  | 4 => -(y 3).2
  | 5 => -(y 3).1
  | 6 => (y 3).2 - (y 2).1
  | _ => (y 2).2 - (y 1).1

/-- **SK3, `k = 1`, lower bound.** On the path `0 - 1` with holder `{1}`, `pRec` meets (M1)-(M3)
at `s = 2` with `w = 1`, over every nontrivial abelian group. -/
theorem SK3_path_k1 [Nontrivial Q] :
    Measures (leap ⇑(path2 (Q := Q))) (holderHom (holdP 1 : Set (Fin 2))) Set.univ (pTgt 1)
      (holderHom (holdP 1 : Set (Fin 2))) 2 1 (pRec 1) := by
  have := path_measures 1 (leap ⇑(path2 (Q := Q))) (fun t y => ch1 y t) rfl 3 2 (by omega)
    (by intro t ht y; interval_cases t <;> simp [ch1, leap_apply, curOf])
    (by
      intro t h1 h2 y
      have e1 := extP_apply y 1 (by decide)
      interval_cases t <;> simp only [ch1, e1])
  simpa using this

/-- **SK3, `k = 2`, lower bound (K-PATH2).** On the path `0 - 1 - 2` with holder `{1, 2}`,
`pRec` meets (M1)-(M3) at `s = 2` with `w = 3`: it is held at `t = 2, ..., 5`. -/
theorem SK3_path_k2 [Nontrivial Q] :
    Measures (leap ⇑(path3 (Q := Q))) (holderHom (holdP 2 : Set (Fin 3))) Set.univ (pTgt 2)
      (holderHom (holdP 2 : Set (Fin 3))) 2 3 (pRec 2) := by
  have := path_measures 2 (leap ⇑(path3 (Q := Q))) (fun t y => ch2 y t) rfl 5 2 (by omega)
    (by
      intro t ht y
      interval_cases t
      all_goals (simp [ch2, leap_apply, curOf]; try abel))
    (by
      intro t h1 h2 y
      have e1 := extP_apply y 1 (by decide)
      have e2 := extP_apply y 2 (by decide)
      interval_cases t <;> simp only [ch2, e1, e2])
  simpa using this

/-- **SK3, `k = 3`, lower bound.** On the path `0 - 1 - 2 - 3` with holder `{1, 2, 3}`, `pRec`
meets (M1)-(M3) at `s = 2` with `w = 5`. -/
theorem SK3_path_k3 [Nontrivial Q] :
    Measures (leap ⇑(path4 (Q := Q))) (holderHom (holdP 3 : Set (Fin 4))) Set.univ (pTgt 3)
      (holderHom (holdP 3 : Set (Fin 4))) 2 5 (pRec 3) := by
  have := path_measures 3 (leap ⇑(path4 (Q := Q))) (fun t y => ch3 y t) rfl 7 2 (by omega)
    (by intro t ht y; interval_cases t <;> simp [ch3, leap_apply, curOf] <;> abel)
    (by
      intro t h1 h2 y
      have e1 := extP_apply y 1 (by decide)
      have e2 := extP_apply y 2 (by decide)
      have e3 := extP_apply y 3 (by decide)
      interval_cases t <;> simp only [ch3, e1, e2, e3])
  simpa using this

end Paths


section Exact

open OIBridge.SecondOrderCircuit (leap curOf leap_apply)

/-- **SK3, `k = 1`, exact over `ZMod p`.** The span of the holder `{1}` on the path `0 - 1` is
`1 = 2k - 1`: attained (`SK3_path_k1`) and not exceeded (`leap_span_le_zmod`). -/
theorem SK3_exact_k1 (p : ℕ) [Fact p.Prime] {T C R : Type} [Nonempty R]
    (πT : (Fin 2 → ZMod p × ZMod p) → T) (πC : (Fin 2 → ZMod p × ZMod p) → C) (s w : ℕ)
    (f : (Fin 2 → ZMod p × ZMod p) → R)
    (h1 : M1 (leap ⇑(path2 (Q := ZMod p))) (holderHom (holdP 1 : Set (Fin 2))) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑(path2 (Q := ZMod p))) (holderHom (holdP 1 : Set (Fin 2))) Set.univ s w f) :
    w ≤ 1 := by
  have := leap_span_le_zmod p path2 (holdP 1) πT πC s w f h1 h2
  rw [holdP_card] at this
  omega

/-- **SK3, `k = 2`, exact over `ZMod p`.** Span `3 = 2k - 1`, with `SK3_path_k2`. -/
theorem SK3_exact_k2 (p : ℕ) [Fact p.Prime] {T C R : Type} [Nonempty R]
    (πT : (Fin 3 → ZMod p × ZMod p) → T) (πC : (Fin 3 → ZMod p × ZMod p) → C) (s w : ℕ)
    (f : (Fin 3 → ZMod p × ZMod p) → R)
    (h1 : M1 (leap ⇑(path3 (Q := ZMod p))) (holderHom (holdP 2 : Set (Fin 3))) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑(path3 (Q := ZMod p))) (holderHom (holdP 2 : Set (Fin 3))) Set.univ s w f) :
    w ≤ 3 := by
  have := leap_span_le_zmod p path3 (holdP 2) πT πC s w f h1 h2
  rw [holdP_card] at this
  omega

/-- **SK3, `k = 3`, exact over `ZMod p`.** Span `5 = 2k - 1`, with `SK3_path_k3`. -/
theorem SK3_exact_k3 (p : ℕ) [Fact p.Prime] {T C R : Type} [Nonempty R]
    (πT : (Fin 4 → ZMod p × ZMod p) → T) (πC : (Fin 4 → ZMod p × ZMod p) → C) (s w : ℕ)
    (f : (Fin 4 → ZMod p × ZMod p) → R)
    (h1 : M1 (leap ⇑(path4 (Q := ZMod p))) (holderHom (holdP 3 : Set (Fin 4))) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑(path4 (Q := ZMod p))) (holderHom (holdP 3 : Set (Fin 4))) Set.univ s w f) :
    w ≤ 5 := by
  have := leap_span_le_zmod p path4 (holdP 3) πT πC s w f h1 h2
  rw [holdP_card] at this
  omega

/-- **K-PATH2.** Path `0 - 1 - 2`, `q = 3`, holder `{1, 2}`: the stabilization index is `ν = 4`
(at least `4` by SK1 and the record of `SK3_path_k2`, at most `4` by the counting bound). -/
theorem control_path2_nu :
    nu (leapHom (path3 (Q := ZMod 3))) (holderHom (holdP 2 : Set (Fin 3))) = 4 := by
  have hlo := SK1 (leapHom (path3 (Q := ZMod 3))) (holderHom (holdP 2 : Set (Fin 3)))
    (leap_bijective _) (pTgt 2) (holderHom (holdP 2 : Set (Fin 3))) _ (nu_spec _ _) 2 3 (pRec 2)
    (SK3_path_k2 (Q := ZMod 3)).1 (SK3_path_k2 (Q := ZMod 3)).2.1
  have hhi := nu_le_Omega' (leapHom (path3 (Q := ZMod 3))) (holderHom (holdP 2 : Set (Fin 3)))
  have hH : Nat.card (holdP 2 : Set (Fin 3)) = 2 := by simp [holdP_card]
  have hc : Nat.card (↥(holdP 2 : Set (Fin 3)) → ZMod 3 × ZMod 3) = 3 ^ 4 := by
    rw [Nat.card_fun, Nat.card_prod, hH, Nat.card_zmod]
    norm_num
  rw [hc, ArithmeticFunction.cardFactors_apply_prime_pow Nat.prime_three] at hhi
  omega

variable {Q : Type} [AddCommGroup Q]

/-- The path `0 - 1 - 2 - 3` with sites grouped in pairs: two sites over `Q × Q`. -/
def grp : (Fin 2 → Q × Q) →+ (Fin 2 → Q × Q) where
  toFun u := Matrix.vecCons (((u 0).2, (u 0).1 + (u 1).1)) (Matrix.vecCons (((u 0).2 + (u 1).2, (u 1).1)) Matrix.vecEmpty)
  map_zero' := by funext i; fin_cases i <;> simp
  map_add' u v := by
    funext i
    fin_cases i <;> refine Prod.ext ?_ ?_ <;> simp <;> abel

@[simp] theorem grp_apply (u : Fin 2 → Q × Q) :
    grp u = Matrix.vecCons (((u 0).2, (u 0).1 + (u 1).1)) (Matrix.vecCons (((u 0).2 + (u 1).2, (u 1).1)) Matrix.vecEmpty) := rfl

/-- Chain for the grouped path. -/
def chG (y : Fin 2 → (Q × Q) × (Q × Q)) : ℕ → Q
  | 0 => (y 0).1.1
  | 1 => (y 0).1.2 - (y 0).2.1
  | 2 => (y 1).1.1 - (y 0).2.2
  | 3 => (y 1).1.2 - (y 1).2.1
  | 4 => -(y 1).2.2
  | 5 => -(y 1).1.2
  | _ => (y 1).2.2 - (y 1).1.1

/-- **SK5(b).** Over a general alphabet the onto-coupling hypothesis of the single-site bound
cannot be dropped. On two sites over `Q × Q` (`Q` nontrivial), the coupling of site `0` onto
site `1` is not onto, and the single site `1` holds a nonconstant record of site `0` at the four
times `3, ..., 6`, so its span is at least `3`, where `site_span_le_one` would give `1`. -/
theorem SK5b [Nontrivial Q] :
    ¬ Function.Surjective (fun u : Q × Q => grp (Pi.single 0 u) 1) ∧
    Measures (leap ⇑(grp (Q := Q))) (fun x => x 1) Set.univ (fun x => x 0) (fun x => x 1) 3 3
      (fun x => (x 0).1.1) := by
  obtain ⟨a, ha⟩ := exists_ne (0 : Q)
  refine ⟨fun hs => ?_, ?_⟩
  · obtain ⟨u, hu⟩ := hs (0, a)
    have := congrArg Prod.snd hu
    simp at this
    exact ha this.symm
  have step : ∀ t < 6, ∀ y, chG (leap ⇑(grp (Q := Q)) y) (t + 1) = chG y t := by
    intro t ht y
    interval_cases t <;> simp [chG, leap_apply, curOf] <;> abel
  have H : ∀ t, 3 ≤ t → t ≤ 6 →
      HoldsRecord (leap ⇑(grp (Q := Q))) (fun x => x 1) Set.univ t (fun x => (x 0).1.1) := by
    intro t h1 h2
    exact holds_of_chain (leap ⇑grp) (fun x => x 1) (fun t y => chG y t) 6 step t h2
      ⟨fun v => chG (fun _ => v) t, fun y => by interval_cases t <;> rfl⟩
  have not0 : ∀ (o : (Fin 2 → (Q × Q) × (Q × Q)) → (Q × Q) × (Q × Q)), (∀ x, o x = x 1) →
      ¬ HoldsRecord (leap ⇑(grp (Q := Q))) o Set.univ 0 (fun x => (x 0).1.1) := by
    rintro o ho ⟨d, hd⟩
    have e1 := hd (Pi.single 0 ((a, 0), (0, 0))) trivial
    have e0 := hd 0 trivial
    simp only [Function.iterate_zero, id, ho] at e1 e0
    have hz : (Pi.single 0 ((a, 0), (0, 0)) : Fin 2 → (Q × Q) × (Q × Q)) 1 =
        (0 : Fin 2 → (Q × Q) × (Q × Q)) 1 := by simp
    rw [hz, e0] at e1
    simp at e1
    exact ha e1.symm
  refine ⟨⟨⟨fun v => v.1.1, fun x _ => rfl⟩, not0 _ (fun _ => rfl), not0 _ (fun _ => rfl),
    H 3 le_rfl (by omega)⟩, fun t h1 h2 => H t h1 (by omega), ?_⟩
  exact ⟨Pi.single 0 ((a, 0), (0, 0)), trivial, 0, trivial, by simpa using ha⟩

/-- **SK5(b), exact span over `(ZMod 3)²`.** The span of site `1` is exactly `3`: at least `3` by
`SK5b`, and at most `2 k Ω |Q × Q| - 1 = 3` by `leap_span_le` (`k = 1`, `|Q × Q| = 9`). -/
theorem SK5b_exact {T C R : Type} [Nonempty R]
    (πT : (Fin 2 → (ZMod 3 × ZMod 3) × (ZMod 3 × ZMod 3)) → T)
    (πC : (Fin 2 → (ZMod 3 × ZMod 3) × (ZMod 3 × ZMod 3)) → C) (s w : ℕ)
    (f : (Fin 2 → (ZMod 3 × ZMod 3) × (ZMod 3 × ZMod 3)) → R)
    (h1 : M1 (leap ⇑(grp (Q := ZMod 3))) (fun x => x 1) Set.univ πT πC s f)
    (h2 : M2 (leap ⇑(grp (Q := ZMod 3))) (fun x => x 1) Set.univ s w f) : w ≤ 3 := by
  have hs : ((({1} : Finset (Fin 2))) : Set (Fin 2)) = {1} := Finset.coe_singleton 1
  have tr : ∀ t, HoldsRecord (leap ⇑(grp (Q := ZMod 3))) (fun x => x 1) Set.univ t f ↔
      HoldsRecord (leap ⇑(grp (Q := ZMod 3)))
        (holderHom ((({1} : Finset (Fin 2))) : Set (Fin 2))) Set.univ t f := by
    intro t; rw [hs]; exact holds_site_iff _ 1 t f _
  have := leap_span_le grp {1} πT πC s w f
    ⟨h1.1, fun H => h1.2.1 ((tr 0).2 H), h1.2.2.1, (tr s).1 h1.2.2.2⟩
    (fun t a b => (tr t).1 (h2 t a b))
  have h9 : Nat.card (ZMod 3 × ZMod 3) = 3 ^ 2 := by rw [Nat.card_prod, Nat.card_zmod]; norm_num
  rw [h9, ArithmeticFunction.cardFactors_apply_prime_pow Nat.prime_three] at this
  simp at this
  omega

end Exact

end SpanK

#print axioms SpanK.G_stab
#print axioms SpanK.holds_forever
#print axioms SpanK.SK1
#print axioms SpanK.nu_le_Omega
#print axioms SpanK.span_le_Omega
#print axioms SpanK.leap_span_le
#print axioms SpanK.leap_span_le_zmod
#print axioms SpanK.holder_three_core
#print axioms SpanK.holder_span_le_one
#print axioms SpanK.holder_decoupled_not_M1
#print axioms SpanK.control_k1_ring
#print axioms SpanK.decoupled_not_M1
#print axioms SpanK.site_span_le_one_zmod
#print axioms SpanK.SK3_path_k1
#print axioms SpanK.SK3_path_k2
#print axioms SpanK.SK3_path_k3
#print axioms SpanK.SK3_exact_k1
#print axioms SpanK.SK3_exact_k2
#print axioms SpanK.SK3_exact_k3
#print axioms SpanK.control_path2_nu
#print axioms SpanK.SK5b
#print axioms SpanK.SK5b_exact
