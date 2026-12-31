import Mathlib
import Line
/-! q = 2. Balanced backgrounds and eternal sources made by two errors.
The rule (`Line.Rule`) is X(t+2,r) = (⌊(S(t+1,r)+1)/3⌋ − X(t,r)) mod 2 on ℤ³, both halves of space-time.
A colouring is balanced at a cell if 2, 3 or 4 of the six neighbours are 1. -/
namespace Freeze
open Line

def ti (b : Bool) : ℤ := if b then 1 else 0
def bal6 (a b c d e f : Bool) : Bool :=
  decide (2 ≤ a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat ∧ a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat ≤ 4)
/-- balanced at (x,y,z) -/
def bal (f : ℤ → ℤ → ℤ → Bool) (x y z : ℤ) : Bool :=
  bal6 (f (x-1) y z) (f (x+1) y z) (f x (y-1) z) (f x (y+1) z) (f x y (z-1)) (f x y (z+1))

/-- background with slices `s 0`, `s 1`, complemented every two ticks -/
def bg (s : ℕ → ℤ → ℤ → ℤ → Bool) (t : ℕ) (x y z : ℤ) : Bool := xor (s (t%2) x y z) (decide (t/2%2=1))
/-- background with the cells marked by `D` flipped -/
def field (s D : ℕ → ℤ → ℤ → ℤ → Bool) (t : ℕ) (x y z : ℤ) : ℤ := ti (xor (bg s t x y z) (D t x y z))

theorem core : ∀ (q p s d a b c e f g : Bool),
    ti (xor (xor s (!p)) (xor d (!bal6 a b c e f g))) =
      ((ti (xor a q) + ti (xor b q) + ti (xor c q) + ti (xor e q) + ti (xor f q) + ti (xor g q) + 1)/3
        - ti (xor (xor s p) d)) % 2 := by decide +kernel

/-- the law of errors on a colouring -/
def Law (s D : ℕ → ℤ → ℤ → ℤ → Bool) : Prop := ∀ t x y z, D (t+2) x y z =
  xor (D t x y z) (!bal (fun a b c => xor (s ((t+1)%2) a b c) (D (t+1) a b c)) x y z)

/-- Errors that obey the law give an exact solution of the rule. -/
theorem law_rule {s D} (h : Law s D) : Rule (field s D) := by
  intro t x y z
  have h1 : (t+2)%2 = t%2 := by omega
  have h2 : decide ((t+2)/2%2=1) = !decide (t/2%2=1) := by
    have k : ((t+2)/2%2=1) ↔ ¬ (t/2%2=1) := by omega
    simp only [k, decide_not]
  unfold S6 field bg
  rw [h t x y z, h1, h2]
  have c := core (decide ((t+1)/2%2=1)) (decide (t/2%2=1)) (s (t%2) x y z) (D t x y z)
  unfold bal
  simp only [Bool.xor_right_comm _ (decide ((t+1)/2%2=1)) _]
  exact c _ _ _ _ _ _

/-- **Balanced colourings are backgrounds**: every pair of balanced slices is an exact solution of period 4. -/
theorem balanced_background {s} (h : ∀ i x y z, bal (s i) x y z = true) : Rule (field s fun _ _ _ _ => false) :=
  law_rule (by intro t x y z; simp [h])

/-- z-axis is a signal line in slice colouring `f`: at each height the four sides are opposite to the two z-neighbours. -/
def AxisLine (f : ℤ → ℤ → ℤ → Bool) (x y : ℤ) : Prop := ∀ z, ∃ a : Bool,
  f x y (z-1) = a ∧ f x y (z+1) = a ∧ f (x-1) y z = !a ∧ f (x+1) y z = !a ∧ f x (y-1) z = !a ∧ f x (y+1) z = !a

theorem bal_line : ∀ a l r k : Bool, (!bal6 (!a) (xor (!a) k) (!a) (!a) (xor a l) (xor a r)) =
    decide (k.toNat < l.toNat + r.toNat) := by decide
theorem bal_line' : ∀ a l r k : Bool, (!bal6 (!a) (!a) (!a) (xor (!a) k) (xor a l) (xor a r)) =
    decide (k.toNat < l.toNat + r.toNat) := by decide
theorem bal_line'' : ∀ a l r k : Bool, (!bal6 (!a) (!a) (xor (!a) k) (!a) (xor a l) (xor a r)) =
    decide (k.toNat < l.toNat + r.toNat) := by decide

/-! ### An inert wrong cell beside a signal line -/

/-- wrong cells on the axis, n = ticks since the start -/
def src (n : ℕ) (z : ℤ) : Prop :=
  (z = 1 ∧ n % 2 = 0) ∨ (2 ≤ z ∧ z ≤ n+1 ∧ (n+1-z) % 4 = 0) ∨ (z ≤ 0 ∧ -z ≤ n+1 ∧ (n+1+z) % 4 = 0)
instance (n z) : Decidable (src n z) := by unfold src; infer_instance

/-- axis errors plus the lasting error u = (1,0,1) -/
def srcD (n : ℕ) (x y z : ℤ) : Bool :=
  (decide (x = 0 ∧ y = 0) && decide (src n z)) || (decide (x = 1 ∧ y = 0 ∧ z = 1) && decide (n % 2 = 1))

/-- The error u alone, and u together with errors on the axis, leaves all cells off the axis balanced. -/
def Clear (f : ℤ → ℤ → ℤ → Bool) : Prop := ∀ x y z, ¬(x = 0 ∧ y = 0) → ∀ α β : Bool,
  bal (fun a b c => xor (f a b c) ((decide (a = 0 ∧ b = 0) && α) || (decide (a = 1 ∧ b = 0 ∧ c = 1) && β))) x y z = true

theorem fin (A B C D E : Prop) [Decidable A] [Decidable B] [Decidable C] [Decidable D] [Decidable E]
    (key : A ↔ (B ↔ ¬ (if E then C ∧ D else C ∨ D))) :
    decide A = xor (decide B) (decide ((decide E).toNat < (decide C).toNat + (decide D).toNat)) := by
  by_cases a : A <;> by_cases b : B <;> by_cases c : C <;> by_cases d : D <;> by_cases e : E <;> simp_all

theorem src_step (n : ℕ) (z : ℤ) : decide (src (n+2) z) = xor (decide (src n z))
    (decide ((decide (z = 1 ∧ n % 2 = 0)).toNat < (decide (src (n+1) (z-1))).toNat + (decide (src (n+1) (z+1))).toNat)) := by
  have one : ∀ m, src m 1 ↔ m % 2 = 0 := by intro m; unfold src; omega
  have up : ∀ m z, 2 ≤ z → (src m z ↔ z ≤ m+1 ∧ (m+1-z) % 4 = 0) := by intro m z h; unfold src; omega
  have dn : ∀ m z, z ≤ 0 → (src m z ↔ -z ≤ m+1 ∧ (m+1+z) % 4 = 0) := by intro m z h; unfold src; omega
  have key : src (n+2) z ↔ (src n z ↔ ¬ (if z = 1 ∧ n % 2 = 0 then src (n+1) (z-1) ∧ src (n+1) (z+1)
      else src (n+1) (z-1) ∨ src (n+1) (z+1))) := by
    rcases (by omega : z = 1 ∨ z = 0 ∨ z = 2 ∨ z ≤ -1 ∨ 3 ≤ z) with h | h | h | h | h
    · subst h
      have a1 : src (n+2) 1 ↔ n % 2 = 0 := by rw [one]; omega
      have a2 := one n
      have a3 : src (n+1) (1-1) ↔ (n+2) % 4 = 0 := by rw [dn _ _ (by norm_num)]; push_cast; omega
      have a4 : src (n+1) (1+1) ↔ n % 4 = 0 := by rw [up _ _ (by norm_num)]; push_cast; omega
      rw [a1, a2, a3, a4]
      by_cases e : n % 2 = 0
      · have : ¬ ((n+2)%4 = 0 ∧ n%4 = 0) := by omega
        simp [e, this]
      · have : ¬ (n+2)%4 = 0 := by omega
        have : ¬ n%4 = 0 := by omega
        simp [*]
    · subst h
      have a1 : src (n+2) 0 ↔ (n+3) % 4 = 0 := by rw [dn _ _ (by norm_num)]; push_cast; omega
      have a2 : src n 0 ↔ (n+1) % 4 = 0 := by rw [dn _ _ (by norm_num)]; omega
      have a3 : src (n+1) (0-1) ↔ (n+1) % 4 = 0 := by rw [dn _ _ (by norm_num)]; push_cast; omega
      have a4 : src (n+1) (0+1) ↔ (n+1) % 2 = 0 := by rw [zero_add, one]
      rw [if_neg (by omega), a1, a2, a3, a4]
      by_cases (n+3)%4=0 <;> by_cases (n+1)%4=0 <;> by_cases (n+1)%2=0 <;> first | omega | simp_all
    · subst h
      have a1 : src (n+2) 2 ↔ (n+1) % 4 = 0 := by rw [up _ _ (by norm_num)]; push_cast; omega
      have a2 : src n 2 ↔ (n+3) % 4 = 0 := by rw [up _ _ (by norm_num)]; omega
      have a3 : src (n+1) (2-1) ↔ (n+1) % 2 = 0 := by rw [show (2:ℤ)-1 = 1 by norm_num, one]
      have a4 : src (n+1) (2+1) ↔ (n+3) % 4 = 0 := by rw [up _ _ (by norm_num)]; push_cast; omega
      rw [if_neg (by omega), a1, a2, a3, a4]
      by_cases (n+3)%4=0 <;> by_cases (n+1)%4=0 <;> by_cases (n+1)%2=0 <;> first | omega | simp_all
    · have a3 : src (n+1) (z-1) ↔ src n z := by rw [dn _ _ (by omega), dn _ _ (by omega)]; push_cast; omega
      have a4 : src (n+1) (z+1) ↔ src (n+2) z := by rw [dn _ _ (by omega), dn _ _ (by omega)]; push_cast; omega
      have x : ¬ (src n z ∧ src (n+2) z) := by rw [dn _ _ (by omega), dn _ _ (by omega)]; push_cast; omega
      rw [if_neg (by omega), a3, a4]; by_cases p : src n z <;> by_cases q : src (n+2) z <;> simp_all
    · have a3 : src (n+1) (z-1) ↔ src (n+2) z := by rw [up _ _ (by omega), up _ _ (by omega)]; push_cast; omega
      have a4 : src (n+1) (z+1) ↔ src n z := by rw [up _ _ (by omega), up _ _ (by omega)]; push_cast; omega
      have x : ¬ (src n z ∧ src (n+2) z) := by rw [up _ _ (by omega), up _ _ (by omega)]; push_cast; omega
      rw [if_neg (by omega), a3, a4]; by_cases p : src n z <;> by_cases q : src (n+2) z <;> simp_all
  exact fin _ _ _ _ _ key

theorem src_law {s} (hl : ∀ i, AxisLine (s i) 0 0) (hc : ∀ i, Clear (s i)) : Law s srcD := by
  intro t x y z
  by_cases h0 : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := h0
    obtain ⟨a, h1, h2, h3, h4, h5, h6⟩ := hl ((t+1)%2) z
    have hs := src_step t z
    unfold bal
    simp only [h1, h2, h3, h4, h5, h6]
    have e : ∀ n c, srcD n 0 0 c = decide (src n c) := by intro n c; simp [srcD]
    have k1 : srcD (t+1) (0-1) 0 z = false := by simp [srcD]
    have k2 : srcD (t+1) (0+1) 0 z = decide (z = 1 ∧ t % 2 = 0) := by
      have r : ((t+1)%2=1) ↔ t%2=0 := by omega
      by_cases q : z = 1 <;> simp [srcD, q, r]
    have k3 : srcD (t+1) 0 (0-1) z = false := by simp [srcD]
    have k4 : srcD (t+1) 0 (0+1) z = false := by simp [srcD]
    rw [k1, k2, k3, k4, e, e, e, e, hs]
    simp only [Bool.xor_false]
    rw [bal_line]
  · have c := hc ((t+1)%2) x y z h0 (decide (src (t+1) z)) (decide ((t+1)%2=1))
    have w : bal (fun a b c => xor (s ((t+1)%2) a b c) (srcD (t+1) a b c)) x y z = true := by
      rw [← c]
      unfold bal
      simp only [srcD, h0, decide_false, Bool.false_and]
    rw [w]
    simp [srcD, h0]

/-- **Two errors make an eternal source, I.** Let the z-axis be a signal line and u = (1,0,1) a side cell whose
error disturbs no cell off the axis. Let `X` be any history that at start has the two runners ±1, ±2 of one earlier
wrong cell at the origin, and u wrong as well. Then the axis cell (0,0,1) is wrong at every even tick for ever, and
a wrong cell passes on the left every fourth tick: all cells −(t+1)+4j ≤ 0 are wrong at tick t. -/
theorem inert_pair_grows {s X} (hl : ∀ i, AxisLine (s i) 0 0) (hc : ∀ i, Clear (s i)) (hX : Rule X)
    (h0 : ∀ x y z, X 0 x y z = field s (fun _ a b c => decide (a = 0 ∧ b = 0 ∧ (c = 1 ∨ c = -1))) 0 x y z)
    (h1 : ∀ x y z, X 1 x y z =
      field s (fun _ a b c => decide ((a = 0 ∧ b = 0 ∧ (c = 2 ∨ c = -2)) ∨ (a = 1 ∧ b = 0 ∧ c = 1))) 1 x y z) :
    (∀ t, X t = field s srcD t) ∧
    (∀ t, t % 2 = 0 → X t 0 0 1 ≠ ti (bg s t 0 0 1)) ∧
    ∀ t j : ℕ, 4*j ≤ t+1 → X t 0 0 (4*j-(t+1)) ≠ ti (bg s t 0 0 (4*j-(t+1))) := by
  have E : ∀ t, X t = field s srcD t := by
    intro t
    refine unique hX (law_rule (src_law hl hc)) ?_ ?_ t
    · funext x y z; rw [h0]; unfold field; congr 2
      by_cases a : x = 0 <;> by_cases b : y = 0 <;> simp [srcD, a, b, src]
      rw [Bool.eq_iff_iff]; simp; omega
    · funext x y z; rw [h1]; unfold field; congr 2
      by_cases a : x = 0 <;> by_cases b : y = 0 <;> simp [srcD, a, b, src]
      all_goals (rw [Bool.eq_iff_iff]; simp; omega)
  have ne : ∀ a : Bool, ti (xor a true) ≠ ti a := by decide
  refine ⟨E, fun t ht => ?_, fun t j hj => ?_⟩
  · rw [E t]; unfold field
    have : srcD t 0 0 1 = true := by simp [srcD, src, ht]
    rw [this]; exact ne _
  · rw [E t]; unfold field
    have : srcD t 0 0 (4*j-(t+1)) = true := by simp [srcD, src]; omega
    rw [this]; exact ne _

/-! ### Two adjacent signal lines -/

/-- line 0: x=0, y=0;  line 1: x=0, y=1 -/
def s0 (n : ℕ) (z : ℤ) : Prop :=
  (z = 1 ∧ n % 2 = 0) ∨ (2 ≤ z ∧ z ≤ n+1 ∧ (n-z) % 6 = 5) ∨ (z ≤ 0 ∧ 5 ≤ n+z ∧ (n+z) % 6 = 5)
def s1 (n : ℕ) (z : ℤ) : Prop :=
  (z = 1 ∧ n % 2 = 1) ∨ (2 ≤ z ∧ z+2 ≤ n ∧ (n-z) % 6 = 2) ∨ (z ≤ 0 ∧ 2 ≤ n+z ∧ (n+z) % 6 = 2)
instance (n z) : Decidable (s0 n z) := by unfold s0; infer_instance
instance (n z) : Decidable (s1 n z) := by unfold s1; infer_instance

theorem or_form {A B C D E : Prop} [Decidable E] (h1 : E → C → D → False) (h2 : E → A → B) (h3 : E → B → A)
    (h4 : ¬E → (C ∨ D) → A → B → False) (h5 : ¬E → (C ∨ D) → ¬A → ¬B → False)
    (h6 : ¬E → ¬C → ¬D → A → B) (h7 : ¬E → ¬C → ¬D → B → A) :
    A ↔ (B ↔ ¬ (if E then C ∧ D else C ∨ D)) := by
  by_cases e : E <;> by_cases a : A <;> by_cases b : B <;> by_cases c : C <;> by_cases d : D <;> simp_all

set_option maxHeartbeats 2000000 in
theorem s0_step (n : ℕ) (z : ℤ) : decide (s0 (n+2) z) = xor (decide (s0 n z))
    (decide ((decide (s1 (n+1) z)).toNat < (decide (s0 (n+1) (z-1))).toNat + (decide (s0 (n+1) (z+1))).toNat)) := by
  apply fin
  rcases (by omega : z = 1 ∨ z = 0 ∨ z = 2 ∨ z ≤ -1 ∨ 3 ≤ z) with h | h | h | h | h
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · have a3 : s0 (n+1) (z-1) ↔ s0 n z := by unfold s0; push_cast; omega
    have a4 : s0 (n+1) (z+1) ↔ s0 (n+2) z := by unfold s0; push_cast; omega
    have e : ¬ ((s0 n z ∨ s0 (n+2) z) ∧ s1 (n+1) z) := by unfold s0 s1; push_cast; omega
    have x : ¬ (s0 n z ∧ s0 (n+2) z) := by unfold s0; push_cast; omega
    rw [a3, a4]; by_cases p : s0 n z <;> by_cases q : s0 (n+2) z <;> by_cases r : s1 (n+1) z <;> simp_all
  · have a3 : s0 (n+1) (z-1) ↔ s0 (n+2) z := by unfold s0; push_cast; omega
    have a4 : s0 (n+1) (z+1) ↔ s0 n z := by unfold s0; push_cast; omega
    have e : ¬ ((s0 n z ∨ s0 (n+2) z) ∧ s1 (n+1) z) := by unfold s0 s1; push_cast; omega
    have x : ¬ (s0 n z ∧ s0 (n+2) z) := by unfold s0; push_cast; omega
    rw [a3, a4]; by_cases p : s0 n z <;> by_cases q : s0 (n+2) z <;> by_cases r : s1 (n+1) z <;> simp_all

set_option maxHeartbeats 2000000 in
theorem s1_step (n : ℕ) (z : ℤ) : decide (s1 (n+2) z) = xor (decide (s1 n z))
    (decide ((decide (s0 (n+1) z)).toNat < (decide (s1 (n+1) (z-1))).toNat + (decide (s1 (n+1) (z+1))).toNat)) := by
  apply fin
  rcases (by omega : z = 1 ∨ z = 0 ∨ z = 2 ∨ z ≤ -1 ∨ 3 ≤ z) with h | h | h | h | h
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · subst h; apply or_form <;> intros <;> unfold s0 s1 at * <;> omega
  · have a3 : s1 (n+1) (z-1) ↔ s1 n z := by unfold s1; push_cast; omega
    have a4 : s1 (n+1) (z+1) ↔ s1 (n+2) z := by unfold s1; push_cast; omega
    have e : ¬ ((s1 n z ∨ s1 (n+2) z) ∧ s0 (n+1) z) := by unfold s0 s1; push_cast; omega
    have x : ¬ (s1 n z ∧ s1 (n+2) z) := by unfold s1; push_cast; omega
    rw [a3, a4]; by_cases p : s1 n z <;> by_cases q : s1 (n+2) z <;> by_cases r : s0 (n+1) z <;> simp_all
  · have a3 : s1 (n+1) (z-1) ↔ s1 (n+2) z := by unfold s1; push_cast; omega
    have a4 : s1 (n+1) (z+1) ↔ s1 n z := by unfold s1; push_cast; omega
    have e : ¬ ((s1 n z ∨ s1 (n+2) z) ∧ s0 (n+1) z) := by unfold s0 s1; push_cast; omega
    have x : ¬ (s1 n z ∧ s1 (n+2) z) := by unfold s1; push_cast; omega
    rw [a3, a4]; by_cases p : s1 n z <;> by_cases q : s1 (n+2) z <;> by_cases r : s0 (n+1) z <;> simp_all

def twoD (n : ℕ) (x y z : ℤ) : Bool :=
  (decide (x = 0 ∧ y = 0) && decide (s0 n z)) || (decide (x = 0 ∧ y = 1) && decide (s1 n z))

/-- Errors on the two lines leave every other cell balanced. -/
def Clear2 (f : ℤ → ℤ → ℤ → Bool) : Prop := ∀ x y z, ¬(x = 0 ∧ y = 0) → ¬(x = 0 ∧ y = 1) → ∀ α β : Bool,
  bal (fun a b c => xor (f a b c) ((decide (a = 0 ∧ b = 0) && α) || (decide (a = 0 ∧ b = 1) && β))) x y z = true

theorem two_law {s} (h0 : ∀ i, AxisLine (s i) 0 0) (h1 : ∀ i, AxisLine (s i) 0 1) (hc : ∀ i, Clear2 (s i)) :
    Law s twoD := by
  intro t x y z
  by_cases p : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := p
    obtain ⟨a, e1, e2, e3, e4, e5, e6⟩ := h0 ((t+1)%2) z
    unfold bal
    simp only [e1, e2, e3, e4, e5, e6]
    have e : ∀ n c, twoD n 0 0 c = decide (s0 n c) := by intro n c; simp [twoD]
    have k1 : twoD (t+1) (0-1) 0 z = false := by simp [twoD]
    have k2 : twoD (t+1) (0+1) 0 z = false := by simp [twoD]
    have k3 : twoD (t+1) 0 (0-1) z = false := by simp [twoD]
    have k4 : twoD (t+1) 0 (0+1) z = decide (s1 (t+1) z) := by simp [twoD]
    rw [k1, k2, k3, k4, e, e, e, e, s0_step t z]
    simp only [Bool.xor_false]
    rw [bal_line']
  · by_cases q : x = 0 ∧ y = 1
    · obtain ⟨rfl, rfl⟩ := q
      obtain ⟨a, e1, e2, e3, e4, e5, e6⟩ := h1 ((t+1)%2) z
      unfold bal
      simp only [e1, e2, e3, e4, e5, e6]
      have e : ∀ n c, twoD n 0 1 c = decide (s1 n c) := by intro n c; simp [twoD]
      have k1 : twoD (t+1) (0-1) 1 z = false := by simp [twoD]
      have k2 : twoD (t+1) (0+1) 1 z = false := by simp [twoD]
      have k3 : twoD (t+1) 0 (1-1) z = decide (s0 (t+1) z) := by simp [twoD]
      have k4 : twoD (t+1) 0 (1+1) z = false := by simp [twoD]
      rw [k1, k2, k3, k4, e, e, e, e, s1_step t z]
      simp only [Bool.xor_false]
      rw [bal_line'']
    · have c := hc ((t+1)%2) x y z p q (decide (s0 (t+1) z)) (decide (s1 (t+1) z))
      have w : bal (fun a b c => xor (s ((t+1)%2) a b c) (twoD (t+1) a b c)) x y z = true := by
        rw [← c]; unfold bal
        simp only [twoD, p, q, decide_false, Bool.false_and]
      rw [w]; simp [twoD, p, q]

/-- **Two errors make an eternal source, II.** Two adjacent signal lines. At start one signal passes (0,0,1) → (0,0,2)
and one cell beside it, (0,1,1), is wrong. Then the two neighbours (0,0,1) and (0,1,1) keep each other wrong for ever,
and every sixth tick a new wrong cell runs down line 0: all cells 5+6j−t ≤ 0 are wrong at tick t. -/
theorem signal_and_error_grow {s X} (hl0 : ∀ i, AxisLine (s i) 0 0) (hl1 : ∀ i, AxisLine (s i) 0 1)
    (hc : ∀ i, Clear2 (s i)) (hX : Rule X)
    (h0 : ∀ x y z, X 0 x y z = field s (fun _ a b c => decide (a = 0 ∧ b = 0 ∧ c = 1)) 0 x y z)
    (h1 : ∀ x y z, X 1 x y z =
      field s (fun _ a b c => decide ((a = 0 ∧ b = 0 ∧ c = 2) ∨ (a = 0 ∧ b = 1 ∧ c = 1))) 1 x y z) :
    (∀ t, X t = field s twoD t) ∧
    (∀ t, X t 0 (t%2) 1 ≠ ti (bg s t 0 (t%2) 1)) ∧
    ∀ t j : ℕ, 6*j+5 ≤ t → X t 0 0 (6*j+5-t) ≠ ti (bg s t 0 0 (6*j+5-t)) := by
  have E : ∀ t, X t = field s twoD t := by
    intro t
    refine unique hX (law_rule (two_law hl0 hl1 hc)) ?_ ?_ t
    · funext x y z; rw [h0]; unfold field; congr 2
      by_cases a : x = 0 <;> by_cases b : y = 0 <;> by_cases b' : y = 1 <;> simp [twoD, a, b, b', s0, s1]
      all_goals (try rw [Bool.eq_iff_iff]); all_goals (try simp); all_goals omega
    · funext x y z; rw [h1]; unfold field; congr 2
      by_cases a : x = 0 <;> by_cases b : y = 0 <;> by_cases b' : y = 1 <;> simp [twoD, a, b, b', s0, s1]
      all_goals (try rw [Bool.eq_iff_iff]); all_goals (try simp); all_goals omega
  have ne : ∀ a : Bool, ti (xor a true) ≠ ti a := by decide
  refine ⟨E, fun t => ?_, fun t j hj => ?_⟩
  · rw [E t]; unfold field
    have : twoD t 0 (t%2) 1 = true := by
      rcases (by omega : t%2 = 0 ∨ t%2 = 1) with h | h
      · have g : (t:ℤ)%2 = 0 := by omega
        simp [twoD, s0, h, g]
      · have g : (t:ℤ)%2 = 1 := by omega
        simp [twoD, s1, h, g]
    rw [this]; exact ne _
  · rw [E t]; unfold field
    have : s0 t (6*j+5-t) := by unfold s0; omega
    have : twoD t 0 0 (6*j+5-t) = true := by simp [twoD, this]
    rw [this]; exact ne _

/-! ### Examples: z-uniform colourings -/

/-- the stripes -/
def stripes (_ : ℕ) (x y _z : ℤ) : Bool := decide ((x+y) % 2 = 1)
/-- sheets of stripes x ≡ 0 mod 3 between inert layers x ≡ 1, 2 -/
def sheets (_ : ℕ) (x y _z : ℤ) : Bool := xor (decide (x % 3 = 0)) (decide (y % 2 = 1))

theorem stripes_line (i : ℕ) (x y : ℤ) : AxisLine (stripes i) x y := by
  intro z
  have a1 : ((x-1+y)%2=1) ↔ ¬((x+y)%2=1) := by omega
  have a2 : ((x+1+y)%2=1) ↔ ¬((x+y)%2=1) := by omega
  have a3 : ((x+(y-1))%2=1) ↔ ¬((x+y)%2=1) := by omega
  have a4 : ((x+(y+1))%2=1) ↔ ¬((x+y)%2=1) := by omega
  exact ⟨decide ((x+y)%2=1), rfl, rfl, by simp only [stripes, a1, decide_not], by simp only [stripes, a2, decide_not],
    by simp only [stripes, a3, decide_not], by simp only [stripes, a4, decide_not]⟩

/-- the four sides may lose up to two of their number -/
theorem two_sides : ∀ a k1 k2 k3 k4 : Bool, k1.toNat+k2.toNat+k3.toNat+k4.toNat ≤ 2 →
    bal6 (xor (!a) k1) (xor (!a) k2) (xor (!a) k3) (xor (!a) k4) a a = true := by decide

theorem stripes_clear (i : ℕ) : Clear2 (stripes i) := by
  intro x y z h1 h2 α β
  obtain ⟨a, e1, e2, e3, e4, e5, e6⟩ := stripes_line i x y z
  unfold bal
  simp only [e1, e2, e3, e4, e5, e6, h1, h2, decide_false, Bool.false_and, Bool.or_false, Bool.xor_false]
  apply two_sides
  by_cases c1 : x-1 = 0 <;> by_cases c2 : x+1 = 0 <;> by_cases c3 : x = 0 <;> by_cases d1 : y-1 = 0 <;>
    by_cases d2 : y+1 = 0 <;> by_cases d3 : y = 0 <;> by_cases d4 : y-1 = 1 <;> by_cases d5 : y+1 = 1 <;>
    by_cases d6 : y = 1 <;> first | (exfalso; omega) | (simp [c1, c2, c3, d1, d2, d3, d4, d5, d6]; try (cases α <;> cases β <;> decide))

theorem sheets_line (i : ℕ) (y : ℤ) : AxisLine (sheets i) 0 y := by
  intro z
  have a3 : ((y-1)%2=1) ↔ ¬(y%2=1) := by omega
  have a4 : ((y+1)%2=1) ↔ ¬(y%2=1) := by omega
  refine ⟨!decide (y%2=1), ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [sheets, a3, a4, decide_not] <;>
    cases decide (y%2=1) <;> decide

/-- an inert cell keeps its balance if the flipped neighbours have opposite colours or are only one -/
theorem inert_ok : ∀ p : Bool, ∀ a b c d e f : Bool, decide (
    (a && b) = false ∧ (a && c) = false ∧ (a && d) = false ∧ (b && c) = false ∧ (b && d) = false ∧ (c && d) = false ∧
      (e && f) = false ∧ (b && e) = false ∧ (b && f) = false ∧ (c && e) = false ∧ (d && f) = false ∧ (c && f) = false ∧ (d && e) = false) = true →
    bal6 (xor (!p) a) (xor p b) (xor (!p) c) (xor (!p) d) (xor p e) (xor p f) = true ∧
    bal6 (xor p b) (xor (!p) a) (xor (!p) c) (xor (!p) d) (xor p e) (xor p f) = true := by decide

theorem sheets_clear (i : ℕ) : Clear (sheets i) := by
  intro x y z h α β
  have b1 : ((y-1)%2=1) ↔ ¬(y%2=1) := by omega
  have b2 : ((y+1)%2=1) ↔ ¬(y%2=1) := by omega
  rcases (by omega : (x%3=0 ∧ ¬(x-1)%3=0 ∧ ¬(x+1)%3=0) ∨ (¬x%3=0 ∧ (x-1)%3=0 ∧ ¬(x+1)%3=0) ∨
      (¬x%3=0 ∧ ¬(x-1)%3=0 ∧ (x+1)%3=0)) with ⟨m, m1, m2⟩ | ⟨m, m1, m2⟩ | ⟨m, m1, m2⟩
  · unfold bal
    have z0 : ¬(x = 0 ∧ y = 0) := h
    have w1 : ¬(x-1 = 0 ∧ y = 0) := by omega
    have w2 : ¬(x+1 = 0 ∧ y = 0) := by omega
    have w3 : ¬(x-1 = 1 ∧ y = 0 ∧ z = 1) := by omega
    have w4 : ¬(x+1 = 1 ∧ y = 0 ∧ z = 1) := by omega
    have w5 : ∀ b c : ℤ, ¬(x = 1 ∧ b = 0 ∧ c = 1) := by intro b c; omega
    simp only [sheets, m, m1, m2, b1, b2, z0, w1, w2, w3, w4, w5, decide_not, decide_true, decide_false, Bool.true_xor,
      Bool.false_xor, Bool.not_not, Bool.false_and, Bool.or_false, Bool.xor_false]
    have q := two_sides (!decide (y%2=1)) false false (decide (x = 0 ∧ y-1 = 0) && α) (decide (x = 0 ∧ y+1 = 0) && α)
      (by cases α <;> cases decide (x = 0 ∧ y-1 = 0) <;> cases decide (x = 0 ∧ y+1 = 0) <;> decide)
    simpa only [Bool.not_not, Bool.xor_false] using q
  all_goals
    unfold bal
    simp only [sheets, m, m1, m2, b1, b2, decide_not, decide_true, decide_false, Bool.true_xor, Bool.false_xor, Bool.not_not]
  · refine (inert_ok _ _ _ _ _ _ _ ?_).1
    cases α <;> cases β <;> simp <;> omega
  · refine (inert_ok _ _ _ _ _ _ _ ?_).2
    cases α <;> cases β <;> simp <;> omega

/-- Both theorems apply: the stripes, and stripes in sheets between inert layers. -/
theorem stripes_source {X} (hX : Rule X)
    (h0 : ∀ x y z, X 0 x y z = field stripes (fun _ a b c => decide (a = 0 ∧ b = 0 ∧ c = 1)) 0 x y z)
    (h1 : ∀ x y z, X 1 x y z =
      field stripes (fun _ a b c => decide ((a = 0 ∧ b = 0 ∧ c = 2) ∨ (a = 0 ∧ b = 1 ∧ c = 1))) 1 x y z) :
    ∀ t j : ℕ, 6*j+5 ≤ t → X t 0 0 (6*j+5-t) ≠ ti (bg stripes t 0 0 (6*j+5-t)) :=
  (signal_and_error_grow (fun i => stripes_line i 0 0) (fun i => stripes_line i 0 1) stripes_clear hX h0 h1).2.2

theorem sheets_source {X} (hX : Rule X)
    (h0 : ∀ x y z, X 0 x y z = field sheets (fun _ a b c => decide (a = 0 ∧ b = 0 ∧ (c = 1 ∨ c = -1))) 0 x y z)
    (h1 : ∀ x y z, X 1 x y z =
      field sheets (fun _ a b c => decide ((a = 0 ∧ b = 0 ∧ (c = 2 ∨ c = -2)) ∨ (a = 1 ∧ b = 0 ∧ c = 1))) 1 x y z) :
    ∀ t j : ℕ, 4*j ≤ t+1 → X t 0 0 (4*j-(t+1)) ≠ ti (bg sheets t 0 0 (4*j-(t+1))) :=
  (inert_pair_grows (fun i => sheets_line i 0) sheets_clear hX h0 h1).2.2

end Freeze
#print axioms Freeze.inert_pair_grows
#print axioms Freeze.balanced_background
#print axioms Freeze.signal_and_error_grow
#print axioms Freeze.stripes_source
#print axioms Freeze.sheets_source
