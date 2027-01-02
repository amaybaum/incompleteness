/- Why rounding ends a chain of compared bodies. Core Lean only.
   G: unknown angles (twists) of a body about the axis of the contact; f: the yes-or-no answer to X as a function of the angle. -/
section
variable {G : Type} [Add G] (o : G) (f : G → Int)

/-- Opposite twists: three bodies whose angles add up to nothing. If XXX is certain, no quarter turn q exists (q twice reverses X). -/
theorem chain_opposite (two : ∀ a, f a = 1 ∨ f a = -1) (q m : G) (h0 : o + o + o = o)
    (hm : q + q + m = o) (hm' : m + (q + q) = o) (rev : ∀ a, f (a + (q + q)) = - f a)
    (sure : ∀ a b c, a + b + c = o → f a * f b * f c = 1) : False := by
  have h1 := sure o o o h0
  have h2 := sure q q m hm
  have h3 := rev m
  rw [hm'] at h3
  rcases two q with h | h <;> rcases two m with k | k <;> simp [h, k, h3] at h1 h2

/-- Equal twists: angles a, a+b, b. -/
theorem chain_equal (two : ∀ a, f a = 1 ∨ f a = -1) (q : G) (h0 : ∀ a, o + a = a)
    (rev : ∀ a, f (a + (q + q)) = - f a) (sure : ∀ a b, f a * f (a + b) * f b = 1) : False := by
  have h1 := sure o o
  have h2 := sure q q
  have h3 := rev o
  rw [h0] at h1 h3
  rcases two q with h | h <;> rcases two o with k | k <;> simp [h, k, h3] at h1 h2

/-- A yes-or-no answer that turns sums into products has no variation at all where every amount can be halved (a line, a circle). -/
theorem halves_constant (two : ∀ a, f a = 1 ∨ f a = -1) (add : ∀ a b, f (a + b) = f a * f b)
    (half : ∀ a : G, ∃ h : G, h + h = a) (a : G) : f a = 1 := by
  obtain ⟨h, rfl⟩ := half a
  rw [add]; rcases two h with k | k <;> simp [k]
end

/-- Lists of settled answers, equal twists and both comparisons "+": at most 2 where the rules demand 4. -/
theorem settled (x1 x2 x3 y1 y2 y3 : Int) (a : x1 = 1 ∨ x1 = -1) (b : x2 = 1 ∨ x2 = -1) (c : x3 = 1 ∨ x3 = -1)
    (d : y1 = 1 ∨ y1 = -1) (e : y2 = 1 ∨ y2 = -1) (g : y3 = 1 ∨ y3 = -1) :
    x1*x2*x3 + x1*y2*y3 + y1*y2*x3 - y1*x2*y3 ≤ 2 := by
  rcases a with rfl | rfl <;> rcases b with rfl | rfl <;> rcases c with rfl | rfl <;>
    rcases d with rfl | rfl <;> rcases e with rfl | rfl <;> rcases g with rfl | rfl <;> decide

/-- The same for opposite twists. -/
theorem settled_opposite (x1 x2 x3 y1 y2 y3 : Int) (a : x1 = 1 ∨ x1 = -1) (b : x2 = 1 ∨ x2 = -1) (c : x3 = 1 ∨ x3 = -1)
    (d : y1 = 1 ∨ y1 = -1) (e : y2 = 1 ∨ y2 = -1) (g : y3 = 1 ∨ y3 = -1) :
    x1*x2*x3 - x1*y2*y3 - y1*y2*x3 - y1*x2*y3 ≤ 2 := by
  rcases a with rfl | rfl <;> rcases b with rfl | rfl <;> rcases c with rfl | rfl <;>
    rcases d with rfl | rfl <;> rcases e with rfl | rfl <;> rcases g with rfl | rfl <;> decide

/-- Kicks. a, c: slopes of the first comparison in body 1 and 2 at one pair of places, a', c' at another; b, d: slopes of the second comparison.
    If the two comparisons never disturb each other, the ratio of the slopes is the same everywhere. -/
theorem same_ratio (a c a' c' b d : Int) (h : a*b + c*d = 0) (h' : a'*b + c'*d = 0) (hd : d ≠ 0) : a*c' = a'*c := by
  have e : (a*c' - a'*c) * d = 0 := by
    have : (a*c' - a'*c) * d = a*(a'*b + c'*d) - a'*(a*b + c*d) := by grind
    rw [this, h, h']; simp
  rcases Int.mul_eq_zero.mp e with k | k
  · omega
  · exact absurd k hd

/-- Equal twists: weights that make every pair contact keep a weighted total of the twists exist for two bodies, not for three. -/
theorem no_total_for_three (e1 e2 e3 : Int) (h12 : e1 + e2 = 0) (h23 : e2 + e3 = 0) (h13 : e1 + e3 = 0) : e1 = 0 ∧ e2 = 0 ∧ e3 = 0 := by
  omega

/-- Control: without a quarter turn nothing is wrong. Parity on whole numbers is two-valued and makes every chain certain. -/
theorem control_parity (a b c : Int) (h : a + b + c = 0) :
    (1 - 2*(a % 2)) * (1 - 2*(b % 2)) * (1 - 2*(c % 2)) = 1 := by
  have ha : a % 2 = 0 ∨ a % 2 = 1 := by omega
  have hb : b % 2 = 0 ∨ b % 2 = 1 := by omega
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · have : c % 2 = 0 := by omega
    simp [ha, hb, this]
  · have : c % 2 = 1 := by omega
    simp [ha, hb, this]
  · have : c % 2 = 1 := by omega
    simp [ha, hb, this]
  · have : c % 2 = 0 := by omega
    simp [ha, hb, this]

#print axioms chain_opposite
#print axioms chain_equal
#print axioms halves_constant
#print axioms settled
#print axioms settled_opposite
#print axioms same_ratio
#print axioms no_total_for_three
#print axioms control_parity
