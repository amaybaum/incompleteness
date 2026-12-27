import Std

/-!
Within one integer block, a machine reads fractional bits in order.
Fixing the random input makes its state evolution deterministic. A halted
state includes all surviving records and cannot be changed by more digits.
-/
namespace Prefix

abbrev Bits := Nat → Bool

structure Reader (S : Type) where
  step : S → Bool → S
  done : S → Bool
  locked : ∀ s, done s = true → ∀ b, step s b = s

variable {S W : Type} (M : Reader S)

def run (s : S) (x : Bits) : Nat → S
  | 0 => s
  | m+1 => M.step (run s x m) (x m)

def agrees (a x : Bits) (m : Nat) := ∀ i, i < m → a i = x i

theorem replay (s : S) (a x : Bits) (m : Nat) (h : agrees a x m) :
    run M s a m = run M s x m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [run, run, ih (fun i hi => h i (by omega)), h m (by omega)]

theorem frozen (s : S) (x : Bits) (m n : Nat)
    (h : M.done (run M s x m) = true) :
    run M s x (m+n) = run M s x m := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← Nat.add_assoc, run, ih, M.locked _ h]

/-- On the anchor's early event, both runs agree even at different
later cutoffs. No bound on the stopping time elsewhere is needed. -/
theorem couple (s : S) (a x y : Bits) (m i j : Nat)
    (hx : agrees a x m) (hy : agrees a y m)
    (early : M.done (run M s a m) = true) :
    run M s x (m+i) = run M s y (m+j) := by
  have ex := replay M s a x m hx
  have ey := replay M s a y m hy
  rw [frozen M s x m i (ex ▸ early), frozen M s y m j (ey ▸ early), ← ex, ← ey]

def count (f : W → Bool) (ws : List W) := (ws.filter f).length

private theorem gap (f g late : W → Bool) (ws : List W)
    (h : ∀ w, late w = false → f w = g w) :
    count f ws ≤ count g ws + count late ws := by
  induction ws with
  | nil => simp [count]
  | cons w ws ih =>
    specialize h w
    unfold count at *
    cases hf : f w <;> cases hg : g w <;> cases hl : late w <;>
      simp [hf, hg, hl] at h ⊢ <;> omega

/-- A finite common random tape ensemble, allowing repeated tapes and a
test using the same side randomness. Swap x and y for the other direction. -/
theorem tail (init : W → S) (ws : List W) (test : W → S → Bool)
    (a x y : Bits) (m : Nat) (i j : W → Nat)
    (hx : agrees a x m) (hy : agrees a y m) :
    count (fun w => test w (run M (init w) x (m+i w))) ws ≤
    count (fun w => test w (run M (init w) y (m+j w))) ws +
    count (fun w => !M.done (run M (init w) a m)) ws := by
  apply gap
  intro w h
  simp at h
  rw [couple M _ a x y m (i w) (j w) hx hy h]

/-- In units of a common fine mesh, translate both indices into
the chosen depth-m cylinder. The shorter separation is strict. -/
theorem fit (x y base width : Int) (h : x ≤ y) (d : y - x < width) :
    ∃ t, base ≤ x+t ∧ x+t ≤ y+t ∧ y+t < base+width := by
  exact ⟨base-x, by omega⟩

/-- Tail numerators for the optimal reader on a grid of size 2^k,
summed from the finest nontrivial cylinder to the coarsest. -/
def cost : Nat → Nat
  | 0 => 0
  | k+1 => cost k + (2^(k+1) - 1)

theorem total (k : Nat) : cost k + (k+2) = 2 * 2^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hp : 0 < 2^k := Nat.pow_pos (by decide)
    rw [cost, Nat.pow_succ]
    omega

/-- A step function on integer-indexed half-open cells. For each accuracy,
uniform continuity on dyadic points controls adjacent samples on some
dyadic refinement. This forces equality across every boundary. -/
theorem visible_deadline {P : Type} (p : Int → P)
    (close : Nat → P → P → Prop)
    (separates : ∀ x y, (∀ n, close n x y) → x = y)
    (uniform : ∀ n, ∃ k : Nat, ∀ i : Int,
      close n (p (i / 2^k)) (p ((i+1) / 2^k))) :
    ∀ a b, p a = p b := by
  have adj (a : Int) : p a = p (a+1) := by
    apply separates
    intro n
    obtain ⟨k, hk⟩ := uniform n
    let s : Int := 2^k
    have hs : 0 < s := Int.pow_pos (by decide)
    specialize hk ((a+1)*s - 1)
    have l : ((a+1)*s-1)/s = a := by
      apply (Int.ediv_eq_iff_of_pos hs).mpr
      rw [Int.add_mul, Int.one_mul]
      omega
    have r : ((a+1)*s-1+1)/s = a+1 := by
      rw [Int.sub_add_cancel, Int.mul_ediv_cancel _ (by omega)]
    rw [l, r] at hk
    exact hk
  have forward (a : Int) (n : Nat) : p a = p (a+n) := by
    induction n with
    | zero => simp
    | succ n ih => rw [Int.natCast_succ, ← Int.add_assoc, ← adj, ← ih]
  have ordered (a b : Int) (h : a ≤ b) : p a = p b := by
    have eq : a + ((b-a).toNat : Int) = b := by omega
    exact eq ▸ forward a (b-a).toNat
  intro a b
  by_cases h : a ≤ b
  · exact ordered a b h
  · exact (ordered b a (by omega)).symm

#print axioms couple
#print axioms tail
#print axioms fit
#print axioms total
#print axioms visible_deadline
end Prefix
