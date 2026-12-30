import Mathlib
/-!
Budget theorems for repair under a reversible second-order nearest-neighbour rule
x_{t+1}(i) = F i x_t - x_{t-1}(i)  on any graph and any finite alphabet.
Part 1: counting (exact repair).  Part 2: departure from uniformity under noise.
-/
open Finset Function
namespace Repair

section counting
variable {S Q : Type*} [AddCommGroup Q]

/-- one tick on the pair (older slice, newer slice) -/
def step (F : S → (S → Q) → Q) (s : (S → Q) × (S → Q)) : (S → Q) × (S → Q) :=
  (s.2, fun i => F i s.2 - s.1 i)

theorem step_injective (F : S → (S → Q) → Q) : Injective (step F) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ h
  simp only [step, Prod.mk.injEq] at h
  obtain ⟨rfl, h⟩ := h
  have : a = a' := by
    funext i; have := congrFun h i; simpa using this
  simp [this]

/-- agreement of two states on a set of sites, both slices -/
def Agree (V : Set S) (s s' : (S → Q) × (S → Q)) : Prop := ∀ i ∈ V, s.1 i = s'.1 i ∧ s.2 i = s'.2 i

variable (F : S → (S → Q) → Q) (nb : S → Set S)
  (hF : ∀ i x y, (∀ j ∈ nb i, x j = y j) → F i x = F i y)
include hF

/-- Outward: the outside learns about V only through the boundary set D. -/
theorem outward (V D : Set S) (hD : ∀ i ∉ V, ∀ j ∈ nb i, j ∈ V → j ∈ D)
    (s s' : (S → Q) × (S → Q)) (h0 : Agree Vᶜ s s') (T : ℕ)
    (hb : ∀ t < T, ∀ j ∈ D, ((step F)^[t] s).2 j = ((step F)^[t] s').2 j) :
    Agree Vᶜ ((step F)^[T] s) ((step F)^[T] s') := by
  induction T with
  | zero => simpa using h0
  | succ T ih =>
    have ih' := ih (fun t ht => hb t (by omega))
    intro i hi
    rw [iterate_succ_apply', iterate_succ_apply']
    refine ⟨(ih' i hi).2, ?_⟩
    have : F i ((step F)^[T] s).2 = F i ((step F)^[T] s').2 := by
      apply hF; intro j hj
      by_cases hjV : j ∈ V
      · exact hb T (by omega) j (hD i hi j hj hjV)
      · exact (ih' j hjV).2
    simp [step, this, (ih' i hi).1]

/-- Inward, read backwards: the past of V is fixed by its present and the history of the outer boundary. -/
theorem inward (V D : Set S) (hD : ∀ i ∈ V, ∀ j ∈ nb i, j ∉ V → j ∈ D)
    (s s' : (S → Q) × (S → Q)) (T : ℕ)
    (hT : Agree V ((step F)^[T] s) ((step F)^[T] s'))
    (hb : ∀ t < T, ∀ j ∈ D, ((step F)^[t] s).2 j = ((step F)^[t] s').2 j) :
    Agree V s s' := by
  induction T with
  | zero => simpa using hT
  | succ T ih =>
    apply ih _ (fun t ht => hb t (by omega))
    intro i hi
    have h2 : ∀ k ∈ V, ((step F)^[T] s).2 k = ((step F)^[T] s').2 k := by
      intro k hk; have := (hT k hk).1; rwa [iterate_succ_apply', iterate_succ_apply'] at this
    refine ⟨?_, h2 i hi⟩
    have h1 := (hT i hi).2
    rw [iterate_succ_apply', iterate_succ_apply'] at h1
    have : F i ((step F)^[T] s).2 = F i ((step F)^[T] s').2 := by
      apply hF; intro j hj
      by_cases hjV : j ∈ V
      · exact h2 j hjV
      · exact hb T (by omega) j (hD i hi j hj hjV)
    simpa [step, this] using h1

/-- **Surface bound for exact repair.** A family E of states that agree outside V at time 0 and agree on V
at time T (whatever error V had, V is back in one and the same content) has at most |Q|^(T*|D|) members, for D either
the inner boundary (sites of V with a neighbour outside) or the outer one. No assumption on the surroundings. -/
theorem repair_surface [Fintype Q] [DecidableEq S] (V : Set S) (D : Finset S)
    (hD : (∀ i ∉ V, ∀ j ∈ nb i, j ∈ V → j ∈ D) ∨ (∀ i ∈ V, ∀ j ∈ nb i, j ∉ V → j ∈ D))
    (E : Finset ((S → Q) × (S → Q))) (T : ℕ)
    (h0 : ∀ s ∈ E, ∀ s' ∈ E, Agree Vᶜ s s')
    (hT : ∀ s ∈ E, ∀ s' ∈ E, Agree V ((step F)^[T] s) ((step F)^[T] s')) :
    E.card ≤ Fintype.card Q ^ (T * D.card) := by
  classical
  let H : ((S → Q) × (S → Q)) → (Fin T × D → Q) := fun s k => ((step F)^[k.1] s).2 k.2
  have inj : Set.InjOn H E := by
    intro s hs s' hs' h
    have hb : ∀ t < T, ∀ j ∈ (D : Set S), ((step F)^[t] s).2 j = ((step F)^[t] s').2 j := by
      intro t ht j hj; exact congrFun h (⟨t, ht⟩, ⟨j, by simpa using hj⟩)
    have full : ∀ u u' : (S → Q) × (S → Q), Agree V u u' → Agree Vᶜ u u' → u = u' := by
      intro u u' h1 h2
      ext i <;> by_cases hi : i ∈ V
      · exact (h1 i hi).1
      · exact (h2 i hi).1
      · exact (h1 i hi).2
      · exact (h2 i hi).2
    rcases hD with hD | hD
    · have := outward F nb hF V D hD s s' (h0 s hs s' hs') T hb
      exact (step_injective F).iterate T (full _ _ (hT s hs s' hs') this)
    · exact full _ _ (inward F nb hF V D hD s s' T (hT s hs s' hs') hb) (h0 s hs s' hs')
  calc E.card = (E.image H).card := (card_image_of_injOn inj).symm
    _ ≤ Fintype.card (Fin T × D → Q) := card_le_univ _
    _ = _ := by simp
end counting

section rounds
/-- repeated repair: `g (e, x)` is the outside after the device, hit by e in outside x, has been restored -/
def rounds {Er X : Type*} (g : Er × X → X) (x0 : X) : List Er → X
  | [] => x0
  | e :: l => g (e, rounds g x0 l)

/-- If one round is injective (it is: the device ends in a fixed content and the global map is injective),
the outside keeps the complete list of all errors ever repaired. -/
theorem rounds_injective {Er X : Type*} (g : Er × X → X) (hg : Injective g) (x0 : X) :
    ∀ l l' : List Er, l.length = l'.length → rounds g x0 l = rounds g x0 l' → l = l'
  | [], [], _, _ => rfl
  | e :: l, e' :: l', hl, h => by
    have h' := hg h
    simp only [Prod.mk.injEq] at h'
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
    rw [h'.1, rounds_injective g hg x0 l l' hl h'.2]
  | [], _ :: _, hl, _ => by simp at hl
  | _ :: _, [], hl, _ => by simp at hl

/-- n repaired errors out of a set Er need at least |Er|^n different states of the reachable outside -/
theorem rounds_card {Er X : Type*} [Fintype Er] [DecidableEq X] (g : Er × X → X) (hg : Injective g)
    (x0 : X) (n : ℕ) (Y : Finset X) (hY : ∀ l : List Er, l.length = n → rounds g x0 l ∈ Y) :
    Fintype.card Er ^ n ≤ Y.card := by
  classical
  have := Finset.card_le_card_of_injOn (s := (univ : Finset (List.Vector Er n))) (t := Y)
    (fun v => rounds g x0 v.1) (fun v _ => hY v.1 v.2)
    (fun v _ v' _ h => Subtype.ext (rounds_injective g hg x0 v.1 v'.1 (v.2.trans v'.2.symm) h))
  simpa using this

/-- one round: any injective world map W on Dev × Out that restores the device to d₁ gives an injective g -/
theorem round_injective {Dev X : Type*} (W : Dev × X → Dev × X) (hW : Injective W) (Er : Set Dev) (d₁ : Dev)
    (h : ∀ e ∈ Er, ∀ x, (W (e, x)).1 = d₁) : Injective (fun p : Er × X => (W (p.1.1, p.2)).2) := by
  rintro ⟨e, x⟩ ⟨e', x'⟩ hh
  have : W (e.1, x) = W (e'.1, x') := Prod.ext ((h _ e.2 _).trans (h _ e'.2 _).symm) hh
  have := hW this
  simp only [Prod.mk.injEq] at this
  exact Prod.ext (Subtype.ext this.1) this.2
end rounds
end Repair
#print axioms Repair.repair_surface
#print axioms Repair.rounds_card
#print axioms Repair.round_injective
