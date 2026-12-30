/-!
# Error growth in the rounded cubic rule on Z^3  (Lean 4 core only)
Rule in displacement form:  d (t+2) r = R (sum of the six neighbours of d (t+1)) - d t r,   R m = floor((m+1)/3).
-/
namespace Gun
set_option maxRecDepth 100000
abbrev Fld := Int → Int → Int → Int
def R (m : Int) : Int := (m + 1) / 3
def nb (f : Fld) (x y z : Int) : Int :=
  f (x+1) y z + f (x-1) y z + f x (y+1) z + f x (y-1) z + f x y (z+1) + f x y (z-1)
/-- a history of the unwrapped (integer) rule -/
def Sol (d : Nat → Fld) : Prop := ∀ t x y z, d (t+2) x y z = R (nb (d (t+1)) x y z) - d t x y z
/-- the evolution of two given slices -/
def ev (a b : Fld) : Nat → Fld
  | 0 => a
  | 1 => b
  | n+2 => fun x y z => R (nb (ev a b (n+1)) x y z) - ev a b n x y z

theorem ev_sol (a b : Fld) : Sol (ev a b) := fun _ _ _ _ => rfl
theorem sol_unique {d e : Nat → Fld} (hd : Sol d) (he : Sol e) (h0 : d 0 = e 0) (h1 : d 1 = e 1) (t : Nat) :
    d t = e t := by
  have : d t = e t ∧ d (t+1) = e (t+1) := by
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩; funext x y z; rw [hd, he, ih.1, ih.2]
  exact this.1

/-! ## The glider train and the source, in closed form -/
/-- lower corner of the 2-cube that holds the glider at phase s -/
def kb (s : Int) : Int := if s ≤ 1 then -1 else if s ≤ 7 then 0 else 1
/-- value of a glider cell; n = number of coordinates at the upper corner -/
def tm (s n : Int) : Int :=
  if s = 0 then (if n = 3 then 1 else if n = 1 then -1 else 0)
  else if s = 1 then (if n = 2 then -1 else 0)
  else if s = 2 then (if n = 0 then -2 else 0)
  else if s = 3 then (if n = 1 then -1 else 0)
  else if s = 4 then (if n = 2 then -1 else if n = 0 then 1 else 0)
  else if s = 5 then (if n = 3 then -1 else if n = 1 then 1 else 0)
  else if s = 6 then (if n = 2 then 1 else 0)
  else if s = 7 then (if n = 3 then 2 else 0)
  else if s = 8 then (if n = 1 then 1 else 0)
  else (if n = 2 then 1 else if n = 0 then -1 else 0)
/-- train on the main diagonal; glider number j is present iff b j. Period index m, phase s. -/
def tr (b : Int → Bool) (m s : Int) : Fld := fun x y z =>
  if (y - kb s)/2 = (x - kb s)/2 ∧ (z - kb s)/2 = (x - kb s)/2 ∧ b (m - (x - kb s)/2) = true
  then tm s ((x - kb s)%2 + (y - kb s)%2 + (z - kb s)%2) else 0
def train (b : Int → Bool) (t : Int) : Fld := tr b (t/10) (t%10)

theorem tr_congr {b b' : Int → Bool} {m m' : Int} (s x y z : Int)
    (h : ∀ i, i = (x - kb s)/2 → b (m - i) = b' (m' - i)) :
    tr b m s x y z = tr b' m' s x y z := by
  have := h _ rfl; unfold tr; rw [this]
theorem tr_zero {b : Int → Bool} {m s x y z : Int} (h : y - x ≥ 2 ∨ y - x ≤ -2 ∨ z - x ≥ 2 ∨ z - x ≤ -2) :
    tr b m s x y z = 0 := by
  unfold tr; rw [ite_eq_right]; rintro ⟨h1, h2, _⟩; omega
theorem tr_shift (b : Int → Bool) (m s x y z k : Int) :
    tr b m s (x + 2*k) (y + 2*k) (z + 2*k) = tr (fun j => b (j - k)) m s x y z := by
  unfold tr
  have e : ∀ u : Int, (u + 2*k - kb s)/2 = (u - kb s)/2 + k := by intro u; omega
  have f : ∀ u : Int, (u + 2*k - kb s)%2 = (u - kb s)%2 := by intro u; omega
  simp only [e, f]
  have g : m - ((x - kb s)/2 + k) = m - (x - kb s)/2 - k := by omega
  rw [g]
  by_cases h : (y - kb s)/2 = (x - kb s)/2 ∧ (z - kb s)/2 = (x - kb s)/2 ∧ b (m - (x - kb s)/2 - k) = true
  · rw [ite_eq_left h, ite_eq_left ⟨by omega, by omega, h.2.2⟩]
  · rw [ite_eq_right h, ite_eq_right]; rintro ⟨h1, h2, h3⟩; exact h ⟨by omega, by omega, h3⟩

def pick (p q r u : Bool) : Int → Bool := fun j =>
  if j = -1 then p else if j = 0 then q else if j = 1 then r else if j = 2 then u else false
def stepOK (f0 f1 f2 : Fld) (x y z : Int) : Prop := f2 x y z = R (nb f1 x y z) - f0 x y z
instance (f0 f1 f2 x y z) : Decidable (stepOK f0 f1 f2 x y z) := inferInstanceAs (Decidable (_ = _))

theorem train_check : ∀ p q r u : Bool, ∀ s : Fin 10, ∀ x : Fin 2, ∀ y z : Fin 7,
    stepOK (train (pick p q r u) s.val) (train (pick p q r u) (s.val+1)) (train (pick p q r u) (s.val+2))
      x.val (x.val + y.val - 3) (x.val + z.val - 3) := by decide +kernel


theorem stepOK_shift {f0 f1 f2 g0 g1 g2 : Fld} {k : Int}
    (h0 : ∀ x y z, f0 (x + 2*k) (y + 2*k) (z + 2*k) = g0 x y z)
    (h1 : ∀ x y z, f1 (x + 2*k) (y + 2*k) (z + 2*k) = g1 x y z)
    (h2 : ∀ x y z, f2 (x + 2*k) (y + 2*k) (z + 2*k) = g2 x y z) {x y z : Int}
    (h : stepOK g0 g1 g2 x y z) : stepOK f0 f1 f2 (x + 2*k) (y + 2*k) (z + 2*k) := by
  unfold stepOK nb at *
  have a : ∀ u : Int, u + 2*k + 1 = (u+1) + 2*k := by intro u; omega
  have b : ∀ u : Int, u + 2*k - 1 = (u-1) + 2*k := by intro u; omega
  rw [a x, b x, a y, b y, a z, b z, h0, h2]; simp only [h1]; exact h

theorem kb_mem (s : Int) : kb s = -1 ∨ kb s = 0 ∨ kb s = 1 := by
  unfold kb; split
  · exact Or.inl rfl
  · split
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)

/-- off the diagonal everything vanishes -/
theorem train_off (b : Int → Bool) (t x y z : Int) (h : y - x ≥ 4 ∨ y - x ≤ -4 ∨ z - x ≥ 4 ∨ z - x ≤ -4) :
    stepOK (train b t) (train b (t+1)) (train b (t+2)) x y z := by
  unfold stepOK nb train
  rw [tr_zero, tr_zero, tr_zero, tr_zero, tr_zero, tr_zero, tr_zero, tr_zero] <;> first | rfl | omega

theorem train_period (b : Int → Bool) (m t : Int) : train b (t + 10*m) = train (fun j => b (j + m)) t := by
  funext x y z; unfold train
  have e1 : (t + 10*m)/10 = t/10 + m := by omega
  have e2 : (t + 10*m)%10 = t%10 := by omega
  rw [e1, e2]; unfold tr
  have g : t/10 + m - (x - kb (t%10))/2 = t/10 - (x - kb (t%10))/2 + m := by omega
  rw [g]

theorem train_local (b : Int → Bool) (s : Int) (h0 : 0 ≤ s) (h1 : s < 10) (x : Int) (hx : x = 0 ∨ x = 1) (y z : Int) :
    stepOK (train b s) (train b (s+1)) (train b (s+2)) x y z := by
  by_cases hf : y - x ≥ 4 ∨ y - x ≤ -4 ∨ z - x ≥ 4 ∨ z - x ≤ -4
  · exact train_off b s x y z hf
  · have key : ∀ t u v w : Int, 0 ≤ t → t < 12 → -1 ≤ u → u ≤ 2 →
        train b t u v w = train (pick (b (-1)) (b 0) (b 1) (b 2)) t u v w := by
      intro t u v w a1 a2 a3 a4; unfold train
      refine tr_congr _ _ _ _ ?_
      intro i hi
      have hk := kb_mem (t%10)
      have hk2 : t/10 = 0 ∨ (t/10 = 1 ∧ kb (t%10) = -1) := by
        by_cases c : t < 10
        · left; omega
        · right; refine ⟨by omega, ?_⟩; unfold kb; rw [ite_eq_left]; omega
      have hr : t/10 - i = -1 ∨ t/10 - i = 0 ∨ t/10 - i = 1 ∨ t/10 - i = 2 := by omega
      unfold pick
      rcases hr with h | h | h | h <;> rw [h] <;> simp
    have c := train_check (b (-1)) (b 0) (b 1) (b 2) ⟨s.toNat, by omega⟩ ⟨x.toNat, by omega⟩
      ⟨(y - x + 3).toNat, by omega⟩ ⟨(z - x + 3).toNat, by omega⟩
    have e1 : ((s.toNat : Nat) : Int) = s := by omega
    have e2 : ((x.toNat : Nat) : Int) = x := by omega
    have e3 : (x : Int) + (((y - x + 3).toNat : Nat) : Int) - 3 = y := by omega
    have e4 : (x : Int) + (((z - x + 3).toNat : Nat) : Int) - 3 = z := by omega
    simp only [e1, e2, e3, e4] at c
    unfold stepOK nb at *
    rw [key s, key (s+2), key (s+1), key (s+1), key (s+1), key (s+1), key (s+1), key (s+1)] <;> first | exact c | omega

/-- **Bit-stream theorem.** For every choice b of present/absent gliders the train is an exact history,
for all integer times, at every site. -/
theorem train_ok (b : Int → Bool) (t x y z : Int) :
    stepOK (train b t) (train b (t+1)) (train b (t+2)) x y z := by
  have ht : t = t%10 + 10*(t/10) := by omega
  have h1 : t + 1 = (t%10+1) + 10*(t/10) := by omega
  have h2 : t + 2 = (t%10+2) + 10*(t/10) := by omega
  rw [h1, h2]; conv => arg 1; rw [ht]
  rw [train_period, train_period, train_period]
  generalize hb : (fun j => b (j + t/10)) = b'
  generalize hs : t%10 = s
  have hs0 : 0 ≤ s := by omega
  have hs1 : s < 10 := by omega
  have hx : x = x%2 + 2*(x/2) := by omega
  have hy : y = (y - 2*(x/2)) + 2*(x/2) := by omega
  have hz : z = (z - 2*(x/2)) + 2*(x/2) := by omega
  generalize hk : x/2 = k at hx hy hz
  rw [hx, hy, hz]
  refine stepOK_shift (k := k) (fun _ _ _ => tr_shift b' _ _ _ _ _ _) (fun _ _ _ => tr_shift b' _ _ _ _ _ _)
    (fun _ _ _ => tr_shift b' _ _ _ _ _ _) ?_
  exact train_local (fun j => b' (j - k)) s hs0 hs1 _ (by omega) _ _

/-! ## The gun -/
/-- the pulsating source, as a function of |25x+5y+z| inside the box |x|,|y|,|z| ≤ 2 -/
def ct (s : Int) (k : Nat) : Int :=
  if s = 0 then 0
  else if s = 1 then (if k = 19 ∨ k = 21 ∨ k = 29 then -1 else 0)
  else if s = 2 then (if k = 4 ∨ k = 20 ∨ k = 24 then -1 else 0)
  else if s = 3 then (if k = 1 ∨ k = 5 ∨ k = 25 then -1 else 0)
  else if s = 4 then (if k = 0 then -2 else if k = 6 ∨ k = 26 ∨ k = 30 then -1 else 0)
  else if s = 5 then (if k = 31 then -1 else 0)
  else if s = 6 then (if k = 0 then 2 else if k = 6 ∨ k = 26 ∨ k = 30 then 1 else 0)
  else if s = 7 then (if k = 31 then 2 else if k = 1 ∨ k = 5 ∨ k = 25 then 1 else 0)
  else if s = 8 then (if k = 4 ∨ k = 20 ∨ k = 24 ∨ k = 32 ∨ k = 36 ∨ k = 56 then 1 else 0)
  else (if k = 31 then -1 else if k = 19 ∨ k = 21 ∨ k = 29 ∨ k = 37 ∨ k = 57 ∨ k = 61 then 1 else 0)
def cen (s : Int) : Fld := fun x y z =>
  if -2 ≤ x ∧ x ≤ 2 ∧ -2 ≤ y ∧ y ≤ 2 ∧ -2 ≤ z ∧ z ≤ 2 then ct s (25*x + 5*y + z).natAbs else 0
def pos : Int → Bool := fun j => decide (0 ≤ j)
/-- gliders already emitted along +(1,1,1) -/
def trp (m s : Int) : Fld := fun x y z => if 1 ≤ (x - kb s)/2 then tr pos m s x y z else 0
def gun' (m s : Int) : Fld := fun x y z => cen s x y z + trp m s x y z + trp m s (-x) (-y) (-z)
def gun (t : Int) : Fld := gun' (t/10) (t%10)

theorem gun_check : ∀ m : Fin 3, ∀ s : Fin 10, ∀ x y z : Fin 7,
    stepOK (gun (10*m.val + s.val)) (gun (10*m.val + s.val + 1)) (gun (10*m.val + s.val + 2))
      (x.val - 3) (x.val - 3 + y.val - 3) (x.val - 3 + z.val - 3) := by decide +kernel
theorem cen_check : ∀ s : Fin 10, ∀ x y z : Fin 5, ((x.val + 3 ≤ y.val ∨ y.val + 3 ≤ x.val) ∨ x.val + 3 ≤ z.val ∨ z.val + 3 ≤ x.val) →
    cen s.val (x.val - 2) (y.val - 2) (z.val - 2) = 0 := by decide +kernel

theorem cen_off {s x y z : Int} (h0 : 0 ≤ s) (h1 : s < 10)
    (h : y - x ≥ 3 ∨ y - x ≤ -3 ∨ z - x ≥ 3 ∨ z - x ≤ -3) : cen s x y z = 0 := by
  by_cases hb : -2 ≤ x ∧ x ≤ 2 ∧ -2 ≤ y ∧ y ≤ 2 ∧ -2 ≤ z ∧ z ≤ 2
  · have c := cen_check ⟨s.toNat, by omega⟩ ⟨(x+2).toNat, by omega⟩ ⟨(y+2).toNat, by omega⟩ ⟨(z+2).toNat, by omega⟩
      (by simp only []; omega)
    have e1 : ((s.toNat : Nat) : Int) = s := by omega
    have e2 : (((x+2).toNat : Nat) : Int) - 2 = x := by omega
    have e3 : (((y+2).toNat : Nat) : Int) - 2 = y := by omega
    have e4 : (((z+2).toNat : Nat) : Int) - 2 = z := by omega
    simp only [e1, e2, e3, e4] at c; exact c
  · unfold cen; rw [ite_eq_right]; exact hb
theorem trp_zero {m s x y z : Int} (h : y - x ≥ 2 ∨ y - x ≤ -2 ∨ z - x ≥ 2 ∨ z - x ≤ -2) : trp m s x y z = 0 := by
  unfold trp; rw [tr_zero h]; simp
theorem gun_zero {t x y z : Int} (h : y - x ≥ 3 ∨ y - x ≤ -3 ∨ z - x ≥ 3 ∨ z - x ≤ -3) : gun t x y z = 0 := by
  unfold gun gun'; rw [cen_off (by omega) (by omega) h, trp_zero (by omega), trp_zero (by omega)]; rfl
theorem gun_even (t x y z : Int) : gun t (-x) (-y) (-z) = gun t x y z := by
  have c : cen (t%10) (-x) (-y) (-z) = cen (t%10) x y z := by
    unfold cen
    have k : (25 * -x + 5 * -y + -z).natAbs = (25*x + 5*y + z).natAbs := by omega
    rw [k]
    by_cases hb : -2 ≤ x ∧ x ≤ 2 ∧ -2 ≤ y ∧ y ≤ 2 ∧ -2 ≤ z ∧ z ≤ 2
    · rw [ite_eq_left hb, ite_eq_left]; omega
    · rw [ite_eq_right hb, ite_eq_right]; omega
  unfold gun gun'; simp only [c, Int.neg_neg]; omega
/-- to the right of the source the gun is a train -/
theorem gun_far {t x y z : Int} (h : 3 ≤ x) : gun t x y z = train pos t x y z := by
  have hk := kb_mem (t%10)
  unfold gun gun' train
  have c : cen (t%10) x y z = 0 := by unfold cen; rw [ite_eq_right]; omega
  have d : trp (t/10) (t%10) (-x) (-y) (-z) = 0 := by unfold trp; rw [ite_eq_right]; omega
  have e : trp (t/10) (t%10) x y z = tr pos (t/10) (t%10) x y z := by unfold trp; rw [ite_eq_left]; omega
  rw [c, d, e]; omega
/-- near the source the number of gliders already far away does not matter -/
theorem gun_clip {m s x y z : Int} (hm : 2 ≤ m) (h : x ≤ 4) (h' : -4 ≤ x) : gun' m s x y z = gun' 2 s x y z := by
  have hk := kb_mem s
  have a : ∀ u v w : Int, u ≤ 4 → trp m s u v w = trp 2 s u v w := by
    intro u v w hu; unfold trp
    rw [tr_congr s u v w (b := pos) (b' := pos) (m := m) (m' := 2)]
    intro i hi; unfold pos; simp only [decide_eq_decide]; omega
  unfold gun'; rw [a x y z h, a (-x) (-y) (-z) (by omega)]

theorem stepOK_flip {f0 f1 f2 : Fld} (h0 : ∀ x y z, f0 (-x) (-y) (-z) = f0 x y z) (h1 : ∀ x y z, f1 (-x) (-y) (-z) = f1 x y z)
    (h2 : ∀ x y z, f2 (-x) (-y) (-z) = f2 x y z) {x y z : Int} (h : stepOK f0 f1 f2 (-x) (-y) (-z)) :
    stepOK f0 f1 f2 x y z := by
  unfold stepOK nb at *
  have a : ∀ u : Int, -u + 1 = -(u - 1) := by intro u; omega
  have b : ∀ u : Int, -u - 1 = -(u + 1) := by intro u; omega
  rw [a x, b x, a y, b y, a z, b z] at h; simp only [h0, h1, h2] at h; rw [h]
  have e : ∀ p q r s t u : Int, p + q + r + s + t + u = q + p + s + r + u + t := by intros; omega
  rw [e]

theorem gun_right (t : Int) {x y z : Int} (h : 4 ≤ x) : stepOK (gun t) (gun (t+1)) (gun (t+2)) x y z := by
  have c := train_ok pos t x y z
  unfold stepOK nb at *
  rw [gun_far, gun_far, gun_far, gun_far, gun_far, gun_far, gun_far, gun_far] <;> first | exact c | omega

theorem gun_near {t x y z : Int} (ht : 0 ≤ t) (h : x ≤ 3) (h' : -3 ≤ x) : stepOK (gun t) (gun (t+1)) (gun (t+2)) x y z := by
  by_cases hf : y - x ≥ 4 ∨ y - x ≤ -4 ∨ z - x ≥ 4 ∨ z - x ≤ -4
  · unfold stepOK nb
    rw [gun_zero, gun_zero, gun_zero, gun_zero, gun_zero, gun_zero, gun_zero, gun_zero] <;> first | rfl | omega
  · have main : ∀ m s : Int, 0 ≤ m → m ≤ 2 → 0 ≤ s → s < 10 →
        stepOK (gun (10*m+s)) (gun (10*m+s+1)) (gun (10*m+s+2)) x y z := by
      intro m s a1 a2 a3 a4
      have c := gun_check ⟨m.toNat, by omega⟩ ⟨s.toNat, by omega⟩ ⟨(x+3).toNat, by omega⟩
        ⟨(y-x+3).toNat, by omega⟩ ⟨(z-x+3).toNat, by omega⟩
      have e0 : ((m.toNat : Nat) : Int) = m := by omega
      have e1 : ((s.toNat : Nat) : Int) = s := by omega
      have e2 : (((x+3).toNat : Nat) : Int) - 3 = x := by omega
      have e3 : x + (((y-x+3).toNat : Nat) : Int) - 3 = y := by omega
      have e4 : x + (((z-x+3).toNat : Nat) : Int) - 3 = z := by omega
      simp only [e0, e1, e2, e3, e4] at c; exact c
    by_cases hm : t/10 ≤ 2
    · have := main (t/10) (t%10) (by omega) hm (by omega) (by omega)
      have e : 10*(t/10) + t%10 = t := by omega
      rw [e] at this; exact this
    · have c := main 2 (t%10) (by omega) (by omega) (by omega) (by omega)
      have key : ∀ i u v w : Int, 0 ≤ i → i ≤ 2 → u ≤ 4 → -4 ≤ u → gun (t+i) u v w = gun (10*2 + t%10 + i) u v w := by
        intro i u v w b1 b2 b3 b4; unfold gun
        have e : (10*2 + t%10 + i)%10 = (t+i)%10 := by omega
        rw [e, gun_clip (m := (t+i)/10) (by omega) b3 b4, gun_clip (m := (10*2 + t%10 + i)/10) (by omega) b3 b4]
      have k0 := key 0 x y z (by omega) (by omega) (by omega) (by omega)
      simp only [Int.add_zero] at k0
      unfold stepOK nb at *
      rw [k0, key 2, key 1, key 1, key 1, key 1, key 1, key 1] <;> first | exact c | omega

theorem gun_ok {t : Int} (ht : 0 ≤ t) (x y z : Int) : stepOK (gun t) (gun (t+1)) (gun (t+2)) x y z := by
  by_cases h1 : 4 ≤ x
  · exact gun_right t h1
  · by_cases h2 : x ≤ -4
    · exact stepOK_flip (gun_even _) (gun_even _) (gun_even _) (gun_right t (by omega))
    · exact gun_near ht (by omega) (by omega)

/-- the gun as a history in natural time -/
def G (t : Nat) : Fld := gun (t : Int)
/-- **Gun.** The closed form is an exact history. -/
theorem gun_sol : Sol G := by
  intro t x y z
  have h := gun_ok (t := (t : Int)) (by omega) x y z
  unfold stepOK at h; unfold G; push_cast; exact h

def zero : Fld := fun _ _ _ => 0
/-- six unit errors: the corners of a cube of side 2 except two opposite ones -/
def six : Fld := fun x y z =>
  if (x = 1 ∨ x = -1) ∧ (y = 1 ∨ y = -1) ∧ (z = 1 ∨ z = -1) ∧ ¬ (x = y ∧ y = z) then -1 else 0

theorem trp_start (s x y z : Int) (_hs : 0 ≤ s ∧ s ≤ 1) : trp 0 s x y z = 0 := by
  unfold trp; split
  · unfold tr; rw [ite_eq_right]; rintro ⟨_, _, h⟩; unfold pos at h; simp only [decide_eq_true_eq] at h; omega
  · rfl
theorem G0 : G 0 = zero := by
  funext x y z
  show cen 0 x y z + trp 0 0 x y z + trp 0 0 (-x) (-y) (-z) = 0
  rw [trp_start _ _ _ _ (by omega), trp_start _ _ _ _ (by omega)]
  unfold cen ct; simp
theorem six_check : ∀ x y z : Fin 5, cen 1 (x.val - 2) (y.val - 2) (z.val - 2) = six (x.val - 2) (y.val - 2) (z.val - 2) := by
  decide +kernel
theorem G1 : G 1 = six := by
  funext x y z
  show cen 1 x y z + trp 0 1 x y z + trp 0 1 (-x) (-y) (-z) = six x y z
  rw [trp_start _ _ _ _ (by omega), trp_start _ _ _ _ (by omega)]
  by_cases hb : -2 ≤ x ∧ x ≤ 2 ∧ -2 ≤ y ∧ y ≤ 2 ∧ -2 ≤ z ∧ z ≤ 2
  · have c := six_check ⟨(x+2).toNat, by omega⟩ ⟨(y+2).toNat, by omega⟩ ⟨(z+2).toNat, by omega⟩
    have e2 : (((x+2).toNat : Nat) : Int) - 2 = x := by omega
    have e3 : (((y+2).toNat : Nat) : Int) - 2 = y := by omega
    have e4 : (((z+2).toNat : Nat) : Int) - 2 = z := by omega
    simp only [e2, e3, e4] at c; omega
  · unfold cen six; rw [ite_eq_right hb, ite_eq_right]
    · rfl
    · omega

/-- at tick 10N the N cells (2i,2i,2i), 1 ≤ i ≤ N, are all one level off -/
theorem G_grows (N : Nat) (i : Int) (h1 : 1 ≤ i) (h2 : i ≤ N) : G (10*N) (2*i) (2*i) (2*i) = 1 := by
  unfold G
  by_cases h : i = 1
  · subst h
    unfold gun gun'
    have a : ((10*N : Nat) : Int)/10 = N := by omega
    have b : ((10*N : Nat) : Int)%10 = 0 := by omega
    rw [a, b]
    have c : cen 0 (2*1) (2*1) (2*1) = 0 := by decide
    have d : trp N 0 (-(2*1)) (-(2*1)) (-(2*1)) = 0 := by unfold trp; rw [ite_eq_right]; unfold kb; omega
    have e : trp N 0 (2*1) (2*1) (2*1) = 1 := by
      unfold trp tr pos kb; simp only [Int.reduceMul, Int.reduceLE, ite_true, Int.reduceSub, Int.reduceNeg, Int.reduceDiv, Int.reduceMod, Int.reduceAdd]
      rw [ite_eq_left]
      · decide
      · refine ⟨trivial, trivial, ?_⟩; simp; omega
    omega
  · rw [gun_far (by omega)]; unfold train
    have a : ((10*N : Nat) : Int)/10 = N := by omega
    have b : ((10*N : Nat) : Int)%10 = 0 := by omega
    rw [a, b]; unfold tr kb
    have e : (2*i - -1)/2 = i := by omega
    have f : (2*i - -1)%2 = 1 := by omega
    simp only [e, f, Int.reduceLE, ite_true]
    rw [ite_eq_left]
    · decide
    · refine ⟨trivial, trivial, ?_⟩; unfold pos; simp; omega

/-! ## Backgrounds -/
/-- every neighbour sum is a multiple of three, from slice 1 on -/
def Silent (X : Nat → Fld) : Prop := ∀ t x y z, nb (X (t+1)) x y z % 3 = 0
def add (f g : Fld) : Fld := fun x y z => f x y z + g x y z
theorem nb_add (f g : Fld) (x y z : Int) : nb (add f g) x y z = nb f x y z + nb g x y z := by unfold nb add; omega
theorem R_add {S m : Int} (h : S % 3 = 0) : R (S + m) = R S + R m := by unfold R; omega
/-- on a silent background errors obey exactly the flat-space rule -/
theorem transfer {X d : Nat → Fld} (hX : Sol X) (hs : Silent X) (hd : Sol d) : Sol (fun t => add (X t) (d t)) := by
  intro t x y z
  show X (t+2) x y z + d (t+2) x y z = R (nb (add (X (t+1)) (d (t+1))) x y z) - (X t x y z + d t x y z)
  rw [nb_add, R_add (hs t x y z), hX, hd]; omega

/-- one unit error of size e at site (a,b,c) -/
def one (a b c e : Int) : Fld := fun x y z => if x = a ∧ y = b ∧ z = c then e else 0
/-- the difference made by an error E put on slice t+1 of the history X, n ticks after slice t -/
def diff (X : Nat → Fld) (E : Fld) (t n : Nat) : Fld := fun x y z =>
  ev (X t) (add (X (t+1)) E) n x y z - X (t+n) x y z
/-- the error stays for ever on its own site -/
def Inert (X : Nat → Fld) (a b c e : Int) (t : Nat) : Prop :=
  ∀ n x y z, ¬ (x = a ∧ y = b ∧ z = c) → diff X (one a b c e) t n x y z = 0

theorem diff_silent {X : Nat → Fld} (hX : Sol X) (hs : Silent X) (E : Fld) (t n : Nat) : diff X E t n = ev zero E n := by
  have s1 : Sol (fun n => add (X (t+n)) (ev zero E n)) :=
    transfer (X := fun n => X (t+n)) (fun k => hX (t+k)) (fun k => hs (t+k)) (ev_sol _ _)
  have u := sol_unique (ev_sol (X t) (add (X (t+1)) E)) s1
    (by funext x y z; show _ = X (t+0) x y z + 0; simp [ev]) rfl n
  funext x y z; unfold diff; rw [u]; show X (t+n) x y z + ev zero E n x y z - X (t+n) x y z = _; omega

/-- blinking history of one unit error -/
def blink (n : Nat) : Int := if n % 4 = 1 then 1 else if n % 4 = 3 then -1 else 0
theorem blink_step (n : Nat) : blink (n+2) = - blink n := by unfold blink; split <;> split <;> (try split) <;> (try split) <;> omega
theorem blink_abs (n : Nat) : blink n = 0 ∨ blink n = 1 ∨ blink n = -1 := by
  unfold blink; split
  · exact Or.inr (Or.inl rfl)
  · split
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl rfl
theorem one_sol (a b c e : Int) (he : e = 1 ∨ e = -1) : Sol (fun n => one a b c (blink n * e)) := by
  intro n x y z
  show one a b c (blink (n+2) * e) x y z = R (nb (one a b c (blink (n+1) * e)) x y z) - one a b c (blink n * e) x y z
  have h := blink_abs (n+1)
  have v : blink (n+1) * e = 0 ∨ blink (n+1) * e = 1 ∨ blink (n+1) * e = -1 := by
    rcases h with h | h | h <;> rcases he with g | g <;> simp [h, g]
  have r : R (nb (one a b c (blink (n+1) * e)) x y z) = 0 := by
    generalize blink (n+1) * e = w at v
    have : nb (one a b c w) x y z = 0 ∨ nb (one a b c w) x y z = w := by
      unfold nb one; split <;> split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega
    unfold R; omega
  rw [r, blink_step]; unfold one; split
  · rw [Int.neg_mul]; omega
  · rfl

/-- **Individual stability.** Every single unit error stays on its site iff every neighbour sum is divisible by 3. -/
theorem singles_iff_silent {X : Nat → Fld} (hX : Sol X) :
    (∀ t a b c e, (e = 1 ∨ e = -1) → Inert X a b c e t) ↔ Silent X := by
  constructor
  · intro h t x y z
    have k : ∀ e : Int, (e = 1 ∨ e = -1) → R (nb (X (t+1)) x y z + e) = R (nb (X (t+1)) x y z) := by
      intro e he
      have i := h t (x+1) y z e he 2 x y z (by omega)
      unfold diff at i
      have j : ev (X t) (add (X (t+1)) (one (x+1) y z e)) 2 x y z = R (nb (add (X (t+1)) (one (x+1) y z e)) x y z) - X t x y z := rfl
      have w : nb (one (x+1) y z e) x y z = e := by unfold nb one; simp; omega
      rw [j, nb_add, w, hX] at i; omega
    have k1 := k 1 (Or.inl rfl); have k2 := k (-1) (Or.inr rfl)
    unfold R at k1 k2; omega
  · intro hs t a b c e he n x y z hn
    rw [diff_silent hX hs]
    have u := sol_unique (ev_sol zero (one a b c e)) (one_sol a b c e he)
      (by funext x y z; show (0:Int) = one a b c (blink 0 * e) x y z; unfold one blink; simp)
      (by funext x y z; show one a b c e x y z = one a b c (blink 1 * e) x y z; unfold blink; simp) n
    rw [u]; unfold one; rw [ite_eq_right hn]

/-- **Interactions are the obstacle.** Take ANY history X of the unwrapped rule in which every single unit error stays on
its own site for ever. Then six unit errors on one slice (any slice t+1) change, 10N ticks after slice t,
at least the N cells (2i,2i,2i). So the number of changed cells grows without bound. -/
theorem stable_singles_unstable_six {X : Nat → Fld} (hX : Sol X)
    (h : ∀ t a b c e, (e = 1 ∨ e = -1) → Inert X a b c e t) (t N : Nat) (i : Int) (h1 : 1 ≤ i) (h2 : i ≤ N) :
    diff X six t (10*N) (2*i) (2*i) (2*i) = 1 := by
  rw [diff_silent hX ((singles_iff_silent hX).1 h), sol_unique (ev_sol zero six) gun_sol G0.symm G1.symm]
  exact G_grows N i h1 h2

/-! ## Values 0..q-1 with wrap-around -/
theorem tm_abs : ∀ s : Fin 10, ∀ n : Fin 4, -2 ≤ tm s.val n.val ∧ tm s.val n.val ≤ 2 := by decide
/-- the rule with values reduced mod q -/
def SolQ (q : Int) (X : Nat → Fld) : Prop := ∀ t x y z, X (t+2) x y z = (R (nb (X (t+1)) x y z) - X t x y z) % q
/-- If X is a silent history of the wrapped rule and d a flat-space history such that X+d stays inside 0..q-1,
then X+d is a history of the wrapped rule. -/
theorem transferQ {q : Int} {X d : Nat → Fld} (hX : SolQ q X) (hs : Silent X) (hd : Sol d)
    (hr : ∀ t x y z, 0 ≤ X t x y z + d t x y z ∧ X t x y z + d t x y z < q) : SolQ q (fun t => add (X t) (d t)) := by
  intro t x y z
  show X (t+2) x y z + d (t+2) x y z = (R (nb (add (X (t+1)) (d (t+1))) x y z) - (X t x y z + d t x y z)) % q
  rw [nb_add, R_add (hs t x y z)]
  have e : R (nb (X (t+1)) x y z) + R (nb (d (t+1)) x y z) - (X t x y z + d t x y z)
      = (R (nb (X (t+1)) x y z) - X t x y z) + d (t+2) x y z := by rw [hd t x y z]; omega
  rw [e, ← Int.emod_add_emod, ← hX t x y z, Int.emod_eq_of_lt (hr (t+2) x y z).1 (hr (t+2) x y z).2]


theorem tm_abs' (s n : Int) : -2 ≤ tm s n ∧ tm s n ≤ 2 := by unfold tm; repeat' split <;> omega
theorem tr_abs (b : Int → Bool) (m s x y z : Int) : -2 ≤ tr b m s x y z ∧ tr b m s x y z ≤ 2 := by
  unfold tr; split
  · exact tm_abs' _ _
  · omega
theorem gun_abs_check : ∀ m : Fin 3, ∀ s : Fin 10, ∀ x y z : Fin 5,
    -2 ≤ gun (10*m.val + s.val) (x.val-2) (x.val-2+y.val-2) (x.val-2+z.val-2) ∧
    gun (10*m.val + s.val) (x.val-2) (x.val-2+y.val-2) (x.val-2+z.val-2) ≤ 2 := by decide +kernel
/-- the gun uses the levels -2..2 only -/
theorem gun_abs {t : Int} (ht : 0 ≤ t) (x y z : Int) : -2 ≤ gun t x y z ∧ gun t x y z ≤ 2 := by
  by_cases h1 : 3 ≤ x
  · rw [gun_far h1]; exact tr_abs _ _ _ _ _ _
  by_cases h2 : x ≤ -3
  · rw [← gun_even, gun_far (by omega)]; exact tr_abs _ _ _ _ _ _
  by_cases hf : y - x ≥ 3 ∨ y - x ≤ -3 ∨ z - x ≥ 3 ∨ z - x ≤ -3
  · rw [gun_zero hf]; omega
  have main : ∀ m s : Int, 0 ≤ m → m ≤ 2 → 0 ≤ s → s < 10 → -2 ≤ gun (10*m+s) x y z ∧ gun (10*m+s) x y z ≤ 2 := by
    intro m s a1 a2 a3 a4
    have c := gun_abs_check ⟨m.toNat, by omega⟩ ⟨s.toNat, by omega⟩ ⟨(x+2).toNat, by omega⟩
      ⟨(y-x+2).toNat, by omega⟩ ⟨(z-x+2).toNat, by omega⟩
    have e0 : ((m.toNat : Nat) : Int) = m := by omega
    have e1 : ((s.toNat : Nat) : Int) = s := by omega
    have e2 : (((x+2).toNat : Nat) : Int) - 2 = x := by omega
    have e3 : x + (((y-x+2).toNat : Nat) : Int) - 2 = y := by omega
    have e4 : x + (((z-x+2).toNat : Nat) : Int) - 2 = z := by omega
    simp only [e0, e1, e2, e3, e4] at c; exact c
  by_cases hm : t/10 ≤ 2
  · have := main (t/10) (t%10) (by omega) hm (by omega) (by omega)
    have e : 10*(t/10) + t%10 = t := by omega
    rw [e] at this; exact this
  · have c := main 2 (t%10) (by omega) (by omega) (by omega) (by omega)
    have k : gun t x y z = gun (10*2 + t%10) x y z := by
      unfold gun
      have e : (10*2 + t%10)%10 = t%10 := by omega
      rw [e, gun_clip (m := t/10) (by omega) (by omega) (by omega), gun_clip (m := (10*2 + t%10)/10) (by omega) (by omega) (by omega)]
    rw [k]; exact c

/-- **Finite q.** On every silent history with values in 2..q-3 (so q ≥ 5), for example a constant c with 2 ≤ c ≤ q-3,
six unit errors grow without bound under the true wrapped rule. -/
theorem six_errors_mod_q {q : Int} {X : Nat → Fld} (hX : SolQ q X) (hs : Silent X)
    (hr : ∀ t x y z, 2 ≤ X t x y z ∧ X t x y z + 3 ≤ q) :
    ∃ Y : Nat → Fld, SolQ q Y ∧ Y 0 = X 0 ∧ Y 1 = add (X 1) six ∧
      ∀ (N : Nat) (i : Int), 1 ≤ i → i ≤ N → Y (10*N) (2*i) (2*i) (2*i) = X (10*N) (2*i) (2*i) (2*i) + 1 := by
  refine ⟨fun t => add (X t) (G t), transferQ hX hs gun_sol ?_, ?_, ?_, ?_⟩
  · intro t x y z; have a := gun_abs (t := (t:Int)) (by omega) x y z; have b := hr t x y z; unfold G; omega
  · funext x y z; show X 0 x y z + G 0 x y z = _; rw [G0]; show X 0 x y z + 0 = _; omega
  · funext x y z; show X 1 x y z + G 1 x y z = _; rw [G1]; rfl
  · intro N i h1 h2; show X (10*N) _ _ _ + G (10*N) _ _ _ = _; rw [G_grows N i h1 h2]
/-- a constant is a silent history for every q -/
theorem const_silent (q c : Int) (h0 : 0 ≤ c) (h1 : c < q) :
    SolQ q (fun _ _ _ _ => c) ∧ Silent (fun _ _ _ _ => c) := by
  constructor
  · intro t x y z; show c = (R (c+c+c+c+c+c) - c) % q
    have : R (c+c+c+c+c+c) - c = c := by unfold R; omega
    rw [this, Int.emod_eq_of_lt h0 h1]
  · intro t x y z; show (c+c+c+c+c+c) % 3 = 0; omega

/-- **Frozen patterns.** A flat-space pattern only blinks (d (t+2) = - d t for ever) iff on both starting slices
every neighbour sum is -1, 0 or 1. -/
theorem frozen_iff {d : Nat → Fld} (hd : Sol d) :
    (∀ t x y z, d (t+2) x y z = - d t x y z) ↔
    (∀ x y z, (-1 ≤ nb (d 0) x y z ∧ nb (d 0) x y z ≤ 1) ∧ (-1 ≤ nb (d 1) x y z ∧ nb (d 1) x y z ≤ 1)) := by
  constructor
  · intro h
    have k : ∀ t x y z, -1 ≤ nb (d (t+1)) x y z ∧ nb (d (t+1)) x y z ≤ 1 := by
      intro t x y z; have a := h t x y z; rw [hd] at a; unfold R at a; omega
    intro x y z
    have a := k 1 x y z
    have b : nb (d (1+1)) x y z = - nb (d 0) x y z := by
      unfold nb; simp only [show 1 + 1 = 0 + 2 from rfl, h]; omega
    exact ⟨by omega, k 0 x y z⟩
  · intro h
    have k : ∀ t, (∀ x y z, -1 ≤ nb (d t) x y z ∧ nb (d t) x y z ≤ 1) ∧ (∀ x y z, -1 ≤ nb (d (t+1)) x y z ∧ nb (d (t+1)) x y z ≤ 1) := by
      intro t; induction t with
      | zero => exact ⟨fun x y z => (h x y z).1, fun x y z => (h x y z).2⟩
      | succ n ih =>
        refine ⟨ih.2, ?_⟩
        have e : ∀ x y z, d (n+2) x y z = - d n x y z := by
          intro x y z; have a := ih.2 x y z; rw [hd]; unfold R; omega
        intro x y z
        have b : nb (d (n+1+1)) x y z = - nb (d n) x y z := by
          unfold nb; simp only [show n + 1 + 1 = n + 2 from rfl, e]; omega
        have a := ih.1 x y z; omega
    intro t x y z; have a := (k t).2 x y z; rw [hd]; unfold R; omega

/-! ## Four unit errors send off a glider -/
/-- the bystanders: three blinking cells that never move -/
def by3 (n : Int) : Fld := fun x y z =>
  if n%4 = 0 then one 0 (-1) 0 (-1) x y z + one 0 (-1) (-2) 1 x y z
  else if n%4 = 1 then one (-1) (-1) 0 1 x y z
  else if n%4 = 2 then one 0 (-1) 0 1 x y z + one 0 (-1) (-2) (-1) x y z
  else one (-1) (-1) 0 (-1) x y z
def sg : Int → Bool := fun j => decide (j = 0)
/-- slices 0..4 : the four unit errors (slices 0 and 1) and what they do before the glider is complete -/
def early (n : Int) : Fld := fun x y z =>
  if n = 0 then one 0 (-1) 0 (-1) x y z + one 0 (-1) (-2) 1 x y z + one 0 0 (-1) (-1) x y z
  else if n = 1 then one (-1) (-1) 0 1 x y z
  else if n = 2 then one 0 (-1) 0 1 x y z + one 0 (-1) (-2) (-1) x y z + one 0 0 (-1) 1 x y z
  else if n = 3 then one 0 0 0 1 x y z + one (-1) (-1) 0 (-1) x y z
  else one 0 (-1) 0 (-1) x y z + one 0 (-1) (-2) 1 x y z + one 0 0 (-1) (-1) x y z
def four (n : Int) : Fld := fun x y z =>
  if n ≤ 4 then early n x y z else by3 n x y z + train sg (n-3) x y z

theorem four_check : ∀ n : Fin 40, ∀ x : Fin 5, ∀ y z : Fin 7,
    stepOK (four n.val) (four (n.val+1)) (four (n.val+2)) (x.val - 2) (x.val - 2 + y.val - 3) (x.val - 2 + z.val - 3) := by
  decide +kernel
theorem one_zero {a b c e x y z : Int} (h : ¬ (x = a ∧ y = b ∧ z = c)) : one a b c e x y z = 0 := by
  unfold one; rw [ite_eq_right h]
theorem four_zero {n x y z : Int} (h : y - x ≥ 3 ∨ y - x ≤ -3 ∨ z - x ≥ 3 ∨ z - x ≤ -3) : four n x y z = 0 := by
  unfold four early by3 train
  rw [tr_zero (by omega)]
  repeat rw [one_zero (by omega)]
  simp
theorem sg_zero {t x y z : Int} (h : 2 * (t/10) + 3 ≤ x ∨ x ≤ 2 * (t/10) - 2) : train sg t x y z = 0 := by
  have hk := kb_mem (t%10)
  unfold train tr; rw [ite_eq_right]; rintro ⟨_, _, h3⟩; unfold sg at h3; simp only [decide_eq_true_eq] at h3; omega
theorem four_right {n x y z : Int} (hn : 0 ≤ n) (h : 2 ≤ x) : four n x y z = train sg (n-3) x y z := by
  unfold four; split
  · by_cases hx : 3 ≤ x
    · rw [sg_zero (by omega)]; unfold early
      repeat rw [one_zero (by omega)]
      simp
    · have e : x = 2 := by omega
      have t0 : train sg (n-3) x y z = 0 := by
        have hk : kb ((n-3)%10) = -1 ∨ (n - 3)/10 = -1 := by
          by_cases c : n < 3
          · right; omega
          · left; unfold kb; rw [ite_eq_left]; omega
        have hk' := kb_mem ((n-3)%10)
        unfold train tr; rw [ite_eq_right]; rintro ⟨_, _, h3⟩; unfold sg at h3; simp only [decide_eq_true_eq] at h3; omega
      rw [t0]; unfold early
      repeat rw [one_zero (by omega)]
      simp
  · unfold by3
    repeat rw [one_zero (by omega)]
    simp
theorem four_left {n x y z : Int} (h : x ≤ -2) : four n x y z = 0 := by
  unfold four; split
  · unfold early
    repeat rw [one_zero (by omega)]
    simp
  · rw [sg_zero (by omega)]; unfold by3
    repeat rw [one_zero (by omega)]
    simp
theorem four_late {n x y z : Int} (hn : 36 ≤ n) (h : x ≤ 3) : four n x y z = by3 n x y z := by
  unfold four; rw [ite_eq_right (by omega), sg_zero (by omega)]; omega
theorem by3_period (n : Int) : by3 n = by3 (36 + n%4) := by
  unfold by3; have : (36 + n%4)%4 = n%4 := by omega
  rw [this]

theorem four_ok {n : Int} (hn : 0 ≤ n) (x y z : Int) : stepOK (four n) (four (n+1)) (four (n+2)) x y z := by
  by_cases h1 : 3 ≤ x
  · have c := train_ok sg (n-3) x y z
    have e1 : n - 3 + 1 = n + 1 - 3 := by omega
    have e2 : n - 3 + 2 = n + 2 - 3 := by omega
    rw [e1, e2] at c
    unfold stepOK nb at *
    rw [four_right, four_right, four_right, four_right, four_right, four_right, four_right, four_right] <;> first | exact c | omega
  by_cases h2 : x ≤ -3
  · unfold stepOK nb
    rw [four_left, four_left, four_left, four_left, four_left, four_left, four_left, four_left] <;> first | rfl | omega
  by_cases hf : y - x ≥ 4 ∨ y - x ≤ -4 ∨ z - x ≥ 4 ∨ z - x ≤ -4
  · unfold stepOK nb
    rw [four_zero, four_zero, four_zero, four_zero, four_zero, four_zero, four_zero, four_zero] <;> first | rfl | omega
  have main : ∀ n : Int, 0 ≤ n → n < 40 → stepOK (four n) (four (n+1)) (four (n+2)) x y z := by
    intro n a1 a2
    have c := four_check ⟨n.toNat, by omega⟩ ⟨(x+2).toNat, by omega⟩ ⟨(y-x+3).toNat, by omega⟩ ⟨(z-x+3).toNat, by omega⟩
    have e0 : ((n.toNat : Nat) : Int) = n := by omega
    have e2 : (((x+2).toNat : Nat) : Int) - 2 = x := by omega
    have e3 : x + (((y-x+3).toNat : Nat) : Int) - 3 = y := by omega
    have e4 : x + (((z-x+3).toNat : Nat) : Int) - 3 = z := by omega
    simp only [e0, e2, e3, e4] at c; exact c
  by_cases hm : n < 40
  · exact main n hn hm
  · have c := main (36 + n%4) (by omega) (by omega)
    have key : ∀ i u v w : Int, 0 ≤ i → u ≤ 3 → four (n+i) u v w = four (36 + n%4 + i) u v w := by
      intro i u v w b1 b2
      rw [four_late (by omega) b2, four_late (by omega) b2, by3_period (n+i), by3_period (36 + n%4 + i)]
      have e : (n+i)%4 = (36 + n%4 + i)%4 := by omega
      rw [e]
    have k0 := key 0 x y z (by omega) (by omega)
    simp only [Int.add_zero] at k0
    unfold stepOK nb at *
    rw [k0, key 2, key 1, key 1, key 1, key 1, key 1, key 1] <;> first | exact c | omega

/-- **Four unit errors.** Start: slice 0 has -1 at (0,-1,0), +1 at (0,-1,-2), -1 at (0,0,-1); slice 1 has +1 at (-1,-1,0).
Their exact history contains, at slice 10N+5, the value -2 at (2N,2N,2N): the damage travels for ever. -/
theorem four_errors_travel : Sol (fun n => four n) ∧ ∀ N : Nat, four (((10*N+5 : Nat)) : Int) (2*N) (2*N) (2*N) = -2 := by
  constructor
  · intro t x y z
    have h := four_ok (n := (t : Int)) (by omega) x y z
    unfold stepOK at h; push_cast; exact h
  · intro N
    unfold four; rw [ite_eq_right (by omega)]
    have b : by3 ((10*N+5 : Nat) : Int) (2*N) (2*N) (2*N) = 0 := by
      unfold by3
      repeat rw [one_zero (by omega)]
      simp
    have a : (((10*N+5 : Nat) : Int) - 3)/10 = N := by omega
    have c : (((10*N+5 : Nat) : Int) - 3)%10 = 2 := by omega
    rw [b]; unfold train; rw [a, c]
    have k : kb 2 = 0 := by decide
    unfold tr; rw [k, ite_eq_left]
    · have e : ((2*N : Int) - 0)%2 = 0 := by omega
      rw [e]; decide
    · refine ⟨by omega, by omega, ?_⟩; unfold sg; simp only [decide_eq_true_eq]; omega

end Gun
#print axioms Gun.train_ok
#print axioms Gun.gun_sol
#print axioms Gun.singles_iff_silent
#print axioms Gun.stable_singles_unstable_six
#print axioms Gun.transferQ
#print axioms Gun.six_errors_mod_q
#print axioms Gun.const_silent
#print axioms Gun.four_errors_travel
#print axioms Gun.frozen_iff
