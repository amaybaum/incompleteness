import Mathlib.Data.Bool.Basic
import Mathlib.Data.Set.Basic
/-! Any lattice, any law. `N p` = neighbours of p, `u t p` = p is updated at tick t, `f t p x` = p flips if the surroundings hold x.
Two contents `a`, `b`; `U` = cells in which they ever differ. -/
namespace Exit
variable {V : Type*} (N : V → Set V) (u : ℕ → V → Prop) (f : ℕ → V → (V → Bool) → Bool)
open Classical in
/-- a possible history (between faults) from tick t0 on -/
def Hist (t0 : ℕ) (c : ℕ → V → Bool) : Prop := ∀ t, t0 ≤ t → ∀ p, c (t+1) p = if u t p then xor (c t p) (f t p (c t)) else c t p
/-- the law reads neighbours only, and never two that are updated in the same tick as p -/
def Local : Prop := ∀ t p x y, (∀ q ∈ N p, x q = y q) → f t p x = f t p y

/-- **Exit lemma.** If every cell outside U has at most one neighbour in U, and a, b differ in that neighbour whenever it is read,
then whatever is changed inside U, nothing outside U ever changes. -/
theorem confined (loc : Local N f) {U : Set V} {a b c : ℕ → V → Bool} {t0 : ℕ}
    (ha : Hist u f t0 a) (hb : Hist u f t0 b) (hc : Hist u f t0 c)
    (same : ∀ t, t0 ≤ t → ∀ p, p ∉ U → a t p = b t p)
    (one : ∀ p, p ∉ U → ∀ q ∈ N p, ∀ r ∈ N p, q ∈ U → r ∈ U → q = r)
    (diff : ∀ t, t0 ≤ t → ∀ p, p ∉ U → u t p → ∀ q ∈ N p, q ∈ U → a t q ≠ b t q)
    (start : ∀ p, p ∉ U → c t0 p = a t0 p) : ∀ t, t0 ≤ t → ∀ p, p ∉ U → c t p = a t p := by
  intro t ht
  induction t, ht using Nat.le_induction with
  | base => exact start
  | succ t ht ih =>
    intro p hp
    have ea := ha t ht p
    have eb := hb t ht p
    rw [hc t ht p, ea, ih p hp]
    by_cases hu : u t p
    · rw [if_pos hu, if_pos hu]; rw [if_pos hu] at ea eb
      have key : f t p (c t) = f t p (a t) ∨ f t p (c t) = f t p (b t) := by
        by_cases h : ∀ q ∈ N p, c t q = a t q
        · exact Or.inl (loc t p _ _ h)
        · right; push Not at h
          obtain ⟨q, hq, ne⟩ := h
          have qU : q ∈ U := by by_contra n; exact ne (ih q n)
          refine loc t p _ _ fun r hr => ?_
          by_cases rU : r ∈ U
          · have := one p hp r hr q hq rU qU; subst this
            have d := diff t ht p hp hu r hr rU
            revert ne d; cases c t r <;> cases a t r <;> cases b t r <;> simp
          · rw [ih r rU, same t ht r rU]
      have s0 := same t ht p hp
      have s1 := same (t+1) (by omega) p hp
      have fab : f t p (a t) = f t p (b t) := by
        rw [ea, eb, s0] at s1; revert s1
        cases b t p <;> cases f t p (a t) <;> cases f t p (b t) <;> simp
      rcases key with k | k
      · rw [k]
      · rw [k, fab]
    · rw [if_neg hu, if_neg hu]

/-- reversible: cells updated in one tick don't read each other. Then two histories that agree at a tick agreed before. -/
theorem back (loc : Local N f) (alt : ∀ t p q, u t p → q ∈ N p → ¬ u t q) {a c : ℕ → V → Bool} {t0 : ℕ}
    (ha : Hist u f t0 a) (hc : Hist u f t0 c) : ∀ t, t0 ≤ t → c t = a t → c t0 = a t0 := by
  intro t ht
  induction t, ht using Nat.le_induction with
  | base => exact id
  | succ t ht ih =>
    intro e; refine ih (funext fun p => ?_)
    have still : ∀ q, ¬ u t q → c t q = a t q := fun q n => by
      have := congrFun e q; rwa [hc t ht q, ha t ht q, if_neg n, if_neg n] at this
    by_cases hu : u t p
    · have g := loc t p _ _ fun q hq => still q (alt t p q hu hq)
      have := congrFun e p; rw [hc t ht p, ha t ht p, if_pos hu, if_pos hu, g] at this
      revert this; cases c t p <;> cases a t p <;> cases f t p (a t) <;> simp
    · exact still p hu

/-- **No repair at all.** Under these conditions no change inside U is ever repaired: at every later tick U itself is still wrong. -/
theorem no_repair (loc : Local N f) (alt : ∀ t p q, u t p → q ∈ N p → ¬ u t q) {U : Set V} {a b c : ℕ → V → Bool} {t0 : ℕ}
    (ha : Hist u f t0 a) (hb : Hist u f t0 b) (hc : Hist u f t0 c)
    (same : ∀ t, t0 ≤ t → ∀ p, p ∉ U → a t p = b t p)
    (one : ∀ p, p ∉ U → ∀ q ∈ N p, ∀ r ∈ N p, q ∈ U → r ∈ U → q = r)
    (diff : ∀ t, t0 ≤ t → ∀ p, p ∉ U → u t p → ∀ q ∈ N p, q ∈ U → a t q ≠ b t q)
    (start : ∀ p, p ∉ U → c t0 p = a t0 p) (hit : c t0 ≠ a t0) : ∀ t, t0 ≤ t → ∃ p ∈ U, c t p ≠ a t p := by
  intro t ht
  by_contra no; push Not at no
  exact hit (back N u f loc alt ha hc t ht (funext fun p => by
    by_cases h : p ∈ U
    · exact no p h
    · exact confined N u f loc ha hb hc same one diff start t ht p h))
end Exit
#print axioms Exit.no_repair
