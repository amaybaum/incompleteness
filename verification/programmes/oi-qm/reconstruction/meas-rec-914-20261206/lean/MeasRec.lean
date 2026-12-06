import ObsFoundRecord

/-!
# MEAS-REC: recorded measurement as the capabilities (M1)-(M3)

Definitions of (M1) acquisition, (M2(w)) retention by the same holder over `[s, s + w]` and (M3)
distinguishing two conditions, on top of `HoldsRecord` from `ObsFoundRecord`; the additive window
characterization (T1); the single-site retention bound and its sharpness and hypotheses (T5); the
native half-turn existence results (T4); the readiness trade-off (T3); copying sufficient and not
necessary (T2); and the controls of the plan, checked by `decide` on small explicit systems.
-/

namespace MeasRec

open ObsFound

section Defs

variable {S V T C Q : Type*}

/-- (M1) acquisition by interaction. -/
def M1 (φ : S → S) (o : S → V) (P : Set S) (πT : S → T) (πC : S → C) (s : ℕ) (f : S → Q) :
    Prop :=
  (∃ g : T → Q, ∀ x ∈ P, f x = g (πT x)) ∧ ¬ HoldsRecord φ o P 0 f ∧
    ¬ HoldsRecord φ πC P 0 f ∧ HoldsRecord φ o P s f

/-- (M2(w)) retention by the same holder over `[s, s + w]`. -/
def M2 (φ : S → S) (o : S → V) (P : Set S) (s w : ℕ) (f : S → Q) : Prop :=
  ∀ t, s ≤ t → t ≤ s + w → HoldsRecord φ o P t f

/-- (M3) the record distinguishes two conditions. -/
def M3 (P : Set S) (f : S → Q) : Prop := ∃ x ∈ P, ∃ y ∈ P, f x ≠ f y

/-- (M1)-(M3) with retention window `w`. -/
def Measures (φ : S → S) (o : S → V) (P : Set S) (πT : S → T) (πC : S → C) (s w : ℕ)
    (f : S → Q) : Prop :=
  M1 φ o P πT πC s f ∧ M2 φ o P s w f ∧ M3 P f

/-- The named strengthening of (M1): every time-0 fibre of the holder meets every value of `f`. -/
def NoPrior (o : S → V) (P : Set S) (f : S → Q) : Prop :=
  ∀ x ∈ P, ∀ y ∈ P, ∃ z ∈ P, o z = o x ∧ f z = f y

/-- `HoldsRecord` as a pairwise condition (decidable on finite carriers). -/
theorem holdsRecord_iff_pairs [Nonempty Q] (φ : S → S) (o : S → V) (P : Set S) (t : ℕ)
    (f : S → Q) :
    HoldsRecord φ o P t f ↔ ∀ x ∈ P, ∀ y ∈ P, o (φ^[t] x) = o (φ^[t] y) → f x = f y := by
  classical
  constructor
  · rintro ⟨d, hd⟩ x hx y hy hxy
    rw [← hd x hx, ← hd y hy, hxy]
  · intro h
    refine ⟨fun v => if hv : ∃ x ∈ P, o (φ^[t] x) = v then f hv.choose
      else Classical.arbitrary Q, fun x hx => ?_⟩
    have hv : ∃ y ∈ P, o (φ^[t] y) = o (φ^[t] x) := ⟨x, hx, rfl⟩
    simp only [dif_pos hv]
    exact h _ hv.choose_spec.1 _ hx hv.choose_spec.2

/-- A record at time `0` by a coordinate that determines `f` on `P` rules out (M1). -/
theorem not_M1_of_determined (φ : S → S) (o : S → V) (P : Set S) (πT : S → T) (πC : S → C)
    (s : ℕ) (f : S → Q) (h : ∃ g : V → Q, ∀ x ∈ P, f x = g (o x)) :
    ¬ M1 φ o P πT πC s f := by
  rintro ⟨-, h0, -, -⟩
  obtain ⟨g, hg⟩ := h
  exact h0 ⟨g, fun x hx => (hg x hx).symm⟩

/-- **derived_stats.** The decoded law is the pushforward of every law on `P` under `f`. -/
theorem derived_stats {R : Type*} [AddCommMonoid R] [DecidableEq Q] (φ : S → S) (o : S → V)
    (P : Finset S) (s : ℕ) (f : S → Q) (d : V → Q)
    (hd : ∀ x ∈ P, d (o (φ^[s] x)) = f x) (μ : S → R) (c : Q) :
    ∑ x ∈ P.filter (fun x => d (o (φ^[s] x)) = c), μ x = ∑ x ∈ P.filter (fun x => f x = c), μ x :=
  Finset.sum_congr (Finset.filter_congr fun x hx => by rw [hd x hx]) fun _ _ => rfl

end Defs

section Window

variable {A : Type*} [AddCommGroup A]

/-- The translations leaving `f` unchanged. -/
def stab {R : Type*} (f : A → R) : AddSubgroup A where
  carrier := {d | ∀ a, f (a + d) = f a}
  zero_mem' := fun a => by simp
  add_mem' := by
    intro x y hx hy a
    simp only [Set.mem_ofPred_eq] at hx hy ⊢
    rw [← add_assoc, hy, hx]
  neg_mem' := by
    intro x hx a
    simp only [Set.mem_ofPred_eq] at hx ⊢
    rw [← hx (a + -x), neg_add_cancel_right]

theorem const_cosets_iff_le_stab {R : Type*} (K : AddSubgroup A) (f : A → R) :
    (∀ a a', a - a' ∈ K → f a = f a') ↔ K ≤ stab f := by
  constructor
  · intro h d hd a
    exact h _ _ (by simpa using hd)
  · intro h a a' ha
    have := h ha a'
    rwa [add_sub_cancel] at this

/-- Constancy on the cosets of every member of a family is constancy on the cosets of its join. -/
theorem const_iSup_iff {R ι : Type*} (K : ι → AddSubgroup A) (I : Set ι) (f : A → R) :
    (∀ i ∈ I, ∀ a a', a - a' ∈ K i → f a = f a') ↔
      ∀ a a', a - a' ∈ (⨆ i ∈ I, K i) → f a = f a' := by
  simp only [const_cosets_iff_le_stab, iSup_le_iff]

end Window

section T1

universe uA

variable {V E : Type*} {A : Type uA} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

/-- The preparation: holder in `r + VH`, target free, environment in `e₀ + EH`. `VH = ⊤` is a
free holder and `VH = ⊥` a ready one; `EH = ⊤` a free environment and `EH = ⊥` an arranged one. -/
def prepSet (r : V) (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E) : Set (V × (A × E)) :=
  {x | x.1 - r ∈ VH ∧ x.2.2 - e₀ ∈ EH}

/-- The record kernel at time `t`: `{a | M_t a ∈ B_t VH + N_t EH}`. -/
def recKer (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (VH : AddSubgroup V)
    (EH : AddSubgroup E) : AddSubgroup A :=
  (VH.map (linB φ t) ⊔ EH.map (linN φ t)).comap (linM φ t)

theorem holder_split (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (v : V) (a : A) (e : E) :
    ((⇑φ)^[t] (v, (a, e))).1 = linM φ t a + (linB φ t v + linN φ t e) := by
  rw [lin_split, Prod.fst_add, Prod.fst_add]
  change linB φ t v + linM φ t a + linN φ t e = _
  abel

/-- The record at one time: `HoldsRecord` for `f` of the target iff `f` is constant on the cosets
of `recKer`. -/
theorem holds_iff_recKer {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V)
    (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E) (f : A → R) :
    HoldsRecord (⇑φ) Prod.fst (prepSet r VH e₀ EH) t (fun x => f x.2.1) ↔
      ∀ a a', a - a' ∈ recKer φ t VH EH → f a = f a' := by
  set W := VH.map (linB φ t) ⊔ EH.map (linN φ t) with hW
  set c := linB φ t r + linN φ t e₀
  have key := lin_rec (linM φ t) W.subtype c f
  rw [AddSubgroup.range_subtype] at key
  unfold recKer
  rw [← hW]
  simp only [AddSubgroup.mem_comap]
  rw [← key]
  constructor
  · rintro ⟨d, hd⟩
    refine ⟨d, fun a ⟨w, hw⟩ => ?_⟩
    obtain ⟨y, hy, z, hz, hyz⟩ := AddSubgroup.mem_sup.1 hw
    obtain ⟨v', hv', rfl⟩ := AddSubgroup.mem_map.1 hy
    obtain ⟨e', he', rfl⟩ := AddSubgroup.mem_map.1 hz
    have hmem : ((r + v', (a, e₀ + e')) : V × (A × E)) ∈ prepSet r VH e₀ EH := by
      refine ⟨?_, ?_⟩ <;> simpa
    have := hd _ hmem
    rw [holder_split, map_add, map_add] at this
    have heq : linM φ t a + W.subtype ⟨w, hw⟩ + c =
        linM φ t a + (linB φ t r + linB φ t v' + (linN φ t e₀ + linN φ t e')) := by
      simp only [AddSubgroup.coe_subtype, c]
      rw [← hyz]
      abel
    rw [heq]
    exact this
  · rintro ⟨d, hd⟩
    refine ⟨d, fun x hx => ?_⟩
    obtain ⟨v, a, e⟩ := x
    obtain ⟨hv, he⟩ := hx
    have hw : linB φ t (v - r) + linN φ t (e - e₀) ∈ W :=
      AddSubgroup.add_mem_sup (AddSubgroup.mem_map_of_mem _ hv) (AddSubgroup.mem_map_of_mem _ he)
    have := hd a ⟨_, hw⟩
    show d ((⇑φ)^[t] (v, (a, e))).1 = f a
    rw [holder_split, ← this]
    congr 1
    simp only [AddSubgroup.coe_subtype, map_sub, c]
    abel

/-- **T1 (window).** The holder records `f` of the target at every time of `[s, s + w]` iff `f`
is constant on the cosets of the join of the record kernels over the window. -/
theorem window_iff {R : Type*} (φ : AddMonoid.End (V × (A × E))) (s w : ℕ) (r : V)
    (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E) (f : A → R) :
    M2 (⇑φ) Prod.fst (prepSet r VH e₀ EH) s w (fun x => f x.2.1) ↔
      ∀ a a', a - a' ∈ (⨆ t ∈ Set.Icc s (s + w), recKer φ t VH EH) → f a = f a' := by
  rw [← const_iSup_iff]
  unfold M2
  simp only [holds_iff_recKer, Set.mem_Icc]
  constructor
  · intro h t ht; exact h t ht.1 ht.2
  · intro h t h1 h2; exact h t ⟨h1, h2⟩

omit [AddCommGroup A] in
/-- On `prepSet`, the target is independent of the rest: a function of the target that some
function of holder and environment (or of the holder alone) determines is constant. -/
theorem indep_target {R X : Type*} (r : V) (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E)
    (f : A → R) (π : V × (A × E) → X) (hπ : ∀ v a a' e, π (v, (a, e)) = π (v, (a', e)))
    (h : ∃ g : X → R, ∀ x ∈ prepSet r VH e₀ EH, g (π x) = f x.2.1) (a a' : A) : f a = f a' := by
  obtain ⟨g, hg⟩ := h
  have hm : ∀ b : A, ((r, (b, e₀)) : V × (A × E)) ∈ prepSet r VH e₀ EH := fun b =>
    ⟨by simp, by simp⟩
  rw [← hg _ (hm a), ← hg _ (hm a'), hπ r a a' e₀]

/-- **T1 (characterization).** For an additive dynamics, a free target, a holder in `r + VH` and
an environment in `e₀ + EH`, (M1)-(M3) with window `w` hold for `f` of the target iff `f` is
nonconstant and constant on the cosets of the join of the record kernels over `[s, s + w]`. -/
theorem T1_measures_iff {R : Type*} (φ : AddMonoid.End (V × (A × E))) (s w : ℕ) (r : V)
    (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E) (f : A → R) :
    Measures (⇑φ) Prod.fst (prepSet r VH e₀ EH) (fun x => x.2.1) (fun x => (x.1, x.2.2)) s w
        (fun x => f x.2.1) ↔
      (∃ a a', f a ≠ f a') ∧
        ∀ a a', a - a' ∈ (⨆ t ∈ Set.Icc s (s + w), recKer φ t VH EH) → f a = f a' := by
  have hm : ∀ b : A, ((r, (b, e₀)) : V × (A × E)) ∈ prepSet r VH e₀ EH := fun b =>
    ⟨by simp, by simp⟩
  constructor
  · rintro ⟨⟨-, -, -, -⟩, h2, x, -, y, -, hxy⟩
    exact ⟨⟨x.2.1, y.2.1, hxy⟩, (window_iff φ s w r VH e₀ EH f).1 h2⟩
  · rintro ⟨⟨a, a', haa⟩, hw⟩
    have h2 := (window_iff φ s w r VH e₀ EH f).2 hw
    refine ⟨⟨⟨f, fun _ _ => rfl⟩, ?_, ?_, h2 s le_rfl (Nat.le_add_right s w)⟩, h2,
      _, hm a, _, hm a', haa⟩
    · rintro ⟨d, hd⟩
      exact haa (indep_target r VH e₀ EH f (fun x => x.1) (fun _ _ _ _ => rfl)
        ⟨d, fun x hx => hd x hx⟩ a a')
    · rintro ⟨d, hd⟩
      exact haa (indep_target r VH e₀ EH f (fun x => (x.1, x.2.2)) (fun _ _ _ _ => rfl)
        ⟨d, fun x hx => hd x hx⟩ a a')

/-- **T1 (realizability).** Some `f` of the target meets (M1)-(M3) with window `w` iff the join
of the record kernels over the window is proper. -/
theorem T1_exists_iff (φ : AddMonoid.End (V × (A × E))) (s w : ℕ) (r : V)
    (VH : AddSubgroup V) (e₀ : E) (EH : AddSubgroup E) :
    (∃ (R : Type uA) (f : A → R), Measures (⇑φ) Prod.fst (prepSet r VH e₀ EH) (fun x => x.2.1)
        (fun x => (x.1, x.2.2)) s w (fun x => f x.2.1)) ↔
      (⨆ t ∈ Set.Icc s (s + w), recKer φ t VH EH) ≠ ⊤ := by
  set J := ⨆ t ∈ Set.Icc s (s + w), recKer φ t VH EH
  constructor
  · rintro ⟨R, f, hf⟩ hJ
    obtain ⟨⟨a, a', haa⟩, hc⟩ := (T1_measures_iff φ s w r VH e₀ EH f).1 hf
    exact haa (hc a a' (by
      rw [show (⨆ t ∈ Set.Icc s (s + w), recKer φ t VH EH) = ⊤ from hJ]
      exact AddSubgroup.mem_top _))
  · intro hJ
    obtain ⟨a, ha⟩ : ∃ a, a ∉ J := by
      by_contra hc
      push Not at hc
      exact hJ (eq_top_iff.2 fun x _ => hc x)
    refine ⟨A ⧸ J, QuotientAddGroup.mk, (T1_measures_iff φ s w r VH e₀ EH _).2
      ⟨⟨a, 0, fun h => ha ?_⟩, fun x y hxy => ?_⟩⟩
    · have := (QuotientAddGroup.eq_iff_sub_mem).1 h
      simpa using this
    · exact (QuotientAddGroup.eq_iff_sub_mem).2 hxy

end T1

section T5

open OIBridge.SecondOrderCircuit (leap curOf leapEquiv leapEquiv_apply)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

/-- The three-time core. Over a free state, a function `g` that the pair at site `h` determines
now, one step later and two steps later is constant, when the coupling of `h` to another site
`j` is onto. -/
theorem site_three_core {R : Type*} (F : (ι → Q) →+ (ι → Q)) (h j : ι) (hj : j ≠ h)
    (hsurj : Function.Surjective fun u : Q => F (Pi.single j u) h) (g : (ι → Q × Q) → R)
    (h0 : ∀ y y', y h = y' h → g y = g y')
    (h1 : ∀ y y', leap ⇑F y h = leap ⇑F y' h → g y = g y')
    (h2 : ∀ y y', leap ⇑F (leap ⇑F y) h = leap ⇑F (leap ⇑F y') h → g y = g y')
    (y y' : ι → Q × Q) : g y = g y' := by
  have hL : ∀ z w : ι → Q × Q, leap ⇑F (z + w) = leap ⇑F z + leap ⇑F w := fun z w =>
    (leapHom F).map_add z w
  have hjh : ∀ v : Q × Q, (Pi.single j v : ι → Q × Q) h = 0 := fun v => by rw [Pi.single_eq_of_ne hj.symm]
  have hjhQ : ∀ v : Q, (Pi.single j v : ι → Q) h = 0 := fun v => by rw [Pi.single_eq_of_ne hj.symm]
  have curS : ∀ (i : ι) (v : Q × Q), curOf (Pi.single i v : ι → Q × Q) = Pi.single i v.2 := by
    intro i v; funext k
    by_cases hk : k = i
    · subst hk; simp [curOf]
    · simp [curOf, Pi.single_eq_of_ne hk]
  set δ := (y' h).2 - (y h).2
  set π := (y' h).1 - (y h).1
  set α := F (Pi.single h δ) h
  obtain ⟨β, hβ⟩ := hsurj (F (F (Pi.single h δ)) h - F (Pi.single h α) h - δ)
  obtain ⟨γ, hγ⟩ := hsurj (π - α)
  change F (Pi.single j β) h = _ at hβ
  change F (Pi.single j γ) h = _ at hγ
  set z₂ : ι → Q × Q := Pi.single h (α, δ) + Pi.single j (β, 0)
  set z₁ : ι → Q × Q := Pi.single h (π - α, 0) + Pi.single j (0, γ)
  set z₀ : ι → Q × Q := y' - y - z₂ - z₁
  have cz₂ : curOf z₂ = Pi.single h δ := by
    funext k
    change (z₂ k).2 = _
    simp only [z₂, Pi.add_apply, Prod.snd_add]
    by_cases hk : k = h
    · subst hk; simp [Pi.single_eq_of_ne hj.symm]
    · rw [Pi.single_eq_of_ne hk, Pi.single_eq_of_ne hk]
      by_cases hk' : k = j
      · subst hk'; simp
      · simp [Pi.single_eq_of_ne hk']
  have cz₁ : curOf z₁ = Pi.single j γ := by
    funext k
    change (z₁ k).2 = _
    simp only [z₁, Pi.add_apply, Prod.snd_add]
    by_cases hk : k = j
    · subst hk; simp [Pi.single_eq_of_ne hj]
    · rw [Pi.single_eq_of_ne hk, Pi.single_eq_of_ne hk]
      by_cases hk' : k = h
      · subst hk'; simp
      · simp [Pi.single_eq_of_ne hk']
  have pz₂ : ∀ k, (z₂ k).1 = (Pi.single h α : ι → Q) k + (Pi.single j β : ι → Q) k := by
    intro k
    simp only [z₂, Pi.add_apply, Prod.fst_add]
    by_cases hk : k = h
    · subst hk; simp [Pi.single_eq_of_ne hj.symm]
    · rw [Pi.single_eq_of_ne hk, Pi.single_eq_of_ne hk]
      by_cases hk' : k = j
      · subst hk'; simp
      · simp [Pi.single_eq_of_ne hk']
  have z₂h : z₂ h = (α, δ) := by simp [z₂, hjh]
  have z₁h : z₁ h = (π - α, 0) := by simp [z₁, hjh]
  -- leap^2 z₂ vanishes at h
  have L2 : leap ⇑F (leap ⇑F z₂) h = 0 := by
    have c1 : curOf (leap ⇑F z₂) = F (curOf z₂) - fun k => (z₂ k).1 := by
      funext k; simp [curOf, OIBridge.SecondOrderCircuit.leap_apply]
    have hp : (fun k => (z₂ k).1) = (Pi.single h α : ι → Q) + Pi.single j β := by
      funext k; exact pz₂ k
    rw [OIBridge.SecondOrderCircuit.leap_apply, c1, hp, cz₂]
    simp only [OIBridge.SecondOrderCircuit.leap_apply, z₂h, cz₂, map_sub, map_add,
      Pi.sub_apply, Pi.add_apply]
    refine Prod.ext ?_ ?_
    · simp [α]
    · simp only [Prod.snd_zero]
      rw [hβ]
      abel
  have L1 : leap ⇑F z₁ h = 0 := by
    rw [OIBridge.SecondOrderCircuit.leap_apply, z₁h, cz₁, hγ]
    simp
  have Z0 : z₀ h = 0 := by
    simp only [z₀, Pi.sub_apply, z₂h, z₁h]
    refine Prod.ext ?_ ?_ <;> simp [π, δ]
  have e : y' = y + z₂ + z₁ + z₀ := by simp [z₀]
  calc g y = g (y + z₂) := h2 _ _ (by rw [hL y z₂, hL (leap ⇑F y), Pi.add_apply, L2, add_zero])
    _ = g (y + z₂ + z₁) := h1 _ _ (by rw [hL (y + z₂) z₁, Pi.add_apply, L1, add_zero])
    _ = g (y + z₂ + z₁ + z₀) := h0 _ _ (by
        show _ = (y + z₂ + z₁) h + z₀ h
        rw [Z0, add_zero])
    _ = g y' := by rw [← e]

/-- **T5 (single site).** For an additive second-order update and every initial state free, a
single-site holder whose site is coupled onto by another site holds no nonconstant record at three
consecutive times: its retention span is at most `1`. -/
theorem site_span_le_one {R : Type*} [Nonempty R] (F : (ι → Q) →+ (ι → Q)) (h j : ι) (hj : j ≠ h)
    (hsurj : Function.Surjective fun u : Q => F (Pi.single j u) h) (s : ℕ)
    (f : (ι → Q × Q) → R)
    (H0 : HoldsRecord (leap ⇑F) (fun x => x h) Set.univ s f)
    (H1 : HoldsRecord (leap ⇑F) (fun x => x h) Set.univ (s + 1) f)
    (H2 : HoldsRecord (leap ⇑F) (fun x => x h) Set.univ (s + 2) f) (x x' : ι → Q × Q) :
    f x = f x' := by
  set E : Equiv.Perm (ι → Q × Q) := leapEquiv ⇑F ^ s
  have hE : ∀ z, (leap ⇑F)^[s] z = E z := by
    intro z
    simp only [E, Equiv.Perm.coe_pow]
    congr 1
  have key : ∀ k (z : ι → Q × Q), (leap ⇑F)^[s + k] (E.symm z) = (leap ⇑F)^[k] z := by
    intro k z
    rw [add_comm, Function.iterate_add_apply, hE, Equiv.apply_symm_apply]
  have gen : ∀ k, HoldsRecord (leap ⇑F) (fun x => x h) Set.univ (s + k) f →
      ∀ z z', ((leap ⇑F)^[k] z) h = ((leap ⇑F)^[k] z') h → f (E.symm z) = f (E.symm z') := by
    intro k Hk z z' hzz
    obtain ⟨d, hd⟩ := Hk
    rw [← hd _ trivial, ← hd _ trivial, key, key]
    exact congrArg d hzz
  have c := site_three_core F h j hj hsurj (fun z => f (E.symm z))
    (fun z z' hz => gen 0 (by simpa using H0) z z' hz)
    (fun z z' hz => gen 1 H1 z z' hz)
    (fun z z' hz => gen 2 H2 z z' (by simpa using hz)) (E x) (E x')
  simpa using c

/-- The same bound as a statement about (M2): no nonconstant record has span `2`. -/
theorem site_not_M2_two {R : Type*} [Nonempty R] (F : (ι → Q) →+ (ι → Q)) (h j : ι) (hj : j ≠ h)
    (hsurj : Function.Surjective fun u : Q => F (Pi.single j u) h) (s : ℕ)
    (f : (ι → Q × Q) → R) (hf : M3 Set.univ f) :
    ¬ M2 (leap ⇑F) (fun x => x h) Set.univ s 2 f := by
  intro hM
  obtain ⟨x, -, x', -, hne⟩ := hf
  exact hne (site_span_le_one F h j hj hsurj s f (hM s le_rfl (by omega))
    (hM (s + 1) (by omega) (by omega)) (hM (s + 2) (by omega) le_rfl) x x')

end T5

section Ring

open OIBridge.SecondOrderCircuit (leap curOf)

/-- On the native ring with `L ≥ 3`, the site `h + 1` is coupled onto `h`. -/
theorem ring_coupling_onto (L q : ℕ) [NeZero L] (hL : 3 ≤ L) (h : Fin 1 → ZMod L) :
    Function.Surjective fun u : ZMod q =>
      waveHom 1 L q 1 (Pi.single (h + fun _ => 1) u) h := by
  intro u
  refine ⟨u, ?_⟩
  have hne : (h + fun _ => (-1 : ZMod L)) ≠ h + fun _ => 1 := by
    intro e
    have e0 := congrFun e 0
    simp only [Pi.add_apply, add_right_inj] at e0
    have : ((2 : ℕ) : ZMod L) = 0 := by
      have : (1 : ZMod L) - (-1) = 0 := by rw [e0, sub_self]
      rw [show (1 : ZMod L) - (-1) = ((2 : ℕ) : ZMod L) by push_cast; ring] at this
      exact this
    have := Nat.le_of_dvd two_pos ((ZMod.natCast_eq_zero_iff 2 L).1 this)
    omega
  show waveHom 1 L q 1 _ h = u
  rw [waveHom_one_val, Pi.single_eq_same, Pi.single_eq_of_ne hne, add_zero]

theorem ring_neighbour_ne (L : ℕ) [NeZero L] (hL : 3 ≤ L) (h : Fin 1 → ZMod L) :
    (h + fun _ => (1 : ZMod L)) ≠ h := by
  have := ring_ne_add L 1 one_pos (by omega) h
  simpa using this

/-- **T5 on the native ring.** For `leap (waveHom 1 L q 1)` with `L ≥ 3` and every site free, no
single-site holder holds a nonconstant record at three consecutive times. -/
theorem ring_site_span_le_one {R : Type*} [Nonempty R] (L q : ℕ) [NeZero L] (hL : 3 ≤ L)
    (h : Fin 1 → ZMod L) (s : ℕ) (f : ((Fin 1 → ZMod L) → ZMod q × ZMod q) → R)
    (hf : M3 Set.univ f) :
    ¬ M2 (leap ⇑(waveHom 1 L q 1)) (fun x => x h) Set.univ s 2 f :=
  site_not_M2_two (waveHom 1 L q 1) h _ (ring_neighbour_ne L hL h) (ring_coupling_onto L q hL h)
    s f hf

end Ring

section Free

/-- Over a free state, a nonconstant function of a projection of the target sites is determined by
no observable that ignores the target sites. -/
theorem free_not_determined {ι X Y R W : Type*} [Zero X] (T : Set ι) [DecidablePred (· ∈ T)]
    (π : X → Y) (σ : Y → X) (hσ : ∀ y, π (σ y) = y) (g : (T → Y) → R)
    (hg : ∃ u u', g u ≠ g u') (ρ : (ι → X) → W)
    (hρ : ∀ x x', (∀ k, k ∉ T → x k = x' k) → ρ x = ρ x') :
    ¬ ∃ d : W → R, ∀ x : ι → X, d (ρ x) = g (fun k : T => π (x k)) := by
  rintro ⟨d, hd⟩
  obtain ⟨u, u', hne⟩ := hg
  let ext : (T → Y) → ι → X := fun v k => if hk : k ∈ T then σ (v ⟨k, hk⟩) else 0
  have hext : ∀ v, (fun k : T => π (ext v k)) = v := by
    intro v; funext k; simp [ext, k.2, hσ]
  have hsame : ρ (ext u) = ρ (ext u') := hρ _ _ fun k hk => by simp [ext, hk]
  apply hne
  rw [← hext u, ← hext u', ← hd, ← hd, hsame]

end Free

section T4

open OIBridge.SecondOrderCircuit (leap curOf)

variable (L q : ℕ) [NeZero L]

/-- The half-turn translation. -/
def half : Fin 1 → ZMod L := fun _ => ((L / 2 : ℕ) : ZMod L)

/-- The update `leap (waveHom 1 L q 1)` on the ring. -/
abbrev ringφ : ((Fin 1 → ZMod L) → ZMod q × ZMod q) → ((Fin 1 → ZMod L) → ZMod q × ZMod q) :=
  leap ⇑(waveHom 1 L q 1)

variable {L q}

omit [NeZero L] in
theorem mem_shift (T : Finset (Fin 1 → ZMod L)) (k : T) :
    (k : Fin 1 → ZMod L) + half L ∈ T.image (· + half L) :=
  Finset.mem_image_of_mem _ k.2

omit [NeZero L] in
/-- The holder region `T + L/2` holds, at a time `t`, the slot `π` of `T` whenever every site
`m` carries at `t` the slot `π` of `m + L/2` in its slot `π'`. -/
theorem holds_of_shift (hL : Even L) (T : Finset (Fin 1 → ZMod L)) {Y R : Type*}
    (g : (T → Y) → R) (π π' : ZMod q × ZMod q → Y) (t : ℕ)
    (h : ∀ x m, π' ((ringφ L q)^[t] x m) = π (x (m + half L))) :
    HoldsRecord (ringφ L q) (fun x (i : T.image (· + half L)) => x i) Set.univ t
      (fun x => g (fun k : T => π (x k))) := by
  refine ⟨fun v => g (fun k : T => π' (v ⟨_, mem_shift T k⟩)), fun x _ => ?_⟩
  simp only [h]
  congr 1
  funext k
  rw [show (k : Fin 1 → ZMod L) + half L + half L = k from ring_half_half L hL k]

omit [NeZero L] in
/-- At time `0`, neither the region `T + L/2` nor the complement of `T` determines a nonconstant
function of a slot projection of `T`, when `T` and `T + L/2` are disjoint. -/
theorem shift_time0 (T : Finset (Fin 1 → ZMod L))
    (hT : Disjoint T (T.image (· + half L))) {Y R : Type*} (π : ZMod q × ZMod q → Y)
    (σ : Y → ZMod q × ZMod q) (hσ : ∀ y, π (σ y) = y) (g : (T → Y) → R)
    (hg : ∃ u u', g u ≠ g u') :
    ¬ HoldsRecord (ringφ L q) (fun x (i : T.image (· + half L)) => x i) Set.univ 0
        (fun x => g (fun k : T => π (x k))) ∧
      ¬ HoldsRecord (ringφ L q) (fun x (i : {k // k ∉ T}) => x i) Set.univ 0
        (fun x => g (fun k : T => π (x k))) := by
  classical
  constructor
  · rintro ⟨d, hd⟩
    refine free_not_determined (T : Set (Fin 1 → ZMod L)) π σ hσ g hg
      (fun x (i : T.image (· + half L)) => x i) (fun x x' hx => ?_) ⟨d, fun x => hd x trivial⟩
    funext i
    exact hx i fun hi => Finset.disjoint_left.1 hT hi i.2
  · rintro ⟨d, hd⟩
    exact free_not_determined (T : Set (Fin 1 → ZMod L)) π σ hσ g hg
      (fun x (i : {k // k ∉ T}) => x i) (fun x x' hx => funext fun i => hx i i.2)
      ⟨d, fun x => hd x trivial⟩

theorem half_turn_pos (hL : Even L) (hq : Odd q) : 1 ≤ q * L / 2 := by
  obtain ⟨H, hH⟩ := hL
  obtain ⟨r, hr⟩ := hq
  have : 0 < H := by have := NeZero.ne L; omega
  rw [hH, show q * (H + H) = 2 * (q * H) by ring, Nat.mul_div_cancel_left _ two_pos]
  exact Nat.mul_pos (by omega) this

/-- **T4 (pairs).** On `leap (waveHom 1 L q 1)`, `L` even, `q` odd, every site free: for every
region `T` disjoint from `T + L/2` and every nonconstant `f` of `T`'s initial pairs, the region
`T + L/2` meets (M1)-(M3) at `s = qL/2` with window `0`, and no site outside it records `f`. -/
theorem T4_pairs (hL : Even L) (hq : Odd q) (T : Finset (Fin 1 → ZMod L))
    (hT : Disjoint T (T.image (· + half L))) {R : Type*} (g : (T → ZMod q × ZMod q) → R)
    (hg : ∃ u u', g u ≠ g u') :
    Measures (ringφ L q) (fun x (i : T.image (· + half L)) => x i) Set.univ
        (fun x (k : T) => x k) (fun x (i : {k // k ∉ T}) => x i) (q * L / 2) 0
        (fun x => g (fun k : T => x k)) ∧
      ¬ HoldsRecord (ringφ L q) (fun x (i : {i // i ∉ T.image (· + half L)}) => x i) Set.univ
        (q * L / 2) (fun x => g (fun k : T => x k)) := by
  classical
  have hs : ∀ x m, ((ringφ L q)^[q * L / 2] x m) = x (m + half L) :=
    fun x m => ring_half_turn L q hL hq x m
  have H := holds_of_shift hL T g id id (q * L / 2) (fun x m => hs x m)
  obtain ⟨h0, hc0⟩ := shift_time0 T hT id id (fun _ => rfl) g hg
  obtain ⟨u, u', hne⟩ := hg
  refine ⟨⟨⟨⟨g, fun _ _ => rfl⟩, h0, hc0, H⟩, fun t h1 h2 => ?_, ?_⟩, ?_⟩
  · rw [show t = q * L / 2 by omega]; exact H
  · let ext : (T → ZMod q × ZMod q) → (Fin 1 → ZMod L) → ZMod q × ZMod q :=
      fun v k => if hk : k ∈ T then v ⟨k, hk⟩ else 0
    have hext : ∀ v, (fun k : T => ext v k) = v := by intro v; funext k; simp [ext, k.2]
    refine ⟨ext u, trivial, ext u', trivial, ?_⟩
    simp only [hext]; exact hne
  · rintro ⟨d, hd⟩
    refine free_not_determined (T : Set (Fin 1 → ZMod L)) id id (fun _ => rfl) g ⟨u, u', hne⟩
      (fun x (i : {i // i ∉ T.image (· + half L)}) => (ringφ L q)^[q * L / 2] x i)
      (fun x x' hx => funext fun i => ?_) ⟨d, fun x => hd x trivial⟩
    rw [hs, hs]
    refine hx _ fun hk => i.2 ?_
    have := Finset.mem_image_of_mem (· + half L) hk
    rwa [show ((i : Fin 1 → ZMod L) + half L) + half L = i from ring_half_half L hL i] at this

/-- **T4 (current slots).** As `T4_pairs`, for `f` of `T`'s current slots, with window `1`. -/
theorem T4_cur (hL : Even L) (hq : Odd q) (T : Finset (Fin 1 → ZMod L))
    (hT : Disjoint T (T.image (· + half L))) {R : Type*} (g : (T → ZMod q) → R)
    (hg : ∃ u u', g u ≠ g u') :
    Measures (ringφ L q) (fun x (i : T.image (· + half L)) => x i) Set.univ
        (fun x (k : T) => x k) (fun x (i : {k // k ∉ T}) => x i) (q * L / 2) 1
        (fun x => g (fun k : T => (x k).2)) := by
  classical
  have hs : ∀ x m, ((ringφ L q)^[q * L / 2] x m) = x (m + half L) :=
    fun x m => ring_half_turn L q hL hq x m
  have hs1 : ∀ x m, ((ringφ L q)^[q * L / 2 + 1] x m).1 = (x (m + half L)).2 := by
    intro x m
    rw [Function.iterate_succ_apply']
    show (leap ⇑(waveHom 1 L q 1) _ m).1 = _
    rw [OIBridge.SecondOrderCircuit.leap_apply, hs]
  have H0 := holds_of_shift hL T g Prod.snd Prod.snd (q * L / 2) (fun x m => by rw [hs])
  have H1 := holds_of_shift hL T g Prod.snd Prod.fst (q * L / 2 + 1) hs1
  obtain ⟨h0, hc0⟩ := shift_time0 T hT Prod.snd (fun c => (0, c)) (fun _ => rfl) g hg
  obtain ⟨u, u', hne⟩ := hg
  refine ⟨⟨⟨fun v => g (fun k => (v k).2), fun _ _ => rfl⟩, h0, hc0, H0⟩, fun t h1 h2 => ?_, ?_⟩
  · rcases (show t = q * L / 2 ∨ t = q * L / 2 + 1 by omega) with rfl | rfl
    · exact H0
    · exact H1
  · let ext : (T → ZMod q) → (Fin 1 → ZMod L) → ZMod q × ZMod q :=
      fun v k => if hk : k ∈ T then (0, v ⟨k, hk⟩) else 0
    have hext : ∀ v, (fun k : T => (ext v k).2) = v := by intro v; funext k; simp [ext, k.2]
    refine ⟨ext u, trivial, ext u', trivial, ?_⟩
    simp only [hext]; exact hne

/-- **T4 (previous slots).** As `T4_pairs`, for `f` of `T`'s previous slots, at `s = qL/2 - 1`
with window `1`. -/
theorem T4_prev (hL : Even L) (hq : Odd q) (T : Finset (Fin 1 → ZMod L))
    (hT : Disjoint T (T.image (· + half L))) {R : Type*} (g : (T → ZMod q) → R)
    (hg : ∃ u u', g u ≠ g u') :
    Measures (ringφ L q) (fun x (i : T.image (· + half L)) => x i) Set.univ
        (fun x (k : T) => x k) (fun x (i : {k // k ∉ T}) => x i) (q * L / 2 - 1) 1
        (fun x => g (fun k : T => (x k).1)) := by
  classical
  have hpos := half_turn_pos hL hq
  have hs : ∀ x m, ((ringφ L q)^[q * L / 2] x m) = x (m + half L) :=
    fun x m => ring_half_turn L q hL hq x m
  have hsm : ∀ x m, ((ringφ L q)^[q * L / 2 - 1] x m).2 = (x (m + half L)).1 := by
    intro x m
    have e := hs x m
    rw [show q * L / 2 = (q * L / 2 - 1) + 1 by omega, Function.iterate_succ_apply'] at e
    change leap ⇑(waveHom 1 L q 1) _ m = _ at e
    rw [OIBridge.SecondOrderCircuit.leap_apply] at e
    exact congrArg Prod.fst e
  have H0 := holds_of_shift hL T g Prod.fst Prod.snd (q * L / 2 - 1) hsm
  have H1 := holds_of_shift hL T g Prod.fst Prod.fst (q * L / 2) (fun x m => by rw [hs])
  obtain ⟨h0, hc0⟩ := shift_time0 T hT Prod.fst (fun c => (c, 0)) (fun _ => rfl) g hg
  obtain ⟨u, u', hne⟩ := hg
  refine ⟨⟨⟨fun v => g (fun k => (v k).1), fun _ _ => rfl⟩, h0, hc0, H0⟩, fun t h1 h2 => ?_, ?_⟩
  · rcases (show t = q * L / 2 - 1 ∨ t = q * L / 2 by omega) with rfl | rfl
    · exact H0
    · exact H1
  · let ext : (T → ZMod q) → (Fin 1 → ZMod L) → ZMod q × ZMod q :=
      fun v k => if hk : k ∈ T then (v ⟨k, hk⟩, 0) else 0
    have hext : ∀ v, (fun k : T => (ext v k).1) = v := by intro v; funext k; simp [ext, k.2]
    refine ⟨ext u, trivial, ext u', trivial, ?_⟩
    simp only [hext]; exact hne

end T4

section T3

/-- **T3.** For a surjective dynamics with holder, target and environment all free, every
(M1)-(M3) measurement of a function of the target is destructive: the rest does not record it. -/
theorem T3_destructive {V A E R : Type*} [Nonempty V] [Nonempty E] [Nonempty R]
    (φ : V × (A × E) → V × (A × E)) (hφ : Function.Surjective φ) (s w : ℕ) (f : A → R)
    (hM : Measures φ Prod.fst Set.univ (fun x => x.2.1) (fun x => (x.1, x.2.2)) s w
      (fun x => f x.2.1)) :
    ¬ HoldsRecord φ Prod.snd Set.univ s (fun x => f x.2.1) := by
  rintro ⟨d', hd'⟩
  obtain ⟨⟨-, -, -, ⟨d, hd⟩⟩, -, x, -, y, -, hxy⟩ := hM
  exact hxy (no_copy_unready φ hφ s f
    ⟨⟨d, fun v a e => hd (v, (a, e)) trivial⟩, ⟨d', fun v a e => hd' (v, (a, e)) trivial⟩⟩
    x.2.1 y.2.1)

end T3

section Controls

/-- Reduction of a record time modulo a period of the dynamics. -/
theorem holds_mod {S V Q : Type*} (φ : S → S) (o : S → V) (P : Set S) (f : S → Q) (p t : ℕ)
    (hp : φ^[p] = id) : HoldsRecord φ o P t f ↔ HoldsRecord φ o P (t % p) f := by
  have : φ^[t] = φ^[t % p] := by
    conv_lhs => rw [← Nat.mod_add_div t p]
    rw [Function.iterate_add, Function.iterate_mul, hp, Function.iterate_id, Function.comp_id]
  unfold HoldsRecord
  rw [this]

/-! ### Photographic plate: a clock of period `4` triggers one swap of the target into a blank
holder. State `(clock, holder, target)`. -/

def plate (x : Fin 4 × Bool × Bool) : Fin 4 × Bool × Bool :=
  if x.1 = 0 then (x.1 + 1, x.2.2, x.2.1) else (x.1 + 1, x.2.1, x.2.2)

abbrev plateP : Set (Fin 4 × Bool × Bool) := {x | x.1 = 0 ∧ x.2.1 = false}

/-- Control: the plate meets (M1)-(M3) at `s = 1` with span `σ = n - 1 = 3` exactly, and is
destructive (the rest records nothing over the window). -/
theorem control_plate :
    Measures plate (fun x => x.2.1) plateP (fun x => x.2.2) (fun x => (x.1, x.2.1)) 1 3
        (fun x => x.2.2) ∧
      ¬ HoldsRecord plate (fun x => x.2.1) plateP 5 (fun x => x.2.2) ∧
      ∀ t, 1 ≤ t → t ≤ 4 → ¬ HoldsRecord plate (fun x => (x.1, x.2.2)) plateP t (fun x => x.2.2) := by
  simp only [Measures, M1, M2, M3, holdsRecord_iff_pairs]
  refine ⟨⟨⟨⟨id, fun _ _ => rfl⟩, by decide, by decide, by decide⟩, ?_, by decide⟩, by decide, ?_⟩
  · intro t h1 h2
    interval_cases t <;> decide
  · intro t h1 h2
    interval_cases t <;> decide

/-- The plate's record recurs: the dynamics has period `8`, and the holder records the target
again at `t = 9`. A record of a bijective dynamics on a finite state space recurs with the period
of the dynamics (`holds_mod`), so "single use" is one record per clock period, not one record
ever. -/
theorem control_plate_recurs :
    plate^[8] = id ∧ HoldsRecord plate (fun x => x.2.1) plateP 9 (fun x => x.2.2) := by
  refine ⟨funext fun x => ?_, ?_⟩
  · revert x
    decide
  · simp only [holdsRecord_iff_pairs]
    decide

/-! ### Wire plus holder: a three-cell shift register delivering into a clock-triggered latch.
State `(clock, (x₀, x₁, x₂), latch)`; the target is the input cell `x₀`. -/

def wireLatch (x : Fin 3 × (Bool × Bool × Bool) × Bool) : Fin 3 × (Bool × Bool × Bool) × Bool :=
  let w : Bool × Bool × Bool := (x.2.1.2.2, x.2.1.1, x.2.1.2.1)
  if x.1 = 1 then (x.1 + 1, (w.1, w.2.1, x.2.2), w.2.2) else (x.1 + 1, w, x.2.2)

abbrev wireLatchP : Set (Fin 3 × (Bool × Bool × Bool) × Bool) := {x | x.1 = 0 ∧ x.2.2 = false}

/-- Control: the wire with a latch meets (M1)-(M3) at `s = 2` with window `1`; its span is `2`. -/
theorem control_wire_latch :
    Measures wireLatch (fun x => x.2.2) wireLatchP (fun x => x.2.1.1)
        (fun x => (x.1, x.2.1.2, x.2.2)) 2 2 (fun x => x.2.1.1) ∧
      ¬ HoldsRecord wireLatch (fun x => x.2.2) wireLatchP 5 (fun x => x.2.1.1) := by
  simp only [Measures, M1, M2, M3, holdsRecord_iff_pairs]
  refine ⟨⟨⟨⟨id, fun _ _ => rfl⟩, by decide, by decide, by decide⟩, ?_, by decide⟩, by decide⟩
  intro t h1 h2
  interval_cases t <;> decide

/-! ### Bare wire: a four-cell shift register; the holder is one cell. -/

def bareWire (x : Bool × Bool × Bool × Bool) : Bool × Bool × Bool × Bool :=
  (x.2.2.2, x.1, x.2.1, x.2.2.1)

def cell (j : Fin 4) (x : Bool × Bool × Bool × Bool) : Bool :=
  match j with
  | 0 => x.1
  | 1 => x.2.1
  | 2 => x.2.2.1
  | 3 => x.2.2.2

theorem bareWire_period : bareWire^[4] = id := by
  funext x; obtain ⟨a, b, c, d⟩ := x; rfl

/-- Control: in the bare wire, no cell holds the input bit at two consecutive times (`σ = 0`, so
(M2(1)) fails for every holder cell and every `s`), while cell `1` meets (M1)-(M3) with window `0`
at `s = 1`. -/
theorem control_bare_wire :
    (∀ (j : Fin 4) (t : ℕ), ¬ (HoldsRecord bareWire (cell j) Set.univ t (fun x => x.1) ∧
      HoldsRecord bareWire (cell j) Set.univ (t + 1) (fun x => x.1))) ∧
    Measures bareWire (cell 1) Set.univ (fun x => x.1) (fun x => x.2) 1 0 (fun x => x.1) := by
  refine ⟨fun j t => ?_, ?_⟩
  · rw [holds_mod _ _ _ _ 4 t bareWire_period, holds_mod _ _ _ _ 4 (t + 1) bareWire_period,
      Nat.add_mod]
    have ht : t % 4 < 4 := Nat.mod_lt _ (by norm_num)
    generalize t % 4 = r at ht ⊢
    simp only [holdsRecord_iff_pairs]
    interval_cases r <;> revert j <;> decide
  · simp only [Measures, M1, M2, M3, holdsRecord_iff_pairs]
    refine ⟨⟨⟨id, fun _ _ => rfl⟩, by decide, by decide, by decide⟩, ?_, by decide⟩
    intro t h1 h2
    rw [show t = 1 by omega]
    decide

/-! ### Pre-correlated environment: the target is copied into the environment at time `0` and
moved into the holder. State `(holder, target, environment)`. -/

def preCorr (x : Bool × Bool × Bool) : Bool × Bool × Bool := (x.2.2, x.2.1, x.1)

abbrev preCorrP : Set (Bool × Bool × Bool) := {x | x.1 = false ∧ x.2.2 = x.2.1}

/-- Control: the holder records the target at `s = 1`, but (M1) fails for every `s`: the
complement of the target determines it at time `0`. -/
theorem control_precorrelated :
    HoldsRecord preCorr (fun x => x.1) preCorrP 1 (fun x => x.2.1) ∧
      ∀ s, ¬ M1 preCorr (fun x => x.1) preCorrP (fun x => x.2.1) (fun x => (x.1, x.2.2)) s
        (fun x => x.2.1) := by
  refine ⟨⟨id, fun x hx => hx.2⟩, fun s ⟨_, _, hc, _⟩ => hc ⟨Prod.snd, fun x hx => hx.2⟩⟩

/-! ### Unaffected holder. -/

/-- Control: a holder that evolves on its own (`VAutonomous`), started ready, meets (M1) at no
time and for no quantity. -/
theorem control_unaffected {V A T C Q : Type*} (φ : V × A → V × A) (hφ : VAutonomous φ) (v₀ : V)
    (πT : V × A → T) (πC : V × A → C) (s : ℕ) (f : V × A → Q) :
    ¬ M1 φ Prod.fst {x | x.1 = v₀} πT πC s f := by
  rintro ⟨-, h0, -, ⟨d, hd⟩⟩
  apply h0
  by_cases hA : Nonempty A
  · obtain ⟨a⟩ := hA
    refine ⟨fun _ => d ((φ^[s] (v₀, a)).1), fun x hx => ?_⟩
    obtain ⟨xv, xa⟩ := x
    change xv = v₀ at hx
    subst hx
    rw [← hd (xv, xa) rfl, autonomous_iterate hφ s xv xa a]
  · exact ⟨fun _ => d v₀, fun x _ => absurd ⟨x.2⟩ hA⟩

/-! ### Holder equal to the target at time `0`. -/

/-- Control: if the holder's own initial state determines `f` on `P` (the holder is the target),
(M1) fails. -/
theorem control_holder_is_target {S V Q : Type*} (φ : S → S) (o : S → V) (P : Set S)
    (s : ℕ) (f : V → Q) : ¬ M1 φ o P o o s (fun x => f (o x)) :=
  not_M1_of_determined φ o P o o s _ ⟨f, fun _ _ => rfl⟩

/-! ### Built-in statistics: the holder carries a pre-set string independent of the target.
State `(holder, target, string)`; the update exchanges holder and string. -/

def builtIn (x : Bool × Bool × Bool) : Bool × Bool × Bool := (x.2.2, x.2.1, x.1)

theorem builtIn_period : builtIn^[2] = id := by
  funext x; obtain ⟨a, b, c⟩ := x; rfl

/-- Control: a decoder of the pre-set string records the target at no time, so (M1) fails for
every `s`. -/
theorem control_builtin_stats (s : ℕ) :
    ¬ HoldsRecord builtIn (fun x => x.1) Set.univ s (fun x => x.2.1) ∧
      ¬ M1 builtIn (fun x => x.1) Set.univ (fun x => x.2.1) (fun x => (x.1, x.2.2)) s
        (fun x => x.2.1) := by
  have h : ¬ HoldsRecord builtIn (fun x => x.1) Set.univ s (fun x => x.2.1) := by
    rw [holds_mod _ _ _ _ 2 s builtIn_period]
    have hs : s % 2 < 2 := Nat.mod_lt _ (by norm_num)
    generalize s % 2 = r at hs ⊢
    simp only [holdsRecord_iff_pairs]
    interval_cases r <;> decide
  exact ⟨h, fun ⟨_, _, _, hr⟩ => h hr⟩

/-! ### Copy route: a clock-triggered `freeAdd`. State `(clock, holder, target, environment)`. -/

def clockAdd (x : Fin 3 × ZMod 2 × ZMod 2 × ZMod 2) : Fin 3 × ZMod 2 × ZMod 2 × ZMod 2 :=
  if x.1 = 0 then (x.1 + 1, x.2.1 + x.2.2.1, x.2.2) else (x.1 + 1, x.2.1, x.2.2)

abbrev clockAddP : Set (Fin 3 × ZMod 2 × ZMod 2 × ZMod 2) := {x | x.1 = 0 ∧ x.2.1 = 0}

/-- Control: the clock-triggered `freeAdd` meets (M1)-(M3) at `s = 1` with span `2` exactly and
is a copy (the rest records the target at `s`). -/
theorem control_clock_add :
    Measures clockAdd (fun x => x.2.1) clockAddP (fun x => x.2.2.1)
        (fun x => (x.1, x.2.1, x.2.2.2)) 1 2 (fun x => x.2.2.1) ∧
      ¬ HoldsRecord clockAdd (fun x => x.2.1) clockAddP 4 (fun x => x.2.2.1) ∧
      HoldsRecord clockAdd (fun x => (x.1, x.2.2)) clockAddP 1 (fun x => x.2.2.1) := by
  simp only [Measures, M1, M2, M3, holdsRecord_iff_pairs]
  refine ⟨⟨⟨⟨id, fun _ _ => rfl⟩, by decide, by decide, by decide⟩, ?_, by decide⟩, by decide,
    by decide⟩
  intro t h1 h2
  interval_cases t <;> decide

def freeAddFun (x : ZMod 2 × ZMod 2 × ZMod 2) : ZMod 2 × ZMod 2 × ZMod 2 :=
  (x.1 + x.2.1, x.2)

theorem freeAddFun_eq : ⇑freeAdd = freeAddFun := rfl

theorem freeAddFun_period : freeAddFun^[2] = id := by
  funext x; obtain ⟨a, b, c⟩ := x
  show (a + b + b, b, c) = (a, b, c)
  rw [add_assoc, CharTwo.add_self_eq_zero, add_zero]

/-- Control: iterated `freeAdd` alone, from a ready holder, holds the target at no two
consecutive times (`σ = 0`). -/
theorem control_freeAdd_alone (t : ℕ) :
    ¬ (HoldsRecord (⇑freeAdd) (fun x => x.1) {x | x.1 = 0} t (fun x => x.2.1) ∧
      HoldsRecord (⇑freeAdd) (fun x => x.1) {x | x.1 = 0} (t + 1) (fun x => x.2.1)) := by
  rw [freeAddFun_eq, holds_mod _ _ _ _ 2 t freeAddFun_period,
    holds_mod _ _ _ _ 2 (t + 1) freeAddFun_period, Nat.add_mod]
  have ht : t % 2 < 2 := Nat.mod_lt _ (by norm_num)
  generalize t % 2 = r at ht ⊢
  simp only [holdsRecord_iff_pairs]
  interval_cases r <;> decide

end Controls

section KWire

open OIBridge.SecondOrderCircuit (leap curOf)

/-- Sites `0` and `2` of the ring `L = 4`. -/
def p0 : Fin 1 → ZMod 4 := fun _ => 0
def p2 : Fin 1 → ZMod 4 := fun _ => 2

theorem kw_half (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) : (ringφ 4 3)^[6] x p2 = x p0 := by
  have := ring_half_turn 4 3 (by decide) (by decide) x p2
  rw [show 3 * 4 / 2 = 6 by norm_num] at this
  rw [this]
  congr 1

theorem kw_succ (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) :
    ((ringφ 4 3)^[7] x p2).1 = (x p0).2 := by
  rw [Function.iterate_succ_apply']
  show (leap ⇑(waveHom 1 4 3 1) _ p2).1 = _
  rw [OIBridge.SecondOrderCircuit.leap_apply, kw_half]

theorem kw_pred (x : (Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) :
    ((ringφ 4 3)^[5] x p2).2 = (x p0).1 := by
  have e := kw_half x
  rw [show 6 = 5 + 1 from rfl, Function.iterate_succ_apply'] at e
  change leap ⇑(waveHom 1 4 3 1) _ p2 = _ at e
  rw [OIBridge.SecondOrderCircuit.leap_apply] at e
  exact congrArg Prod.fst e

theorem kw_M3 {R : Type*} (π : ZMod 3 × ZMod 3 → R) (u u' : ZMod 3 × ZMod 3) (hu : π u ≠ π u') :
    M3 (Set.univ : Set ((Fin 1 → ZMod 4) → ZMod 3 × ZMod 3)) (fun x => π (x p0)) :=
  ⟨fun _ => u, trivial, fun _ => u', trivial, hu⟩

/-- Control (native half-turn, single site, `L = 4`, `q = 3`): the holder site `2` holds the
current slot of site `0` exactly at times `6, 7`, its previous slot exactly at `5, 6`, and its
pair at `6` and at neither `5` nor `7`; each of the three is a nonconstant record. -/
theorem control_kwire_L4_q3 :
    (HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => (x p0).2) ∧
        HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => (x p0).2) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => (x p0).2) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 8 (fun x => (x p0).2)) ∧
      (HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => (x p0).1) ∧
        HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => (x p0).1) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 4 (fun x => (x p0).1) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => (x p0).1)) ∧
      (HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => x p0) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => x p0) ∧
        ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => x p0)) := by
  have c6 : HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => (x p0).2) :=
    ⟨Prod.snd, fun x _ => by simp only [kw_half]⟩
  have c7 : HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => (x p0).2) :=
    ⟨Prod.fst, fun x _ => kw_succ x⟩
  have p5 : HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => (x p0).1) :=
    ⟨Prod.snd, fun x _ => kw_pred x⟩
  have p6 : HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => (x p0).1) :=
    ⟨Prod.fst, fun x _ => by simp only [kw_half]⟩
  have hc := ring_site_span_le_one (R := ZMod 3) 4 3 (by norm_num) p2
  have hM3c := kw_M3 Prod.snd (0, 0) (0, 1) (by decide)
  have hM3p := kw_M3 Prod.fst (0, 0) (1, 0) (by decide)
  have not3 : ∀ (f : ((Fin 1 → ZMod 4) → ZMod 3 × ZMod 3) → ZMod 3), M3 Set.univ f → ∀ s,
      HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ s f →
      HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ (s + 1) f →
      HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ (s + 2) f → False := by
    intro f hf s h0 h1 h2
    refine hc s f hf fun t ht1 ht2 => ?_
    rcases (show t = s ∨ t = s + 1 ∨ t = s + 2 by omega) with rfl | rfl | rfl
    · exact h0
    · exact h1
    · exact h2
  have c5 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => (x p0).2) :=
    fun h => not3 _ hM3c 5 h c6 c7
  have c8 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 8 (fun x => (x p0).2) :=
    fun h => not3 _ hM3c 6 c6 c7 h
  have p4 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 4 (fun x => (x p0).1) :=
    fun h => not3 _ hM3p 4 h p5 p6
  have p7 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => (x p0).1) :=
    fun h => not3 _ hM3p 5 p5 p6 h
  have b6 : HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 6 (fun x => x p0) :=
    ⟨id, fun x _ => by simp only [kw_half, id]⟩
  have b5 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 5 (fun x => x p0) := by
    rw [holdsRecord_iff_pairs]
    intro h
    have := h (fun i => if i 0 = 0 then (0, 1) else if i 0 = 3 then (1, 0) else 0) trivial
      0 trivial (by
        simp only [ringφ]
        rw [iterate_leap_wave_one, iterate_leap_wave_one]
        decide)
    revert this
    simp only [p0]
    decide
  have b7 : ¬ HoldsRecord (ringφ 4 3) (fun x => x p2) Set.univ 7 (fun x => x p0) := by
    rw [holdsRecord_iff_pairs]
    intro h
    have := h (fun i => if i 0 = 0 then (1, 0) else if i 0 = 3 then (0, 1) else 0) trivial
      0 trivial (by
        simp only [ringφ]
        rw [iterate_leap_wave_one, iterate_leap_wave_one]
        decide)
    revert this
    simp only [p0]
    decide
  exact ⟨⟨c6, c7, c5, c8⟩, ⟨p5, p6, p4, p7⟩, ⟨b6, b5, b7⟩⟩

end KWire

section T2

/-- **T2.** Copying is sufficient, not necessary: the clock-triggered `freeAdd` meets (M1)-(M3)
with window `1` and is a copy; the plate meets them with window `1` and the rest records nothing
over the window. -/
theorem T2_copy_sufficient_not_necessary :
    (Measures clockAdd (fun x => x.2.1) clockAddP (fun x => x.2.2.1)
        (fun x => (x.1, x.2.1, x.2.2.2)) 1 1 (fun x => x.2.2.1) ∧
      HoldsRecord clockAdd (fun x => (x.1, x.2.2)) clockAddP 1 (fun x => x.2.2.1)) ∧
    (Measures plate (fun x => x.2.1) plateP (fun x => x.2.2) (fun x => (x.1, x.2.1)) 1 1
        (fun x => x.2.2) ∧
      ∀ t, 1 ≤ t → t ≤ 2 → ¬ HoldsRecord plate (fun x => (x.1, x.2.2)) plateP t
        (fun x => x.2.2)) := by
  obtain ⟨⟨m1, m2, m3⟩, -, cp⟩ := control_clock_add
  obtain ⟨⟨n1, n2, n3⟩, -, nd⟩ := control_plate
  exact ⟨⟨⟨m1, fun t h1 h2 => m2 t h1 (by omega), m3⟩, cp⟩,
    ⟨⟨n1, fun t h1 h2 => n2 t h1 (by omega), n3⟩, fun t h1 h2 => nd t h1 (by omega)⟩⟩

end T2

#print axioms holdsRecord_iff_pairs
#print axioms derived_stats
#print axioms const_iSup_iff
#print axioms holds_iff_recKer
#print axioms window_iff
#print axioms T1_measures_iff
#print axioms T1_exists_iff
#print axioms site_three_core
#print axioms site_span_le_one
#print axioms site_not_M2_two
#print axioms ring_coupling_onto
#print axioms ring_site_span_le_one
#print axioms free_not_determined
#print axioms T4_pairs
#print axioms T4_cur
#print axioms T4_prev
#print axioms T3_destructive
#print axioms T2_copy_sufficient_not_necessary
#print axioms control_plate
#print axioms control_plate_recurs
#print axioms control_wire_latch
#print axioms control_bare_wire
#print axioms control_precorrelated
#print axioms control_unaffected
#print axioms control_holder_is_target
#print axioms control_builtin_stats
#print axioms control_clock_add
#print axioms control_freeAdd_alone
#print axioms control_kwire_L4_q3

section Arranged

variable {L q : ℕ} [NeZero L]

/-- **T5, the free-state hypothesis is necessary.** With every site other than `i` and
`j = i + L/2` arranged at `e`, the single-site holder `{i}` holds the pair of `j` at every time of
`[qL/2 - (L/2 - 1), qL/2 + (L/2 - 1)]`, so its span is at least `L - 2`, and the pair takes two
values on that preparation (`ring_window_fwd`, `ring_window_bwd`). -/
theorem window_span_arranged (hL : Even L) (hq : Odd q) (hq1 : 1 < q) (i : Fin 1 → ZMod L)
    (e : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    M2 (ringφ L q) (fun x => x i) {x : (Fin 1 → ZMod L) → ZMod q × ZMod q | ∀ m, m ≠ i → m ≠ i + half L → x m = e m}
        (q * L / 2 - (L / 2 - 1)) (2 * (L / 2 - 1)) (fun x => x (i + half L)) ∧
      M3 {x : (Fin 1 → ZMod L) → ZMod q × ZMod q | ∀ m, m ≠ i → m ≠ i + half L → x m = e m} (fun x => x (i + half L)) := by
  classical
  obtain ⟨H, hH⟩ := id hL
  have hpos := half_turn_pos hL hq
  have hh : L / 2 = H := by omega
  have hT : q * L / 2 = q * H := by
    rw [hH, show q * (H + H) = 2 * (q * H) by ring, Nat.mul_div_cancel_left _ two_pos]
  have hqH : H ≤ q * H := Nat.le_mul_of_pos_left H (by obtain ⟨r, hr⟩ := hq; omega)
  have hH1 : 1 ≤ H := by have := NeZero.ne L; omega
  refine ⟨fun t h1 h2 => ?_, ?_⟩
  · rw [hT, hh] at h1 h2
    by_cases ht : q * H ≤ t
    · obtain ⟨dec, hdec⟩ := ring_window_fwd L q hL hq (t - q * H) (by rw [hh]; omega) i e
      refine ⟨dec, fun x hx => ?_⟩
      have := hdec x hx
      rwa [hT, show q * H + (t - q * H) = t by omega] at this
    · obtain ⟨dec, hdec⟩ := ring_window_bwd L q hL hq (q * H - t) (by omega) (by rw [hh]; omega)
        i e
      refine ⟨dec, fun x hx => ?_⟩
      have := hdec x hx
      rwa [hT, show q * H - (q * H - t) = t by omega] at this
  · have hne : i + half L ≠ i := by
      intro h
      have h0 := congrFun h 0
      simp only [Pi.add_apply, add_eq_left, half] at h0
      have := Nat.le_of_dvd (by omega) ((ZMod.natCast_eq_zero_iff (L / 2) L).1 h0)
      omega
    refine ⟨Function.update e (i + half L) (0, 0), fun m h1 h2 => ?_,
      Function.update e (i + half L) (1, 0), fun m h1 h2 => ?_, ?_⟩
    · rw [Function.update_of_ne h2]
    · rw [Function.update_of_ne h2]
    · simp only [Function.update_self]
      have : Fact (1 < q) := ⟨hq1⟩
      intro h
      exact zero_ne_one (congrArg Prod.fst h)
end Arranged

#print axioms window_span_arranged

end MeasRec
