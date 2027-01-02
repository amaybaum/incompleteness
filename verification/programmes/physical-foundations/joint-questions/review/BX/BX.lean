/- Core Lean. Answers: true = +, comparison true = "equal". Odd: an odd number of "different" in each run. -/
/-- Instructions f, g of two pairs with the same product: whatever the odd contact says, at least one of its
three comparisons disagrees with the far answers. -/
theorem like_instructions_fail : ∀ f0 f1 f2 g0 g1 g2 c0 c1 c2 : Bool,
    (f0 ^^ f1 ^^ f2) = (g0 ^^ g1 ^^ g2) →      -- like instructions
    (!c0 ^^ !c1 ^^ !c2) = true →               -- odd contact
    ¬ (c0 = (f0 == g0) ∧ c1 = (f1 == g1) ∧ c2 = (f2 == g2)) := by decide
/-- Control: with unlike instructions nothing prevents it. -/
theorem unlike_instructions_fit : ∀ f0 f1 f2 g0 g1 g2 : Bool,
    (f0 ^^ f1 ^^ f2) ≠ (g0 ^^ g1 ^^ g2) → (!(f0 == g0) ^^ !(f1 == g1) ^^ !(f2 == g2)) = true := by decide
/-- Shared past: for preparation i one body holds r+i, the other r-i. Each alone is a shift of r (no trace of i);
together they fix i, so no common joint content. -/
theorem shared_past : (∀ i x : Fin 3, ∃ r, r + i = x ∧ ∀ r', r' + i = x → r' = r) ∧
    (∀ i x : Fin 3, ∃ r, r - i = x ∧ ∀ r', r' - i = x → r' = r) ∧
    (∀ i j r s : Fin 3, r + i = s + j → r - i = s - j → i = j) := by decide
#print axioms like_instructions_fail
#print axioms unlike_instructions_fit
#print axioms shared_past
/-- Of three bodies with settled products, two are alike: "every pair odd without a mark" needs pre-arranged pairs. -/
theorem three_bodies : ∀ a b c : Bool, a = b ∨ b = c ∨ a = c := by decide
#print axioms three_bodies
