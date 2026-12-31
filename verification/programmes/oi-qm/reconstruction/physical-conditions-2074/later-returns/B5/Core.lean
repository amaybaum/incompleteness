/- B5 cores. Core Lean only. -/
/-- Cone lemma. One step: the new value at site x depends on x-1,x,x+1 and on a private noise value n t x.
Any law F, any noise, no invertibility. Worlds agreeing on all sites > L agree after t steps on sites > L+t. -/
def step {S N : Type} (F : S → S → S → N → S) (n : Int → N) (c : Int → S) : Int → S :=
  fun x => F (c (x-1)) (c x) (c (x+1)) (n x)
/-- world with interventions: u t may overwrite sites, before each step -/
def run {S N : Type} (F : S → S → S → N → S) (n : Nat → Int → N) (u : Nat → (Int → S) → (Int → S)) (c : Int → S) : Nat → Int → S
  | 0 => c
  | t+1 => step F (n t) (u t (run F n u c t))
theorem cone {S N : Type} (F : S → S → S → N → S) (n : Nat → Int → N)
    (u v : Nat → (Int → S) → (Int → S)) (c : Int → S) (L : Int)
    (hu : ∀ (t : Nat) a x, L + t < x → u t a x = a x) (hv : ∀ (t : Nat) a x, L + t < x → v t a x = a x) :
    ∀ (t : Nat) (x : Int), L + t < x → run F n u c t x = run F n v c t x := by
  intro t
  induction t with
  | zero => intro x _; rfl
  | succ t ih =>
    intro x hx
    simp only [run, step]
    have h (y : Int) (hy : L + t < y) : u t (run F n u c t) y = v t (run F n v c t) y := by
      rw [hu t _ y hy, hv t _ y hy, ih y hy]
    rw [h (x-1) (by omega), h x (by omega), h (x+1) (by omega)]

theorem sqn (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
    grind
theorem le_of_sq (c d : Rat) (hd : 0 ≤ d) (h : c*c ≤ d*d) : c ≤ d := by
  rcases Rat.le_total (a := c) (b := d) with g | g
  · exact g
  · have h1 := Rat.mul_nonneg (show 0 ≤ c-d by grind) (show 0 ≤ c-d by grind)
    have h2 := Rat.mul_nonneg hd (show 0 ≤ c-d by grind)
    have h3 : (c-d)*(c-d) ≤ 0 := by grind
    have h4 : (c-d)*(c-d) = 0 := by grind
    have : c - d = 0 := by grind
    grind
/-- Two unnormalised disc states add to a disc state (concavity step behind V <= sum sqrt(PQ)). -/
theorem disc_add (x1 z1 w1 x2 z2 w2 : Rat) (h1 : 0 ≤ w1) (h2 : 0 ≤ w2)
    (a : x1*x1+z1*z1 ≤ w1*w1) (b : x2*x2+z2*z2 ≤ w2*w2) :
    (x1+x2)*(x1+x2)+(z1+z2)*(z1+z2) ≤ (w1+w2)*(w1+w2) := by
  have c1 : (x1*x2+z1*z2)*(x1*x2+z1*z2) ≤ (w1*w2)*(w1*w2) := by
    have e := sqn (x1*z2-z1*x2)
    have f := Rat.mul_nonneg (show 0 ≤ w1*w1-(x1*x1+z1*z1) by grind) (sqn w2)
    have g := Rat.mul_nonneg (show 0 ≤ x1*x1+z1*z1 by have := sqn x1; have := sqn z1; grind) (show 0 ≤ w2*w2-(x2*x2+z2*z2) by grind)
    grind
  have := le_of_sq _ _ (Rat.mul_nonneg h1 h2) c1
  grind
#print axioms cone
#print axioms disc_add
