import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.LinearCombination

open Module

namespace Balance
variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V]

/-- `reach W K A`: the combinations `r` in `W` that become readable from `A` with the
help of some known combination `k` in `K`: `r + k ∈ A`. -/
def reach (W K A : Submodule F V) : Submodule F V where
  carrier := {r | r ∈ W ∧ ∃ k ∈ K, r + k ∈ A}
  zero_mem' := ⟨W.zero_mem, 0, K.zero_mem, by simp⟩
  add_mem' := by
    rintro a b ⟨ha, k, hk, hak⟩ ⟨hb, l, hl, hbl⟩
    refine ⟨W.add_mem ha hb, k + l, K.add_mem hk hl, ?_⟩
    have := A.add_mem hak hbl
    rwa [add_add_add_comm] at this
  smul_mem' := by
    rintro c a ⟨ha, k, hk, hak⟩
    refine ⟨W.smul_mem c ha, c • k, K.smul_mem c hk, ?_⟩
    rw [← smul_add]; exact A.smul_mem c hak

/-- Two combinations readable from two paired-to-zero spaces pair to zero themselves. -/
theorem reach_orthogonal (w : LinearMap.BilinForm F V) (hw : w.IsAlt)
    (W H K A B : Submodule F V)
    (hWH : ∀ r ∈ W, ∀ h ∈ H, w r h = 0) (hKH : K ≤ H)
    (hKK : ∀ k ∈ K, ∀ k' ∈ K, w k k' = 0)
    (hAB : ∀ a ∈ A, ∀ b ∈ B, w a b = 0) :
    ∀ r ∈ reach W K A, ∀ r' ∈ reach W K B, w r r' = 0 := by
  rintro r ⟨hr, k, hk, hrk⟩ r' ⟨hr', k', hk', hrk'⟩
  have h := hAB _ hrk _ hrk'
  have h1 := hWH r hr k' (hKH hk')
  have h2 : w k r' = 0 := by rw [← hw.neg_eq, hWH r' hr' k (hKH hk), neg_zero]
  have h3 := hKK k hk k' hk'
  simpa [h1, h2, h3] using h

/-- **Balance (O1, Theorem 2).** `V`: linear combinations of the fine digits of all cells at the
start. `W`: combinations of carrier digits; `H`: of the digits of all other cells; `K ≤ H`: the known
ones, pairing to zero among themselves. `A`, `B`: the combinations which two separate regions hold.
Not needed, hence not assumed: `w` nondegenerate on all of `V`, `V = W + H`.
Reading in bits (proved for the law itself in Chain.lean, not here): over a field with 2 elements,
with uniform starts, the holder of `A` has `dim (reach W K A)` bits about the carriers. -/
theorem balance [FiniteDimensional F V] (w : LinearMap.BilinForm F V) (hw : w.IsAlt)
    (W H K A B : Submodule F V)
    (hWH : ∀ r ∈ W, ∀ h ∈ H, w r h = 0) (hW : (w.restrict W).Nondegenerate) (hKH : K ≤ H)
    (hKK : ∀ k ∈ K, ∀ k' ∈ K, w k k' = 0)
    (hAB : ∀ a ∈ A, ∀ b ∈ B, w a b = 0) :
    finrank F (reach W K A) + finrank F (reach W K B) ≤ finrank F W := by
  have hAW : reach W K A ≤ W := fun r hr => hr.1
  have hBW : reach W K B ≤ W := fun r hr => hr.1
  have hrefl : (w.restrict W).IsRefl := fun x y h => hw.isRefl x.1 y.1 h
  have hle : (reach W K B).comap W.subtype ≤
      (w.restrict W).orthogonal ((reach W K A).comap W.subtype) := by
    intro y hy x hx
    exact reach_orthogonal w hw W H K A B hWH hKH hKK hAB x.1 hx y.1 hy
  have h1 := Submodule.finrank_mono hle
  rw [LinearMap.BilinForm.finrank_orthogonal hW] at h1
  have h2 := Submodule.finrank_le ((reach W K A).comap W.subtype)
  have e1 := (Submodule.comapSubtypeEquivOfLe hAW).finrank_eq
  have e2 := (Submodule.comapSubtypeEquivOfLe hBW).finrank_eq
  omega

/-- `N`: what can be read from `A` and also from `B` (a transcript kept in two places). It has at most half the dimension. -/
theorem copied_half [FiniteDimensional F V] (w : LinearMap.BilinForm F V) (hw : w.IsAlt)
    (W H K A B N : Submodule F V)
    (hWH : ∀ r ∈ W, ∀ h ∈ H, w r h = 0) (hW : (w.restrict W).Nondegenerate) (hKH : K ≤ H)
    (hKK : ∀ k ∈ K, ∀ k' ∈ K, w k k' = 0)
    (hAB : ∀ a ∈ A, ∀ b ∈ B, w a b = 0)
    (hNA : N ≤ reach W K A) (hNB : N ≤ reach W K B) :
    2 * finrank F N ≤ finrank F W := by
  have := balance w hw W H K A B hWH hW hKH hKK hAB
  have := Submodule.finrank_mono hNA
  have := Submodule.finrank_mono hNB
  omega

/-- A step that keeps `w`. -/
def Keeps (w : LinearMap.BilinForm F V) (g : V →ₗ[F] V) : Prop := ∀ x y, w (g x) (g y) = w x y

theorem Keeps.prod {w : LinearMap.BilinForm F V} :
    ∀ L : List (V →ₗ[F] V), (∀ g ∈ L, Keeps w g) → Keeps w L.prod
  | [], _ => fun _ _ => rfl
  | g :: L, h => fun x y => by
      have := Keeps.prod L (fun g' hg' => h g' (List.mem_cons_of_mem _ hg')) x y
      rw [List.prod_cons]
      exact (h g List.mem_cons_self _ _).trans this

/-- **Balance at every later time.** `L`: any list of steps that keep `w`. Regions that are separate
at the end hold combinations which, expressed in start values, are the images `A.map L.prod`,
`B.map L.prod`. -/
theorem balance_later [FiniteDimensional F V] (w : LinearMap.BilinForm F V) (hw : w.IsAlt)
    (W H K A B : Submodule F V)
    (hWH : ∀ r ∈ W, ∀ h ∈ H, w r h = 0) (hW : (w.restrict W).Nondegenerate) (hKH : K ≤ H)
    (hKK : ∀ k ∈ K, ∀ k' ∈ K, w k k' = 0)
    (hAB : ∀ a ∈ A, ∀ b ∈ B, w a b = 0)
    (L : List (V →ₗ[F] V)) (hL : ∀ g ∈ L, Keeps w g) :
    finrank F (reach W K (A.map L.prod)) + finrank F (reach W K (B.map L.prod))
      ≤ finrank F W := by
  refine balance w hw W H K _ _ hWH hW hKH hKK ?_
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  rw [Keeps.prod L hL]; exact hAB a ha b hb

/-! ### Example and control -/
section Examples
variable (F)

/-- one cell: `w((x,p),(x',p')) = x p' - p x'` -/
def det : LinearMap.BilinForm F (F × F) :=
  LinearMap.mk₂ F (fun a b => a.1 * b.2 - a.2 * b.1)
    (fun a a' b => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun c a b => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    (fun a b b' => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun c a b => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)

/-- two cells, carrier first -/
def two : LinearMap.BilinForm F ((F × F) × (F × F)) :=
  (det F).compl₁₂ (LinearMap.fst F _ _) (LinearMap.fst F _ _)
    + (det F).compl₁₂ (LinearMap.snd F _ _) (LinearMap.snd F _ _)

theorem two_apply (a b : (F × F) × (F × F)) :
    two F a b = (a.1.1 * b.1.2 - a.1.2 * b.1.1) + (a.2.1 * b.2.2 - a.2.2 * b.2.1) := rfl

theorem two_alt : (two F).IsAlt := fun a => by rw [two_apply]; ring

/-- carrier combinations / supply combinations -/
def Car : Submodule F ((F × F) × (F × F)) := LinearMap.ker (LinearMap.snd F _ _)
def Sup : Submodule F ((F × F) × (F × F)) := LinearMap.ker (LinearMap.fst F _ _)

theorem car_sup : ∀ r ∈ Car F, ∀ h ∈ Sup F, two F r h = 0 := by
  rintro ⟨r, r'⟩ hr ⟨h', h⟩ hh
  have e1 : r' = 0 := hr
  have e2 : h' = 0 := hh
  subst e1; subst e2; rw [two_apply]; simp

theorem car_nondeg : ((two F).restrict (Car F)).Nondegenerate := by
  have key : ∀ r ∈ Car F, (∀ s ∈ Car F, two F r s = 0) → r = 0 := by
    rintro ⟨⟨x, p⟩, r'⟩ hr hs
    have e1 : r' = 0 := hr
    subst e1
    have h1 := hs ((0, 1), 0) rfl
    have h2 := hs ((1, 0), 0) rfl
    rw [two_apply] at h1 h2
    simp at h1 h2; simp [h1, h2]
  refine ⟨fun r h => Subtype.ext (key r.1 r.2 fun s hs => h ⟨s, hs⟩), fun r h =>
    Subtype.ext (key r.1 r.2 fun s hs => ?_)⟩
  rw [← (two_alt F).neg_eq]; exact neg_eq_zero.2 (h ⟨s, hs⟩)

theorem finrank_car : finrank F (Car F) = 2 := by
  have h := LinearMap.finrank_range_add_finrank_ker (LinearMap.snd F (F × F) (F × F))
  rw [LinearMap.range_eq_top.2 LinearMap.snd_surjective, finrank_top] at h
  simp only [Module.finrank_prod, Module.finrank_self] at h
  change _ + finrank F (Car F) = _ at h
  omega

/-- The hypotheses can be met, with a transcript that reaches the bound: carrier `(x,p)`, supply with
known `x'` (`K` = multiples of `x'`); after `x' += x` one region holds `x' + x`, the other holds `x`;
both can read `x`, so `N` = multiples of `x` has dimension 1 = half of 2. -/
theorem example_reached :
    let K := Submodule.span F {(((0, 0), (1, 0)) : (F × F) × (F × F))}
    let A := Submodule.span F {(((1, 0), (1, 0)) : (F × F) × (F × F))}
    let B := Submodule.span F {(((1, 0), (0, 0)) : (F × F) × (F × F))}
    K ≤ Sup F ∧ (∀ k ∈ K, ∀ k' ∈ K, two F k k' = 0) ∧ (∀ a ∈ A, ∀ b ∈ B, two F a b = 0) ∧
      B ≤ reach (Car F) K A ∧ B ≤ reach (Car F) K B ∧ 2 * finrank F B = finrank F (Car F) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Submodule.span_singleton_le_iff_mem]; exact rfl
  · intro k hk k' hk'
    obtain ⟨s, rfl⟩ := Submodule.mem_span_singleton.1 hk
    obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hk'
    rw [two_apply]; simp
  · intro k hk k' hk'
    obtain ⟨s, rfl⟩ := Submodule.mem_span_singleton.1 hk
    obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hk'
    rw [two_apply]; simp
  · rw [Submodule.span_singleton_le_iff_mem]
    refine ⟨rfl, _, Submodule.mem_span_singleton_self _, ?_⟩
    convert Submodule.mem_span_singleton_self _ using 1; simp
  · rw [Submodule.span_singleton_le_iff_mem]
    refine ⟨rfl, 0, Submodule.zero_mem _, ?_⟩
    rw [add_zero]; exact Submodule.mem_span_singleton_self _
  · rw [finrank_car, finrank_span_singleton]
    simp

/-- **Control: `w = 0` on `K` is needed.** If the supply is fully known (`K` = all of `Sup`), there
are `A = B` with `w(A,B) = 0` from which every carrier combination can be read: 2 + 2 > 2. -/
theorem control_known_supply : ∃ A : Submodule F ((F × F) × (F × F)),
    (∀ a ∈ A, ∀ b ∈ A, two F a b = 0) ∧ reach (Car F) (Sup F) A = Car F ∧
    ¬ finrank F (reach (Car F) (Sup F) A) + finrank F (reach (Car F) (Sup F) A)
      ≤ finrank F (Car F) := by
  let g : (F × F) →ₗ[F] (F × F) × (F × F) :=
    LinearMap.prod LinearMap.id (LinearMap.prod (LinearMap.snd F F F) (LinearMap.fst F F F))
  have hr : reach (Car F) (Sup F) (LinearMap.range g) = Car F := by
    refine le_antisymm (fun r h => h.1) ?_
    rintro ⟨r, r'⟩ hr
    have e1 : r' = 0 := hr
    subst e1
    exact ⟨hr, (0, (r.2, r.1)), rfl, r, by simp [g]⟩
  refine ⟨LinearMap.range g, ?_, hr, ?_⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    change (a.1 * b.2 - a.2 * b.1) + (a.2 * b.1 - a.1 * b.2) = 0
    ring
  · rw [hr, finrank_car]; omega

end Examples
end Balance
#print axioms Balance.balance
#print axioms Balance.copied_half
#print axioms Balance.balance_later
#print axioms Balance.example_reached
#print axioms Balance.control_known_supply
