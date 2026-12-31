import QMR.Basic
namespace QMR
/-- Heart of B2 for finite parts: if the pair effect `w` lies in `V1` for each fixed part of cell 2 and in
`V2` for each fixed part of cell 1, a difference `μ` unseen by all products of single effects is unseen by `w`. -/
theorem lt_of_fill {A B : Type*} [Fintype A] [DecidableEq A] [Fintype B] (w μ : A → B → ℝ)
    (V1 : Submodule ℝ (A → ℝ)) (V2 : Submodule ℝ (B → ℝ))
    (h1 : ∀ b, (fun a => w a b) ∈ V1) (h2 : ∀ a, w a ∈ V2)
    (hμ : ∀ f ∈ V1, ∀ g ∈ V2, ∑ a, ∑ b, f a * g b * μ a b = 0) :
    ∑ a, ∑ b, w a b * μ a b = 0 := by
  obtain ⟨P, hP⟩ := V1.subtype.exists_leftInverse_of_injective (by simp)
  let Q : (A → ℝ) →ₗ[ℝ] (A → ℝ) := V1.subtype ∘ₗ P
  have hQ : ∀ f ∈ V1, Q f = f := fun f hf => by
    have := LinearMap.congr_fun hP ⟨f, hf⟩
    simp only [LinearMap.comp_apply, LinearMap.id_apply, Submodule.subtype_apply] at this
    simp [Q, this]
  have key : ∀ a b, w a b = ∑ c, w c b * Q (Pi.single c 1) a := fun a b => by
    have e := congrFun (hQ _ (h1 b)) a
    have d : (fun a => w a b) = ∑ c, w c b • (Pi.single c (1 : ℝ) : A → ℝ) := by
      ext x; simp [Finset.sum_apply, Pi.single_apply]
    rw [d, map_sum] at e
    simp only [map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at e
    rw [e]
  calc ∑ a, ∑ b, w a b * μ a b
      = ∑ a, ∑ b, ∑ c, Q (Pi.single c 1) a * w c b * μ a b := by
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        rw [key a b, Finset.sum_mul]
        exact Finset.sum_congr rfl fun c _ => by ring
    _ = ∑ c, ∑ a, ∑ b, Q (Pi.single c 1) a * w c b * μ a b := by
        rw [Finset.sum_comm]
        exact (Finset.sum_congr rfl fun b _ => Finset.sum_comm).trans
          (Finset.sum_comm.trans (Finset.sum_congr rfl fun c _ => Finset.sum_comm))
    _ = 0 := Finset.sum_eq_zero fun c _ => hμ _ (P (Pi.single c 1)).2 _ (h2 c)
end QMR
#print axioms QMR.lt_of_fill
