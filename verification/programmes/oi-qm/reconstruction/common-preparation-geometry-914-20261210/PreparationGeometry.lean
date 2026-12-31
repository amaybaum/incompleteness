import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Data.Fintype.Card

/-! # Complete affine images and sharp preparation spaces -/

namespace PreparationGeometry

variable {K V W : Type*} [Field K]
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- An affine preparation with base point `s` and direction `L`. -/
def coset (s : V) (L : Submodule K V) : Set V := (fun x => s + x) '' (L : Set V)

private theorem image_coset (A : V →ₗ[K] W) (b : W) (s : V) (L : Submodule K V) :
    (fun x => b + A x) '' coset s L = coset (b + A s) (L.map A) := by
  ext y
  constructor
  · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    refine ⟨A x, Submodule.mem_map.mpr ⟨x, hx, rfl⟩, ?_⟩
    change b + A s + A x = b + A (s + x)
    rw [map_add, add_assoc]
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hz
    refine ⟨s + x, ⟨x, hx, rfl⟩, ?_⟩
    change b + A (s + x) = b + A s + A x
    rw [map_add, add_assoc]

private theorem coset_eq_iff (s : V) (H L : Submodule K V) :
    coset s H = coset s L ↔ H = L := by
  constructor
  · intro h
    apply SetLike.coe_injective
    exact (Function.Injective.image_injective (fun _ _ hxy => add_left_cancel hxy)) h
  · rintro rfl
    rfl

private theorem map_eq_iff_sup_inf_ker (A : V →ₗ[K] W) {H L : Submodule K V}
    (hHL : H ≤ L) : H.map A = L.map A ↔ H ⊔ (L ⊓ A.ker) = L := by
  constructor
  · intro hMap
    apply le_antisymm (sup_le hHL inf_le_left)
    intro x hx
    have hAx : A x ∈ H.map A := by
      rw [hMap]
      exact Submodule.mem_map.mpr ⟨x, hx, rfl⟩
    obtain ⟨y, hy, hAy⟩ := Submodule.mem_map.mp hAx
    have hxy : x - y ∈ L ⊓ A.ker :=
      ⟨L.sub_mem hx (hHL hy), LinearMap.mem_ker.mpr (by rw [map_sub, hAy, sub_self])⟩
    exact Submodule.mem_sup.mpr ⟨y, hy, x - y, hxy, by rw [add_comm, sub_add_cancel]⟩
  · intro hSup
    apply le_antisymm (Submodule.map_mono hHL)
    intro z hz
    obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hz
    have hx' : x ∈ H ⊔ (L ⊓ A.ker) := by rwa [hSup]
    obtain ⟨y, hy, d, hd, rfl⟩ := Submodule.mem_sup.mp hx'
    exact Submodule.mem_map.mpr ⟨y, hy, by rw [map_add, LinearMap.mem_ker.mp hd.2, add_zero]⟩

/-- A smaller preparation retains the whole prescribed affine image at every cut exactly when
its sharp space has the stated intersection with each cut's pulled-back constraints. Each cut
may have a different target report and receiver space. -/
theorem simultaneous_affine_image_iff_dual {I : Type*} {Y : I → Type*}
    [∀ i, AddCommGroup (Y i)] [∀ i, Module K (Y i)] (A : ∀ i, V →ₗ[K] Y i)
    (b : ∀ i, Y i) (s : V) {H L : Submodule K V} (hHL : H ≤ L) :
    (∀ i, (fun x => b i + A i x) '' coset s H = (fun x => b i + A i x) '' coset s L) ↔
      ∀ i, H.dualAnnihilator ⊓ (L ⊓ (A i).ker).dualAnnihilator = L.dualAnnihilator := by
  apply forall_congr'
  intro i
  rw [image_coset, image_coset, coset_eq_iff, map_eq_iff_sup_inf_ker (A i) hHL,
    ← Submodule.dualAnnihilator_sup_eq, Subspace.dualAnnihilator_inj]

/-- A finite law on the translated stock is counted in direction coordinates. -/
def affinePreimage (A : V →ₗ[K] W) (b : W) (s : V) (H : Submodule K V) (y : W) : Type _ :=
  {x : H // b + A (s + (x : V)) = y}

private def affinePreimageEquivKer (A : V →ₗ[K] W) (b : W) (s : V) (H : Submodule K V)
    (y : W) (x₀ : affinePreimage A b s H y) : affinePreimage A b s H y ≃ (A.comp H.subtype).ker where
  toFun x := ⟨x.val - x₀.val, by
    have hEq : b + A (s + (x.val : V)) = b + A (s + (x₀.val : V)) :=
      x.property.trans x₀.property.symm
    have hAx : A (x.val : V) = A (x₀.val : V) := by
      rw [map_add, map_add] at hEq
      exact add_left_cancel (add_left_cancel hEq)
    apply LinearMap.mem_ker.mpr
    change A ((x.val : V) - (x₀.val : V)) = 0
    rw [map_sub, hAx, sub_self]⟩
  invFun d := ⟨x₀.val + d.val, by
    have hAd : A (d.val : V) = 0 := LinearMap.mem_ker.mp d.property
    change b + A (s + ((x₀.val : V) + (d.val : V))) = y
    rw [← add_assoc, map_add, hAd, add_zero]
    exact x₀.property⟩
  left_inv x := Subtype.ext (by
    change x₀.val + (x.val - x₀.val) = x.val
    rw [add_comm, sub_add_cancel])
  right_inv d := Subtype.ext (by
    change x₀.val + d.val - x₀.val = d.val
    rw [add_comm x₀.val, add_sub_cancel_right])

/-- Every nonempty preimage has the same size, the size of the restricted kernel. This gives
uniform image weights for a uniform affine preparation. -/
theorem card_affinePreimage_of_nonempty [Finite V] (A : V →ₗ[K] W) (b : W) (s : V)
    (H : Submodule K V) (y : W) (hy : Nonempty (affinePreimage A b s H y)) :
    Nat.card (affinePreimage A b s H y) = Nat.card ((A.comp H.subtype).ker) := by
  obtain ⟨x₀⟩ := hy
  let countPreimage : Fintype (affinePreimage A b s H y) := @Fintype.ofFinite _ (by
    unfold affinePreimage
    infer_instance)
  let countKernel := Fintype.ofFinite ((A.comp H.subtype).ker : Type _)
  rw [@Nat.card_eq_fintype_card _ countPreimage, @Nat.card_eq_fintype_card _ countKernel]
  exact @Fintype.card_congr _ _ countPreimage countKernel (affinePreimageEquivKer A b s H y x₀)

end PreparationGeometry

#print axioms PreparationGeometry.simultaneous_affine_image_iff_dual
#print axioms PreparationGeometry.card_affinePreimage_of_nonempty
