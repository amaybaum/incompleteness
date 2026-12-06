import OIBridge.DenseOrbit

/-!
# FINCAP-1 (#1070): finite test families and the product-test cone of the ball

The statements are those registered in §3.1 of this directory's `PLAN.md`.
-/

namespace OIBridge.FinCapCone

open Set KInfFoundations OrbitGeneration TransitiveBody CompositeDimension CompositeInterface
open EffectSpace K2Guard

-- T-A1core (T): the closed ball is not cut out by finitely many affine half-spaces, d ≥ 2.
theorem eball_ne_halfspaces {d : ℕ} (hd : 2 ≤ d) (F : Finset ((Fin d → ℝ) →ᵃ[ℝ] ℝ)) :
    {x : Fin d → ℝ | ∀ a ∈ F, 0 ≤ a x} ≠ eball d := by
  sorry

-- T-A1 (T): no finite family of tests gives the ball's product-test cone, d ≥ 2.
theorem finite_avail_cone_ne {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hA : A.Finite) : maxConeOf A ≠ maxCone (eball d) := by
  sorry

-- T-A1c (T, corollaries): exact K1 needs infinitely many available tests.
theorem avail_infinite_of_cone_eq {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (h : maxConeOf A = maxCone (eball d)) : A.Infinite := by
  sorry
theorem avail_infinite_of_V4 {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} {avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) (hV4 : SeedOrbitAvailable G r avail) : avail.Infinite := by
  sorry
theorem seedOrbit_infinite {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) : (seedOrbit G r).Infinite := by
  sorry

-- C-A1 (CC): at d = 1 two tests suffice, so `2 ≤ d` is load-bearing in T-A1 and T-A1core.
theorem bit_cone_finite :
    maxConeOf ({sharpEff (fun _ => 1), sharpEff (fun _ => -1)} : Set ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ))
      = maxCone (eball 1) := by
  sorry
theorem eball_one_halfspaces :
    ∃ F : Finset ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ), {x : Fin 1 → ℝ | ∀ a ∈ F, 0 ≤ a x} = eball 1 := by
  sorry

-- C-A2 (C, existing): an infinite family, and a countable one, attain equality.
--   `maxConeOf_sharpFamily` (EffectSpace:549), `countable_seedOrbit_cone` (DenseOrbit:403),
--   re-checked by `#print axioms` in this file.

-- C-A3 (C, non-vacuity of T-A1c): the hypotheses of `avail_infinite_of_V4` hold together at
-- every d ≥ 2, with `fullAut d`, the seed `sharpEff (axisVec _)` and `sharpUnitFamily d`
-- (from `not_fullEffects_of_orbit`, EffectSpace:762).
theorem v4_hyps_jointly {d : ℕ} (hd : 2 ≤ d) :
    ∃ (G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))) (r : (Fin d → ℝ) →ᵃ[ℝ] ℝ)
      (avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)),
      PreservesBody (eball d) G ∧ SharpSeed (eball d) r ∧ BoundaryTransitive (eball d) G ∧
        SeedOrbitAvailable G r avail ∧ EffectsOn (eball d) avail := by
  sorry

end OIBridge.FinCapCone

#print axioms OIBridge.FinCapCone.eball_ne_halfspaces
#print axioms OIBridge.FinCapCone.finite_avail_cone_ne
#print axioms OIBridge.FinCapCone.avail_infinite_of_cone_eq
#print axioms OIBridge.FinCapCone.avail_infinite_of_V4
#print axioms OIBridge.FinCapCone.seedOrbit_infinite
#print axioms OIBridge.FinCapCone.bit_cone_finite
#print axioms OIBridge.FinCapCone.eball_one_halfspaces
#print axioms OIBridge.EffectSpace.maxConeOf_sharpFamily
#print axioms OIBridge.DenseOrbit.countable_seedOrbit_cone
#print axioms OIBridge.FinCapCone.v4_hyps_jointly
