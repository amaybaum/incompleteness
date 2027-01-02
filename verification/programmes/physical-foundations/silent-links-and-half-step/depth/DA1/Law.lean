import Mathlib
set_option linter.unusedSectionVars false
/-! The law side. `H`: contents of B's half. A contact `i` with a device whose contents are known: `f i h = (what is left, note)`. -/
namespace Law
open Finset
variable {H I N : Type*}

/-- run a list of contacts; keep all notes -/
def run (f : I → H → H × N) : List I → H → H × List N
  | [], h => (h, [])
  | i :: l, h => ((run f l (f i h).1).1, (f i h).2 :: (run f l (f i h).1).2)

theorem run_inj (f : I → H → H × N) (hf : ∀ i, Function.Injective (f i)) (l : List I) : Function.Injective (run f l) := by
  induction l with
  | nil => intro a b h; simpa [run] using h
  | cons i l ih =>
    intro a b h
    simp only [run, Prod.mk.injEq, List.cons.injEq] at h
    exact hf i (Prod.ext (ih (Prod.ext h.1 h.2.2)) h.2.1)

/-- a plan: contacts, then go on according to the notes -/
inductive Plan (I N : Type*)
  | stop : Plan I N
  | go : List I → (List N → Plan I N) → Plan I N

def notes (f : I → H → H × N) : Plan I N → H → List (List N)
  | .stop, _ => []
  | .go l next, h => (run f l h).2 :: notes f (next (run f l h).2) (run f l h).1

/-- **Nothing lost, nothing dead: everything can be read.** If each contact (with known device) is one-to-one from the content
to (rest, note), and any two contents are told apart by SOME sequence of contacts, then ONE plan reads the content completely. -/
theorem read_all [DecidableEq H] (f : I → H → H × N) (hf : ∀ i, Function.Injective (f i))
    (apart : ∀ h h', h ≠ h' → ∃ l, (run f l h).2 ≠ (run f l h').2) :
    ∀ (c : ℕ) (C : Finset H), C.card ≤ c → ∃ p : Plan I N, Set.InjOn (notes f p) C := by
  classical
  intro c; induction c with
  | zero => intro C hC; refine ⟨.stop, ?_⟩; rw [card_eq_zero.1 (Nat.le_zero.1 hC)]; simp
  | succ c ih =>
    intro C hC
    by_cases h2 : ∃ h ∈ C, ∃ h' ∈ C, h ≠ h'
    · obtain ⟨h, hh, h', hh', hne⟩ := h2
      obtain ⟨l, hl⟩ := apart h h' hne
      let R : List N → Finset H := fun ν => (C.filter fun g => (run f l g).2 = ν).image fun g => (run f l g).1
      have small : ∀ ν, (R ν).card ≤ c := by
        intro ν
        have : (C.filter fun g => (run f l g).2 = ν) ⊂ C := by
          refine filter_ssubset.2 ?_
          by_cases e : (run f l h).2 = ν
          · exact ⟨h', hh', fun e' => hl (e.trans e'.symm)⟩
          · exact ⟨h, hh, e⟩
        have := card_lt_card this
        exact card_image_le.trans (by omega)
      choose p hp using fun ν => ih (R ν) (small ν)
      refine ⟨.go l p, ?_⟩
      intro g hg g' hg' e
      simp only [notes, List.cons.injEq] at e
      obtain ⟨e1, e2⟩ := e
      rw [← e1] at e2
      have := hp _ (mem_coe.2 (mem_image.2 ⟨g, mem_filter.2 ⟨hg, rfl⟩, rfl⟩))
        (mem_coe.2 (mem_image.2 ⟨g', mem_filter.2 ⟨hg', e1.symm⟩, rfl⟩)) e2
      exact run_inj f hf l (Prod.ext this e1)
    · push Not at h2
      exact ⟨.stop, fun g hg g' hg' _ => h2 g hg g' hg'⟩

def sg (b : Bool) : ℝ := if b then -1 else 1

/-- **Law side of the exclusion.** B's answer draws only on his half (all else replaced by known contents). Contacts are one-to-one,
no two contents are dead to all contacts, and the notes of every plan are silent about A's question. Then S ≤ 2. -/
theorem no_late_link [Fintype H] [DecidableEq H] (f : I → H → H × N) (hf : ∀ i, Function.Injective (f i))
    (apart : ∀ h h', h ≠ h' → ∃ l, (run f l h).2 ≠ (run f l h').2)
    (q : Bool → Bool → H → ℝ) (hq : ∀ x a h, 0 ≤ q x a h) (q1 : ∀ x, ∑ h, ∑ a, q x a h = 1) (b : Bool → H → Bool)
    (silent : ∀ (p : Plan I N) (ν : List (List N)), ∑ h, (∑ a, q false a h) * (open Classical in if notes f p h = ν then 1 else 0)
      = ∑ h, (∑ a, q true a h) * (open Classical in if notes f p h = ν then 1 else 0)) :
    let E := fun x y => ∑ h, ∑ a, q x a h * (sg a * sg (b y h))
    E false false + E false true + E true false - E true true ≤ 2 := by
  classical
  obtain ⟨p, hp⟩ := read_all f hf apart _ univ le_rfl
  have same : ∀ h, ∑ a, q false a h = ∑ a, q true a h := by
    intro h
    have key : ∀ x, ∑ g, (∑ a, q x a g) * (if notes f p g = notes f p h then (1:ℝ) else 0) = ∑ a, q x a h := by
      intro x; rw [sum_eq_single h]
      · simp
      · intro g _ hg
        have : notes f p g ≠ notes f p h := fun e => hg (hp (by simp) (by simp) e)
        simp [this]
      · simp
    have := silent p (notes f p h)
    rw [← key false, ← key true]; convert this
  intro E
  have : E false false + E false true + E true false - E true true ≤ ∑ h, 2 * ∑ a, q false a h := by
    simp only [E]
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_le_sum fun h _ => ?_
    have s := same h
    have p1 := hq false false h; have p2 := hq false true h; have p3 := hq true false h; have p4 := hq true true h
    simp only [Fintype.sum_bool] at s ⊢
    cases b false h <;> cases b true h <;> simp [sg] <;> linarith
  rw [← mul_sum, q1] at this; linarith

/-- **Far known cells keep the rest at home.** World = half `h` and everything else at known contents `w0`. One step is one-to-one;
the far part after it is `far0`, whatever `h` (else someone there sees that B has asked). Then the near part alone fixes `h`. -/
theorem stays_home {W Near Far : Type*} (step : H × W → Near × Far) (inj : Function.Injective step) (w0 : W) (far0 : Far)
    (quiet : ∀ h, (step (h, w0)).2 = far0) : Function.Injective fun h => (step (h, w0)).1 := by
  intro h h' e
  have := inj (a₁ := (h, w0)) (a₂ := (h', w0)) (Prod.ext e ((quiet h).trans (quiet h').symm))
  exact (Prod.mk.inj this).1

/-- **Additive laws.** What a content turns into doesn't depend on any arrangement around it: no exchange at a chosen time. -/
theorem additive {S : Type*} [AddCommGroup S] (F : S →+ S) (t : ℕ) (arrangement content : S) :
    F^[t] (arrangement + content) - F^[t] arrangement = F^[t] content := by
  have : ∀ t (u v : S), F^[t] (u + v) = F^[t] u + F^[t] v := by
    intro t; induction t with
    | zero => simp
    | succ t ih => intro u v; simp [Function.iterate_succ_apply, map_add, ih]
  rw [this]; abel
end Law

#print axioms Law.read_all
#print axioms Law.no_late_link
#print axioms Law.stays_home
#print axioms Law.additive
