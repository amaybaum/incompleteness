import Mathlib.Data.Nat.Bitwise

/-!
# Information erased from a half-space returns (rounded rule, `q = 2`)

Rule: `next a b = ((sum of the six neighbours of b + 1) / 3 - a) mod 2` on `ℤ³`; `(a, b)` are two successive slices.
`Content` prescribes a content of the half-space `x ≤ 0` near the site `0`, whose older value is the mark.

* `hidden` : for every environment there is a partner environment (`partner_partner` : an involution) with the opposite mark, the
  same other content, and the same contents of `x ≤ 0` after one and after two updates.
* `returned` : if the four sites `(0,±1,0)`, `(0,0,±1)` are `0` after two updates, the value at `0` after three equals the mark.
* `herald_occurs` : this happens for both marks.
-/

namespace ErasedReturn

abbrev Slice := Int → Int → Int → Int

/-- sum of the six neighbours -/
def nb (b : Slice) (x y z : Int) : Int :=
  b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z + b x y (z+1) + b x y (z-1)

/-- the rounded rule X_{t+1} = (R(sum) - X_{t-1}) mod q, R(m) = floor((m+1)/3), at q = 2 -/
def next (a b : Slice) : Slice := fun x y z => ((nb b x y z + 1)/3 - a x y z) % 2

def Bit (a : Slice) : Prop := ∀ x y z, a x y z = 0 ∨ a x y z = 1

theorem next_bit (a b : Slice) : Bit (next a b) := by
  intro x y z; unfold next; omega

/-- the rule run backwards is the same rule -/
theorem back (a b : Slice) (ha : Bit a) : next (next a b) b = a := by
  funext x y z
  have := ha x y z
  unfold next; omega

/-- the prescribed inside content near the marked surface site (0,0,0), apart from the mark itself -/
structure Content (a b : Slice) : Prop where
  inner : b (-1) 0 0 = 1
  -- newer slice: every other inside site used is zero
  b1 : b 0 1 0 = 0
  b2 : b 0 (-1) 0 = 0
  b3 : b 0 0 1 = 0
  b4 : b 0 0 (-1) = 0
  c1 : b 0 3 0 = 0
  c2 : b 0 (-3) 0 = 0
  c3 : b 0 0 3 = 0
  c4 : b 0 0 (-3) = 0
  d1 : b 0 2 1 = 0
  d2 : b 0 2 (-1) = 0
  d3 : b 0 (-2) 1 = 0
  d4 : b 0 (-2) (-1) = 0
  d5 : b 0 1 2 = 0
  d6 : b 0 (-1) 2 = 0
  d7 : b 0 1 (-2) = 0
  d8 : b 0 (-1) (-2) = 0
  e1 : b (-1) 2 0 = 0
  e2 : b (-1) (-2) 0 = 0
  e3 : b (-1) 0 2 = 0
  e4 : b (-1) 0 (-2) = 0
  f1 : b (-1) 1 1 = 0
  f2 : b (-1) 1 (-1) = 0
  f3 : b (-1) (-1) 1 = 0
  f4 : b (-1) (-1) (-1) = 0
  g1 : b (-2) 1 0 = 0
  g2 : b (-2) (-1) 0 = 0
  g3 : b (-2) 0 1 = 0
  g4 : b (-2) 0 (-1) = 0
  g5 : b (-3) 0 0 = 0
  -- older slice
  p1 : a 0 2 0 = 1
  p2 : a 0 (-2) 0 = 1
  p3 : a 0 0 2 = 1
  p4 : a 0 0 (-2) = 1
  q1 : a 0 1 1 = 0
  q2 : a 0 1 (-1) = 0
  q3 : a 0 (-1) 1 = 0
  q4 : a 0 (-1) (-1) = 0
  r1 : a (-1) 1 0 = 0
  r2 : a (-1) (-1) 0 = 0
  r3 : a (-1) 0 1 = 0
  r4 : a (-1) 0 (-1) = 0
  s1 : a (-2) 0 0 = 0

/-- change the newer slice at the outside neighbour (1,0,0) only -/
def flip (b : Slice) : Slice := fun x y z => if x = 1 ∧ y = 0 ∧ z = 0 then 1 - b x y z else b x y z

/-- partner environment: the newer slice is flipped at (1,0,0), the older one is what leads to the same next slice -/
def partner (a b : Slice) : Slice × Slice := (next (next a b) (flip b), flip b)

theorem flip_flip (b : Slice) : flip (flip b) = b := by
  funext x y z; unfold flip; split <;> omega

theorem flip_bit (b : Slice) (hb : Bit b) : Bit (flip b) := by
  intro x y z; have := hb x y z; unfold flip; split <;> omega

theorem flip_in (b : Slice) (x y z : Int) (h : x ≤ 0) : flip b x y z = b x y z := by
  unfold flip; split <;> omega

/-- the partner map is an involution, so it carries equally likely environments to equally likely ones -/
theorem partner_partner (a b : Slice) (ha : Bit a) :
    partner (partner a b).1 (partner a b).2 = (a, b) := by
  unfold partner
  simp only [flip_flip]
  rw [show next (next (next a b) (flip b)) (flip b) = next a b from back _ _ (next_bit a b)]
  rw [back a b ha]

/-- HIDDEN. The partner has the opposite mark and, inside x ≤ 0, otherwise the same content;
    its next slice is identical everywhere and the one after that is identical on x ≤ 0. -/
theorem hidden (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) :
    (partner a b).1 0 0 0 = 1 - a 0 0 0 ∧
    (∀ x y z, x ≤ 0 → ¬(x = 0 ∧ y = 0 ∧ z = 0) → (partner a b).1 x y z = a x y z) ∧
    (∀ x y z, x ≤ 0 → (partner a b).2 x y z = b x y z) ∧
    next (partner a b).1 (partner a b).2 = next a b ∧
    (∀ x y z, x ≤ 0 →
      next (partner a b).2 (next (partner a b).1 (partner a b).2) x y z = next b (next a b) x y z) := by
  have hn : next (partner a b).1 (partner a b).2 = next a b := back _ _ (next_bit a b)
  refine ⟨?_, ?_, ?_, hn, ?_⟩
  · have h0 := ha 0 0 0
    have h1 := hb 1 0 0
    have f1 : flip b 1 0 0 = 1 - b 1 0 0 := by simp [flip]
    have e := c.inner; have e1 := c.b1; have e2 := c.b2; have e3 := c.b3; have e4 := c.b4
    simp only [partner, next, nb, f1, flip_in b _ _ _ (show (0:Int) ≤ 0 by omega),
      flip_in b _ _ _ (show (0:Int) - 1 ≤ 0 by omega), Int.zero_add]
    simp only [show (0:Int) - 1 = -1 by omega, e, e1, e2, e3, e4]
    omega
  · intro x y z hx hne
    have h0 := ha x y z
    have key : nb (flip b) x y z = nb b x y z := by
      unfold nb
      rw [flip_in b (x-1) y z (by omega), flip_in b x (y+1) z hx, flip_in b x (y-1) z hx,
        flip_in b x y (z+1) hx, flip_in b x y (z-1) hx]
      have : flip b (x+1) y z = b (x+1) y z := by unfold flip; split <;> omega
      rw [this]
    simp only [partner, next, key]
    omega
  · intro x y z hx; exact flip_in b x y z hx
  · intro x y z hx
    rw [hn]
    show ((nb (next a b) x y z + 1)/3 - flip b x y z) % 2 = _
    rw [flip_in b x y z hx]; rfl

theorem keep (a b : Slice) (ha : Bit a) (x y z : Int) (h : nb b x y z = 0 ∨ nb b x y z = 1) :
    next a b x y z = a x y z := by
  have := ha x y z
  unfold next
  rcases h with h | h <;> rw [h] <;> omega

theorem N020 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 2 0 = 1 := by
  rw [keep a b ha, c.p1]
  have e : nb b 0 2 0 = b 1 2 0 + b (-1) 2 0 + b 0 3 0 + b 0 1 0 + b 0 2 1 + b 0 2 (-1) := rfl
  rw [e, c.e1, c.c1, c.b1, c.d1, c.d2]
  have := hb 1 2 0
  omega

theorem N0m20 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 (-2) 0 = 1 := by
  rw [keep a b ha, c.p2]
  have e : nb b 0 (-2) 0 = b 1 (-2) 0 + b (-1) (-2) 0 + b 0 (-1) 0 + b 0 (-3) 0 + b 0 (-2) 1 + b 0 (-2) (-1) := rfl
  rw [e, c.e2, c.b2, c.c2, c.d3, c.d4]
  have := hb 1 (-2) 0
  omega

theorem N002 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 0 2 = 1 := by
  rw [keep a b ha, c.p3]
  have e : nb b 0 0 2 = b 1 0 2 + b (-1) 0 2 + b 0 1 2 + b 0 (-1) 2 + b 0 0 3 + b 0 0 1 := rfl
  rw [e, c.e3, c.d5, c.d6, c.c3, c.b3]
  have := hb 1 0 2
  omega

theorem N00m2 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 0 (-2) = 1 := by
  rw [keep a b ha, c.p4]
  have e : nb b 0 0 (-2) = b 1 0 (-2) + b (-1) 0 (-2) + b 0 1 (-2) + b 0 (-1) (-2) + b 0 0 (-1) + b 0 0 (-3) := rfl
  rw [e, c.e4, c.d7, c.d8, c.b4, c.c4]
  have := hb 1 0 (-2)
  omega

theorem N011 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 1 1 = 0 := by
  rw [keep a b ha, c.q1]
  have e : nb b 0 1 1 = b 1 1 1 + b (-1) 1 1 + b 0 2 1 + b 0 0 1 + b 0 1 2 + b 0 1 0 := rfl
  rw [e, c.f1, c.d1, c.b3, c.d5, c.b1]
  have := hb 1 1 1
  omega

theorem N01m1 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 1 (-1) = 0 := by
  rw [keep a b ha, c.q2]
  have e : nb b 0 1 (-1) = b 1 1 (-1) + b (-1) 1 (-1) + b 0 2 (-1) + b 0 0 (-1) + b 0 1 0 + b 0 1 (-2) := rfl
  rw [e, c.f2, c.d2, c.b4, c.b1, c.d7]
  have := hb 1 1 (-1)
  omega

theorem N0m11 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 (-1) 1 = 0 := by
  rw [keep a b ha, c.q3]
  have e : nb b 0 (-1) 1 = b 1 (-1) 1 + b (-1) (-1) 1 + b 0 0 1 + b 0 (-2) 1 + b 0 (-1) 2 + b 0 (-1) 0 := rfl
  rw [e, c.f3, c.b3, c.d3, c.d6, c.b2]
  have := hb 1 (-1) 1
  omega

theorem N0m1m1 (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b) : next a b 0 (-1) (-1) = 0 := by
  rw [keep a b ha, c.q4]
  have e : nb b 0 (-1) (-1) = b 1 (-1) (-1) + b (-1) (-1) (-1) + b 0 0 (-1) + b 0 (-2) (-1) + b 0 (-1) 0 + b 0 (-1) (-2) := rfl
  rw [e, c.f4, c.b4, c.d4, c.b2, c.d8]
  have := hb 1 (-1) (-1)
  omega

theorem Nm110 (a b : Slice) (ha : Bit a) (_ : Bit b) (c : Content a b) : next a b (-1) 1 0 = 0 := by
  rw [keep a b ha, c.r1]
  have e : nb b (-1) 1 0 = b 0 1 0 + b (-2) 1 0 + b (-1) 2 0 + b (-1) 0 0 + b (-1) 1 1 + b (-1) 1 (-1) := rfl
  rw [e, c.b1, c.g1, c.e1, c.inner, c.f1, c.f2]
  omega

theorem Nm1m10 (a b : Slice) (ha : Bit a) (_ : Bit b) (c : Content a b) : next a b (-1) (-1) 0 = 0 := by
  rw [keep a b ha, c.r2]
  have e : nb b (-1) (-1) 0 = b 0 (-1) 0 + b (-2) (-1) 0 + b (-1) 0 0 + b (-1) (-2) 0 + b (-1) (-1) 1 + b (-1) (-1) (-1) := rfl
  rw [e, c.b2, c.g2, c.inner, c.e2, c.f3, c.f4]
  omega

theorem Nm101 (a b : Slice) (ha : Bit a) (_ : Bit b) (c : Content a b) : next a b (-1) 0 1 = 0 := by
  rw [keep a b ha, c.r3]
  have e : nb b (-1) 0 1 = b 0 0 1 + b (-2) 0 1 + b (-1) 1 1 + b (-1) (-1) 1 + b (-1) 0 2 + b (-1) 0 0 := rfl
  rw [e, c.b3, c.g3, c.f1, c.f3, c.e3, c.inner]
  omega

theorem Nm10m1 (a b : Slice) (ha : Bit a) (_ : Bit b) (c : Content a b) : next a b (-1) 0 (-1) = 0 := by
  rw [keep a b ha, c.r4]
  have e : nb b (-1) 0 (-1) = b 0 0 (-1) + b (-2) 0 (-1) + b (-1) 1 (-1) + b (-1) (-1) (-1) + b (-1) 0 0 + b (-1) 0 (-2) := rfl
  rw [e, c.b4, c.g4, c.f2, c.f4, c.inner, c.e4]
  omega

theorem Nm200 (a b : Slice) (ha : Bit a) (_ : Bit b) (c : Content a b) : next a b (-2) 0 0 = 0 := by
  rw [keep a b ha, c.s1]
  have e : nb b (-2) 0 0 = b (-1) 0 0 + b (-3) 0 0 + b (-2) 1 0 + b (-2) (-1) 0 + b (-2) 0 1 + b (-2) 0 (-1) := rfl
  rw [e, c.inner, c.g5, c.g1, c.g2, c.g3, c.g4]
  omega

/-- if a lateral site shows zero then both the marked site and the outside neighbour of the lateral site were zero -/
theorem lateral (s o : Int) (hs : s = 0 ∨ s = 1) (ho : o = 0 ∨ o = 1) (h : ((s + o + 1 + 1)/3 - 0) % 2 = 0) :
    s = 0 ∧ o = 0 := by omega

theorem marked (m u far : Int) (hm : m = 0 ∨ m = 1) (hu : u = 0 ∨ u = 1) (hf : far = 0 ∨ far = 1)
    (h : ((u + 1 + 1)/3 - m) % 2 = 0) :
    ((((far + 1)/3 - u) % 2 + 1 + 1)/3 - 0) % 2 = m := by omega

/-- RETURNED. If the third content shows zeros at the four lateral sites (the herald), the marked site then
    holds the old mark exactly, whatever the environment was. -/
theorem returned (a b : Slice) (ha : Bit a) (hb : Bit b) (c : Content a b)
    (h1 : next b (next a b) 0 1 0 = 0) (h2 : next b (next a b) 0 (-1) 0 = 0)
    (h3 : next b (next a b) 0 0 1 = 0) (h4 : next b (next a b) 0 0 (-1) = 0) :
    next (next a b) (next b (next a b)) 0 0 0 = a 0 0 0 := by
  have B := next_bit a b
  have P : next a b 0 0 0 = ((b 1 0 0 + 1 + 1)/3 - a 0 0 0) % 2 := by
    have e : nb b 0 0 0 = b 1 0 0 + b (-1) 0 0 + b 0 1 0 + b 0 (-1) 0 + b 0 0 1 + b 0 0 (-1) := rfl
    unfold next; rw [e, c.inner, c.b1, c.b2, c.b3, c.b4]; simp
  have qN020 := N020 a b ha hb c
  have qN0m20 := N0m20 a b ha hb c
  have qN002 := N002 a b ha hb c
  have qN00m2 := N00m2 a b ha hb c
  have qN011 := N011 a b ha hb c
  have qN01m1 := N01m1 a b ha hb c
  have qN0m11 := N0m11 a b ha hb c
  have qN0m1m1 := N0m1m1 a b ha hb c
  have qNm110 := Nm110 a b ha hb c
  have qNm1m10 := Nm1m10 a b ha hb c
  have qNm101 := Nm101 a b ha hb c
  have qNm10m1 := Nm10m1 a b ha hb c
  have qNm200 := Nm200 a b ha hb c
  generalize next a b = N at *
  have l1 : N 0 0 0 = 0 ∧ N 1 1 0 = 0 := by
    have e : next b N 0 1 0 = ((N 1 1 0 + N (-1) 1 0 + N 0 2 0 + N 0 0 0 + N 0 1 1 + N 0 1 (-1) + 1)/3 - b 0 1 0) % 2 := rfl
    rw [e, qNm110, qN020, qN011, qN01m1, c.b1] at h1
    have s := B 0 0 0
    have o := B 1 1 0
    exact lateral _ _ s o (by clear e P; omega)
  have l2 : N 0 0 0 = 0 ∧ N 1 (-1) 0 = 0 := by
    have e : next b N 0 (-1) 0 = ((N 1 (-1) 0 + N (-1) (-1) 0 + N 0 0 0 + N 0 (-2) 0 + N 0 (-1) 1 + N 0 (-1) (-1) + 1)/3 - b 0 (-1) 0) % 2 := rfl
    rw [e, qNm1m10, qN0m20, qN0m11, qN0m1m1, c.b2] at h2
    have s := B 0 0 0
    have o := B 1 (-1) 0
    exact lateral _ _ s o (by clear e P; omega)
  have l3 : N 0 0 0 = 0 ∧ N 1 0 1 = 0 := by
    have e : next b N 0 0 1 = ((N 1 0 1 + N (-1) 0 1 + N 0 1 1 + N 0 (-1) 1 + N 0 0 2 + N 0 0 0 + 1)/3 - b 0 0 1) % 2 := rfl
    rw [e, qNm101, qN011, qN0m11, qN002, c.b3] at h3
    have s := B 0 0 0
    have o := B 1 0 1
    exact lateral _ _ s o (by clear e P; omega)
  have l4 : N 0 0 0 = 0 ∧ N 1 0 (-1) = 0 := by
    have e : next b N 0 0 (-1) = ((N 1 0 (-1) + N (-1) 0 (-1) + N 0 1 (-1) + N 0 (-1) (-1) + N 0 0 0 + N 0 0 (-2) + 1)/3 - b 0 0 (-1)) % 2 := rfl
    rw [e, qNm10m1, qN01m1, qN0m1m1, qN00m2, c.b4] at h4
    have s := B 0 0 0
    have o := B 1 0 (-1)
    exact lateral _ _ s o (by clear e P; omega)
  have I : next b N (-1) 0 0 = 1 := by
    have e : next b N (-1) 0 0 = ((N 0 0 0 + N (-2) 0 0 + N (-1) 1 0 + N (-1) (-1) 0 + N (-1) 0 1 + N (-1) 0 (-1) + 1)/3 - b (-1) 0 0) % 2 := rfl
    rw [e, l1.1, qNm110, qNm1m10, qNm101, qNm10m1, qNm200, c.inner]; decide
  have M : next b N 1 0 0 = ((N 2 0 0 + 1)/3 - b 1 0 0) % 2 := by
    have e : next b N 1 0 0 = ((N 2 0 0 + N 0 0 0 + N 1 1 0 + N 1 (-1) 0 + N 1 0 1 + N 1 0 (-1) + 1)/3 - b 1 0 0) % 2 := rfl
    rw [e, l1.1, l1.2, l2.2, l3.2, l4.2]; simp
  have Q : next N (next b N) 0 0 0 = ((next b N 1 0 0 + next b N (-1) 0 0 + next b N 0 1 0 + next b N 0 (-1) 0 + next b N 0 0 1 + next b N 0 0 (-1) + 1)/3 - N 0 0 0) % 2 := rfl
  rw [Q, h1, h2, h3, h4, I, M, l1.1]
  have r := marked (a 0 0 0) (b 1 0 0) (N 2 0 0) (ha 0 0 0) (hb 1 0 0) (B 2 0 0) (by rw [← P]; exact l1.1)
  simpa using r

/-- the herald really occurs, for either value of the mark -/
def oldS (m : Int) : Slice := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = 0 then m
  else if x = 0 ∧ ((y = 2 ∨ y = -2) ∧ z = 0 ∨ y = 0 ∧ (z = 2 ∨ z = -2)) then 1 else 0
def newS (m : Int) : Slice := fun x y z =>
  if x = 1 ∧ y = 0 ∧ z = 0 then m else if x = -1 ∧ y = 0 ∧ z = 0 then 1 else 0

theorem herald_occurs : ∀ m : Fin 2,
    Content (oldS m.val) (newS m.val) ∧ oldS m.val 0 0 0 = m.val ∧
    next (newS m.val) (next (oldS m.val) (newS m.val)) 0 1 0 = 0 ∧
    next (newS m.val) (next (oldS m.val) (newS m.val)) 0 (-1) 0 = 0 ∧
    next (newS m.val) (next (oldS m.val) (newS m.val)) 0 0 1 = 0 ∧
    next (newS m.val) (next (oldS m.val) (newS m.val)) 0 0 (-1) = 0 := by
  intro m
  refine ⟨?_, ?_⟩
  · constructor <;> revert m <;> decide +kernel
  · revert m; decide +kernel

#print axioms partner_partner
#print axioms hidden
#print axioms returned
#print axioms herald_occurs
end ErasedReturn
