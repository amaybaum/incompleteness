/-! W7.  Plane waves in the rounded rule (q = 2, raw rule on Z^3).  Core Lean, nothing imported.
`wave_rule`   : X(t,r) = f(t+x+y+z) obeys the rule for EVERY two-sided sequence f.
`blind`       : if every cell outside C has at most one neighbour in C (finite boxes, `box_thin`), such a wave stays exact outside C for ever,
                whatever C contains.
`corner_open` : for every finite box, every content of it on both starting slices and every tick t+2 there are two real worlds with this content
                whose corner histories agree before tick t+2 and differ at tick t+2.  So the corner cells of a finite box are never protected. -/
namespace Waves
abbrev W := Nat → Int → Int → Int → Bool
def b (x : Bool) : Nat := if x then 1 else 0
/-- toggle the older value iff 2, 3 or 4 neighbours are 1 : parity of floor((m+1)/3) -/
def tog (m : Nat) : Bool := (m+1)/3 % 2 == 1
def low (X : W) (n : Nat) (x y z : Int) : Nat := b (X n (x-1) y z) + b (X n x (y-1) z) + b (X n x y (z-1))
def upp (X : W) (n : Nat) (x y z : Int) : Nat := b (X n (x+1) y z) + b (X n x (y+1) z) + b (X n x y (z+1))
def RuleAt (X : W) (n : Nat) (x y z : Int) : Prop := X (n+2) x y z = xor (X n x y z) (tog (low X (n+1) x y z + upp X (n+1) x y z))
def Rule (X : W) : Prop := ∀ n x y z, RuleAt X n x y z
def wave (f : Int → Bool) : W := fun n x y z => f (n + x + y + z)

theorem clean : ∀ p q : Bool, tog (b p + b p + b p + (b q + b q + b q)) = xor p q := by decide
theorem l1 : ∀ p q e : Bool, tog (b e + b p + b p + (b q + b q + b q)) = xor p q := by decide
theorem l2 : ∀ p q e : Bool, tog (b p + b e + b p + (b q + b q + b q)) = xor p q := by decide
theorem l3 : ∀ p q e : Bool, tog (b p + b p + b e + (b q + b q + b q)) = xor p q := by decide
theorem u1 : ∀ p q e : Bool, tog (b p + b p + b p + (b e + b q + b q)) = xor p q := by decide
theorem u2 : ∀ p q e : Bool, tog (b p + b p + b p + (b q + b e + b q)) = xor p q := by decide
theorem u3 : ∀ p q e : Bool, tog (b p + b p + b p + (b q + b q + b e)) = xor p q := by decide

/-- every sequence travels unchanged -/
theorem wave_rule (f : Int → Bool) : Rule (wave f) := by
  intro n x y z
  have a1 : ((n+1:Nat):Int) + (x-1) + y + z = n + x + y + z := by omega
  have a2 : ((n+1:Nat):Int) + x + (y-1) + z = n + x + y + z := by omega
  have a3 : ((n+1:Nat):Int) + x + y + (z-1) = n + x + y + z := by omega
  have c1 : ((n+1:Nat):Int) + (x+1) + y + z = ((n+2:Nat):Int) + x + y + z := by omega
  have c2 : ((n+1:Nat):Int) + x + (y+1) + z = ((n+2:Nat):Int) + x + y + z := by omega
  have c3 : ((n+1:Nat):Int) + x + y + (z+1) = ((n+2:Nat):Int) + x + y + z := by omega
  simp only [RuleAt, low, upp, wave, a1, a2, a3, c1, c2, c3, clean]
  cases f (n + x + y + z) <;> cases f (((n+2:Nat):Int) + x + y + z) <;> rfl

/-- each cell outside C has at most one neighbour in C -/
def Thin (C : Int → Int → Int → Prop) : Prop := ∀ x y z, ¬ C x y z →
  (¬ C x (y-1) z ∧ ¬ C x y (z-1) ∧ ¬ C (x+1) y z ∧ ¬ C x (y+1) z ∧ ¬ C x y (z+1)) ∨ (¬ C (x-1) y z ∧ ¬ C x y (z-1) ∧ ¬ C (x+1) y z ∧ ¬ C x (y+1) z ∧ ¬ C x y (z+1)) ∨
  (¬ C (x-1) y z ∧ ¬ C x (y-1) z ∧ ¬ C (x+1) y z ∧ ¬ C x (y+1) z ∧ ¬ C x y (z+1)) ∨ (¬ C (x-1) y z ∧ ¬ C x (y-1) z ∧ ¬ C x y (z-1) ∧ ¬ C x (y+1) z ∧ ¬ C x y (z+1)) ∨
  (¬ C (x-1) y z ∧ ¬ C x (y-1) z ∧ ¬ C x y (z-1) ∧ ¬ C (x+1) y z ∧ ¬ C x y (z+1)) ∨ (¬ C (x-1) y z ∧ ¬ C x (y-1) z ∧ ¬ C x y (z-1) ∧ ¬ C (x+1) y z ∧ ¬ C x (y+1) z)

def Box (x1 x2 y1 y2 z1 z2 x y z : Int) : Prop := (x1 ≤ x ∧ x ≤ x2) ∧ (y1 ≤ y ∧ y ≤ y2) ∧ (z1 ≤ z ∧ z ≤ z2)
theorem box_thin (x1 x2 y1 y2 z1 z2 : Int) : Thin (Box x1 x2 y1 y2 z1 z2) := by
  intro x y z h
  unfold Box at *
  by_cases h1 : x < x1
  · refine Or.inr (Or.inr (Or.inr (Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩))) <;> omega
  by_cases h2 : x2 < x
  · refine Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩ <;> omega
  by_cases h3 : y < y1
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩)))) <;> omega
  by_cases h4 : y2 < y
  · refine Or.inr (Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩) <;> omega
  by_cases h5 : z < z1
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, ?_, ?_, ?_, ?_⟩)))) <;> omega
  · refine Or.inr (Or.inr (Or.inl ⟨?_, ?_, ?_, ?_, ?_⟩)) <;> omega

/-- **A plane wave does not notice a finite box.**  X obeys the rule outside C and starts there as the wave f.  Then it is the wave f there for ever.
No assumption on the content of C, not even that it obeys the rule. -/
theorem blind (C : Int → Int → Int → Prop) (hC : Thin C) (f : Int → Bool) (X : W) (hX : ∀ n x y z, ¬ C x y z → RuleAt X n x y z)
    (h0 : ∀ x y z, ¬ C x y z → X 0 x y z = wave f 0 x y z) (h1 : ∀ x y z, ¬ C x y z → X 1 x y z = wave f 1 x y z) :
    ∀ n x y z, ¬ C x y z → X n x y z = f (n + x + y + z) := by
  have both : ∀ n, (∀ x y z, ¬ C x y z → X n x y z = f (n + x + y + z)) ∧ (∀ x y z, ¬ C x y z → X (n+1) x y z = f (((n+1:Nat):Int) + x + y + z)) := by
    intro n
    induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z hr => ?_⟩
      have R := hX n x y z hr
      have a1 : ((n+1:Nat):Int) + (x-1) + y + z = n + x + y + z := by omega
      have a2 : ((n+1:Nat):Int) + x + (y-1) + z = n + x + y + z := by omega
      have a3 : ((n+1:Nat):Int) + x + y + (z-1) = n + x + y + z := by omega
      have c1 : ((n+1:Nat):Int) + (x+1) + y + z = ((n+1+1:Nat):Int) + x + y + z := by omega
      have c2 : ((n+1:Nat):Int) + x + (y+1) + z = ((n+1+1:Nat):Int) + x + y + z := by omega
      have c3 : ((n+1:Nat):Int) + x + y + (z+1) = ((n+1+1:Nat):Int) + x + y + z := by omega
      have fin : ∀ p q : Bool, xor p (xor p q) = q := by decide
      show X (n+2) x y z = _
      rw [R, ih.1 x y z hr]
      rcases hC x y z hr with h | h | h | h | h | h <;> obtain ⟨g1, g2, g3, g4, g5⟩ := h <;>
        simp only [low, upp, ih.2 _ _ _ g1, ih.2 _ _ _ g2, ih.2 _ _ _ g3, ih.2 _ _ _ g4, ih.2 _ _ _ g5, a1, a2, a3, c1, c2, c3, l1, l2, l3, u1, u2, u3, fin]
  exact fun n => (both n).1

/-- the world with given starting slices -/
def two (A B : Int → Int → Int → Bool) : Nat → (Int → Int → Int → Bool) × (Int → Int → Int → Bool)
  | 0 => (A, B)
  | n+1 => ((two A B n).2, fun x y z => xor ((two A B n).1 x y z) (tog (
      b ((two A B n).2 (x-1) y z) + b ((two A B n).2 x (y-1) z) + b ((two A B n).2 x y (z-1)) + (b ((two A B n).2 (x+1) y z) + b ((two A B n).2 x (y+1) z) + b ((two A B n).2 x y (z+1))))))
def world (A B : Int → Int → Int → Bool) : W := fun n => (two A B n).1
theorem world_rule (A B) : Rule (world A B) := fun _ _ _ _ => rfl

theorem three (k : Nat) (h : k ≤ 3) : tog (k+3) = !tog k := by
  have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> rfl
theorem b_le (x : Bool) : b x ≤ 1 := by cases x <;> decide

/-- nothing arrives before the wave front: worlds that agree on t + x + y + z < c at the start agree there for ever -/
theorem front {X Y : W} (hX : Rule X) (hY : Rule Y) (c : Int) (h : ∀ n : Nat, n < 2 → ∀ x y z : Int, (n:Int) + x + y + z < c → X n x y z = Y n x y z) :
    ∀ n : Nat, ∀ x y z : Int, (n:Int) + x + y + z < c → X n x y z = Y n x y z := by
  have both : ∀ n : Nat, (∀ x y z : Int, (n:Int) + x + y + z < c → X n x y z = Y n x y z) ∧ (∀ x y z : Int, ((n+1:Nat):Int) + x + y + z < c → X (n+1) x y z = Y (n+1) x y z) := by
    intro n
    induction n with
    | zero => exact ⟨h 0 (by omega), h 1 (by omega)⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z q => ?_⟩
      show X (n+2) x y z = Y (n+2) x y z
      rw [hX n x y z, hY n x y z, ih.1 x y z (by omega)]
      simp only [low, upp]
      rw [ih.2 (x-1) y z (by omega), ih.2 x (y-1) z (by omega), ih.2 x y (z-1) (by omega), ih.2 (x+1) y z (by omega), ih.2 x (y+1) z (by omega), ih.2 x y (z+1) (by omega)]
  exact fun n => (both n).1

open Classical in
/-- content (P,Q) on the box, wave f outside -/
noncomputable def put (C : Int → Int → Int → Prop) (P Q : Int → Int → Int → Bool) (f : Int → Bool) : W :=
  world (fun x y z => if C x y z then P x y z else f (x+y+z)) (fun x y z => if C x y z then Q x y z else f (1+x+y+z))

theorem put_rule (C P Q f) : Rule (put C P Q f) := world_rule _ _

open Classical in
/-- **Corner cells are never protected.** (If the box is empty the statement is about a free cell.) -/
theorem corner_open (x1 x2 y1 y2 z1 z2 : Int) (P Q : Int → Int → Int → Bool) (t : Nat) :
    ∃ X Y : W, Rule X ∧ Rule Y ∧
      (∀ x y z, Box x1 x2 y1 y2 z1 z2 x y z → X 0 x y z = P x y z ∧ Y 0 x y z = P x y z ∧ X 1 x y z = Q x y z ∧ Y 1 x y z = Q x y z) ∧
      (∀ n, n < t+2 → X n x2 y2 z2 = Y n x2 y2 z2) ∧ Y (t+2) x2 y2 z2 = !X (t+2) x2 y2 z2 := by
  let C := Box x1 x2 y1 y2 z1 z2
  let c : Int := ((t+2:Nat):Int) + x2 + y2 + z2
  let f : Int → Bool := fun _ => false
  let g : Int → Bool := fun m => decide (m = c)
  have w0 : ∀ h : Int → Bool, ∀ x y z, ¬ C x y z → put C P Q h 0 x y z = wave h 0 x y z := by
    intro h x y z k
    show (if C x y z then P x y z else h (x+y+z)) = h (((0:Nat):Int)+x+y+z)
    rw [ite_eq_right k]; congr 1; omega
  have w1 : ∀ h : Int → Bool, ∀ x y z, ¬ C x y z → put C P Q h 1 x y z = wave h 1 x y z := by
    intro h x y z k
    show (if C x y z then Q x y z else h (1+x+y+z)) = h (((1:Nat):Int)+x+y+z)
    rw [ite_eq_right k]; rfl
  have far : ∀ h : Int → Bool, ∀ n x y z, ¬ C x y z → put C P Q h n x y z = h ((n:Int)+x+y+z) := fun h =>
    blind C (box_thin _ _ _ _ _ _) h _ (fun n x y z _ => put_rule C P Q h n x y z) (w0 h) (w1 h)
  have agree : ∀ n x y z, ((n:Nat):Int)+x+y+z < c → put C P Q f n x y z = put C P Q g n x y z := by
    refine front (put_rule C P Q f) (put_rule C P Q g) c (fun n hn x y z q => ?_)
    by_cases k : C x y z
    · have : n = 0 ∨ n = 1 := by omega
      rcases this with rfl | rfl
      · show (if C x y z then P x y z else _) = (if C x y z then P x y z else _); rw [ite_eq_left k, ite_eq_left k]
      · show (if C x y z then Q x y z else _) = (if C x y z then Q x y z else _); rw [ite_eq_left k, ite_eq_left k]
    · rw [far f n x y z k, far g n x y z k]
      show false = decide (_ = c); rw [decide_eq_false (by omega)]
  refine ⟨put C P Q f, put C P Q g, put_rule _ _ _ _, put_rule _ _ _ _, fun x y z k => ?_, fun n hn => agree n _ _ _ (by show _ < ((t+2:Nat):Int) + x2 + y2 + z2; omega), ?_⟩
  · have k' : C x y z := k
    exact ⟨ite_eq_left k', ite_eq_left k', ite_eq_left k', ite_eq_left k'⟩
  · have r1 := put_rule C P Q g t x2 y2 z2
    have r2 := put_rule C P Q f t x2 y2 z2
    unfold RuleAt at r1 r2
    rw [r1, r2]
    have o1 : ¬ C (x2+1) y2 z2 := by show ¬ Box _ _ _ _ _ _ _ _ _; unfold Box; omega
    have o2 : ¬ C x2 (y2+1) z2 := by show ¬ Box _ _ _ _ _ _ _ _ _; unfold Box; omega
    have o3 : ¬ C x2 y2 (z2+1) := by show ¬ Box _ _ _ _ _ _ _ _ _; unfold Box; omega
    have uf : upp (put C P Q f) (t+1) x2 y2 z2 = 0 := by simp only [upp, far f _ _ _ _ o1, far f _ _ _ _ o2, far f _ _ _ _ o3]; rfl
    have ug : upp (put C P Q g) (t+1) x2 y2 z2 = 3 := by
      have e1 : g (((t+1:Nat):Int)+(x2+1)+y2+z2) = true := by show decide (_ = ((t+2:Nat):Int) + x2 + y2 + z2) = true; rw [decide_eq_true (by omega)]
      have e2 : g (((t+1:Nat):Int)+x2+(y2+1)+z2) = true := by show decide (_ = ((t+2:Nat):Int) + x2 + y2 + z2) = true; rw [decide_eq_true (by omega)]
      have e3 : g (((t+1:Nat):Int)+x2+y2+(z2+1)) = true := by show decide (_ = ((t+2:Nat):Int) + x2 + y2 + z2) = true; rw [decide_eq_true (by omega)]
      simp only [upp, far g _ _ _ _ o1, far g _ _ _ _ o2, far g _ _ _ _ o3, e1, e2, e3]; rfl
    have lo : low (put C P Q g) (t+1) x2 y2 z2 = low (put C P Q f) (t+1) x2 y2 z2 := by
      simp only [low]
      rw [agree (t+1) (x2-1) y2 z2 (by show _ < ((t+2:Nat):Int) + x2 + y2 + z2; omega), agree (t+1) x2 (y2-1) z2 (by show _ < ((t+2:Nat):Int) + x2 + y2 + z2; omega),
        agree (t+1) x2 y2 (z2-1) (by show _ < ((t+2:Nat):Int) + x2 + y2 + z2; omega)]
    rw [uf, ug, lo, ← agree t x2 y2 z2 (by show _ < ((t+2:Nat):Int) + x2 + y2 + z2; omega)]
    have L : low (put C P Q f) (t+1) x2 y2 z2 ≤ 3 := by
      have a := b_le (put C P Q f (t+1) (x2-1) y2 z2); have d := b_le (put C P Q f (t+1) x2 (y2-1) z2); have e := b_le (put C P Q f (t+1) x2 y2 (z2-1))
      unfold low; omega
    rw [three _ L, Nat.add_zero]
    cases put C P Q f t x2 y2 z2 <;> cases tog (low (put C P Q f) (t+1) x2 y2 z2) <;> rfl
theorem mid : ∀ p q : Bool, tog (b p + b p + b (!p) + (b q + b q + b (!q))) = true := by decide

/-- **Correlated protection against all waves.**  Three cells in line, the two ends opposite to the wave that would stand there.
Then for EVERY incoming sequence f the middle cell toggles at each of its ticks for ever: no plane wave reaches it. -/
theorem line_resists (f : Int → Bool) (X : W) (hX : Rule X)
    (h0 : ∀ x y z, ¬ Box 0 0 0 0 (-1) 1 x y z → X 0 x y z = wave f 0 x y z) (h1 : ∀ x y z, ¬ Box 0 0 0 0 (-1) 1 x y z → X 1 x y z = wave f 1 x y z)
    (u0 : X 0 0 0 1 = !wave f 0 0 0 1) (u1 : X 1 0 0 1 = !wave f 1 0 0 1) (d0 : X 0 0 0 (-1) = !wave f 0 0 0 (-1)) (d1 : X 1 0 0 (-1) = !wave f 1 0 0 (-1)) :
    ∀ n, X (n+2) 0 0 0 = !X n 0 0 0 := by
  have far := blind _ (box_thin 0 0 0 0 (-1) 1) f X (fun n x y z _ => hX n x y z) h0 h1
  have nb : ∀ x y z : Int, (x ≠ 0 ∨ y ≠ 0 ∨ z < -1 ∨ 1 < z) → ¬ Box 0 0 0 0 (-1) 1 x y z := by intro x y z h; unfold Box; omega
  have fin : ∀ p q : Bool, xor (!p) (xor p q) = !q := by decide
  have U : ∀ n : Nat, X n 0 0 1 = !f (n+1) ∧ X (n+1) 0 0 1 = !f (n+2) := by
    intro n
    induction n with
    | zero => exact ⟨by rw [u0]; rfl, by rw [u1]; rfl⟩
    | succ n ih =>
      refine ⟨by rw [ih.2]; congr 2 <;> omega, ?_⟩
      have R := hX n 0 0 1
      unfold RuleAt low upp at R
      rw [show n+1+1 = n+2 from rfl, R, ih.1, far _ _ _ _ (nb (0-1) 0 1 (by omega)), far _ _ _ _ (nb 0 (0-1) 1 (by omega)), far _ _ _ _ (nb (0+1) 0 1 (by omega)),
        far _ _ _ _ (nb 0 (0+1) 1 (by omega)), far _ _ _ _ (nb 0 0 (1+1) (by omega)),
        show ((n+1:Nat):Int)+(0-1)+0+1 = n+1 by omega, show ((n+1:Nat):Int)+0+(0-1)+1 = n+1 by omega,
        show ((n+1:Nat):Int)+(0+1)+0+1 = ((n+1:Nat):Int)+2 by omega, show ((n+1:Nat):Int)+0+(0+1)+1 = ((n+1:Nat):Int)+2 by omega, show ((n+1:Nat):Int)+0+0+(1+1) = ((n+1:Nat):Int)+2 by omega,
        l3, fin]
  have D : ∀ n : Nat, X n 0 0 (-1) = !f (n-1) ∧ X (n+1) 0 0 (-1) = !f n := by
    intro n
    induction n with
    | zero => exact ⟨by rw [d0]; rfl, by rw [d1]; rfl⟩
    | succ n ih =>
      refine ⟨by rw [ih.2]; congr 2 <;> omega, ?_⟩
      have R := hX n 0 0 (-1)
      unfold RuleAt low upp at R
      rw [show n+1+1 = n+2 from rfl, R, ih.1, far _ _ _ _ (nb (0-1) 0 (-1) (by omega)), far _ _ _ _ (nb 0 (0-1) (-1) (by omega)), far _ _ _ _ (nb (0+1) 0 (-1) (by omega)),
        far _ _ _ _ (nb 0 (0+1) (-1) (by omega)), far _ _ _ _ (nb 0 0 (-1-1) (by omega)),
        show ((n+1:Nat):Int)+(0-1)+0+(-1) = (n:Int)-1 by omega, show ((n+1:Nat):Int)+0+(0-1)+(-1) = (n:Int)-1 by omega, show ((n+1:Nat):Int)+0+0+(-1-1) = (n:Int)-1 by omega,
        show ((n+1:Nat):Int)+(0+1)+0+(-1) = ((n+1:Nat):Int) by omega, show ((n+1:Nat):Int)+0+(0+1)+(-1) = ((n+1:Nat):Int) by omega,
        u3, fin]
  intro n
  have R := hX n 0 0 0
  unfold RuleAt low upp at R
  rw [R, far _ _ _ _ (nb (0-1) 0 0 (by omega)), far _ _ _ _ (nb 0 (0-1) 0 (by omega)), far _ _ _ _ (nb (0+1) 0 0 (by omega)), far _ _ _ _ (nb 0 (0+1) 0 (by omega)),
    show (0:Int)-1 = -1 from rfl, show (0:Int)+1 = 1 from rfl, (U n).2, (D n).2,
    show ((n+1:Nat):Int)+(-1)+0+0 = (n:Int) by omega, show ((n+1:Nat):Int)+0+(-1)+0 = (n:Int) by omega,
    show ((n+1:Nat):Int)+1+0+0 = (n:Int)+2 by omega, show ((n+1:Nat):Int)+0+1+0 = (n:Int)+2 by omega, mid]
  cases X n 0 0 0 <;> rfl
end Waves
#print axioms Waves.wave_rule
#print axioms Waves.blind
#print axioms Waves.box_thin
#print axioms Waves.corner_open
#print axioms Waves.line_resists
