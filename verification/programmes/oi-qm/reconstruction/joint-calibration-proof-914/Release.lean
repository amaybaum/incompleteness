import Ports

/-!
# Exact release

First treat the final actuator equation with unconstrained ports. The
two evaluations used in necessity isolate a second difference of the
cube. Only after the port calculation do we return to physical starts.
-/

namespace A3

def response (A B D e t : K) : K := g (A - e + g (B - D + g (e + t))) - B

namespace Release

/-- Add D to the output and write a = A - e, b = B - D. -/
def row (a b e t : K) : K := g (a + g (b + g (e + t))) - b

theorem shifted (A B D e t : K) :
    row (A - e) (B - D) e t = response A B D e t + D := by
  have shift : ∀ a b c : K, a - (b - c) = a - b + c := by decide
  rw [row, response, shift]

theorem invert (a b e t u : K) :
    row a b e t = u ↔ a = g (b + u) - g (b + g (e + t)) := by
  have inv (x y : K) : g x = y ↔ x = g y :=
    ⟨fun h => (g_g x).symm.trans (congrArg g h), fun h => (congrArg g h).trans (g_g y)⟩
  have move : ∀ p q r : K, p + q = r ↔ p = r - q := by decide
  rw [row, sub_eq_iff, add_comm u b, inv, move]

theorem zero_row (b e t : K) : row 0 b e t = g (e + t) := by
  rw [row, zero_add, g_g, add_comm b _, add_sub]

/-- In characteristic five the coefficient 6 is one. -/
theorem second_difference : ∀ b z : K,
    (g (b + z) - g b) - (g b - g (b - z)) = b * z * z := by decide

theorem two_probes (a b e k : K) (same : ∀ t, row a b e t = g (k + t)) :
    a = k - e ∧ (e ≠ k → b = 0) := by
  have one := (invert _ _ _ _ _).mp (same (-e))
  have two := (invert _ _ _ _ _).mp (same (-k))
  have neg : ∀ p q : K, p + -q = p - q := by decide
  have rev : ∀ p q : K, p - q = -(q - p) := by decide
  rw [neg k e, neg e e, sub_self, g_zero, add_zero] at one
  rw [neg k k, sub_self, g_zero, add_zero, neg e k, rev e k, g_neg, neg] at two
  by_cases he : e = k
  · rw [he, sub_self, g_zero, add_zero, sub_self] at one
    exact ⟨by rw [he, sub_self, one], fun ne => False.elim (ne he)⟩
  have nz : g (k - e) ≠ 0 := by
    intro hz
    have h := g_inj (hz.trans g_zero.symm)
    rw [sub_eq_iff, zero_add] at h
    exact he h.symm
  have vanishes : b * g (k - e) * g (k - e) = 0 := by
    rw [← second_difference, ← one, ← two, sub_self]
  have cancel : ∀ p q : K, q ≠ 0 → p*q*q = 0 → p = 0 := by decide
  have hb := cancel _ _ nz vanishes
  rw [hb, zero_add, g_zero, sub_zero, g_g] at one
  exact ⟨one, fun _ => hb⟩

/-- A common response suffices for necessity. Only coverage of all e
    values is used to identify the distinguished row. -/
theorem necessary (A B e : K → K) (D : K) (he : Onto e) (l : K → K)
    (hl : ∀ x t, response (A x) (B x) D (e x) t = l t) :
    ∃ k : K, ∀ x, A x = k ∧ (e x ≠ k → B x = D) := by
  let W := fun t => l t + D
  let k := g (W 0)
  have common (x t) : row (A x - e x) (B x - D) (e x) t = W t := by
    rw [shifted, hl]
  obtain ⟨s, hs⟩ := he k
  have align : A s - e s = 0 := by
    rw [(invert _ _ _ _ _).mp (common s 0), add_zero, hs, show g k = W 0 from g_g _, sub_self]
  have formula (t) : W t = g (k + t) := by
    rw [← common s, align, zero_row, hs]
  refine ⟨k, ?_⟩
  intro x
  obtain ⟨ha, hb⟩ := two_probes (A x - e x) (B x - D) (e x) k
    (fun t => (common x t).trans (formula t))
  refine ⟨(sub_right _ _ _).mp ha, ?_⟩
  intro h
  exact ((sub_eq_iff _ _ _).mp (hb h)).trans (zero_add _)

theorem sufficient (A B e : K → K) (D k : K)
    (h : ∀ x, A x = k ∧ (e x ≠ k → B x = D)) :
    ∃ l : K → K, Bij l ∧ ∀ x t, response (A x) (B x) D (e x) t = l t := by
  refine ⟨fun t => g (k + t) - D, bij_of_inj ?_, ?_⟩
  · intro t t' he
    simpa only [sub_right, g_eq_iff, add_left] using he
  · intro x t
    rw [response, (h x).1]
    by_cases hx : e x = k
    · rw [hx, sub_self, zero_add, g_g]
      exact (by decide : ∀ a b c : K, a - b + c - a = c - b) _ _ _
    · rw [(h x).2 hx, sub_self, zero_add, g_g, ← add_assoc, sub_add]

/-- In the abstract equation alone one chosen B can differ from D.
    This is a family of formal port assignments, without any claim
    that the reciprocal arms can supply them. -/
theorem free_value (e : K → K) (he : Bij e) (D k b : K) (hb : b ≠ D) :
    ∃ B : K → K,
      (∃ s, e s = k ∧ B s = b ∧ B s ≠ D ∧ ∀ x, x ≠ s → B x = D) ∧
      ∃ l : K → K, Bij l ∧ ∀ x t, response k (B x) D (e x) t = l t := by
  obtain ⟨s, hs⟩ := he.2 k
  let B := fun x => if x = s then b else D
  have bs : B s = b := if_pos rfl
  have regular : ∀ x, x ≠ s → B x = D := fun _ hx => if_neg hx
  refine ⟨B, ⟨s, hs, bs, bs.symm ▸ hb, regular⟩, ?_⟩
  apply sufficient (fun _ => k) B e D k
  exact fun x => ⟨rfl, fun hx => regular x (fun h => hx (h.symm ▸ hs))⟩

end Release

/-- One eligible input per k, whether or not B deviates there. -/
theorem eligible (n : Nine) (k : K) :
    ∃ x, n.e x = k ∧ ∀ y, n.e y = k → y = x := by
  obtain ⟨x, hx⟩ := n.e_bij.2 k
  exact ⟨x, hx, fun _ hy => n.e_bij.1 (hy.trans hx.symm)⟩

theorem release_necessary (c : Cal) (h : U c) :
    ∃ k : K, ∀ x, (extract c).A x = k ∧
      ((extract c).e x ≠ k → (extract c).B x = (extract c).D) := by
  obtain ⟨l, _, hl⟩ := (U_iff c).mp h
  exact Release.necessary _ _ _ _ (extract c).e_bij.2 l hl

theorem release_sufficient (c : Cal)
    (h : ∃ k : K, ∀ x, (extract c).A x = k ∧
      ((extract c).e x ≠ k → (extract c).B x = (extract c).D)) : U c := by
  obtain ⟨k, hk⟩ := h
  exact (U_iff c).mpr (Release.sufficient _ _ _ _ k hk)

theorem t5 (c : Cal) : U c ↔ ∃ k : K, ∀ x,
    (extract c).A x = k ∧ ((extract c).e x ≠ k → (extract c).B x = (extract c).D) :=
  ⟨release_necessary c, release_sufficient c⟩

#print axioms Release.shifted
#print axioms Release.invert
#print axioms Release.zero_row
#print axioms Release.second_difference
#print axioms Release.two_probes
#print axioms Release.necessary
#print axioms Release.sufficient
#print axioms Release.free_value
#print axioms eligible
#print axioms release_necessary
#print axioms release_sufficient
#print axioms t5

end A3
