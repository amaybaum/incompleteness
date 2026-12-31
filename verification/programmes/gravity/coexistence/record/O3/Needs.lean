import Mathlib
/-! O3.  What is necessary, whatever the method (copies, code, gates, voters, a reader who sees the whole world). -/
namespace Needs

/-- the two worlds agree outside a list of at most n cells -/
def Within {C V : Type*} (n : ℕ) (s s' : C → V) : Prop := ∃ E : List C, E.length ≤ n ∧ ∀ c, c ∉ E → s c = s' c

theorem midpoint {C V : Type*} (k : ℕ) (s s' : C → V) (h : Within (2*k) s s') : ∃ e, Within k s e ∧ Within k s' e := by
  classical
  obtain ⟨E, hE, h⟩ := h
  refine ⟨fun c => if c ∈ E.take k then s' c else s c, ⟨E.take k, by simp, fun c hc => by simp [hc]⟩,
    ⟨E.drop k, by simp; omega, fun c hc => ?_⟩⟩
  by_cases q : c ∈ E.take k
  · simp [q]
  · have : c ∉ E := fun m => by
      rw [← List.take_append_drop k E, List.mem_append] at m
      exact m.elim q hc
    simp [q, h c this]

/-- **Necessary for every method.** `later` = everything that happens after the tick of the errors (rule, gates, voters, supplies)
together with any reader of the whole world.  If k wrong cells never change what is read, two messages differ in more than
2k cells at that tick. -/
theorem must_be_apart {C V M : Type*} (k : ℕ) (start : M → C → V) (later : (C → V) → M)
    (survives : ∀ m e, Within k (start m) e → later e = m) {m m' : M} (ne : m ≠ m') : ¬ Within (2*k) (start m) (start m') := by
  intro h
  obtain ⟨e, a, b⟩ := midpoint k _ _ h
  exact ne ((survives m e a).symm.trans (survives m' e b))

/-- **Amount of redundancy.** N two-valued cells, one possible wrong cell: M messages need M(N+1) ≤ 2^N. -/
theorem amount {N : ℕ} {M : Type*} [Fintype M] (start : M → Fin N → Bool) (later : (Fin N → Bool) → M)
    (survives : ∀ m e, Within 1 (start m) e → later e = m) : Fintype.card M * (N+1) ≤ 2^N := by
  classical
  let hit : M × Option (Fin N) → (Fin N → Bool) := fun p => match p.2 with
    | none => start p.1
    | some i => Function.update (start p.1) i (!start p.1 i)
  have w : ∀ p, Within 1 (start p.1) (hit p) := by
    rintro ⟨m, _ | i⟩
    · exact ⟨[], by simp, fun _ _ => rfl⟩
    · refine ⟨[i], by simp, fun c hc => ?_⟩
      simp only [List.mem_singleton] at hc
      simp [hit, Function.update_of_ne hc]
  have inj : Function.Injective hit := by
    rintro ⟨m, a⟩ ⟨m', a'⟩ h
    have e : m = m' := by rw [← survives m _ (w (m, a)), h]; exact survives m' _ (w (m', a'))
    subst e
    congr 1
    rcases a with _ | i <;> rcases a' with _ | j
    · rfl
    · have := congrFun h j; simp [hit] at this
    · have := congrFun h i; simp [hit] at this
    · by_cases q : i = j
      · rw [q]
      · have := congrFun h i; simp [hit, Function.update_of_ne q] at this
  have := Fintype.card_le_of_injective hit inj
  simpa [Fintype.card_prod, Fintype.card_option] using this

section supply
variable {Mem Out A E : Type*}
/-- n rounds: in round i the memory is hit by fault e i, then the reversible step runs; `Out` is everything outside -/
def outs (step : Mem × Out → Mem × Out) (bad : E → Mem) (sup : A → Out) : (n : ℕ) → (Fin n → E) → A → Out
  | 0, _, a => sup a
  | n+1, e, a => (step (bad (e (Fin.last n)), outs step bad sup n (fun i => e i.castSucc) a)).2

/-- **The outside pays for every round.** `step`: the (injective) dynamics of one round.  `bad e`: the memory after fault e, different
faults giving different memories.  `sup a`: the outside at the start, not known more precisely than "one of A".
If after every round the memory is back in the same state `good`, then |A|·|E|^n ≤ |Out|. -/
theorem outside_pays [Fintype Out] [Fintype A] [Fintype E] (step : Mem × Out → Mem × Out) (inj : Function.Injective step)
    (bad : E → Mem) (hb : Function.Injective bad) (sup : A → Out) (hs : Function.Injective sup) (good : Mem) (n : ℕ)
    (restored : ∀ i < n, ∀ (e : Fin (i+1) → E) a, (step (bad (e (Fin.last i)), outs step bad sup i (fun j => e j.castSucc) a)).1 = good) :
    Fintype.card A * Fintype.card E ^ n ≤ Fintype.card Out := by
  have key : ∀ m ≤ n, Function.Injective (fun p : A × (Fin m → E) => outs step bad sup m p.2 p.1) := by
    intro m
    induction m with
    | zero =>
      rintro _ ⟨a, e⟩ ⟨a', e'⟩ h
      exact Prod.ext (hs h) (Subsingleton.elim _ _)
    | succ m ih =>
      rintro hm ⟨a, e⟩ ⟨a', e'⟩ h
      have r := restored m (by omega) e a
      have r' := restored m (by omega) e' a'
      have q := inj (Prod.ext (r.trans r'.symm) h)
      have q1 := hb (Prod.ext_iff.1 q).1
      have q2 := @ih (by omega) (a, fun j => e j.castSucc) (a', fun j => e' j.castSucc) (Prod.ext_iff.1 q).2
      obtain ⟨rfl, q3⟩ := Prod.ext_iff.1 q2
      refine Prod.ext rfl (funext fun i => ?_)
      induction i using Fin.lastCases with
      | last => exact q1
      | cast j => exact congrFun q3 j
  have := Fintype.card_le_of_injective _ (key n le_rfl)
  simpa [Fintype.card_prod] using this
end supply
end Needs
#print axioms Needs.must_be_apart
#print axioms Needs.amount
#print axioms Needs.outside_pays
