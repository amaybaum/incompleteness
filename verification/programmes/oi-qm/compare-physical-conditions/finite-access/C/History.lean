import Std

/- Sequential success without independence. A state may describe the whole
success/failure prefix, with all hidden histories averaged conditionally. -/
namespace CountTest
open Lean.Grind
variable {R S : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

def mix (p x y : R) := (1-p)*x + p*y

theorem monotone {p q a b c d : R}
    (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q ≤ 1)
    (ha : a ≤ c) (hb : b ≤ d) (hcd : c ≤ d) :
    mix p a b ≤ mix q c d := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 1-p by grind) (show 0 ≤ c-a by grind)
  have h2 := OrderedRing.mul_nonneg hp (show 0 ≤ d-b by grind)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ q-p by grind) (show 0 ≤ d-c by grind)
  unfold mix
  grind

def bin (q : R) (score : Nat → R) : Nat → Nat → R
  | 0, k => score k
  | n+1, k => mix q (bin q score n k) (bin q score n (k+1))

def run (prob : S → R) (next : S → Bool → S)
    (score : Nat → R) : Nat → Nat → S → R
  | 0, k, _ => score k
  | n+1, k, s => mix (prob s)
       (run prob next score n k (next s false))
       (run prob next score n (k+1) (next s true))

theorem rising {q : R} {score : Nat → R} (hq : 0 ≤ q) (hu : q ≤ 1)
    (hs : ∀ i, score i ≤ score (i+1)) (n k : Nat) :
    bin q score n k ≤ bin q score n (k+1) := by
  induction n generalizing k with
  | zero => exact hs k
  | succ n ih =>
    simp only [bin]
    exact monotone hq (Std.le_refl _) hu (ih k) (ih (k+1)) (ih (k+1))

theorem dominance {prob : S → R} (next : S → Bool → S) {q : R}
    (h : ∀ s, 0 ≤ prob s ∧ prob s ≤ q) (hu : q ≤ 1)
    {score : Nat → R} (hs : ∀ i, score i ≤ score (i+1))
    (n k : Nat) (s : S) : run prob next score n k s ≤ bin q score n k := by
  have hq : 0 ≤ q := by have := h s; grind
  induction n generalizing k s with
  | zero => simp [run,bin]
  | succ n ih =>
    simp only [run,bin]
    exact monotone (h s).1 (h s).2 hu (ih k (next s false))
       (ih (k+1) (next s true)) (rising hq hu hs n k)

/-- Unrolling a binary tape. The receiving protocol is a *common* terminal
function with values in [0,1], which may include randomization conditional
on the whole tape. -/
def tape (p : R) (f : S → R) (next : S → Bool → S) : Nat → S → R
  | 0, s => f s
  | n+1, s => mix p (tape p f next n (next s false))
                      (tape p f next n (next s true))

variable [DecidableLE R]

def advantage (p q : R) : Nat → R → R → R
  | 0, x, y => if y ≤ x then x-y else 0
  | n+1, x, y => advantage p q n (x*(1-p)) (y*(1-q)) +
                 advantage p q n (x*p) (y*q)

theorem budget (p q : R) (next : S → Bool → S) (f : S → R)
    (hf : ∀ s, 0 ≤ f s ∧ f s ≤ 1) (n : Nat) (x y : R) (s : S) :
    x*tape p f next n s - y*tape q f next n s ≤ advantage p q n x y := by
  induction n generalizing x y s with
  | zero =>
    simp only [tape,advantage]
    split
    · next h =>
      have := OrderedRing.mul_nonneg (show 0 ≤ x-y by grind)
        (show 0 ≤ 1-f s by have := hf s; grind)
      grind
    · next h =>
      have := OrderedRing.mul_nonneg (show 0 ≤ y-x by grind) (hf s).1
      grind
  | succ n ih =>
    have f0 := ih (x*(1-p)) (y*(1-q)) (next s false)
    have f1 := ih (x*p) (y*q) (next s true)
    simp only [tape,advantage,mix]
    grind

end CountTest
#print axioms CountTest.dominance
#print axioms CountTest.budget
