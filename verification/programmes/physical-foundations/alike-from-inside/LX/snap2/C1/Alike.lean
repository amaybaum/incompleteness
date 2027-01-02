import Three
/-! LIKENESS AND THE EIGHT RULES.  Core Lean; builds on `Three.lean` of round #2185.
Two preparations are *alike* if all single answers on the three bodies, taken together with the notes, have the same law.
Question: if the eight rules are only known for bodies that were prepared *independently*, when do they hold for linked and sorted bodies too? -/
set_option linter.unusedSectionVars false
namespace Three
open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] (W : World R)

/-- same law of single answers and notes, for every choice of the three questions -/
def Alike (u v : W.Prep) : Prop := ∀ q f, (W.single u q).avg f = (W.single v q).avg f

/-- `mix k u v`: one part of u with k parts of v. Averages mix, and an act on a mixture acts on its parts. -/
structure Mixing where
  mix : Nat → W.Prep → W.Prep → W.Prep
  single : ∀ (k : Nat) u v q f, ((k : R) + 1) * (W.single (mix k u v) q).avg f = (W.single u q).avg f + (k : R) * (W.single v q).avg f
  full : ∀ (k : Nat) u v p q f, ((k : R) + 1) * (W.full (mix k u v) p q).avg f = (W.full u p q).avg f + (k : R) * (W.full v p q).avg f
  read : ∀ b k u v, W.read b (mix k u v) = mix k (W.read b u) (W.read b v)
  turn : ∀ b k u v, W.turn b (mix k u v) = mix k (W.turn b u) (W.turn b v)

/-- **The extension principle.** What is alike in all single answers is alike for a full comparison, and is still alike after a reading or a turn. -/
structure StaysAlike : Prop where
  full : ∀ u v, Alike W u v → ∀ p q f, (W.full u p q).avg f = (W.full v p q).avg f
  read : ∀ u v, Alike W u v → ∀ b, Alike W (W.read b u) (W.read b v)
  turn : ∀ u v, Alike W u v → ∀ b, Alike W (W.turn b u) (W.turn b v)

/-- **Dilution.** Every preparation, mixed with enough unlinked bodies, is alike to a mixture of unlinked bodies. (`Ind`: mixtures of independently prepared bodies.) -/
def Dilutes (M : Mixing W) (Ind : W.Prep → Prop) : Prop := ∀ w, ∃ k u v, Ind u ∧ Ind v ∧ Alike W (M.mix k w v) u

/-- The step behind everything: two averages that respect mixing and likeness, and agree on unlinked bodies, agree on all. -/
theorem spreads {W : World R} {M : Mixing W} {Ind : W.Prep → Prop} (D : Dilutes W M Ind) (F G : W.Prep → R)
    (mF : ∀ (k : Nat) u v, ((k:R)+1) * F (M.mix k u v) = F u + (k:R) * F v) (mG : ∀ (k : Nat) u v, ((k:R)+1) * G (M.mix k u v) = G u + (k:R) * G v)
    (aF : ∀ u v, Alike W u v → F u = F v) (aG : ∀ u v, Alike W u v → G u = G v) (h : ∀ w, Ind w → F w = G w) : ∀ w, F w = G w := by
  intro w
  obtain ⟨k, u, v, iu, iv, a⟩ := D w
  have h1 := mF k w v; have h2 := mG k w v
  rw [aF _ _ a, h u iu, h v iv] at h1; rw [aG _ _ a] at h2
  grind

theorem near0 {a b : R} : Near a b 0 ↔ a = b := by
  unfold Near; constructor
  · intro h; have h1 := h.1; have h2 := h.2; grind
  · intro h; subst h; constructor <;> grind
theorem sure0 {Ω : Type} (L : Law R Ω) {f : Ω → Int} (pm : PM f) : Sure L f 0 ↔ L.avg f = 1 := by
  have m := L.mono f (fun _ => 1) (fun x => by rcases pm x with h | h <;> simp [h])
  rw [L.one] at m; unfold Sure; constructor
  · intro h; grind
  · intro h; rw [h]; grind

/-- The rules, demanded for unlinked bodies only. -/
structure RulesFor (σ : Pair → Int) (Ind : W.Prep → Prop) : Prop where
  product : ∀ w, Ind w → ∀ p q, Sure (W.full w p q) (fun x => σ p * (sg x.xx * (sg x.yy * sg x.zz))) 0
  sumRule : ∀ w, Ind w → ∀ p A q t i j, Near ((W.full w p q).avg fun x => x.prod (some A) t i j) ((W.single w (ask p A q)).avg fun x => x.prod p true t i j) 0
  silent : ∀ w, Ind w → ∀ p c q q' i j, Near ((W.full w p q).avg fun x => x.prod c false i j) ((W.full w p q').avg fun x => x.prod c false i j) 0
  repeatable : ∀ w, Ind w → ∀ k q, Sure (W.full (W.read k w) (of k) q) (fun x => sg (if k then x.m else x.n) * sg x.zz) 0
  gentlePair : ∀ w, Ind w → ∀ k c q t j, Near ((W.full (W.read k w) (of k) q).avg fun x => x.prod c t (k && j) (!k && j)) ((W.full w (of k) q).avg fun x => x.prod c t (k && j) (!k && j)) 0
  gentleOverlap : ∀ w, Ind w → ∀ k q t1 t2 t3 j, Near ((W.single (W.read k w) (ask (of k) .Z q)).avg fun x => x.all t1 t2 t3 (k && j) (!k && j)) ((W.single w (ask (of k) .Z q)).avg fun x => x.all t1 t2 t3 (k && j) (!k && j)) 0
  turn : ∀ w, Ind w → ∀ q t1 t2 t3 i j, Near ((W.single (W.turn .one w) q).avg fun x => x.all t1 t2 t3 i j) ((W.single w (old .one q)).avg fun x => sign .one q t1 t2 t3 * x.all t1 t2 t3 i j) 0

section
variable {W} {σ : Pair → Int} {Ind : W.Prep → Prop} {M : Mixing W} (D : Dilutes W M Ind) (A : StaysAlike W) (r : RulesFor W σ Ind)
include D A r
theorem linked_sumRule : SumRule W 0 := fun w p c q t i j => near0.2 <|
  spreads D (fun w => (W.full w p q).avg _) (fun w => (W.single w _).avg _) (fun _ _ _ => M.full ..) (fun _ _ _ => M.single ..)
    (fun u v a => A.full u v a ..) (fun u v a => a ..) (fun w h => near0.1 (r.sumRule w h p c q t i j)) w
theorem linked_silent : Silent W 0 := fun w p c q q' i j => near0.2 <|
  spreads D (fun w => (W.full w p q).avg _) (fun w => (W.full w p q').avg _) (fun _ _ _ => M.full ..) (fun _ _ _ => M.full ..)
    (fun u v a => A.full u v a ..) (fun u v a => A.full u v a ..) (fun w h => near0.1 (r.silent w h p c q q' i j)) w
theorem linked_gentlePair : GentlePair W 0 := fun w k c q t j => near0.2 <|
  spreads D (fun w => (W.full (W.read k w) (of k) q).avg _) (fun w => (W.full w (of k) q).avg _) (fun _ _ _ => by rw [M.read]; exact M.full ..) (fun _ _ _ => M.full ..)
    (fun u v a => A.full _ _ (A.read u v a k) ..) (fun u v a => A.full u v a ..) (fun w h => near0.1 (r.gentlePair w h k c q t j)) w
theorem linked_gentleOverlap : GentleOverlap W 0 := fun w k q t1 t2 t3 j => near0.2 <|
  spreads D (fun w => (W.single (W.read k w) _).avg _) (fun w => (W.single w _).avg _) (fun _ _ _ => by rw [M.read]; exact M.single ..) (fun _ _ _ => M.single ..)
    (fun u v a => A.read u v a k ..) (fun u v a => a ..) (fun w h => near0.1 (r.gentleOverlap w h k q t1 t2 t3 j)) w
theorem linked_turn : Turn W .one 0 := fun w q t1 t2 t3 i j => near0.2 <|
  spreads D (fun w => (W.single (W.turn .one w) q).avg _) (fun w => (W.single w _).avg _) (fun _ _ _ => by rw [M.turn]; exact M.single ..) (fun _ _ _ => M.single ..)
    (fun u v a => A.turn u v a .one ..) (fun _ _ a => a ..) (fun w h => near0.1 (r.turn w h q t1 t2 t3 i j)) w
theorem linked_repeatable : Repeatable W 0 := fun w k q => by
  have pm : PM fun x : Full => sg (if k then x.m else x.n) * sg x.zz := fun x => by cases x; rename_i a b c d e f; revert k a b c d e f; decide
  refine (sure0 _ pm).2 ?_
  exact spreads D (fun w => (W.full (W.read k w) (of k) q).avg _) (fun _ => 1) (fun _ _ _ => by rw [M.read]; exact M.full ..) (fun _ _ _ => by grind)
    (fun u v a => A.full _ _ (A.read u v a k) ..) (fun _ _ _ => rfl) (fun w h => (sure0 _ pm).1 (r.repeatable w h k q)) w
theorem linked_product (pm : ∀ p, σ p = 1 ∨ σ p = -1) : Product W σ 0 := fun w p q => by
  have pm : PM fun x : Full => σ p * (sg x.xx * (sg x.yy * sg x.zz)) := fun x => by
    cases x; rename_i a b c d e f; rcases pm p with h | h <;> rw [h] <;> revert a b c d e f <;> decide
  refine (sure0 _ pm).2 ?_
  exact spreads D (fun w => (W.full w p q).avg _) (fun _ => 1) (fun _ _ _ => M.full ..) (fun _ _ _ => by grind)
    (fun u v a => A.full u v a ..) (fun _ _ _ => rfl) (fun w h => (sure0 _ pm).1 (r.product w h p q)) w

/-- **From independent bodies to the sign.** The rules are asked of unlinked bodies only; X can be made sure on three bodies; what is alike stays alike; links dilute. Then the triangle is odd. -/
theorem odd_from_alike (pm : ∀ p, σ p = 1 ∨ σ p = -1) (S : Start W 0) : σ .p12 * σ .p13 * σ .p23 = -1 :=
  triangle_odd pm S (linked_sumRule D A r) (linked_silent D A r) (linked_product D A r pm) (linked_gentlePair D A r) (linked_gentleOverlap D A r) (linked_repeatable D A r) (linked_turn D A r)
end

/-! ### Constant product: it is enough that no act changes the product -/
/-- the world left when only preparations with a property are admitted that every act keeps -/
def World.only (K : W.Prep → Prop) (s : K W.start) (t : ∀ b w, K w → K (W.turn b w)) (r : ∀ k w, K w → K (W.read k w)) : World R where
  Prep := {w // K w}
  start := ⟨_, s⟩
  turn b w := ⟨_, t b w w.2⟩
  read k w := ⟨_, r k w w.2⟩
  single w := W.single w.1
  full w := W.full w.1
/-- **Conserved instead of constant.** Let different pairs, or the same pair in different runs, have different products. If runs can be sorted so that X is sure on three bodies and
each pair's product is a definite sign σ, and neither the two readings nor a quarter turn of body 1 ever changes it, then these signs multiply to −1. -/
theorem conserved_enough {σ : Pair → Int} (pm : ∀ p, σ p = 1 ∨ σ p = -1) (K : W.Prep → Prop) (s : K W.start) (t : ∀ b w, K w → K (W.turn b w)) (r : ∀ k w, K w → K (W.read k w))
    (keeps : ∀ w, K w → ∀ p q, Sure (W.full w p q) (fun x => σ p * (sg x.xx * (sg x.yy * sg x.zz))) 0)
    (S : Start W 0) (L : SumRule W 0) (I : Silent W 0) (G : GentlePair W 0) (O : GentleOverlap W 0) (P : Repeatable W 0) (T : Turn W .one 0) : σ .p12 * σ .p13 * σ .p23 = -1 :=
  triangle_odd (W := W.only K s t r) pm S (fun w => L w.1) (fun w => I w.1) (fun w => keeps w.1 w.2) (fun w => G w.1) (fun w => O w.1) (fun w => P w.1) (fun w => T w.1)
end Three
#print axioms Three.odd_from_alike
#print axioms Three.linked_sumRule
#print axioms Three.linked_gentleOverlap
#print axioms Three.conserved_enough
