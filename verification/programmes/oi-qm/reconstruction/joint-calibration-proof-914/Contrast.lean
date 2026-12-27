import Clearing

/-!
# What fixing the return from H contributes

A symbolic contrast for the exceptional-input argument. These are port
equations. In the relaxation only j is freely assigned. Neither a decoder
at H nor a new physically realizable calibration is posited.
-/

namespace A3.Contrast
open Nine Exclusion

/-- Family of normalized arm coordinates. D and p are arbitrary. -/
def arms (i p D : K) : Nine :=
  ⟨p, 0, 1+2*i, 0, 1-i, 0, p+(3+2*i), i-2, D⟩

def star (i p : K) : K := g (-i + (1+2*i)) - p

/-- The first contact is a scalar comparison in r with i² = -1. -/
theorem first_contact : ∀ i r : K, i*i = -1 →
    let h := arm (3+2*i) (1-i) r
    let f := g (g (r + (1+2*i)) + (1+3*i))
    (h = g (g f - g (r+f)) - f ↔ r ≠ -i) := by decide

theorem single (i p D : K) (hi : i*i = -1) (x : K) :
    (arms i p D).B x = D ↔ x ≠ star i p := by
  let n := arms i p D
  have v : n.v = 0 := rfl
  have q : n.q = 0 := rfl
  have z : n.z = 0 := rfl
  have q2 : n.Q₂ x = x := by
    simp only [Q₂, s, v, z, q, add_zero, sub_zero, g_g]
  have b : n.β x = n.r x := by
    rw [β, q2, V₂, sub_add, g_g, add_sub]
  have d : n.C-n.p = 3+2*i :=
    (by decide : ∀ p c : K, p+c-p = c) p (3+2*i)
  have fx : n.f x = g (g (n.r x + (1+2*i)) + (1+3*i)) := by
    have lift : g (n.r x + (1+2*i)) = x + p := by
      change g (g (x+p) - (1+2*i) + (1+2*i)) = x+p
      rw [sub_add, g_g]
    have dl : ∀ a : K, (3+2*a)+(a-2) = 1+3*a := by decide
    rw [f, lift, q2, z, sub_zero]
    change g (x + (p + (3+2*i)) + (i-2)) = _
    rw [← add_assoc x, add_assoc (x+p), dl]
  have rt : n.r (star i p) = -i := by
    change g (g (-i+(1+2*i)) - p + p) - (1+2*i) = -i
    rw [sub_add, g_g, add_sub]
  have same : n.r x ≠ -i ↔ x ≠ star i p := by
    rw [← rt]
    simp only [Ne, r, sub_right, g_eq_iff, add_right]
  change n.B x = n.D ↔ _
  rw [coincides, arm_at, d, fx, b, z, add_zero, ← same]
  exact first_contact i (n.r x) hi

def prescribe (δ f b : K) := g (g (f+b) - g (δ+b)) - b

def sumWith (n : Nine) (x j : K) :=
  (g (n.δ x + n.B x) - n.M x) + (g (j + n.B x) - n.T x)

theorem return_iff (δ f j b : K) :
    g (δ+b) + g (j+b) = g (f+b) ↔ j = prescribe δ f b := by
  have eq : ∀ a c d : K, a+c = d ↔ c = d-a := by decide
  have flip : ∀ a b c : K, a+b = c ↔ a = c-b := by decide
  rw [eq, ← g_eq_iff, g_g, flip, prescribe]

theorem actual_value (n : Nine) (t : K) (reg : ∀ x, x ≠ t → n.B x = n.D) (x j : K) :
    sumWith n x j = n.e t ↔ j = prescribe (n.δ x) (n.f t) (n.B x) := by
  have comb : ∀ a b c d : K, a-b+(c-d) = a+c-(b+d) := by decide
  have q : n.e t + (n.M x+n.T x) = g (n.f t+n.B x) := by
    by_cases hx : x = t
    · subst x
      rw [B, add_comm (n.f t), sub_add, g_g, add_comm]
    · rw [reg x hx, (eps_zero n x).mp (reg x hx), e, sub_add]
  rw [sumWith, comb, sub_eq_iff, q, return_iff]

/-- A formal fifth input must be tested with its actual B. -/
theorem shortcut_fails : ∀ δ f D B : K, D = δ-f-f → B ≠ D →
    let j := prescribe δ f D
    g (δ+D) + g (j+D) = g (f+D) ∧ g (δ+B) + g (j+B) ≠ g (f+B) := by
  intro δ f D B h ne
  subst D
  exact (by decide : ∀ a c b : K, b ≠ a-c-c →
    let j := prescribe a c (a-c-c)
    g (a+(a-c-c)) + g (j+(a-c-c)) = g (c+(a-c-c)) ∧
    g (a+b) + g (j+b) ≠ g (c+b)) δ f B ne

/-- The free return succeeds. Every regular update and the actual star
are included. The installed j cannot equal this prescription everywhere. -/
theorem contrast (i p D : K) (hi : i*i = -1) :
    let n := arms i p D
    let t := star i p
    let feed := fun x => prescribe (n.δ x) (n.f t) (n.B x)
    n.B t ≠ n.D ∧
    (∃ l : K → K, Bij l ∧ ∀ x z,
      response (sumWith n x (feed x)) (n.B x) n.D (n.e x) z = l z) ∧
    ¬ (∀ x, n.j x = feed x) := by
  let n := arms i p D
  let t := star i p
  have bad : n.B t ≠ n.D := fun e => (single i p D hi t).mp e rfl
  have reg : ∀ x, x ≠ t → n.B x = n.D := fun x => (single i p D hi x).mpr
  refine ⟨bad, ?_, ?_⟩
  · apply Release.sufficient _ _ _ _ (n.e t)
    intro x
    exact ⟨(actual_value n t reg x _).mpr rfl,
      fun ne => reg x (fun he => ne (congrArg n.e he))⟩
  · intro h
    have ex : Exception n t :=
      ⟨bad, reg, fun x => (actual_value n t reg x (n.j x)).mpr (h x)⟩
    obtain ⟨p',u,l,test⟩ := projection n t ex
    rcases test with left | right
    · exact Bool.false_ne_true ((aligned p' u l).symm.trans left)
    · exact Bool.false_ne_true ((unaligned p' u l).symm.trans right)

#print axioms first_contact
#print axioms single
#print axioms return_iff
#print axioms actual_value
#print axioms shortcut_fails
#check contrast
#print axioms contrast

end A3.Contrast
