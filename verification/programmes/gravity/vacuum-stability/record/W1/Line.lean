import Mathlib

/-!
A self-clearing signal line in the reversible cellular rule on ℤ³ at q = 2,
  X(t+1,r) = (⌊(S+1)/3⌋ − X(t−1,r)) mod 2,   S = sum of X(t,·) over the six neighbours of r.
The rule is written between ticks t, t+1, t+2, so t runs over ℕ and slices 0 and 1 are the start.
-/

namespace Line

/-! ### The rule on ℤ³ -/

/-- Sum over the six neighbours. -/
def S6 (Y : ℤ → ℤ → ℤ → ℤ) (x y z : ℤ) : ℤ :=
  Y (x-1) y z + Y (x+1) y z + Y x (y-1) z + Y x (y+1) z + Y x y (z-1) + Y x y (z+1)

/-- `X` obeys the rule at every site and tick (`/` is the floor quotient on ℤ for divisor 3). -/
def Rule (X : ℕ → ℤ → ℤ → ℤ → ℤ) : Prop :=
  ∀ t x y z, X (t+2) x y z = ((S6 (X (t+1)) x y z + 1) / 3 - X t x y z) % 2

/-! ### The line rule (Rule 54) -/

def LineRule (w : ℕ → ℤ → Bool) : Prop :=
  ∀ t z, w (t+2) z = xor (w t z) (w (t+1) (z-1) || w (t+1) (z+1))

/-! ### The background -/

/-- `rod2.txt`, entry number i (order t,x,y,z; sizes 4,5,5,4) is bit i. -/
def tab : ℕ := 62414283888971731977076235931279387632437353385362992499061562380453719456521629580203448946498616714250314666588766256

/-- Background with t and z already reduced mod 4. -/
def cell (t : ℕ) (x y : ℤ) (z : ℕ) : ℤ :=
  if 0 ≤ x ∧ x ≤ 4 ∧ 0 ≤ y ∧ y ≤ 4 then
    (if tab.testBit (100*t + 20*x.toNat + 4*y.toNat + z) then 1 else 0) else 0

/-- The background P: period 4 in t and z, zero outside 0 ≤ x,y ≤ 4. -/
def rod (t : ℕ) (x y z : ℤ) : ℤ := cell (t % 4) x y (z % 4).toNat

def bit (b : Bool) : ℤ := if b then 1 else 0

/-- P plus the content `w` on the middle column (2,2). -/
def field (w : ℕ → ℤ → Bool) (t : ℕ) (x y z : ℤ) : ℤ :=
  rod t x y z + if x = 2 ∧ y = 2 then bit (w t z) else 0

/-- The finite check off the middle column: 4·4·7·7·2 cases.
`b` is the content of the middle column at the same height. -/
theorem check_side : ∀ (t z : Fin 4) (i j : Fin 7) (b : Bool),
    let x : ℤ := (i.val : ℤ) - 1
    let y : ℤ := (j.val : ℤ) - 1
    ¬ (x = 2 ∧ y = 2) →
    cell ((t.val+2) % 4) x y z.val =
      ((cell ((t.val+1) % 4) (x-1) y z.val + cell ((t.val+1) % 4) (x+1) y z.val
        + cell ((t.val+1) % 4) x (y-1) z.val + cell ((t.val+1) % 4) x (y+1) z.val
        + cell ((t.val+1) % 4) x y ((z.val+3) % 4) + cell ((t.val+1) % 4) x y ((z.val+1) % 4)
        + (if (x - 1 = 2 ∧ y = 2) ∨ (x + 1 = 2 ∧ y = 2) ∨ (x = 2 ∧ y - 1 = 2) ∨ (x = 2 ∧ y + 1 = 2)
            then bit b else 0) + 1) / 3 - cell t.val x y z.val) % 2 := by
  decide +kernel

/-- The middle column is empty and has exactly one 1 among its four side neighbours. -/
theorem check_mid : ∀ (t z : Fin 4), cell t.val 2 2 z.val = 0 ∧
    cell t.val 1 2 z.val + cell t.val 3 2 z.val + cell t.val 2 1 z.val + cell t.val 2 3 z.val = 1 := by
  decide +kernel

theorem cell_out (t z : ℕ) (x y : ℤ) (h : ¬ (0 ≤ x ∧ x ≤ 4 ∧ 0 ≤ y ∧ y ≤ 4)) : cell t x y z = 0 := by
  simp [cell, h]

theorem zmod_nat (z : ℤ) : ∃ k : Fin 4, (z % 4).toNat = k.val ∧
    ((z-1) % 4).toNat = (k.val+3) % 4 ∧ ((z+1) % 4).toNat = (k.val+1) % 4 := by
  refine ⟨⟨(z % 4).toNat, by omega⟩, rfl, ?_, ?_⟩ <;> dsimp only <;> omega

theorem rod_mid (t : ℕ) (z : ℤ) : rod t 2 2 z = 0 ∧
    rod t 1 2 z + rod t 3 2 z + rod t 2 1 z + rod t 2 3 z = 1 := by
  obtain ⟨k, hk, -, -⟩ := zmod_nat z
  have := check_mid ⟨t % 4, by omega⟩ k
  simpa [rod, hk] using this

theorem side_ok (w : ℕ → ℤ → Bool) (t : ℕ) (x y z : ℤ) (h : ¬ (x = 2 ∧ y = 2)) :
    field w (t+2) x y z = ((S6 (field w (t+1)) x y z + 1) / 3 - field w t x y z) % 2 := by
  by_cases hb : -1 ≤ x ∧ x ≤ 5 ∧ -1 ≤ y ∧ y ≤ 5
  · obtain ⟨k, hk, hm, hp⟩ := zmod_nat z
    have c := check_side ⟨t % 4, by omega⟩ k ⟨(x+1).toNat, by omega⟩ ⟨(y+1).toNat, by omega⟩ (w (t+1) z)
    have ex : (((x+1).toNat : ℕ) : ℤ) - 1 = x := by omega
    have ey : (((y+1).toNat : ℕ) : ℤ) - 1 = y := by omega
    have e2 : (t % 4 + 2) % 4 = (t+2) % 4 := by omega
    have e1 : (t % 4 + 1) % 4 = (t+1) % 4 := by omega
    simp only [ex, ey, e1, e2] at c
    have c := c h
    simp only [field, S6, rod, hk, hm, hp, if_neg h, add_zero]
    rw [c]
    congr 3
    have : (if (x - 1 = 2 ∧ y = 2) ∨ (x + 1 = 2 ∧ y = 2) ∨ (x = 2 ∧ y - 1 = 2) ∨ (x = 2 ∧ y + 1 = 2)
            then bit (w (t+1) z) else 0)
        = (if x - 1 = 2 ∧ y = 2 then bit (w (t+1) z) else 0)
        + (if x + 1 = 2 ∧ y = 2 then bit (w (t+1) z) else 0)
        + (if x = 2 ∧ y - 1 = 2 then bit (w (t+1) z) else 0)
        + (if x = 2 ∧ y + 1 = 2 then bit (w (t+1) z) else 0) := by
      split_ifs <;> omega
    rw [this]; ring
  · have r0 : ∀ s a b c, ¬ (0 ≤ a ∧ a ≤ 4 ∧ 0 ≤ b ∧ b ≤ 4) → field w s a b c = 0 := by
      intro s a b c hh
      have : ¬ (a = 2 ∧ b = 2) := by omega
      simp [field, rod, cell_out _ _ _ _ hh, this]
    simp only [S6]
    rw [r0 _ x y z (by omega), r0 _ (x-1) y z (by omega), r0 _ (x+1) y z (by omega),
      r0 _ x (y-1) z (by omega), r0 _ x (y+1) z (by omega), r0 _ x y (z-1) (by omega),
      r0 _ x y (z+1) (by omega), r0 _ x y z (by omega)]
    norm_num

theorem mid_ok (w : ℕ → ℤ → Bool) (t : ℕ) (z : ℤ) :
    (field w (t+2) 2 2 z = ((S6 (field w (t+1)) 2 2 z + 1) / 3 - field w t 2 2 z) % 2) ↔
    w (t+2) z = xor (w t z) (w (t+1) (z-1) || w (t+1) (z+1)) := by
  have h := (rod_mid (t+1) z).2
  have e : S6 (field w (t+1)) 2 2 z = 1 + bit (w (t+1) (z-1)) + bit (w (t+1) (z+1)) := by
    simp only [S6, field]
    norm_num
    rw [(rod_mid (t+1) (z-1)).1, (rod_mid (t+1) (z+1)).1]
    linarith
  rw [e]
  simp only [field, (rod_mid _ z).1]
  cases w (t+2) z <;> cases w t z <;> cases w (t+1) (z-1) <;> cases w (t+1) (z+1) <;>
    simp [bit]

/-- (1) P plus `w` on the middle column obeys the rule on all of ℤ³ iff `w` obeys Rule 54. -/
theorem embed (w : ℕ → ℤ → Bool) : Rule (field w) ↔ LineRule w := by
  constructor
  · intro h t z
    exact (mid_ok w t z).1 (h t 2 2 z)
  · intro h t x y z
    by_cases hm : x = 2 ∧ y = 2
    · obtain ⟨rfl, rfl⟩ := hm
      exact (mid_ok w t z).2 (h t z)
    · exact side_ok w t x y z hm

/-! ### Clearing -/

/-- No right-mover at or left of `x`: the two slices t, t+1 look there like left-movers only. -/
def NoRight (w : ℕ → ℤ → Bool) (t : ℕ) (x : ℤ) : Prop :=
  ∀ z ≤ x, w (t+1) (z-1) = w t z ∧ (w t z && w t (z-2)) = false

theorem NoRight.mono {w t x y} (h : NoRight w t x) (hy : y ≤ x) : NoRight w t y :=
  fun z hz => h z (le_trans hz hy)

section local_steps
variable {w : ℕ → ℤ → Bool} (hw : LineRule w)
include hw

theorem step1 {t x} (h : NoRight w t x) : NoRight w (t+1) (x-1) := by
  intro z hz
  have a := h (z+1) (by omega)
  have b := h (z-1) (by omega)
  have r := hw t (z-1)
  rw [show z+1-1 = z by ring, show z+1-2 = z-1 by ring] at a
  rw [show z-1-1 = z-2 by ring] at b r
  rw [show z-1+1 = z by ring] at r
  rw [show t+1+1 = t+2 by ring]
  revert a b r
  generalize w t (z+1) = c1, w t (z-1) = c2, w (t+1) z = c3, w (t+1) (z-2) = c4,
    w (t+2) (z-1) = c5, w t (z-1-2) = c6
  revert c1 c2 c3 c4 c5 c6
  decide

theorem step2 {t x} (h : NoRight w t x) : NoRight w (t+2) x := by
  intro z hz
  have a := h z hz
  have b := h (z-2) (by omega)
  have r1 := hw t z
  have r2 := hw t (z-2)
  have s1 := hw (t+1) (z-1)
  simp only [show z-1-1 = z-2 by ring, show z-1+1 = z by ring, show z-2-1 = z-3 by ring,
    show z-2+1 = z-1 by ring, show z-2-2 = z-4 by ring, show t+1+1 = t+2 by ring,
    show t+1+2 = t+3 by ring] at *
  rw [show t+2+1 = t+3 by ring, s1, r1, r2]
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, -⟩ := b
  rw [a1, b1]
  revert a2
  generalize w t z = c1, w t (z-2) = c2, w (t+1) (z+1) = c3
  revert c1 c2 c3
  decide

/-- The free region grows by one cell in three ticks. -/
theorem step3 {t x} (h : NoRight w t x) : NoRight w (t+3) (x+1) := by
  intro z hz
  have a := h (z-1) (by omega)
  have b := h (z-3) (by omega)
  have r1 := hw t (z+1)
  have r2 := hw t (z-1)
  have r3 := hw t (z-3)
  have s1 := hw (t+1) z
  have s2 := hw (t+1) (z-2)
  have u := hw (t+2) (z-1)
  simp only [show z+1-1 = z by ring, show z+1+1 = z+2 by ring, show z-1-1 = z-2 by ring,
    show z-1+1 = z by ring, show z-3-1 = z-4 by ring, show z-3+1 = z-2 by ring,
    show z-2-1 = z-3 by ring, show z-2+1 = z-1 by ring, show z-1-2 = z-3 by ring,
    show t+1+1 = t+2 by ring, show t+1+2 = t+3 by ring, show t+2+2 = t+4 by ring] at *
  rw [u, s1, s2, r1, r2, r3]
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, -⟩ := b
  rw [a1, b1]
  revert a2
  generalize w t (z-1) = c1, w t (z-3) = c2, w t (z+1) = c3, w (t+1) z = c4, w (t+1) (z+2) = c5
  revert c1 c2 c3 c4 c5
  decide

theorem steps3 {x} (h : NoRight w 0 x) (n : ℕ) : NoRight w (3*n) (x+n) := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    have := step3 hw ih
    rw [show 3*(n+1) = 3*n+3 by ring]
    exact this.mono (by push_cast; omega)

/-- From tick 3n on, the half line z ≤ x+n−1 carries no right-mover. -/
theorem noRight_late {x} (h : NoRight w 0 x) (n t : ℕ) (ht : 3*n ≤ t) : NoRight w t (x+n-1) := by
  obtain ⟨m, r, hr, rfl⟩ : ∃ m r, r < 3 ∧ t = 3*m+r := ⟨t/3, t%3, by omega, by omega⟩
  have hm := steps3 hw h m
  have hnm : n ≤ m := by omega
  interval_cases r
  · exact hm.mono (by omega)
  · exact (step1 hw hm).mono (by omega)
  · exact (step2 hw hm).mono (by omega)

theorem mirror : LineRule (fun t z => w t (-z)) := by
  intro t z
  have := hw t (-z)
  simp only [show -(z-1) = -z+1 by ring, show -(z+1) = -z-1 by ring]
  rw [this, Bool.or_comm]

/-- (2) with an explicit tick: a line empty outside |z| ≤ L on slices 0 and 1 is empty on
|z| ≤ N at every tick t ≥ 3(L+N)+12. -/
theorem clears_explicit (L N : ℕ) (h0 : ∀ z : ℤ, (L:ℤ) < |z| → w 0 z = false)
    (h1 : ∀ z : ℤ, (L:ℤ) < |z| → w 1 z = false) (t : ℕ) (ht : 3*(L+N)+12 ≤ t)
    (z : ℤ) (hz : |z| ≤ N) : w t z = false := by
  have zl : ∀ y : ℤ, y ≤ -(L:ℤ)-1 → (L:ℤ) < |y| := fun y hy => by
    have := neg_le_abs y; omega
  have zr : ∀ y : ℤ, (L:ℤ)+1 ≤ y → (L:ℤ) < |y| := fun y hy => by
    have := le_abs_self y; omega
  have P0 : NoRight w 0 (-(L:ℤ)-1) := fun y hy => by
    simp [h0 y (zl y hy), h1 (y-1) (zl _ (by omega))]
  have Q0 : NoRight (fun t z => w t (-z)) 0 (-(L:ℤ)-1) := fun y hy => by
    simp [h0 (-y) (zr _ (by omega)), h1 (-(y-1)) (zr _ (by omega)), -neg_sub]
  have P := noRight_late hw P0 (L+N+4) t (by omega)
  have Q := noRight_late (mirror hw) Q0 (L+N+4) t (by omega)
  have hz' := abs_le.1 hz
  have p := P z (by push_cast; omega)
  have q := (Q (-(z-2)) (by push_cast; omega)).1
  have q' : w (t+1) (z-1) = w t (z-2) := by
    simpa only [show -(-(z-2)-1) = z-1 by ring, neg_neg] using q
  revert p q'
  generalize w (t+1) (z-1) = a, w t z = b, w t (z-2) = c
  revert a b c
  decide

/-- (2) as asked. -/
theorem clears (L : ℕ) (h0 : ∀ z : ℤ, (L:ℤ) < |z| → w 0 z = false)
    (h1 : ∀ z : ℤ, (L:ℤ) < |z| → w 1 z = false) (N : ℕ) :
    ∃ T, ∀ t ≥ T, ∀ z : ℤ, |z| ≤ N → w t z = false :=
  ⟨_, fun t ht z hz => clears_explicit hw L N h0 h1 t ht z hz⟩

end local_steps

/-! ### Repair on ℤ³ -/

/-- The line grown from two slices. -/
def grow (a b : ℤ → Bool) : ℕ → (ℤ → Bool) × (ℤ → Bool)
  | 0 => (a, b)
  | n+1 => ((grow a b n).2, fun z =>
      xor ((grow a b n).1 z) ((grow a b n).2 (z-1) || (grow a b n).2 (z+1)))

def line (a b : ℤ → Bool) (t : ℕ) (z : ℤ) : Bool := (grow a b t).1 z

theorem line_rule (a b) : LineRule (line a b) := fun _ _ => rfl

/-- The rule is deterministic. -/
theorem unique {X Y} (hX : Rule X) (hY : Rule Y) (h0 : X 0 = Y 0) (h1 : X 1 = Y 1) (t : ℕ) :
    X t = Y t := by
  have : ∀ t, X t = Y t ∧ X (t+1) = Y (t+1) := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      funext x y z
      rw [show t+1+1 = t+2 by ring, hX, hY, ih.1, ih.2]
  exact (this t).1

/-- `X` starts as P up to 0/1 errors on the middle column within |z| ≤ L. -/
def StartsNear (X : ℕ → ℤ → ℤ → ℤ → ℤ) (L : ℕ) : Prop :=
  ∀ s < 2, (∀ x y z : ℤ, ¬ (x = 2 ∧ y = 2 ∧ |z| ≤ L) → X s x y z = rod s x y z) ∧
    ∀ z, X s 2 2 z = 0 ∨ X s 2 2 z = 1

/-- Such an `X` is P plus a Rule-54 line at all ticks. -/
theorem is_field {X L} (hX : Rule X) (h : StartsNear X L) :
    ∃ w, LineRule w ∧ X = field w ∧ (∀ z : ℤ, (L:ℤ) < |z| → w 0 z = false) ∧
      (∀ z : ℤ, (L:ℤ) < |z| → w 1 z = false) := by
  let a : ℕ → ℤ → Bool := fun s z => decide (X s 2 2 z = 1)
  have start : ∀ s < 2, X s = field (fun _ => a s) s := by
    intro s hs
    funext x y z
    by_cases hm : x = 2 ∧ y = 2
    · obtain ⟨rfl, rfl⟩ := hm
      rcases (h s hs).2 z with e | e <;> simp [field, (rod_mid s z).1, a, e, bit]
    · rw [(h s hs).1 x y z (by tauto)]; simp [field, hm]
  have far : ∀ s < 2, ∀ z : ℤ, (L:ℤ) < |z| → a s z = false := by
    intro s hs z hz
    have : X s 2 2 z = 0 := by
      rw [(h s hs).1 2 2 z (by rintro ⟨-, -, h⟩; omega), (rod_mid s z).1]
    simp [a, this]
  refine ⟨line (a 0) (a 1), line_rule _ _, ?_, far 0 (by omega), far 1 (by omega)⟩
  funext t
  refine unique hX ((embed _).2 (line_rule _ _)) ?_ ?_ t
  · exact start 0 (by omega)
  · exact start 1 (by omega)

/-- (3) Any finite error on the middle column clears: rod cells never change, and on |z| ≤ N
(all x, y) the field equals P at every tick t ≥ 3(L+N)+12. -/
theorem repair {X L} (hX : Rule X) (h : StartsNear X L) :
    (∀ t x y z, ¬ (x = 2 ∧ y = 2) → X t x y z = rod t x y z) ∧
    ∀ N : ℕ, ∀ t ≥ 3*(L+N)+12, ∀ x y z : ℤ, |z| ≤ N → X t x y z = rod t x y z := by
  obtain ⟨w, hw, rfl, h0, h1⟩ := is_field hX h
  refine ⟨fun t x y z hm => by simp [field, hm], fun N t ht x y z hz => ?_⟩
  simp [field, clears_explicit hw L N h0 h1 t ht z hz, bit]

/-- (3, converse) Nothing is lost: if the field equals P on two consecutive slices, on all of ℤ³,
then it was P from the start. -/
theorem nothing_lost {X L} (hX : Rule X) (h : StartsNear X L) (t : ℕ)
    (h0 : ∀ x y z, X t x y z = rod t x y z) (h1 : ∀ x y z, X (t+1) x y z = rod (t+1) x y z) :
    ∀ s x y z, X s x y z = rod s x y z := by
  obtain ⟨w, hw, rfl, -, -⟩ := is_field hX h
  have key : ∀ s, (∀ x y z, field w s x y z = rod s x y z) ↔ ∀ z, w s z = false := by
    intro s
    constructor
    · intro e z
      have := e 2 2 z
      cases hb : w s z <;> simp_all [field, bit]
    · intro e x y z; simp [field, e, bit]
  rw [key] at h0 h1
  have back : ∀ n, (∀ z, w n z = false) → (∀ z, w (n+1) z = false) →
      (∀ z, w 0 z = false) ∧ (∀ z, w 1 z = false) := by
    intro n
    induction n with
    | zero => exact fun a b => ⟨a, b⟩
    | succ n ih =>
      intro a b
      refine ih (fun z => ?_) a
      have := hw n z
      simpa [a, b] using this.symm
  have st := back t h0 h1
  have fwd : ∀ n, (∀ z, w n z = false) ∧ (∀ z, w (n+1) z = false) := by
    intro n
    induction n with
    | zero => exact st
    | succ n ih => exact ⟨ih.2, fun z => by rw [show n+1+1 = n+2 by ring, hw n z]; simp [ih.1, ih.2]⟩
  exact fun s => (key s).2 (fwd s).1

/-! ### Signals -/

theorem xor_iff (a b : Bool) : (xor a b = true) ↔ (a = true ↔ ¬ b = true) := by
  revert a b; decide

/-- (4) One right-mover, one cell per tick. -/
theorem signal_right (c : ℤ) : LineRule (fun t z => decide (z = t + c)) := by
  intro t z
  rw [Bool.eq_iff_iff]
  simp only [xor_iff, Bool.or_eq_true, decide_eq_true_eq]
  push_cast
  omega

theorem signal_left (c : ℤ) : LineRule (fun t z => decide (z = c - t)) := by
  intro t z
  rw [Bool.eq_iff_iff]
  simp only [xor_iff, Bool.or_eq_true, decide_eq_true_eq]
  push_cast
  omega

/-- Two opposite signals meeting at (tick n, place c). Before tick n they sit at c ± (n−t),
after tick n+2 at c ± (t−n−2); at tick n+1 the line is empty. -/
def meet (n : ℕ) (c : ℤ) (t : ℕ) (z : ℤ) : Bool :=
  decide ((t ≤ n ∧ (z = t + (c-n) ∨ z = (c+n) - t)) ∨
    (n + 2 ≤ t ∧ (z = t + (c-n) - 2 ∨ z = (c+n) - t + 2)))

theorem meet_rule (n : ℕ) (c : ℤ) : LineRule (meet n c) := by
  intro t z
  rw [Bool.eq_iff_iff]
  simp only [meet, xor_iff, Bool.or_eq_true, decide_eq_true_eq]
  push_cast
  omega

/-- The same on ℤ³: P plus one signal, and P plus two meeting signals, are exact solutions. -/
theorem signals_field (n : ℕ) (c : ℤ) :
    Rule (field fun t z => decide (z = t + c)) ∧ Rule (field fun t z => decide (z = c - t)) ∧
    Rule (field (meet n c)) :=
  ⟨(embed _).2 (signal_right c), (embed _).2 (signal_left c), (embed _).2 (meet_rule n c)⟩

end Line

#print axioms Line.embed
#print axioms Line.clears_explicit
#print axioms Line.clears
#print axioms Line.repair
#print axioms Line.nothing_lost
#print axioms Line.signal_right
#print axioms Line.signal_left
#print axioms Line.meet_rule
#print axioms Line.signals_field
