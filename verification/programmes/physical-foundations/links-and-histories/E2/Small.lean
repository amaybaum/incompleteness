/-! Three small theorems (E2, core Lean, rational numbers) -/
namespace Divide
/-- start and middle agree with chance ¾; start and end agree with chance p (both starts alike). a, b: chance of "yes" at the end given yes, no in the middle.
Such chances exist exactly for ¼ ≤ p ≤ ¾: the process is *formally* divisible at the middle. -/
theorem formal (p : Rat) : (∃ a b : Rat, 0 ≤ a ∧ a ≤ 1 ∧ 0 ≤ b ∧ b ≤ 1 ∧ a * (3/4) + b * (1/4) = p ∧ a * (1/4) + b * (3/4) = 1 - p) ↔ (1/4 ≤ p ∧ p ≤ 3/4) := by
  constructor
  · rintro ⟨a, b, a0, a1, b0, b1, e, f⟩; constructor <;> grind
  · rintro ⟨h, k⟩; refine ⟨2*p - 1/2, 3/2 - 2*p, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- with p = 5/8 + 3/8·v·c (v: coherence left, c: cosine of the phase): formal for every phase exactly if v ≤ 1/3 -/
theorem formal_every (v : Rat) (v0 : 0 ≤ v) :
    (∀ c : Rat, -1 ≤ c → c ≤ 1 → 1/4 ≤ 5/8 + 3/8 * (v * c) ∧ 5/8 + 3/8 * (v * c) ≤ 3/4) ↔ v ≤ 1/3 := by
  constructor
  · intro h; have := (h 1 (by grind) (by grind)).2; grind
  · intro h c c0 c1
    have a : v * c ≤ v * 1 := Rat.mul_le_mul_of_nonneg_left c1 v0
    have b : v * (-1) ≤ v * c := Rat.mul_le_mul_of_nonneg_left c0 v0
    constructor <;> grind
/-- real division (what asking the way would give, 5/8) for every phase exactly if no coherence is left -/
theorem real_every (v : Rat) : (∀ c : Rat, -1 ≤ c → c ≤ 1 → 5/8 + 3/8 * (v * c) = 5/8) ↔ v = 0 := by
  constructor
  · intro h; have := h 1 (by grind) (by grind); grind
  · intro h c _ _; subst h; grind
end Divide

namespace Trade
/-- Record against return. Four groups of runs (old answer s = ±, note m = ±) with shares q₁…q₄; x, z: averages of a returned body of the group for the OLD question and for the WAY,
already multiplied by s and by m. V = average of s·x (how well the old answer comes back), D = average of m·z (how well the note fits the way).
If every group obeys a limit α·x + β·z ≤ h, so does the pair (V, D): the trade-off is the limit for ONE body. -/
theorem line (α β h : Rat) (q x z : Fin 4 → Rat) (q0 : ∀ i, 0 ≤ q i) (q1 : q 0 + q 1 + q 2 + q 3 = 1) (lim : ∀ i, α * x i + β * z i ≤ h) :
    α * (q 0 * x 0 + q 1 * x 1 + q 2 * x 2 + q 3 * x 3) + β * (q 0 * z 0 + q 1 * z 1 + q 2 * z 2 + q 3 * z 3) ≤ h := by
  have k := fun i => Rat.mul_le_mul_of_nonneg_left (lim i) (q0 i)
  have a := k 0; have b := k 1; have c := k 2; have d := k 3
  have e : q 0 * h + q 1 * h + q 2 * h + q 3 * h = h := by rw [← Rat.add_mul, ← Rat.add_mul, ← Rat.add_mul, q1, Rat.one_mul]
  grind
/-- disc for one body ⇒ V² + D² ≤ 1 -/
theorem circle (q x z : Fin 4 → Rat) (q0 : ∀ i, 0 ≤ q i) (q1 : q 0 + q 1 + q 2 + q 3 = 1) (disc : ∀ i, x i * x i + z i * z i ≤ 1) :
    let V := q 0 * x 0 + q 1 * x 1 + q 2 * x 2 + q 3 * x 3; let D := q 0 * z 0 + q 1 * z 1 + q 2 * z 2 + q 3 * z 3; V * V + D * D ≤ 1 := by
  intro V D
  have sq : ∀ r : Rat, 0 ≤ r * r := fun r => by
    rcases Rat.le_total (a := 0) (b := r) with h | h
    · exact Rat.mul_nonneg h h
    · have := Rat.mul_nonneg (show 0 ≤ -r by grind) (show 0 ≤ -r by grind); grind
  have := line V D ((V * V + D * D + 1) / 2) q x z q0 q1 (fun i => by have a := sq (V - x i); have b := sq (D - z i); have c := disc i; grind)
  have e : V * V + D * D ≤ (V * V + D * D + 1) / 2 := this
  grind
end Trade

namespace Third
/-- Marks on three ways as acts D₁ D₂ D₃ that can be added and followed by one another. Any two different marks together tell all three ways apart (T).
Then the third-order term 1 − D₁ − D₂ − D₃ + 2T is exactly what EACH of the three marks destroys. -/
theorem meaning {R : Type} [Lean.Grind.Ring R] (D₁ D₂ D₃ T : R) (a : D₁ * D₂ = T) (b : D₂ * D₃ = T) (c : D₁ * D₃ = T) (d : T * D₃ = T) :
    (1 - D₁) * (1 - D₂) * (1 - D₃) = 1 - D₁ - D₂ - D₃ + 2 * T := by
  have h1 : (1 - D₁) * (1 - D₂) = 1 - D₁ - D₂ + D₁ * D₂ := by grind
  have h2 : (1 - D₁ - D₂ + T) * (1 - D₃) = 1 - D₁ - D₂ + T - D₃ + D₁ * D₃ + D₂ * D₃ - T * D₃ := by grind
  rw [h1, a, h2, b, c, d]; grind
/-- key world: the ways carry bits with even sum; a mark replaces the bit by a coin r; yes = even sum. Counts out of 32. -/
def yes (mark : Fin 3 → Bool) : Nat := (List.finRange 32).countP fun n =>
  let a := n.val.testBit 0; let b := n.val.testBit 1; let r := fun i : Nat => n.val.testBit (2 + i)
  !(xor (xor (if mark 0 then r 0 else a) (if mark 1 then r 1 else b)) (if mark 2 then r 2 else xor a b))
/-- open 1, one way marked ½, all marked ½: third-order term 1 − 3/2 + 1 = ½, with own contents -/
theorem key : yes (fun _ => false) = 32 ∧ (∀ i, yes (fun j => j == i) = 16) ∧ yes (fun _ => true) = 16 := by decide
end Third
#print axioms Divide.formal
#print axioms Divide.formal_every
#print axioms Divide.real_every
#print axioms Trade.circle
#print axioms Trade.line
#print axioms Third.meaning
#print axioms Third.key
