/-! The line of two columns, u(t+2,z) = u(t,z) xor [u(z-1)+u(z+1) > u(z)], with the source E and endless words from below and from above.
A word is given in FREE coordinates by its counting function F: slot n is used iff F n = F (n-1) + 1; slots start at 2.
The up signal in slot n starts at height -(2n + 2 F n - 1), the down signal in slot n at 2n + 2 G n - 2. -/
namespace Count

structure Cnt (F : Int → Int) : Prop where
  lo : ∀ n, n ≤ 1 → F n = 0
  st : ∀ n, F n ≤ F (n+1) ∧ F (n+1) ≤ F n + 1

theorem Cnt.lipN {F} (c : Cnt F) (a : Int) (k : Nat) : F a ≤ F (a+k) ∧ F (a+k) ≤ F a + k := by
  induction k with
  | zero => simp
  | succ k ih => have := c.st (a+k); rw [show a + ((k+1 : Nat):Int) = a + k + 1 by omega]; omega
theorem Cnt.lip {F} (c : Cnt F) (a b : Int) (h : a ≤ b) : F a ≤ F b ∧ F b ≤ F a + (b-a) := by
  have := c.lipN a (b-a).toNat
  rw [show a + (((b-a).toNat : Nat) : Int) = b by omega] at this; omega
/-- both orders at once, as a disjunction for omega -/
theorem Cnt.cmp {F} (c : Cnt F) (a b : Int) : (a ≤ b ∧ F a ≤ F b ∧ F b ≤ F a + (b-a)) ∨ (b < a ∧ F b ≤ F a ∧ F a ≤ F b + (a-b)) := by
  by_cases h : a ≤ b
  · exact .inl ⟨h, c.lip a b h⟩
  · exact .inr ⟨by omega, c.lip b a (by omega)⟩
theorem Cnt.small {F} (c : Cnt F) (a : Int) : (a ≤ 1 ∧ F a = 0) ∨ (2 ≤ a ∧ 0 ≤ F a ∧ F a ≤ a - 1) := by
  by_cases h : a ≤ 1
  · exact .inl ⟨h, c.lo a h⟩
  · have := c.lip 1 a (by omega); have := c.lo 1 (by omega); exact .inr ⟨by omega, by omega, by omega⟩

theorem Cnt.st0 {F} (c : Cnt F) (a : Int) : 0 ≤ F a ∧ F a ≤ F (a+1) ∧ F (a+1) ≤ F a + 1 := ⟨by have := c.small a; omega, c.st a⟩

variable (F G : Int → Int)

/-- Cell (t,z) belongs to value h of the source pattern after i ups and j downs; n,d: clock of the value (3n+d ticks);
s = 0 first cell of the value, s = 1 the extra cell that a passing wall inserts. -/
def Mid (t z h n d i j s : Int) : Prop :=
  (h ≤ 0 ∧ t = 2*h+3*n+d ∨ 1 ≤ h ∧ t = h+1+3*n+d) ∧ 0 ≤ d ∧ d ≤ 2 ∧ i = F (n-j) ∧ j = G (n+h-i) ∧ z = h-i+j+s ∧
  (1 ≤ h ∨ 1 ≤ n+h-i ∨ 1 ≤ d ∧ 0 ≤ n+h-i) ∧ (h ≤ 0 ∨ 0 ≤ n-j ∨ d = 2 ∧ -1 ≤ n-j) ∧
  (s = 0 ∨ s = 1 ∧ ((h ≤ 0 ∧ d ≤ 1 ∨ 1 ≤ h ∧ d = 0) ∧ F (n-j-1) = i-1 ∨
    (d = 2 ∧ (h ≤ 0 ∨ 0 ≤ n-j) ∨ 1 ≤ h ∧ d = 1 ∧ 1 ≤ n-j) ∧ G (n+h-i+1) = j+1))
def MidLit (h n d i j s : Int) : Prop :=
  s = 0 ∧ (h = 0 ∨ h < 0 ∧ d = 1 ∨ 0 < h ∧ d = 2) ∨
  s = 1 ∧ (F (n-j-1) = i-1 ∧ G (n+h-i+1) = j+1 ∧ (h = 1 ∨ h ≤ 0 ∧ d = 2 ∨ 2 ≤ h ∧ d = 1) ∨
    ¬ (F (n-j-1) = i-1 ∧ G (n+h-i+1) = j+1) ∧ (h = 0 ∨ h < 0 ∧ d = 1 ∨ 0 < h ∧ d = 2))
/-- Cell not yet reached by the left front; r = 0 and slot m used: the signal itself. -/
def Low (t z m r : Int) : Prop :=
  t - z = 2*m+2*F m-1+r ∧ 0 ≤ r ∧ t - z < 2*m+1+2*F (m+1) ∧
  (2*t < 2*m+4*F m+r ∨ r = 0 ∧ F m = F (m-1)+1 ∧ t = m+2*F m)
def LowLit (t m r : Int) : Prop := r = 0 ∧ F m = F (m-1)+1 ∧ t < m+2*F m
def High (t z m r : Int) : Prop :=
  t + z = 2*m+2*G m-2+r ∧ 0 ≤ r ∧ t + z < 2*m+2*G (m+1) ∧
  (2*t < 2*m+4*G m-4+r ∨ 2*t < 2*m+4*G m-2+r ∧ (1 ≤ r ∨ G m = G (m-1)))
def HighLit (m r : Int) : Prop := r = 0 ∧ G m = G (m-1)+1

/-- cell (t,z) has a description of light v -/
inductive Cell (t z : Int) : Bool → Prop
  | mid (h n d i j s : Int) (v : Bool) : Mid F G t z h n d i j s → (v = true ↔ MidLit F G h n d i j s) → Cell t z v
  | low (m r : Int) (v : Bool) : Low F t z m r → (v = true ↔ LowLit F t m r) → Cell t z v
  | high (m r : Int) (v : Bool) : High G t z m r → (v = true ↔ HighLit G m r) → Cell t z v

variable {F G}

/-- clock of a value -/
def Clk (t h n d : Int) : Prop := (h ≤ 0 ∧ t = 2*h+3*n+d ∨ 1 ≤ h ∧ t = h+1+3*n+d) ∧ 0 ≤ d ∧ d ≤ 2
/-- the first cells of the values are in order -/
theorem order0 (cF : Cnt F) (cG : Cnt G) {t h n d i j h' n' d' i' j' : Int} (a : Clk t h n d) (b : Clk t h' n' d')
    (hi : i = F (n-j)) (hj : j = G (n+h-i)) (hi' : i' = F (n'-j')) (hj' : j' = G (n'+h'-i')) (l : h < h') :
    h-i+j < h'-i'+j' := by
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  have x := cF.cmp (n-j) (n'-j')
  have y := cG.cmp (n+h-i) (n'+h'-i')
  rw [← hi, ← hi'] at x; rw [← hj, ← hj'] at y
  clear hi hj hi' hj'
  rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases b1 with ⟨b0, b1⟩ | ⟨b0, b1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> omega
/-- the inserted cell also comes before the next value -/
theorem order1 (cF : Cnt F) (cG : Cnt G) {t h n d i j h' n' d' i' j' : Int} (a : Clk t h n d) (b : Clk t h' n' d')
    (hi : i = F (n-j)) (hj : j = G (n+h-i)) (hi' : i' = F (n'-j')) (hj' : j' = G (n'+h'-i')) (l : h < h')
    (s : (h ≤ 0 ∧ d ≤ 1 ∨ 1 ≤ h ∧ d = 0) ∧ F (n-j-1) = i-1 ∨ (d = 2 ∨ 1 ≤ h ∧ d = 1) ∧ G (n+h-i+1) = j+1) :
    h-i+j+1 < h'-i'+j' := by
  have o := order0 cF cG a b hi hj hi' hj' l
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  have x := cF.cmp (n-j) (n'-j')
  have y := cG.cmp (n+h-i) (n'+h'-i')
  rcases s with ⟨s, e⟩ | ⟨s, e⟩
  · have x' := cF.cmp (n-j-1) (n'-j')
    rw [e, ← hi'] at x'
    rw [← hi, ← hi'] at x; rw [← hj, ← hj'] at y
    clear hi hj hi' hj' e
    rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases b1 with ⟨b0, b1⟩ | ⟨b0, b1⟩ <;> rcases x with x | x <;> rcases y with y | y <;>
      rcases x' with x' | x' <;> omega
  · have y' := cG.cmp (n+h-i+1) (n'+h'-i')
    rw [e, ← hj'] at y'
    rw [← hi, ← hi'] at x; rw [← hj, ← hj'] at y
    clear hi hj hi' hj' e
    rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases b1 with ⟨b0, b1⟩ | ⟨b0, b1⟩ <;> rcases x with x | x <;> rcases y with y | y <;>
      rcases y' with y' | y' <;> omega
theorem same (cF : Cnt F) (cG : Cnt G) {h n i j i' j' : Int}
    (hi : i = F (n-j)) (hj : j = G (n+h-i)) (hi' : i' = F (n-j')) (hj' : j' = G (n+h-i')) :
    i = i' ∧ j = j' ∨ i < i' ∧ j' < j ∨ i' < i ∧ j < j' := by
  have x := cF.cmp (n-j) (n-j')
  have y := cG.cmp (n+h-i) (n+h-i')
  omega
theorem mid_mid (cF : Cnt F) (cG : Cnt G) {t z h n d i j s h' n' d' i' j' s' : Int}
    (a : Mid F G t z h n d i j s) (b : Mid F G t z h' n' d' i' j' s') : h = h' ∧ n = n' ∧ d = d' ∧ i = i' ∧ j = j' ∧ s = s' := by
  obtain ⟨a1, a2, a3, a4, a5, a6, -, -, a9⟩ := a
  obtain ⟨b1, b2, b3, b4, b5, b6, -, -, b9⟩ := b
  have ca : Clk t h n d := ⟨a1, a2, a3⟩
  have cb : Clk t h' n' d' := ⟨b1, b2, b3⟩
  rcases Int.lt_trichotomy h h' with l | l | l
  · exfalso
    rcases a9 with a9 | ⟨a8, a9⟩
    · have := order0 cF cG ca cb a4 a5 b4 b5 l; omega
    · have := order1 cF cG ca cb a4 a5 b4 b5 l (a9.imp id fun w => ⟨by omega, w.2⟩); omega
  · subst l
    have e : n = n' ∧ d = d' := by omega
    obtain ⟨rfl, rfl⟩ := e
    have := same cF cG a4 a5 b4 b5
    omega
  · exfalso
    rcases b9 with b9 | ⟨b8, b9⟩
    · have := order0 cF cG cb ca b4 b5 a4 a5 l; omega
    · have := order1 cF cG cb ca b4 b5 a4 a5 l (b9.imp id fun w => ⟨by omega, w.2⟩); omega
theorem low_low (cF : Cnt F) {t z m r m' r' : Int} (a : Low F t z m r) (b : Low F t z m' r') : m = m' ∧ r = r' := by
  obtain ⟨a1, a2, a3, -⟩ := a; obtain ⟨b1, b2, b3, -⟩ := b
  have x := cF.cmp (m+1) m'; have y := cF.cmp (m'+1) m; have w := cF.cmp m m'; omega
theorem high_high (cG : Cnt G) {t z m r m' r' : Int} (a : High G t z m r) (b : High G t z m' r') : m = m' ∧ r = r' := by
  obtain ⟨a1, a2, a3, -⟩ := a; obtain ⟨b1, b2, b3, -⟩ := b
  have x := cG.cmp (m+1) m'; have y := cG.cmp (m'+1) m; have w := cG.cmp m m'; omega
theorem low_high (cF : Cnt F) (cG : Cnt G) {t z m r m' r' : Int} (ht : 1 ≤ t) (a : Low F t z m r) (b : High G t z m' r') : False := by
  obtain ⟨a1, a2, a3, a4⟩ := a; obtain ⟨b1, b2, b3, b4⟩ := b
  have x := cF.small m; have y := cG.small m'; have x' := cF.small (m+1); have y' := cG.small (m'+1); omega
theorem mid_low (cF : Cnt F) (cG : Cnt G) {t z h n d i j s m r : Int}
    (a : Mid F G t z h n d i j s) (b : Low F t z m r) (ht : 1 ≤ t) : False := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9⟩ := a
  obtain ⟨b1, b2, b3, b4⟩ := b
  have x := cF.cmp (n-j) m
  have x1 := cF.cmp (n-j) (m+1)
  have x0 := cF.cmp (n-j) (m-1)
  have y := cG.small (n+h-i)
  have w := cF.small (n-j)
  have st := cF.st m
  rw [← a4] at x x0 x1 w; rw [← a5] at y
  clear a4 a5
  have a9 : s = 0 ∨ s = 1 := by omega
  rcases b4 with b4 | ⟨b4, b5, b6⟩
  · rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> omega
  · rcases x0 with x0 | x0 <;> rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> omega
theorem mid_high (cF : Cnt F) (cG : Cnt G) {t z h n d i j s m r : Int}
    (a : Mid F G t z h n d i j s) (b : High G t z m r) (ht : 1 ≤ t) : False := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9⟩ := a
  obtain ⟨b1, b2, b3, b4⟩ := b
  have x := cG.cmp (n+h-i) m
  have x1 := cG.cmp (n+h-i) (m+1)
  have x0 := cG.cmp (n+h-i) (m-1)
  have y := cF.small (n-j)
  have w := cG.small (n+h-i)
  have st := cG.st m
  rw [← a5] at x x0 x1 w; rw [← a4] at y
  clear a4 a5
  have a9 : s = 0 ∨ s = 1 ∧ (d ≤ 1 ∧ F (n-j-1) = i-1 ∨ (d = 2 ∧ (h ≤ 0 ∨ 0 ≤ n-j) ∨ 1 ≤ h ∧ d = 1 ∧ 1 ≤ n-j) ∧ G (n+h-i+1) = j+1) := by omega
  rcases a9 with a9 | ⟨a9, u⟩
  · rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> rcases x0 with x0 | x0 <;> omega
  have x2 := cG.cmp (n+h-i+1) m
  have w2 := cG.small (n+h-i+1)
  have w3 := cF.small (n-j-1)
  rcases u with ⟨u1, u2⟩ | ⟨u1, u2⟩
  · rw [u2] at w3
    clear x2 w2
    rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> rcases x0 with x0 | x0 <;> omega
  · rw [u2] at w2 x2
    clear w3
    rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> rcases x0 with x0 | x0 <;> omega

/-- every cell has at most one description, hence one light -/
theorem Cell.unique (cF : Cnt F) (cG : Cnt G) {t z : Int} (ht : 1 ≤ t) {v v' : Bool} (a : Cell F G t z v) (b : Cell F G t z v') : v = v' := by
  cases a with
  | mid h n d i j s _ a1 a2 => cases b with
    | mid h' n' d' i' j' s' _ b1 b2 =>
      obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := mid_mid cF cG a1 b1
      exact Bool.eq_iff_iff.mpr (a2.trans b2.symm)
    | low _ _ _ b1 _ => exact (mid_low cF cG a1 b1 ht).elim
    | high _ _ _ b1 _ => exact (mid_high cF cG a1 b1 ht).elim
  | low m r _ a1 a2 => cases b with
    | mid h' n' d' i' j' s' _ b1 b2 => exact (mid_low cF cG b1 a1 ht).elim
    | low _ _ _ b1 b2 =>
      obtain ⟨rfl, rfl⟩ := low_low cF a1 b1
      exact Bool.eq_iff_iff.mpr (a2.trans b2.symm)
    | high _ _ _ b1 _ => exact (low_high cF cG ht a1 b1).elim
  | high m r _ a1 a2 => cases b with
    | mid h' n' d' i' j' s' _ b1 b2 => exact (mid_high cF cG b1 a1 ht).elim
    | low _ _ _ b1 _ => exact (low_high cF cG ht b1 a1).elim
    | high _ _ _ b1 b2 =>
      obtain ⟨rfl, rfl⟩ := high_high cG a1 b1
      exact Bool.eq_iff_iff.mpr (a2.trans b2.symm)
end Count
