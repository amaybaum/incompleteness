/-! Services judged on the observer's own transcript. Core Lean only. -/
structure Obs (S I O : Type) where
  start : S
  out : S → O
  next : S → I → S

variable {S I O : Type}

/-- run against a fixed list of inputs: transcript of (output, input), oldest last -/
def Obs.run (M : Obs S I O) : List I → S × List (O × I)
  | [] => (M.start, [])
  | i :: h => let r := M.run h; (M.next r.1 i, (M.out r.1, i) :: r.2)

/-- a world: what it may send next after a given transcript (chances play no role) -/
abbrev World (I O : Type) := List (O × I) → O → I → Prop

inductive Reach (M : Obs S I O) (W : World I O) : S → List (O × I) → Prop
  | nil : Reach M W M.start []
  | step {s t i} : Reach M W s t → W t (M.out s) i → Reach M W (M.next s i) ((M.out s, i) :: t)

def Robust (M : Obs S I O) (V : List (O × I) → Prop) := ∀ h, V (M.run h).2
def Lasts (M : Obs S I O) (W : World I O) (V : List (O × I) → Prop) := ∀ s t, Reach M W s t → V t

theorem reach_run (M : Obs S I O) (W) {s t} (r : Reach M W s t) : ∃ h, M.run h = (s, t) := by
  induction r with
  | nil => exact ⟨[], rfl⟩
  | @step s t i _ _ ih => obtain ⟨h, e⟩ := ih; exact ⟨i :: h, by simp [Obs.run, e]⟩

/-- whatever answers the world gives, with whatever links between them -/
theorem robust_lasts (M : Obs S I O) (V) (h : Robust M V) (W) : Lasts M W V := by
  intro s t r; obtain ⟨l, e⟩ := reach_run M W r; have := h l; rw [e] at this; exact this

theorem lasts_everywhere_iff (M : Obs S I O) (V) : (∀ W, Lasts M W V) ↔ Robust M V := by
  refine ⟨fun h l => ?_, fun h W => robust_lasts M V h W⟩
  have : ∀ l : List I, Reach M (fun _ _ _ => True) (M.run l).1 (M.run l).2 := by
    intro l; induction l with
    | nil => exact .nil
    | cons i h ih => exact .step ih trivial
  exact h _ _ _ (this l)

/-- a condition true in the middle of a chain and false at both ends is neither
kept by adding resources nor kept by removing them -/
theorem middle {α : Type} (le : α → α → Prop) (P : α → Prop) {c q b : α} (cq : le c q)
    (qb : le q b) (hq : P q) (hc : ¬ P c) (hb : ¬ P b) :
    ¬ (∀ x y, le x y → P x → P y) ∧ ¬ (∀ x y, le x y → P y → P x) :=
  ⟨fun h => hb (h _ _ qb hq), fun h => hc (h _ _ cq hq)⟩

/-- 2√2 is not a ratio of whole numbers: `m² = 8 n²` only for zero -/
theorem no_ratio (n : Nat) : ∀ m, m * m = 8 * (n * n) → n = 0 := by
  induction n using Nat.strongRecOn with
  | _ n ih =>
    intro m h
    have m2 : m % 2 = 0 := by
      rcases Nat.mod_two_eq_zero_or_one m with a | a
      · exact a
      · have : (m * m) % 2 = 1 := by rw [Nat.mul_mod, a]
        omega
    obtain ⟨k, rfl⟩ : ∃ k, m = 2 * k := ⟨m / 2, by omega⟩
    have h1 : k * k = 2 * (n * n) := by
      have : 2 * k * (2 * k) = 4 * (k * k) := by simp [Nat.mul_comm, Nat.mul_left_comm, ← Nat.mul_assoc]
      omega
    have k2 : k % 2 = 0 := by
      rcases Nat.mod_two_eq_zero_or_one k with a | a
      · exact a
      · have : (k * k) % 2 = 1 := by rw [Nat.mul_mod, a]
        omega
    obtain ⟨j, rfl⟩ : ∃ j, k = 2 * j := ⟨k / 2, by omega⟩
    have h2 : n * n = 2 * (j * j) := by
      have : 2 * j * (2 * j) = 4 * (j * j) := by simp [Nat.mul_comm, Nat.mul_left_comm, ← Nat.mul_assoc]
      omega
    have n2 : n % 2 = 0 := by
      rcases Nat.mod_two_eq_zero_or_one n with a | a
      · exact a
      · have : (n * n) % 2 = 1 := by rw [Nat.mul_mod, a]
        omega
    by_cases z : n = 0
    · exact z
    · obtain ⟨i, rfl⟩ : ∃ i, n = 2 * i := ⟨n / 2, by omega⟩
      have h3 : j * j = 2 * (i * i) := by
        have : 2 * i * (2 * i) = 4 * (i * i) := by simp [Nat.mul_comm, Nat.mul_left_comm, ← Nat.mul_assoc]
        omega
      have := ih i (by omega) (2 * j) (by
        have : 2 * j * (2 * j) = 4 * (j * j) := by simp [Nat.mul_comm, Nat.mul_left_comm, ← Nat.mul_assoc]
        omega)
      omega
#print axioms robust_lasts
#print axioms lasts_everywhere_iff
#print axioms middle
#print axioms no_ratio
