import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.ZMod.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity

/-! # What comparisons that repeat, but do not show the separate digits, need -/
namespace Need
open Finset

/-! ## 1. Memory. `X`, `P`: the whole world's change by one comparison of each kind; `π`: the digit `P` asks for -/
section Memory
variable {W G : Type*} [Fintype W] [DecidableEq W]

/-- the first comparison changes the digit the second one asks for -/
def Kicked (X : Equiv.Perm W) (π : W → G) (w : W) : Prop := π (X w) ≠ π w

/-- from `w` the second note holds up in `n` further rounds `X, P`: digit before and after every later `P` is the first note -/
def Holds (X P : Equiv.Perm W) (π : W → G) (n : ℕ) (w : W) : Prop :=
  ∀ i ≤ n, π (X (((P * X) ^ i) w)) = π (X w) ∧ π (((P * X) ^ (i + 1)) w) = π (X w)

theorem returns_free (g : Equiv.Perm W) (K : Finset W) (n : ℕ) (h : ∀ w ∈ K, ∀ i, 1 ≤ i → i ≤ n → (g ^ i) w ∉ K) :
    (n + 1) * K.card ≤ Fintype.card W := by
  have key : ∀ i j, i < j → j ≤ n → Disjoint (K.map (g ^ i).toEmbedding) (K.map (g ^ j).toEmbedding) := by
    intro i j hij hj
    rw [Finset.disjoint_left]
    intro z hz hz'
    obtain ⟨u, hu, rfl⟩ := Finset.mem_map.1 hz
    obtain ⟨v, hv, e⟩ := Finset.mem_map.1 hz'
    have e' : (g ^ j) v = (g ^ i) u := e
    have s : g ^ j = g ^ i * g ^ (j - i) := by rw [← pow_add]; congr 1; omega
    rw [s, Equiv.Perm.mul_apply] at e'
    have := (g ^ i).injective e'
    exact h v hv (j - i) (by omega) (by omega) (this ▸ hu)
  have c := Finset.card_biUnion (s := range (n + 1)) (t := fun i => K.map (g ^ i).toEmbedding) (by
    intro i hi j hj ne
    have hi' := Finset.mem_range.1 hi
    have hj' := Finset.mem_range.1 hj
    rcases Nat.lt_or_gt_of_ne ne with l | l
    · exact key i j l (by omega)
    · exact (key j i l (by omega)).symm)
  simp only [Finset.card_map, Finset.sum_const, Finset.card_range, smul_eq_mul] at c
  rw [← c]; exact Finset.card_le_univ _

/-- **Price of repeating.** Kicked starts whose notes hold up `n` further rounds fill at most the share `1/(n+1)` of all states -/
theorem price (X P : Equiv.Perm W) (π : W → G) (n : ℕ) (K : Finset W) (h : ∀ w ∈ K, Kicked X π w ∧ Holds X P π n w) :
    (n + 1) * K.card ≤ Fintype.card W := by
  refine returns_free (P * X) K n fun w hw i h1 hi hK => (h _ hK).1 ?_
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  rw [((h w hw).2 (k + 1) hi).1, ((h w hw).2 k (by omega)).2]

/-- **Not for ever.** In a finite reversible world notes that hold up in every number of rounds are true of the digits before -/
theorem for_ever (X P : Equiv.Perm W) (π : W → G) (w : W) (h : ∀ n, Holds X P π n w) : π (X w) = π w := by
  by_contra k
  have := price X P π (Fintype.card W) {w} (by intro v hv; rw [Finset.mem_singleton.1 hv]; exact ⟨k, h _⟩)
  simp at this

/-- **All starts of the whole world:** one repetition is enough, in any world, finite or not -/
theorem all_starts {W : Type*} (X P : Equiv.Perm W) (π : W → G) (c : ∀ z, π (P z) = π z)
    (b : ∀ w, π (X (P (X w))) = π (X w)) (v : W) : π (X v) = π v := by
  obtain ⟨w, rfl⟩ := (P * X).surjective v
  simp only [Equiv.Perm.mul_apply]; rw [b, c]

/-- control: digit and mark. The kick comes only at mark 0, the second comparison turns the mark -/
def kx : Equiv.Perm (ZMod 2 × ZMod 2) := ⟨fun s => (s.1 + s.2 + 1, s.2), fun s => (s.1 + s.2 + 1, s.2), by decide, by decide⟩
def kp : Equiv.Perm (ZMod 2 × ZMod 2) := ⟨fun s => (s.1, s.2 + 1), fun s => (s.1, s.2 + 1), by decide, by decide⟩
/-- the bound is reached for `n = 1`: half of all states are kicked and hold up once; a third round breaks them -/
theorem control_price : (∀ s, kp s = (s.1, s.2 + 1)) ∧
    (∀ w ∈ (univ.filter fun s : ZMod 2 × ZMod 2 => s.2 = 0), kx w ≠ w ∧ (kx w).1 ≠ w.1 ∧
      (kx (kp (kx w))).1 = (kx w).1 ∧ (kx (kp (kx (kp (kx w))))).1 ≠ (kx w).1) ∧
    (2 * (univ.filter fun s : ZMod 2 × ZMod 2 => s.2 = 0).card = Fintype.card (ZMod 2 × ZMod 2)) := by
  refine ⟨by decide, by decide, by decide⟩

/-- the same control in the words of `price`: kicked, and holding up for one further round -/
theorem control_holds (p : ZMod 2) : Kicked kx Prod.fst (p, 0) ∧ Holds kx kp Prod.fst 1 (p, 0) := by
  refine ⟨?_, fun i hi => ?_⟩
  · unfold Kicked; revert p; decide
  · interval_cases i <;> revert p <;> decide

/-- **The price in known digits.** No state has more than `M` times the even chance (`M = 2^k`: `k` two-valued digits known, all others even).
Then the chance of a kicked start whose notes hold up `n` further rounds is at most `M/(n+1)` -/
theorem known_needed (X P : Equiv.Perm W) (π : W → G) (n : ℕ) (K : Finset W) (h : ∀ w ∈ K, Kicked X π w ∧ Holds X P π n w)
    (μ : W → ℝ) (M : ℝ) (hM : 0 ≤ M) (most : ∀ w, Fintype.card W * μ w ≤ M) (ne : 0 < Fintype.card W) :
    (n + 1) * ∑ w ∈ K, μ w ≤ M := by
  have a : Fintype.card W * ∑ w ∈ K, μ w ≤ K.card * M := by
    rw [mul_sum]; simpa using sum_le_sum fun w (_ : w ∈ K) => most w
  have b : ((n + 1) * K.card : ℝ) ≤ Fintype.card W := by exact_mod_cast price X P π n K h
  have c : (0 : ℝ) < Fintype.card W := by exact_mod_cast ne
  have d := mul_le_mul_of_nonneg_right b hM
  refine le_of_mul_le_mul_left ?_ c
  have e := mul_le_mul_of_nonneg_left a (by positivity : (0 : ℝ) ≤ n + 1)
  linarith

/-- contacts that only add digits: `X` adds the unknown `u` to the digit and exchanges `u` with a known 0; `(digit, u, z)` -/
def ax : Equiv.Perm (ZMod 2 × ZMod 2 × ZMod 2) :=
  ⟨fun s => (s.1 + s.2.1, s.2.2, s.2.1), fun s => (s.1 + s.2.2, s.2.2, s.2.1), by decide, by decide⟩
/-- with `z = 0` known the note repeats once and is wrong for `u = 1`; without the known 0 it doesn't repeat; `z` afterwards tells the old digit -/
theorem control_add : (∀ p u, (ax (ax (p, u, 0))).1 = (ax (p, u, 0)).1 ∧ (ax (p, u, 0)).1 + (ax (p, u, 0)).2.2 = p) ∧
    (∀ p, (ax (p, 1, 0)).1 ≠ p) ∧ (∀ p u, (ax (ax (p, u, 1))).1 ≠ (ax (p, u, 1)).1) := by
  refine ⟨by decide, by decide, by decide⟩
end Memory

/-! ## 2. Records -/
section Records
variable {Λ R V : Type*} [Fintype Λ] [DecidableEq R] [DecidableEq V]

def pr (μ : Λ → ℝ) (Q : Λ → Prop) [DecidablePred Q] : ℝ := ∑ l, if Q l then μ l else 0

/-- **A digit that has a record isn't kicked.** `alone`: what the second comparison would show without the first; `after`: with it.
If (f) holds together with a record `ρ` that names `alone`, both agree in every start that occurs -/
theorem recorded_true (μ : Λ → ℝ) (pos : ∀ l, 0 ≤ μ l) (ρ : Λ → R) (h : R → V) (alone after : Λ → V)
    (rec : ∀ l, 0 < μ l → alone l = h (ρ l))
    (f : ∀ r v, pr μ (fun l => ρ l = r ∧ alone l = v) = pr μ (fun l => ρ l = r ∧ after l = v)) (l : Λ) (hl : 0 < μ l) :
    after l = alone l := by
  by_contra k
  have e := f (ρ l) (after l)
  have z : pr μ (fun m => ρ m = ρ l ∧ alone m = after l) = 0 := by
    refine sum_eq_zero fun m _ => ?_
    split_ifs with q
    · by_contra ne
      have pm := lt_of_le_of_ne (pos m) (Ne.symm ne)
      exact k (by rw [← q.2, rec m pm, q.1, ← rec l hl])
    · rfl
  have p : μ l ≤ pr μ (fun m => ρ m = ρ l ∧ after m = after l) := by
    have := single_le_sum (f := fun m => if ρ m = ρ l ∧ after m = after l then μ m else 0)
      (fun m _ => by split_ifs; exacts [pos m, le_rfl]) (mem_univ l)
    simpa [pr] using this
  linarith

/-- control: without a record (f) may hold although every note is wrong -/
theorem control_record : (∀ v, pr (fun _ : ZMod 2 => (1 / 2 : ℝ)) (fun l => l = v) = pr (fun _ => 1 / 2) (fun l => l + 1 = v)) ∧
    ∀ l : ZMod 2, l + 1 ≠ l := by
  refine ⟨fun v => ?_, by decide⟩
  have a : ∀ v : ZMod 2, (univ.filter fun l => l = v).card = 1 := by decide
  have b : ∀ v : ZMod 2, (univ.filter fun l => l + 1 = v).card = 1 := by decide
  simp only [pr, ← sum_filter, sum_const, a, b]

/-- **Every start that can occur with a recorded digit.** If each start occurs in some preparation with a record, no start is kicked -/
theorem half_known {J : Type*} (μ : J → Λ → ℝ) (pos : ∀ j l, 0 ≤ μ j l) (ρ : J → Λ → R) (h : J → R → V) (alone after : Λ → V)
    (rec : ∀ j l, 0 < μ j l → alone l = h j (ρ j l))
    (f : ∀ j r v, pr (μ j) (fun l => ρ j l = r ∧ alone l = v) = pr (μ j) (fun l => ρ j l = r ∧ after l = v))
    (covers : ∀ l, ∃ j, 0 < μ j l) : after = alone :=
  funext fun l => (covers l).elim fun j hj => recorded_true (μ j) (pos j) (ρ j) (h j) alone after (rec j) (f j) l hj
end Records

/-! ## 3. The quantum pattern -/
section Quantum
variable {Λ : Type*} [Fintype Λ]

/-- the four recorded sums -/
def digit (x₁ p₁ x₂ p₂ : ZMod 2) : Fin 4 → ZMod 2 := ![x₁ + x₂, p₁ + p₂, x₁ + p₂, p₁ + x₂]

omit [Fintype Λ] in
/-- **No start fits all four preparations.** `y`: note of the comparison YY, asked first. `n i`: the later notes XX, PP (one plan) and XP, PX
(other plan). In preparation `i` the note `i` is true (by `recorded_true`). Then every start is missing from one of the four. -/
theorem no_common (μ : Fin 4 → Λ → ℝ) (x₁ p₁ x₂ p₂ y : Λ → ZMod 2) (n : Fin 4 → Λ → ZMod 2)
    (q₁ : ∀ l, n 0 l + n 1 l + y l = 1) (q₂ : ∀ l, n 2 l + n 3 l + y l = 0)
    (t : ∀ i l, μ i l ≠ 0 → n i l = digit (x₁ l) (p₁ l) (x₂ l) (p₂ l) i) (l : Λ) : ∃ i, μ i l = 0 := by
  by_contra no
  push Not at no
  have a := q₁ l; have b := q₂ l
  rw [t 0 l (no 0), t 1 l (no 1)] at a
  rw [t 2 l (no 2), t 3 l (no 3)] at b
  simp only [digit, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at a b
  revert a b
  generalize x₁ l = a; generalize x₂ l = b; generalize p₁ l = c; generalize p₂ l = d; generalize y l = e
  revert a b c d e; decide

/-- **One start for all four questions:** then the four chances of a wrong note add up to at least 1 -/
theorem one_fails (μ : Λ → ℝ) (pos : ∀ l, 0 ≤ μ l) (one : ∑ l, μ l = 1) (x₁ p₁ x₂ p₂ y : Λ → ZMod 2) (n : Fin 4 → Λ → ZMod 2)
    (q₁ : ∀ l, n 0 l + n 1 l + y l = 1) (q₂ : ∀ l, n 2 l + n 3 l + y l = 0) :
    1 ≤ ∑ i, pr μ (fun l => n i l ≠ digit (x₁ l) (p₁ l) (x₂ l) (p₂ l) i) := by
  unfold pr
  rw [sum_comm, ← one]
  refine sum_le_sum fun l _ => ?_
  obtain ⟨i, hi⟩ : ∃ i, n i l ≠ digit (x₁ l) (p₁ l) (x₂ l) (p₂ l) i := by
    by_contra no
    push Not at no
    obtain ⟨i, hi⟩ := no_common (Λ := Unit) (fun _ _ => 1) (fun _ => x₁ l) (fun _ => p₁ l) (fun _ => x₂ l) (fun _ => p₂ l) (fun _ => y l)
      (fun i _ => n i l) (fun _ => q₁ l) (fun _ => q₂ l) (fun i _ _ => no i) ()
    norm_num at hi
  have := single_le_sum (f := fun i => if n i l ≠ digit (x₁ l) (p₁ l) (x₂ l) (p₂ l) i then μ l else 0)
    (fun m _ => by split_ifs; exacts [pos l, le_rfl]) (mem_univ i)
  simpa [hi] using this

/-- **So whoever reads the start names the preparation too often:** some guess is right with chance at least 1/3 instead of 1/4 -/
theorem guess (μ : Fin 4 → Λ → ℝ) (one : ∀ i, ∑ l, μ i l = 1) (miss : ∀ l, ∃ i, μ i l = 0) :
    ∃ g : Λ → Fin 4, 1 / 3 ≤ (1 / 4) * ∑ l, μ (g l) l := by
  have m : ∀ l, ∃ j, ∑ i, μ i l ≤ 3 * μ j l := by
    intro l
    obtain ⟨j, -, hj⟩ := Finset.exists_max_image univ (fun i => μ i l) ⟨0, mem_univ _⟩
    obtain ⟨k, hk⟩ := miss l
    refine ⟨j, ?_⟩
    have h0 := hj 0 (mem_univ _); have h1 := hj 1 (mem_univ _); have h2 := hj 2 (mem_univ _); have h3 := hj 3 (mem_univ _)
    rw [Fin.sum_univ_four]
    fin_cases k <;> simp at hk <;> linarith
  choose g hg using m
  refine ⟨g, ?_⟩
  have s : ∑ l, ∑ i, μ i l = 4 := by rw [sum_comm]; simp [one]
  have := sum_le_sum (s := univ) fun l _ => hg l
  rw [s, ← mul_sum] at this
  linarith

/-- control: four preparations, start `l` is missing only from preparation `l`. The pattern holds for all digits, and no guess beats 1/3 -/
def nn (x₁ p₁ x₂ p₂ : ZMod 2) (i l : Fin 4) : ZMod 2 := digit x₁ p₁ x₂ p₂ i + if i = l then 1 else 0
def yy (x₁ p₁ x₂ p₂ : ZMod 2) (l : Fin 4) : ZMod 2 := x₁ + x₂ + p₁ + p₂ + if l = 0 ∨ l = 1 then 0 else 1
noncomputable def mm (i l : Fin 4) : ℝ := if i = l then 0 else 1 / 3
theorem control_quantum : (∀ x₁ p₁ x₂ p₂ l, nn x₁ p₁ x₂ p₂ 0 l + nn x₁ p₁ x₂ p₂ 1 l + yy x₁ p₁ x₂ p₂ l = 1 ∧
      nn x₁ p₁ x₂ p₂ 2 l + nn x₁ p₁ x₂ p₂ 3 l + yy x₁ p₁ x₂ p₂ l = 0) ∧
    (∀ x₁ p₁ x₂ p₂ i l, mm i l ≠ 0 → nn x₁ p₁ x₂ p₂ i l = digit x₁ p₁ x₂ p₂ i) ∧ (∀ i, ∑ l, mm i l = 1) ∧
    ∀ g : Fin 4 → Fin 4, (1 / 4) * ∑ l, mm (g l) l ≤ 1 / 3 := by
  refine ⟨by decide, fun a b c d i l h => ?_, fun i => ?_, fun g => ?_⟩
  · have : i ≠ l := fun e => h (by simp [mm, e])
    simp [nn, this]
  · fin_cases i <;> norm_num [mm, Fin.sum_univ_four, Fin.ext_iff]
  · have : ∑ l, mm (g l) l ≤ ∑ _l : Fin 4, (1 / 3 : ℝ) := sum_le_sum fun l _ => by unfold mm; split_ifs <;> norm_num
    norm_num at this ⊢; linarith
end Quantum

/-! ## 4. Known surroundings, links depending on the state in any way -/
section Known
variable {I G : Type*} [AddCommGroup G]
def step (F : (I → G) → I → G) (s : (I → G) × (I → G)) : (I → G) × (I → G) := (s.2, fun i => F s.2 i - s.1 i)

/-- **One pattern, one question per site, shows all.** `C`: the compared sites. Two starts with the same known digits elsewhere. If the present
digits of `C` can be told from what they do to the other sites, equal patterns one tick later mean equal starts -/
theorem one_pattern (F : (I → G) → I → G) (C : Set I) (s t : (I → G) × (I → G))
    (old : ∀ i ∉ C, s.1 i = t.1 i) (tell : (∀ j ∉ C, F s.2 j = F t.2 j) → s.2 = t.2)
    (same : (step F s).2 = (step F t).2) : s = t := by
  have now : s.2 = t.2 := tell fun j hj => by
    have := congrFun same j
    simp only [step, old j hj] at this
    exact sub_left_injective this
  refine Prod.ext (funext fun i => ?_) now
  have := congrFun same i
  simp only [step, now] at this
  exact sub_right_injective this

/-- the rule of SM 3.1 on a ring of 5, two values: a site reads its second neighbour if the first is 0 -/
def ring (x : Fin 5 → ZMod 2) (i : Fin 5) : ZMod 2 := x (i - 1) + if x (i + 1) = 0 then x (i + 2) else x (i + 1)
/-- control: with known ones at sites 3 and 4 the premise `tell` holds for sites 0 and 2 under this rule; with zeros there it fails -/
theorem control_ring : (∀ a b a' b' c : ZMod 2, (∀ j ∈ [1, 3, 4], ring ![a, c, b, 1, 1] j = ring ![a', c, b', 1, 1] j) → a = a' ∧ b = b') ∧
    ∃ a b a' b' c : ZMod 2, (∀ j ∈ [1, 3, 4], ring ![a, c, b, 0, 0] j = ring ![a', c, b', 0, 0] j) ∧ ¬ (a = a' ∧ b = b') := by
  refine ⟨by decide, by decide⟩
/-- control: without action on others the digit stays hidden for this one pattern -/
theorem control_dead : (step (fun _ _ => 0) ((fun _ => 0 : Bool → ZMod 2), fun _ => 0)).2 = (step (fun _ _ => 0) (fun _ => 0, fun _ => 1)).2 := rfl
end Known
end Need
#print axioms Need.price
#print axioms Need.for_ever
#print axioms Need.all_starts
#print axioms Need.control_price
#print axioms Need.control_holds
#print axioms Need.known_needed
#print axioms Need.control_add
#print axioms Need.recorded_true
#print axioms Need.half_known
#print axioms Need.control_record
#print axioms Need.no_common
#print axioms Need.one_fails
#print axioms Need.guess
#print axioms Need.control_quantum
#print axioms Need.one_pattern
#print axioms Need.control_ring
#print axioms Need.control_dead
