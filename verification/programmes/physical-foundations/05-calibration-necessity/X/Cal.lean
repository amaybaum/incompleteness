/- Calibration, round 1 (coordinator). Core Lean only.
   A: a two-state probe needs no reversal symmetry.  B: one portable probe forces one count per area.
   C: second order: exact thermality, a curved count and one probe law contradict each other. -/

/-- weight of the listed states that satisfy p -/
def wt {α : Type} (w : α → Int) (p : α → Bool) : List α → Int
  | [] => 0
  | x :: l => (if p x then w x else 0) + wt w p l

/-- bookkeeping, for any map f, one-to-one or not -/
theorem flow_book {α : Type} (w : α → Int) (f : α → α) (up : α → Bool) (l : List α) :
    wt w up l + wt w (fun x => !up x && up (f x)) l
      = wt w (fun x => up (f x)) l + wt w (fun x => up x && !up (f x)) l := by
  induction l with
  | nil => simp [wt]
  | cons x l ih =>
    simp only [wt]
    by_cases h1 : up x = true <;> by_cases h2 : up (f x) = true <;> simp [h1, h2] <;> omega

/-- A. If the weight of "up" is the same before and after one step, flow up = flow down. -/
theorem two_state_balance {α : Type} (w : α → Int) (f : α → α) (up : α → Bool) (l : List α)
    (inv : wt w (fun x => up (f x)) l = wt w up l) :
    wt w (fun x => !up x && up (f x)) l = wt w (fun x => up x && !up (f x)) l := by
  have := flow_book w f up l; omega

/-- A′. Three probe states can carry a circular flow although the weight is invariant. -/
theorem three_state_current :
    let l := [0, 1, 2]; let f : Nat → Nat := fun x => (x + 1) % 3; let w : Nat → Int := fun _ => 1
    (∀ i ∈ l, wt w (fun x => f x == i) l = wt w (fun x => x == i) l) ∧
    wt w (fun x => x == 0 && f x == 1) l = 1 ∧ wt w (fun x => x == 1 && f x == 0) l = 0 := by decide

/-- A″. A map that isn't one-to-one can have an invariant weight; the statement applies to it. -/
theorem merging_example :
    let l := [0, 1, 2]; let f : Nat → Nat := fun x => if x = 0 then 1 else if x = 1 then 0 else 0
    let w : Nat → Int := fun x => if x = 2 then 0 else 1
    (∀ i ∈ l, wt w (fun x => f x == i) l = wt w (fun x => x == i) l) ∧ f 1 = f 2 := by decide

/-- B. Horizon h: thermal slope f*C/k, count slope s*j*g/k (s = entropy per area, j = m'(0), g from the
    first law, k = surface gravity). One probe with step e and frequency w calibrates at both horizons. -/
theorem portable_forces_count (C g e w k₁ k₂ s₁ s₂ j₁ j₂ f₁ f₂ : Rat) (hk₁ : k₁ ≠ 0) (hk₂ : k₂ ≠ 0)
    (hg : g ≠ 0) (he : e ≠ 0) (hC : C ≠ 0) (hw : w ≠ 0)
    (h₁ : s₁ * j₁ * g / k₁ * e = f₁ * C / k₁ * w) (h₂ : s₂ * j₂ * g / k₂ * e = f₂ * C / k₂ * w) :
    s₁ * j₁ * f₂ = s₂ * j₂ * f₁ := by
  have a : s₁ * j₁ * g * e = f₁ * C * w := by grind
  have b : s₂ * j₂ * g * e = f₂ * C * w := by grind
  have c : (s₁ * j₁ * f₂ - s₂ * j₂ * f₁) * (g * e) = 0 := by grind
  grind

/-- B′ (other direction). Same s*j at both horizons and the slope at horizon 1 give the slope at horizon 2. -/
theorem one_slope_suffices (C g e w k₁ k₂ s j f₁ : Rat) (hk₁ : k₁ ≠ 0) (hk₂ : k₂ ≠ 0)
    (h₁ : s * j * g / k₁ * e = f₁ * C / k₁ * w) : s * j * g / k₂ * e = f₁ * C / k₂ * w := by grind

/-- C. ln R = -b*(E + c*E²) up to third order, E = a*w + d*w², ln R = -t*w exactly thermal: d = -a²c. -/
theorem second_order (a b c d t : Rat) (hb : b ≠ 0) (_h1 : b * a = t) (h2 : b * (d + c * a ^ 2) = 0) :
    d = -(a ^ 2 * c) := by grind

/-- C′. The same probe law at two horizons with different c is then impossible. -/
theorem no_common_law (a b₁ b₂ c₁ c₂ d : Rat) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) (ha : a ≠ 0) (hc : c₁ ≠ c₂)
    (h₁ : b₁ * (d + c₁ * a ^ 2) = 0) (h₂ : b₂ * (d + c₂ * a ^ 2) = 0) : False := by
  have x : d + c₁ * a ^ 2 = 0 := by grind
  have y : d + c₂ * a ^ 2 = 0 := by grind
  have z : (c₁ - c₂) * a ^ 2 = 0 := by grind
  have : a ^ 2 ≠ 0 := by grind
  grind

#print axioms two_state_balance
#print axioms three_state_current
#print axioms merging_example
#print axioms portable_forces_count
#print axioms one_slope_suffices
#print axioms second_order
#print axioms no_common_law
