import Std

/- A pulse visits memory, actuator and source in a closed circuit.
   The fault is at the reader, outside the stored state. -/
namespace Causal.Physical

abbrev Word := Nat → Bool

def pulse (i : Nat) : Word := fun j => decide (i = j)
def blank : Word := fun _ => false

structure Circuit where
  source : Word
  memory : Word
  actuator : Word

def tick (s : Circuit) : Circuit := ⟨s.actuator, s.source, s.memory⟩
def start (i : Nat) : Circuit := ⟨pulse i, blank, blank⟩

def run (s : Circuit) : Nat → Circuit
  | 0 => s
  | t + 1 => tick (run s t)

theorem cycle (s : Circuit) (r : Nat) : run s (3*r) = s := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [Nat.mul_succ, Nat.add_succ, Nat.add_succ, Nat.add_succ, Nat.add_zero]
    simp only [run, ih]
    rfl

def good (x a b c : Bool) : Prop :=
  (a = x ∧ b = x) ∨ (a = x ∧ c = x) ∨ (b = x ∧ c = x)

def vote (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

theorem recover (x a b c : Bool) (h : good x a b c) : vote a b c = x := by
  revert h
  cases x <;> cases a <;> cases b <;> cases c <;> unfold good vote <;> decide

theorem reuse (i r : Nat) (a b c : Word)
    (h : ∀ j, good ((run (start i) (3*r+1)).memory j) (a j) (b j) (c j)) :
    (fun j => vote (a j) (b j) (c j)) = pulse i ∧
    run (start i) (3*r+2) = ⟨blank, blank, pulse i⟩ ∧
    run (start i) (3*r+3) = start i := by
  simp only [run, cycle] at h ⊢
  exact ⟨funext fun j => recover _ _ _ _ (h j), rfl, rfl⟩

theorem distinct {i k : Nat} (h : pulse i = pulse k) : i = k := by
  have e := congrFun h k
  simpa [pulse] using e

-- The cost of each occupied mode includes its three rails.
def energy (cost : Nat → Nat) (s : Circuit) (n : Nat) : Nat :=
  let slot := fun (w : Word) => ((List.range n).map
    (fun j => if w j then cost j else 0)).sum
  slot s.source + slot s.memory + slot s.actuator

theorem conserve (cost : Nat → Nat) (s : Circuit) (n : Nat) :
    energy cost (tick s) n = energy cost s n := by
  unfold energy tick
  dsimp
  omega

theorem pulseBudget (cost : Nat → Nat) (i n t : Nat) :
    energy cost (run (start i) t) n = if i < n then cost i else 0 := by
  induction t with
  | succ t ih => rw [run, conserve, ih]
  | zero =>
    induction n with
    | zero => simp [energy]
    | succ n ih =>
      simp [energy, start, run, pulse, blank, List.range_succ] at ih ⊢
      rcases Nat.lt_trichotomy i n with h | h | h
      · simp [Nat.ne_of_lt h, h, Nat.lt_succ_of_lt h] at ih ⊢
        exact ih
      · subst i
        simp at ih ⊢
        simp [ih.1, ih.2]
      · have hn : ¬ i < n + 1 := by omega
        simp [Nat.ne_of_gt h, Nat.not_lt_of_ge (Nat.le_of_lt h), hn] at ih ⊢
        exact ih

theorem unitFamily (n r : Nat) :
    ∃ L : List Nat, L.Nodup ∧ L.length = n ∧
      ∀ i ∈ L, energy (fun _ => 1) (run (start i) r) n = 1 := by
  refine ⟨List.range n, List.nodup_range, List.length_range, ?_⟩
  intro i hi
  rw [pulseBudget, ite_eq_left (List.mem_range.mp hi)]

theorem upper (cost : Nat → Nat) (B N : Nat)
    (cut : ∀ i, cost i ≤ B → i < N)
    (L : List Nat) (nd : L.Nodup) (budget : ∀ i ∈ L, cost i ≤ B) :
    L.length ≤ N := by
  have sub : L ⊆ List.range N := fun i hi => List.mem_range.mpr (cut i (budget i hi))
  simpa using nd.length_le_of_subset sub

theorem sharp (B : Nat) :
    (∀ L : List Nat, L.Nodup → (∀ i ∈ L, i+1 ≤ B) → L.length ≤ B) ∧
    (List.range B).Nodup ∧ (List.range B).length = B ∧
    (∀ i ∈ List.range B, i+1 ≤ B) := by
  exact ⟨upper (fun i => i+1) B B (fun _ h => h),
    List.nodup_range, List.length_range, fun _ h => List.mem_range.mp h⟩

#print axioms reuse
#print axioms distinct
#print axioms pulseBudget
#print axioms unitFamily
#print axioms upper
#print axioms sharp

theorem unboundedLists (cost : Nat → Nat) (B : Nat)
    (rich : ∀ n, ∃ i, n ≤ i ∧ cost i ≤ B) (k n : Nat) :
    ∃ L : List Nat, L.Nodup ∧ L.length = k ∧ ∀ i ∈ L, n ≤ i ∧ cost i ≤ B := by
  induction k generalizing n with
  | zero => exact ⟨[], by simp⟩
  | succ k ih =>
    obtain ⟨j, hj, cj⟩ := rich n
    obtain ⟨L, nd, len, hL⟩ := ih (j+1)
    have notin : j ∉ L := by
      intro h
      have := (hL j h).1
      omega
    refine ⟨j :: L, List.nodup_cons.mpr ⟨notin, nd⟩, by simp [len], ?_⟩
    intro i hi
    rcases List.mem_cons.mp hi with e | e
    · subst i
      exact ⟨hj, cj⟩
    · have hi := (hL _ e).1
      exact ⟨by omega, (hL _ e).2⟩

theorem cap_iff (cost : Nat → Nat) (B : Nat) :
    (∃ K, ∀ L : List Nat, L.Nodup → (∀ i ∈ L, cost i ≤ B) → L.length ≤ K) ↔
    (∃ N, ∀ i, cost i ≤ B → i < N) := by
  constructor
  · rintro ⟨K, cap⟩
    apply Classical.byContradiction
    intro h
    have rich : ∀ n, ∃ i, n ≤ i ∧ cost i ≤ B := by
      intro n
      apply Classical.byContradiction
      intro hn
      apply h
      refine ⟨n, fun i ci => ?_⟩
      exact Nat.lt_of_not_ge (fun ge => hn ⟨i, ge, ci⟩)
    obtain ⟨L, nd, len, hL⟩ := unboundedLists cost B rich (K+1) 0
    have := cap L nd (fun i hi => (hL i hi).2)
    omega
  · rintro ⟨N, cut⟩
    exact ⟨N, upper cost B N cut⟩

#print axioms cap_iff

-- A cleared-denominator version of the last scalar step of the tail argument.
-- r is a squared norm bound. Each distinct pair has 2 * inner product < -gap.
theorem tailCap (r gap m : Nat) (g : 0 < gap)
    (pairBudget : m * (m - 1) * gap ≤ 2 * m * r) :
    m ≤ 1 + (2*r)/gap := by
  cases m with
  | zero => exact Nat.zero_le _
  | succ n =>
    have h : (n+1) * (n * gap) ≤ (n+1) * (2*r) := by
      simp only [Nat.succ_sub_one] at pairBudget
      rw [← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_comm (n+1) 2]
      exact pairBudget
    have h' := Nat.le_of_mul_le_mul_left h (Nat.succ_pos n)
    have h'' := (Nat.le_div_iff_mul_le g).mpr h'
    omega

-- k = n+1, n > 0. The simplex condition n * price < (n+1) * E
-- remains strict at the limit price and for a small excess.
theorem simplexSlack (n excess E : Nat) (h : n * excess < E) :
    n * (E + excess) < (n+1) * E := by
  rw [Nat.mul_add, Nat.add_mul, Nat.one_mul]
  omega

#print axioms tailCap
#print axioms simplexSlack

end Causal.Physical
