/-! X1. Part 1: any rule in which two parts of the world never influence each other (on Z^3: the slots with x+y+z+t even and odd).
    Part 2: rounded rule, q = 2, whole infinite Z^3, exactly known quiet surroundings: a world in which three functions of a source are
    each copied, but the complete source never, at any tick, for any two disjoint sets of cells and any decoders.  Core Lean. -/
set_option linter.deprecated false
namespace Types
section worlds
variable {C P U V A B D : Type}
/-- C, P: the two halves of the source state (older and newer slot of one cell); U, V: unknown rest of world 1 and of world 2; every combination
allowed.  A part sees `va` of world 1 and `vb` of world 2.  If some decoder gives f, then the part alone already determines everything of c that
f can ever depend on, and likewise for p. -/
theorem splits (f : C → P → D) (va : C → U → A) (vb : P → V → B) (dec : A → B → D) (h : ∀ c u p v, dec (va c u) (vb p v) = f c p)
    (u0 : U) (v0 : V) :
    (∃ g : A → P → D, ∀ c u, g (va c u) = f c) ∧ (∃ g : B → C → D, ∀ p v, g (vb p v) = fun c => f c p) :=
  ⟨⟨fun a p => dec a (vb p v0), fun c u => funext fun p => h c u p v0⟩, ⟨fun b c => dec (va c u0) b, fun p v => funext fun c => h c u0 p v⟩⟩

/-- hence a part that determines the parity of the two bits determines both bits -/
theorem parity_gives_all (va : Bool → U → A) (vb : Bool → V → B) (dec : A → B → Bool)
    (h : ∀ c u p v, dec (va c u) (vb p v) = (c ^^ p)) (u0 : U) (v0 : V) :
    ∃ g : A → B → Bool × Bool, ∀ c u p v, g (va c u) (vb p v) = (c, p) :=
  ⟨fun a b => (dec a (vb false v0), dec (va false u0) b), fun c u p v => by simp [h]⟩

/-- every question about two bits that really depends on both (for some value of the other) already gives both bits -/
theorem both_or_one (f : Bool → Bool → D) (p1 c1 : Bool) (hc : f false p1 ≠ f true p1) (hp : f c1 false ≠ f c1 true)
    (va : Bool → U → A) (vb : Bool → V → B) (dec : A → B → D) (h : ∀ c u p v, dec (va c u) (vb p v) = f c p) (u0 : U) (v0 : V) :
    ∃ g : A → B → Bool × Bool, ∀ c u p v, g (va c u) (vb p v) = (c, p) := by
  classical
  refine ⟨fun a b => (decide (dec a (vb p1 v0) = f true p1), decide (dec (va c1 u0) b = f c1 true)), fun c u p v => ?_⟩
  simp only [h]
  cases c <;> cases p <;> simp [hc, hp]
end worlds

abbrev Slice := Int → Int → Int → Bool
abbrev b2n (b : Bool) : Nat := if b then 1 else 0
def F (m : Nat) : Bool := (m+1)/3 % 2 == 1
def sum6 (f : Slice) (x y z : Int) : Nat :=
  b2n (f (x-1) y z) + b2n (f (x+1) y z) + b2n (f x (y-1) z) + b2n (f x (y+1) z) + b2n (f x y (z-1)) + b2n (f x y (z+1))
/-- slices: X n is the slice of tick n-1 -/
def Rule (X : Nat → Slice) : Prop := ∀ n x y z, X (n+2) x y z = (F (sum6 (X (n+1)) x y z) ^^ X n x y z)

/-- cells 1 and 2 of the row; cell 1 is updated at odd ticks, cell 2 at even ticks; cells 0 and 3 never change -/
def st (a b : Bool) : Nat → Bool × Bool
  | 0 => (true, true)
  | n+1 => let s := st a b n; if n % 2 = 0 then (s.1 ^^ (a && s.2), s.2) else (s.1, s.2 ^^ (s.1 && b))
def r (a b : Bool) (n : Nat) (x : Int) : Bool :=
  if x = 0 then decide (n % 2 = 1) && a else if x = 1 then decide (n % 2 = 0) && (st a b n).1
  else if x = 2 then decide (n % 2 = 1) && (st a b n).2 else if x = 3 then decide (n % 2 = 0) && b else false
/-- the whole world: a = newer slot of (0,0,0), b = older slot of (3,0,0), older slot of (1,0,0) = newer slot of (2,0,0) = 1, everything else 0 -/
def W (a b : Bool) (n : Nat) : Slice := fun x y z => if y = 0 ∧ z = 0 then r a b n x else false

theorem r_out (a b : Bool) (n : Nat) (x : Int) (h : x < 0 ∨ 3 < x) : r a b n x = false := by
  unfold r; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
theorem W_off (a b : Bool) (n : Nat) (x y z : Int) (h : y ≠ 0 ∨ z ≠ 0) : W a b n x y z = false := by
  unfold W; rw [if_neg (by omega)]
theorem W_on (a b : Bool) (n : Nat) (x : Int) : W a b n x 0 0 = r a b n x := by simp [W]
theorem F_low {m : Nat} (h : m ≤ 1) : F m = false := by
  have : m = 0 ∨ m = 1 := by omega
  rcases this with rfl | rfl <;> decide
theorem b2n_le (b : Bool) : b2n b ≤ 1 := by cases b <;> decide

theorem row (a b : Bool) (n : Nat) (x : Int) : r a b (n+2) x = (F (b2n (r a b (n+1) (x-1)) + b2n (r a b (n+1) (x+1))) ^^ r a b n x) := by
  by_cases h0 : x < 0
  · rw [r_out a b (n+2) x (by omega), r_out a b n x (by omega), r_out a b (n+1) (x-1) (by omega), F_low]; rfl
    have := b2n_le (r a b (n+1) (x+1)); show 0 + _ ≤ 1; omega
  by_cases h1 : 3 < x
  · rw [r_out a b (n+2) x (by omega), r_out a b n x (by omega), r_out a b (n+1) (x+1) (by omega), F_low]; rfl
    have := b2n_le (r a b (n+1) (x-1)); show _ + 0 ≤ 1; omega
  have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by omega
  have hn : n % 2 = 0 ∨ n % 2 = 1 := by omega
  rcases hn with hn | hn
  · have e1 : (n+1) % 2 = 1 := by omega
    have e2 : (n+2) % 2 = 0 := by omega
    rcases hx with rfl | rfl | rfl | rfl <;> simp only [r, st, hn, e1, e2] <;>
      generalize st a b n = s <;> obtain ⟨s1, s2⟩ := s <;> cases a <;> cases b <;> cases s1 <;> cases s2 <;> decide
  · have e1 : (n+1) % 2 = 0 := by omega
    have e2 : (n+2) % 2 = 1 := by omega
    rcases hx with rfl | rfl | rfl | rfl <;> simp only [r, st, hn, e1, e2] <;>
      generalize st a b n = s <;> obtain ⟨s1, s2⟩ := s <;> cases a <;> cases b <;> cases s1 <;> cases s2 <;> decide

theorem solves (a b : Bool) : Rule (W a b) := by
  intro n x y z
  by_cases hy : y = 0
  · by_cases hz : z = 0
    · subst hy; subst hz
      unfold sum6
      rw [W_off a b (n+1) x (0-1) 0 (by omega), W_off a b (n+1) x (0+1) 0 (by omega), W_off a b (n+1) x 0 (0-1) (by omega),
        W_off a b (n+1) x 0 (0+1) (by omega), W_on, W_on, W_on, W_on, row]; rfl
    · subst hy
      rw [W_off a b (n+2) x 0 z (by omega), W_off a b n x 0 z (by omega), F_low]; rfl
      unfold sum6
      rw [W_off a b (n+1) (x-1) 0 z (by omega), W_off a b (n+1) (x+1) 0 z (by omega), W_off a b (n+1) x (0-1) z (by omega), W_off a b (n+1) x (0+1) z (by omega)]
      by_cases k : z = 1
      · rw [W_off a b (n+1) x 0 (z+1) (by omega)]; have := b2n_le (W a b (n+1) x 0 (z-1)); show 0+0+0+0+_+0 ≤ 1; omega
      · rw [W_off a b (n+1) x 0 (z-1) (by omega)]; have := b2n_le (W a b (n+1) x 0 (z+1)); show 0+0+0+0+0+_ ≤ 1; omega
  · rw [W_off a b (n+2) x y z (by omega), W_off a b n x y z (by omega), F_low]; rfl
    unfold sum6
    rw [W_off a b (n+1) (x-1) y z (by omega), W_off a b (n+1) (x+1) y z (by omega), W_off a b (n+1) x y (z-1) (by omega), W_off a b (n+1) x y (z+1) (by omega)]
    by_cases k : y = 1
    · rw [W_off a b (n+1) x (y+1) z (by omega)]; have := b2n_le (W a b (n+1) x (y-1) z); show 0+0+_+0+0+0 ≤ 1; omega
    · rw [W_off a b (n+1) x (y-1) z (by omega)]; have := b2n_le (W a b (n+1) x (y+1) z); show 0+0+0+_+0+0 ≤ 1; omega

/-- the set Q of cells determines f(a,b) at tick t (both slots seen, any decoder) -/
def Det {D : Type} (Q : Int → Int → Int → Prop) (t : Nat) (f : Bool → Bool → D) : Prop :=
  ∀ a b a' b', (∀ x y z, Q x y z → W a b t x y z = W a' b' t x y z ∧ W a b (t+1) x y z = W a' b' (t+1) x y z) → f a b = f a' b'
/-- two disjoint sets of cells both determine f at tick t -/
def Copied {D : Type} (t : Nat) (f : Bool → Bool → D) : Prop :=
  ∃ Q R : Int → Int → Int → Prop, (∀ x y z, Q x y z → ¬ R x y z) ∧ Det Q t f ∧ Det R t f

theorem st_succ (a b : Bool) (n : Nat) : st a b (n+1) = if n % 2 = 0 then ((st a b n).1 ^^ (a && (st a b n).2), (st a b n).2)
    else ((st a b n).1, (st a b n).2 ^^ ((st a b n).1 && b)) := rfl
theorem st_period (a b : Bool) (n : Nat) : st a b (n+12) = st a b n := by
  induction n with
  | zero => cases a <;> cases b <;> decide
  | succ n ih => rw [show n+1+12 = (n+12)+1 by omega, st_succ a b (n+12), st_succ a b n, ih, show (n+12)%2 = n%2 by omega]
theorem W_period (a b : Bool) (n : Nat) : W a b (n+12) = W a b n := by
  funext x y z; simp only [W, r, st_period, show (n+12)%2 = n%2 by omega]

/-- newer and older slot of the four cells -/
def look (a b : Bool) (t : Nat) (i : Fin 4) : Bool × Bool := (r a b t i.1, r a b (t+1) i.1)
def sees (p : Bool × Bool × Bool × Bool) (t : Nat) (a b a' b' : Bool) : Bool :=
  (!p.1 || look a b t 0 == look a' b' t 0) && (!p.2.1 || look a b t 1 == look a' b' t 1) &&
  (!p.2.2.1 || look a b t 2 == look a' b' t 2) && (!p.2.2.2 || look a b t 3 == look a' b' t 3)
def bits : List Bool := [false, true]
def confused (p : Bool × Bool × Bool × Bool) (t : Nat) : Bool :=
  bits.any fun a => bits.any fun b => bits.any fun a' => bits.any fun b' => (a != a' || b != b') && sees p t a b a' b'
theorem table : ∀ t : Fin 12, ∀ p0 p1 p2 p3 : Bool, (confused (p0,p1,p2,p3) t.1 || confused (!p0,!p1,!p2,!p3) t.1) = true := by decide +kernel

theorem confused_det {Q : Int → Int → Int → Prop} {t : Nat} {p0 p1 p2 p3 : Bool} (h : confused (p0,p1,p2,p3) t = true)
    (h0 : Q 0 0 0 → p0 = true) (h1 : Q 1 0 0 → p1 = true) (h2 : Q 2 0 0 → p2 = true) (h3 : Q 3 0 0 → p3 = true) :
    ¬ Det Q t (fun a b => (a, b)) := by
  intro d
  simp only [confused, List.any_eq_true] at h
  obtain ⟨a, _, b, _, a', _, b', _, h⟩ := h
  simp only [sees, look, Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, Bool.not_eq_true', Prod.mk.injEq] at h
  obtain ⟨ne, ⟨⟨e0, e1⟩, e2⟩, e3⟩ := h
  have := d a b a' b' (by
    intro x y z q
    by_cases hyz : y = 0 ∧ z = 0
    · obtain ⟨rfl, rfl⟩ := hyz
      rw [W_on, W_on, W_on, W_on]
      by_cases o : x < 0 ∨ 3 < x
      · simp [r_out _ _ _ x o]
      have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by omega
      rcases hx with rfl | rfl | rfl | rfl
      · have := h0 q; simp [this] at e0; exact e0
      · have := h1 q; simp [this] at e1; exact e1
      · have := h2 q; simp [this] at e2; exact e2
      · have := h3 q; simp [this] at e3; exact e3
    · simp [W_off _ _ _ x y z (by omega)])
  simp only [Prod.mk.injEq] at this
  rcases ne with n | n
  · exact n this.1
  · exact n this.2

/-- NEVER BOTH: at no tick do two disjoint sets of cells both determine (a,b). -/
theorem never_both (t : Nat) : ¬ Copied t (fun a b => (a, b)) := by
  have small : ∀ t < 12, ¬ Copied t (fun a b => (a, b)) := by
    classical
    rintro t ht ⟨Q, R, disj, hQ, hR⟩
    have T := table ⟨t, ht⟩ (decide (Q 0 0 0)) (decide (Q 1 0 0)) (decide (Q 2 0 0)) (decide (Q 3 0 0))
    simp only [Bool.or_eq_true] at T
    rcases T with T | T
    · exact confused_det T (by simp) (by simp) (by simp) (by simp) hQ
    · exact confused_det T (fun h => by simpa using fun q => disj _ _ _ q h) (fun h => by simpa using fun q => disj _ _ _ q h)
        (fun h => by simpa using fun q => disj _ _ _ q h) (fun h => by simpa using fun q => disj _ _ _ q h) hR
  have per : ∀ k t, Copied (t + 12*k) (fun a b => (a, b)) → Copied t (fun a b => (a, b)) := by
    intro k; induction k with
    | zero => intro t h; exact h
    | succ k ih =>
      rintro t ⟨Q, R, d, hQ, hR⟩
      refine ih t ⟨Q, R, d, ?_, ?_⟩ <;> intro a b a' b' h
      · refine hQ a b a' b' fun x y z q => ?_
        have := h x y z q
        rw [show t + 12*(k+1) = (t+12*k)+12 by omega, show t+12*k+12+1 = (t+12*k+1)+12 by omega]; simp only [W_period]; exact this
      · refine hR a b a' b' fun x y z q => ?_
        have := h x y z q
        rw [show t + 12*(k+1) = (t+12*k)+12 by omega, show t+12*k+12+1 = (t+12*k+1)+12 by omega]; simp only [W_period]; exact this
  intro h
  refine small (t % 12) (by omega) (per (t/12) (t%12) ?_)
  rwa [show t%12 + 12*(t/12) = t by omega]

theorem det_two (i j : Int) (t : Nat) {D : Type} (f : Bool → Bool → D)
    (h : ∀ a b a' b', r a b t i = r a' b' t i → r a b (t+1) i = r a' b' (t+1) i → r a b t j = r a' b' t j → r a b (t+1) j = r a' b' (t+1) j → f a b = f a' b') :
    Det (fun x y z => (x = i ∨ x = j) ∧ y = 0 ∧ z = 0) t f := by
  intro a b a' b' e
  have p := e i 0 0 ⟨Or.inl rfl, rfl, rfl⟩
  have q := e j 0 0 ⟨Or.inr rfl, rfl, rfl⟩
  simp only [W_on] at p q
  exact h a b a' b' p.1 p.2 q.1 q.2
/-- each of a, b and the parity IS copied: a at tick 1 (cell 0 and cell 1), b at tick 10 (cell 3 and cell 2), parity at tick 6 (cells 0,3 and cells 1,2) -/
theorem a_copied : Copied 1 (fun a _ => a) := by
  refine ⟨_, _, ?_, det_two 0 0 1 _ (by decide), det_two 1 1 1 _ (by decide)⟩
  rintro x y z ⟨h, _⟩ ⟨h', _⟩; omega
theorem b_copied : Copied 10 (fun _ b => b) := by
  refine ⟨_, _, ?_, det_two 3 3 10 _ (by decide), det_two 2 2 10 _ (by decide)⟩
  rintro x y z ⟨h, _⟩ ⟨h', _⟩; omega
theorem parity_copied : Copied 6 (fun a b => a ^^ b) := by
  refine ⟨_, _, ?_, det_two 0 3 6 _ (by decide), det_two 1 2 6 _ (by decide)⟩
  rintro x y z ⟨h, _⟩ ⟨h', _⟩; omega
end Types
#print axioms Types.splits
#print axioms Types.parity_gives_all
#print axioms Types.both_or_one
#print axioms Types.solves
#print axioms Types.never_both
#print axioms Types.a_copied
#print axioms Types.b_copied
#print axioms Types.parity_copied
