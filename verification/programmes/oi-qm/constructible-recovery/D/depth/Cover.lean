import Mix
/-! Counting distinct inputs covered by a bounded book of possible outputs.
An accepted entry means the output is in the required support. -/
namespace Cover
open Orders

abbrev Predicates := Nat → Nat → Prop

open Classical in
noncomputable def mark (p : Prop) : Nat := if p then 1 else 0

def seen (ok : Predicates) (t x : Nat) := ∃ i, i < t ∧ ok i x

noncomputable def amount (n : Nat) (p : Nat → Prop) := pref (fun x => mark (p x)) n

theorem mono (n : Nat) (p q : Nat → Prop) (h : ∀ x, x < n → (p x → q x)) :
    amount n p ≤ amount n q := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ t ih =>
    have f := ih (fun x hx => h x (by omega))
    unfold amount at f ⊢
    simp only [pref]
    apply Nat.add_le_add f
    have s := h t (by omega)
    unfold mark
    split <;> split <;> first | omega | contradiction | exact False.elim (by solve_by_elim)

theorem max_count (n : Nat) (p : Nat → Prop) : amount n p ≤ n := by
  unfold amount
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [pref]
    unfold mark at *
    split <;> omega

theorem one (n a : Nat) (an : a < n) : amount n (fun y => a = y) = 1 := by
  have f : ∀ t, amount t (fun y => a = y) = if a < t then 1 else 0 := by
    intro t
    induction t with
    | zero => simp [amount,pref]
    | succ t ih =>
      unfold amount at *
      rw [pref,ih]
      unfold mark
      repeat' first | omega | split
  simpa [an] using f n

theorem add (n t : Nat) (b : Predicates) :
    amount n (seen b (t+1)) + amount n (fun x => seen b t x ∧ b t x) =
    amount n (seen b t) + amount n (b t) := by
  have h : ∀ x, seen b (t+1) x ↔ seen b t x ∨ b t x := by
    intro x
    constructor
    · rintro ⟨i,it,p⟩
      by_cases e : i = t
      · subst i; exact Or.inr p
      exact Or.inl ⟨i,by omega,p⟩
    · rintro (⟨i,it,p⟩|p)
      · exact ⟨i,by omega,p⟩
      · exact ⟨t,by omega,p⟩
  unfold amount
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pref,h n] at ih ⊢
    have f : mark (seen b t n ∨ b t n) + mark (seen b t n ∧ b t n) =
        mark (seen b t n) + mark (b t n) := by
      by_cases x : seen b t n <;> by_cases y : b t n <;> simp [mark,x,y]
    omega

theorem zero (n : Nat) (p : Nat → Prop) (h : ∀ x, ¬p x) : amount n p = 0 := by
  unfold amount
  induction n with
  | zero => rfl
  | succ n ih => rw [pref,ih]; simp [mark,h]

theorem bound (n k g free cost : Nat) (ok : Predicates) (cls : Nat → Nat)
    (classes : ∀ i, i < k → cls i < g)
    (size : ∀ i, i < k → amount n (ok i) ≤ free+cost)
    (overlap : ∀ i j, i < j → j < k → cls i = cls j →
      cost ≤ amount n (fun x => ok i x ∧ ok j x)) :
    amount n (seen ok k) ≤ k*free + g*cost := by
  let used : Predicates := fun i z => cls i = z
  have h : ∀ t, t ≤ k → amount n (seen ok t) ≤ t * free + amount g (seen used t) * cost := by
    intro t
    induction t with
    | zero =>
      intro _
      rw [zero n _ (by simp [seen])]
      omega
    | succ t ih =>
      intro tk
      have l := ih (by omega)
      have a := add n t ok
      have b := add g t used
      have u : amount g (used t) = 1 := one g _ (classes t tk)
      have w := size t tk
      rw [Nat.succ_mul t]
      by_cases e : seen used t (cls t)
      · obtain ⟨i,it,c⟩ := e
        have p := overlap i t it tk c
        have q := mono n (fun x => ok i x ∧ ok t x) (fun x => seen ok t x ∧ ok t x)
          (fun _ _ z => ⟨⟨i,it,z.1⟩,z.2⟩)
        have l' := mono g (seen used t) (seen used (t+1))
          (by intro x _ r; obtain ⟨j,s,f⟩ := r; exact ⟨j,by omega,f⟩)
        have h' := Nat.mul_le_mul_right cost l'
        omega
      · have z : amount g (fun x => seen used t x ∧ used t x) = 0 := by
          apply zero
          rintro x ⟨v,d⟩
          change cls t = x at d
          subst x
          exact e v
        rw [show amount g (seen used (t+1)) = amount g (seen used t) + 1 by omega,Nat.succ_mul]
        omega
  exact Nat.le_trans (h k (Nat.le_refl k))
    (Nat.add_le_add_left (Nat.mul_le_mul_right _ (max_count g (seen used k))) _)

theorem either (n : Nat) (p q : Nat → Prop) :
    amount n (fun x => p x ∨ q x) + amount n (fun x => p x ∧ q x) =
    amount n p + amount n q := by
  unfold amount
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pref] at ih ⊢
    have f : mark (p n ∨ q n) + mark (p n ∧ q n) =
        mark (p n) + mark (q n) := by
      by_cases x : p n <;> by_cases y : q n <;> simp [mark,x,y]
    omega

theorem list_upper (n : Nat) (s : List Nat) :
    amount n (fun x => x ∈ s) ≤ s.length := by
  induction s with
  | nil => rw [zero n _ (by simp)]; simp
  | cons a t ih =>
    have h := either n (fun x => a = x) (fun x => x ∈ t)
    have e : amount n (fun x => a = x) ≤ 1 := by
      by_cases f : a < n
      · exact Nat.le_of_eq (one n a f)
      have u := mono n (fun x => a = x) (fun _ => False) (by intros; omega)
      rw [zero _ (fun _ => False) (by simp)] at u
      omega
    have g : (fun x => x ∈ a :: t) = (fun x => a = x ∨ x ∈ t) := by
      funext x; simp [eq_comm]
    rw [g,List.length_cons]
    omega

theorem distinct (n a b : Nat) (an : a < n) (bn : b < n) (ne : a ≠ b)
    (p : Nat → Prop) (pa : p a) (pb : p b) : 2 ≤ amount n p := by
  have h := either n (fun x => a = x) (fun x => b = x)
  rw [one _ _ an,one _ _ bn,zero _ (fun x => a = x ∧ b = x) (by intro; omega)] at h
  have z := mono n (fun x => a = x ∨ b = x) p (by
    intro x _ q
    rcases q with u|u <;> subst x <;> assumption)
  omega

end Cover
