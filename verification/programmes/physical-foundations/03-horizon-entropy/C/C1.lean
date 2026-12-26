/- 1. A closed description of an onto world is onto: no visible state is ever excluded. -/
def iter {X : Type} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem closed_onto {S V : Type} (φ : S → S) (p : S → V) (f : V → V)
    (hφ : ∀ y, ∃ x, φ x = y) (hp : ∀ v, ∃ s, p s = v) (hc : ∀ s, f (p s) = p (φ s)) :
    ∀ n v, ∃ w, iter f n w = v := by
  have on : ∀ v, ∃ w, f w = v := by
    intro v
    obtain ⟨s, hs⟩ := hp v
    obtain ⟨x, hx⟩ := hφ s
    exact ⟨p x, by rw [hc, hx, hs]⟩
  intro n
  induction n with
  | zero => intro v; exact ⟨v, rfl⟩
  | succ n ih =>
    intro v
    obtain ⟨u, hu⟩ := on v
    obtain ⟨w, hw⟩ := ih u
    exact ⟨w, by simp [iter, hw, hu]⟩

/- 2. Uniform violation. Sites Int (a ring = periodic states). Matter A, register G.
   F, J commute with the shift; charge has a current. J may read everything. -/
abbrev St (A G : Type) := Int → A × G
def sh {T : Type} (x : Int → T) : Int → T := fun n => x (n+1)

theorem const_of_sh {T : Type} (x : Int → T) (h : sh x = x) : ∀ n, x n = x (n+1) :=
  fun n => (congrFun h n).symm

/-- `m` = modulus (0: whole numbers). The violation of a shift-symmetric state is -q at every tick. -/
theorem uniform_violation_stays {A : Type} (m : Int) (F : St A Int → St A Int) (c : A → Int)
    (J : St A Int → Int → Int)
    (hF : ∀ x, F (sh x) = sh (F x)) (hJ : ∀ x, J (sh x) = sh (J x))
    (hc : ∀ x n, m ∣ (c (F x n).1 - c (x n).1 - (J x (n-1) - J x n)))
    (x : St A Int) (hx : sh x = x) (t : Nat) :
    sh (iter F t x) = iter F t x ∧
    ∀ n, m ∣ ((iter F t x n).2 - (iter F t x (n-1)).2 - c (iter F t x n).1) - (- c (x n).1) := by
  have key : ∀ t, sh (iter F t x) = iter F t x ∧ ∀ n, m ∣ c (iter F t x n).1 - c (x n).1 := by
    intro t
    induction t with
    | zero => exact ⟨hx, fun n => by simp [iter]⟩
    | succ t ih =>
      obtain ⟨h1, h2⟩ := ih
      refine ⟨by simp only [iter]; rw [← hF, h1], fun n => ?_⟩
      have a := hc (iter F t x) n
      have b : J (iter F t x) (n-1) = J (iter F t x) n := by
        have := congrFun (hJ (iter F t x)) (n-1)
        rw [h1] at this
        simp only [sh] at this
        rw [show n - 1 + 1 = n by omega] at this
        exact this
      have d := h2 n
      simp only [iter]
      rw [b] at a
      have := Int.dvd_add a d
      have e : c (F (iter F t x) n).1 - c (iter F t x n).1 - (J (iter F t x) n - J (iter F t x) n)
        + (c (iter F t x n).1 - c (x n).1) = c (F (iter F t x) n).1 - c (x n).1 := by omega
      rwa [e] at this
  refine ⟨(key t).1, fun n => ?_⟩
  have h1 := const_of_sh _ (key t).1 (n-1)
  rw [show n - 1 + 1 = n by omega] at h1
  have h2 := (key t).2 n
  rw [h1]
  have := (Int.dvd_neg (a := m)).2 h2
  have e : (iter F t x n).2 - (iter F t x n).2 - c (iter F t x n).1 - (- c (x n).1)
     = -(c (iter F t x n).1 - c (x n).1) := by omega
  rw [e]; exact this

/- 3. The repair rule on a line/ring: bounds kept, violations hop right one unit. -/
section
variable (B Q : Int)
def R (q E : Int → Int) (n : Int) : Int := E n - E (n-1) - q n
/-- a: register move on link n; b: charge move on link n -/
def a (q E : Int → Int) (n : Int) : Int := if 0 < R q E n ∧ -B < E n then 1 else 0
def b (q E : Int → Int) (n : Int) : Int := if 0 < R q E n ∧ ¬ (-B < E n) ∧ -Q < q (n+1) then 1 else 0
def E' (q E : Int → Int) (n : Int) : Int := E n - a B q E n
def q' (q E : Int → Int) (n : Int) : Int := q n + b B Q q E n - b B Q q E (n-1)

theorem repair_ok (hQ : 0 < Q) (q E : Int → Int)
    (hE : ∀ n, -B ≤ E n ∧ E n ≤ B) (hq : ∀ n, -Q ≤ q n ∧ q n ≤ Q) (n : Int) :
    (-B ≤ E' B q E n ∧ E' B q E n ≤ B) ∧ (-Q ≤ q' B Q q E n ∧ q' B Q q E n ≤ Q) ∧
    R (q' B Q q E) (E' B q E) n
      = R q E n - (a B q E n + b B Q q E n) + (a B q E (n-1) + b B Q q E (n-1)) := by
  have h1 := hE n; have h2 := hE (n-1); have h3 := hq n
  refine ⟨?_, ?_, ?_⟩
  · unfold E' a; split <;> omega
  · unfold q' b
    rw [show n - 1 + 1 = n by omega]
    have hr : R q E n = E n - E (n-1) - q n := rfl
    split <;> split <;> omega
  · simp only [R, E', q']; omega

/-- a waiting violation has a violation as right neighbour, and the neighbour's charge is -Q -/
theorem waiting (hQ : 0 < Q) (q E : Int → Int)
    (hE : ∀ n, -B ≤ E n) (hq : ∀ n, -Q ≤ q n) (n : Int)
    (h : 0 < R q E n) (w : a B q E n + b B Q q E n = 0) :
    0 < R q E (n+1) ∧ q (n+1) = -Q := by
  have h1 := hE n; have h2 := hE (n+1); have h3 := hq (n+1)
  unfold a b at w
  have hr : R q E (n+1) = E (n+1) - E n - q (n+1) := by
    simp only [R]; rw [show n + 1 - 1 = n by omega]
  by_cases c1 : -B < E n
  · simp [h, c1] at w
  · by_cases c2 : -Q < q (n+1)
    · simp [h, c1, c2] at w
    · omega
end
#print axioms closed_onto
#print axioms uniform_violation_stays
#print axioms repair_ok
#print axioms waiting
