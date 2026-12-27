import InterventionNecessity

/-!
# Intervened statistics of a reversible description: sufficiency, horizons, couplings (#1741, REV-OBS)

Setting and notation as in `InterventionNecessity`.

Contents.
* `exists_perm_records_eq`: if a key `κ` of the states determines the depth-`d` response tree and
  the fibres of `κ ∘ F` and `κ` have equal sizes, some bijection `φ` of the same `V × H` has
  exactly `F`'s visible records, pointwise, for every word of length at most `d + 1`, under any
  intervention maps (permutations or writes). With `κ` the response tree itself this is the tree
  condition (`exists_perm_of_tree`).
* Passive experiments (one letter acting as the identity): `passive_iff` — at every horizon,
  `F`'s rooted trajectory law is that of a uniform-prior finite bijection on some carrier iff it
  satisfies the stationarity condition, iff a bijection of the same `V × H` has the same visible
  records pointwise.
* All horizons: `exists_forall_of_finite` (pigeonhole over the finitely many bijections) gives one
  bijection for every horizon when the condition holds at every horizon (`passive_all_horizons`,
  `tree_all_horizons`).
* `visible_factor_records`: if the visible output depends only on the visible input through a
  bijection `f`, the bijection `f × id` has `F`'s records pointwise for every alphabet and every
  word; such an `F` is indistinguishable at every horizon in every family. Hidden-sector merges
  (`hidMerge`) are of this kind.
* `six_passive_matches`: the six-state map is matched pointwise at every horizon, passively, by
  its partner bijection.
* The coupling invariant, `|V| = 2`, `𝔈_perm`: `couplingCond_of_bijective`,
  `couplingCond_of_matches`. `fc` on `Fin 2 × Fin 4` satisfies the stationarity condition at
  horizon `2`, is matched at horizon `1`, and fails the coupling invariant (`fc_statCond_two`,
  `fc_matches_one`, `fc_not_couplingCond`), so the stationarity condition is not sufficient for a
  reversible description in `𝔈_perm` (`statCond_not_sufficient`).

Scope: finite carriers, rooted preparations, the uniform prior.
-/

namespace OIBridge
namespace InterventionRealization

open Finset InterventionNecessity ForwardRootedReturn ForwardChannel ForwardOrder

section Trees

variable {V H A : Type*}

/-- The response tree of depth `d`: the visible value after every word of length at most `d`. -/
def tree (G : V × H → V × H) (τ : A → V → V) (d : ℕ) (z : V × H) : List A → Option V :=
  fun w => if w.length ≤ d then some (run G τ w z).1 else none

theorem record_eq_of_tree (G : V × H → V × H) (τ : A → V → V) :
    ∀ (w : List A) (d : ℕ) (z z' : V × H), tree G τ d z = tree G τ d z' → w.length ≤ d →
      record G τ w z = record G τ w z'
  | [], d, z, z', h, _ => by
      have := congrFun h []
      simp only [tree, List.length_nil, Nat.zero_le, if_true, Option.some.injEq] at this
      show [z.1] = [z'.1]
      rw [show z.1 = z'.1 from this]
  | a :: w, d, z, z', h, hw => by
      obtain ⟨d', rfl⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by simp at hw; omega⟩
      have h0 := congrFun h []
      simp only [tree, List.length_nil, Nat.zero_le, if_true, Option.some.injEq] at h0
      have h0' : z.1 = z'.1 := h0
      rw [record_cons, record_cons, h0']
      congr 1
      refine record_eq_of_tree G τ w d' _ _ ?_ (by simp at hw; omega)
      funext w'
      have := congrFun h (a :: w')
      simp only [tree, List.length_cons, Nat.add_le_add_iff_right] at this ⊢
      split_ifs with hw'
      · simp only [if_pos hw'] at this
        have e : (run G τ w' (G (τ a z.1, z.2))).1 = (run G τ w' (G (τ a z'.1, z'.2))).1 :=
          Option.some.inj this
        rw [h0'] at e
        rw [e]
      · rfl

theorem record_cons_eq (G : V × H → V × H) (τ : A → V → V) {w₁ w₂ : List A} {z z' : V × H}
    (h : record G τ (w₁ ++ w₂) z = record G τ (w₁ ++ w₂) z') : (run G τ w₁ z).1 = (run G τ w₁ z').1 := by
  induction w₁ generalizing z z' with
  | nil =>
      obtain ⟨r, hr⟩ := record_head G τ w₂ z
      obtain ⟨r', hr'⟩ := record_head G τ w₂ z'
      rw [List.nil_append, hr, hr'] at h
      exact (List.cons.inj h).1
  | cons a w ih =>
      rw [List.cons_append, record_cons, record_cons] at h
      obtain ⟨h1, h2⟩ := List.cons.inj h
      rw [h1] at h2
      have := ih h2
      show (run G τ w (G (τ a z.1, z.2))).1 = (run G τ w (G (τ a z'.1, z'.2))).1
      rw [h1]; exact this

variable [Fintype V] [DecidableEq V] [Fintype H]

omit [DecidableEq V] in
/-- **Sufficiency through a key.** Let `κ` be a key of the states that determines the depth-`d`
response tree. If `κ ∘ F` and `κ` have fibres of equal sizes, some bijection `φ` of `V × H` has
exactly `F`'s visible records, pointwise, for every word of length at most `d + 1`. -/
theorem exists_perm_records_eq {C : Type*} (F : V × H → V × H) (τ : A → V → V) (d : ℕ)
    (κ : V × H → C) (hκ : ∀ z z', κ z = κ z' → tree F τ d z = tree F τ d z')
    (hfib : ∀ c, Nat.card {z // κ (F z) = c} = Nat.card {z // κ z = c}) :
    ∃ φ : Equiv.Perm (V × H), ∀ w : List A, w.length ≤ d + 1 → ∀ z,
      record (φ : V × H → V × H) τ w z = record F τ w z := by
  have e : ∀ c, {z // κ (F z) = c} ≃ {z // κ z = c} := fun c =>
    Classical.choice (Finite.card_eq.1 (hfib c))
  let φ : Equiv.Perm (V × H) := Equiv.ofFiberEquiv e
  have hφ : ∀ z, κ (φ z) = κ (F z) := fun z => Equiv.ofFiberEquiv_map e z
  refine ⟨φ, ?_⟩
  intro w
  induction w with
  | nil => intro _ z; rfl
  | cons a w ih =>
      intro hw z
      rw [record_cons, record_cons]
      congr 1
      rw [ih (by simp at hw; omega)]
      exact record_eq_of_tree F τ w d _ _ (hκ _ _ (hφ _)) (by simp at hw; omega)

omit [DecidableEq V] in
/-- **The tree condition.** If the depth-`d` response trees of `F z` and of `z` have the same
distribution over `V × H`, some bijection of `V × H` has `F`'s records pointwise up to `d + 1`. -/
theorem exists_perm_of_tree (F : V × H → V × H) (τ : A → V → V) (d : ℕ)
    (hfib : ∀ c, Nat.card {z // tree F τ d (F z) = c} = Nat.card {z // tree F τ d z = c}) :
    ∃ φ : Equiv.Perm (V × H), ∀ w : List A, w.length ≤ d + 1 → ∀ z,
      record (φ : V × H → V × H) τ w z = record F τ w z :=
  exists_perm_records_eq F τ d (tree F τ d) (fun _ _ h => h) hfib

omit [Fintype V] in
/-- Pointwise equal records give equal statistics. -/
theorem matches_of_records_eq (F : V × H → V × H) (φ : Equiv.Perm (V × H)) (τ : A → V → V) (K : ℕ)
    (h : ∀ w : List A, w.length ≤ K → ∀ z, record (φ : V × H → V × H) τ w z = record F τ w z) :
    Matches F φ τ K := by
  intro w hw x r
  simp only [law, h w hw]

end Trees

/-! ### Passive experiments -/

section PassiveIff

variable {V H : Type} [Fintype V] [DecidableEq V] [Fintype H]

/-- The passive alphabet: one letter, acting as the identity. -/
def idτ : Unit → V → V := fun _ v => v

omit [Fintype V] [DecidableEq V] [Fintype H] in
theorem run_passive (G : V × H → V × H) : ∀ t (z : V × H),
    run G idτ (List.replicate t ()) z = G^[t] z
  | 0, _ => rfl
  | t + 1, z => by
      rw [List.replicate_succ, Function.iterate_succ_apply]
      exact run_passive G t (G z)

omit [Fintype V] [DecidableEq V] [Fintype H] in
theorem record_passive_map (G : V × H → V × H) : ∀ (w : List Unit) (z : V × H),
    record G idτ w z = (List.range (w.length + 1)).map fun k => (G^[k] z).1
  | [], _ => rfl
  | a :: w, z => by
      rw [record_cons, record_passive_map G w, List.length_cons]
      conv_rhs => rw [List.range_succ_eq_map, List.map_cons, List.map_map]
      congr 1

omit [Fintype V] [DecidableEq V] [Fintype H] in
theorem passive_key (F : V × H → V × H) (d : ℕ) (z z' : V × H)
    (h : record F idτ (List.replicate d ()) z = record F idτ (List.replicate d ()) z') :
    tree F idτ d z = tree F idτ d z' := by
  funext w
  simp only [tree]
  split_ifs with hw
  · have hw' : w = List.replicate w.length () := List.eq_replicate_iff.2 ⟨rfl, fun _ _ => rfl⟩
    have hsplit : List.replicate d () = w ++ List.replicate (d - w.length) () := by
      conv_lhs => rw [show d = w.length + (d - w.length) by omega]
      rw [List.replicate_add, ← hw']
    rw [hsplit] at h
    rw [record_cons_eq F idτ h]
  · rfl

theorem passive_fibres (F : V × H → V × H) (d : ℕ) (hs : StatCond F idτ (d + 1)) (c : List V) :
    Nat.card {z // record F idτ (List.replicate d ()) (F z) = c} =
      Nat.card {z // record F idτ (List.replicate d ()) z = c} := by
  classical
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_subtype,
    Fintype.card_subtype]
  rcases c with _ | ⟨y, u⟩
  · have hne : ∀ z : V × H, record F idτ (List.replicate d ()) z ≠ [] := by
      intro z; obtain ⟨r, hr⟩ := record_head F idτ (List.replicate d ()) z; rw [hr]; simp
    rw [Finset.filter_false_of_mem (fun z _ => hne _), Finset.filter_false_of_mem (fun z _ => hne _)]
  · have h := hs () (Function.bijective_id) (List.replicate d ()) (by simp) y u
    rw [sum_cnt_eq_card, cnt_eq_card] at h
    convert h using 3 with z
    exact Iff.rfl

/-- **Passive characterization, every horizon.** For an update `F` on `V × H` and `K ≥ 1`, the
following are equivalent: some uniform-prior bijection of a finite nonempty `V × H'` reproduces
`F`'s passive statistics up to `K`; `F` satisfies the stationarity condition at `K`; some bijection
of `V × H` has `F`'s visible records pointwise for every passive word of length at most `K`. -/
theorem passive_iff [Nonempty H] (F : V × H → V × H) (d : ℕ) :
    ((∃ (H' : Type) (_ : Fintype H') (_ : Nonempty H') (φ : Equiv.Perm (V × H')),
        Matches F φ idτ (d + 1)) ↔ StatCond F idτ (d + 1)) ∧
    (StatCond F idτ (d + 1) ↔ ∃ φ : Equiv.Perm (V × H), ∀ w : List Unit, w.length ≤ d + 1 →
        ∀ z, record (φ : V × H → V × H) idτ w z = record F idτ w z) := by
  have suff : StatCond F idτ (d + 1) → ∃ φ : Equiv.Perm (V × H), ∀ w : List Unit,
      w.length ≤ d + 1 → ∀ z, record (φ : V × H → V × H) idτ w z = record F idτ w z :=
    fun hs => exists_perm_records_eq F idτ d _ (passive_key F d) (passive_fibres F d hs)
  refine ⟨⟨fun ⟨H', _, _, φ, hm⟩ => statCond_of_matches F φ idτ _ hm, fun hs => ?_⟩,
    ⟨suff, fun ⟨φ, hφ⟩ => statCond_of_matches F φ idτ _
      (matches_of_records_eq F φ idτ _ hφ)⟩⟩
  obtain ⟨φ, hφ⟩ := suff hs
  exact ⟨H, inferInstance, inferInstance, φ, matches_of_records_eq F φ idτ _ hφ⟩

end PassiveIff

/-! ### One bijection for every horizon -/

section AllHorizons

/-- **Pigeonhole over a finite set.** A property antitone in `d` that holds at every `d` for some
element of a finite set holds at every `d` for one element. -/
theorem exists_forall_of_finite {α : Type*} [Finite α] (P : ℕ → α → Prop)
    (hmono : ∀ d d' a, d ≤ d' → P d' a → P d a) (h : ∀ d, ∃ a, P d a) : ∃ a, ∀ d, P d a := by
  choose f hf using h
  obtain ⟨a, ha⟩ := Finite.exists_infinite_fiber f
  refine ⟨a, fun d => ?_⟩
  have hinf : (f ⁻¹' {a}).Infinite := Set.infinite_coe_iff.1 ha
  obtain ⟨d', hd', hdd'⟩ := hinf.exists_gt d
  have : f d' = a := hd'
  exact hmono d d' a hdd'.le (this ▸ hf d')

variable {V H : Type} [Fintype V] [DecidableEq V] [Fintype H]

/-- **Passive, all horizons (P2, finite carrier).** If `F` satisfies the stationarity condition at
every horizon, one bijection of `V × H` has `F`'s visible trajectory from every state at every
time. -/
theorem passive_all_horizons [Nonempty H] (F : V × H → V × H) (hs : ∀ K, StatCond F idτ K) :
    ∃ φ : Equiv.Perm (V × H), ∀ t z, (φ^[t] z).1 = (F^[t] z).1 := by
  have hex : ∀ d, ∃ φ : Equiv.Perm (V × H), ∀ w : List Unit, w.length ≤ d + 1 → ∀ z,
      record (φ : V × H → V × H) idτ w z = record F idτ w z :=
    fun d => ((passive_iff F d).2.1 (hs (d + 1)))
  obtain ⟨φ, hφ⟩ := exists_forall_of_finite _ (fun d d' _ hdd' h w hw => h w (by omega)) hex
  refine ⟨φ, fun t z => ?_⟩
  have := congrArg (fun l => l[t]?) (hφ t (List.replicate t ()) (by simp) z)
  simp only [record_passive_map, List.length_replicate, List.getElem?_map,
    List.getElem?_range (show t < t + 1 by omega), Option.map_some, Option.some.injEq] at this
  exact this

omit [DecidableEq V] in
/-- **Tree condition at every depth (P2, finite carrier).** One bijection of `V × H` has `F`'s
records pointwise for every word. -/
theorem tree_all_horizons {A : Type*} (F : V × H → V × H) (τ : A → V → V)
    (hfib : ∀ d c, Nat.card {z // tree F τ d (F z) = c} = Nat.card {z // tree F τ d z = c}) :
    ∃ φ : Equiv.Perm (V × H), ∀ w : List A, ∀ z,
      record (φ : V × H → V × H) τ w z = record F τ w z := by
  obtain ⟨φ, hφ⟩ := exists_forall_of_finite _ (fun d d' _ hdd' h w hw => h w (by omega))
    (fun d => exists_perm_of_tree F τ d (hfib d))
  exact ⟨φ, fun w z => hφ w.length w (by omega) z⟩

end AllHorizons

/-! ### Updates whose visible output depends on the visible input only -/

section VisibleFactor

variable {V H A : Type*}

theorem visible_factor_records (F G : V × H → V × H) (f : V → V) (hF : ∀ z, (F z).1 = f z.1)
    (hG : ∀ z, (G z).1 = f z.1) (τ : A → V → V) :
    ∀ (w : List A) (z z' : V × H), z.1 = z'.1 → record F τ w z = record G τ w z'
  | [], z, z', h => by show [z.1] = [z'.1]; rw [h]
  | a :: w, z, z', h => by
      rw [record_cons, record_cons, h]
      congr 1
      refine visible_factor_records F G f hF hG τ w _ _ ?_
      rw [hF, hG]

/-- **Visible-factor updates are indistinguishable.** If `(F z).1 = f z.1` for a bijection `f`,
the bijection `f × id` of the same carrier has `F`'s visible records pointwise for every
intervention alphabet (permutations or writes) and every word. -/
theorem visible_factor_indistinguishable (F : V × H → V × H) (f : V ≃ V)
    (hF : ∀ z, (F z).1 = f z.1) :
    ∃ φ : Equiv.Perm (V × H), ∀ (A : Type*) (τ : A → V → V) (w : List A) (z : V × H),
      record (φ : V × H → V × H) τ w z = record F τ w z :=
  ⟨f.prodCongr (Equiv.refl H), fun _ τ w z =>
    visible_factor_records _ F f (fun _ => rfl) hF τ w z z rfl⟩

/-- The hidden merge `(x, h) ↦ (x, a)` is indistinguishable from the identity in every family and
at every horizon. -/
theorem hidMerge_indistinguishable :
    ∃ φ : Equiv.Perm (Fin 2 × Fin 2), ∀ (A : Type) (τ : A → Fin 2 → Fin 2) (K : ℕ),
      Matches hidMerge φ τ K := by
  obtain ⟨φ, hφ⟩ := visible_factor_indistinguishable hidMerge (Equiv.refl _) (fun _ => rfl)
  exact ⟨φ, fun A τ K => matches_of_records_eq _ φ τ K fun w _ z => hφ A τ w z⟩

end VisibleFactor

/-! ### The six-state map, passive, every horizon -/

theorem record_passive_eq {V H : Type} (F G : V × H → V × H)
    (h : ∀ t z, (F^[t] z).1 = (G^[t] z).1) (w : List Unit) (z : V × H) :
    record F idτ w z = record G idτ w z := by
  rw [record_passive_map, record_passive_map]
  exact List.map_congr_left fun k _ => h k z

/-- **The six-state map is matched passively at every horizon** by its partner bijection, which has
the same visible trajectory from every state. -/
theorem six_passive_matches :
    ∀ K, Matches six (Equiv.ofBijective sixPartner (by decide)) idτ K := by
  intro K
  refine matches_of_records_eq _ _ idτ K fun w _ z => ?_
  exact (record_passive_eq six sixPartner six_visible_eq w z).symm

/-! ### The coupling invariant (`|V| = 2`, `𝔈_perm`) -/

section Coupling

variable {H : Type*} [Fintype H]

/-- Lower Fréchet bound, summed over the roots, of the joint response at visible value `y`. -/
noncomputable def loQ (G : Fin 2 × H → Fin 2 × H) (y : Fin 2) : ℚ :=
  ∑ x : Fin 2, max 0 (law G permτ [0, 1] x [x, y, 0] - law G permτ [0, 0] x [x, y, 1])

/-- Upper Fréchet bound, summed over the roots, of the joint response at visible value `y`. -/
noncomputable def hiQ (G : Fin 2 × H → Fin 2 × H) (y : Fin 2) : ℚ :=
  ∑ x : Fin 2, min (law G permτ [0, 0] x [x, y, 0]) (law G permτ [0, 1] x [x, y, 0])

/-- **Coupling condition.** The two Fréchet intervals of the joint response (to the identity and
to the flip) at the visible values `0` and `1` intersect. -/
def CouplingCond (G : Fin 2 × H → Fin 2 × H) : Prop := loQ G 0 ≤ hiQ G 1 ∧ loQ G 1 ≤ hiQ G 0

theorem cnt_two (G : Fin 2 × H → Fin 2 × H) (b x y s : Fin 2) :
    cnt G permτ [0, b] x [x, y, s] =
      (univ.filter fun h : H => (G (x, h)).1 = y ∧
        (G (permτ b (G (x, h)).1, (G (x, h)).2)).1 = s).card := by
  unfold cnt
  congr 1
  refine Finset.filter_congr fun h _ => ?_
  simp [record, permτ]

/-- The internal joint count: from the root `x`, first value `y`, and both responses `0`. -/
def jointCnt (G : Fin 2 × H → Fin 2 × H) (x y : Fin 2) : ℕ :=
  (univ.filter fun h : H => (G (x, h)).1 = y ∧ (G (y, (G (x, h)).2)).1 = 0 ∧
    (G (flip y, (G (x, h)).2)).1 = 0).card

theorem permτ_zero (v : Fin 2) : permτ 0 v = v := rfl
theorem permτ_one (v : Fin 2) : permτ 1 v = flip v := rfl

theorem jointCnt_le (G : Fin 2 × H → Fin 2 × H) (x y : Fin 2) :
    jointCnt G x y ≤ cnt G permτ [0, 0] x [x, y, 0] ∧
      jointCnt G x y ≤ cnt G permτ [0, 1] x [x, y, 0] ∧
      cnt G permτ [0, 1] x [x, y, 0] ≤ jointCnt G x y + cnt G permτ [0, 0] x [x, y, 1] := by
  classical
  rw [cnt_two, cnt_two, cnt_two]
  simp only [permτ_zero, permτ_one, jointCnt]
  refine ⟨Finset.card_le_card (Finset.subset_iff.2 ?_), Finset.card_le_card (Finset.subset_iff.2 ?_), ?_⟩
  · intro h hh
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hh ⊢
    obtain ⟨h1, h2, -⟩ := hh
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, ?_⟩
    rw [h1]; exact h2
  · intro h hh
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hh ⊢
    obtain ⟨h1, -, h3⟩ := hh
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, ?_⟩
    rw [h1]; exact h3
  · refine le_trans (Finset.card_le_card (Finset.subset_iff.2 ?_)) (Finset.card_union_le _ _)
    intro h hh
    have hh' := (Finset.mem_filter.1 hh).2
    obtain ⟨h1, h3⟩ := hh'
    rw [h1] at h3
    rw [Finset.mem_union]
    by_cases h0 : (G (y, (G (x, h)).2)).1 = 0
    · exact Or.inl (Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, h0, h3⟩)
    · refine Or.inr (Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, ?_⟩)
      rw [h1]
      revert h0
      generalize (G (y, (G (x, h)).2)).1 = v
      revert v; decide

theorem sum_jointCnt (φ : Equiv.Perm (Fin 2 × H)) (y : Fin 2) :
    ∑ x : Fin 2, jointCnt (φ : Fin 2 × H → Fin 2 × H) x y =
      (univ.filter fun g : H => (φ (y, g)).1 = 0 ∧ (φ (flip y, g)).1 = 0).card := by
  classical
  have step1 : ∑ x : Fin 2, jointCnt (φ : Fin 2 × H → Fin 2 × H) x y =
      (univ.filter fun z : Fin 2 × H => (φ z).1 = y ∧ (φ (y, (φ z).2)).1 = 0 ∧
        (φ (flip y, (φ z).2)).1 = 0).card := by
    rw [Finset.card_filter, Fintype.sum_prod_type]
    simp only [jointCnt, Finset.card_filter]
  have step2 : (univ.filter fun z : Fin 2 × H => (φ z).1 = y ∧ (φ (y, (φ z).2)).1 = 0 ∧
        (φ (flip y, (φ z).2)).1 = 0).card =
      (univ.filter fun w : Fin 2 × H => w.1 = y ∧ (φ (y, w.2)).1 = 0 ∧
        (φ (flip y, w.2)).1 = 0).card := by
    rw [Finset.card_filter, Finset.card_filter]
    exact Equiv.sum_comp φ (fun w : Fin 2 × H => if w.1 = y ∧ (φ (y, w.2)).1 = 0 ∧
      (φ (flip y, w.2)).1 = 0 then 1 else 0)
  have step3 : (univ.filter fun w : Fin 2 × H => w.1 = y ∧ (φ (y, w.2)).1 = 0 ∧
        (φ (flip y, w.2)).1 = 0).card =
      (univ.filter fun g : H => (φ (y, g)).1 = 0 ∧ (φ (flip y, g)).1 = 0).card := by
    rw [Finset.card_filter, Finset.card_filter, Fintype.sum_prod_type, Finset.sum_eq_single y]
    · simp
    · intro x _ hx; simp [hx]
    · intro h; exact absurd (mem_univ y) h
  rw [step1, step2, step3]

theorem sum_jointCnt_flip (φ : Equiv.Perm (Fin 2 × H)) (y : Fin 2) :
    ∑ x : Fin 2, jointCnt (φ : Fin 2 × H → Fin 2 × H) x y =
      ∑ x : Fin 2, jointCnt (φ : Fin 2 × H → Fin 2 × H) x (flip y) := by
  rw [sum_jointCnt, sum_jointCnt]
  have hff : flip (flip y) = y := by revert y; decide
  rw [hff]
  congr 1
  exact Finset.filter_congr fun g _ => and_comm

theorem coupling_bound [Nonempty H] (φ : Equiv.Perm (Fin 2 × H)) (y : Fin 2) :
    loQ (φ : Fin 2 × H → Fin 2 × H) y ≤ hiQ (φ : Fin 2 × H → Fin 2 × H) (flip y) := by
  have hc : (0 : ℚ) < Fintype.card H := by exact_mod_cast Fintype.card_pos
  have hlo : loQ (φ : Fin 2 × H → Fin 2 × H) y ≤
      ∑ x : Fin 2, (jointCnt (φ : Fin 2 × H → Fin 2 × H) x y : ℚ) / Fintype.card H := by
    refine Finset.sum_le_sum fun x _ => max_le (by positivity) ?_
    obtain ⟨-, -, h3⟩ := jointCnt_le (φ : Fin 2 × H → Fin 2 × H) x y
    rw [law_eq_cnt_div, law_eq_cnt_div, ← sub_div]
    refine div_le_div_of_nonneg_right ?_ hc.le
    have : (cnt (φ : Fin 2 × H → Fin 2 × H) permτ [0, 1] x [x, y, 0] : ℚ) ≤
        jointCnt (φ : Fin 2 × H → Fin 2 × H) x y + cnt (φ : Fin 2 × H → Fin 2 × H) permτ [0, 0] x [x, y, 1] := by
      exact_mod_cast h3
    linarith
  have hhi : ∑ x : Fin 2, (jointCnt (φ : Fin 2 × H → Fin 2 × H) x (flip y) : ℚ) / Fintype.card H ≤
      hiQ (φ : Fin 2 × H → Fin 2 × H) (flip y) := by
    refine Finset.sum_le_sum fun x _ => le_min ?_ ?_
    · obtain ⟨h1, -, -⟩ := jointCnt_le (φ : Fin 2 × H → Fin 2 × H) x (flip y)
      rw [law_eq_cnt_div]
      exact div_le_div_of_nonneg_right (by exact_mod_cast h1) hc.le
    · obtain ⟨-, h2, -⟩ := jointCnt_le (φ : Fin 2 × H → Fin 2 × H) x (flip y)
      rw [law_eq_cnt_div]
      exact div_le_div_of_nonneg_right (by exact_mod_cast h2) hc.le
  have heq : ∑ x : Fin 2, (jointCnt (φ : Fin 2 × H → Fin 2 × H) x y : ℚ) / Fintype.card H =
      ∑ x : Fin 2, (jointCnt (φ : Fin 2 × H → Fin 2 × H) x (flip y) : ℚ) / Fintype.card H := by
    rw [← Finset.sum_div, ← Finset.sum_div]
    congr 1
    exact_mod_cast sum_jointCnt_flip φ y
  linarith

/-- **The coupling invariant holds for every uniform-prior bijection** of `Fin 2 × H`, any finite
nonempty `H`. -/
theorem couplingCond_of_bijective [Nonempty H] (φ : Equiv.Perm (Fin 2 × H)) :
    CouplingCond (φ : Fin 2 × H → Fin 2 × H) :=
  ⟨coupling_bound φ 0, coupling_bound φ 1⟩

/-- **Necessity of the coupling invariant.** If some uniform-prior bijection of a finite nonempty
`Fin 2 × H'` reproduces `F`'s `𝔈_perm` statistics up to horizon `2`, `F` satisfies the coupling
condition. -/
theorem couplingCond_of_matches {H' : Type*} [Fintype H'] [Nonempty H']
    (F : Fin 2 × H → Fin 2 × H) (φ : Equiv.Perm (Fin 2 × H')) (hm : Matches F φ permτ 2) :
    CouplingCond F := by
  have e : ∀ b x y s : Fin 2, law F permτ [0, b] x [x, y, s] =
      law (φ : Fin 2 × H' → Fin 2 × H') permτ [0, b] x [x, y, s] :=
    fun b x y s => (hm [0, b] (by simp) x [x, y, s]).symm
  have hφ := couplingCond_of_bijective φ
  simp only [CouplingCond, loQ, hiQ, e] at hφ ⊢
  exact hφ

/-- The coupling countermodel on `Fin 2 × Fin 4`:
`(0,0),(0,3) ↦ (1,0)`, `(0,1),(0,2) ↦ (0,3)`, `(1,0),(1,1) ↦ (1,2)`, `(1,2),(1,3) ↦ (0,1)`. -/
def fc : Fin 2 × Fin 4 → Fin 2 × Fin 4 := fun z =>
  if z.1 = 0 then (if z.2 = 0 ∨ z.2 = 3 then (1, 0) else (0, 3))
  else (if z.2 = 0 ∨ z.2 = 1 then (1, 2) else (0, 1))

theorem fc_counts :
    cnt fc permτ [0, 1] 0 [0, 1, 0] = 0 ∧ cnt fc permτ [0, 1] 1 [1, 1, 0] = 2 ∧
    cnt fc permτ [0, 0] 0 [0, 1, 1] = 2 ∧ cnt fc permτ [0, 0] 1 [1, 1, 1] = 0 ∧
    cnt fc permτ [0, 0] 0 [0, 0, 0] = 0 ∧ cnt fc permτ [0, 0] 1 [1, 0, 0] = 2 ∧
    cnt fc permτ [0, 1] 0 [0, 0, 0] = 2 ∧ cnt fc permτ [0, 1] 1 [1, 0, 0] = 0 := by
  decide

/-- **The coupling countermodel fails the coupling invariant**: `loQ fc 1 = 1/2 > 0 = hiQ fc 0`. -/
theorem fc_not_couplingCond : ¬ CouplingCond fc := by
  rintro ⟨-, h⟩
  obtain ⟨c1, c2, c3, c4, c5, c6, c7, c8⟩ := fc_counts
  simp only [loQ, hiQ, Fin.sum_univ_two, law_eq_cnt_div, c1, c2, c3, c4, c5, c6, c7, c8,
    Fintype.card_fin] at h
  norm_num at h

/-- **The coupling countermodel satisfies the stationarity condition at horizon 2.** -/
theorem fc_statCond_two : StatCond fc permτ 2 := by
  intro a _ w hw y u
  rcases w with _ | ⟨b, _ | ⟨_, _⟩⟩
  · rcases u with _ | ⟨v, u⟩
    · revert a y; decide
    · have h1 : ∀ x : Fin 2, cnt fc permτ [a] x (x :: y :: v :: u) = 0 := by
        intro x; simp [cnt, record]
      have h2 : cnt fc permτ [] y (y :: v :: u) = 0 := by simp [cnt, record]
      simp [h1, h2]
  · rcases u with _ | ⟨v, _ | ⟨v', u⟩⟩
    · have h1 : ∀ x : Fin 2, cnt fc permτ [a, b] x [x, y] = 0 := by
        intro x; simp [cnt, record]
      have h2 : cnt fc permτ [b] y [y] = 0 := by simp [cnt, record]
      simp [h1, h2]
    · revert a b y v; decide
    · have h1 : ∀ x : Fin 2, cnt fc permτ [a, b] x (x :: y :: v :: v' :: u) = 0 := by
        intro x; simp [cnt, record]
      have h2 : cnt fc permτ [b] y (y :: v :: v' :: u) = 0 := by simp [cnt, record]
      simp [h1, h2]
  · simp at hw

/-- The bijection matching `fc` at horizon `1`: `(x, h) ↦ (x + h mod 2, h)`. -/
def fcOne : Fin 2 × Fin 4 → Fin 2 × Fin 4 := fun z =>
  (if (z.2 : ℕ) % 2 = 0 then z.1 else flip z.1, z.2)

theorem fcOne_bijective : Function.Bijective fcOne := by decide

/-- `fc` is matched at horizon `1` in every family. -/
theorem fc_matches_one {A : Type*} (τ : A → Fin 2 → Fin 2) :
    Matches fc (Equiv.ofBijective fcOne fcOne_bijective) τ 1 :=
  matches_one_of_counts _ _ τ (by decide)

/-- **Stationarity is not sufficient in `𝔈_perm`.** `fc` satisfies the stationarity condition at
horizon `2` and is matched at horizon `1`, yet no uniform-prior bijection of any finite nonempty
`Fin 2 × H'` reproduces its `𝔈_perm` statistics up to horizon `2`. -/
theorem statCond_not_sufficient :
    StatCond fc permτ 2 ∧ (∀ (H' : Type) [Fintype H'] [Nonempty H'] (φ : Equiv.Perm (Fin 2 × H')),
      ¬ Matches fc φ permτ 2) :=
  ⟨fc_statCond_two, fun _ _ _ φ hm => fc_not_couplingCond (couplingCond_of_matches fc φ hm)⟩

end Coupling

end InterventionRealization
end OIBridge

#print axioms OIBridge.InterventionRealization.record_eq_of_tree
#print axioms OIBridge.InterventionRealization.record_cons_eq
#print axioms OIBridge.InterventionRealization.exists_perm_records_eq
#print axioms OIBridge.InterventionRealization.exists_perm_of_tree
#print axioms OIBridge.InterventionRealization.matches_of_records_eq
#print axioms OIBridge.InterventionRealization.run_passive
#print axioms OIBridge.InterventionRealization.record_passive_map
#print axioms OIBridge.InterventionRealization.passive_key
#print axioms OIBridge.InterventionRealization.passive_fibres
#print axioms OIBridge.InterventionRealization.passive_iff
#print axioms OIBridge.InterventionRealization.exists_forall_of_finite
#print axioms OIBridge.InterventionRealization.passive_all_horizons
#print axioms OIBridge.InterventionRealization.tree_all_horizons
#print axioms OIBridge.InterventionRealization.visible_factor_records
#print axioms OIBridge.InterventionRealization.visible_factor_indistinguishable
#print axioms OIBridge.InterventionRealization.hidMerge_indistinguishable
#print axioms OIBridge.InterventionRealization.record_passive_eq
#print axioms OIBridge.InterventionRealization.six_passive_matches
#print axioms OIBridge.InterventionRealization.cnt_two
#print axioms OIBridge.InterventionRealization.permτ_zero
#print axioms OIBridge.InterventionRealization.permτ_one
#print axioms OIBridge.InterventionRealization.jointCnt_le
#print axioms OIBridge.InterventionRealization.sum_jointCnt
#print axioms OIBridge.InterventionRealization.sum_jointCnt_flip
#print axioms OIBridge.InterventionRealization.coupling_bound
#print axioms OIBridge.InterventionRealization.couplingCond_of_bijective
#print axioms OIBridge.InterventionRealization.couplingCond_of_matches
#print axioms OIBridge.InterventionRealization.fc_counts
#print axioms OIBridge.InterventionRealization.fc_not_couplingCond
#print axioms OIBridge.InterventionRealization.fc_statCond_two
#print axioms OIBridge.InterventionRealization.fcOne_bijective
#print axioms OIBridge.InterventionRealization.fc_matches_one
#print axioms OIBridge.InterventionRealization.statCond_not_sufficient
