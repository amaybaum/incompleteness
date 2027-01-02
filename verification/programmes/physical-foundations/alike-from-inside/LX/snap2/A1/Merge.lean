/-! A1.  A law without dice: if contents that somebody could tell apart never become alike (given the record), then one plan that decides as it goes tells everything that can be told.  Core Lean.
Z: joint contents of everything in reach (links included, any number), A: acts, O: records.  `law a z`: the record and the contents afterwards. -/
namespace Merge
variable {Z A O : Type} (law : A → Z → O × Z)
inductive Plan (A O : Type) | stop | ask (a : A) (next : O → Plan A O)
open Plan
def rec_ : Plan A O → Z → List O | stop, _ => [] | ask a n, z => (law a z).1 :: rec_ (n (law a z).1) (law a z).2
def fin_ : Plan A O → Z → Z | stop, z => z | ask a n, z => fin_ (n (law a z).1) (law a z).2
/-- no plan whatever tells the two contents apart -/
def Alike (z z' : Z) : Prop := ∀ p : Plan A O, rec_ law p z = rec_ law p z'
/-- go on after p with a plan that may depend on all records -/
def bind : Plan A O → (List O → Plan A O) → Plan A O | stop, k => k [] | ask a n, k => ask a fun o => bind (n o) fun w => k (o :: w)
theorem rec_bind (p : Plan A O) : ∀ k z, rec_ law (bind p k) z = rec_ law p z ++ rec_ law (k (rec_ law p z)) (fin_ law p z) := by
  induction p with
  | stop => intro k z; rfl
  | ask a n ih => intro k z; simp only [bind, rec_, fin_, List.cons_append, ih]
theorem prefix_ (p : Plan A O) : ∀ z z' u u', rec_ law p z ++ u = rec_ law p z' ++ u' → rec_ law p z = rec_ law p z' ∧ u = u' := by
  induction p with
  | stop => intro z z' u u' h; exact ⟨rfl, h⟩
  | ask a n ih =>
    intro z z' u u' h; simp only [rec_, List.cons_append, List.cons.injEq] at h ⊢
    have e := h.1; have t := h.2; rw [← e] at t ⊢; exact ⟨⟨rfl, (ih _ _ _ _ _ t).1⟩, (ih _ _ _ _ _ t).2⟩
/-- contents that can be told apart don't become alike by an act that gave the same record -/
def NoMerge : Prop := ∀ a z z', (law a z).1 = (law a z').1 → Alike law (law a z).2 (law a z').2 → Alike law z z'
theorem along (nm : NoMerge law) (p : Plan A O) : ∀ z z', rec_ law p z = rec_ law p z' → Alike law (fin_ law p z) (fin_ law p z') → Alike law z z' := by
  induction p with
  | stop => intro z z' _ h; exact h
  | ask a n ih =>
    intro z z' h g; simp only [rec_, List.cons.injEq] at h; simp only [fin_] at g
    refine nm a z z' h.1 ?_; have t := h.2; rw [← h.1] at t g; exact ih _ _ _ t g
/-- **Nothing merges ⇒ one plan tells everything that any plan could tell**, for every finite list of contents -/
theorem one_plan (nm : NoMerge law) : ∀ n (L : List Z), L.length ≤ n → ∃ p : Plan A O, ∀ z ∈ L, ∀ z' ∈ L, rec_ law p z = rec_ law p z' → Alike law z z' := by
  classical
  intro n; induction n with
  | zero => intro L h; refine ⟨stop, fun z m => ?_⟩; have : L = [] := List.length_eq_zero_iff.1 (Nat.le_zero.1 h); simp [this] at m
  | succ n ih =>
    intro L hL
    by_cases all : ∀ z ∈ L, ∀ z' ∈ L, Alike law z z'
    · exact ⟨stop, fun z m z' m' _ => all z m z' m'⟩
    · have ⟨x, mx, y, my, hxy⟩ : ∃ x, x ∈ L ∧ ∃ y, y ∈ L ∧ ¬ Alike law x y := by
        apply Classical.byContradiction; intro c; apply all; intro z m z' m'
        exact Classical.byContradiction fun h => c ⟨z, m, z', m', h⟩
      have ⟨q, hq⟩ : ∃ q : Plan A O, rec_ law q x ≠ rec_ law q y := Classical.byContradiction fun c => hxy fun p => Classical.byContradiction fun h => c ⟨p, h⟩
      let part (w : List O) := (L.filter fun z => decide (rec_ law q z = w))
      have short : ∀ w, (part w).length ≤ n := by
        intro w
        have lt : (part w).length < L.length := by
          by_cases hx : rec_ law q x = w
          · exact List.length_filter_lt_length_iff_exists.2 ⟨y, my, by simpa using fun h => hq (hx.trans h.symm)⟩
          · exact List.length_filter_lt_length_iff_exists.2 ⟨x, mx, by simpa using hx⟩
        omega
      have ch : ∀ w, ∃ p : Plan A O, ∀ z ∈ (part w).map (fin_ law q), ∀ z' ∈ (part w).map (fin_ law q), rec_ law p z = rec_ law p z' → Alike law z z' :=
        fun w => ih _ (by simpa using short w)
      refine ⟨bind q fun w => Classical.choose (ch w), fun z m z' m' h => ?_⟩
      rw [rec_bind, rec_bind] at h
      have ⟨e, t⟩ := prefix_ law q _ _ _ _ h
      rw [← e] at t
      refine along law nm q z z' e (Classical.choose_spec (ch (rec_ law q z)) _ ?_ _ ?_ t)
      · exact List.mem_map_of_mem (List.mem_filter.2 ⟨m, by simp⟩)
      · exact List.mem_map_of_mem (List.mem_filter.2 ⟨m', by simp [e]⟩)
/-- what was told apart stays so if the acts can be undone without giving up the record -/
theorem undo_no_merge (back : ∀ a o, ∃ p : Plan A O, ∀ z, (law a z).1 = o → fin_ law p (law a z).2 = z) : NoMerge law := by
  intro a z z' e h p
  have ⟨b, hb⟩ := back a (law a z).1
  have k := h (bind b fun _ => p)
  rw [rec_bind, rec_bind, hb z rfl, hb z' e.symm] at k
  exact (prefix_ law b _ _ _ _ k).2
/-- a small world where two contents merge: reading shows a and sets the hidden bit to 0; the turn exchanges the bits.  No plan tells all four contents, though every two can be told apart. -/
def moore : Bool → Bool × Bool → Bool × (Bool × Bool) | true, (a, _) => (a, (a, false)) | false, (a, h) => (false, (h, a))
theorem moore_pairs : ∀ a h a' h' : Bool, (a, h) ≠ (a', h') → rec_ moore (ask true fun _ => stop) (a, h) ≠ rec_ moore (ask true fun _ => stop) (a', h') ∨
    rec_ moore (ask false fun _ => ask true fun _ => stop) (a, h) ≠ rec_ moore (ask false fun _ => ask true fun _ => stop) (a', h') := by decide
theorem moore_hides (p : Plan Bool Bool) : ∃ z z' : Bool × Bool, z ≠ z' ∧ rec_ moore p z = rec_ moore p z' := by
  induction p with
  | stop => exact ⟨(true, true), (false, false), by decide, rfl⟩
  | ask a n ih => cases a with
    | true => exact ⟨(false, false), (false, true), by decide, rfl⟩
    | false =>
      have ⟨z, z', d, e⟩ := ih false
      exact ⟨(z.2, z.1), (z'.2, z'.1), fun h => d (Prod.ext (Prod.mk.inj h).2 (Prod.mk.inj h).1), by simp only [rec_, moore]; rw [e]⟩
theorem moore_merges : ¬ NoMerge moore := by
  intro nm; have h := nm true (false, false) (false, true) rfl (fun _ => rfl) (ask false fun _ => ask true fun _ => stop); exact absurd h (by decide)
end Merge
#print axioms Merge.one_plan
#print axioms Merge.undo_no_merge
#print axioms Merge.moore_pairs
#print axioms Merge.moore_hides
#print axioms Merge.moore_merges
