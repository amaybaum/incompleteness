import Mathlib.GroupTheory.OrderOfElement
import OIBridge.ObservableRigidity
import InterventionNecessity

/-!
# REV-IV-C (#1741): the three U rows of REV-IV

MX-sel (Main §3.3, Remark on the selection of the identification): K-MX1, K-MX2, control (S) and a
countermodel. GR-BD (GR §3.2, boundary-only lemma, part (b)) in counting form: sufficiency of fibre
injectivity over `V × B`, control (S), a model and two countermodels. DEP-R24-RIGID
(`OIBridge.ObservableRigidity`): the three theorems for a measure-preserving map, control (S), a
model and a countermodel. A kernel theorem certifies the stated implication only.
-/

namespace OIBridge.RevIVC

open Finset

set_option autoImplicit false

/-! ## MX-sel -/

section MX

variable {S P : Type*}

/-- The data of an identification `β`: the coordinate form of `φ` and the pushforward of `μ`. -/
def mxData (φ : S → S) (μ : S → ℕ) (β : S ≃ P) : (P → P) × (P → ℕ) :=
  (fun p => β (φ (β.symm p)), fun p => μ (β.symm p))

/-- `Z(φ, μ)`: the permutations that commute with `φ` and preserve `μ`. -/
def mxZ (φ : S → S) (μ : S → ℕ) : Set (Equiv.Perm S) :=
  {c | (∀ s, c (φ s) = φ (c s)) ∧ ∀ s, μ (c s) = μ s}

/-- `Sel` contains `β` and only identifications `β.trans g` with `g ∈ H`. -/
def SinglesOut (H : Set (Equiv.Perm P)) (Sel : Set (S ≃ P)) (β : S ≃ P) : Prop :=
  β ∈ Sel ∧ ∀ γ ∈ Sel, ∃ g ∈ H, γ = β.trans g

/-- The Remark's conclusion at `(φ, μ, β)`: no selection made from the data singles out `β`. -/
def MxNoSelect (H : Set (Equiv.Perm P)) (φ : S → S) (μ : S → ℕ) (β : S ≃ P) : Prop :=
  ∀ A : Set ((P → P) × (P → ℕ)), ¬ SinglesOut H {γ | mxData φ μ γ ∈ A} β

theorem mxData_eq_iff (φ : S → S) (μ : S → ℕ) (β γ : S ≃ P) :
    mxData φ μ γ = mxData φ μ β ↔ γ.trans β.symm ∈ mxZ φ μ := by
  simp only [mxData, Prod.mk.injEq, mxZ, Set.mem_ofPred_eq, Equiv.trans_apply]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun s => ?_, fun s => by simpa using (congrFun h2 (γ s)).symm⟩
    have h := congrFun h1 (γ s)
    simp only [Equiv.symm_apply_apply] at h
    rw [h, Equiv.symm_apply_apply]
  · rintro ⟨h1, h2⟩
    refine ⟨funext fun p => ?_, funext fun p => by simpa using (h2 (γ.symm p)).symm⟩
    have h := h1 (γ.symm p)
    simp only [Equiv.apply_symm_apply] at h
    rw [← h, Equiv.apply_symm_apply]

/-- K-MX1 (→), through the criterion "equal data to `β`". -/
theorem mx1_mp (φ : S → S) (μ : S → ℕ) (β γ : S ≃ P)
    (h : ∀ C : (P → P) × (P → ℕ) → Prop, C (mxData φ μ β) ↔ C (mxData φ μ γ)) :
    γ.trans β.symm ∈ mxZ φ μ :=
  (mxData_eq_iff φ μ β γ).1 ((h fun x => x = mxData φ μ β).1 rfl)

/-- K-MX1 (←). -/
theorem mx1_mpr {α : Sort*} (φ : S → S) (μ : S → ℕ) (β γ : S ≃ P)
    (hc : γ.trans β.symm ∈ mxZ φ μ) (C : (P → P) × (P → ℕ) → α) :
    C (mxData φ μ β) = C (mxData φ μ γ) := by
  rw [(mxData_eq_iff φ μ β γ).2 hc]

/-- (←) An element of `Z(φ, μ)` outside `β⁻¹ H β` gives the Remark's conclusion at `β`. -/
theorem mx_noSelect_of_not_subset (H : Set (Equiv.Perm P)) (φ : S → S) (μ : S → ℕ) (β : S ≃ P)
    (h : ∃ c ∈ mxZ φ μ, β.symm.trans (c.trans β) ∉ H) : MxNoSelect H φ μ β := by
  obtain ⟨c, hc, hH⟩ := h
  rintro A ⟨hβ, hall⟩
  have hdata : mxData φ μ (c.trans β) = mxData φ μ β := by
    rw [mxData_eq_iff, show (c.trans β).trans β.symm = c by ext s; simp]; exact hc
  obtain ⟨g, hg, hgeq⟩ := hall (c.trans β) (by show mxData φ μ (c.trans β) ∈ A; rwa [hdata])
  have e : β.symm.trans (c.trans β) = g := by
    ext p; simpa using congrArg (fun e : S ≃ P => e (β.symm p)) hgeq
  exact hH (by rw [e]; exact hg)

/-- (→) Otherwise the selection of the identifications with equal data to `β` singles out `β`. -/
theorem mx_subset_of_noSelect (H : Set (Equiv.Perm P)) (φ : S → S) (μ : S → ℕ) (β : S ≃ P)
    (h : MxNoSelect H φ μ β) : ∃ c ∈ mxZ φ μ, β.symm.trans (c.trans β) ∉ H := by
  by_contra hno; push_neg at hno
  refine h {mxData φ μ β} ⟨Set.mem_singleton _, fun γ hγ =>
    ⟨β.symm.trans ((γ.trans β.symm).trans β), hno _ ((mxData_eq_iff φ μ β γ).1 hγ), ?_⟩⟩
  ext s; simp

/-- Control (S): under bijectivity, `c = φ` gives the Remark. -/
theorem mx_spec_bijective (H : Set (Equiv.Perm P)) (e : Equiv.Perm S) (μ : S → ℕ) (β : S ≃ P)
    (hμ : ∀ s, μ (e.symm s) = μ s) (hc : β.symm.trans (e.trans β) ∉ H) : MxNoSelect H e μ β :=
  mx_noSelect_of_not_subset H e μ β ⟨e, ⟨fun _ => rfl, fun s => by simpa using (hμ (e s)).symm⟩, hc⟩

/-- Invariance of a law with integer weights: `φ_* μ = μ`. -/
def InvLaw [Fintype S] [DecidableEq S] (φ : S → S) (μ : S → ℕ) : Prop :=
  ∀ s, ∑ t ∈ univ.filter (fun t => φ t = s), μ t = μ s

/-- K-MX2: an invariant law is supported on periodic points, where the map is injective. -/
theorem mx2_support [Fintype S] [DecidableEq S] (φ : S → S) (μ : S → ℕ) (h : InvLaw φ μ) :
    (∀ s, 0 < μ s → ∃ n, 0 < n ∧ φ^[n] s = s) ∧ Set.InjOn φ {s | 0 < μ s} := by
  have hle : ∀ t, μ t ≤ μ (φ t) := fun t => by
    rw [← h (φ t)]; exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (by simp)
  let f : {s // 0 < μ s} → {s // 0 < μ s} := fun a => ⟨φ a, lt_of_lt_of_le a.2 (hle a)⟩
  have hsurj : Function.Surjective f := by
    intro a; by_contra hne; push_neg at hne
    have hzero : ∑ t ∈ univ.filter (fun t => φ t = a), μ t = 0 := Finset.sum_eq_zero fun t ht =>
      by_contra fun hz => hne ⟨t, Nat.pos_of_ne_zero hz⟩ (Subtype.ext (by simpa using ht))
    have h0 := a.2; rw [← h a, hzero] at h0; exact lt_irrefl 0 h0
  have hinj : Function.Injective f := Finite.injective_iff_surjective.mpr hsurj
  refine ⟨fun s hs => ?_, fun s hs t ht hst => congrArg Subtype.val
    (hinj (a₁ := ⟨s, hs⟩) (a₂ := ⟨t, ht⟩) (Subtype.ext hst))⟩
  let σ : Equiv.Perm {s // 0 < μ s} := Equiv.ofBijective f ⟨hinj, hsurj⟩
  obtain ⟨n, hn, hσ⟩ := isOfFinOrder_iff_pow_eq_one.1 (isOfFinOrder_of_finite σ)
  have hit : ∀ m (a : {s // 0 < μ s}), ((f^[m] a : {s // 0 < μ s}) : S) = φ^[m] a := by
    intro m
    induction m with
    | zero => exact fun _ => rfl
    | succ m ih => intro a; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
  have h1 : (σ ^ n) ⟨s, hs⟩ = ⟨s, hs⟩ := by rw [hσ]; rfl
  rw [Equiv.Perm.coe_pow, show (⇑σ : _ → _) = f from rfl] at h1
  exact ⟨n, hn, by simpa [hit] using congrArg Subtype.val h1⟩

/-- Countermodel: `(x, y) ↦ (x ∧ y, x)`; the uniform law on its periodic points. -/
def mxPhi : Fin 2 × Fin 2 → Fin 2 × Fin 2 := fun p => (min p.1 p.2, p.1)
def mxMu : Fin 2 × Fin 2 → ℕ := fun p => if p.1 = p.2 then 1 else 0

/-- `G_rel` for the shape `(2, 2)`: a bijection in each factor, the factors possibly exchanged. -/
def grel22 : Set (Equiv.Perm (Fin 2 × Fin 2)) :=
  {g | ∃ a b : Equiv.Perm (Fin 2), (∀ p, g p = (a p.1, b p.2)) ∨ ∀ p, g p = (a p.2, b p.1)}

/-- Some output component depends on both input components. -/
def CouplesTwo (F : Fin 2 × Fin 2 → Fin 2 × Fin 2) : Prop :=
  ((∃ x y y', (F (x, y)).1 ≠ (F (x, y')).1) ∧ ∃ x x' y, (F (x, y)).1 ≠ (F (x', y)).1) ∨
    ((∃ x y y', (F (x, y)).2 ≠ (F (x, y')).2) ∧ ∃ x x' y, (F (x, y)).2 ≠ (F (x', y)).2)

theorem mxZ_trivial : mxZ mxPhi mxMu ⊆ {1} := by
  rintro c ⟨hc, -⟩
  have h10 : c (1, 0) = (1, 0) := by
    refine (show ∀ q, (∀ t, mxPhi t ≠ q) → q = (1, 0) by decide) _ fun t ht => ?_
    have h : c.symm (mxPhi t) = mxPhi (c.symm t) := by
      rw [Equiv.symm_apply_eq, hc, Equiv.apply_symm_apply]
    rw [ht, Equiv.symm_apply_apply] at h
    exact (show ∀ u, mxPhi u ≠ (1, 0) by decide) _ h.symm
  have h01 : c (0, 1) = (0, 1) := by simpa [h10, show mxPhi (1, 0) = (0, 1) by decide] using hc (1, 0)
  have h00 : c (0, 0) = (0, 0) := by simpa [h01, show mxPhi (0, 1) = (0, 0) by decide] using hc (0, 1)
  have h11 : c (1, 1) = (1, 1) := by
    have h := hc (1, 1)
    rw [show mxPhi (1, 1) = (1, 1) by decide] at h
    rcases (show ∀ q, mxPhi q = q → q = (0, 0) ∨ q = (1, 1) by decide) _ h.symm with h' | h'
    · exact absurd (c.injective (h'.trans h00.symm)) (by decide)
    · exact h'
  refine Set.mem_singleton_iff.2 (Equiv.ext fun p => ?_)
  rcases (show ∀ p : Fin 2 × Fin 2, p = (0, 0) ∨ p = (0, 1) ∨ p = (1, 0) ∨ p = (1, 1) by decide) p
    with rfl | rfl | rfl | rfl <;> simp [h00, h01, h10, h11]

/-- MX-sel countermodel: non-injective, invariant, coupling, `Z ⊆ G_rel`; the conclusion fails. -/
theorem mx_countermodel :
    ¬ Function.Injective mxPhi ∧ InvLaw mxPhi mxMu ∧ CouplesTwo mxPhi ∧
      (∀ c ∈ mxZ mxPhi mxMu, (Equiv.refl _).symm.trans (c.trans (Equiv.refl _)) ∈ grel22) ∧
      ¬ MxNoSelect grel22 mxPhi mxMu (Equiv.refl (Fin 2 × Fin 2)) := by
  have hZ : ∀ c ∈ mxZ mxPhi mxMu, (Equiv.refl _).symm.trans (c.trans (Equiv.refl _)) ∈ grel22 :=
    fun c hc => by rw [show c = 1 from mxZ_trivial hc]; exact ⟨1, 1, Or.inl fun _ => rfl⟩
  refine ⟨by decide, by unfold InvLaw; decide, by unfold CouplesTwo; decide, hZ, fun h => ?_⟩
  obtain ⟨c, hc, hn⟩ := mx_subset_of_noSelect _ _ _ _ h
  exact hn (hZ c hc)

end MX

/-! ## GR-BD -/

section BD

variable {V B D : Type*}

/-- FVB: for every `(v, b)`, `d ↦ φ (v, b, d)` is injective. -/
def FVB (φ : V × B × D → V × B × D) : Prop := ∀ v b, Function.Injective fun d => φ (v, b, d)

/-- The `V × B` component of a state. -/
def vb (x : V × B × D) : V × B := (x.1, x.2.1)

/-- H-BD in counting form: in every fibre at most `k` deep values leave the boundary map. -/
def HBD [Fintype D] [DecidableEq V] [DecidableEq B] (φ : V × B × D → V × B × D)
    (φVB : V × B → V × B) (k : ℕ) : Prop :=
  ∀ v b, (univ.filter fun d => vb (φ (v, b, d)) ≠ φVB (v, b)).card ≤ k

/-- Control (S): an injective update satisfies FVB. -/
theorem fvb_of_injective {φ : V × B × D → V × B × D} (hφ : Function.Injective φ) : FVB φ :=
  fun _ _ _ _ h => by simpa using hφ h

/-- GR-BD sufficiency at FVB, counting form of part (b): at most `n * k` deep values leave the
reference `V × B` path within `n` steps. -/
theorem bd_count_of_fvb [Fintype D] [DecidableEq V] [DecidableEq B] [DecidableEq D]
    {φ : V × B × D → V × B × D} {φVB : V × B → V × B} {k : ℕ} (hF : FVB φ) (hB : HBD φ φVB k)
    (v : V) (b : B) (n : ℕ) :
    (univ.filter fun d => ¬ ∀ s ≤ n, vb (φ^[s] (v, b, d)) = φVB^[s] (v, b)).card ≤ n * k := by
  let G : ℕ → Finset D := fun m => univ.filter fun d => ∀ s ≤ m, vb (φ^[s] (v, b, d)) = φVB^[s] (v, b)
  have hstate : ∀ m d, d ∈ G m → φ^[m] (v, b, d) = ((φVB^[m] (v, b)).1, (φVB^[m] (v, b)).2,
      (φ^[m] (v, b, d)).2.2) := by
    intro m d hd
    have h := (Finset.mem_filter.1 hd).2 m le_rfl
    rw [← h]
    rfl
  have key : ∀ m, (univ.filter fun d => d ∉ G m).card ≤ m * k ∧
      Set.InjOn (fun d => (φ^[m] (v, b, d)).2.2) (G m) := by
    intro m
    induction m with
    | zero =>
      refine ⟨by simp [G, vb], fun d _ d' _ h => by simpa using h⟩
    | succ m ih =>
      have hsub : G (m + 1) ⊆ G m := fun d hd => Finset.mem_filter.2
        ⟨Finset.mem_univ _, fun s hs => (Finset.mem_filter.1 hd).2 s (by omega)⟩
      let ref := φVB^[m] (v, b)
      have hmaps : ∀ d ∈ G m \ G (m + 1), (φ^[m] (v, b, d)).2.2 ∈
          univ.filter fun e => vb (φ (ref.1, ref.2, e)) ≠ φVB ref := by
        intro d hd
        obtain ⟨hdm, hdm1⟩ := Finset.mem_sdiff.1 hd
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun heq => hdm1 ?_⟩
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun s hs => ?_⟩
        rcases Nat.lt_or_ge s (m + 1) with hlt | hge
        · exact (Finset.mem_filter.1 hdm).2 s (by omega)
        · have hs' : s = m + 1 := by omega
          subst hs'
          rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hstate m d hdm]
          exact heq
      have hcard : (G m \ G (m + 1)).card ≤ k :=
        (Finset.card_le_card_of_injOn _ hmaps (ih.2.mono (by simp))).trans (hB ref.1 ref.2)
      refine ⟨?_, fun d hd d' hd' h => ?_⟩
      · have hsplit : (univ.filter fun d => d ∉ G (m + 1)) ⊆
            (univ.filter fun d => d ∉ G m) ∪ (G m \ G (m + 1)) := by
          intro d hd
          by_cases hdm : d ∈ G m
          · exact Finset.mem_union_right _ (Finset.mem_sdiff.2 ⟨hdm, (Finset.mem_filter.1 hd).2⟩)
          · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨Finset.mem_univ _, hdm⟩)
        calc _ ≤ _ := Finset.card_le_card hsplit
          _ ≤ _ := Finset.card_union_le _ _
          _ ≤ m * k + k := Nat.add_le_add ih.1 hcard
          _ = (m + 1) * k := by ring
      · have hvb : vb (φ^[m + 1] (v, b, d)) = vb (φ^[m + 1] (v, b, d')) :=
          ((Finset.mem_filter.1 hd).2 _ le_rfl).trans ((Finset.mem_filter.1 hd').2 _ le_rfl).symm
        have hfull : φ^[m + 1] (v, b, d) = φ^[m + 1] (v, b, d') :=
          Prod.ext (congrArg Prod.fst hvb :) (Prod.ext (congrArg Prod.snd hvb :) h)
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hstate m d (hsub hd),
          hstate m d' (hsub hd')] at hfull
        exact ih.2 (hsub hd) (hsub hd') (hF _ _ hfull)
  simpa [G] using (key n).1

/-- An update with FVB and H-BD (`k = 0`) that is not injective. -/
def bdX : Fin 2 × Fin 2 × Fin 2 → Fin 2 × Fin 2 × Fin 2 := fun x => (0, 0, x.2.2)

theorem bd_fvb_model : FVB bdX ∧ HBD bdX (fun _ => (0, 0)) 0 ∧ ¬ Function.Injective bdX := by
  refine ⟨fun _ _ _ _ h => congrArg (fun x => x.2.2) h, by unfold HBD; decide, by decide⟩

open ForwardRootedReturn ForwardChannel ForwardOrder InterventionNecessity

/-- The lemma's preparation: the uniform prior on `B × D = Fin 2 × Fin 4`. -/
noncomputable def bdReal (φ : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4) :
    ForwardRootedRealization (Fin 2) (Fin 2 × Fin 4) :=
  ⟨φ, fun _ => 1 / 8, fun _ => by norm_num, by simp⟩

theorem bdReal_map (φ : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4) (n : ℕ) (a j : Fin 2) :
    forwardRootedMap (bdReal φ) n a j =
      ((univ.filter fun h => (φ^[n] (a, h)).1 = j).card : ℝ) / 8 := by
  simp only [forwardRootedMap]
  rw [Finset.card_filter, Nat.cast_sum, Finset.sum_div]
  refine Finset.sum_congr rfl fun h _ => ?_
  split_ifs <;> simp_all [bdReal]

/-- Eventual periodicity reduces a statement about every `t ≥ m` to `m ≤ t < m + p`. -/
theorem iterate_reduce {α : Type*} (F : α → α) (m p : ℕ) (hp : 0 < p)
    (hper : ∀ x, F^[m + p] x = F^[m] x) : ∀ n, m ≤ n → ∃ r, m ≤ r ∧ r < m + p ∧ F^[n] = F^[r] := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    by_cases hlt : n < m + p
    · exact ⟨n, hn, hlt, rfl⟩
    · obtain ⟨r, hr1, hr2, hr⟩ := ih (n - p) (by omega) (by omega)
      refine ⟨r, hr1, hr2, funext fun x => ?_⟩
      have hn' : n = (n - p - m) + (m + p) := by omega
      rw [hn', Function.iterate_add_apply, hper, ← Function.iterate_add_apply,
        show n - p - m + m = n - p by omega, hr]

/-- Bound (b) at `t = 2 Δt` with `φVB` the identity, `k = 1`, `|D| = 4`: the sum over `j` is
compared with `2 t / τ_BD = 2 · 2 · 1/4 = 1`. -/
def BoundFails (φ : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4) : Prop :=
  1 < ∑ j, |forwardRootedMap (bdReal φ) 2 0 j - (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 j|

/-- The plan's G0 candidate: the deep sector collapses to `0`, and `d = 0` flips the visible bit. -/
def bd1 : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4 :=
  fun x => if x.2.2 = 0 then (1 - x.1, x.2.1, 0) else (x.1, x.2.1, 0)

/-- A variant with a return: `d = 0` flips the visible bit and moves to `1`, every other `d` moves
to `0`. -/
def bd2 : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4 :=
  fun x => if x.2.2 = 0 then (1 - x.1, x.2.1, 1) else (x.1, x.2.1, 0)

theorem bd_fi_e1 (φ : Fin 2 × Fin 2 × Fin 4 → Fin 2 × Fin 2 × Fin 4) (p : ℕ) (hp : 0 < p)
    (hper : ∀ x, φ^[1 + p] x = φ^[1] x)
    (hfi : ∀ r, 1 ≤ r → r < 1 + p → ∀ g, Function.Injective fun x : Fin 2 => φ^[r] (x, g))
    (hcol : ∀ r, 1 ≤ r → r < 1 + p → ∀ j : Fin 2,
      (univ.filter fun h => (φ^[r] (0, h)).1 = j).card +
        (univ.filter fun h => (φ^[r] (1, h)).1 = j).card = 8) :
    FIInfty (bdReal φ) ∧ E1 (bdReal φ) := by
  refine ⟨fun t ht g _ => ?_, fun t ht => ?_⟩
  · obtain ⟨r, h1, h2, hr⟩ := iterate_reduce φ 1 p hp hper t ht
    change Function.Injective fun x => φ^[t] (x, g)
    rw [hr]
    exact hfi r h1 h2 g
  · obtain ⟨r, h1, h2, hr⟩ := iterate_reduce φ 1 p hp hper t ht
    have hmap : forwardRootedMap (bdReal φ) t = forwardRootedMap (bdReal φ) r := by
      ext a j; rw [bdReal_map, bdReal_map, hr]
    rw [hmap, mem_doublyStochastic_iff_sum]
    refine ⟨fun a j => by rw [bdReal_map]; positivity, fun a => ?_, fun j => ?_⟩
    · exact (forwardRootedMap_isRowStochastic (bdReal φ) r).2 a
    · simp only [Fin.sum_univ_two, bdReal_map]
      rw [← add_div, ← Nat.cast_add, hcol r h1 h2 j]
      norm_num

/-- GR-BD countermodel at G0 (the plan's candidate): H-BD with `k = 1`, bound (b) violated at
`t = 2 Δt` (the sum is `3/2`), FI∞ and E1, not W4, not FVB, not injective. -/
theorem bd1_countermodel :
    HBD bd1 id 1 ∧ BoundFails bd1 ∧ FIInfty (bdReal bd1) ∧ E1 (bdReal bd1) ∧
      ¬ W4 (bdReal bd1) ∧ ¬ FVB bd1 ∧ ¬ Function.Injective bd1 := by
  have hper : ∀ x, bd1^[1 + 2] x = bd1^[1] x := by decide
  obtain ⟨hfi, he1⟩ := bd_fi_e1 bd1 2 (by norm_num) hper (by decide) (by decide)
  refine ⟨by unfold HBD; decide, ?_, hfi, he1, ?_, fun h => absurd (h 0 0 (a₁ := 1) (a₂ := 2) (by decide))
    (by decide), by decide⟩
  · simp only [BoundFails, Fin.sum_univ_two, bdReal_map, Matrix.one_apply]
    rw [show (univ.filter fun h => (bd1^[2] (0, h)).1 = 0).card = 2 by decide,
      show (univ.filter fun h => (bd1^[2] (0, h)).1 = 1).card = 6 by decide]
    norm_num [abs_of_nonneg, abs_of_nonpos]
  · rintro ⟨n, hn, h1⟩
    obtain ⟨r, hr1, hr2, hr⟩ := iterate_reduce bd1 1 2 (by norm_num) hper n hn
    have h00 := congrFun (congrFun h1 0) 0
    rw [bdReal_map, hr, Matrix.one_apply_eq] at h00
    have hc : ∀ r, 1 ≤ r → r < 1 + 2 → (univ.filter fun h => (bd1^[r] (0, h)).1 = 0).card ≠ 8 := by
      decide
    have := hc r hr1 hr2
    have h8 : ((univ.filter fun h => (bd1^[r] (0, h)).1 = 0).card : ℝ) = 8 := by linarith
    exact this (by exact_mod_cast h8)

/-- GR-BD countermodel with a return: H-BD with `k = 1`, bound (b) violated at `t = 2 Δt` (the sum
is `2`), FI∞, E1 and W4 (`Γ_4 = 1`), not FVB, not injective. -/
theorem bd2_countermodel :
    HBD bd2 id 1 ∧ BoundFails bd2 ∧ FIInfty (bdReal bd2) ∧ E1 (bdReal bd2) ∧
      W4 (bdReal bd2) ∧ ¬ FVB bd2 ∧ ¬ Function.Injective bd2 := by
  have hper : ∀ x, bd2^[1 + 4] x = bd2^[1] x := by decide
  obtain ⟨hfi, he1⟩ := bd_fi_e1 bd2 4 (by norm_num) hper (by decide) (by decide)
  refine ⟨by unfold HBD; decide, ?_, hfi, he1, ⟨4, by norm_num, ?_⟩, fun h => absurd (h 0 0 (a₁ := 1) (a₂ := 2)
    (by decide)) (by decide), by decide⟩
  · simp only [BoundFails, Fin.sum_univ_two, bdReal_map, Matrix.one_apply]
    rw [show (univ.filter fun h => (bd2^[2] (0, h)).1 = 0).card = 0 by decide,
      show (univ.filter fun h => (bd2^[2] (0, h)).1 = 1).card = 8 by decide]
    norm_num
  · ext a j
    rw [bdReal_map, Matrix.one_apply]
    have hc : ∀ a j : Fin 2, (univ.filter fun h => (bd2^[4] (a, h)).1 = j).card =
        if a = j then 8 else 0 := by decide
    rw [hc]
    split_ifs <;> norm_num

end BD

/-! ## DEP-R24-RIGID -/

section Rigid

open MeasureTheory Filter Topology
open scoped ENNReal
open CausalReadback HiddenMemory MeasuredReciprocity RecurrenceHorizon ObservableRigidity

variable {S V : Type*} [MeasurableSpace S] [MeasurableSpace V] [MeasurableSingletonClass V]

/-- Starting at `a` and ending at `b` after `n` steps of a map `T`, by preimages. -/
def fwdEvent (X : S → V) (T : S → S) (n : ℕ) (a b : V) : Set S :=
  X ⁻¹' {a} ∩ (fun x => X (T^[n] x)) ⁻¹' {b}

/-- The forward rooted family of a map `T`, with no inverse. -/
noncomputable def fwdFamily (μ : ProbabilityMeasure S) (X : S → V) (T : S → S)
    (hpos : ∀ a, 0 < rootMass μ X a) (n : ℕ) : Matrix V V ℝ :=
  fun a b => ((μ : Measure S) (fwdEvent X T n a b)).toReal / rootMass μ X a

variable (μ : ProbabilityMeasure S) (X : S → V) (T : S → S)
variable (hX : Measurable X) (hT : MeasurePreserving T (μ : Measure S) (μ : Measure S))
variable (hpos : ∀ a, 0 < rootMass μ X a)

include hX hT in
theorem fwdFamily_isRowStochastic [Fintype V] (n : ℕ) :
    IsRowStochastic (fwdFamily μ X T hpos n) := by
  refine ⟨fun a b => div_nonneg ENNReal.toReal_nonneg (hpos a).le, fun a => ?_⟩
  have hmeas (b : V) : MeasurableSet (fwdEvent X T n a b) :=
    ((measurableSet_singleton a).preimage hX).inter
      ((measurableSet_singleton b).preimage (hX.comp (hT.iterate n).measurable))
  have hdisj : Pairwise (fun b c : V => Disjoint (fwdEvent X T n a b) (fwdEvent X T n a c)) := by
    intro b c hbc
    exact Set.disjoint_left.mpr fun _ hb hc => hbc (hb.2.symm.trans hc.2)
  have hunion : (⋃ b, fwdEvent X T n a b) = X ⁻¹' {a} := by
    ext s
    constructor
    · intro hs
      obtain ⟨_, hb⟩ := Set.mem_iUnion.mp hs
      exact hb.1
    · intro hs
      exact Set.mem_iUnion.mpr ⟨X (T^[n] s), hs, rfl⟩
  have hsum : (∑ b, ((μ : Measure S) (fwdEvent X T n a b)).toReal) = rootMass μ X a := by
    change (∑ b, (μ : Measure S).real (fwdEvent X T n a b)) = (μ : Measure S).real (X ⁻¹' {a})
    rw [← measureReal_iUnion_fintype hdisj hmeas, hunion]
  change (∑ b, ((μ : Measure S) (fwdEvent X T n a b)).toReal / rootMass μ X a) = 1
  rw [← Finset.sum_div, hsum, div_self (hpos a).ne']

/-- One Koopman step on each readout indicator. -/
noncomputable def fwdStep (f : V → Lp ℝ 2 (μ : Measure S)) (a : V) : Lp ℝ 2 (μ : Measure S) :=
  Lp.compMeasurePreserving T hT (f a)

/-- The joint forward orbit of the readout indicators. -/
noncomputable def fwdOrbit (n : ℕ) : V → Lp ℝ 2 (μ : Measure S) :=
  ((fwdStep μ T hT)^[n]) (visibleIndicator μ X hX)

omit [MeasurableSpace V] [MeasurableSingletonClass V] in
theorem fwdStep_isometry [Fintype V] : Isometry (fwdStep (V := V) μ T hT) := by
  refine Isometry.of_dist_eq fun f g => ?_
  simp only [dist_pi_def, fwdStep, (Lp.isometry_compMeasurePreserving (E := ℝ) (p := 2) hT).nndist_eq]

theorem fwdOrbit_apply (n : ℕ) (a : V) :
    fwdOrbit μ X T hX hT n a =
      indicatorConstLp 2 (((measurableSet_singleton a).preimage hX).preimage
        (hT.iterate n).measurable) (measure_ne_top _ _) 1 := by
  have hproj : Function.Semiconj (fun f : V → Lp ℝ 2 (μ : Measure S) => f a)
      (fwdStep μ T hT) (Lp.compMeasurePreserving T hT) := fun _ => rfl
  calc
    fwdOrbit μ X T hX hT n a =
        ((Lp.compMeasurePreserving T hT : Lp ℝ 2 (μ : Measure S) → _)^[n])
          (visibleIndicator μ X hX a) :=
      hproj.iterate_right n (visibleIndicator μ X hX)
    _ = _ := by
      rw [Lp.compMeasurePreserving_iterate]
      simp only [visibleIndicator, Lp.indicatorConstLp_compMeasurePreserving]

theorem fwd_sq_norm (n : ℕ) (a : V) :
    ‖fwdOrbit μ X T hX hT n a - visibleIndicator μ X hX a‖ ^ 2 =
      2 * rootMass μ X a * (1 - fwdFamily μ X T hpos n a a) := by
  have hA := (measurableSet_singleton a).preimage hX
  have hself (t : Set S) (ht : MeasurableSet t) :
      ‖indicatorConstLp (μ := (μ : Measure S)) 2 ht (measure_ne_top _ _) (1 : ℝ)‖ ^ 2 =
        (μ : Measure S).real t := by
    simpa only [real_inner_self_eq_norm_sq, Set.inter_self] using
      (L2.real_inner_indicatorConstLp_one_indicatorConstLp_one (μ := (μ : Measure S)) ht ht)
  have hbase : ‖visibleIndicator μ X hX a‖ ^ 2 = rootMass μ X a := hself _ hA
  have hnow : ‖fwdOrbit μ X T hX hT n a‖ ^ 2 = rootMass μ X a := by
    rw [fwdOrbit_apply, hself]
    change ((μ : Measure S) ((T^[n]) ⁻¹' (X ⁻¹' {a}))).toReal = ((μ : Measure S) (X ⁻¹' {a})).toReal
    rw [(hT.iterate n).measure_preimage hA.nullMeasurableSet]
  have hcross : inner ℝ (fwdOrbit μ X T hX hT n a) (visibleIndicator μ X hX a) =
      ((μ : Measure S) (fwdEvent X T n a a)).toReal := by
    rw [fwdOrbit_apply, visibleIndicator, L2.real_inner_indicatorConstLp_one_indicatorConstLp_one,
      Set.inter_comm, measureReal_def, fwdEvent, Set.preimage_preimage]
  rw [norm_sub_sq_real, hnow, hcross, hbase]
  change _ = 2 * rootMass μ X a * (1 - ((μ : Measure S) (fwdEvent X T n a a)).toReal / rootMass μ X a)
  field_simp [(hpos a).ne']
  ring

theorem fwd_bounded_gap_return {E : Type*} [PseudoMetricSpace E]
    (f : E → E) (hf : Isometry f) (x : E)
    (hcompact : IsCompact (closure (Set.range fun m : ℕ => (f^[m]) x)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ M : ℕ, ∀ q : ℕ, ∃ n : ℕ, q ≤ n ∧ n ≤ q + M ∧ dist ((f^[n]) x) x < ε := by
  have hcancel (k : ℕ) (p q : E) : dist ((f^[k]) p) ((f^[k]) q) = dist p q := by
    induction k with
    | zero => rfl
    | succ k ih => simp only [Function.iterate_succ_apply', hf.dist_eq, ih]
  obtain ⟨centres, hsubset, hfinite, hcover⟩ :=
    exists_finite_cover_balls_of_isCompact_closure hcompact hε
  have hindex : ∀ y : centres, ∃ m : ℕ, (f^[m]) x = (y : E) := fun y => hsubset y.property
  choose index hindex using hindex
  let _ : Fintype centres := hfinite.fintype
  let M := (Finset.univ : Finset centres).sup index
  refine ⟨M, fun q => ?_⟩
  obtain ⟨y, hy⟩ := Set.mem_iUnion.mp (hcover (Set.mem_range_self (q + M)))
  obtain ⟨hyc, hball⟩ := Set.mem_iUnion.mp hy
  let m := index ⟨y, hyc⟩
  let n := q + M - m
  have hm : m ≤ M := Finset.le_sup (f := index) (Finset.mem_univ (⟨y, hyc⟩ : centres))
  have htime : q + M = m + n := by dsimp [n]; omega
  have hcenter : (f^[m]) x = y := hindex ⟨y, hyc⟩
  have hdist : dist ((f^[q + M]) x) y < ε := Metric.mem_ball.mp hball
  rw [← hcenter, htime, Function.iterate_add_apply, hcancel] at hdist
  exact ⟨n, by dsimp [n]; omega, Nat.sub_le _ _, hdist⟩

variable [Fintype V]
variable (hcard : 2 ≤ Fintype.card V)
variable (hcompact : IsCompact (closure (Set.range (fwdOrbit μ X T hX hT))))

include hX hT hcard hcompact

/-- Bounded-gap simultaneous near-returns for a measure-preserving map. -/
theorem fwd_exists_bounded_gap_nearReturn {ε : ℝ} (hε : 0 < ε) :
    ∃ M : ℕ, ∀ q : ℕ, 1 ≤ q → ∃ n : ℕ, q ≤ n ∧ n ≤ q + M ∧
      ∀ a : V, 1 - fwdFamily μ X T hpos n a a < ε := by
  let _ : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨a₀, _, hmin⟩ := Finset.exists_min_image Finset.univ (rootMass μ X) Finset.univ_nonempty
  let δ := Real.sqrt (2 * rootMass μ X a₀ * ε)
  have hδ_arg : 0 < 2 * rootMass μ X a₀ * ε := mul_pos (mul_pos (by norm_num) (hpos a₀)) hε
  have hδ : 0 < δ := Real.sqrt_pos.2 hδ_arg
  have hδ_sq : δ ^ 2 = 2 * rootMass μ X a₀ * ε := Real.sq_sqrt hδ_arg.le
  obtain ⟨M, hM⟩ := fwd_bounded_gap_return (fwdStep μ T hT) (fwdStep_isometry μ T hT)
    (visibleIndicator μ X hX) hcompact hδ
  refine ⟨M, fun q _ => ?_⟩
  obtain ⟨n, hqn, hnM, hn⟩ := hM q
  refine ⟨n, hqn, hnM, fun a => ?_⟩
  have hnorm : ‖fwdOrbit μ X T hX hT n a - visibleIndicator μ X hX a‖ < δ := by
    apply (dist_pi_lt_iff hδ).mp at hn
    simpa only [dist_eq_norm, fwdOrbit] using hn a
  have hsq := (sq_lt_sq₀ (norm_nonneg _) hδ.le).mpr hnorm
  rw [fwd_sq_norm μ X T hX hT hpos, hδ_sq] at hsq
  have hscale : 2 * rootMass μ X a₀ * ε ≤ 2 * rootMass μ X a * ε :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hmin a (Finset.mem_univ a)) (by norm_num))
      hε.le
  have hp : 0 < 2 * rootMass μ X a := mul_pos (by norm_num) (hpos a)
  exact (mul_lt_mul_iff_right₀ hp).mp (hsq.trans_le hscale)

variable [DecidableEq V]

/-- An earlier overlap gives a later finite revival, for a measure-preserving map. -/
theorem fwd_exists_reviving_return_of_overlap {s : ℕ} {a b x : V} (hab : a ≠ b)
    (ha : 0 < fwdFamily μ X T hpos s a x) (hb : 0 < fwdFamily μ X T hpos s b x) :
    ∃ n : ℕ, s < n ∧
      tv (fwdFamily μ X T hpos s a) (fwdFamily μ X T hpos s b) <
        tv (fwdFamily μ X T hpos n a) (fwdFamily μ X T hpos n b) := by
  let Γ := fwdFamily μ X T hpos
  have hε : 0 < min (Γ s a x) (Γ s b x) / 2 := half_pos (lt_min ha hb)
  obtain ⟨M, hM⟩ := fwd_exists_bounded_gap_nearReturn μ X T hX hT hpos hcard hcompact hε
  obtain ⟨n, hsn, _, hnear⟩ := hM (s + 1) (by omega)
  have hmargin : (1 - Γ n a a) + (1 - Γ n b b) < min (Γ s a x) (Γ s b x) := by
    linarith [hnear a, hnear b]
  exact ⟨n, by omega, tv_revives_of_nearReturn
    (fwdFamily_isRowStochastic μ X T hX hT hpos s)
    (fwdFamily_isRowStochastic μ X T hX hT hpos n) hab hmargin⟩

/-- A non-permutation followed by a near-return excludes a stochastic divisor, for a
measure-preserving map. -/
theorem fwd_exists_pIndivisibleWithin_of_nonPermutation {s : ℕ}
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, fwdFamily μ X T hpos s = σ.permMatrix ℝ) :
    ∃ n : ℕ, s < n ∧ C4r n (fwdFamily μ X T hpos) ∧
      PIndivisibleWithin n (fwdFamily μ X T hpos) := by
  obtain ⟨a, b, x, hab, ha, hb⟩ :=
    overlap_of_nonPermutation (fwdFamily_isRowStochastic μ X T hX hT hpos s) hnonperm
  obtain ⟨n, hsn, hrevives⟩ :=
    fwd_exists_reviving_return_of_overlap μ X T hX hT hpos hcard hcompact hab ha hb
  have hrevival : C4r n (fwdFamily μ X T hpos) := ⟨a, b, s, n, hab, hsn, le_rfl, hrevives⟩
  exact ⟨n, hsn, hrevival, c4r_implies_pIndivisible _ _ hrevival⟩

omit hcard hcompact

/-- On a finite discrete carrier the compactness hypothesis holds for every measure-preserving map:
the indicator orbit takes finitely many values. -/
theorem fwd_compact_of_finite [Finite S] [DiscreteMeasurableSpace S] :
    IsCompact (closure (Set.range (fwdOrbit μ X T hX hT))) := by
  let F : (V → Set S) → (V → Lp ℝ 2 (μ : Measure S)) := fun A a =>
    indicatorConstLp 2 (MeasurableSet.of_discrete (s := A a)) (measure_ne_top _ _) 1
  have hsub : Set.range (fwdOrbit μ X T hX hT) ⊆ Set.range F := by
    rintro _ ⟨n, rfl⟩
    exact ⟨fun a => T^[n] ⁻¹' (X ⁻¹' {a}), funext fun a => (fwdOrbit_apply μ X T hX hT n a).symm⟩
  have hfin := Set.finite_range F
  exact hfin.isCompact.of_isClosed_subset isClosed_closure (closure_minimal hsub hfin.isClosed)

end Rigid

section RigidS

/-! ### Control (S) for DEP-R24-RIGID -/

open MeasureTheory
open CausalReadback MeasuredReciprocity ObservableRigidity

variable {S V : Type*} [MeasurableSpace S] [MeasurableSpace V] [MeasurableSingletonClass V]
variable (μ : ProbabilityMeasure S) (X : S → V) (hX : Measurable X)
variable (hpos : ∀ a, 0 < rootMass μ X a)

/-- At `T = ⇑e` the forward family is the rooted family. -/
theorem fwdFamily_equiv (e : S ≃ᵐ S) : fwdFamily μ X e hpos = rootedFamily μ X e hpos := by
  funext n a b
  simp only [fwdFamily, rootedFamily, transition, flux, fwdEvent, endpointEvent,
    Equiv.Perm.coe_pow, MeasurableEquiv.coe_toEquiv]

/-- At `T = ⇑e` the forward indicator orbit is the original one. -/
theorem fwdOrbit_equiv (e : S ≃ᵐ S) (he : MeasurePreserving e (μ : Measure S) (μ : Measure S)) :
    fwdOrbit μ X e hX he = jointIndicatorOrbit μ X e hX he := rfl

variable [Fintype V] (hcard : 2 ≤ Fintype.card V)
include hcard

theorem spec_bounded_gap (e : S ≃ᵐ S) (he : MeasurePreserving e (μ : Measure S) (μ : Measure S))
    (hcompact : IsCompact (closure (Set.range (jointIndicatorOrbit μ X e hX he)))) {ε : ℝ}
    (hε : 0 < ε) : ∃ M : ℕ, ∀ q : ℕ, 1 ≤ q → ∃ n : ℕ, q ≤ n ∧ n ≤ q + M ∧
      ∀ a : V, 1 - rootedFamily μ X e hpos n a a < ε := by
  rw [← fwdFamily_equiv]
  exact fwd_exists_bounded_gap_nearReturn μ X e hX he hpos hcard (by rwa [fwdOrbit_equiv]) hε

variable [DecidableEq V]

theorem spec_reviving (e : S ≃ᵐ S) (he : MeasurePreserving e (μ : Measure S) (μ : Measure S))
    (hcompact : IsCompact (closure (Set.range (jointIndicatorOrbit μ X e hX he))))
    {s : ℕ} {a b x : V} (hab : a ≠ b)
    (ha : 0 < rootedFamily μ X e hpos s a x) (hb : 0 < rootedFamily μ X e hpos s b x) :
    ∃ n : ℕ, s < n ∧
      HiddenMemory.tv (rootedFamily μ X e hpos s a) (rootedFamily μ X e hpos s b) <
        HiddenMemory.tv (rootedFamily μ X e hpos n a) (rootedFamily μ X e hpos n b) := by
  rw [← fwdFamily_equiv] at ha hb ⊢
  exact fwd_exists_reviving_return_of_overlap μ X e hX he hpos hcard (by rwa [fwdOrbit_equiv]) hab
    ha hb

theorem spec_pIndivisible (e : S ≃ᵐ S) (he : MeasurePreserving e (μ : Measure S) (μ : Measure S))
    (hcompact : IsCompact (closure (Set.range (jointIndicatorOrbit μ X e hX he)))) {s : ℕ}
    (hnonperm : ¬ ∃ σ : Equiv.Perm V, rootedFamily μ X e hpos s = σ.permMatrix ℝ) :
    ∃ n : ℕ, s < n ∧ C4r n (rootedFamily μ X e hpos) ∧
      PIndivisibleWithin n (rootedFamily μ X e hpos) := by
  rw [← fwdFamily_equiv] at hnonperm ⊢
  exact fwd_exists_pIndivisibleWithin_of_nonPermutation μ X e hX he hpos hcard
    (by rwa [fwdOrbit_equiv]) hnonperm

end RigidS

section RigidModels

open MeasureTheory
open scoped ENNReal
open MeasuredReciprocity

/-- The law giving mass `1/2` to each of two points. -/
noncomputable def halfPair {α : Type*} [MeasurableSpace α] (x y : α) : ProbabilityMeasure α :=
  ⟨(2⁻¹ : ℝ≥0∞) • (Measure.dirac x + Measure.dirac y), ⟨by
    rw [Measure.smul_apply, Measure.add_apply, measure_univ, measure_univ, one_add_one_eq_two,
      smul_eq_mul, ENNReal.inv_mul_cancel two_ne_zero ENNReal.ofNat_ne_top]⟩⟩

/-- The non-injective model: `T 0 = 1`, `T 1 = 0`, `T 2 = 0`, the law uniform on `{0, 1}`. -/
def rT : Fin 3 → Fin 3 := fun x => if x = 0 then 1 else 0

/-- The readout: `0` and `2` read `0`, `1` reads `1`. -/
def rX : Fin 3 → Fin 2 := fun x => if x = 1 then 1 else 0

theorem rX_measurable : Measurable rX := measurable_of_finite _

theorem rT_preserving :
    MeasurePreserving rT ((halfPair 0 1 : ProbabilityMeasure (Fin 3)) : Measure (Fin 3))
      (halfPair 0 1 : ProbabilityMeasure (Fin 3)) := by
  have hm : Measurable rT := measurable_of_finite _
  refine ⟨hm, ?_⟩
  change Measure.map rT ((2⁻¹ : ℝ≥0∞) • (Measure.dirac 0 + Measure.dirac 1)) =
    (2⁻¹ : ℝ≥0∞) • (Measure.dirac 0 + Measure.dirac 1)
  rw [Measure.map_smul, Measure.map_add _ _ hm, Measure.map_dirac' hm, Measure.map_dirac' hm,
    show rT 0 = 1 by decide, show rT 1 = 0 by decide, add_comm]

theorem rX_pos : ∀ a, 0 < rootMass (halfPair 0 1 : ProbabilityMeasure (Fin 3)) rX a := by
  intro a
  refine ENNReal.toReal_pos ?_ (measure_ne_top _ _)
  change (2⁻¹ : ℝ≥0∞) * (Measure.dirac (0 : Fin 3) (rX ⁻¹' {a}) +
    Measure.dirac (1 : Fin 3) (rX ⁻¹' {a})) ≠ 0
  rw [Measure.dirac_apply, Measure.dirac_apply]
  fin_cases a <;> simp [rX, Set.indicator]

/-- DEP-R24-RIGID model: every hypothesis of the forward theorems holds for a map that is not
injective (`rT 1 = rT 2`). -/
theorem rigid_model :
    rT 1 = rT 2 ∧ (1 : Fin 3) ≠ 2 ∧ (∀ a, 0 < rootMass (halfPair 0 1 : ProbabilityMeasure (Fin 3)) rX a) ∧
      2 ≤ Fintype.card (Fin 2) ∧
      IsCompact (closure (Set.range (fwdOrbit (halfPair 0 1 : ProbabilityMeasure (Fin 3)) rX rT
        rX_measurable rT_preserving))) :=
  ⟨by decide, by decide, rX_pos, by simp, fwd_compact_of_finite _ _ _ _ _⟩

/-- A map with no invariant law (`T` constant on two points, uniform law): bounded-gap near returns
fail for its forward family. -/
def gT : Fin 2 → Fin 2 := fun _ => 0

theorem g_pos : ∀ a, 0 < rootMass (halfPair 0 1 : ProbabilityMeasure (Fin 2)) id a := by
  intro a
  refine ENNReal.toReal_pos ?_ (measure_ne_top _ _)
  change (2⁻¹ : ℝ≥0∞) * (Measure.dirac (0 : Fin 2) (id ⁻¹' {a}) +
    Measure.dirac (1 : Fin 2) (id ⁻¹' {a})) ≠ 0
  rw [Measure.dirac_apply, Measure.dirac_apply]
  fin_cases a <;> simp [Set.indicator]

theorem rigid_g0_countermodel :
    ¬ MeasurePreserving gT ((halfPair 0 1 : ProbabilityMeasure (Fin 2)) : Measure (Fin 2))
      (halfPair 0 1 : ProbabilityMeasure (Fin 2)) ∧
    ¬ ∃ M : ℕ, ∀ q : ℕ, 1 ≤ q → ∃ n : ℕ, q ≤ n ∧ n ≤ q + M ∧
      ∀ a : Fin 2, 1 - fwdFamily (halfPair 0 1 : ProbabilityMeasure (Fin 2)) id gT g_pos n a a < 1 / 2 := by
  have hempty : ∀ n, 1 ≤ n → fwdEvent (id : Fin 2 → Fin 2) gT n 1 1 = ∅ := by
    intro n hn
    ext x
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    simp [fwdEvent, gT, Function.iterate_succ_apply']
  refine ⟨fun h => ?_, fun ⟨M, hM⟩ => ?_⟩
  · have h1 := h.measure_preimage (s := {1}) (measurableSet_singleton _).nullMeasurableSet
    rw [show gT ⁻¹' {1} = ∅ by ext x; simp [gT], measure_empty] at h1
    have h2 : ((halfPair 0 1 : ProbabilityMeasure (Fin 2)) : Measure (Fin 2)) {1} ≠ 0 := by
      change (2⁻¹ : ℝ≥0∞) * (Measure.dirac (0 : Fin 2) {1} + Measure.dirac (1 : Fin 2) {1}) ≠ 0
      rw [Measure.dirac_apply, Measure.dirac_apply]
      simp [Set.indicator]
    exact h2 h1.symm
  · obtain ⟨n, hn, _, hlt⟩ := hM 1 le_rfl
    have h := hlt 1
    simp only [fwdFamily, hempty n hn, measure_empty, ENNReal.toReal_zero, zero_div, sub_zero] at h
    norm_num at h

end RigidModels

#print axioms mxData_eq_iff
#print axioms mx1_mp
#print axioms mx1_mpr
#print axioms mx_noSelect_of_not_subset
#print axioms mx_subset_of_noSelect
#print axioms mx_spec_bijective
#print axioms mx2_support
#print axioms mxZ_trivial
#print axioms mx_countermodel
#print axioms fvb_of_injective
#print axioms bd_count_of_fvb
#print axioms bd_fvb_model
#print axioms bd1_countermodel
#print axioms bd2_countermodel
#print axioms fwdFamily_isRowStochastic
#print axioms fwd_sq_norm
#print axioms fwd_exists_bounded_gap_nearReturn
#print axioms fwd_exists_reviving_return_of_overlap
#print axioms fwd_exists_pIndivisibleWithin_of_nonPermutation
#print axioms fwd_compact_of_finite
#print axioms fwdFamily_equiv
#print axioms fwdOrbit_equiv
#print axioms spec_bounded_gap
#print axioms spec_reviving
#print axioms spec_pIndivisible
#print axioms rigid_model
#print axioms rigid_g0_countermodel
#print axioms OIBridge.ObservableRigidity.rotation_matrix_control
#print axioms OIBridge.ObservableRigidity.bernoulli_matrix_control

end OIBridge.RevIVC
