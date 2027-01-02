/-! CONDITION P: ALIKE SPREADS ARE TWO WAYS OF SORTING ONE LINKED COUPLE.  Core Lean. -/
namespace P
/-- `K`: couples (body, partner); `near`: the body's spread; `Q`: questions to the partner; `sort k q`: what the body's spread is split into by the answers to q.
Read K as FULLY LINKED couples only: with an unlinked partner in K, U fails (SX, `unlinked_kills_U`).
R (records): whatever way a spread is split, some couple's partner holds the record of it.  U (uniqueness clause of purification): couples in K with the same near spread differ only by something done to the partner.
Then every two splittings of one spread are two questions to one and the same partner. -/
theorem from_records {K Q Spread Split : Type} (near : K → Spread) (sort : K → Q → Split) (whole : Split → Spread)
    (fits : ∀ k q, whole (sort k q) = near k)
    (R : ∀ e : Split, ∃ k q, sort k q = e)
    (U : ∀ k k', near k = near k' → ∃ g : Q → Q, ∀ q, sort k' q = sort k (g q)) :
    ∀ e e' : Split, whole e = whole e' → ∃ k q q', sort k q = e ∧ sort k q' = e' := by
  intro e e' h
  obtain ⟨k, q, rfl⟩ := R e; obtain ⟨k', q', rfl⟩ := R e'
  rw [fits, fits] at h
  obtain ⟨g, hg⟩ := U k k' h
  exact ⟨k, q, g q', rfl, (hg q').symm⟩
/-- Three bodies. Words: averages of products of three single answers, e.g. xxy for X of body 1, X of body 2, Y of body 3.
D± = (4X ± 3Y)/5 is a question like any other, and its average is that mixture of the averages of X and Y, beside others too. No body is turned. Then, whatever the other words are, this bound holds. -/
theorem slanted (xxx xyy yxy yyx xxy xyx yxx yyy : Rat)
    (plus : 64*xxx + 48*(xxy + xyx + yxx) + 36*(xyy + yxy + yyx) + 27*yyy ≤ 125)
    (minus : 64*xxx - 48*(xxy + xyx + yxx) + 36*(xyy + yxy + yyx) - 27*yyy ≤ 125) :
    64*xxx + 36*(xyy + yxy + yyx) ≤ 125 := by grind
/-- Gentle comparisons of three bodies sure in X, with the EVEN sign, give xxx = xyy = yxy = yyx = 1. That breaks the bound: 172 > 125. -/
theorem no_even_triangle (xxy xyx yxx yyy : Rat)
    (plus : 64*1 + 48*(xxy + xyx + yxx) + 36*(1 + 1 + 1) + 27*yyy ≤ 125)
    (minus : 64*1 - 48*(xxy + xyx + yxx) + 36*(1 + 1 + 1) - 27*yyy ≤ 125) : False := by grind
/-- With the odd sign, xxx = 1 and the other three -1, the bound is kept. -/
theorem odd_passes : (64*1 + 36*(-1 + -1 + -1) : Rat) ≤ 125 := by decide +kernel
#print axioms from_records
#print axioms slanted
#print axioms no_even_triangle
#print axioms odd_passes
end P
