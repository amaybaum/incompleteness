/- A pulse confined to ONE column of cells by two finite oscillator columns.
   Full six-neighbour rounded rule on Z^3, raw values mod 8, background 3. Core Lean only. -/
namespace Wire

def rc (n : Int) : Int := if n % 4 = 0 then 1 else if n % 4 = 2 then -1 else 0
def f (n : Int) : Int := if n = 0 then 1 else if n = 2 then -2 else if n = 4 then 2 else if n = 6 then -1 else 0
/-- the travelling pulse; its cells satisfy 0 ≤ 3w-t ≤ 6, so it moves one layer in three ticks -/
def P (w t : Int) : Int := (if t % 2 = 0 then -1 else 1) * f (3 * w - t)
/-- a finite guide column, layers lo..hi -/
def G (lo hi w t : Int) : Int := if lo ≤ w ∧ w ≤ hi then rc (t - w) else 0

def field (on : Bool) (lo hi x y w t : Int) : Int :=
  if x = 0 ∧ y = 0 then (if on then P w t else 0)
  else if (x = 1 ∧ y = -1) ∨ (x = -1 ∧ y = 1) then G lo hi w t else 0

def R (m : Int) : Int := (m + 1) / 3

def nbr (F : Int → Int → Int → Int → Int) (x y w t : Int) : Int :=
  F (x+1) y w t + F (x-1) y w t + F x (y+1) w t + F x (y-1) w t + F x y (w+1) t + F x y (w-1) t

theorem f_zero (n : Int) (h : n < 0 ∨ 6 < n) : f n = 0 := by
  unfold f; repeat (rw [ite_eq_right (by omega)])

theorem f_step (n : Int) : R (f (n-3) + f (n+3)) = -f (n-1) - f (n+1) := by
  by_cases h : n < -3 ∨ 9 < n
  · rw [f_zero (n-3) (by omega), f_zero (n+3) (by omega), f_zero (n-1) (by omega), f_zero (n+1) (by omega)]; rfl
  · have : ∀ k : Fin 13, R (f ((k.val:Int) - 3 - 3) + f ((k.val:Int) - 3 + 3)) = -f ((k.val:Int) - 3 - 1) - f ((k.val:Int) - 3 + 1) := by decide
    have := this ⟨(n+3).toNat, by omega⟩
    rw [show (((⟨(n+3).toNat, by omega⟩ : Fin 13).val : Nat) : Int) - 3 = n by simp only []; omega] at this
    exact this

theorem R_neg (m : Int) : R (-m) = -R m := by unfold R; omega

theorem P_step (w t : Int) : P w (t+1) = R (P (w+1) t + P (w-1) t) - P w (t-1) := by
  have h := f_step (3*w - t)
  unfold P
  rw [show 3*(w+1) - t = 3*w - t + 3 by omega, show 3*(w-1) - t = 3*w - t - 3 by omega,
    show 3*w - (t+1) = 3*w - t - 1 by omega, show 3*w - (t-1) = 3*w - t + 1 by omega]
  by_cases p : t % 2 = 0
  · rw [ite_eq_right (c := (t+1) % 2 = 0) (by omega), ite_eq_left p, ite_eq_right (c := (t-1) % 2 = 0) (by omega),
      show -1 * f (3*w - t + 3) + -1 * f (3*w - t - 3) = -(f (3*w-t-3) + f (3*w-t+3)) by omega, R_neg, h]
    omega
  · rw [ite_eq_left (c := (t+1) % 2 = 0) (by omega), ite_eq_right p, ite_eq_left (c := (t-1) % 2 = 0) (by omega),
      show 1 * f (3*w - t + 3) + 1 * f (3*w - t - 3) = f (3*w-t-3) + f (3*w-t+3) by omega, h]
    omega

theorem rc_cases (n : Int) : (rc n = 0 ∨ rc n = 1 ∨ rc n = -1) ∧ rc (n+2) = -rc n := by
  unfold rc
  have : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by omega
  rcases this with h | h | h | h
  all_goals
    first
      | (have e : (n+2) % 4 = 2 := by omega
         rw [h, e]; decide)
      | (have e : (n+2) % 4 = 3 := by omega
         rw [h, e]; decide)
      | (have e : (n+2) % 4 = 0 := by omega
         rw [h, e]; decide)
      | (have e : (n+2) % 4 = 1 := by omega
         rw [h, e]; decide)

/-- guide cells receive total zero or one unmatched unit: they never notice their ends -/
theorem G_step (lo hi w t : Int) : G lo hi w (t+1) = R (G lo hi (w+1) t + G lo hi (w-1) t) - G lo hi w (t-1) := by
  have a := rc_cases (t - w - 1)
  rw [show t - w - 1 + 2 = t - w + 1 by omega] at a
  unfold G R
  rw [show t + 1 - w = t - w + 1 by omega, show t - (w+1) = t - w - 1 by omega,
    show t - (w-1) = t - w + 1 by omega, show t - 1 - w = t - w - 1 by omega, a.2]
  by_cases h1 : lo ≤ w ∧ w ≤ hi <;> by_cases h2 : lo ≤ w+1 ∧ w+1 ≤ hi <;> by_cases h3 : lo ≤ w-1 ∧ w-1 ≤ hi <;>
    simp only [h1, h2, h3, and_self, ite_true, ite_false] <;> omega

/-- the screening inequality: beside the pulse the guide cancels the excess -/
theorem screen (lo hi w t : Int) (h1 : 3 * lo ≤ t + 2) (h2 : t + 4 ≤ 3 * hi) :
    -1 ≤ P w t + G lo hi w t ∧ P w t + G lo hi w t ≤ 1 := by
  have a := (rc_cases (t - w)).1
  by_cases h : 3*w - t < 0 ∨ 6 < 3*w - t
  · unfold P G; rw [f_zero _ h]; split <;> omega
  · have hn : 3*w-t = 0 ∨ 3*w-t = 1 ∨ 3*w-t = 2 ∨ 3*w-t = 3 ∨ 3*w-t = 4 ∨ 3*w-t = 5 ∨ 3*w-t = 6 := by omega
    unfold P G
    rcases hn with e | e | e | e | e | e | e <;> rw [e]
    · have : f 0 = 1 := rfl
      have p : (t - w) % 4 = 0 ∧ t % 2 = 0 ∨ (t - w) % 4 = 2 ∧ ¬ t % 2 = 0 := by omega
      rcases p with ⟨p, q⟩ | ⟨p, q⟩
      · simp only [q, ite_true, this]; unfold rc; rw [p]; split <;> decide
      · simp only [q, ite_false, this]; unfold rc; rw [p]; split <;> decide
    · have : f 1 = 0 := rfl
      rw [this]; split <;> omega
    · have : f 2 = -2 := rfl
      have g : lo ≤ w ∧ w ≤ hi := by omega
      have p : (t - w) % 4 = 2 ∧ t % 2 = 0 ∨ (t - w) % 4 = 0 ∧ ¬ t % 2 = 0 := by omega
      rw [ite_eq_left g]
      rcases p with ⟨p, q⟩ | ⟨p, q⟩
      · simp only [q, ite_true, this]; unfold rc; rw [p]; decide
      · simp only [q, ite_false, this]; unfold rc; rw [p]; decide
    · have : f 3 = 0 := rfl
      rw [this]; split <;> omega
    · have : f 4 = 2 := rfl
      have g : lo ≤ w ∧ w ≤ hi := by omega
      have p : (t - w) % 4 = 0 ∧ t % 2 = 0 ∨ (t - w) % 4 = 2 ∧ ¬ t % 2 = 0 := by omega
      rw [ite_eq_left g]
      rcases p with ⟨p, q⟩ | ⟨p, q⟩
      · simp only [q, ite_true, this]; unfold rc; rw [p]; decide
      · simp only [q, ite_false, this]; unfold rc; rw [p]; decide
    · have : f 5 = 0 := rfl
      rw [this]; split <;> omega
    · have : f 6 = -1 := rfl
      have p : (t - w) % 4 = 2 ∧ t % 2 = 0 ∨ (t - w) % 4 = 0 ∧ ¬ t % 2 = 0 := by omega
      rcases p with ⟨p, q⟩ | ⟨p, q⟩
      · simp only [q, ite_true, this]; unfold rc; rw [p]; split <;> decide
      · simp only [q, ite_false, this]; unfold rc; rw [p]; split <;> decide

theorem R_small (m : Int) (h : -1 ≤ m ∧ m ≤ 1) : R m = 0 := by unfold R; omega

theorem G_small (lo hi w t : Int) : -1 ≤ G lo hi w t ∧ G lo hi w t ≤ 1 := by
  have a := (rc_cases (t - w)).1
  unfold G; split <;> omega

theorem P_small (w t : Int) : -2 ≤ P w t ∧ P w t ≤ 2 := by
  unfold P f
  repeat' split
  all_goals decide

theorem field_far (on : Bool) (lo hi x y w t : Int) (h : x < -1 ∨ 1 < x ∨ y < -1 ∨ 1 < y) :
    field on lo hi x y w t = 0 := by
  unfold field; rw [ite_eq_right (by omega), ite_eq_right (by omega)]

theorem field_small (on : Bool) (lo hi x y w t : Int) :
    -2 ≤ field on lo hi x y w t ∧ field on lo hi x y w t ≤ 2 := by
  have := P_small w t
  have := G_small lo hi w t
  unfold field; repeat' split
  all_goals omega

/-- The exact solution. The pulse stays in the single column (0,0); the two guide columns return
to their own free motion; every other cell of space stays at the background value. -/
theorem wire (on : Bool) (lo hi x y w t : Int) (h : on = true → 3 * lo ≤ t + 2 ∧ t + 4 ≤ 3 * hi) :
    field on lo hi x y w (t+1) = R (nbr (field on lo hi) x y w t) - field on lo hi x y w (t-1) := by
  have g := G_small lo hi w t
  have sc : -1 ≤ (if on then P w t else 0) + G lo hi w t ∧ (if on then P w t else 0) + G lo hi w t ≤ 1 := by
    cases on with
    | false => simp only [Bool.false_eq_true, ite_false]; omega
    | true => simp only [ite_true]; exact screen lo hi w t (h rfl).1 (h rfl).2
  have ps : (if on then P w (t+1) else 0) = R ((if on then P (w+1) t else 0) + (if on then P (w-1) t else 0))
      - (if on then P w (t-1) else 0) := by
    cases on with
    | false => rfl
    | true => simp only [ite_true]; exact P_step w t
  have gs := G_step lo hi w t
  by_cases far : x < -2 ∨ 2 < x ∨ y < -2 ∨ 2 < y
  · unfold nbr
    rw [field_far on lo hi x y w (t+1) (by omega), field_far on lo hi x y w (t-1) (by omega),
      field_far on lo hi (x+1) y w t (by omega), field_far on lo hi (x-1) y w t (by omega),
      field_far on lo hi x (y+1) w t (by omega), field_far on lo hi x (y-1) w t (by omega),
      field_far on lo hi x y (w+1) t (by omega), field_far on lo hi x y (w-1) t (by omega)]
    rfl
  · have hx : x = -2 ∨ x = -1 ∨ x = 0 ∨ x = 1 ∨ x = 2 := by omega
    have hy : y = -2 ∨ y = -1 ∨ y = 0 ∨ y = 1 ∨ y = 2 := by omega
    have r1 := R_small _ sc
    have r1' := r1
    rw [Int.add_comm] at r1'
    have r2 := R_small _ g
    have r3 : R 0 = 0 := rfl
    unfold nbr field
    rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
      simp [r1, r1', r2, r3] <;> first | exact ps | exact gs | omega

/-- raw values on the eight-level lattice -/
def Raw (Z : Nat → Int → Int → Int → Int) : Prop := ∀ j x y w,
  Z (j+2) x y w = ((Z (j+1) (x+1) y w + Z (j+1) (x-1) y w + Z (j+1) x (y+1) w + Z (j+1) x (y-1) w
    + Z (j+1) x y (w+1) + Z (j+1) x y (w-1) + 1) / 3 - Z j x y w) % 8

/-- Delivery: whatever finite guide length is chosen, a trajectory started on the solution stays on it
until the pulse reaches the far end of the guide. -/
theorem delivery (lo hi t0 : Int) (hlo : 3 * lo ≤ t0 + 2) (Z : Nat → Int → Int → Int → Int) (hZ : Raw Z)
    (h0 : ∀ x y w, Z 0 x y w = 3 + field true lo hi x y w (t0 - 1))
    (h1 : ∀ x y w, Z 1 x y w = 3 + field true lo hi x y w t0) :
    ∀ j : Nat, t0 + j + 3 ≤ 3 * hi → ∀ x y w, Z (j+1) x y w = 3 + field true lo hi x y w (t0 + j) := by
  suffices H : ∀ j : Nat, t0 + j + 3 ≤ 3 * hi →
      (∀ x y w, Z j x y w = 3 + field true lo hi x y w (t0 + j - 1)) ∧
      (∀ x y w, Z (j+1) x y w = 3 + field true lo hi x y w (t0 + j)) from fun j hj => (H j hj).2
  intro j
  induction j with
  | zero => intro _; simpa using ⟨h0, h1⟩
  | succ j ih =>
    intro hj
    obtain ⟨e0, e1⟩ := ih (by omega)
    refine ⟨fun x y w => ?_, fun x y w => ?_⟩
    · rw [e1, show t0 + ((j+1 : Nat):Int) - 1 = t0 + j by omega]
    · rw [hZ j x y w]
      simp only [e0, e1]
      have k := wire true lo hi x y w (t0 + j) (fun _ => ⟨by omega, by omega⟩)
      have b := field_small true lo hi x y w (t0 + j + 1)
      rw [show t0 + ((j+1 : Nat):Int) = t0 + j + 1 by omega]
      unfold R nbr at k
      omega

end Wire

#print axioms Wire.wire
#print axioms Wire.delivery
