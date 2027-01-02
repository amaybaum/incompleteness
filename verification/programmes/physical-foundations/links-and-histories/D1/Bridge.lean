import Rigid
import Full
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
/-! The bridge between `Full.full` (17/8 fixes the table after one contact) and `Rigid.all_plans` (any plan, any number of bodies).
Every premise is a statement about counts of plans. No amplitude, no matrix, no table shape is assumed for linked bodies. -/
open Finset Function
namespace Bridge
open Rigid
variable {n : ℕ}
/-- surely yes (false) or surely no (true) along the asked axis -/
def pole (b : Bool) : Bool → ℝ := cond b (v 0 1) (v 1 0)
/-- everybody surely yes -/
def o : Dirs n := fun _ => v 1 0
def E (i j : Fin n) : Finset (Fin n) := (univ.erase i).erase j
/-- the bodies i, j in given starts (or questions), all others surely yes -/
def pair (i j : Fin n) (p r : Bool → ℝ) : Dirs n := update (update o i p) j r
/-- bystanders: each one counts for itself -/
def R (i j : Fin n) (s a : Dirs n) : ℝ := ∏ k ∈ E i j, (s k false * a k false + s k true * a k true)

/-- **Ordinary rules, all on counts** (`ch w s a` as in `Rigid.World`). Only `used` speaks of two contacts; none speaks of a used body in later plans. -/
structure Rules (c d : ℝ) (n : ℕ) (ch : List (Act n) → Dirs n → Dirs n → ℝ) : Prop where
  pos : ∀ w s a, 0 ≤ ch w s a
  none : ∀ s a, ch [] s a = ∏ k, (s k false * a k false + s k true * a k true) ^ 2
  mix : ∀ w s a i p q, ch w (update s i (v p q)) a = p^2 * ch w (update s i (v 1 0)) a + q^2 * ch w (update s i (v 0 1)) a
      + p*q/2 * (ch w (update s i (v 1 1)) a - ch w (update s i (v 1 (-1))) a)
  ask : ∀ w s, ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, ch w s a = MvPolynomial.eval (fun q => a q.1 q.2) P
  turn : ∀ i w s a, ch (.turn i :: w) s a = ch w (update s i (rot c d (s i))) a
  /-- questions after one contact are fixed by two averages too -/
  quest : ∀ i j h s a k p q, ch [.con i j h] s (update a k (v p q)) = p^2 * ch [.con i j h] s (update a k (v 1 0))
      + q^2 * ch [.con i j h] s (update a k (v 0 1)) + p*q/2 * (ch [.con i j h] s (update a k (v 1 1)) - ch [.con i j h] s (update a k (v 1 (-1))))
  /-- bodies that don't take part are independent -/
  apart : ∀ i j h s a, ch [.con i j h] s a = ch [.con i j h] (pair i j (s i) (s j)) (pair i j (a i) (a j)) * R i j s a ^ 2
  /-- one law for all pairs -/
  one : ∀ i j h i' j' h' p r y g, ch [.con i j h] (pair i j p r) (pair i j y g) = ch [.con i' j' h'] (pair i' j' p r) (pair i' j' y g)
  /-- bookkeeping: asking the body along the axis after the contact is as good as asking it before -/
  axis : ∀ i j h s a b, a i = pole b → ch [.con i j h] s a = (s i b)^2 * ch [.con i j h] (update s i (pole b)) a
  /-- bookkeeping: if the body is sure along the axis, it stays as it is (any question to it), and the device's answer along the axis is the one it would have given, or the opposite one -/
  point : ∀ i j h s a b e, s i = pole b → a j = pole e → ch [.con i j h] s a = ch [] s (update a j (pole (xor b e)))
  /-- a reading (device sure before, looked at after) leaves no trace of the body's cross count -/
  wipe : ∀ i j h s a b e, s j = pole b → a j = pole e → ch [.con i j h] (update s i (v 1 1)) a = ch [.con i j h] (update s i (v 1 (-1))) a
  /-- if asking a fresh device j through a fresh body k counts, for all starts, like a weighted list of direct questions, it does so for a used device -/
  used : ∀ i j k (h : i ≠ j) (g : k ≠ j), i ≠ k → ∀ (P Q G : Bool → ℝ) (e : Fin 3 → Bool → ℝ) (m : Fin 3 → ℝ),
      (∀ s a, s k = P → a k = Q → a j = G →
        ch [.con k j g] s a = ∑ l, m l * ch [] (update s k (v 1 0)) (update (update a k (v 1 0)) j (e l))) →
      ∀ s a, s k = P → a k = Q → a j = G →
        ch [.con i j h, .con k j g] s a = ∑ l, m l * ch [.con i j h] (update s k (v 1 0)) (update (update a k (v 1 0)) j (e l))

/-- **P5 on counts.** If after one contact all final questions count as for fresh, separate bodies (so each of them never gives one of the answers of some question), then the couple counts like these fresh bodies in every later plan, bystanders included. -/
def P5 (ch : List (Act n) → Dirs n → Dirs n → ℝ) : Prop :=
  ∀ i j h s s', (∀ a, ch [.con i j h] s a = ch [] s' a) → ∀ w a, ch (.con i j h :: w) s a = ch w s' a

/-! ### products -/
theorem split {i j : Fin n} (h : i ≠ j) (f : Fin n → ℝ) : ∏ k, f k = f i * (f j * ∏ k ∈ E i j, f k) := by
  rw [← mul_prod_erase univ f (mem_univ i), ← mul_prod_erase (univ.erase i) f (mem_erase.2 ⟨h.symm, mem_univ j⟩)]; rfl
theorem off {i j k : Fin n} (h : k ∈ E i j) : k ≠ i ∧ k ≠ j := ⟨ne_of_mem_erase (mem_of_mem_erase h), ne_of_mem_erase h⟩
theorem R_congr {i j : Fin n} {s a s' a' : Dirs n} (h : ∀ k, k ≠ i → k ≠ j → s k = s' k ∧ a k = a' k) : R i j s a = R i j s' a' :=
  prod_congr rfl fun k hk => by rw [(h k (off hk).1 (off hk).2).1, (h k (off hk).1 (off hk).2).2]
theorem pair_i {i j : Fin n} (h : i ≠ j) (p r) : pair i j p r i = p := by simp [pair, update_of_ne h]
theorem pair_j (i j : Fin n) (p r) : pair i j p r j = r := by simp [pair]
theorem pair_o {i j k : Fin n} (p r) (a : k ≠ i) (b : k ≠ j) : pair i j p r k = v 1 0 := by simp [pair, o, a, b]
theorem R_pair (i j : Fin n) (p r y g) : R i j (pair i j p r) (pair i j y g) = 1 :=
  prod_eq_one fun k hk => by rw [pair_o _ _ (off hk).1 (off hk).2, pair_o _ _ (off hk).1 (off hk).2]; simp [v]
theorem none_eq {c d : ℝ} {ch} (W : Rules c d n ch) {i j : Fin n} (h : i ≠ j) (s a) :
    ch [] s a = (s i false * a i false + s i true * a i true)^2 * (s j false * a j false + s j true * a j true)^2 * R i j s a ^ 2 := by
  rw [W.none, split h, R, prod_pow]; ring

/-! ### the shape of the table after one contact, from the rules -/
/-- a quantity that is never negative and has no square term has no mixed term -/
theorem noterm {U V : ℝ} (h : ∀ y : ℝ, 0 ≤ y^2*U + y*V) : V = 0 := first_order V U 0 fun y => by have := h y; linarith
theorem shape0 (T : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ) (pos : ∀ p q r t y z g h, 0 ≤ T p q r t y z g h)
    (M1 : ∀ p q r t y z g h, T p q r t y z g h = p^2 * T 1 0 r t y z g h + q^2 * T 0 1 r t y z g h + p*q/2 * (T 1 1 r t y z g h - T 1 (-1) r t y z g h))
    (M2 : ∀ p q r t y z g h, T p q r t y z g h = r^2 * T p q 1 0 y z g h + t^2 * T p q 0 1 y z g h + r*t/2 * (T p q 1 1 y z g h - T p q 1 (-1) y z g h))
    (M3 : ∀ p q r t y z g h, T p q r t y z g h = y^2 * T p q r t 1 0 g h + z^2 * T p q r t 0 1 g h + y*z/2 * (T p q r t 1 1 g h - T p q r t 1 (-1) g h))
    (M4 : ∀ p q r t y z g h, T p q r t y z g h = g^2 * T p q r t y z 1 0 + h^2 * T p q r t y z 0 1 + g*h/2 * (T p q r t y z 1 1 - T p q r t y z 1 (-1)))
    (A0 : ∀ p q r t g h, T p q r t 1 0 g h = p^2 * T 1 0 r t 1 0 g h) (A1 : ∀ p q r t g h, T p q r t 0 1 g h = q^2 * T 0 1 r t 0 1 g h)
    (P0 : ∀ r t, T 1 0 r t 1 0 1 0 = r^2) (P1 : ∀ r t, T 1 0 r t 1 0 0 1 = t^2) (P2 : ∀ r t, T 0 1 r t 0 1 1 0 = t^2) (P3 : ∀ r t, T 0 1 r t 0 1 0 1 = r^2)
    (W0 : ∀ y z, T 1 1 1 0 y z 1 0 = T 1 (-1) 1 0 y z 1 0) (W1 : ∀ y z, T 1 1 1 0 y z 0 1 = T 1 (-1) 1 0 y z 0 1)
    (W2 : ∀ y z, T 1 1 0 1 y z 1 0 = T 1 (-1) 0 1 y z 1 0) (W3 : ∀ y z, T 1 1 0 1 y z 0 1 = T 1 (-1) 0 1 y z 0 1) :
    ∃ p' q' a b k α β : ℝ, ∀ p q r t y z g h, T p q r t y z g h = 1/4 * Full.B p' q' a b k α β (p^2+q^2) (p^2-q^2) (2*p*q)
      (r^2+t^2) (r^2-t^2) (2*r*t) (y^2+z^2) (y^2-z^2) (2*y*z) (g^2+h^2) (g^2-h^2) (2*g*h) := by
  have F : ∀ r t y z g h, T 1 0 r t y z g h = y^2 * T 1 0 r t 1 0 g h := fun r t y z g h => by
    have e : ∀ y z, T 1 0 r t y z g h = y^2 * T 1 0 r t 1 0 g h + y*z/2 * (T 1 0 r t 1 1 g h - T 1 0 r t 1 (-1) g h) := fun y z => by
      rw [M3, A1]; ring
    have := noterm (U := T 1 0 r t 1 0 g h) (V := (T 1 0 r t 1 1 g h - T 1 0 r t 1 (-1) g h)/2) fun y => by
      have := pos 1 0 r t y 1 g h; rw [e] at this; linarith
    rw [e]; linear_combination (y*z) * this
  have F' : ∀ r t y z g h, T 0 1 r t y z g h = z^2 * T 0 1 r t 0 1 g h := fun r t y z g h => by
    have e : ∀ y z, T 0 1 r t y z g h = z^2 * T 0 1 r t 0 1 g h + y*z/2 * (T 0 1 r t 1 1 g h - T 0 1 r t 1 (-1) g h) := fun y z => by
      rw [M3, A0]; ring
    have := noterm (U := T 0 1 r t 0 1 g h) (V := (T 0 1 r t 1 1 g h - T 0 1 r t 1 (-1) g h)/2) fun z => by
      have := pos 0 1 r t 1 z g h; rw [e] at this; linarith
    rw [e]; linear_combination (y*z) * this
  have L0 : T 1 0 1 0 1 0 1 1 - T 1 0 1 0 1 0 1 (-1) = 0 := by
    have := noterm (U := 1) (V := (T 1 0 1 0 1 0 1 1 - T 1 0 1 0 1 0 1 (-1))/2) fun g => by
      have := pos 1 0 1 0 1 0 g 1; rw [M4, P0, P1] at this; linarith
    linarith
  have L1 : T 1 0 0 1 1 0 1 1 - T 1 0 0 1 1 0 1 (-1) = 0 := by
    have := noterm (U := 1) (V := (T 1 0 0 1 1 0 1 1 - T 1 0 0 1 1 0 1 (-1))/2) fun g => by
      have := pos 1 0 0 1 1 0 1 g; rw [M4, P0, P1] at this; linarith
    linarith
  have L2 : T 0 1 1 0 0 1 1 1 - T 0 1 1 0 0 1 1 (-1) = 0 := by
    have := noterm (U := 1) (V := (T 0 1 1 0 0 1 1 1 - T 0 1 1 0 0 1 1 (-1))/2) fun g => by
      have := pos 0 1 1 0 0 1 1 g; rw [M4, P2, P3] at this; linarith
    linarith
  have L3 : T 0 1 0 1 0 1 1 1 - T 0 1 0 1 0 1 1 (-1) = 0 := by
    have := noterm (U := 1) (V := (T 0 1 0 1 0 1 1 1 - T 0 1 0 1 0 1 1 (-1))/2) fun g => by
      have := pos 0 1 0 1 0 1 g 1; rw [M4, P2, P3] at this; linarith
    linarith
  let f := (T 1 0 1 1 1 0 1 1 - T 1 0 1 1 1 0 1 (-1) - T 1 0 1 (-1) 1 0 1 1 + T 1 0 1 (-1) 1 0 1 (-1))/4
  let f' := (T 0 1 1 1 0 1 1 1 - T 0 1 1 1 0 1 1 (-1) - T 0 1 1 (-1) 0 1 1 1 + T 0 1 1 (-1) 0 1 1 (-1))/4
  have G : ∀ r t g h, T 1 0 r t 1 0 g h = g^2*r^2 + h^2*t^2 + r*t*g*h*f := fun r t g h => by
    rw [M4, P0, P1, M2 1 0 r t 1 0 1 1, M2 1 0 r t 1 0 1 (-1)]; simp only [f]; linear_combination (g*h/2*r^2)*L0 + (g*h/2*t^2)*L1
  have G' : ∀ r t g h, T 0 1 r t 0 1 g h = g^2*t^2 + h^2*r^2 + r*t*g*h*f' := fun r t g h => by
    rw [M4, P2, P3, M2 0 1 r t 0 1 1 1, M2 0 1 r t 0 1 1 (-1)]; simp only [f']; linear_combination (g*h/2*r^2)*L2 + (g*h/2*t^2)*L3
  let Y : ℝ → ℝ → ℝ → ℝ → ℝ := fun r t g h => (T 1 1 r t 1 1 g h - T 1 1 r t 1 (-1) g h - T 1 (-1) r t 1 1 g h + T 1 (-1) r t 1 (-1) g h)/4
  have X : ∀ r t y z g h, (T 1 1 r t y z g h - T 1 (-1) r t y z g h)/2 = y*z*Y r t g h := fun r t y z g h => by
    rw [M3 1 1 r t y z, M3 1 (-1) r t y z, A0 1 1, A0 1 (-1), A1 1 1, A1 1 (-1)]; simp only [Y]; ring
  have y1 : Y 1 0 1 0 = 0 := by simp only [Y]; rw [W0, W0]; ring
  have y2 : Y 1 0 0 1 = 0 := by simp only [Y]; rw [W1, W1]; ring
  have y3 : Y 0 1 1 0 = 0 := by simp only [Y]; rw [W2, W2]; ring
  have y4 : Y 0 1 0 1 = 0 := by simp only [Y]; rw [W3, W3]; ring
  have Yr : ∀ r t g h, Y r t g h = r^2 * Y 1 0 g h + t^2 * Y 0 1 g h + r*t/2*(Y 1 1 g h - Y 1 (-1) g h) := fun r t g h => by
    simp only [Y]; rw [M2 1 1 r t 1 1, M2 1 1 r t 1 (-1), M2 1 (-1) r t 1 1, M2 1 (-1) r t 1 (-1)]; ring
  have Yg : ∀ r t g h, Y r t g h = g^2 * Y r t 1 0 + h^2 * Y r t 0 1 + g*h/2*(Y r t 1 1 - Y r t 1 (-1)) := fun r t g h => by
    simp only [Y]; rw [M4 1 1 r t 1 1, M4 1 1 r t 1 (-1), M4 1 (-1) r t 1 1, M4 1 (-1) r t 1 (-1)]; ring
  let A := (Y 1 1 1 0 - Y 1 (-1) 1 0)/2
  let B := (Y 1 1 0 1 - Y 1 (-1) 0 1)/2
  let K := (Y 1 1 1 1 - Y 1 (-1) 1 1 - Y 1 1 1 (-1) + Y 1 (-1) 1 (-1))/4
  let E' := (Y 1 0 1 1 - Y 1 0 1 (-1))/2
  let D' := (Y 0 1 1 1 - Y 0 1 1 (-1))/2
  have Yy : ∀ r t g h, Y r t g h = r*t*(g^2*A + h^2*B + g*h*K) + g*h*(r^2*E' + t^2*D') := fun r t g h => by
    rw [Yr, Yg 1 0 g h, Yg 0 1 g h, Yg 1 1 g h, Yg 1 (-1) g h, y1, y2, y3, y4]; simp only [A, B, K, E', D']; ring
  refine ⟨(f+f')/4, (f-f')/4, (E'+D')/4, (E'-D')/4, K/4, (A+B)/4, (A-B)/4, fun p q r t y z g h => ?_⟩
  have x := X r t y z g h; rw [Yy] at x
  rw [M1, F, F', G, G']; simp only [Full.B]; linear_combination (p*q) * x
/-- the letters of a direction -/
abbrev l0 (u : Bool → ℝ) := (u false)^2 + (u true)^2
abbrev l1 (u : Bool → ℝ) := (u false)^2 - (u true)^2
abbrev l2 (u : Bool → ℝ) := 2 * u false * u true
/-- the table after one contact, for all starts and questions, with bystanders -/
def Table (ch : List (Act n) → Dirs n → Dirs n → ℝ) (p q a b k α β : ℝ) : Prop := ∀ i j h s x, ch [.con i j h] s x =
  1/4 * Full.B p q a b k α β (l0 (s i)) (l1 (s i)) (l2 (s i)) (l0 (s j)) (l1 (s j)) (l2 (s j)) (l0 (x i)) (l1 (x i)) (l2 (x i)) (l0 (x j)) (l1 (x j)) (l2 (x j)) * R i j s x ^ 2
theorem shape {c d : ℝ} {ch} (W : Rules c d n ch) {i j : Fin n} (h : i ≠ j) : ∃ p q a b k α β : ℝ, Table ch p q a b k α β := by
  have ui : ∀ p r p', update (pair i j p r) i p' = pair i j p' r := fun p r p' => by simp [pair, update_comm h]
  have uj : ∀ p r r', update (pair i j p r) j r' = pair i j p r' := fun p r r' => by simp [pair]
  have N : ∀ p r y g, ch [] (pair i j p r) (pair i j y g) = (p false * y false + p true * y true)^2 * (r false * g false + r true * g true)^2 := fun p r y g => by
    rw [none_eq W h, R_pair, pair_i h, pair_i h, pair_j, pair_j]; ring
  have pt : ∀ b e r y, ch [.con i j h] (pair i j (pole b) r) (pair i j y (pole e)) = (pole b false * y false + pole b true * y true)^2 * (r (xor b e))^2 := fun b e r y => by
    rw [W.point i j h _ _ b e (pair_i h _ _) (pair_j _ _ _ _), uj, N]; cases b <;> cases e <;> simp [pole, v]
  have wp : ∀ b e y, ch [.con i j h] (pair i j (v 1 1) (pole b)) (pair i j y (pole e)) = ch [.con i j h] (pair i j (v 1 (-1)) (pole b)) (pair i j y (pole e)) := fun b e y => by
    have := W.wipe i j h (pair i j (v 1 1) (pole b)) (pair i j y (pole e)) b e (pair_j _ _ _ _) (pair_j _ _ _ _); rwa [ui, ui] at this
  have ax : ∀ b p r g, ch [.con i j h] (pair i j p r) (pair i j (pole b) g) = (p b)^2 * ch [.con i j h] (pair i j (pole b) r) (pair i j (pole b) g) := fun b p r g => by
    rw [W.axis i j h _ _ b (pair_i h _ _), ui, pair_i h]
  obtain ⟨p, q, a, b, k, α, β, e⟩ := shape0 (fun p q r t y z g h' => ch [.con i j h] (pair i j (v p q) (v r t)) (pair i j (v y z) (v g h')))
    (fun _ _ _ _ _ _ _ _ => W.pos _ _ _)
    (fun p q r t y z g h' => by have := W.mix [.con i j h] (pair i j (v p q) (v r t)) (pair i j (v y z) (v g h')) i p q; simpa only [ui] using this)
    (fun p q r t y z g h' => by have := W.mix [.con i j h] (pair i j (v p q) (v r t)) (pair i j (v y z) (v g h')) j r t; simpa only [uj] using this)
    (fun p q r t y z g h' => by have := W.quest i j h (pair i j (v p q) (v r t)) (pair i j (v y z) (v g h')) i y z; simpa only [ui] using this)
    (fun p q r t y z g h' => by have := W.quest i j h (pair i j (v p q) (v r t)) (pair i j (v y z) (v g h')) j g h'; simpa only [uj] using this)
    (fun p q r t g h' => ax false _ _ _) (fun p q r t g h' => ax true _ _ _)
    (fun r t => by simpa [pole, v] using pt false false (v r t) (v 1 0)) (fun r t => by simpa [pole, v] using pt false true (v r t) (v 1 0))
    (fun r t => by simpa [pole, v] using pt true false (v r t) (v 0 1)) (fun r t => by simpa [pole, v] using pt true true (v r t) (v 0 1))
    (fun y z => wp false false _) (fun y z => wp false true _) (fun y z => wp true false _) (fun y z => wp true true _)
  refine ⟨p, q, a, b, k, α, β, fun i' j' h' s x => ?_⟩
  have := e (s i' false) (s i' true) (s j' false) (s j' true) (x i' false) (x i' true) (x j' false) (x j' true)
  simp only [v_eta] at this
  rw [W.apart, W.one i' j' h' i j h, this]
/-! ### the uncopied test, as counts of plans -/
/-- three bodies i, j, k in given starts (or questions), all others surely yes -/
def tst (i j k : Fin n) (x y z : Bool → ℝ) : Dirs n := update (update (update o i x) j y) k z
/-- a question and its opposite, as half-angle pairs -/
def op (r s : ℝ) (b : Bool) : Bool → ℝ := cond b (v (-s) r) (v r s)
def sg (b : Bool) : ℝ := cond b (-1) 1
/-- E(θ, Z): body i at -60° from the axis, device j blank; average of (answer of i) times (answer of j along the axis) -/
noncomputable def EZ (ch : List (Act n) → Dirs n → Dirs n → ℝ) (i j k : Fin n) (h : i ≠ j) (r s : ℝ) : ℝ := ∑ b, ∑ e, sg b * sg e *
  ch [.con i j h] (tst i j k (v r (-1/2)) (v 1 0) (v 1 0)) (tst i j k (op r s b) (pole e) (v 1 0))
/-- E(θ, H): the used device j meets a fresh body k (start and question at -60°); answer of i times answer of k, device not asked (sum over x) -/
noncomputable def EH (ch : List (Act n) → Dirs n → Dirs n → ℝ) (i j k : Fin n) (h : i ≠ j) (g : k ≠ j) (r s : ℝ) : ℝ := ∑ b, ∑ e, ∑ x, sg b * sg e *
  ch [.con i j h, .con k j g] (tst i j k (v r (-1/2)) (v 1 0) (v r (-1/2))) (tst i j k (op r s b) (pole x) (op r (-1/2) e))
/-- the uncopied value, from the four averages: E(0°,Z) + E(120°,Z) + E(0°,H) - E(120°,H) -/
noncomputable def uncopied (ch : List (Act n) → Dirs n → Dirs n → ℝ) (i j k : Fin n) (h : i ≠ j) (g : k ≠ j) (r : ℝ) : ℝ :=
  EZ ch i j k h r (-1/2) + EZ ch i j k h r (1/2) + EH ch i j k h g r (-1/2) - EH ch i j k h g r (1/2)
theorem tst_i {i j k : Fin n} (h : i ≠ j) (ik : i ≠ k) (x y z) : tst i j k x y z i = x := by simp [tst, h, ik]
theorem tst_j {i j k : Fin n} (g : k ≠ j) (x y z) : tst i j k x y z j = y := by simp [tst, g.symm]
theorem tst_k (i j k : Fin n) (x y z) : tst i j k x y z k = z := by simp [tst]
theorem tst_up (i j k : Fin n) (x y z z') : update (tst i j k x y z) k z' = tst i j k x y z' := by simp [tst]
theorem R_tst (i j k : Fin n) (x y x' y') : R i j (tst i j k x y (v 1 0)) (tst i j k x' y' (v 1 0)) = 1 := by
  refine prod_eq_one fun l hl => ?_
  have e : ∀ x y : Bool → ℝ, tst i j k x y (v 1 0) l = v 1 0 := fun x y => by
    by_cases lk : l = k
    · subst lk; simp [tst]
    · simp [tst, lk, (off hl).1, (off hl).2, o]
  rw [e, e]; simp [v]
set_option maxRecDepth 4000 in
/-- the second contact as a question on the used device -/
theorem second {c d : ℝ} {ch} (W : Rules c d n ch) {p q a b k' α β : ℝ} (T : Table ch p q a b k' α β) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k) (s x) :
    ch [.con i j h, .con k j g] s x = 1/4 * Full.B p q a b k' α β (l0 (s i)) (l1 (s i)) (l2 (s i)) (l0 (s j)) (l1 (s j)) (l2 (s j)) (l0 (x i)) (l1 (x i)) (l2 (x i))
      (1/2 * Full.B p q a b k' α β (l0 (s k)) (l1 (s k)) (l2 (s k)) 1 0 0 (l0 (x k)) (l1 (x k)) (l2 (x k)) (l0 (x j)) (l1 (x j)) (l2 (x j)))
      (1/2 * Full.B p q a b k' α β (l0 (s k)) (l1 (s k)) (l2 (s k)) 0 1 0 (l0 (x k)) (l1 (x k)) (l2 (x k)) (l0 (x j)) (l1 (x j)) (l2 (x j)))
      (1/2 * Full.B p q a b k' α β (l0 (s k)) (l1 (s k)) (l2 (s k)) 0 0 1 (l0 (x k)) (l1 (x k)) (l2 (x k)) (l0 (x j)) (l1 (x j)) (l2 (x j)))
      * R i j (update s k (v 1 0)) (update x k (v 1 0)) ^ 2 := by
  let F := fun d0 d1 d2 => 1/2 * Full.B p q a b k' α β (l0 (s k)) (l1 (s k)) (l2 (s k)) d0 d1 d2 (l0 (x k)) (l1 (x k)) (l2 (x k)) (l0 (x j)) (l1 (x j)) (l2 (x j))
  have := W.used i j k h g ik (s k) (x k) (x j) ![v 1 0, v 0 1, v 1 1] ![(F 1 0 0 - F 0 0 1 + F 0 1 0)/2, (F 1 0 0 - F 0 0 1 - F 0 1 0)/2, F 0 0 1/2]
    (fun s' a' e1 e2 e3 => by
      have r : ∀ u, R k j (update s' k (v 1 0)) (update (update a' k (v 1 0)) j u) = R k j s' a' := fun u => R_congr fun l l1 l2 => by simp [l1, l2]
      rw [T, e1, e2, e3, Fin.sum_univ_three]
      simp only [none_eq W g, r, update_self, update_of_ne g, update_of_ne g.symm, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons, F, Full.B, v, cond_true, cond_false]
      ring) s x rfl rfl rfl
  have r : ∀ u, R i j (update s k (v 1 0)) (update (update x k (v 1 0)) j u) = R i j (update s k (v 1 0)) (update x k (v 1 0)) := fun u =>
    R_congr fun l l1 l2 => by simp [l2]
  rw [this, Fin.sum_univ_three]
  simp only [T i j h, r, update_self, update_of_ne h, update_of_ne g.symm, update_of_ne ik, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  simp only [F, l0, l1, l2, v, cond_true, cond_false]
  simp only [Full.B]; ring
/-- the value counted is the value `Full.S` of the table -/
theorem counted {c d : ℝ} {ch} (W : Rules c d n ch) {p q a b k' α β r : ℝ} (T : Table ch p q a b k' α β) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k)
    (hr : r^2 = 3/4) : uncopied ch i j k h g r = Full.S p q a b k' α β r := by
  have e1 : l0 (v r (-1/2)) = 1 ∧ l1 (v r (-1/2)) = 1/2 ∧ l2 (v r (-1/2)) = -r := by simp only [l0, l1, l2, v, cond_true, cond_false, hr]; refine ⟨by norm_num, by norm_num, by ring⟩
  have e2 : l0 (v r (1/2)) = 1 ∧ l1 (v r (1/2)) = 1/2 ∧ l2 (v r (1/2)) = r := by simp only [l0, l1, l2, v, cond_true, cond_false, hr]; refine ⟨by norm_num, by norm_num, by ring⟩
  have e3 : l0 (v (-(1/2)) r) = 1 ∧ l1 (v (-(1/2)) r) = -1/2 ∧ l2 (v (-(1/2)) r) = -r := by simp only [l0, l1, l2, v, cond_true, cond_false, hr]; refine ⟨by norm_num, by norm_num, by ring⟩
  have e4 : l0 (v (-(-1/2)) r) = 1 ∧ l1 (v (-(-1/2)) r) = -1/2 ∧ l2 (v (-(-1/2)) r) = r := by simp only [l0, l1, l2, v, cond_true, cond_false, hr]; refine ⟨by norm_num, by norm_num, by ring⟩
  have e5 : l0 (v 1 0) = 1 ∧ l1 (v 1 0) = 1 ∧ l2 (v 1 0) = 0 := by simp [l0, l1, l2, v]
  have e6 : l0 (v 0 1) = 1 ∧ l1 (v 0 1) = -1 ∧ l2 (v 0 1) = 0 := by simp [l0, l1, l2, v]
  simp only [uncopied, EZ, EH, second W T h g ik, T i j h, tst_up, tst_i h ik, tst_j g, tst_k, R_tst, Fintype.sum_bool, op, sg, pole, cond_true, cond_false, e1, e2, e3, e4, e5, e6]
  simp only [Full.S, Full.H, Full.B]; ring

/-! ### from the table and P5 to every plan -/
theorem positive {c d : ℝ} {ch} (W : Rules c d n ch) {p q a b k α β : ℝ} (T : Table ch p q a b k α β) {i j : Fin n} (h : i ≠ j) : Full.Pos p q a b k α β := by
  intro z x w y c' s g h' h1 h2 h3 h4
  obtain ⟨m1, p1, q1, n1, e1, f1, g1⟩ := Full.half h1; obtain ⟨m2, p2, q2, n2, e2, f2, g2⟩ := Full.half h2
  obtain ⟨m3, p3, q3, n3, e3, f3, g3⟩ := Full.half h3; obtain ⟨m4, p4, q4, n4, e4, f4, g4⟩ := Full.half h4
  have := W.pos [.con i j h] (pair i j (v p1 q1) (v p2 q2)) (pair i j (v p3 q3) (v p4 q4))
  rw [T, R_pair] at this
  simp only [pair_i h, pair_j, l0, l1, l2, v, cond_true, cond_false, ← e1, ← f1, ← g1, ← e2, ← f2, ← g2, ← e3, ← f3, ← g3, ← e4, ← f4, ← g4] at this
  have k : m1*m2*m3*m4 * Full.B p q a b k α β 1 z x 1 w y 1 c' s 1 g h'
      = Full.B p q a b k α β m1 (m1*z) (m1*x) m2 (m2*w) (m2*y) m3 (m3*c') (m3*s) m4 (m4*g) (m4*h') := by simp only [Full.B]; ring
  exact nonneg_of_mul_nonneg_right (by rw [k]; linarith) (by positivity : 0 < m1*m2*m3*m4)
theorem sure_yes {c d α : ℝ} {ch} (W : Rules c d n ch) (T : Table ch 1 0 α 0 0 α 0) (P : P5 ch) (i j h w s a) (e : s i = v 1 0) :
    ch (.con i j h :: w) s a = ch w s a := by
  refine P i j h s s (fun x => ?_) w a
  rw [T, none_eq W h, e]; simp only [Full.B, l0, l1, l2, v, cond_true, cond_false]; ring
theorem sure_no {c d α : ℝ} {ch} (W : Rules c d n ch) (T : Table ch 1 0 α 0 0 α 0) (P : P5 ch) (i j h w s a) (m : ℝ) (e : s i = v 0 m) :
    ch (.con i j h :: w) s a = ch w (update s j (v (s j true) (s j false))) a := by
  refine P i j h s _ (fun x => ?_) w a
  have r : R i j (update s j (v (s j true) (s j false))) x = R i j s x := R_congr fun l _ l2 => by simp [l2]
  rw [T, none_eq W h, r, update_self, update_of_ne h, e]; simp only [Full.B, l0, l1, l2, v, cond_true, cond_false]; ring
theorem pm {x : ℝ} (h : x^2 = 1) : x = 1 ∨ x = -1 :=
  (mul_eq_zero.1 (by linear_combination h : (x-1)*(x+1) = 0)).imp sub_eq_zero.1 eq_neg_of_add_eq_zero_left
theorem sure_cross {c d α : ℝ} {ch} (W : Rules c d n ch) (hα : α^2 = 1) (T : Table ch 1 0 α 0 0 α 0) (P : P5 ch) (i j h w s a σ τ) (h1 : σ^2 = 1) (h2 : τ^2 = 1)
    (e : s i = v 1 σ) (f : s j = v 1 τ) : ch (.con i j h :: w) s a = ch w (update s i (v 1 (α*σ*τ))) a := by
  refine P i j h s _ (fun x => ?_) w a
  have r : R i j (update s i (v 1 (α*σ*τ))) x = R i j s x := R_congr fun l l1 _ => by simp [l1]
  rw [T, none_eq W h, r, update_self, update_of_ne h.symm, e, f]; simp only [Full.B, l0, l1, l2, v, cond_true, cond_false]
  rcases pm h1 with rfl | rfl <;> rcases pm h2 with rfl | rfl <;> rcases pm hα with rfl | rfl <;> ring
/-- every body named mirrored (x → -x) -/
def fl (s : Dirs n) : Dirs n := fun k => v (s k false) (-(s k true))
theorem fl_up (s : Dirs n) (i : Fin n) (u : Bool → ℝ) : fl (update s i u) = update (fl s) i (v (u false) (-(u true))) := by
  funext k; by_cases h : k = i
  · subst h; simp [fl]
  · simp [fl, h]
theorem fl_fl (s : Dirs n) : fl (fl s) = s := by funext k b; cases b <;> simp [fl, v]
/-- sign +: all premises of `Rigid.World` -/
theorem world {c d : ℝ} {ch} (W : Rules c d n ch) (T : Table ch 1 0 1 0 0 1 0) (P : P5 ch) : World c d n ch where
  pos := W.pos
  none := W.none
  mix := W.mix
  ask := W.ask
  turn := W.turn
  yes := sure_yes W T P
  no i j h w s a e := sure_no W T P i j h w s a 1 e
  cross i j h w s a σ τ h1 h2 e f := by rw [sure_cross W (by norm_num) T P i j h w s a σ τ h1 h2 e f, one_mul]
/-- sign -: the same after naming all bodies mirrored -/
theorem world' {c d : ℝ} {ch} (W : Rules c d n ch) (T : Table ch 1 0 (-1) 0 0 (-1) 0) (P : P5 ch) : World c (-d) n fun w s a => ch w (fl s) (fl a) where
  pos _ _ _ := W.pos _ _ _
  none s a := by rw [W.none]; refine prod_congr rfl fun k _ => ?_; simp [fl, v]
  mix w s a i p q := by
    simp only [fl_up, v, cond_true, cond_false]
    have e1 := W.mix w (fl s) (fl a) i p (-q); have e2 := W.mix w (fl s) (fl a) i 0 (-1)
    have z : (-(0:ℝ)) = 0 := neg_zero
    have y : (-(-1:ℝ)) = 1 := neg_neg 1
    rw [z, y]; linear_combination e1 - q^2 * e2
  ask w s := by
    obtain ⟨Q, hQ⟩ := W.ask w (fl s)
    refine ⟨MvPolynomial.aeval (fun q : Fin n × Bool => cond q.2 (-MvPolynomial.X q) (MvPolynomial.X q)) Q, fun a => ?_⟩
    have sub : ∀ Q : MvPolynomial (Fin n × Bool) ℝ, MvPolynomial.eval (fun q => a q.1 q.2) (MvPolynomial.aeval (fun q : Fin n × Bool => cond q.2 (-MvPolynomial.X q) (MvPolynomial.X q)) Q)
        = MvPolynomial.eval (fun q => fl a q.1 q.2) Q := fun Q => by
      induction Q using MvPolynomial.induction_on with
      | C r => simp
      | add p q hp hq => simp only [map_add, hp, hq]
      | mul_X p q hp =>
        rw [map_mul, map_mul, hp, map_mul, MvPolynomial.aeval_X, MvPolynomial.eval_X]
        obtain ⟨k, b⟩ := q; cases b <;> simp [fl, v]
    rw [hQ, sub]
  turn i w s a := by
    rw [W.turn, fl_up]; congr 2; funext b; cases b <;> simp [fl, rot, v] <;> ring
  yes i j h w s a e := sure_yes W T P i j h w _ _ (by simp [fl, e, v])
  no i j h w s a e := by
    rw [sure_no W T P i j h w _ _ (-1) (by simp [fl, e, v]), fl_up]; simp only [fl, v, cond_true, cond_false]
    have e1 := W.mix w (fl s) (fl a) j (-(s j true)) (s j false); have e2 := W.mix w (fl s) (fl a) j (s j true) (-(s j false))
    linear_combination e1 - e2
  cross i j h w s a σ τ h1 h2 e f := by
    rw [sure_cross W (by norm_num) T P i j h w _ _ (-σ) (-τ) (by rw [neg_sq, h1]) (by rw [neg_sq, h2]) (by simp [fl, e, v]) (by simp [fl, f, v]), fl_up]
    congr 2; simp [v]
/-- **The bridge.** Ordinary rules on counts, P5 on counts, and 17/8 counted in one uncopied test: every chance of every plan, for any number of bodies, is the square of the real amplitude,
with the turn as named, or with the turn the other way round and all bodies named mirrored (the same theory in other names). -/
theorem bridge {c d : ℝ} (u : c^2 + d^2 = 1) {ch} (W : Rules c d n ch) (P : P5 ch) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k)
    {r : ℝ} (hr : r^2 = 3/4) (S : uncopied ch i j k h g r = 17/8) :
    (∀ w s a, ch w s a = (amp c d w s a)^2) ∨ (∀ w s a, ch w s a = (amp c (-d) w (fl s) (fl a))^2) := by
  obtain ⟨p, q, a, b, k', α, β, T⟩ := shape W h
  rw [counted W T h g ik hr] at S
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := Full.full hr (positive W T h) S
  rw [h6, h7, h1, h3, h5, h4] at T
  rcases pm h2 with e | e
  · rw [e] at T; exact .inl (all_plans u (world W T P))
  · rw [e] at T; refine .inr fun w s a => ?_
    have := all_plans (by rw [neg_sq]; exact u) (world' W T P) w (fl s) (fl a)
    simpa only [fl_fl] using this

/-! ### the premises can be met together: quantum theory with real numbers -/
theorem amp0 {c d : ℝ} {i j : Fin n} (h : i ≠ j) (s a : Dirs n) : amp c d [] s a =
    (s i false * a i false + s i true * a i true) * ((s j false * a j false + s j true * a j true) * R i j s a) := by rw [amp_none, split h]; rfl
theorem amp_con {c d : ℝ} {i j : Fin n} (h : i ≠ j) (s a : Dirs n) : amp c d [.con i j h] s a =
    (s i false * a i false * (s j false * a j false + s j true * a j true) + s i true * a i true * (s j true * a j false + s j false * a j true)) * R i j s a := by
  have key := amp_lin c d [.con i j h] s a i (s i false) (s i true)
  rw [v_eta, update_eq_self, amp_yes h _ _ _ _ _ (update_self ..), amp_no h _ _ _ _ _ (update_self ..), amp0 h, amp0 h] at key
  have r1 : ∀ u, R i j (update s i u) a = R i j s a := fun u => R_congr fun l l1 _ => by simp [l1]
  have r2 : ∀ u u', R i j (update (update s i u) j u') a = R i j s a := fun u u' => R_congr fun l l1 l2 => by simp [l1, l2]
  simp only [r1, r2, update_self, update_of_ne h, update_of_ne h.symm, v, cond_true, cond_false] at key
  rw [key]; ring
def Q (i j k : Fin n) (s a : Dirs n) : ℝ := ∏ l ∈ (E i j).erase k, (s l false * a l false + s l true * a l true)
theorem R_split {i j k : Fin n} (ik : i ≠ k) (g : k ≠ j) (s a : Dirs n) : R i j s a = (s k false * a k false + s k true * a k true) * Q i j k s a :=
  (mul_prod_erase _ _ (mem_erase.2 ⟨g, mem_erase.2 ⟨ik.symm, mem_univ k⟩⟩)).symm
theorem Q_congr {i j k : Fin n} {s a s' a' : Dirs n} (h : ∀ l, l ≠ i → l ≠ j → l ≠ k → s l = s' l ∧ a l = a' l) : Q i j k s a = Q i j k s' a' :=
  prod_congr rfl fun l hl => by
    have := h l (off (mem_of_mem_erase hl)).1 (off (mem_of_mem_erase hl)).2 (ne_of_mem_erase hl); rw [this.1, this.2]
theorem amp_two {c d : ℝ} {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k) (s a : Dirs n) : amp c d [.con i j h, .con k j g] s a =
    (s i false * a i false * (s j false * (s k false * a k false * a j false + s k true * a k true * a j true) + s j true * (s k false * a k false * a j true + s k true * a k true * a j false))
    + s i true * a i true * (s j true * (s k false * a k false * a j false + s k true * a k true * a j true) + s j false * (s k false * a k false * a j true + s k true * a k true * a j false))) * Q i j k s a := by
  have sw : amp c d [.con i j h, .con k j g] s a = amp c d [.con k j g, .con i j h] s a := by
    unfold amp; refine sum_congr rfl fun x _ => ?_
    simp only [run, step, update_idem, update_self, update_of_ne h, update_of_ne g, Bool.xor_left_comm]
  have key := amp_lin c d [.con k j g, .con i j h] s a k (s k false) (s k true)
  rw [v_eta, update_eq_self, amp_yes g _ _ _ _ _ (update_self ..), amp_no g _ _ _ _ _ (update_self ..), amp_con h, amp_con h, R_split ik g, R_split ik g] at key
  have r1 : ∀ u, Q i j k (update s k u) a = Q i j k s a := fun u => Q_congr fun l _ _ l3 => by simp [l3]
  have r2 : ∀ u u', Q i j k (update (update s k u) j u') a = Q i j k s a := fun u u' => Q_congr fun l _ l2 l3 => by simp [l2, l3]
  simp only [r1, r2, update_self, update_of_ne g, update_of_ne g.symm, update_of_ne h, update_of_ne ik, v, cond_true, cond_false] at key
  rw [sw, key]; ring
theorem amp_lin_a (c d : ℝ) (w : List (Act n)) (s a : Dirs n) (i : Fin n) (p q : ℝ) :
    amp c d w s (update a i (v p q)) = p * amp c d w s (update a i (v 1 0)) + q * amp c d w s (update a i (v 0 1)) := by
  unfold amp; rw [mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  simp only [pr_up, v]; cases x i <;> simp <;> ring
/-- any theory that agrees with real quantum theory in plans without contact, with one contact, and with two contacts at one device obeys the rules,
if it keeps the general rules about starts, last questions and turns -/
theorem rules_of {c d : ℝ} {ch : List (Act n) → Dirs n → Dirs n → ℝ} (pos : ∀ w s a, 0 ≤ ch w s a)
    (mix : ∀ w s a i p q, ch w (update s i (v p q)) a = p^2 * ch w (update s i (v 1 0)) a + q^2 * ch w (update s i (v 0 1)) a
      + p*q/2 * (ch w (update s i (v 1 1)) a - ch w (update s i (v 1 (-1))) a))
    (ask : ∀ w s, ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, ch w s a = MvPolynomial.eval (fun q => a q.1 q.2) P)
    (turn : ∀ i w s a, ch (.turn i :: w) s a = ch w (update s i (rot c d (s i))) a)
    (c0 : ∀ s a, ch [] s a = (amp c d [] s a)^2) (c1 : ∀ i j h s a, ch [.con i j h] s a = (amp c d [.con i j h] s a)^2)
    (c2 : ∀ i j k h g, k ≠ i → ∀ s a, ch [.con i j h, .con k j g] s a = (amp c d [.con i j h, .con k j g] s a)^2) : Rules c d n ch where
  pos := pos
  none s a := by rw [c0, amp_none, prod_pow]
  mix := mix
  ask := ask
  turn := turn
  quest i j h s a k p q := by simp only [c1]; rw [amp_lin_a c d _ s a k p q, amp_lin_a c d _ s a k 1 1, amp_lin_a c d _ s a k 1 (-1)]; ring
  apart i j h s a := by simp only [c1, amp_con h, pair_i h, pair_j, R_pair]; ring
  one i j h i' j' h' p r y g := by simp only [c1, amp_con h, amp_con h', pair_i h, pair_i h', pair_j, R_pair]
  axis i j h s a b e := by
    have r : ∀ u, R i j (update s i u) a = R i j s a := fun u => R_congr fun l l1 _ => by simp [l1]
    simp only [c1, amp_con h, r, e, update_self, update_of_ne h.symm]; cases b <;> simp [pole, v] <;> ring
  point i j h s a b e e1 e2 := by
    have r : ∀ u, R i j s (update a j u) = R i j s a := fun u => R_congr fun l _ l2 => by simp [l2]
    simp only [c1, c0, amp_con h, amp0 h, r, e1, e2, update_self, update_of_ne h]; cases b <;> cases e <;> simp [pole, v] <;> ring
  wipe i j h s a b e e1 e2 := by
    have r : ∀ u, R i j (update s i u) a = R i j s a := fun u => R_congr fun l l1 _ => by simp [l1]
    simp only [c1, amp_con h, r, e1, e2, update_self, update_of_ne h.symm]; cases b <;> cases e <;> simp [pole, v]
  used i j k h g ik P Q' G e m H s a e1 e2 e3 := by
    have key : ∀ u : Bool → ℝ, (u false * (P false * Q' false * G false + P true * Q' true * G true) + u true * (P false * Q' false * G true + P true * Q' true * G false))^2
        = ∑ l, m l * (u false * e l false + u true * e l true)^2 := fun u => by
      have := H (pair k j P u) (pair k j Q' G) (pair_i g _ _) (pair_i g _ _) (pair_j _ _ _ _)
      have r : ∀ x y, R k j (update (pair k j P u) k x) (update (update (pair k j Q' G) k x) j y) = 1 := fun x y => by
        rw [← R_pair k j P u Q' G]; exact R_congr fun l l1 l2 => by simp [l1, l2]
      simp only [c1, c0, amp_con g, amp0 g, r, R_pair, pair_i g, pair_j, update_self, update_of_ne g, update_of_ne g.symm] at this
      simp only [v, cond_true, cond_false] at this
      calc _ = _ := by ring
        _ = _ := this
        _ = _ := sum_congr rfl fun l _ => by ring
    have r : ∀ x y, Q i j k (update s k x) (update (update a k x) j y) = Q i j k s a := fun x y => Q_congr fun l _ l2 l3 => by simp [l2, l3]
    simp only [c2 i j k h g ik.symm, c1, amp_two h g ik, amp_con h, R_split ik g, r, e1, e2, e3, update_self, update_of_ne g, update_of_ne g.symm, update_of_ne h, update_of_ne ik]
    have := key (v (s i false * a i false * s j false + s i true * a i true * s j true) (s i false * a i false * s j true + s i true * a i true * s j false))
    simp only [v, cond_true, cond_false] at this ⊢
    calc _ = (Q i j k s a)^2 * _ := by rw [mul_pow, mul_comm]
      _ = (Q i j k s a)^2 * (∑ l, _) := by congr 1; refine Eq.trans ?_ this; ring
      _ = _ := by rw [mul_sum]; exact sum_congr rfl fun l _ => by ring
theorem table_of {c d : ℝ} {ch} (c1 : ∀ i j h s a, ch [.con i j h] s a = (amp c d [.con i j h] s a)^2) : Table (n := n) ch 1 0 1 0 0 1 0 := fun i j h s x => by
  rw [c1, amp_con h]; simp only [Full.B]; ring
theorem quantum_rules (c d : ℝ) (n : ℕ) : Rules c d n fun w s a => (amp c d w s a)^2 :=
  have q := real_quantum c d n
  rules_of q.pos q.mix q.ask q.turn (fun _ _ => rfl) (fun _ _ _ _ _ => rfl) fun _ _ _ _ _ _ _ _ => rfl
/-- P5 is a theorem of real quantum theory: equal squares for all questions leave only a sign of the whole -/
theorem quantum_P5 (c d : ℝ) (n : ℕ) : P5 (n := n) fun w s a => (amp c d w s a)^2 := by
  intro i j h s s' H w a
  obtain ⟨A, hA⟩ := amp_poly c d [.con i j h] s; obtain ⟨B, hB⟩ := amp_poly c d [] s'
  have sq : A^2 = B^2 := MvPolynomial.funext fun y => by
    have := H fun k b => y (k, b); simp only [hA, hB] at this; simpa using this
  obtain ⟨ε, he, H2⟩ : ∃ ε : ℝ, ε^2 = 1 ∧ ∀ a, amp c d [.con i j h] s a = ε * amp c d [] s' a := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 sq with e | e
    · exact ⟨1, by norm_num, fun a => by rw [hA, hB, e, one_mul]⟩
    · exact ⟨-1, by norm_num, fun a => by rw [hA, hB, e, map_neg]; ring⟩
  have pt : step c d (.con i j h) (pr s) = fun x => ε * pr s' x := by
    funext x
    have := H2 fun k b => if b = x k then 1 else 0
    have e : ∀ y : Bits n, pr (fun k b => if b = x k then (1:ℝ) else 0) y = if y = x then 1 else 0 := by
      intro y; unfold pr; split
      · next g => subst g; simp
      · next g => obtain ⟨k, hk⟩ := ne_iff.1 g; exact prod_eq_zero (mem_univ k) (if_neg hk)
    simpa [amp, run, e] using this
  have l := run_lin c d w (pr s') (pr s') ε 0
  simp only [zero_mul, add_zero] at l
  simp only [amp, run, pt, l, mul_assoc, ← mul_sum, mul_pow, he, one_mul]
/-- **All premises of `bridge` hold together** in real quantum theory, for any number n ≥ 3 of bodies -/
theorem met (c d : ℝ) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k) {r : ℝ} (hr : r^2 = 3/4) :
    let ch := fun w s a => (amp (n := n) c d w s a)^2
    Rules c d n ch ∧ P5 ch ∧ uncopied ch i j k h g r = 17/8 :=
  ⟨quantum_rules c d n, quantum_P5 c d n, by
    rw [counted (quantum_rules c d n) (table_of fun _ _ _ _ _ => rfl) h g ik hr, Full.value _ _ _ _ _ _ _ _ hr]; norm_num⟩
end Bridge
#print axioms Bridge.bridge
#print axioms Bridge.met
