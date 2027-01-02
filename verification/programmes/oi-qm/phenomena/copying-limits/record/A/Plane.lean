/- A: complete copying in the binary rounded rule on Z^3, quiet known surroundings. Core Lean only.
   Plane reader: an ARBITRARY pattern on a rectangle of the plane z=0 (both slices) is broadcast at tick 3.
   Wave: outside a box the diagonal wave u(x+y+z+t) is never disturbed by anything inside the box.
   Clone: one cell, two exact clones at tick 3 with one auxiliary cell. -/
namespace Copy
abbrev Sl := Int → Int → Int → Bool
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
def step (P C : Sl) : Sl := fun x y z => xor (P x y z) (fire (cnt C x y z))
/-- in-plane count of the pattern -/
def pc (c : Int → Int → Bool) (x y : Int) : Nat :=
  (c (x+1) y).toNat + (c (x-1) y).toNat + (c x (y+1)).toNat + (c x (y-1)).toNat

section plane
variable (P0 C0 : Sl) (p c : Int → Int → Bool) (a b a' b' : Int)
/-- both slices prescribed for a-3 ≤ x ≤ b+3, a'-3 ≤ y ≤ b'+3, |z| ≤ 6; nothing is said about the rest of the world -/
structure Ready : Prop where
  hp : ∀ x y z, a-3 ≤ x → x ≤ b+3 → a'-3 ≤ y → y ≤ b'+3 → -6 ≤ z → z ≤ 6 →
    P0 x y z = if z = 0 then p x y else decide (z = 2 ∨ z = 3 ∨ z = -2)
  hc : ∀ x y z, a-3 ≤ x → x ≤ b+3 → a'-3 ≤ y → y ≤ b'+3 → -6 ≤ z → z ≤ 6 →
    C0 x y z = if z = 0 then c x y else decide (z = 2)

variable {P0 C0 p c a b a' b'}
/-- value at tick 1 -/
def v1 (p c : Int → Int → Bool) (x y z : Int) : Bool :=
  if z = 0 then xor (p x y) (fire (pc c x y)) else if z = 1 then c x y else decide (z = 3 ∨ z = -2)
theorem tick1 (h : Ready P0 C0 p c a b a' b') (x y z : Int) (h1 : a-2 ≤ x) (h2 : x ≤ b+2) (h3 : a'-2 ≤ y) (h4 : y ≤ b'+2)
    (h5 : -5 ≤ z) (h6 : z ≤ 5) : step P0 C0 x y z = v1 p c x y z := by
  have e : z = -5 ∨ z = -4 ∨ z = -3 ∨ z = -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4 ∨ z = 5 := by omega
  have q := h.hp; have r := h.hc
  unfold step cnt
  rw [q x y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r (x+1) y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r (x-1) y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x (y+1) z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r x (y-1) z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x y (z+1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r x y (z-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
  rcases e with e|e|e|e|e|e|e|e|e|e|e <;> subst e <;> simp [v1, fire, pc] <;> (try (cases c x y <;> simp)) <;> (try rfl)
/-- value at tick 2, layers -3..4 without 0 and 1 -/
def v2 (p c : Int → Int → Bool) (x y z : Int) : Bool :=
  if z = -1 then xor (p x y) (fire (pc c x y)) else if z = 2 then !c x y else decide (z = 3 ∨ z = -2)
theorem tick2 (h : Ready P0 C0 p c a b a' b') (x y z : Int) (h1 : a-1 ≤ x) (h2 : x ≤ b+1) (h3 : a'-1 ≤ y) (h4 : y ≤ b'+1)
    (h5 : -3 ≤ z) (h6 : z ≤ 4) (h7 : z ≠ 0) (h8 : z ≠ 1) : step C0 (step P0 C0) x y z = v2 p c x y z := by
  have e : z = -3 ∨ z = -2 ∨ z = -1 ∨ z = 2 ∨ z = 3 ∨ z = 4 := by omega
  have q := h.hc; have r := tick1 h
  rw [step]; unfold cnt
  rw [q x y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r (x+1) y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r (x-1) y z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x (y+1) z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r x (y-1) z (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x y (z+1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    r x y (z-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
  rcases e with e|e|e|e|e|e <;> subst e <;> simp [v1, v2, fire] <;> (try cases c x y) <;> (try cases (xor (p x y) (decide (2 ≤ pc c x y) && decide (pc c x y ≤ 4)))) <;> simp
/-- tick 3, layers 3 and -2 -/
theorem tick3 (h : Ready P0 C0 p c a b a' b') (x y : Int) (h1 : a ≤ x) (h2 : x ≤ b) (h3 : a' ≤ y) (h4 : y ≤ b') :
    step (step P0 C0) (step C0 (step P0 C0)) x y 3 = !c x y ∧
    step (step P0 C0) (step C0 (step P0 C0)) x y (-2) = xor (p x y) (fire (pc c x y)) := by
  have q := tick1 h; have r := tick2 h
  constructor
  all_goals
    rw [step]; unfold cnt
    rw [q x y _ (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r (x+1) y _ (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
      r (x-1) y _ (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x (y+1) _ (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
      r x (y-1) _ (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega), r x y (_+1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
      r x y (_-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
    simp [v1, v2, fire]
    all_goals try cases c x y
    all_goals try cases (xor (p x y) (decide (2 ≤ pc c x y) && decide (pc c x y ≤ 4)))
    all_goals try simp

/-- PLANE THEOREM. At tick 3 (slices 2 and 3) the layers {2,-1} (older slot) and, disjointly, the layers {3,-2} (newer slot)
    each show the raw value of c and the raw value of p xor fire(count of c). -/
theorem plane (h : Ready P0 C0 p c a b a' b') (x y : Int) (h1 : a ≤ x) (h2 : x ≤ b) (h3 : a' ≤ y) (h4 : y ≤ b') :
    let S2 := step C0 (step P0 C0); let S3 := step (step P0 C0) S2
    (S2 x y 2 = !c x y ∧ S2 x y (-1) = xor (p x y) (fire (pc c x y))) ∧
    (S3 x y 3 = !c x y ∧ S3 x y (-2) = xor (p x y) (fire (pc c x y))) := by
  refine ⟨⟨?_, ?_⟩, tick3 h x y h1 h2 h3 h4⟩
  · rw [tick2 h x y 2 (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]; simp [v2]
  · rw [tick2 h x y (-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]; simp [v2]
end plane

/-- Each part determines the complete state: two patterns that vanish off the rectangle and give equal readings are equal. -/
theorem determined {p c p' c' : Int → Int → Bool} {a b a' b' : Int}
    (z : ∀ x y, ¬(a ≤ x ∧ x ≤ b ∧ a' ≤ y ∧ y ≤ b') → c x y = false ∧ c' x y = false ∧ p x y = false ∧ p' x y = false)
    (h : ∀ x y, a ≤ x → x ≤ b → a' ≤ y → y ≤ b' → (!c x y) = (!c' x y) ∧ xor (p x y) (fire (pc c x y)) = xor (p' x y) (fire (pc c' x y))) :
    c = c' ∧ p = p' := by
  have hc : c = c' := by
    funext x y
    by_cases k : a ≤ x ∧ x ≤ b ∧ a' ≤ y ∧ y ≤ b'
    · have := (h x y k.1 k.2.1 k.2.2.1 k.2.2.2).1
      revert this; cases c x y <;> cases c' x y <;> simp
    · rw [(z x y k).1, (z x y k).2.1]
  refine ⟨hc, ?_⟩
  subst hc
  funext x y
  by_cases k : a ≤ x ∧ x ≤ b ∧ a' ≤ y ∧ y ≤ b'
  · have := (h x y k.1 k.2.1 k.2.2.1 k.2.2.2).2
    revert this; cases p x y <;> cases p' x y <;> cases fire (pc c x y) <;> simp
  · rw [(z x y k).2.2.1, (z x y k).2.2.2]

/-- run of the rule: X 0 , X 1 are the two initial slices -/
def run (P C : Sl) : Nat → Sl × Sl
  | 0 => (P, C)
  | n+1 => ((run P C n).2, step (run P C n).1 (run P C n).2)

section wave
variable (u : Int → Bool) (A B D : Int)
def out (x y z : Int) : Prop := ¬(0 ≤ x ∧ x < A ∧ 0 ≤ y ∧ y < B ∧ 0 ≤ z ∧ z < D)
theorem wave_step (P C : Sl) (t : Int)
    (hP : ∀ x y z, out A B D x y z → P x y z = u (x+y+z+t-1)) (hC : ∀ x y z, out A B D x y z → C x y z = u (x+y+z+t)) :
    ∀ x y z, out A B D x y z → step P C x y z = u (x+y+z+t+1) := by
  intro x y z h
  have ups : ∀ x' y' z', x'+y'+z' = x+y+z+1 → out A B D x' y' z' → C x' y' z' = u (x+y+z+t+1) := by
    intro x' y' z' e o; rw [hC _ _ _ o]; congr 1; omega
  have los : ∀ x' y' z', x'+y'+z' = x+y+z-1 → out A B D x' y' z' → C x' y' z' = u (x+y+z+t-1) := by
    intro x' y' z' e o; rw [hC _ _ _ o]; congr 1; omega
  unfold step cnt; rw [hP _ _ _ h]
  have c1 : out A B D (x+1) y z ∨ (out A B D (x-1) y z ∧ out A B D x (y+1) z ∧ out A B D x (y-1) z ∧ out A B D x y (z+1) ∧ out A B D x y (z-1)) := by
    unfold out at *; omega
  have c2 : out A B D (x-1) y z ∨ (out A B D (x+1) y z ∧ out A B D x (y+1) z ∧ out A B D x (y-1) z ∧ out A B D x y (z+1) ∧ out A B D x y (z-1)) := by
    unfold out at *; omega
  have c3 : out A B D x (y+1) z ∨ (out A B D (x+1) y z ∧ out A B D (x-1) y z ∧ out A B D x (y-1) z ∧ out A B D x y (z+1) ∧ out A B D x y (z-1)) := by
    unfold out at *; omega
  have c4 : out A B D x (y-1) z ∨ (out A B D (x+1) y z ∧ out A B D (x-1) y z ∧ out A B D x (y+1) z ∧ out A B D x y (z+1) ∧ out A B D x y (z-1)) := by
    unfold out at *; omega
  have c5 : out A B D x y (z+1) ∨ (out A B D (x+1) y z ∧ out A B D (x-1) y z ∧ out A B D x (y+1) z ∧ out A B D x (y-1) z ∧ out A B D x y (z-1)) := by
    unfold out at *; omega
  have c6 : out A B D x y (z-1) ∨ (out A B D (x+1) y z ∧ out A B D (x-1) y z ∧ out A B D x (y+1) z ∧ out A B D x (y-1) z ∧ out A B D x y (z+1)) := by
    unfold out at *; omega
  have u1 := ups (x+1) y z (by omega); have l1 := los (x-1) y z (by omega)
  have u2 := ups x (y+1) z (by omega); have l2 := los x (y-1) z (by omega)
  have u3 := ups x y (z+1) (by omega); have l3 := los x y (z-1) (by omega)
  clear ups los hP hC h
  generalize u (x+y+z+t+1) = a at *
  generalize u (x+y+z+t-1) = b at *
  by_cases o1 : out A B D (x+1) y z
  · by_cases o2 : out A B D (x-1) y z
    · by_cases o3 : out A B D x (y+1) z
      · by_cases o4 : out A B D x (y-1) z
        · by_cases o5 : out A B D x y (z+1)
          · rw [u1 o1, l1 o2, u2 o3, l2 o4, u3 o5]; cases a <;> cases b <;> cases C x y (z-1) <;> rfl
          · have o6 := (c5.resolve_left o5).2.2.2.2
            rw [u1 o1, l1 o2, u2 o3, l2 o4, l3 o6]; cases a <;> cases b <;> cases C x y (z+1) <;> rfl
        · have q := c4.resolve_left o4
          rw [u1 q.1, l1 q.2.1, u2 q.2.2.1, u3 q.2.2.2.1, l3 q.2.2.2.2]; cases a <;> cases b <;> cases C x (y-1) z <;> rfl
      · have q := c3.resolve_left o3
        rw [u1 q.1, l1 q.2.1, l2 q.2.2.1, u3 q.2.2.2.1, l3 q.2.2.2.2]; cases a <;> cases b <;> cases C x (y+1) z <;> rfl
    · have q := c2.resolve_left o2
      rw [u1 q.1, u2 q.2.1, l2 q.2.2.1, u3 q.2.2.2.1, l3 q.2.2.2.2]; cases a <;> cases b <;> cases C (x-1) y z <;> rfl
  · have q := c1.resolve_left o1
    rw [l1 q.1, u2 q.2.1, l2 q.2.2.1, u3 q.2.2.2.1, l3 q.2.2.2.2]; cases a <;> cases b <;> cases C (x+1) y z <;> rfl

/-- WAVE THEOREM. If both initial slices equal the wave outside the box, they do so at every tick, whatever is inside the box. -/
theorem wave (P C : Sl) (hP : ∀ x y z, out A B D x y z → P x y z = u (x+y+z-1)) (hC : ∀ x y z, out A B D x y z → C x y z = u (x+y+z)) (n : Nat) :
    (∀ x y z, out A B D x y z → (run P C n).1 x y z = u (x+y+z+n-1)) ∧ (∀ x y z, out A B D x y z → (run P C n).2 x y z = u (x+y+z+n)) := by
  induction n with
  | zero => exact ⟨fun x y z h => by simpa [run] using hP x y z h, fun x y z h => by simpa [run] using hC x y z h⟩
  | succ n ih =>
    refine ⟨fun x y z h => ?_, fun x y z h => ?_⟩
    · have := ih.2 x y z h; rw [run]; simp only []; rw [this]; congr 1; omega
    · have := wave_step u A B D _ _ n ih.1 ih.2 x y z h; rw [run]; simp only []; rw [this]; congr 1; omega
end wave

/-- one cell with state (p,c) at the origin, one auxiliary cell (1,1,0) set on both slices, all else 0 -/
def ini (s : Bool) : Sl := fun x y z => if z = 0 then (if x = 0 ∧ y = 0 then s else decide (x = 1 ∧ y = 1)) else false
/-- CLONE. At tick 3 both (1,0,0) and (0,1,0) hold exactly (older,newer) = (p,c). -/
theorem clone : ∀ p c : Bool,
    (run (ini p) (ini c) 3).1 1 0 0 = p ∧ (run (ini p) (ini c) 3).2 1 0 0 = c ∧
    (run (ini p) (ini c) 3).1 0 1 0 = p ∧ (run (ini p) (ini c) 3).2 0 1 0 = c := by decide
/-- cell at the origin, two auxiliary cells (-1,2,0),(1,2,0) set on both slices, all else 0 -/
def ini2 (s : Bool) : Sl := fun x y z => if z = 0 then (if x = 0 ∧ y = 0 then s else decide (y = 2 ∧ (x = 1 ∨ x = -1))) else false
set_option maxRecDepth 100000 in
/-- CLONE TWICE AND KEEP. At tick 4 the cells (0,0,0), (1,1,0), (-1,1,0) all hold exactly (older,newer) = (p,c). -/
theorem keep : ∀ p c : Bool,
    ((run (ini2 p) (ini2 c) 4).1 0 0 0 = p ∧ (run (ini2 p) (ini2 c) 4).2 0 0 0 = c) ∧
    ((run (ini2 p) (ini2 c) 4).1 1 1 0 = p ∧ (run (ini2 p) (ini2 c) 4).2 1 1 0 = c) ∧
    ((run (ini2 p) (ini2 c) 4).1 (-1) 1 0 = p ∧ (run (ini2 p) (ini2 c) 4).2 (-1) 1 0 = c) := by decide
end Copy
#print axioms Copy.keep
#print axioms Copy.plane
#print axioms Copy.determined
#print axioms Copy.wave
#print axioms Copy.clone
