import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Prod
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
/-! Observers made of the same linear, pairing-preserving matter.
`U` = digits of the unknown records, `O` = everything else (observers, notes, store). A digit that can be read is `B r ·`
for a vector `r`. All notes at one time are mutually unpaired (they are the first digits of different cells).
What is known at the start about `O` is unpaired too (first digits known, partners not).
Then at ANY time, after any pairing-preserving history, all notes together fix at most half of the digits of the records. -/
namespace InWorld
open Module
variable {F U O : Type*} [Field F] [AddCommGroup U] [Module F U] [AddCommGroup O] [Module F O]

def Unpaired {V : Type*} [AddCommGroup V] [Module F V] (B : V → V → F) (W : Submodule F V) : Prop :=
  ∀ x ∈ W, ∀ y ∈ W, B x y = 0

/-- pairing of the whole world: records and rest are different cells -/
def whole (BU : LinearMap.BilinForm F U) (BO : LinearMap.BilinForm F O) (v w : U × O) : F :=
  BU v.1 w.1 + BO v.2 w.2

/-- reading digit `r` after the history `T` is reading digit `T⁻¹ r` at the start -/
theorem pull_back (BU : LinearMap.BilinForm F U) (BO : LinearMap.BilinForm F O) (T : (U × O) ≃ₗ[F] (U × O))
    (keeps : ∀ v w, whole BU BO (T v) (T w) = whole BU BO v w) (r s : U × O) :
    whole BU BO r (T s) = whole BU BO (T.symm r) s := by
  rw [← keeps (T.symm r) s, T.apply_symm_apply]

/-- notes stay unpaired when traced back to the start -/
theorem notes_unpaired (BU : LinearMap.BilinForm F U) (BO : LinearMap.BilinForm F O) (T : (U × O) ≃ₗ[F] (U × O))
    (keeps : ∀ v w, whole BU BO (T v) (T w) = whole BU BO v w) (N : Submodule F (U × O))
    (h : Unpaired (whole BU BO) N) : Unpaired (whole BU BO) (N.map (T.symm : (U × O) →ₗ[F] (U × O))) := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  have := keeps (T.symm a) (T.symm b)
  simp only [T.apply_symm_apply] at this
  simpa [← this] using h a ha b hb

/-- what the notes `R` say about the records alone, using the known digits `K` of the rest -/
def learned (K : Submodule F O) (R : Submodule F (U × O)) : Submodule F U :=
  (R ⊓ (Submodule.prod ⊤ K)).map (LinearMap.fst F U O)

theorem learned_unpaired (BU : LinearMap.BilinForm F U) (BO : LinearMap.BilinForm F O) (K : Submodule F O)
    (hK : Unpaired (fun a b => BO a b) K) (R : Submodule F (U × O)) (hR : Unpaired (whole BU BO) R) :
    Unpaired (fun a b => BU a b) (learned K R) := by
  rintro _ ⟨a, ⟨ha, ha'⟩, rfl⟩ _ ⟨b, ⟨hb, hb'⟩, rfl⟩
  have h := hR a ha b hb
  have k := hK a.2 (Submodule.mem_prod.mp ha').2 b.2 (Submodule.mem_prod.mp hb').2
  simp only [whole] at h
  simp only at k
  rw [k, add_zero] at h
  simpa using h

/-- **At most half, at any time, for all observers and all their notes together.** -/
theorem at_most_half [FiniteDimensional F U] (BU : LinearMap.BilinForm F U) (nd : BU.Nondegenerate)
    (BO : LinearMap.BilinForm F O) (T : (U × O) ≃ₗ[F] (U × O))
    (keeps : ∀ v w, whole BU BO (T v) (T w) = whole BU BO v w)
    (K : Submodule F O) (hK : Unpaired (fun a b => BO a b) K)
    (N : Submodule F (U × O)) (hN : Unpaired (whole BU BO) N) :
    2 * finrank F (learned K (N.map (T.symm : (U × O) →ₗ[F] (U × O)))) ≤ finrank F U := by
  set L := learned K (N.map (T.symm : (U × O) →ₗ[F] (U × O)))
  have hL := learned_unpaired BU BO K hK _ (notes_unpaired BU BO T keeps N hN)
  have le : L ≤ BU.orthogonal L := by
    intro x hx
    rw [LinearMap.BilinForm.mem_orthogonal_iff]
    intro y hy
    exact hL y hy x hx
  have h1 := Submodule.finrank_mono le
  have h2 := LinearMap.BilinForm.finrank_orthogonal nd L
  have h3 := Submodule.finrank_le L
  omega

/-- what one place says and what another, separate place says about the records is unpaired -/
theorem learned_cross (BU : LinearMap.BilinForm F U) (BO : LinearMap.BilinForm F O) (K : Submodule F O)
    (hK : Unpaired (fun a b => BO a b) K) (R R' : Submodule F (U × O))
    (sep : ∀ a ∈ R, ∀ b ∈ R', whole BU BO a b = 0) :
    ∀ x ∈ learned K R, ∀ y ∈ learned K R', BU x y = 0 := by
  rintro _ ⟨a, ⟨ha, ha'⟩, rfl⟩ _ ⟨b, ⟨hb, hb'⟩, rfl⟩
  have h := sep a ha b hb
  have k := hK a.2 (Submodule.mem_prod.mp ha').2 b.2 (Submodule.mem_prod.mp hb').2
  simp only [whole] at h
  simp only at k
  rw [k, add_zero] at h
  simpa using h

/-- **Facts of one split are at most half.** Fact = fixed by the contents of place `R` alone and also by those of a separate place `R'`
(both digits of every cell there may be used). At any time, for places of any size, the facts about the records are at most
half of their digits. Nothing is assumed about what observers can read. -/
theorem facts_at_most_half [FiniteDimensional F U] (BU : LinearMap.BilinForm F U) (nd : BU.Nondegenerate)
    (BO : LinearMap.BilinForm F O) (T : (U × O) ≃ₗ[F] (U × O))
    (keeps : ∀ v w, whole BU BO (T v) (T w) = whole BU BO v w)
    (K : Submodule F O) (hK : Unpaired (fun a b => BO a b) K)
    (R R' : Submodule F (U × O)) (sep : ∀ a ∈ R, ∀ b ∈ R', whole BU BO a b = 0) :
    2 * finrank F (learned K (R.map (T.symm : (U × O) →ₗ[F] (U × O))) ⊓
      learned K (R'.map (T.symm : (U × O) →ₗ[F] (U × O))) : Submodule F U) ≤ finrank F U := by
  set L := (learned K (R.map (T.symm : (U × O) →ₗ[F] (U × O))) ⊓
      learned K (R'.map (T.symm : (U × O) →ₗ[F] (U × O))) : Submodule F U) with hLdef
  have sep' : ∀ a ∈ R.map (T.symm : (U × O) →ₗ[F] (U × O)), ∀ b ∈ R'.map (T.symm : (U × O) →ₗ[F] (U × O)),
      whole BU BO a b = 0 := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    have := keeps (T.symm a) (T.symm b)
    simp only [T.apply_symm_apply] at this
    simpa [← this] using sep a ha b hb
  have hL := learned_cross BU BO K hK _ _ sep'
  have le : L ≤ BU.orthogonal L := by
    intro x hx
    rw [LinearMap.BilinForm.mem_orthogonal_iff]
    intro y hy
    exact hL y hy.1 x hx.2
  have h1 := Submodule.finrank_mono le
  have h2 := LinearMap.BilinForm.finrank_orthogonal nd L
  have h3 := Submodule.finrank_le L
  omega

/-- **Facts = digits found in two different blocks of ONE fixed division of the world (for example: two different cells).**
Together, all facts are at most half of the digits of the records. (If every fact may use its own division, this is false:
`LEAN/grid.py`, four cells in a square, `x` along the rows, `p` along the columns.) -/
theorem facts_in_cells [FiniteDimensional F U] (BU : LinearMap.BilinForm F U) (nd : BU.Nondegenerate)
    (BO : LinearMap.BilinForm F O) (T : (U × O) ≃ₗ[F] (U × O))
    (keeps : ∀ v w, whole BU BO (T v) (T w) = whole BU BO v w)
    (K : Submodule F O) (hK : Unpaired (fun a b => BO a b) K)
    {I : Type*} (R : I → Submodule F (U × O)) (sep : ∀ i j, i ≠ j → ∀ a ∈ R i, ∀ b ∈ R j, whole BU BO a b = 0) :
    2 * finrank F (Submodule.span F {f : U | ∃ i j, i ≠ j ∧
      f ∈ learned K ((R i).map (T.symm : (U × O) →ₗ[F] (U × O))) ∧
      f ∈ learned K ((R j).map (T.symm : (U × O) →ₗ[F] (U × O)))}) ≤ finrank F U := by
  have cross : ∀ i j, i ≠ j → ∀ x ∈ learned K ((R i).map (T.symm : (U × O) →ₗ[F] (U × O))),
      ∀ y ∈ learned K ((R j).map (T.symm : (U × O) →ₗ[F] (U × O))), BU x y = 0 := by
    intro i j ne
    refine learned_cross BU BO K hK _ _ ?_
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    have := keeps (T.symm a) (T.symm b)
    simp only [T.apply_symm_apply] at this
    simpa [← this] using sep i j ne a ha b hb
  set S := {f : U | ∃ i j, i ≠ j ∧ f ∈ learned K ((R i).map (T.symm : (U × O) →ₗ[F] (U × O))) ∧
      f ∈ learned K ((R j).map (T.symm : (U × O) →ₗ[F] (U × O)))}
  have base : ∀ x ∈ S, ∀ y ∈ S, BU x y = 0 := by
    rintro x ⟨i, i', ne, hi, hi'⟩ y ⟨j, _, _, hj, _⟩
    by_cases h : i = j
    · exact cross i' j (fun e => ne (h.trans e.symm)) x hi' y hj
    · exact cross i j h x hi y hj
  have le : Submodule.span F S ≤ BU.orthogonal (Submodule.span F S) := by
    rw [Submodule.span_le]
    intro x hx
    rw [SetLike.mem_coe, LinearMap.BilinForm.mem_orthogonal_iff]
    intro y hy
    change BU y x = 0
    induction hy using Submodule.span_induction with
    | mem y hy => exact base y hy x hx
    | zero => simp
    | add a b _ _ ha hb => simp [ha, hb]
    | smul c a _ ha => simp [ha]
  have h1 := Submodule.finrank_mono le
  have h2 := LinearMap.BilinForm.finrank_orthogonal nd (Submodule.span F S)
  have h3 := Submodule.finrank_le (Submodule.span F S)
  omega

section Wave
variable {ι : Type*} [Fintype ι] {R : Type*} [CommRing R]
open Matrix
/-- one tick of the wave law: (now, before) goes to (sum over neighbours - before, now) -/
def wave (M : Matrix ι ι R) (s : (ι → R) × (ι → R)) : (ι → R) × (ι → R) := (M *ᵥ s.1 - s.2, s.1)
/-- pairing of (now, before) -/
def pairing (s s' : (ι → R) × (ι → R)) : R := s.1 ⬝ᵥ s'.2 - s.2 ⬝ᵥ s'.1
/-- **The wave law with mutual couplings keeps the pairing**, for digits mod any q. -/
theorem wave_keeps (M : Matrix ι ι R) (sym : M.IsSymm) (s s' : (ι → R) × (ι → R)) :
    pairing (wave M s) (wave M s') = pairing s s' := by
  have h : (M *ᵥ s.1) ⬝ᵥ s'.1 = s.1 ⬝ᵥ (M *ᵥ s'.1) := by
    rw [dotProduct_mulVec, ← mulVec_transpose, sym.eq]
  simp only [pairing, wave, sub_dotProduct, dotProduct_sub, h]
  ring
/-- Control: a one-way coupling doesn't. -/
theorem control_one_way : ∃ s s' : (Fin 2 → ZMod 3) × (Fin 2 → ZMod 3),
    pairing (wave !![0, 1; 0, 0] s) (wave !![0, 1; 0, 0] s') ≠ pairing s s' :=
  ⟨(![1, 0], 0), (![0, 1], 0), by decide⟩
end Wave

/-- **The price: no decisions.** `AND` isn't a linear (or affine) function of its two inputs. -/
theorem no_decision : ¬ ∃ a b c : ZMod 2, ∀ x y : ZMod 2, x * y = a * x + b * y + c := by decide

/-- **Control: a helper known in both digits breaks it.** Without the premise on `K`, everything can be learned. -/
theorem control_known_helper : learned (F := F) (U := U) (O := O) ⊤ ⊤ = ⊤ := by
  rw [eq_top_iff]; intro u _
  exact ⟨(u, 0), ⟨trivial, by simp⟩, rfl⟩
end InWorld
#print axioms InWorld.at_most_half
#print axioms InWorld.pull_back
#print axioms InWorld.no_decision
#print axioms InWorld.control_known_helper
#print axioms InWorld.facts_at_most_half
#print axioms InWorld.facts_in_cells
#print axioms InWorld.wave_keeps
#print axioms InWorld.control_one_way
