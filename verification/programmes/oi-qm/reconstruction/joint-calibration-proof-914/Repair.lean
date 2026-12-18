import Normalize

/-!
# A single exceptional input determines the physical archive arm

A five-cycle with one changed arrow omits the true endpoint of that arrow.
Following four links from the missing value gives the damaged input. If the
arm is the identity, the missing value itself is the damaged input. These
alternatives can be distinguished from the changed map alone.
-/

namespace A3.Exclusion
open Nine

def arm (a w r : K) := g (g (r + w) + a) - w

theorem injArm (a w : K) : Injective (arm a w) := by
  intro x y
  have sub : ∀ x y w : K, x - w = y - w ↔ x = y := by decide
  rw [arm, arm, sub, g_eq_iff, add_right, g_eq_iff, add_right]
  exact id

theorem ontoArm (a w : K) : Onto (arm a w) := by
  intro y
  refine ⟨g (g (y + w) - a) - w, ?_⟩
  rw [arm, sub_add, g_g, sub_add, g_g, add_sub]

/-- The map that would make the two inputs to the actuator sum to d. -/
def predict (p u v l r : K) : K :=
  let x := g (r+u) - p
  let s := g x - v
  let f := g (g s + l)
  let b := g (g (r+s) - x + g s) - s
  g (g f - g (b+f)) - f

theorem arm_at (n : Nine) (x : K) :
    n.h x = arm (n.C-n.p) n.w (n.r x) := by
  have move : ∀ x p c : K, x-p+c = x+(c-p) := by decide
  rw [h, P₂, arm, move]

theorem eps_zero (n : Nine) (x : K) :
    n.B x = n.D ↔ n.M x + n.T x = n.d := by
  have eq : ∀ a t d : K, a + (t-d) = t ↔ a = d := by decide
  rw [B, sub_eq_iff, ← g_eq_iff, g_g, add_comm n.D, e, eq]

theorem coincides (n : Nine) (x : K) :
    n.B x = n.D ↔ n.h x = g (g (n.f x + n.z) - g (n.β x + n.f x)) - n.f x := by
  have comb : ∀ a b c d : K, a-b+(c-d) = a+c-(b+d) := by decide
  have eq : ∀ a b c : K, a+b = c ↔ b = c-a := by decide
  have rev : ∀ a b c : K, g (a+b) = c ↔ a = g c-b := by
    intro a b c
    rw [← g_eq_iff, g_g]
    exact (by decide : ∀ a b c : K, a+b = c ↔ a = c-b) _ _ _
  have gf : g (n.f x+n.z) = n.Q₂ x+n.C+n.d := by rw [f, sub_add, g_g]
  rw [eps_zero, M, T, comb, sub_eq_iff, add_comm n.d, eq, rev, gf]

theorem arm_match (n : Nine) (hq : n.q = 0) (hz : n.z = 0) (x : K) :
    n.B x = n.D ↔ arm (n.C-n.p) n.w (n.r x) =
      predict n.p n.u n.v (n.C+n.d) (n.r x) := by
  have rx : g (n.r x + n.u) - n.p = x := by rw [r, sub_add, g_g, add_sub]
  have sx : n.s x = g x - n.v := by rw [s, hq, add_zero]
  have qx : n.Q₂ x = g (g x-n.v) := by rw [Q₂, sx, hz, hq, add_zero, sub_zero]
  have fx : n.f x = g (g (g x-n.v)+(n.C+n.d)) := by
    rw [f, qx, hz, sub_zero, add_assoc]
  rw [coincides, arm_at]
  simp only [predict, rx, hz, add_zero, β, V₂, sx, qx, fx]

def pick (test : K → Bool) : K :=
  if test 0 then 0 else if test 1 then 1 else if test 2 then 2 else if test 3 then 3 else 4

theorem pick_only (test : K → Bool) (k : K) (h : ∀ x, test x = true ↔ x = k) :
    pick test = k := by
  have he : test = fun x => decide (x = k) := by
    funext x
    by_cases e : x = k
    · simp only [e, (h k).mpr rfl, decide_true]
    · have ne : test x ≠ true := fun a => e ((h x).mp a)
      cases b : test x
      · simp [e]
      · exact (ne b).elim
  rw [he]
  exact (by decide : ∀ k : K, pick (fun x => decide (x=k)) = k) k

def missing (P : K → K) : K := pick fun y => decide (∀ r, P r ≠ y)

def damaged (P : K → K) : K :=
  let m := missing P
  if P (P m) = P m then m else P (P (P (P m)))

def heal (P : K → K) (x : K) := if x = damaged P then missing P else P x

/-- The values at all but the exceptional input agree. -/
def OneError (P : K → K) (a w r : K) : Prop :=
  ∀ x, arm a w x = P x ↔ x ≠ r

theorem one_error (n : Nine) (t : K) (hq : n.q = 0) (hz : n.z = 0) (ex : Exception n t) :
    OneError (predict n.p n.u n.v (n.C+n.d)) (n.C-n.p) n.w (n.r t) := by
  intro r₀
  obtain ⟨x, rfl⟩ : ∃ x, n.r x = r₀ := by
    refine ⟨g (r₀+n.u)-n.p, ?_⟩
    rw [r, sub_add, g_g, add_sub]
  have sub : ∀ x y w : K, x - w = y - w ↔ x = y := by decide
  rw [← arm_match n hq hz x]
  have inj : n.r x = n.r t ↔ x = t := by rw [r, r, sub, g_eq_iff, add_right]
  rw [Ne, inj]
  exact ⟨fun h e => ex.1 (e ▸ h), ex.2.1 x⟩

variable {P : K → K} {a w r : K}

theorem omitted (e : OneError P a w r) (y : K) : (∀ x, P x ≠ y) ↔ y = arm a w r := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := ontoArm a w y
    have : x = r := by
      apply Classical.byContradiction
      intro hne
      exact h x (((e x).mpr hne).symm.trans hx)
    exact hx.symm.trans (congrArg _ this)
  · rintro rfl x hx
    by_cases hr : x = r
    · subst x
      exact (e r).mp hx.symm rfl
    · exact hr (injArm a w (((e x).mpr hr).trans hx))

theorem missing_eq (e : OneError P a w r) : missing P = arm a w r := by
  apply pick_only
  intro x
  rw [decide_eq_true_eq, omitted e]

/-- Conjugation of translation gives either the identity or a single five-cycle. -/
theorem cycle (a w r : K) (ha : a ≠ 0) :
    let h := arm a w
    let b := h r
    let c := h b
    let d := h c
    let e := h d
    b ≠ r ∧ c ≠ r ∧ d ≠ r ∧ e ≠ r ∧ d ≠ c ∧ h e = r := by
  revert ha r w a
  decide

theorem repaired_input (e : OneError P a w r) : damaged P = r := by
  by_cases ha : a = 0
  · subst a
    have h : ∀ x, arm 0 w x = x := fun x => by rw [arm, add_zero, g_g, add_sub]
    have ne : P r ≠ r := fun y => (e r).mp ((h r).trans y.symm) rfl
    have fix : P (P r) = P r := ((e _).mpr ne).symm.trans (h _)
    simp only [damaged, missing_eq e, h, fix, if_true]
  · obtain ⟨b, c, d, f, dc, last⟩ := cycle a w r ha
    simp only [damaged, missing_eq e, ((e _).mpr b).symm, ((e _).mpr c).symm,
      ((e _).mpr d).symm, ((e _).mpr f).symm, if_neg dc, last]

theorem heals (e : OneError P a w r) : heal P = arm a w := by
  funext x
  rw [heal, repaired_input e]
  by_cases hx : x = r
  · rw [if_pos hx, hx, missing_eq e]
  · rw [if_neg hx, (e x).mpr hx]

/-- Recover the two physical offsets from a nonidentity arm. -/
def center (h : K → K) := pick fun x => decide (h (x+1) + h (x-1) = h x + h x)
def coeff (h : K → K) := g (center h - h (center h))
def offset (h : K → K) := 2 * (center h + h (center h))

theorem center_test : ∀ a w x : K, a ≠ 0 →
    (arm a w (x+1) + arm a w (x-1) = arm a w x + arm a w x ↔ x = 3*g a - w) := by
  decide

theorem coeff_eq (a w : K) : coeff (arm a w) = a := by
  by_cases ha : a = 0
  · subst a
    have h : ∀ x, arm 0 w x = x := fun x => by rw [arm, add_zero, g_g, add_sub]
    rw [coeff, h, sub_self, g_zero]
  · have hc : center (arm a w) = 3*g a - w := by
      apply pick_only
      intro x
      rw [decide_eq_true_eq, center_test _ _ _ ha]
    rw [coeff, hc]
    exact (by decide : ∀ a w : K, a ≠ 0 → g (3*g a-w - arm a w (3*g a-w)) = a) a w ha

theorem offset_eq (a w : K) (ha : a ≠ 0) : offset (arm a w) = w := by
  have hc : center (arm a w) = 3*g a - w := by
    apply pick_only
    intro x
    rw [decide_eq_true_eq, center_test _ _ _ ha]
  rw [offset, hc]
  exact (by decide : ∀ a w : K, a ≠ 0 → 2 * (3*g a-w + arm a w (3*g a-w)) = w) a w ha

#print axioms arm_match
#print axioms one_error
#print axioms omitted
#print axioms cycle
#print axioms repaired_input
#print axioms heals
#print axioms center_test
#print axioms coeff_eq
#print axioms offset_eq

end A3.Exclusion
