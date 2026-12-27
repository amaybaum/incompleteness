import InterventionRealization

/-!
# Reducedness with intervened agreement (#1741, REV-RED)

Setting and notation as in `InterventionNecessity` and `InterventionRealization` (REV-OBS): finite
`V`, `H`, an update `F` of `V × H`, the uniform prior on `H`, an intervention alphabet acting on the
visible coordinate, `Matches`, `StatCond`, `tree`, Red and Rec.

Contents.
* L1 `matches_of_transient`: under the transient-merge condition `TM` (the image of `F` is
  `V × H_E`, `F` is injective on it, and from every root and letter the one-step state law from the
  uniform prior on `H` equals that from the uniform prior on `H_E`), the restriction of `F` to
  `V × H_E` is a bijection that reproduces `F`'s statistics for every word.
* L2 `fr` on `Fin 2 × Fin 4` (`fr_reduced_agreement`): Red, Rec, E2, full support, not
  bijective, not W2s, `TM` in `𝔈_perm`, `𝔈_reset` and the passive family, tree-separation at depth
  `8` in `𝔈_perm` and `𝔈_reset`, and matched at every horizon in all three families by its
  restriction (`|H'| = 2`); hence `not_red_matches_imp_bijective`.
* L3 `statCond_all_of_oneStep`: the one-step condition `S1` gives the stationarity condition at
  every horizon; `fc` satisfies `S1` in all three families and Red, and is unmatched at horizon `2`
  in `𝔈_perm` (`statCond_all_not_sufficient`).
* L4 `treeStat_of_bijective'` (⇒) and `bijective_of_treeStat_treeSep` (⇐), combined in
  `bijective_iff_treeStat`: under tree-separation, bijectivity is equivalent to response-tree
  stationarity. `treeSep_of_red`: Red, an identity letter and a visibly transitive alphabet give
  tree-separation at depth `|V| · |H|`, through the refinement bound `pt_all_of_card`.
* Controls: `tm_of_bijective`, `restr_univ`, `fc_not_tm`, `six_not_tm`, `swap_tree`,
  `hidMerge_tree`, `fr_not_treeStat`, `six_fr_not_treeSep_passive`.

Scope: finite carriers, rooted preparations, the uniform prior.
-/

namespace OIBridge
namespace ReducedAgreement

open Finset InterventionNecessity InterventionRealization ForwardRootedReturn ForwardChannel ForwardOrder

section Fiber

theorem sum_fiber {H B : Type*} [Fintype B] [DecidableEq B] (s : Finset H) (f : H → B)
    (c : B → ℕ) : ∑ h ∈ s, c (f h) = ∑ b, (s.filter fun h => f h = b).card * c b := by
  rw [← Finset.sum_fiberwise s f (fun h => c (f h))]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_congr rfl (fun h hh => by rw [(Finset.mem_filter.1 hh).2]), Finset.sum_const,
    smul_eq_mul]

end Fiber

section Transient

variable {V H A : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]

def ImageIn (F : V × H → V × H) (HE : Finset H) : Prop := ∀ z, (F z).2 ∈ HE

def InjOnE (F : V × H → V × H) (HE : Finset H) : Prop :=
  ∀ v v' : V, ∀ h ∈ HE, ∀ h' ∈ HE, F (v, h) = F (v', h') → v = v' ∧ h = h'

def LawEq (F : V × H → V × H) (τ : A → V → V) (HE : Finset H) : Prop :=
  ∀ x : V, ∀ a : A, ∀ z' : V × H,
    HE.card * (univ.filter fun h : H => F (τ a x, h) = z').card =
      Fintype.card H * (HE.filter fun h : H => F (τ a x, h) = z').card

def TM (F : V × H → V × H) (τ : A → V → V) (HE : Finset H) : Prop :=
  HE.Nonempty ∧ ImageIn F HE ∧ (∀ v : V, ∀ h ∈ HE, ∃ z, F z = (v, h)) ∧ InjOnE F HE ∧
    LawEq F τ HE

def restr (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE) : V × HE → V × HE :=
  fun z => ((F (z.1, z.2.1)).1, ⟨(F (z.1, z.2.1)).2, hF _⟩)

omit [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H] in
theorem restr_val (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE) (z : V × HE) :
    ((restr F HE hF z).1, (restr F HE hF z).2.1) = F (z.1, z.2.1) := rfl

omit [DecidableEq V] [DecidableEq H] in
theorem restr_bijective (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE)
    (hinj : InjOnE F HE) : Function.Bijective (restr F HE hF) := by
  refine Finite.injective_iff_bijective.mp ?_
  intro z z' h
  have e : F (z.1, z.2.1) = F (z'.1, z'.2.1) := by
    rw [← restr_val F HE hF z, ← restr_val F HE hF z', h]
  obtain ⟨h1, h2⟩ := hinj z.1 z'.1 z.2.1 z.2.2 z'.2.1 z'.2.2 e
  exact Prod.ext h1 (Subtype.ext h2)

noncomputable def restrPerm (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE)
    (hinj : InjOnE F HE) : Equiv.Perm (V × HE) :=
  Equiv.ofBijective _ (restr_bijective F HE hF hinj)

omit [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H] in
theorem record_restr (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE) (τ : A → V → V) :
    ∀ (w : List A) (z : V × HE), record (restr F HE hF) τ w z = record F τ w (z.1, z.2.1)
  | [], _ => rfl
  | a :: w, z => by
      rw [record_cons, record_cons, record_restr F HE hF τ w]
      rfl

omit [Fintype V] [DecidableEq H] in
theorem cnt_cons_sum (G : V × H → V × H) (τ : A → V → V) (a : A) (w : List A) (x : V)
    (r : List V) :
    cnt G τ (a :: w) x r = ∑ h, (fun z' => if x :: record G τ w z' = r then 1 else 0)
      (G (τ a x, h)) := by
  rw [cnt, Finset.card_filter]
  rfl

omit [Fintype V] [Fintype H] [DecidableEq H] in
theorem cnt_restr (F : V × H → V × H) (HE : Finset H) (hF : ImageIn F HE) (τ : A → V → V)
    (a : A) (w : List A) (x : V) (r : List V) :
    cnt (restr F HE hF) τ (a :: w) x r = ∑ h ∈ HE,
      (fun z' => if x :: record F τ w z' = r then 1 else 0) (F (τ a x, h)) := by
  rw [cnt, Finset.card_filter]
  rw [← Finset.sum_coe_sort HE]
  refine Finset.sum_congr rfl fun h _ => ?_
  simp only [record_cons, record_restr]
  rfl

/-- **L1 (sufficiency).** Under the transient-merge condition the restriction of `F` to
`V × H_E` reproduces `F`'s statistics for every word. -/
theorem matches_of_transient (F : V × H → V × H) (τ : A → V → V) (HE : Finset H)
    (h : TM F τ HE) (K : ℕ) : Matches F (restrPerm F HE h.2.1 h.2.2.2.1) τ K := by
  obtain ⟨hne, hF, -, hinj, hlaw⟩ := h
  intro w _ x r
  have hE : (Fintype.card HE : ℚ) ≠ 0 := by
    rw [Fintype.card_coe]; exact_mod_cast hne.card_pos.ne'
  have hHn : Nonempty H := ⟨hne.choose⟩
  have hH : (Fintype.card H : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [law_eq_cnt_div, law_eq_cnt_div]
  show (cnt (restr F HE hF) τ w x r : ℚ) / _ = _
  rcases w with _ | ⟨a, w⟩
  · have e1 : ∀ (H₀ : Type _) [Fintype H₀] (G : V × H₀ → V × H₀),
        cnt G τ [] x r = if [x] = r then Fintype.card H₀ else 0 := by
      intro H₀ _ G
      unfold cnt
      split_ifs with hx
      · simp [record, hx]
      · simp [record, hx]
    rw [e1, e1]
    split_ifs <;> simp [hne.ne_empty]
  · have key : HE.card * cnt F τ (a :: w) x r = Fintype.card H * cnt (restr F HE hF) τ (a :: w) x r := by
      rw [cnt_cons_sum, cnt_restr,
        sum_fiber univ (fun h => F (τ a x, h)) (fun z' => if x :: record F τ w z' = r then 1 else 0),
        sum_fiber HE (fun h => F (τ a x, h)) (fun z' => if x :: record F τ w z' = r then 1 else 0),
        Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun z' _ => ?_
      rw [← mul_assoc, ← mul_assoc, hlaw x a z']
    rw [Fintype.card_coe] at hE ⊢
    rw [div_eq_div_iff hE hH]
    have : (HE.card : ℚ) * cnt F τ (a :: w) x r =
        (Fintype.card H : ℚ) * cnt (restr F HE hF) τ (a :: w) x r := by exact_mod_cast key
    linarith

omit [Fintype V] in
/-- **Specialization control.** A bijection satisfies the transient-merge condition with
`H_E = H`, and the restriction is `F` itself. -/
theorem tm_of_bijective [Nonempty H] (F : V × H → V × H) (hF : Function.Bijective F)
    (τ : A → V → V) : TM F τ univ := by
  refine ⟨univ_nonempty, fun z => mem_univ _, fun v h _ => hF.2 (v, h), ?_, ?_⟩
  · intro v v' h _ h' _ e
    have := hF.1 e
    exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩
  · intro x a z'
    rw [Finset.card_univ]

end Transient


section FR

/-- The countermodel `fr` on `Fin 2 × Fin 4`:
`(0,0),(0,3) ↦ (0,2)`, `(0,1),(0,2) ↦ (1,2)`, `(1,0),(1,1) ↦ (1,0)`, `(1,2),(1,3) ↦ (0,0)`. -/
def fr : Fin 2 × Fin 4 → Fin 2 × Fin 4 := fun z =>
  if z.1 = 0 then (if z.2 = 0 ∨ z.2 = 3 then (0, 2) else (1, 2))
  else (if z.2 = 0 ∨ z.2 = 1 then (1, 0) else (0, 0))

/-- The eventual hidden values of `fr`. -/
def frE : Finset (Fin 4) := {0, 2}

theorem fr_tm_perm : TM fr permτ frE := by
  unfold TM ImageIn InjOnE LawEq; decide

theorem fr_tm_reset : TM fr resetτ frE := by
  unfold TM ImageIn InjOnE LawEq; decide

theorem fr_tm_passive : TM fr (idτ : Unit → Fin 2 → Fin 2) frE := by
  unfold TM ImageIn InjOnE LawEq; decide

/-- The reversible partner of `fr`: two 3-cycles `(0,0) → (0,1) → (1,2) → (0,0)` and
`(0,3) → (0,2) → (1,3) → (0,3)`, with `(1,0)` and `(1,1)` fixed. -/
def frP : Fin 2 × Fin 4 → Fin 2 × Fin 4 := fun z =>
  if z = (0, 0) then (0, 1) else if z = (0, 1) then (1, 2) else if z = (1, 2) then (0, 0)
  else if z = (0, 3) then (0, 2) else if z = (0, 2) then (1, 3) else if z = (1, 3) then (0, 3)
  else z

/-- The phase of a state's visible trajectory: `0` for `(0,0,1)`, `1` for `(0,1,0)`, `2` for
`(1,0,0)`, `3` for `(1,1,1)`, repeated. -/
def frPhase : Fin 2 × Fin 4 → Fin 4 := fun z =>
  if z = (0, 0) ∨ z = (0, 3) then 0 else if z = (0, 1) ∨ z = (0, 2) then 1
  else if z = (1, 2) ∨ z = (1, 3) then 2 else 3

theorem fr_visible_eq (t : ℕ) (z : Fin 2 × Fin 4) : (fr^[t] z).1 = (frP^[t] z).1 := by
  refine visible_sim fr frP (fun z z' => frPhase z = frPhase z') (fun z => rfl) ?_ ?_ t z
  · intro z z'; revert z z'; decide
  · intro z z'; revert z z'; decide

theorem frP_three : frP^[3] = id := by
  funext z; revert z; decide

theorem frP_iterate (q r : ℕ) : frP^[3 * q + r] = frP^[r] := by
  rw [add_comm, Function.iterate_add, Function.iterate_mul, frP_three, Function.iterate_id,
    Function.comp_id]

open Complex in
/-- A unitary with `U³ = −1` and every entry of `U` and `U²` of modulus `1/√2`. -/
noncomputable def frU : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.of (Matrix.vecCons (Matrix.vecCons ((1 + I) / 2) (Matrix.vecCons ((1 + I) / 2) Matrix.vecEmpty))
    (Matrix.vecCons (Matrix.vecCons ((-1 + I) / 2) (Matrix.vecCons ((1 - I) / 2) Matrix.vecEmpty))
      Matrix.vecEmpty))

open Complex in
theorem frU_cube : frU ^ 3 = -1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frU, pow_succ, Matrix.mul_apply, Fin.sum_univ_two, Complex.ext_iff] <;> norm_num

open Complex in
theorem frU_unitary : frU ∈ Matrix.unitaryGroup (Fin 2) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [frU, Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_apply, map_div₀, map_ofNat,
      Complex.ext_iff] <;> norm_num

open Complex in
theorem frU_normSq (r : ℕ) (hr : r = 1 ∨ r = 2) (i j : Fin 2) : normSq ((frU ^ r) i j) = 1 / 2 := by
  rcases hr with rfl | rfl <;>
  fin_cases i <;> fin_cases j <;>
    simp [frU, pow_succ, Matrix.mul_apply, Fin.sum_univ_two, Complex.normSq_apply] <;> norm_num

theorem frP_marg (r : ℕ) (hr : r = 1 ∨ r = 2) (x y : Fin 2) : marg (frP^[r]) x y = 1 / 2 := by
  have hc : ∀ x y : Fin 2, (univ.filter fun h : Fin 4 => (frP^[1] (x, h)).1 = y).card = 2 ∧
      (univ.filter fun h : Fin 4 => (frP^[2] (x, h)).1 = y).card = 2 := by decide
  rcases hr with rfl | rfl
  · simp only [marg, (hc x y).1, Fintype.card_fin]; norm_num
  · simp only [marg, (hc x y).2, Fintype.card_fin]; norm_num

/-- **`fr` satisfies E2** with `frU`: `Γ_t = J/2` for `t ≢ 0 (mod 3)` and `Γ_t = 1` otherwise. -/
theorem fr_e2 : E2 (uniformReal fr) := by
  refine ⟨frU, frU_unitary, fun t x y => ?_⟩
  rw [uniformReal_map]
  have hm : marg (fr^[t]) = marg (frP^[t]) := by
    ext x y; simp only [marg, fr_visible_eq]
  rw [hm]
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < 3 ∧ t = 3 * q + r := ⟨t / 3, t % 3, Nat.mod_lt _ (by norm_num),
    (Nat.div_add_mod t 3).symm⟩
  rw [frP_iterate, pow_add, pow_mul, frU_cube]
  have hs : ∀ M : Matrix (Fin 2) (Fin 2) ℂ, Complex.normSq ((((-1) ^ q) * M) x y) =
      Complex.normSq (M x y) := by
    intro M
    rcases neg_one_pow_eq_or (Matrix (Fin 2) (Fin 2) ℂ) q with h | h <;> rw [h] <;> simp
  rw [hs]
  interval_cases r
  · rw [Function.iterate_zero, pow_zero, marg_id, normSq_one]
  · rw [frP_marg 1 (Or.inl rfl), frU_normSq 1 (Or.inl rfl)]
  · rw [frP_marg 2 (Or.inr rfl), frU_normSq 2 (Or.inr rfl)]

/-- **`fr`: Red, Rec, E2, full support, not bijective, not W2s.** -/
theorem fr_facts :
    Red (uniformReal fr) ∧ Rec fr ∧ E2 (uniformReal fr) ∧ (∀ h, 0 < (uniformReal fr).prior h) ∧
      ¬ Function.Bijective fr ∧ ¬ ReturnsOnSupport (uniformReal fr) := by
  have hnb : ¬ Function.Bijective fr := by decide
  have hfull : ∀ h, 0 < (uniformReal fr).prior h := uniformReal_full fr
  refine ⟨?_, by unfold Rec; decide, fr_e2, hfull, hnb,
    fun h => hnb ((fr3_full_support _ hfull).1 h)⟩
  intro g g' _ _ hne
  have : ∀ g g' : Fin 4, g ≠ g' → ∃ x : Fin 2, (fr (x, g)).1 ≠ (fr (x, g')).1 := by decide
  obtain ⟨x, hx⟩ := this g g' hne
  exact ⟨x, 1, hx⟩

end FR

section Trees

variable {V H A : Type*}

/-- Response-tree stationarity at depth `d`: the depth-`d` response trees of `F z` and of `z` are
equidistributed under the uniform measure on `V × H`. -/
def TreeStat (F : V × H → V × H) (τ : A → V → V) (d : ℕ) : Prop :=
  ∀ c : List A → Option V, Nat.card {z // tree F τ d (F z) = c} = Nat.card {z // tree F τ d z = c}

/-- Tree-separation at depth `d`: distinct states have distinct depth-`d` response trees. -/
def TreeSep (F : V × H → V × H) (τ : A → V → V) (d : ℕ) : Prop :=
  ∀ z z' : V × H, tree F τ d z = tree F τ d z' → z = z'

/-- **L4 (⇒).** A bijection satisfies response-tree stationarity at every depth. -/
theorem treeStat_of_bijective (φ : Equiv.Perm (V × H)) (τ : A → V → V) (d : ℕ) :
    TreeStat (φ : V × H → V × H) τ d := fun _ =>
  Nat.card_congr (Equiv.subtypeEquiv φ fun _ => Iff.rfl)

/-- **L4 (⇐).** Tree-separation and response-tree stationarity imply bijectivity. -/
theorem bijective_of_treeStat_treeSep [Finite V] [Finite H] (F : V × H → V × H)
    (τ : A → V → V) (d : ℕ) (hs : TreeStat F τ d) (hsep : TreeSep F τ d) :
    Function.Bijective F := by
  refine Finite.surjective_iff_bijective.mp fun z₀ => ?_
  have h1 : Nat.card {z // tree F τ d z = tree F τ d z₀} = 1 := by
    rw [Nat.card_eq_one_iff_exists]
    exact ⟨⟨z₀, rfl⟩, fun ⟨z, hz⟩ => Subtype.ext (hsep z z₀ hz)⟩
  have h2 := hs (tree F τ d z₀)
  rw [h1] at h2
  obtain ⟨⟨z, hz⟩⟩ : Nonempty {z // tree F τ d (F z) = tree F τ d z₀} :=
    (Nat.card_pos_iff.1 (by omega)).1
  exact ⟨z, hsep _ _ hz⟩

/-- **L4 (⇒), for a map.** A bijective update satisfies response-tree stationarity at every
depth. -/
theorem treeStat_of_bijective' (F : V × H → V × H) (hF : Function.Bijective F) (τ : A → V → V)
    (d : ℕ) : TreeStat F τ d :=
  treeStat_of_bijective (Equiv.ofBijective F hF) τ d

/-- **L4.** Under tree-separation, bijectivity is equivalent to response-tree stationarity;
(⇒) is `treeStat_of_bijective'`, (⇐) is `bijective_of_treeStat_treeSep`. -/
theorem bijective_iff_treeStat [Finite V] [Finite H] (F : V × H → V × H) (τ : A → V → V)
    (d : ℕ) (hsep : TreeSep F τ d) : Function.Bijective F ↔ TreeStat F τ d :=
  ⟨fun hF => treeStat_of_bijective' F hF τ d, fun hs => bijective_of_treeStat_treeSep F τ d hs hsep⟩

/-- A finite list of words witnessing separation gives tree-separation. -/
theorem treeSep_of_words (F : V × H → V × H) (τ : A → V → V) (d : ℕ) (W : List (List A))
    (hW : ∀ w ∈ W, w.length ≤ d)
    (h : ∀ z z' : V × H, z ≠ z' → ∃ w ∈ W, (run F τ w z).1 ≠ (run F τ w z').1) :
    TreeSep F τ d := by
  intro z z' ht
  by_contra hne
  obtain ⟨w, hw, hd⟩ := h z z' hne
  have := congrFun ht w
  simp only [tree, if_pos (hW w hw), Option.some.injEq] at this
  exact hd this

/-- States with the same visible value and the same successor under every letter have the same
response tree at every depth. -/
theorem tree_eq_of_merge (F : V × H → V × H) (τ : A → V → V) (d : ℕ) (z z' : V × H)
    (h1 : z.1 = z'.1) (h2 : ∀ a, F (τ a z.1, z.2) = F (τ a z'.1, z'.2)) :
    tree F τ d z = tree F τ d z' := by
  funext w
  simp only [tree]
  split_ifs
  · rcases w with _ | ⟨a, w⟩
    · exact congrArg some h1
    · show some (run F τ w (F (τ a z.1, z.2))).1 = some (run F τ w (F (τ a z'.1, z'.2))).1
      rw [h2 a]
  · rfl

end Trees

/-! ### Refinement bound for passive trajectories -/

section Moore

variable {V H : Type*} [DecidableEq V]

/-- The passive visible trajectory of length `k + 1`. -/
def pt (F : V × H → V × H) : ℕ → V × H → List V
  | 0, z => [z.1]
  | k + 1, z => z.1 :: pt F k (F z)

omit [DecidableEq V] in
theorem pt_ne_nil (F : V × H → V × H) : ∀ k z, pt F k z ≠ []
  | 0, _ => by simp [pt]
  | _ + 1, _ => by simp [pt]

omit [DecidableEq V] in
theorem pt_dropLast (F : V × H → V × H) : ∀ k z, (pt F (k + 1) z).dropLast = pt F k z
  | 0, z => rfl
  | k + 1, z => by
      show (z.1 :: pt F (k + 1) (F z)).dropLast = z.1 :: pt F k (F z)
      rw [List.dropLast_cons_of_ne_nil (pt_ne_nil F _ _), pt_dropLast F k]

omit [DecidableEq V] in
theorem pt_iff (F : V × H → V × H) : ∀ k z z',
    pt F k z = pt F k z' ↔ ∀ j ≤ k, (F^[j] z).1 = (F^[j] z').1
  | 0, z, z' => by
      simp only [pt, List.cons.injEq, and_true, Nat.le_zero, forall_eq, Function.iterate_zero, id]
  | k + 1, z, z' => by
      simp only [pt, List.cons.injEq, pt_iff F k (F z) (F z')]
      constructor
      · rintro ⟨h0, h⟩ j hj
        rcases j with _ | j
        · exact h0
        · rw [Function.iterate_succ_apply, Function.iterate_succ_apply]
          exact h j (by omega)
      · intro h
        refine ⟨h 0 (by omega), fun j hj => ?_⟩
        have := h (j + 1) (by omega)
        rwa [Function.iterate_succ_apply, Function.iterate_succ_apply] at this

omit [DecidableEq V] in
theorem pt_mono (F : V × H → V × H) {k m : ℕ} (hkm : k ≤ m) (z z' : V × H)
    (h : pt F m z = pt F m z') : pt F k z = pt F k z' :=
  (pt_iff F k z z').2 fun j hj => (pt_iff F m z z').1 h j (le_trans hj hkm)

omit [DecidableEq V] in
theorem pt_stable (F : V × H → V × H) (k : ℕ)
    (hk : ∀ z z', pt F k z = pt F k z' → pt F (k + 1) z = pt F (k + 1) z') :
    ∀ j z z', pt F k z = pt F k z' → pt F (k + j) z = pt F (k + j) z' := by
  intro j
  induction j with
  | zero => intro z z' h; exact h
  | succ j ih =>
      intro z z' h
      have h1 := List.cons.inj (show z.1 :: pt F k (F z) = z'.1 :: pt F k (F z') from hk z z' h)
      show z.1 :: pt F (k + j) (F z) = z'.1 :: pt F (k + j) (F z')
      rw [h1.1, ih (F z) (F z') h1.2]

variable [Fintype V] [Fintype H] [DecidableEq H]

/-- Number of distinct passive trajectories of length `k + 1`. -/
def ptCount (F : V × H → V × H) (k : ℕ) : ℕ := (univ.image (pt F k)).card

omit [DecidableEq H] in
theorem ptCount_le_succ (F : V × H → V × H) (k : ℕ) : ptCount F k ≤ ptCount F (k + 1) := by
  unfold ptCount
  have : univ.image (pt F k) = (univ.image (pt F (k + 1))).image List.dropLast := by
    rw [Finset.image_image]
    congr 1
    funext z
    exact (pt_dropLast F k z).symm
  rw [this]
  exact Finset.card_image_le

omit [DecidableEq H] in
theorem ptCount_le_card (F : V × H → V × H) (k : ℕ) : ptCount F k ≤ Fintype.card (V × H) :=
  Finset.card_image_le.trans (by rw [Finset.card_univ])

omit [DecidableEq H] in
theorem stable_of_count_eq (F : V × H → V × H) (k : ℕ) (h : ptCount F k = ptCount F (k + 1)) :
    ∀ z z', pt F k z = pt F k z' → pt F (k + 1) z = pt F (k + 1) z' := by
  intro z z' hz
  have himg : univ.image (pt F k) = (univ.image (pt F (k + 1))).image List.dropLast := by
    rw [Finset.image_image]
    congr 1
    funext z
    exact (pt_dropLast F k z).symm
  unfold ptCount at h
  rw [himg] at h
  have hinj := Finset.card_image_iff.1 h
  refine hinj (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (mem_univ z)))
    (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (mem_univ z'))) ?_
  rw [pt_dropLast, pt_dropLast, hz]

omit [DecidableEq H] in
theorem exists_stable (F : V × H → V × H) [Nonempty (V × H)] :
    ∃ k, k < Fintype.card (V × H) ∧ ptCount F k = ptCount F (k + 1) := by
  by_contra hcon
  push Not at hcon
  have hpos : 1 ≤ ptCount F 0 := by
    unfold ptCount
    obtain ⟨z⟩ := (inferInstance : Nonempty (V × H))
    exact Finset.card_pos.2 ⟨_, Finset.mem_image_of_mem _ (mem_univ z)⟩
  have : ∀ k, k ≤ Fintype.card (V × H) → k + 1 ≤ ptCount F k := by
    intro k
    induction k with
    | zero => intro _; simpa using hpos
    | succ k ih =>
        intro hk
        have h1 := ih (by omega)
        have h2 := hcon k (by omega)
        have h3 := ptCount_le_succ F k
        omega
  have h := this _ le_rfl
  have := ptCount_le_card F (Fintype.card (V × H))
  omega

omit [DecidableEq H] in
/-- **Refinement bound (Moore).** Two states whose passive visible trajectories agree up to time
`|V × H| − 1` agree at every time. -/
theorem pt_all_of_card (F : V × H → V × H) (z z' : V × H)
    (h : pt F (Fintype.card (V × H) - 1) z = pt F (Fintype.card (V × H) - 1) z') (t : ℕ) :
    (F^[t] z).1 = (F^[t] z').1 := by
  have : Nonempty (V × H) := ⟨z⟩
  obtain ⟨k, hk, hst⟩ := exists_stable F
  have hkz : pt F k z = pt F k z' := pt_mono F (by omega) z z' h
  have hall := pt_stable F k (stable_of_count_eq F k hst)
  have := hall t z z' hkz
  exact (pt_iff F (k + t) z z').1 this t (by omega)

end Moore

section RedSep

variable {V H A : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H] [Nonempty H]

omit [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H] [Nonempty H] in
theorem run_replicate (F : V × H → V × H) (τ : A → V → V) (e : A) (he : ∀ v, τ e v = v) :
    ∀ (i : ℕ) (z : V × H), run F τ (List.replicate i e) z = F^[i] z
  | 0, _ => rfl
  | i + 1, z => by
      rw [List.replicate_succ, Function.iterate_succ_apply]
      show run F τ (List.replicate i e) (F (τ e z.1, z.2)) = _
      rw [he, run_replicate F τ e he i]

/-- **Tree-separation from Red.** If the alphabet has a letter acting as the identity and every
visible value reaches every other by one letter, Red gives tree-separation at depth `|V| · |H|`. -/
theorem treeSep_of_red (F : V × H → V × H) (τ : A → V → V) (e : A) (he : ∀ v, τ e v = v)
    (htrans : ∀ v x : V, ∃ a, τ a v = x) (hred : Red (uniformReal F)) :
    TreeSep F τ (Fintype.card V * Fintype.card H) := by
  rintro ⟨v, g⟩ ⟨v', g'⟩ ht
  have hv : v = v' := by
    have := congrFun ht []
    simpa [tree, run] using this
  subst hv
  by_contra hne
  have hg : g ≠ g' := fun h => hne (by rw [h])
  obtain ⟨x, t, hxt⟩ := hred g g' (uniformReal_full F g) (uniformReal_full F g') hg
  have hpt : pt F (Fintype.card (V × H) - 1) (x, g) ≠ pt F (Fintype.card (V × H) - 1) (x, g') :=
    fun h => hxt (pt_all_of_card F _ _ h t)
  obtain ⟨j, hj, hjd⟩ : ∃ j ≤ Fintype.card (V × H) - 1, (F^[j] (x, g)).1 ≠ (F^[j] (x, g')).1 := by
    by_contra hc
    push Not at hc
    exact hpt ((pt_iff F _ _ _).2 hc)
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := by
    rcases j with _ | i
    · exact absurd rfl hjd
    · exact ⟨i, rfl⟩
  obtain ⟨a, ha⟩ := htrans v x
  have hc : Fintype.card (V × H) = Fintype.card V * Fintype.card H := Fintype.card_prod V H
  have := congrFun ht (a :: List.replicate i e)
  simp only [tree, List.length_cons, List.length_replicate] at this
  rw [if_pos (by omega), if_pos (by omega), Option.some.injEq] at this
  apply hjd
  have e1 : ∀ h : H, run F τ (a :: List.replicate i e) (v, h) = F^[i + 1] (x, h) := by
    intro h
    show run F τ (List.replicate i e) (F (τ a v, h)) = _
    rw [run_replicate F τ e he, ha, Function.iterate_succ_apply]
  rw [e1, e1] at this
  exact this

end RedSep

/-! ### L3: the one-step condition -/

section OneStep

variable {V H A : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]

/-- **S1** (one-step condition), in counts: for every visible value `y`, letter `b` and state `z'`,
the number of `z` with `(F z).1 = y` and `F(τ_b y, (F z).2) = z'` equals the number of hidden
`h` with `F(τ_b y, h) = z'`. -/
def S1 (F : V × H → V × H) (τ : A → V → V) : Prop :=
  ∀ y : V, ∀ b : A, ∀ z' : V × H,
    (univ.filter fun z : V × H => (F z).1 = y ∧ F (τ b y, (F z).2) = z').card =
      (univ.filter fun h : H => F (τ b y, h) = z').card

theorem card_fiber_eq (F : V × H → V × H) (τ : A → V → V) (h1 : S1 F τ) (b : A) (y : V)
    (c : V × H → ℕ) :
    ∑ z ∈ univ.filter (fun z : V × H => (F z).1 = y), c (F (τ b y, (F z).2)) =
      ∑ h : H, c (F (τ b y, h)) := by
  rw [sum_fiber _ (fun z : V × H => F (τ b y, (F z).2)) c,
    sum_fiber univ (fun h : H => F (τ b y, h)) c]
  refine Finset.sum_congr rfl fun z' _ => ?_
  rw [Finset.filter_filter, h1 y b z']

/-- **S1 implies the stationarity condition at every horizon**, for any intervention maps. -/
theorem statCond_all_of_oneStep (F : V × H → V × H) (τ : A → V → V) (h1 : S1 F τ) :
    ∀ K, StatCond F τ K := by
  intro K a ha w _ y u
  rw [sum_cnt_eq_card]
  let e : Equiv.Perm (V × H) := Equiv.prodCongr (Equiv.ofBijective _ ha) (Equiv.refl H)
  have he : ∀ z : V × H, e z = (τ a z.1, z.2) := fun z => rfl
  have hL : (univ.filter fun z : V × H => record F τ w (F (τ a z.1, z.2)) = y :: u).card =
      (univ.filter fun z : V × H => record F τ w (F z) = y :: u).card := by
    rw [Finset.card_filter, Finset.card_filter]
    simp_rw [← he]
    exact Equiv.sum_comp e (fun z => if record F τ w (F z) = y :: u then 1 else 0)
  rw [hL]
  rcases w with _ | ⟨b, w⟩
  · -- the image has `|H|` points over each `y`
    have hr : ∀ z, (record F τ [] (F z) = y :: u) ↔ ((F z).1 = y ∧ u = []) := by
      intro z; simp [record, eq_comm]
    simp_rw [hr]
    unfold cnt
    rcases u with _ | ⟨v, u⟩
    · simp only [and_true, record]
      have := card_fiber_eq F τ h1 a y (fun _ => 1)
      simp only [Finset.sum_const, smul_eq_mul, mul_one, Finset.card_univ] at this
      rw [this]
      simp
    · simp [record]
  · have hr : ∀ z, (record F τ (b :: w) (F z) = y :: u) ↔
        ((F z).1 = y ∧ record F τ w (F (τ b y, (F z).2)) = u) := by
      intro z
      rw [record_cons, List.cons.injEq]
      constructor
      · rintro ⟨h0, h⟩; exact ⟨h0, by rw [← h0]; exact h⟩
      · rintro ⟨h0, h⟩; exact ⟨h0, by rw [h0]; exact h⟩
    simp_rw [hr]
    rw [← Finset.filter_filter, Finset.card_filter]
    rw [card_fiber_eq F τ h1 b y (fun z' => if record F τ w z' = u then 1 else 0)]
    unfold cnt
    rw [Finset.card_filter]
    refine Finset.sum_congr rfl fun h _ => ?_
    simp [record_cons]

end OneStep

section Models

/-- **L3 countermodel.** `fc` satisfies S1 in `𝔈_perm`, `𝔈_reset` and the passive family, hence the
stationarity condition at every horizon in each; it satisfies Red and is not bijective; and no
uniform-prior bijection of any finite nonempty `Fin 2 × H'` matches it in `𝔈_perm` at horizon `2`. -/
theorem fc_s1 : S1 fc permτ ∧ S1 fc resetτ ∧ S1 fc (idτ : Unit → Fin 2 → Fin 2) := by
  unfold S1; decide

theorem fc_red : Red (uniformReal fc) := by
  intro g g' _ _ hne
  have : ∀ g g' : Fin 4, g ≠ g' →
      ∃ x : Fin 2, ∃ t : Fin 3, (fc^[t] (x, g)).1 ≠ (fc^[t] (x, g')).1 := by decide
  obtain ⟨x, t, hx⟩ := this g g' hne
  exact ⟨x, t, hx⟩

theorem statCond_all_not_sufficient :
    (∀ K, StatCond fc permτ K) ∧ (∀ K, StatCond fc resetτ K) ∧
      (∀ K, StatCond fc (idτ : Unit → Fin 2 → Fin 2) K) ∧ Red (uniformReal fc) ∧
      ¬ Function.Bijective fc ∧
      (∀ (H' : Type) [Fintype H'] [Nonempty H'] (φ : Equiv.Perm (Fin 2 × H')),
        ¬ Matches fc φ permτ 2) :=
  ⟨statCond_all_of_oneStep _ _ fc_s1.1, statCond_all_of_oneStep _ _ fc_s1.2.1,
    statCond_all_of_oneStep _ _ fc_s1.2.2, fc_red, by decide, statCond_not_sufficient.2⟩

/-- **L2: `fr` satisfies tree-separation at depth 8** in `𝔈_perm` and `𝔈_reset`. -/
theorem fr_treeSep_perm : TreeSep fr permτ 8 :=
  treeSep_of_words fr permτ 8 [[], [0], [1]] (by decide) (by decide)

theorem fr_treeSep_reset : TreeSep fr resetτ 8 :=
  treeSep_of_words fr resetτ 8 [[], [0], [1], [2]] (by decide) (by decide)

/-- `fr` matched by its restriction, in all three families, at every horizon. -/
theorem fr_matches (K : ℕ) :
    Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1) permτ K ∧
      Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1) resetτ K ∧
      Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1)
        (idτ : Unit → Fin 2 → Fin 2) K :=
  ⟨matches_of_transient fr permτ frE fr_tm_perm K,
    matches_of_transient fr resetτ frE fr_tm_reset K,
    matches_of_transient fr idτ frE fr_tm_passive K⟩

/-- **L2 (the implication fails).** On `Fin 2 × Fin 4`, Red with full support together with
agreement with one uniform-prior bijection at every horizon, in `𝔈_perm`, `𝔈_reset` or the passive
family, does not force bijectivity. -/
theorem not_red_matches_imp_bijective :
    ¬ (∀ F : Fin 2 × Fin 4 → Fin 2 × Fin 4, Red (uniformReal F) →
        (∃ (H' : Type) (_ : Fintype H') (_ : Nonempty H') (φ : Equiv.Perm (Fin 2 × H')),
          ∀ K, Matches F φ permτ K ∧ Matches F φ resetτ K ∧
            Matches F φ (idτ : Unit → Fin 2 → Fin 2) K) →
        Function.Bijective F) := by
  intro h
  have hne : Nonempty frE := ⟨⟨0, by decide⟩⟩
  exact fr_facts.2.2.2.2.1 (h fr fr_facts.1 ⟨frE, inferInstance, hne, _, fr_matches⟩)

/-- The same with the bijection allowed to depend on the horizon. -/
theorem not_red_forall_exists_matches_imp_bijective :
    ¬ (∀ F : Fin 2 × Fin 4 → Fin 2 × Fin 4, Red (uniformReal F) →
        (∀ K, ∃ (H' : Type) (_ : Fintype H') (_ : Nonempty H') (φ : Equiv.Perm (Fin 2 × H')),
          Matches F φ permτ K) → Function.Bijective F) := by
  intro h
  have hne : Nonempty frE := ⟨⟨0, by decide⟩⟩
  exact fr_facts.2.2.2.2.1 (h fr fr_facts.1 fun K => ⟨frE, inferInstance, hne, _, (fr_matches K).1⟩)

/-- **L2, combined.** `fr` satisfies Red, Rec, E2 and full support, is not bijective and fails
W2s; it satisfies the transient-merge condition with `H_E = {0, 2}` and tree-separation at depth 8 in
`𝔈_perm` and `𝔈_reset`; and its restriction to `Fin 2 × H_E` reproduces its statistics at every
horizon in `𝔈_perm`, `𝔈_reset` and the passive family. -/
theorem fr_reduced_agreement :
    Red (uniformReal fr) ∧ Rec fr ∧ E2 (uniformReal fr) ∧ (∀ h, 0 < (uniformReal fr).prior h) ∧
      ¬ Function.Bijective fr ∧ ¬ ReturnsOnSupport (uniformReal fr) ∧
      TM fr permτ frE ∧ TM fr resetτ frE ∧ TM fr (idτ : Unit → Fin 2 → Fin 2) frE ∧
      TreeSep fr permτ 8 ∧ TreeSep fr resetτ 8 ∧
      ∀ K, Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1) permτ K ∧
        Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1) resetτ K ∧
        Matches fr (restrPerm fr frE fr_tm_perm.2.1 fr_tm_perm.2.2.2.1)
          (idτ : Unit → Fin 2 → Fin 2) K :=
  ⟨fr_facts.1, fr_facts.2.1, fr_facts.2.2.1, fr_facts.2.2.2.1, fr_facts.2.2.2.2.1,
    fr_facts.2.2.2.2.2, fr_tm_perm, fr_tm_reset, fr_tm_passive, fr_treeSep_perm, fr_treeSep_reset,
    fr_matches⟩

/-! ### Controls -/

/-- L1 specialization: for a bijection with `H_E = H` the restriction is `F` itself. -/
theorem restr_univ {V H : Type*} [Fintype V] [DecidableEq V] [Fintype H] [DecidableEq H]
    (F : V × H → V × H) (hF : ImageIn F univ) (z : V × (univ : Finset H)) :
    ((restr F univ hF z).1, (restr F univ hF z).2.1) = F (z.1, z.2.1) := rfl

theorem swap_tm : TM swapF permτ univ :=
  tm_of_bijective swapF (by decide) permτ

/-- `fc` and the six-state map fail the transient-merge condition for every `H_E`. -/
theorem fc_not_tm {A : Type*} (τ : A → Fin 2 → Fin 2) (HE : Finset (Fin 4)) : ¬ TM fc τ HE := by
  rintro ⟨-, hF, hsup, -, -⟩
  obtain ⟨z, hz⟩ := hsup 0 0 (hF (0, 0))
  revert z; decide

theorem six_not_tm {A : Type*} (τ : A → Fin 2 → Fin 2) (HE : Finset (Fin 3)) : ¬ TM six τ HE := by
  rintro ⟨-, hF, hsup, -, -⟩
  obtain ⟨z, hz⟩ := hsup 0 1 (hF (1, 1))
  revert z; decide

/-- L4 controls. The swap satisfies response-tree stationarity and tree-separation. -/
theorem swap_tree : TreeStat swapF permτ 8 ∧ TreeSep swapF permτ 8 :=
  ⟨treeStat_of_bijective (Equiv.ofBijective swapF (by decide)) permτ 8,
    treeSep_of_words swapF permτ 8 [[], [0], [1]] (by decide) (by decide)⟩

theorem run_hidMerge {A : Type*} (τ : A → Fin 2 → Fin 2) :
    ∀ (w : List A) (z z' : Fin 2 × Fin 2), z.1 = z'.1 →
      (run hidMerge τ w z).1 = (run hidMerge τ w z').1
  | [], _, _, h => h
  | a :: w, z, z', h => by
      show (run hidMerge τ w (τ a z.1, 0)).1 = (run hidMerge τ w (τ a z'.1, 0)).1
      exact run_hidMerge τ w _ _ (by rw [h])

/-- The hidden merge satisfies response-tree stationarity at every depth and fails
tree-separation, so tree-separation cannot be dropped from L4 (⇐). -/
theorem hidMerge_tree {A : Type*} (τ : A → Fin 2 → Fin 2) (d : ℕ) :
    TreeStat hidMerge τ d ∧ ¬ TreeSep hidMerge τ d ∧ ¬ Function.Bijective hidMerge := by
  have ht : ∀ z, tree hidMerge τ d (hidMerge z) = tree hidMerge τ d z := by
    intro z; funext w; simp only [tree]
    split_ifs
    · exact congrArg some (run_hidMerge τ w _ _ rfl)
    · rfl
  refine ⟨fun c => by simp only [ht], fun h => ?_, by decide⟩
  have := h (0, 0) (0, 1) (by
    funext w; simp only [tree]; split_ifs
    · exact congrArg some (run_hidMerge τ w _ _ rfl)
    · rfl)
  exact absurd this (by decide)

/-- `fr` fails response-tree stationarity at depth 8 in `𝔈_perm` and `𝔈_reset` (it is
tree-separated and not bijective), so it does not contradict L4 (⇐). -/
theorem fr_not_treeStat : ¬ TreeStat fr permτ 8 ∧ ¬ TreeStat fr resetτ 8 :=
  ⟨fun h => fr_facts.2.2.2.2.1 (bijective_of_treeStat_treeSep fr permτ 8 h fr_treeSep_perm),
    fun h => fr_facts.2.2.2.2.1 (bijective_of_treeStat_treeSep fr resetτ 8 h fr_treeSep_reset)⟩

/-- Passively, the six-state map (Red) and `fr` (Red) fail tree-separation at every depth: the
passive alphabet is not visibly transitive. -/
theorem six_fr_not_treeSep_passive (d : ℕ) :
    ¬ TreeSep six (idτ : Unit → Fin 2 → Fin 2) d ∧ ¬ TreeSep fr (idτ : Unit → Fin 2 → Fin 2) d := by
  constructor
  · intro h
    exact absurd (h (0, 0) (0, 1) (tree_eq_of_merge _ _ d _ _ rfl fun _ => rfl)) (by decide)
  · intro h
    exact absurd (h (0, 0) (0, 3) (tree_eq_of_merge _ _ d _ _ rfl fun _ => rfl)) (by decide)

theorem six_red : Red (uniformReal six) := six_e2_red_rec.2.1

/-- The supply theorem applies to `fr` in `𝔈_perm`: depth `|V| · |H| = 8`. -/
theorem fr_treeSep_of_red : TreeSep fr permτ (Fintype.card (Fin 2) * Fintype.card (Fin 4)) :=
  treeSep_of_red fr permτ 0 (fun _ => rfl) (fun v x => ⟨if v = x then 0 else 1, by revert v x; decide⟩)
    fr_facts.1

end Models

end ReducedAgreement
end OIBridge

#print axioms OIBridge.ReducedAgreement.sum_fiber
#print axioms OIBridge.ReducedAgreement.restr_val
#print axioms OIBridge.ReducedAgreement.restr_bijective
#print axioms OIBridge.ReducedAgreement.record_restr
#print axioms OIBridge.ReducedAgreement.cnt_cons_sum
#print axioms OIBridge.ReducedAgreement.cnt_restr
#print axioms OIBridge.ReducedAgreement.matches_of_transient
#print axioms OIBridge.ReducedAgreement.tm_of_bijective
#print axioms OIBridge.ReducedAgreement.fr_tm_perm
#print axioms OIBridge.ReducedAgreement.fr_tm_reset
#print axioms OIBridge.ReducedAgreement.fr_tm_passive
#print axioms OIBridge.ReducedAgreement.fr_visible_eq
#print axioms OIBridge.ReducedAgreement.frP_three
#print axioms OIBridge.ReducedAgreement.frP_iterate
#print axioms OIBridge.ReducedAgreement.frU_cube
#print axioms OIBridge.ReducedAgreement.frU_unitary
#print axioms OIBridge.ReducedAgreement.frU_normSq
#print axioms OIBridge.ReducedAgreement.frP_marg
#print axioms OIBridge.ReducedAgreement.fr_e2
#print axioms OIBridge.ReducedAgreement.fr_facts
#print axioms OIBridge.ReducedAgreement.treeStat_of_bijective
#print axioms OIBridge.ReducedAgreement.bijective_of_treeStat_treeSep
#print axioms OIBridge.ReducedAgreement.treeStat_of_bijective'
#print axioms OIBridge.ReducedAgreement.bijective_iff_treeStat
#print axioms OIBridge.ReducedAgreement.treeSep_of_words
#print axioms OIBridge.ReducedAgreement.tree_eq_of_merge
#print axioms OIBridge.ReducedAgreement.pt_ne_nil
#print axioms OIBridge.ReducedAgreement.pt_dropLast
#print axioms OIBridge.ReducedAgreement.pt_iff
#print axioms OIBridge.ReducedAgreement.pt_mono
#print axioms OIBridge.ReducedAgreement.pt_stable
#print axioms OIBridge.ReducedAgreement.ptCount_le_succ
#print axioms OIBridge.ReducedAgreement.ptCount_le_card
#print axioms OIBridge.ReducedAgreement.stable_of_count_eq
#print axioms OIBridge.ReducedAgreement.exists_stable
#print axioms OIBridge.ReducedAgreement.pt_all_of_card
#print axioms OIBridge.ReducedAgreement.run_replicate
#print axioms OIBridge.ReducedAgreement.treeSep_of_red
#print axioms OIBridge.ReducedAgreement.card_fiber_eq
#print axioms OIBridge.ReducedAgreement.statCond_all_of_oneStep
#print axioms OIBridge.ReducedAgreement.fc_s1
#print axioms OIBridge.ReducedAgreement.fc_red
#print axioms OIBridge.ReducedAgreement.statCond_all_not_sufficient
#print axioms OIBridge.ReducedAgreement.fr_treeSep_perm
#print axioms OIBridge.ReducedAgreement.fr_treeSep_reset
#print axioms OIBridge.ReducedAgreement.fr_matches
#print axioms OIBridge.ReducedAgreement.not_red_matches_imp_bijective
#print axioms OIBridge.ReducedAgreement.not_red_forall_exists_matches_imp_bijective
#print axioms OIBridge.ReducedAgreement.fr_reduced_agreement
#print axioms OIBridge.ReducedAgreement.restr_univ
#print axioms OIBridge.ReducedAgreement.swap_tm
#print axioms OIBridge.ReducedAgreement.fc_not_tm
#print axioms OIBridge.ReducedAgreement.six_not_tm
#print axioms OIBridge.ReducedAgreement.swap_tree
#print axioms OIBridge.ReducedAgreement.run_hidMerge
#print axioms OIBridge.ReducedAgreement.hidMerge_tree
#print axioms OIBridge.ReducedAgreement.fr_not_treeStat
#print axioms OIBridge.ReducedAgreement.six_fr_not_treeSep_passive
#print axioms OIBridge.ReducedAgreement.six_red
#print axioms OIBridge.ReducedAgreement.fr_treeSep_of_red
