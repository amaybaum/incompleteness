import Mathlib
/-! S2. What a reversible device can know about itself: counting. `step` is a bijection of the finite set of states Part × Rest. -/
namespace Self
open Function
variable {M K S W : Type*}

/-- **A part that determines the whole.** `U`: the states still possible. If the part `m` determines the whole state on U, U has at most as many states as the part. -/
theorem part_knows_whole [Fintype M] [DecidableEq M] [DecidableEq K] (U : Finset (M × K)) (dec : M → M × K) (h : ∀ s ∈ U, dec s.1 = s) :
    U.card ≤ Fintype.card M := by
  classical
  have : Set.InjOn Prod.fst (U : Set (M × K)) := by
    intro a ha b hb e; rw [← h a ha, ← h b hb, e]
  simpa using (Finset.card_le_card_of_injOn (t := (Finset.univ : Finset M)) Prod.fst (by simp) this)

/-- the bound is reached: the graph of any function of the part -/
theorem reached [Fintype M] [DecidableEq M] [DecidableEq K] (f : M → K) :
    (Finset.univ.image fun m => (m, f m)).card = Fintype.card M ∧ ∀ s ∈ Finset.univ.image (fun m => (m, f m)), (fun m => (m, f m)) s.1 = s := by
  refine ⟨by rw [Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).1)]; rfl, ?_⟩
  intro s hs; obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hs; rfl

/-- **Closed device, any number of steps, no stipulation at launch.** U = the states possible at the start. If after n steps some part determines the
whole, then U already had at most as many states as this part: measuring itself does not reduce what is possible. -/
theorem closed_device [Fintype M] [DecidableEq M] [DecidableEq K] (step : M × K → M × K) (inj : Injective step) (n : ℕ)
    (U : Finset (M × K)) (dec : M → M × K) (h : ∀ s ∈ U, dec (step^[n] s).1 = step^[n] s) : U.card ≤ Fintype.card M := by
  classical
  have := part_knows_whole (U.image step^[n]) dec (by
    intro s hs; obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hs; exact h u hu)
  rwa [Finset.card_image_of_injective _ (inj.iterate n)] at this

/-- **Total ignorance never learns.** If every state of the closed device is equally possible at the start, then after n steps every reading m of any part
leaves every state of the rest exactly equally possible (exactly one initial state leads to each pair). -/
theorem never_learns [Finite M] [Finite K] (step : M × K → M × K) (inj : Injective step) (n : ℕ) (m : M) (k : K) : ∃! s, step^[n] s = (m, k) :=
  ((Finite.injective_iff_bijective.mp (inj.iterate n)).existsUnique (m, k))

/-- **No reset is permanent in a closed device.** If some property v of the state (e.g. the value of one cell) differs for two possible initial states,
it differs again at arbitrarily late steps. -/
theorem no_permanent_reset [Finite S] {V : Type*} (step : S → S) (inj : Injective step) (v : S → V) (a b : S) (ne : v a ≠ v b) (n0 : ℕ) :
    ∃ n ≥ n0, v (step^[n] a) ≠ v (step^[n] b) := by
  obtain ⟨p, hp, h⟩ : ∃ p > 0, step^[p] = id := by
    have := Fintype.ofFinite S
    classical
    let σ : Equiv.Perm S := Equiv.ofBijective step (Finite.injective_iff_bijective.mp inj)
    refine ⟨orderOf σ, orderOf_pos σ, ?_⟩
    have : ∀ n : ℕ, ((σ^n : Equiv.Perm S) : S → S) = step^[n] := by
      intro n; rw [Equiv.Perm.iterate_eq_pow σ n |>.symm]; rfl
    rw [← this, pow_orderOf_eq_one]; rfl
  refine ⟨p * n0, by nlinarith, ?_⟩
  rw [Function.iterate_mul, h, Function.iterate_id]; exact ne

/-- **Price of a reset.** Part P (states possible at the start: U, all told apart) and everything else W, in one known state w0 or one of the set A of unknown ones.
If after the reversible process P is in one fixed state, W must be able to hold |U|·|A| states. -/
theorem reset_price {P : Type*} [Fintype W] [DecidableEq W] [DecidableEq P] (T : P × W → P × W) (inj : Injective T) (U : Finset P) (A : Finset W)
    (p0 : P) (h : ∀ p ∈ U, ∀ w ∈ A, (T (p, w)).1 = p0) : U.card * A.card ≤ Fintype.card W := by
  rw [← Finset.card_product, ← Finset.card_univ]
  refine Finset.card_le_card_of_injOn (fun s => (T s).2) (by simp) ?_
  rintro ⟨p, w⟩ hs ⟨p', w'⟩ hs' e
  simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe] at hs hs'
  exact inj (Prod.ext ((h p hs.1 w hs.2).trans (h p' hs'.1 w' hs'.2).symm) e)

/-- **Knowledge without any raw value.** If the set U of possible worlds is unchanged by a renaming g that commutes with the dynamics and moves
the value of the cell, then at no step is the value of that cell the same for all worlds of U. -/
theorem never_raw {V : Type*} (step g : S → S) (com : ∀ s, step (g s) = g (step s)) (v : S → V) (mv : ∀ s, v (g s) ≠ v s)
    (U : Set S) (hU : ∀ s ∈ U, g s ∈ U) (ne : U.Nonempty) (n : ℕ) : ¬ ∃ c, ∀ s ∈ U, v (step^[n] s) = c := by
  rintro ⟨c, h⟩
  obtain ⟨s, hs⟩ := ne
  have e : step^[n] (g s) = g (step^[n] s) := (Function.Commute.iterate_left (f := step) (g := g) com n) s
  have := h _ (hU s hs); rw [e] at this
  exact mv _ (this.trans (h s hs).symm)
/-- ... and no reading that is itself unchanged by g can tell which member of the pair s, g s is the case. -/
theorem gauge {V : Type*} (step g : S → S) (com : ∀ s, step (g s) = g (step s)) (r : S → V) (inv : ∀ s, r (g s) = r s) (s : S) (n : ℕ) :
    r (step^[n] (g s)) = r (step^[n] s) := by
  rw [(Function.Commute.iterate_left (f := step) (g := g) com n) s, inv]
end Self
#print axioms Self.part_knows_whole
#print axioms Self.closed_device
#print axioms Self.never_learns
#print axioms Self.no_permanent_reset
#print axioms Self.reset_price
#print axioms Self.never_raw
#print axioms Self.gauge
