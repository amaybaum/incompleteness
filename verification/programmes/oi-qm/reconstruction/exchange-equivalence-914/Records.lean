import Exchange

/-!
# Sharing a trial and sharing the mean score

Component profiles are considered before the independent routing draw
is averaged out. The angular domain in the regular case is the open
interval, which has full probability for each of the three interventions.
-/

namespace Exchange
open Std Lean.Grind

variable {K Ω : Type} [CommRing K] [LE K] [LT K]

/-- Consequences of full support, continuity of the sine and the
intermediate value property of the cosine. -/
structure Regular (t : Profile Ω K) where
  around : Ω → (Ω → Prop) → Prop
  full : ∀ i v, around i v → ¬t.ae (fun j => ¬v j)
  spread : ∀ i, t.p.q i ≠ 0 → around i (fun j => t.p.q j ≠ 0)
  between : ∀ i j, t.p.c i = 1 → t.p.c j = -1 → ∃ k, t.p.c k = 0

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem ends {c : K} (h : c*c = 1) : c = 1 ∨ c = -1 := by
  by_cases one : c = 1
  · exact Or.inl one
  right
  have a : 0 ≤ (c-1)*(c-1) := TwoReads.square _
  have b : (c-1)*(c+1) = 0 := by grind
  have u : c < 1 := by grind
  have pos : 0 < 1-c := by grind
  by_cases lo : c + 1 < 0
  · have := OrderedRing.mul_lt_mul_of_pos_left lo pos
    grind
  by_cases hi : 0 < c + 1
  · have := OrderedRing.mul_lt_mul_of_pos_left hi pos
    grind
  grind

theorem fixed {t : Profile Ω K} (r : Regular t) (h : t.routed) :
    (∀ i, t.p.c i = 1) ∨ (∀ i, t.p.c i = -1) := by
  have q (i : Ω) : t.p.q i = 0 := by
    apply Classical.byContradiction
    intro bad
    apply r.full i _ (r.spread i bad)
    exact t.lift _ _ h (fun _ _ eq ne => ne eq)
  have unit (i : Ω) : t.p.c i * t.p.c i = 1 := by
    have := t.p.circle i
    rw [q i] at this
    grind
  by_cases e : ∃ i, t.p.c i = 1
  · obtain ⟨i, ei⟩ := e
    left
    intro j
    rcases ends (unit j) with h1 | h2
    · exact h1
    obtain ⟨k, hk⟩ := r.between i j ei h2
    have := unit k
    rw [hk] at this
    grind
  right
  intro j
  exact (ends (unit j)).resolve_left (fun eq => e ⟨j,eq⟩)

/-- Trials index the base and the two flips, with the same nuisance
draws. The two output functions may include rotations, meters, local
coins, decision tables, enable flags and retention. -/
theorem noJoint {t : Profile Ω K} (r : Regular t) (h : t.routed)
    {Trial Pulse B C : Type} (i : Trial → Ω) (S D : Trial → Pulse) (d : Pulse)
    (straight : ∀ x, t.p.c (i x) = 1 → D x = d)
    (swap : ∀ x, t.p.c (i x) = -1 → S x = d)
    (readB : Pulse → B) (readC : Pulse → C) (base flipB flipC : Trial) :
    readB (D base) = readB (D flipB) ∨ readC (S base) = readC (S flipC) := by
  rcases fixed r h with always | always
  · left
    rw [straight base (always _), straight flipB (always _)]
  right
  rw [swap base (always _), swap flipC (always _)]

/-- The rows are indexed by the raw sign and columns by the declared
answer. Missing row mass gets zero credit. -/
structure Decoder (K : Type) [CommRing K] [LE K] where
  pp : K
  pn : K
  np : K
  nn : K
  pp0 : 0 ≤ pp
  pn0 : 0 ≤ pn
  np0 : 0 ≤ np
  nn0 : 0 ≤ nn
  positive : pp + pn ≤ 1
  negative : np + nn ≤ 1

def Decoder.scores (d : Decoder K) (p w : K) : Prop :=
  4*w = (1+p)*d.pp + (1-p)*d.pn + (1-p)*d.np + (1+p)*d.nn

theorem single (d : Decoder K) {s p w : K}
    (lo : -s ≤ p) (hi : p ≤ s) (hit : d.scores p w) : 2*w ≤ 1+s := by
  unfold Decoder.scores at hit
  have a : 0 ≤ 1+s := by grind
  have b : 1-p ≤ 1+s := by grind
  have c : 1+p ≤ 1+s := by grind
  have pp := OrderedRing.mul_le_mul_of_nonneg_right c d.pp0
  have nn := OrderedRing.mul_le_mul_of_nonneg_right c d.nn0
  have np := OrderedRing.mul_le_mul_of_nonneg_right b d.np0
  have pn := OrderedRing.mul_le_mul_of_nonneg_right b d.pn0
  have pos := OrderedRing.mul_le_mul_of_nonneg_left d.positive a
  have neg := OrderedRing.mul_le_mul_of_nonneg_left d.negative a
  grind

/-- A fixed request pair and program, after averaging the input bits.
The sum bound survives averaging requests and program choices. -/
theorem blind (b c : Decoder K) {α β r p q u v : K}
    (total : α + β = 1)
    (blo : -(β*r) ≤ p) (bhi : p ≤ β*r) (bhit : b.scores p u)
    (clo : -(α*r) ≤ q) (chi : q ≤ α*r) (chit : c.scores q v) :
    2*(u+v) ≤ 2+r := by
  have first := single b blo bhi bhit
  have last := single c clo chi chit
  have sum := congrArg (fun z => z*r) total
  grind

end Exchange

#print axioms Exchange.ends
#print axioms Exchange.fixed
#print axioms Exchange.noJoint
#print axioms Exchange.single
#print axioms Exchange.blind
