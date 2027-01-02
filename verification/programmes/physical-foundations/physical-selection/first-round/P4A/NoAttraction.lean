import Mathlib
/-! Counting all states of a reversible world gives no attraction, at any distance, for any law.
`V` cells (or cell-slices), `Q` values per cell. -/
namespace NoAttraction
open Classical

variable {V Q : Type*}

/-- `P` reads only the cells in `A`. -/
def ReadsOnly (A : Set V) (P : (V → Q) → Prop) : Prop :=
  ∀ s t : V → Q, (∀ v ∈ A, s v = t v) → (P s ↔ P t)

/-- exchange the contents of `B` between two worlds -/
noncomputable def swp (B : Set V) (p : (V → Q) × (V → Q)) : (V → Q) × (V → Q) :=
  (fun v => if v ∈ B then p.2 v else p.1 v, fun v => if v ∈ B then p.1 v else p.2 v)

theorem swp_swp (B : Set V) (p : (V → Q) × (V → Q)) : swp B (swp B p) = p := by
  ext v <;> by_cases h : v ∈ B <;> simp [swp, h]

/-- Body one on `A` and body two on `B`: the count factorises exactly. -/
theorem factorise [Fintype V] [Fintype Q] {A B : Set V} (hAB : Disjoint A B)
    {P R : (V → Q) → Prop} (hP : ReadsOnly A P) (hR : ReadsOnly B R) :
    Fintype.card {s : V → Q // P s ∧ R s} * Fintype.card (V → Q)
      = Fintype.card {s : V → Q // P s} * Fintype.card {s : V → Q // R s} := by
  rw [← Fintype.card_prod, ← Fintype.card_prod]
  have key1 : ∀ s t : V → Q, P (swp B (s, t)).1 ↔ P s := fun s t => hP _ _ (by
    intro v hv
    have : v ∉ B := fun h => (Set.disjoint_left.mp hAB) hv h
    simp [swp, this])
  have key2 : ∀ s t : V → Q, R (swp B (s, t)).2 ↔ R s := fun s t => hR _ _ (by
    intro v hv; simp [swp, hv])
  have key3 : ∀ s t : V → Q, R (swp B (s, t)).1 ↔ R t := fun s t => hR _ _ (by
    intro v hv; simp [swp, hv])
  refine Fintype.card_congr
    { toFun := fun x => (⟨(swp B (x.1.1, x.2)).1, (key1 _ _).2 x.1.2.1⟩,
                         ⟨(swp B (x.1.1, x.2)).2, (key2 _ _).2 x.1.2.2⟩)
      invFun := fun y => (⟨(swp B (y.1.1, y.2.1)).1, (key1 _ _).2 y.1.2, (key3 _ _).2 y.2.2⟩,
                          (swp B (y.1.1, y.2.1)).2)
      left_inv := ?_
      right_inv := ?_ }
  · rintro ⟨⟨s, hs⟩, t⟩
    have := swp_swp B (s, t)
    simp only [Prod.mk.eta]
    ext v
    · simpa using congrFun (congrArg Prod.fst this) v
    · simpa using congrFun (congrArg Prod.snd this) v
  · rintro ⟨⟨s, hs⟩, ⟨t, ht⟩⟩
    have := swp_swp B (s, t)
    simp only [Prod.mk.eta]
    ext v
    · simpa using congrFun (congrArg Prod.fst this) v
    · simpa using congrFun (congrArg Prod.snd this) v

/-- Under a law with a reversal `r`, as many states go from `X` to `Y` in `n` ticks
as from the reversed `Y` to the reversed `X`: no net approach. -/
theorem no_net_approach {S : Type*} [Fintype S] (f : Equiv.Perm S) (r : S → S)
    (hr : ∀ s, r (r s) = s) (hf : ∀ s, f (r (f s)) = r s) (n : ℕ) (X Y : S → Prop) :
    Fintype.card {s // X s ∧ Y ((f ^ n) s)}
      = Fintype.card {s // Y (r s) ∧ X (r ((f ^ n) s))} := by
  have hn : ∀ n : ℕ, ∀ s, (f ^ n) (r ((f ^ n) s)) = r s := by
    intro n; induction n with
    | zero => intro s; simp
    | succ n ih =>
      intro s
      have h1 : (f ^ (n+1)) s = f ((f ^ n) s) := by rw [pow_succ']; rfl
      have h2 : ∀ t, (f ^ (n+1)) t = (f ^ n) (f t) := by intro t; rw [pow_succ]; rfl
      rw [h1, h2, hf, ih]
  refine Fintype.card_congr
    { toFun := fun s => ⟨r ((f ^ n) s.1), by rw [hr]; exact s.2.2, by rw [hn, hr]; exact s.2.1⟩
      invFun := fun s => ⟨r ((f ^ n) s.1), s.2.2, by rw [hn]; exact s.2.1⟩
      left_inv := fun s => by ext; simp [hn, hr]
      right_inv := fun s => by ext; simp [hn, hr] }
end NoAttraction
#print axioms NoAttraction.factorise
#print axioms NoAttraction.no_net_approach
