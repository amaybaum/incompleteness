import Exact
import Support

/- Synthesis of I, III and IV. The finite rejection event may have a
   different time, footprint and randomized response for every question. -/
namespace FiniteEvents
open Lean.Grind Four IV
variable {R S E C X : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Given an uncountable family of sharp sources, exact recorded
    endpoints cannot all have these finite affine rejection witnesses.
    pointerLoss is the unconditional no probability. "sandwich" expresses
    that a marginal difference cannot exceed the disagreement probability. -/
theorem no_operational (M : Model R S E C)
    (rec : StreamBit → C) (pointerLoss : StreamBit → S → R)
    (sandwich : ∀ a s,
      1-p M (rec a) s-M.err (rec a) s ≤ pointerLoss a s ∧
      pointerLoss a s ≤ 1-p M (rec a) s+M.err (rec a) s)
    (event : StreamBit → Nat → S → R)
    (sub : ∀ a n s, 0 ≤ event a n s ∧ event a n s ≤ pointerLoss a s)
    (eventually : ∀ a s, 0 < pointerLoss a s → ∃ n, 0 < event a n s)
    (patch : Nat → List X) (law : Nat → StreamBit → X → R)
    (index : StreamBit → Nat → Nat) (response : StreamBit → Nat → X → R)
    (hp : ∀ i a x, 0 ≤ law i a x) (hf : ∀ a n x, 0 ≤ response a n x)
    (factor : ∀ a n b, event a n (M.a (rec b)) =
      loss (patch (index a n)) (law (index a n) b) (response a n))
    (interior : ∀ a b, b ≠ a → ∀ n, ∃ z w, 0 < w ∧ w ≤ 1 ∧
      event a n (M.a (rec a)) + event a n (M.a (rec b)) =
        2*(w*event a n (M.b (rec a)) + (1-w)*event a n z)) : False := by
  have exactP (a : StreamBit) (s : S) :
      pointerLoss a s = 1-p M (rec a) s := by
    have h := sandwich a s
    rw [same] at h
    grind
  have pos (a : StreamBit) : 0 < pointerLoss a (M.b (rec a)) := by
    rw [exactP,p,M.pZero]
    grind
  let n (a : StreamBit) := Classical.choose (eventually a _ (pos a))
  have active (a : StreamBit) : 0 < event a (n a) (M.b (rec a)) :=
    Classical.choose_spec (eventually a _ (pos a))
  apply noStreamFamily patch law (fun a => index a (n a)) (fun a => response a (n a))
    (fun a => event a (n a) (M.b (rec a))) hp (fun a => hf a (n a)) _ active
  · intro a b ne
    obtain ⟨z,w,hw,hu,eq⟩ := interior a b ne (n a)
    have hn := OrderedRing.mul_nonneg (show 0 ≤ 1-w by grind) (sub a (n a) z).1
    refine ⟨2*w,2*((1-w)*event a (n a) z),by grind,by grind,?_⟩
    rw [← factor,← factor]
    grind
  · intro a
    rw [← factor]
    have h := sub a (n a) (M.a (rec a))
    rw [exactP,p,M.pOne] at h
    grind
end FiniteEvents
#print axioms FiniteEvents.no_operational
