import Mathlib
/-!
A carrier with contents S in a fixed room meets known equipment. `next a s` = content left in the room,
`out a s` = what leaves the room and is read, when equipment a was sent in. Equipment is chosen, definite and known.
`keep`: what stays together with what leaves determines what was there (contact without loss). -/
open Finset
variable {S A O : Type*}

/-- everything that leaves the room during the experiment w -/
def outs (next : A → S → S) (out : A → S → O) : List A → S → List O
  | [], _ => []
  | a :: w, s => out a s :: outs next out w (next a s)

/-- the content at the end -/
def last (next : A → S → S) : List A → S → S
  | [], s => s
  | a :: w, s => last next w (next a s)

variable (next : A → S → S) (out : A → S → O)

lemma outs_append (w v : List A) (s : S) :
    outs next out (w ++ v) s = outs next out w s ++ outs next out v (last next w s) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp [outs, last, ih]

lemma outs_length (w : List A) (s : S) : (outs next out w s).length = w.length := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp [outs, ih]

lemma nothing_lost (keep : ∀ a s t, next a s = next a t → out a s = out a t → s = t) (w : List A) :
    ∀ s t, last next w s = last next w t → outs next out w s = outs next out w t → s = t := by
  induction w with
  | nil => intro s t h _; exact h
  | cons a w ih =>
    intro s t h k
    simp only [outs, List.cons.injEq] at k
    exact keep a s t (ih _ _ h k.2) k.1

/-- **Copying.** Contacts without loss, known equipment: if every two contents are told apart by some experiment
(a different one for each pair, perhaps), then one single experiment tells all contents apart. So all questions
that known equipment can ask have a joint answer, and nothing excludes anything. -/
theorem one_experiment_tells_all [Fintype S]
    (keep : ∀ a s t, next a s = next a t → out a s = out a t → s = t)
    (tell : ∀ s t, s ≠ t → ∃ w, outs next out w s ≠ outs next out w t) :
    ∃ w, Function.Injective (outs next out w) := by
  classical
  let bad : List A → Finset (S × S) := fun w =>
    univ.filter fun q => q.1 ≠ q.2 ∧ outs next out w q.1 = outs next out w q.2
  suffices h : ∀ n w, (bad w).card ≤ n → ∃ w, Function.Injective (outs next out w) from h _ [] le_rfl
  intro n
  induction n with
  | zero =>
    intro w hw
    refine ⟨w, fun s t e => ?_⟩
    by_contra ne
    have : (s, t) ∈ bad w := by simp [bad, ne, e]
    rw [card_eq_zero.1 (Nat.le_zero.1 hw)] at this
    simp at this
  | succ n ih =>
    intro w hw
    by_cases inj : Function.Injective (outs next out w)
    · exact ⟨w, inj⟩
    · simp only [Function.Injective, not_forall] at inj
      obtain ⟨s, t, e, ne⟩ := inj
      obtain ⟨v, hv⟩ := tell _ _ fun h => ne (nothing_lost next out keep w s t h e)
      refine ih (w ++ v) (Nat.le_of_lt_succ (lt_of_lt_of_le (card_lt_card ?_) hw))
      refine ⟨fun q hq => ?_, fun hsub => ?_⟩
      · simp only [bad, mem_filter, mem_univ, true_and, outs_append] at hq ⊢
        exact ⟨hq.1, (List.append_inj hq.2 (by simp [outs_length])).1⟩
      · have h1 : (s, t) ∈ bad w := by simp [bad, ne, e]
        have h2 := hsub h1
        simp only [bad, mem_filter, mem_univ, true_and, outs_append] at h2
        exact hv (List.append_inj h2.2 (by simp [outs_length])).2

/-- the smallest way out by loss: three contents, two questions, each merges two contents -/
def mNext : Bool → Fin 3 → Fin 3
  | true, s => if s = 0 then 0 else 1
  | false, s => if s = 2 then 2 else 0
def mOut : Bool → Fin 3 → Bool
  | true, s => s = 0
  | false, s => s = 2

/-- every two contents can be told apart, yet no experiment, however long, tells all three apart -/
theorem loss_excludes :
    (∀ s t : Fin 3, s ≠ t → ∃ w, outs mNext mOut w s ≠ outs mNext mOut w t) ∧
    ∀ w, ¬ Function.Injective (outs mNext mOut w) := by
  constructor
  · intro s t h
    by_cases k : mOut true s = mOut true t
    · refine ⟨[false], ?_⟩; revert h k; fin_cases s <;> fin_cases t <;> decide
    · exact ⟨[true], by simpa [outs] using k⟩
  · rintro (_ | ⟨a, w⟩) h
    · exact absurd (h (a₁ := 0) (a₂ := 1) rfl) (by decide)
    · cases a
      · exact absurd (h (a₁ := 0) (a₂ := 1) (by simp [outs, mNext, mOut])) (by decide)
      · exact absurd (h (a₁ := 1) (a₂ := 2) (by simp [outs, mNext, mOut])) (by decide)

#print axioms one_experiment_tells_all
#print axioms loss_excludes
