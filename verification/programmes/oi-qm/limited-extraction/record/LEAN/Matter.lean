import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! The move step M of rule Q (W1, theorems 4 and 5): whole-number places and momenta, unit masses.
`ι`: the particles, `β`: the bonds (both finite, otherwise arbitrary; several bonds between the same
two particles are allowed). Only M is treated: the bonds do not change during M; the make/break step T
is not formalized. -/
namespace Matter
open Finset

/-- A bond list: bond `b` goes from `src b` to `dst b` with rest offset `off b`. -/
structure Bonds (ι β : Type*) where
  (src dst : β → ι)
  off : β → ℤ

/-- Places `x`, momenta `p` (`x + p` is the place one step later), heat `h ≥ 0`. -/
@[ext] structure State (ι : Type*) where
  (x p : ι → ℤ)
  h : ι → ℕ

variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β]

/-- stretch of bond `b` when the particles are at `x` -/
def stretch (G : Bonds ι β) (x : ι → ℤ) (b : β) : ℤ := x (G.dst b) - x (G.src b) - G.off b

/-- total pull on particle `i` at the places `y`: `+ stretch` from bonds starting at `i`,
`- stretch` from bonds ending at `i` -/
def pull (G : Bonds ι β) (y : ι → ℤ) (i : ι) : ℤ :=
  ∑ b, ((if G.src b = i then stretch G y b else 0) - (if G.dst b = i then stretch G y b else 0))

/-- The move step: every bond pulls with the stretch at the middle places `x + p`; then all move. -/
def M (G : Bonds ι β) (s : State ι) : State ι :=
  ⟨s.x + s.p, s.p + pull G (s.x + s.p), s.h⟩

def momentum (s : State ι) : ℤ := ∑ i, s.p i

/-- `2E = Σ p² + Σ_bonds (e·e⁺ - w²) + Σ heat`, with `e` the stretch now and `e⁺` one step later. -/
def twoE (G : Bonds ι β) (w : ℤ) (s : State ι) : ℤ :=
  ∑ i, s.p i ^ 2 + ∑ b, (stretch G s.x b * stretch G (s.x + s.p) b - w ^ 2) + ∑ i, (s.h i : ℤ)

/-- number of bond ends at particle `i` -/
def deg (G : Bonds ι β) (i : ι) : ℕ :=
  (univ.filter fun b => G.src b = i).card + (univ.filter fun b => G.dst b = i).card

/-- the step that undoes `M` -/
def Minv (G : Bonds ι β) (s : State ι) : State ι :=
  ⟨s.x - (s.p - pull G s.x), s.p - pull G s.x, s.h⟩

omit [Fintype ι] in
/-- **(a) `M` is one-to-one and onto**, with `Minv` as inverse. No condition on the bonds. -/
theorem M_bijective (G : Bonds ι β) : Function.Bijective (M G) := by
  refine Function.bijective_iff_has_inverse.2 ⟨Minv G, fun s => ?_, fun s => ?_⟩
  · ext i <;> simp [M, Minv]
  · ext i <;> simp [M, Minv]

/-- sum over particles of (pull × anything) = sum over bonds -/
theorem sum_pull (G : Bonds ι β) (y q : ι → ℤ) :
    ∑ i, pull G y i * q i = ∑ b, stretch G y b * (q (G.src b) - q (G.dst b)) := by
  simp only [pull, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  simp only [sub_mul, ite_mul, zero_mul, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  ring

/-- **(b) `M` keeps the total momentum.** -/
theorem M_momentum (G : Bonds ι β) (s : State ι) : momentum (M G s) = momentum s := by
  have h := sum_pull G (s.x + s.p) (fun _ => 1)
  simp only [mul_one, sub_self, mul_zero, Finset.sum_const_zero] at h
  simp only [momentum, M, Pi.add_apply, Finset.sum_add_distrib, h, add_zero]

/-- **(c) `M` keeps `2E` exactly.** -/
theorem M_energy (G : Bonds ι β) (w : ℤ) (s : State ι) : twoE G w (M G s) = twoE G w s := by
  have h := sum_pull G (s.x + s.p) (fun i => 2 * s.p i + pull G (s.x + s.p) i)
  set y := s.x + s.p with hy
  have h1 : ∑ i, (s.p i + pull G y i) ^ 2
      = ∑ i, s.p i ^ 2 + ∑ i, pull G y i * (2 * s.p i + pull G y i) := by
    rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
  have h2 : ∑ b, (stretch G y b * stretch G (y + (s.p + pull G y)) b - w ^ 2)
      + ∑ b, stretch G y b * ((2 * s.p (G.src b) + pull G y (G.src b))
          - (2 * s.p (G.dst b) + pull G y (G.dst b)))
      = ∑ b, (stretch G s.x b * stretch G y b - w ^ 2) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [hy, stretch, Pi.add_apply]; ring
  change ∑ i, (s.p i + pull G y i) ^ 2
      + ∑ b, (stretch G y b * stretch G (y + (s.p + pull G y)) b - w ^ 2) + ∑ i, (s.h i : ℤ)
    = ∑ i, s.p i ^ 2 + ∑ b, (stretch G s.x b * stretch G y b - w ^ 2) + ∑ i, (s.h i : ℤ)
  rw [h1, h, ← h2]; ring

/-- With at most two bond ends per particle, motion plus stretch terms are never negative
(`q`: any momenta, `e`: any stretches). -/
theorem squares (G : Bonds ι β) (hdeg : ∀ i, deg G i ≤ 2) (q : ι → ℤ) (e : β → ℤ) :
    0 ≤ ∑ i, q i ^ 2 + ∑ b, e b * (e b + q (G.dst b) - q (G.src b)) := by
  have h1 : ∑ i, (deg G i : ℤ) * q i ^ 2 = ∑ b, (q (G.src b) ^ 2 + q (G.dst b) ^ 2) := by
    have : ∀ i, (deg G i : ℤ) * q i ^ 2 = ∑ b, ((if G.src b = i then q i ^ 2 else 0)
        + (if G.dst b = i then q i ^ 2 else 0)) := by
      intro i
      rw [Finset.sum_add_distrib, ← Finset.sum_filter, ← Finset.sum_filter, Finset.sum_const,
        Finset.sum_const, deg]
      simp only [nsmul_eq_mul]; push_cast; ring
    rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp [Finset.sum_add_distrib]
  have h2 : 0 ≤ ∑ i, (2 - (deg G i : ℤ)) * q i ^ 2 := Finset.sum_nonneg fun i _ =>
    mul_nonneg (by have := hdeg i; omega) (sq_nonneg _)
  have h3 : 0 ≤ ∑ b, ((q (G.src b) - e b) ^ 2 + (q (G.dst b) + e b) ^ 2) :=
    Finset.sum_nonneg fun b _ => by positivity
  have h4 : ∑ b, ((q (G.src b) - e b) ^ 2 + (q (G.dst b) + e b) ^ 2)
      = ∑ b, (q (G.src b) ^ 2 + q (G.dst b) ^ 2)
        + 2 * ∑ b, e b * (e b + q (G.dst b) - q (G.src b)) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun b _ => by ring
  simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum] at h2
  linarith

/-- The bound without heat and bond worth: `P² ≤ N (Σ p² + Σ e e⁺)`. -/
theorem inertia_core (G : Bonds ι β) (hdeg : ∀ i, deg G i ≤ 2) (x p : ι → ℤ) :
    (∑ i, p i) ^ 2 ≤ Fintype.card ι *
      (∑ i, p i ^ 2 + ∑ b, stretch G x b * stretch G (x + p) b) := by
  rcases Nat.eq_zero_or_pos (Fintype.card ι) with h0 | hpos
  · have := Fintype.card_eq_zero_iff.1 h0
    simp
  have hN : (0 : ℤ) < Fintype.card ι := by exact_mod_cast hpos
  have h := squares G hdeg (fun i => Fintype.card ι * p i - ∑ j, p j)
    (fun b => Fintype.card ι * stretch G x b)
  have h1 : ∑ i, ((Fintype.card ι : ℤ) * p i - ∑ j, p j) ^ 2
      = (Fintype.card ι : ℤ) ^ 2 * ∑ i, p i ^ 2 - Fintype.card ι * (∑ j, p j) ^ 2 := by
    have : ∀ i, ((Fintype.card ι : ℤ) * p i - ∑ j, p j) ^ 2 = (Fintype.card ι : ℤ) ^ 2 * p i ^ 2
        - 2 * Fintype.card ι * (∑ j, p j) * p i + (∑ j, p j) ^ 2 := fun i => by ring
    rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, Finset.card_univ]
    ring
  have h2 : ∑ b, (Fintype.card ι : ℤ) * stretch G x b * (Fintype.card ι * stretch G x b
      + (Fintype.card ι * p (G.dst b) - ∑ j, p j) - (Fintype.card ι * p (G.src b) - ∑ j, p j))
      = (Fintype.card ι : ℤ) ^ 2 * ∑ b, stretch G x b * stretch G (x + p) b := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp only [stretch, Pi.add_apply]; ring
  rw [h1, h2] at h
  refine le_of_mul_le_mul_left ?_ hN
  linarith

/-- **(d) Binding and inertia.** If no particle has more than two bonds, then in EVERY state
`2E · N ≥ P² - N w² · (number of bonds)`, `N` the number of particles. -/
theorem inertia (G : Bonds ι β) (hdeg : ∀ i, deg G i ≤ 2) (w : ℤ) (s : State ι) :
    momentum s ^ 2 - Fintype.card ι * w ^ 2 * Fintype.card β ≤ twoE G w s * Fintype.card ι := by
  have h := inertia_core G hdeg s.x s.p
  have hh : (0 : ℤ) ≤ ∑ i, (s.h i : ℤ) := Finset.sum_nonneg fun i _ => Int.natCast_nonneg _
  have hN : (0 : ℤ) ≤ Fintype.card ι := Int.natCast_nonneg _
  have := mul_nonneg hN hh
  unfold momentum twoE
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, Finset.card_univ]
  linarith

/-- Any number of moves: momentum and `2E` stay. -/
theorem forever (G : Bonds ι β) (w : ℤ) (s : State ι) (n : ℕ) :
    momentum ((M G)^[n] s) = momentum s ∧ twoE G w ((M G)^[n] s) = twoE G w s := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply', M_momentum, M_energy]; exact ih

/-! ### Examples and control -/

omit [DecidableEq ι] in
/-- The bound is reached by every cold body in uniform motion: no stretch, no heat, all momenta `v`. -/
theorem inertia_reached (G : Bonds ι β) (w v : ℤ) (s : State ι) (hx : ∀ b, stretch G s.x b = 0)
    (hp : ∀ i, s.p i = v) (hh : ∀ i, s.h i = 0) :
    twoE G w s * Fintype.card ι = momentum s ^ 2 - Fintype.card ι * w ^ 2 * Fintype.card β := by
  simp only [twoE, momentum, hx, hp, hh, zero_mul, zero_sub, Finset.sum_const, nsmul_eq_mul,
    Finset.card_univ, Nat.cast_zero, mul_zero]
  ring

/-- Three particles in a chain with rest offset 100. -/
def chain3 : Bonds (Fin 3) (Fin 2) := ⟨![0, 1], ![1, 2], fun _ => 100⟩

/-- The hypothesis of (d) can be met, with a state in inner motion; a real step is taken. -/
example : (∀ i, deg chain3 i ≤ 2) ∧
    M chain3 ⟨![0, 100, 200], ![1, 0, 0], fun _ => 0⟩ = ⟨![1, 100, 200], ![0, 1, 0], fun _ => 0⟩ := by
  refine ⟨by decide, ?_⟩
  ext i <;> fin_cases i <;> decide

/-- Two groups of three particles, every cross pair bonded: three bonds each. -/
def cross : Bonds (Fin 3 ⊕ Fin 3) (Fin 3 × Fin 3) := ⟨fun b => .inl b.1, fun b => .inr b.2, fun _ => -1⟩

/-- **Control: three bonds per particle break (d).** Total momentum 0, no heat, `w = 0`, yet
`2E = -3 < 0`. -/
theorem control_three_bonds : (∀ i, deg cross i = 3) ∧
    ∃ s : State (Fin 3 ⊕ Fin 3), momentum s = 0 ∧ twoE cross 0 s = -3 :=
  ⟨by decide, ⟨fun _ => 0, Sum.elim (fun _ => 1) (fun _ => -1), fun _ => 0⟩, by decide, by decide⟩

/-! ### The same in the plane, or in any number of directions `κ`
Each direction `c` has its own places, momenta and offsets; bonds `src, dst` and heat are common.
`e·e⁺` is the inner product. -/
section Space
variable {κ : Type*} [Fintype κ]

/-- the bond list as seen in direction `c` -/
def along (src dst : β → ι) (off : κ → β → ℤ) (c : κ) : Bonds ι β := ⟨src, dst, off c⟩

/-- the move step in all directions: `z = (places, momenta)` -/
def Mk (src dst : β → ι) (off : κ → β → ℤ) (z : (κ → ι → ℤ) × (κ → ι → ℤ)) :
    (κ → ι → ℤ) × (κ → ι → ℤ) :=
  (fun c => z.1 c + z.2 c, fun c => z.2 c + pull (along src dst off c) (z.1 c + z.2 c))

def twoEk (src dst : β → ι) (off : κ → β → ℤ) (w : ℤ) (h : ι → ℕ)
    (z : (κ → ι → ℤ) × (κ → ι → ℤ)) : ℤ :=
  ∑ i, ∑ c, z.2 c i ^ 2 + ∑ b, (∑ c, stretch (along src dst off c) (z.1 c) b
    * stretch (along src dst off c) (z.1 c + z.2 c) b - w ^ 2) + ∑ i, (h i : ℤ)

theorem space (src dst : β → ι) (off : κ → β → ℤ) (w : ℤ) (h : ι → ℕ) :
    Function.Bijective (Mk src dst off) ∧
    (∀ z c, ∑ i, (Mk src dst off z).2 c i = ∑ i, z.2 c i) ∧
    (∀ z, twoEk src dst off w h (Mk src dst off z) = twoEk src dst off w h z) ∧
    ((∀ i, (univ.filter fun b => src b = i).card + (univ.filter fun b => dst b = i).card ≤ 2) →
      ∀ z, ∑ c, (∑ i, z.2 c i) ^ 2 - Fintype.card ι * w ^ 2 * Fintype.card β
        ≤ twoEk src dst off w h z * Fintype.card ι) := by
  have split : ∀ z, twoEk src dst off w h z
      = ∑ c, twoE (along src dst off c) 0 ⟨z.1 c, z.2 c, fun _ => 0⟩
        - Fintype.card β * w ^ 2 + ∑ i, (h i : ℤ) := by
    intro z
    simp only [twoEk, twoE, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const,
      nsmul_eq_mul, Finset.card_univ, Nat.cast_zero, mul_zero, add_zero, sub_zero, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
    rw [Finset.sum_comm, Finset.sum_comm (s := (univ : Finset β))]
    ring
  refine ⟨?_, fun z c => ?_, fun z => ?_, fun hdeg z => ?_⟩
  · refine Function.bijective_iff_has_inverse.2
      ⟨fun z => (fun c => z.1 c - (z.2 c - pull (along src dst off c) (z.1 c)),
        fun c => z.2 c - pull (along src dst off c) (z.1 c)), fun z => ?_, fun z => ?_⟩ <;>
      refine Prod.ext (funext fun c => ?_) (funext fun c => ?_) <;> simp [Mk]
  · exact M_momentum (along src dst off c) ⟨z.1 c, z.2 c, fun _ => 0⟩
  · rw [split, split]
    congr 2
    exact Finset.sum_congr rfl fun c _ =>
      M_energy (along src dst off c) 0 ⟨z.1 c, z.2 c, fun _ => 0⟩
  · have h1 := Finset.sum_le_sum fun c (_ : c ∈ univ) =>
      inertia (along src dst off c) hdeg 0 ⟨z.1 c, z.2 c, fun _ => 0⟩
    simp only [momentum, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero,
      zero_mul, sub_zero, ← Finset.sum_mul] at h1
    have hh : (0 : ℤ) ≤ (∑ i, (h i : ℤ)) * Fintype.card ι :=
      mul_nonneg (Finset.sum_nonneg fun i _ => Int.natCast_nonneg _) (Int.natCast_nonneg _)
    rw [split]; linarith

end Space
end Matter
#print axioms Matter.M_bijective
#print axioms Matter.M_momentum
#print axioms Matter.M_energy
#print axioms Matter.inertia
#print axioms Matter.forever
#print axioms Matter.inertia_reached
#print axioms Matter.control_three_bonds
#print axioms Matter.space
