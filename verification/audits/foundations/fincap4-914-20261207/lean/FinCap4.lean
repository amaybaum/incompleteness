/- FinCap4.lean -- record-local kernel file of unit FINCAP-4 (#914): the action-labelled comb on
an arbitrary visible carrier (D1, D2, D-iff, D3, D4, D5) with the plan's controls. Checked
with `lake env lean` (v4.33.0), OIBridge, Mathlib and oleans of `FinCapMin.lean`, `FinCap2.lean`
and `FinCap3.lean` on `LEAN_PATH` (`comp/verdicts.py` builds them). -/
import FinCap3
import Mathlib.Data.Set.Finite.List
open Finset
set_option linter.unusedSectionVars false
namespace FinCap4
open FinCapMin FinCap2 FinCap3 OIBridge.Equivalence OIBridge.FiniteEntropy

/-! ## 1. D1: the comb, its realization predicate, and the dilation -/

variable {V A : Type} [DecidableEq V] {K : ℕ} {P0 : V → ℝ} {T : List (V × A) → V → ℝ}

section D1

/-- The reversed history `[(x_{n-1}, a_{n-1}), …, (x_0, a_0)]` of the first `n` slots. -/
def hist (τ : Traj V K) (a : Fin K → A) : ℕ → List (V × A)
  | 0 => []
  | n + 1 => if h : n < K then (τ ⟨n, by omega⟩, a ⟨n, h⟩) :: hist τ a n else hist τ a n

/-- The comb law `P_a(x_0, …, x_K) = P_0(x_0) Π_k T_k(x_{≤k}, a_{≤k})(x_{k+1})`; the conditional
`T_k` reads the history `(x_{≤k}, a_{≤k})` as the list `hist τ a (k + 1)`. -/
noncomputable def combLaw (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (a : Fin K → A)
    (τ : Traj V K) : ℝ := P0 (τ 0) * ∏ k : Fin K, T (hist τ a (k + 1)) (τ k.succ)

/-- The comb law's first `n` factors. -/
noncomputable def pre (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (a : Fin K → A) (τ : Traj V K)
    (n : ℕ) : ℝ :=
  P0 (τ 0) * ∏ i ∈ range n, if h : i < K then T (hist τ a (i + 1)) (τ ⟨i + 1, by omega⟩) else 1

/-- The state after `n` slots of `φ I_{a_{n-1}} ⋯ φ I_{a_0}`. -/
def cst {H : Type} (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H)) (a : Fin K → A) :
    ℕ → V × H → V × H
  | 0, s => s
  | n + 1, s => if h : n < K then φ (I (a ⟨n, h⟩) (cst φ I a n s)) else cst φ I a n s

/-- The visible trajectory of `s` under the action sequence `a`. -/
def ctraj {H : Type} (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H)) (a : Fin K → A)
    (s : V × H) : Traj V K := fun k => (cst φ I a k s).1

/-- **combReal**: the law of the visible trajectory under the initial law `P_0 ⊗ μ`. -/
noncomputable def combReal {H : Type} (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (P0 : V → ℝ) (a : Fin K → A) (τ : Traj V K) : ℝ :=
  ∑' s : V × H, if ctraj φ I a s = τ then P0 s.1 * μ s.2 else 0

theorem combReal_root {H : Type} [Fintype H] (φ : Equiv.Perm (V × H))
    (I : A → Equiv.Perm (V × H)) (μ : H → ℝ) (P0 : V → ℝ) (a : Fin K → A) (τ : Traj V K) :
    combReal φ I μ P0 a τ = ∑ h, if ctraj φ I a (τ 0, h) = τ then P0 (τ 0) * μ h else 0 := by
  classical
  rw [combReal, tsum_eq_sum (s := univ.image fun h => (τ 0, h)) fun s hs => if_neg fun e =>
    hs (mem_image.2 ⟨s.2, mem_univ _, by rw [← e]; rfl⟩), sum_image fun _ _ _ _ h =>
    (Prod.mk.inj h).2]

theorem hist_len (τ : Traj V K) (a : Fin K → A) (n : ℕ) : (hist τ a n).length = min n K := by
  induction n with
  | zero => simp [hist]
  | succ n ih =>
    rw [hist]; split_ifs with h
    · rw [List.length_cons, ih]; omega
    · rw [ih]; omega

theorem hist_agree {τ τ' : Traj V K} (a : Fin K → A) {n : ℕ}
    (h : ∀ i : Fin (K + 1), (i : ℕ) < n → τ i = τ' i) : hist τ a n = hist τ' a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [hist, hist]; split_ifs with hn
    · rw [ih fun i hi => h i (by omega), h ⟨n, by omega⟩ (by simp)]
    · exact ih fun i hi => h i (by omega)

theorem hist_map {X : Type} (g : X → V) (σ : Traj X K) (a : Fin K → A) (n : ℕ) :
    hist (fun k => g (σ k)) a n = (hist σ a n).map (Prod.map g id) := by
  induction n with
  | zero => rfl
  | succ n ih => unfold hist; split_ifs <;> simp [ih]

theorem pre_succ (τ : Traj V K) (a : Fin K → A) {n : ℕ} (h : n < K) : pre P0 T a τ (n + 1) =
    pre P0 T a τ n * T (hist τ a (n + 1)) (τ ⟨n + 1, by omega⟩) := by
  rw [pre, pre, prod_range_succ, dif_pos h, mul_assoc]

theorem pre_agree {τ τ' : Traj V K} (a : Fin K → A) {n : ℕ}
    (h : ∀ i : Fin (K + 1), (i : ℕ) ≤ n → τ i = τ' i) : pre P0 T a τ n = pre P0 T a τ' n := by
  rw [pre, pre, h 0 (by simp)]
  refine congrArg _ (prod_congr rfl fun i hi => ?_)
  have hi := mem_range.1 hi
  split_ifs
  · rw [hist_agree a fun j hj => h j (by omega), h _ (by simp; omega)]
  · rfl

theorem combLaw_pre (τ : Traj V K) (a : Fin K → A) : combLaw P0 T a τ = pre P0 T a τ K := by
  rw [combLaw, pre, ← Fin.prod_univ_eq_prod_range]
  exact congrArg _ (prod_congr rfl fun k _ => by rw [dif_pos k.2]; rfl)

/-- Setting slot `n + 1` to `y` multiplies the length-`n` prefix by `T_n(x_{≤n}, a_{≤n})(y)`. -/
theorem pre_update (τ : Traj V K) (a : Fin K → A) {n : ℕ} (h : n < K) (i : Fin (K + 1))
    (hi : (i : ℕ) = n + 1) (y : V) :
    pre P0 T a (Function.update τ i y) (n + 1) = pre P0 T a τ n * T (hist τ a (n + 1)) y := by
  have hag : ∀ j : Fin (K + 1), (j : ℕ) ≤ n → Function.update τ i y j = τ j :=
    fun j hj => Function.update_of_ne (fun e => by rw [e] at hj; omega) _ _
  rw [pre_succ _ _ h, pre_agree a hag, hist_agree a fun j hj => hag j (by omega),
    show (⟨n + 1, by omega⟩ : Fin (K + 1)) = i from Fin.ext hi.symm, Function.update_self]

/-- A prefix comparison: factors may differ only after the prefix product has vanished. -/
theorem prefix_eq (c : ℝ) (p q : ℕ → ℝ) : ∀ K : ℕ,
    (∀ n < K, c * ∏ i ∈ range n, q i ≠ 0 → p n = q n) →
      c * ∏ i ∈ range K, p i = c * ∏ i ∈ range K, q i
  | 0, _ => rfl
  | K + 1, h => by
    rw [prod_range_succ, prod_range_succ, ← mul_assoc, ← mul_assoc,
      prefix_eq c p q K fun n hn => h n (by omega)]
    by_cases h0 : c * ∏ i ∈ range K, q i = 0
    · simp [h0]
    · rw [h K (by omega) h0]

/-- **wfc_window**: a positive-probability context extends to a positive-probability
trajectory. -/
theorem wfc_window (hT : ∀ c, IsLaw (T c)) (a : Fin K → A) :
    ∀ m n, n + m = K → ∀ τ : Traj V K, pre P0 T a τ n ≠ 0 →
      ∃ τ' : Traj V K, (∀ i : Fin (K + 1), (i : ℕ) ≤ n → τ' i = τ i) ∧ combLaw P0 T a τ' ≠ 0
  | 0, n, h, τ, hp => by
    obtain rfl : n = K := by omega
    exact ⟨τ, fun _ _ => rfl, by rw [combLaw_pre]; exact hp⟩
  | m + 1, n, h, τ, hp => by
    obtain ⟨y, hy⟩ : ∃ y, T (hist τ a (n + 1)) y ≠ 0 := by
      by_contra hc; push Not at hc
      exact one_ne_zero ((hT _).2.unique (by rw [show T _ = 0 from funext hc]; exact hasSum_zero))
    obtain ⟨τ', h1, h2⟩ := wfc_window hT a m (n + 1) (by omega)
      (Function.update τ ⟨n + 1, by omega⟩ y) (by
      rw [pre_update τ a (by omega) _ rfl]; exact mul_ne_zero hp hy)
    exact ⟨τ', fun i hi => (h1 i (by omega)).trans
      (Function.update_of_ne (fun e => by rw [e] at hi; simp at hi) _ _), h2⟩

/-- The product-measure marginal on a set of coordinates. -/
theorem prod_marg_set {C U : Type} [Fintype C] [DecidableEq C] [Fintype U] [DecidableEq U]
    (f : C → U → ℝ) (hf : ∀ c, ∑ w, f c w = 1) (S : Finset C) (y : C → U) :
    ∑ u : C → U, (if ∀ c ∈ S, u c = y c then 1 else 0) * ∏ c, f c (u c) =
      ∏ c ∈ S, f c (y c) := by
  have h1 : ∀ u : C → U, (if ∀ c ∈ S, u c = y c then (1 : ℝ) else 0) * ∏ c, f c (u c) =
      ∏ c, (if c ∈ S then (if u c = y c then 1 else 0) else 1) * f c (u c) := fun u => by
    rw [prod_mul_distrib, prod_ite_mem, univ_inter, prod_boole]; congr
  rw [sum_congr rfl fun u _ => h1 u, ← Fintype.prod_sum (fun c w =>
    (if c ∈ S then (if w = y c then 1 else 0) else 1) * f c w),
    show ∏ c ∈ S, f c (y c) = ∏ c, if c ∈ S then f c (y c) else 1 by rw [prod_ite_mem, univ_inter]]
  exact prod_congr rfl fun c _ => by split_ifs <;> simp [hf c]

/-- **D1 (intervention dilation at horizon `K`, any visible carrier).** A finite action alphabet,
an initial law `P_0`, history conditionals `T` and WF-comb (every `P_a` finitely supported) have
one realization: `H` finite, one bijection `φ`, bijections `I b` of `V × H` that do not depend on
time, one prior `μ` on `H`, with the visible law of `φ I_{a_{K-1}} ⋯ φ I_{a_0}` under `P_0 ⊗ μ`
equal to `P_a` for every action sequence. Main's response-table construction on the window,
completed by `exists_perm_extending`, transported into `V × H`. -/
theorem d1 [Fintype A] [DecidableEq A] (P0 : V → ℝ) (T : List (V × A) → V → ℝ)
    (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hW : ∀ a : Fin K → A, (Function.support (combLaw P0 T a)).Finite) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
        ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ := by
  classical
  obtain ⟨x₀, -⟩ : ∃ x, P0 x ≠ 0 := by
    by_contra hc; push Not at hc
    exact one_ne_zero (hP0.2.unique (by rw [show P0 = 0 from funext hc]; exact hasSum_zero))
  -- the window: every coordinate of every positive-probability trajectory
  let W : Finset V :=
    insert x₀ (univ.biUnion fun a => (hW a).toFinset.biUnion fun τ => univ.image τ)
  have hWm : ∀ a τ, combLaw P0 T a τ ≠ 0 → ∀ i, τ i ∈ W := fun a τ hτ i =>
    mem_insert_of_mem (mem_biUnion.2 ⟨a, mem_univ _, mem_biUnion.2
      ⟨τ, (hW a).mem_toFinset.2 hτ, mem_image_of_mem _ (mem_univ i)⟩⟩)
  have win : ∀ (a : Fin K → A) (τ : Traj V K) n (hn : n ≤ K), pre P0 T a τ n ≠ 0 →
      τ ⟨n, by omega⟩ ∈ W := fun a τ n hn hp => by
    obtain ⟨τ', h1, h2⟩ := wfc_window hT a (K - n) n (by omega) τ hp
    rw [← h1 _ le_rfl]; exact hWm a τ' h2 _
  have wsum : ∀ (a : Fin K → A) τ n, n < K → pre P0 T a τ n ≠ 0 →
      ∑ v ∈ W, T (hist τ a (n + 1)) v = 1 := by
    intro a τ n hn hp
    have hz : ∀ y ∉ W, T (hist τ a (n + 1)) y = 0 := fun y hy => by
      by_contra h
      have := win a (Function.update τ ⟨n + 1, by omega⟩ y) (n + 1) hn (by
        rw [pre_update τ a hn _ rfl]; exact mul_ne_zero hp h)
      exact hy (by simpa using this)
    exact (hasSum_sum_of_ne_finset_zero hz).unique (hT _).2
  -- the hidden carrier: response tables, a history ledger, a pending action
  let w₀ : W := ⟨x₀, mem_insert_self _ _⟩
  let L := {l : List (W × A) // l.length ≤ K}
  have : Finite L := (List.finite_length_le (W × A) K).to_subtype
  letI : Fintype L := Fintype.ofFinite L
  let nil : L := ⟨[], by simp⟩
  let cm : List (W × A) → List (V × A) := List.map (Prod.map Subtype.val id)
  let f : L → W → ℝ := fun c w =>
    T (cm c.1) w + if w = w₀ then 1 - ∑ v ∈ W, T (cm c.1) v else 0
  have hf0 : ∀ c w, 0 ≤ f c w := fun c w => add_nonneg ((hT _).1 _) (by
    split_ifs <;> linarith [sum_le_hasSum W (fun i _ => (hT (cm c.1)).1 i) (hT (cm c.1)).2])
  have hf1 : ∀ c, ∑ w, f c w = 1 := fun c => by
    rw [sum_add_distrib, sum_ite_eq' univ w₀, if_pos (mem_univ _),
      sum_coe_sort W (T (cm c.1))]; ring
  let H := (L → W) × L × Option A
  let μ : H → ℝ := fun h => if h.2 = (nil, none) then ∏ c, f c (h.1 c) else 0
  let push : L → W → A → L := fun l x b => ⟨((x, b) :: l.1).take K, List.length_take_le _ _⟩
  have hpush : ∀ l x b, l.1.length < K → (push l x b).1 = (x, b) :: l.1 := fun l x b h =>
    List.take_of_length_le (by simp; omega)
  let g : W × H → W × H := fun z => z.2.2.2.elim z fun b =>
    (z.2.1 (push z.2.2.1 z.1 b), z.2.1, push z.2.2.1 z.1 b, none)
  let D : Finset (W × H) := univ.filter fun z => z.2.2.2.isSome ∧ z.2.2.1.1.length < K
  have hinj : Set.InjOn g ↑D := by
    rintro ⟨x, u, l, _ | b⟩ hz ⟨x', u', l', _ | b'⟩ hz' h <;> simp [D] at hz hz'
    have hu : u = u' := congrArg (fun z => z.2.1) h
    have hp : (push l x b).1 = (push l' x' b').1 := congrArg (fun z => (z.2.2.1 : L).1) h
    subst hu
    rw [hpush _ _ _ hz, hpush _ _ _ hz'] at hp
    obtain ⟨hxb, hl⟩ := List.cons.inj hp
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hxb
    rw [Subtype.ext hl]
  obtain ⟨σ, hσ⟩ := exists_perm_extending D g hinj
  let e : W × H ↪ V × H := (Function.Embedding.subtype _).prodMap (.refl _)
  let I : A → Equiv.Perm (V × H) := fun b => (Equiv.refl V).prodCongr ((Equiv.refl _).prodCongr
    ((Equiv.refl _).prodCongr (Equiv.swap none (some b))))
  have step : ∀ (x : W) u (l : L) b, l.1.length < K →
      transport e σ (I b (e (x, u, l, none))) = e (u (push l x b), u, push l x b, none) :=
    fun x u l b hl => by
    have : I b (e (x, u, l, none)) = e (x, u, l, some b) := by
      simp only [I, e, Equiv.prodCongr_apply, Prod.map, Equiv.refl_apply]; rfl
    rw [this, transport_apply, hσ _ (by simp [D, hl])]; rfl
  refine ⟨H, inferInstance, transport e σ, I, μ, fun h => ?_, ?_, fun a τ => ?_⟩
  · simp only [μ]; split_ifs
    exacts [prod_nonneg fun c _ => hf0 c _, le_rfl]
  · rw [Fintype.sum_prod_type, ← show ∏ c, ∑ w, f c w = 1 from prod_eq_one fun c _ => hf1 c,
      Fintype.prod_sum f]
    exact sum_congr rfl fun u _ => by
      rw [Fintype.sum_eq_single (nil, none) fun m hm => by simp [μ, hm]]; simp [μ]
  -- the ledger along a window trajectory `σ'` is its history
  let hl : Traj W K → ℕ → L := fun σ' n => ⟨hist σ' a n, by rw [hist_len]; omega⟩
  have hll : ∀ σ' n, n ≤ K → (hl σ' n).1.length = n := fun σ' n hn => by
    simp [hl, hist_len]; omega
  have phl : ∀ (σ' : Traj W K) n (h : n < K),
      push (hl σ' n) (σ' ⟨n, by omega⟩) (a ⟨n, h⟩) = hl σ' (n + 1) := fun σ' n h =>
    Subtype.ext (by rw [hpush _ _ _ (by rw [hll σ' n h.le]; exact h)]; simp [hl, hist, h])
  have wt : ∀ (x : W) (u : L → W) n, n ≤ K → ∃ y : W, ∃ l : L,
      cst (transport e σ) I a n (e (x, u, nil, none)) = e (y, u, l, none) ∧ l.1.length = n := by
    intro x u n; induction n with
    | zero => exact fun _ => ⟨x, nil, rfl, rfl⟩
    | succ n ih =>
      intro hn; obtain ⟨y, l, h1, h2⟩ := ih (by omega)
      exact ⟨_, _, by rw [cst, dif_pos (by omega : n < K), h1, step _ _ _ _ (by omega)],
        by rw [hpush _ _ _ (by omega)]; simp; omega⟩
  have fwd : ∀ (σ' : Traj W K) u n (hn : n ≤ K),
      (∀ k (hk : k < n), u (hl σ' (k + 1)) = σ' ⟨k + 1, by omega⟩) →
      cst (transport e σ) I a n (e (σ' 0, u, nil, none)) =
        e (σ' ⟨n, by omega⟩, u, hl σ' n, none) := by
    intro σ' u n; induction n with
    | zero => exact fun _ _ => rfl
    | succ n ih =>
      intro hn hu
      rw [cst, dif_pos (by omega : n < K), ih (by omega) fun k hk => hu k (by omega),
        step _ _ _ _ (by rw [hll σ' n (by omega)]; omega), phl _ _ (by omega), hu n (by omega)]
  have conv : ∀ (σ' : Traj W K) u,
      ctraj (transport e σ) I a (e (σ' 0, u, nil, none)) = (fun k => (σ' k : V)) →
      ∀ k (hk : k < K), u (hl σ' (k + 1)) = σ' ⟨k + 1, by omega⟩ := by
    intro σ' u h
    have key : ∀ n (hn : n ≤ K) k (hk : k < n), u (hl σ' (k + 1)) = σ' ⟨k + 1, by omega⟩ := by
      intro n; induction n with
      | zero => intro _ k hk; omega
      | succ n ih =>
        intro hn k hk
        rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
        · exact ih (by omega) k hk
        · have h2 := congrFun h ⟨k + 1, by omega⟩
          simp only [ctraj] at h2
          rw [cst, dif_pos (by omega), fwd σ' u k (by omega) (ih (by omega)),
            step _ _ _ _ (by rw [hll σ' k (by omega)]; omega), phl _ _ (by omega)] at h2
          exact Subtype.ext h2
    exact fun k hk => key K le_rfl k hk
  -- the law
  rw [combReal_root]
  by_cases h0 : P0 (τ 0) = 0
  · rw [combLaw, h0, zero_mul]; exact sum_eq_zero fun h _ => by simp
  have hτ0 : τ 0 ∈ W := win a τ 0 (Nat.zero_le _) (by simpa [pre] using h0)
  have hs : ∀ h : H, (if ctraj (transport e σ) I a (τ 0, h) = τ then P0 (τ 0) * μ h else 0) =
      (if ctraj (transport e σ) I a (e (⟨τ 0, hτ0⟩, h)) = τ then P0 (τ 0) else 0) * μ h :=
    fun h => by rw [ite_mul, zero_mul]; rfl
  rw [sum_congr rfl fun h _ => hs h, Fintype.sum_prod_type]
  refine (sum_congr rfl fun u _ => Fintype.sum_eq_single (nil, none) fun m hm => by
    simp [μ, hm]).trans ?_
  simp only [μ, if_true]
  by_cases hin : ∀ i, τ i ∈ W
  swap
  · rw [show combLaw P0 T a τ = 0 by by_contra h; exact hin (hWm a τ h)]
    refine sum_eq_zero fun u _ => ?_
    rw [if_neg, zero_mul]; intro hc; apply hin; intro i
    obtain ⟨y, l, h1, -⟩ := wt ⟨τ 0, hτ0⟩ u i (by have := i.2; omega)
    rw [← hc]; show (cst _ _ a i _).1 ∈ W; rw [h1]; exact y.2
  let σ' : Traj W K := fun k => ⟨τ k, hin k⟩
  have hτ : τ = fun k => (σ' k : V) := rfl
  let S : Finset L := univ.image fun k : Fin K => hl σ' (k + 1)
  let yv : L → W := fun c => σ' ⟨min c.1.length K, by omega⟩
  have hiff : ∀ u, ctraj (transport e σ) I a (e (⟨τ 0, hτ0⟩, u, nil, none)) = τ ↔
      ∀ c ∈ S, u c = yv c := fun u => by
    change ctraj (transport e σ) I a (e (σ' 0, u, nil, none)) = τ ↔ _
    have hy : ∀ k : Fin K, yv (hl σ' (k + 1)) = σ' k.succ := fun k =>
      congrArg σ' (Fin.ext (by simp [hll σ' (k + 1) k.2]))
    simp only [S, mem_image, mem_univ, true_and, forall_exists_index, forall_apply_eq_imp_iff, hy]
    constructor
    · intro h k; exact conv σ' u h k k.2
    · intro h; funext k
      show (cst _ _ a k _).1 = _
      rw [fwd σ' u k (by have := k.2; omega) fun j hj => h ⟨j, by have := k.2; omega⟩]; rfl
  simp only [hiff]
  rw [sum_congr rfl fun u _ => show _ = P0 (τ 0) * ((if ∀ c ∈ S, u c = yv c then 1 else 0) *
      ∏ c, f c (u c)) by split_ifs <;> ring, ← mul_sum, prod_marg_set f hf1 S yv,
    prod_image fun k _ j _ h => Fin.ext (by
      have := congrArg (fun c : L => c.1.length) h
      simp only [hll σ' _ k.2, hll σ' _ j.2] at this; omega),
    combLaw_pre, pre]
  rw [show ∏ k : Fin K, f (hl σ' (k + 1)) (yv (hl σ' (k + 1))) = ∏ n ∈ range K,
    (if h : n < K then f (hl σ' (n + 1)) (σ' ⟨n + 1, by omega⟩) else 1) by
      rw [← Fin.prod_univ_eq_prod_range]
      exact prod_congr rfl fun k _ => by
        rw [dif_pos k.2]; congr 1; exact congrArg σ' (Fin.ext (by simp [hll σ' (k + 1) k.2]))]
  refine prefix_eq _ _ _ K fun n hn hp => ?_
  rw [dif_pos hn, dif_pos hn]
  have hm : cm (hl σ' (n + 1)).1 = hist τ a (n + 1) := (hist_map Subtype.val σ' a (n + 1)).symm
  simp only [f, hm, wsum a τ n hn hp, sub_self, ite_self, add_zero]; rfl

end D1

/-! ## 2. D2 and D-iff: finitely many records per run, given a finitely supported start -/

section D2

/-- A finite-`H` realization of the comb: D1's conclusion. -/
def CombRealizable (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) : Prop :=
  ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
      ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ

/-- **FHs**: from each start, every root-conditional comb law has finite support. -/
def FHs (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) : Prop :=
  ∀ x, P0 x ≠ 0 → ∀ a : Fin K → A, {τ : Traj V K | τ 0 = x ∧ combLaw P0 T a τ ≠ 0}.Finite

/-- **D2.** A finite-`H` realization from a finitely supported `P_0` gives WF-comb. -/
theorem d2 (H : Type) [Fintype H] (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (hS : (Function.support P0).Finite)
    (h : ∀ (a : Fin K → A) τ, combReal φ I μ P0 a τ = combLaw P0 T a τ) (a : Fin K → A) :
    (Function.support (combLaw P0 T a)).Finite := by
  refine ((hS.prod (Set.finite_univ (α := H))).image (ctraj φ I a)).subset fun τ hτ => ?_
  rw [Function.mem_support, ← h, combReal_root] at hτ
  obtain ⟨x, -, hx⟩ := exists_ne_zero_of_sum_ne_zero hτ
  exact ⟨(τ 0, x), ⟨fun h0 => hx (by simp [h0]), trivial⟩, by by_contra c; exact hx (if_neg c)⟩

/-- Under FS, WF-comb (support across all starts) and FHs (per start) coincide. -/
theorem wfc_iff (hS : (Function.support P0).Finite) :
    (∀ a : Fin K → A, (Function.support (combLaw P0 T a)).Finite) ↔ FHs K P0 T :=
  ⟨fun h _ _ a => (h a).subset fun _ hτ => hτ.2, fun h a => (hS.biUnion fun x hx => h x hx a).subset
    fun τ hτ => Set.mem_biUnion (x := τ 0) (fun h0 => hτ (by simp [combLaw, h0])) ⟨rfl, hτ⟩⟩

/-- **D-iff.** Given FS, a finite-`H` realization exists exactly when FHs. Directions: `d1` (⇐),
`d2` (⇒). -/
theorem d_iff [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hS : (Function.support P0).Finite) : CombRealizable K P0 T ↔ FHs K P0 T := by
  rw [← wfc_iff hS]
  exact ⟨fun ⟨H, _, φ, I, μ, _, _, h⟩ => d2 H φ I μ hS h, d1 P0 T hP0 hT⟩

end D2

/-! ## 3. D3: finitely many response forms does not suffice -/

/-- **FD**: finitely many conditionals at positive-probability contexts. -/
def FD (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) : Prop :=
  {F : V → ℝ | ∃ (a : Fin K → A) (τ : Traj V K) (n : ℕ), n < K ∧ pre P0 T a τ n ≠ 0 ∧
    F = T (hist τ a (n + 1))}.Finite

/-- **D3.** FD does not suffice: `δ_0`, one action, the geometric conditional has FD and no
finite-`H` realization (by D2 it would be WF-comb). -/
theorem d3 : FD 1 (pt 0) (fun _ : List (ℕ × Unit) => geom) ∧
    ¬ CombRealizable 1 (pt 0) (fun _ : List (ℕ × Unit) => geom) := by
  refine ⟨(Set.finite_singleton geom).subset fun F ⟨_, _, _, _, _, hF⟩ => hF, ?_⟩
  rintro ⟨H, _, φ, I, μ, -, -, h⟩
  refine Set.infinite_univ (α := ℕ) (((d2 H φ I μ (by simp [pt_support]) h fun _ => ()).image
    fun τ => τ 1).subset fun n _ => ⟨Fin.cons 0 fun _ => n, ?_, rfl⟩)
  simp [combLaw, pt, geom]

/-! ## 4. D5: bounded fan-in across starts -/

section D5

theorem cst_inj {H : Type} (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (a : Fin K → A) : ∀ n, Function.Injective (cst φ I a n)
  | 0 => fun _ _ h => h
  | n + 1 => fun s t h => by
    simp only [cst] at h; split_ifs at h
    · exact cst_inj φ I a n ((I _).injective (φ.injective h))
    · exact cst_inj φ I a n h

/-- **D5 (bounded fan-in).** In a finite-`H` realization, at most `|H|` starts reach `x_k = y`
with positive probability, and every root-conditional probability is a subset sum of `μ`. -/
theorem d5 (H : Type) [Fintype H] (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (a : Fin K → A) (k : Fin (K + 1)) (y : V) (X : Finset V)
    (hX : ∀ x ∈ X, ∃ τ : Traj V K, τ 0 = x ∧ τ k = y ∧ combReal φ I μ P0 a τ ≠ 0) :
    X.card ≤ Fintype.card H ∧
      ∀ τ, ∃ S : Finset H, combReal φ I μ P0 a τ = P0 (τ 0) * ∑ h ∈ S, μ h := by
  classical
  refine ⟨?_, fun τ => ⟨univ.filter fun h => ctraj φ I a (τ 0, h) = τ, by
    rw [combReal_root, mul_sum, sum_filter]⟩⟩
  have : ∀ x : X, ∃ h : H, (cst φ I a k (x.1, h)).1 = y := fun ⟨x, hx⟩ => by
    obtain ⟨τ, rfl, hk, hτ⟩ := hX x hx
    rw [combReal_root] at hτ
    obtain ⟨h, -, hh⟩ := exists_ne_zero_of_sum_ne_zero hτ
    have hc : ctraj φ I a (τ 0, h) = τ := by by_contra c; exact hh (if_neg c)
    exact ⟨h, (congrFun hc k).trans hk⟩
  choose g hg using this
  rw [← Fintype.card_coe X]
  refine Fintype.card_le_of_injective (fun x => (cst φ I a k (x.1, g x)).2) fun x x' he => ?_
  exact Subtype.ext (congrArg Prod.fst (cst_inj φ I a k (Prod.ext ((hg x).trans (hg x').symm) he)))

end D5

/-! ## 5. D4: with infinitely many starts, the condition is per root, and not that alone -/

section D4

/-- **RB**: some `N` bounds the support of every root-conditional comb law. -/
def RB (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (N : ℕ) : Prop :=
  ∀ x (a : Fin K → A), ∃ S : Finset (Traj V K), S.card ≤ N ∧
    ∀ τ, τ 0 = x → combLaw P0 T a τ ≠ 0 → τ ∈ S

/-- **D4, necessity.** Any finite-`H` realization, any `P_0`: RB with `N = |H|`. -/
theorem d4_nec (H : Type) [Fintype H] (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (h : ∀ (a : Fin K → A) τ, combReal φ I μ P0 a τ = combLaw P0 T a τ) :
    RB K P0 T (Fintype.card H) := fun x a => by
  classical
  refine ⟨univ.image fun h => ctraj φ I a (x, h), card_image_le.trans card_univ.le,
    fun τ h0 hτ => ?_⟩
  rw [← h, combReal_root] at hτ
  obtain ⟨y, -, hy⟩ := exists_ne_zero_of_sum_ne_zero hτ
  exact mem_image.2 ⟨y, mem_univ _, by rw [← h0]; by_contra c; exact hy (if_neg c)⟩

/-- **D4, insufficiency.** `P_0 = geom` (full support on `ℕ`), every conditional `δ_0`, `K = 1`:
RB holds with `N = 1`, and no finite-`H` realization exists (all starts reach `0`: D5). -/
theorem d4_ins : RB 1 geom (fun _ : List (ℕ × Unit) => pt 0) 1 ∧
    ¬ CombRealizable 1 geom (fun _ : List (ℕ × Unit) => pt 0) := by
  refine ⟨fun x a => ⟨{Fin.cons x fun _ => 0}, le_rfl, fun τ h0 hτ => ?_⟩, ?_⟩
  · have h1 : τ 1 = 0 := by by_contra c; apply hτ; simp [combLaw, pt, c]
    rw [mem_singleton]; funext i; fin_cases i
    exacts [h0, h1]
  · rintro ⟨H, _, φ, I, μ, -, -, h⟩
    have := (d5 (P0 := geom) H φ I μ (fun _ => ()) 1 0 (range (Fintype.card H + 1)) fun x _ =>
      ⟨Fin.cons x fun _ => 0, rfl, rfl, by rw [h]; simp [combLaw, pt, geom]⟩).1
    simp at this

end D4

/-! ## 6. Controls: C3 specializations, CC0, CC2, CC4 (CC1 is `d3`, CC3 is `d4_ins`) -/
-- C3(0): D1's statement as fixed in the plan.
example [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hW : ∀ a : Fin K → A, (Function.support (combLaw P0 T a)).Finite) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
        ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ :=
  d1 P0 T hP0 hT hW
/-- C3(i): at `Fintype V`, D1 is §3.4's theorem on the finite state space `V × H`. -/
theorem c3_i [Fintype V] [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧ ∀ (a : Fin K → A) τ,
        ∑ s : V × H, (if ctraj φ I a s = τ then P0 s.1 * μ s.2 else 0) = combLaw P0 T a τ := by
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := d1 P0 T hP0 hT fun _ => Set.toFinite _
  exact ⟨H, _, φ, I, μ, h0, h1, fun a τ => by rw [← h, combReal, tsum_fintype]⟩
/-- The projection lemma: at `K = 1` the realized law is `P_0 x · step1`. -/
theorem combReal_one {H : Type} [Fintype H] (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (P0 : V → ℝ) (b : A) (x y : V) :
    combReal φ I μ P0 (fun _ : Fin 1 => b) (Fin.cons x fun _ => y : Traj V 1) =
      P0 x * step1 φ (I b) μ x y := by
  rw [combReal_root, step1, mul_sum]; refine sum_congr rfl fun h _ => ?_
  have : ctraj φ I (fun _ : Fin 1 => b) (x, h) = (Fin.cons x fun _ => y : Traj V 1) ↔
      (φ (I b (x, h))).1 = y := by rw [funext_iff, Fin.forall_fin_two]; simp [ctraj, cst]
  simp only [Fin.cons_zero, this]; split_ifs <;> simp
/-- C3(ii): D1 at `K = 1` gives N4a's conclusion. -/
theorem c3_ii [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hW : ∀ a : Fin 1 → A, (Function.support (combLaw P0 T a)).Finite) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
        ∀ b x y, P0 x * step1 φ (I b) μ x y = P0 x * T [(x, b)] y := by
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := d1 P0 T hP0 hT hW
  exact ⟨H, _, φ, I, μ, h0, h1, fun b x y => by rw [← combReal_one, h]; simp [combLaw, hist]⟩
/-- C3(iii): one action, `Fintype V`: `RevRealizable`, initial law `P_0 ⊗ μ`. -/
theorem c3_iii [Fintype V] {T : List (V × Unit) → V → ℝ} (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) :
    RevRealizable (combLaw (K := K) P0 T fun _ => ()) := by
  classical
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := c3_i (K := K) hP0 hT
  have hc : ∀ n ≤ K, ∀ s, cst φ I (fun _ : Fin K => ()) n s = ((I ()).trans φ)^[n] s := by
    intro n; induction n with
    | zero => exact fun _ _ => rfl
    | succ n ih => intro hn s; rw [cst, dif_pos (by omega), ih (by omega),
        Function.iterate_succ_apply']; rfl
  refine ⟨⟨H, inferInstance, inferInstance, (I ()).trans φ, fun s => P0 s.1 * μ s.2⟩,
    ⟨fun s => mul_nonneg (hP0.1 _) (h0 _), ?_⟩, funext fun τ => ?_⟩
  · rw [Fintype.sum_prod_type]; simp only [← mul_sum, h1, mul_one]
    exact (tsum_fintype P0).symm.trans hP0.2.tsum_eq
  · rw [← h _ τ, RevReal.law, marg, sum_filter]; exact sum_congr rfl fun s _ => by
      rw [show RevReal.traj _ s = ctraj φ I (fun _ => ()) s from funext fun k => by
        simp only [RevReal.traj, RevReal.states, ctraj, hc k (Nat.lt_succ_iff.1 k.2)]]
noncomputable def fm (F : Traj V K → ℝ) : ℕ → Traj V K → ℝ
  | 0 => F
  | m + 1 => fun τ => ∑' y, fm F m (Function.update τ ⟨K - m, by omega⟩ y)
theorem fm_law (hT : ∀ c, IsLaw (T c)) (a : Fin K → A) :
    ∀ m ≤ K, ∀ τ, fm (combLaw P0 T a) m τ = pre P0 T a τ (K - m)
  | 0, _, τ => combLaw_pre τ a
  | m + 1, hm, τ => by
    obtain ⟨n, hn⟩ : ∃ n, K - m = n + 1 := ⟨K - m - 1, by omega⟩
    simp only [fm, fm_law hT a m (by omega)]
    rw [tsum_congr fun y => (congrArg (pre P0 T a _) hn).trans
      (pre_update τ a (n := n) (by omega) _ (by simp [hn]) y), tsum_mul_left, (hT _).2.tsum_eq,
      mul_one, show K - (m + 1) = n by omega]
/-- C3(iv): realized conditional of `X_{k+1}` = `T_k(context)`, for every extending `a`. -/
theorem c3_iv [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hW : ∀ a : Fin K → A, (Function.support (combLaw P0 T a)).Finite) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧ ∀ (a : Fin K → A) τ k (hk : k < K),
        fm (combReal φ I μ P0 a) (K - (k + 1)) τ =
          fm (combReal φ I μ P0 a) (K - k) τ * T (hist τ a (k + 1)) (τ ⟨k + 1, by omega⟩) := by
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := d1 P0 T hP0 hT hW
  refine ⟨H, _, φ, I, μ, h0, h1, fun a τ k hk => ?_⟩
  rw [show combReal φ I μ P0 a = combLaw P0 T a from funext (h a), fm_law hT a _ (by omega),
    fm_law hT a _ (by omega), show K - (K - (k + 1)) = k + 1 by omega,
    show K - (K - k) = k by omega, pre_succ τ a hk]
noncomputable def bern (r : ℝ) : ℕ → ℝ := fun y => if y = 0 then r else if y = 1 then 1 - r else 0
theorem bern_law {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : IsLaw (bern r) := by
  refine ⟨fun y => by unfold bern; split_ifs <;> linarith, ?_⟩
  convert (hasSum_ite_eq 0 r).add (hasSum_ite_eq 1 (1 - r)) using 1 <;> [funext y; ring]
  unfold bern; split_ifs <;> simp_all
noncomputable def r0 (c : List (ℕ × Bool)) : ℝ :=
  1 / (((c.map fun p => p.1 + if p.2 then 1 else 0).sum : ℕ) + 2)
/-- CC0(a): `V = ℕ`, `A = Bool`, `K = 2`, `T` reads past states and actions (not Markov);
D1's realization gives `P_a(1, 0, 1) = 3/32` for `a = (true, false)`. -/
theorem cc0a : r0 [(0, false), (0, false)] ≠ r0 [(0, false), (1, true)] ∧
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (ℕ × H)) (I : Bool → Equiv.Perm (ℕ × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧ combReal φ I μ (bern (1 / 2))
        (fun k : Fin 2 => k = 0) (fun i : Fin 3 => if i = 1 then 0 else 1) = 3 / 32 := by
  have hb : ∀ r y, bern r y ≠ 0 → y < 2 := fun r y h => by
    by_contra c; exact h (by unfold bern; rw [if_neg (by omega), if_neg (by omega)])
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := d1 (K := 2) (bern (1 / 2)) (fun c => bern (r0 c))
    (bern_law (by norm_num) (by norm_num)) (fun c => bern_law (by unfold r0; positivity)
      (by unfold r0; rw [div_le_one (by positivity)]; linarith)) fun a =>
    (Set.Finite.pi fun _ => Set.finite_Iio 2).subset fun τ hτ i _ => by
      simp only [Function.mem_support, combLaw, Fin.prod_univ_two, mul_ne_zero_iff] at hτ
      fin_cases i; exacts [hb _ _ hτ.1, hb _ _ hτ.2.1, hb _ _ hτ.2.2]
  refine ⟨by norm_num [r0], H, _, φ, I, μ, h0, h1, ?_⟩
  rw [h]; simp [combLaw, hist, bern, r0, Fin.prod_univ_two]; norm_num
-- The `ℤ` translation: full-support initial law, conditional `δ_{x+1}`.
noncomputable def zP0 : ℤ → ℝ := fun z => geom (Equiv.intEquivNat z)
def zT : List (ℤ × Unit) → ℤ → ℝ := fun c => pt ((c.headD (0, ())).1 + 1)
/-- CC0(b): the data of CC1-CC3 and D4 are laws. -/
theorem cc0b : IsLaw (pt (0 : ℕ)) ∧ IsLaw geom ∧ IsLaw zP0 ∧ ∀ c, IsLaw (zT c) :=
  ⟨⟨fun x => by unfold pt; split_ifs <;> norm_num, hasSum_ite_eq _ 1⟩, geom_law,
    ⟨fun z => geom_law.1 _, Equiv.intEquivNat.hasSum_iff.2 geom_law.2⟩,
    fun c => ⟨fun x => by unfold zT pt; split_ifs <;> norm_num, hasSum_ite_eq _ 1⟩⟩
/-- CC2: the `ℤ` translation is realizable (`H` a point) and fails WF-comb and FD. -/
theorem cc2 : CombRealizable 1 zP0 zT ∧
    ¬ (∀ a : Fin 1 → Unit, (Function.support (combLaw zP0 zT a)).Finite) ∧ ¬ FD 1 zP0 zT := by
  have hl : ∀ x, zP0 x ≠ 0 := fun x => by simp [zP0, geom]
  refine ⟨⟨Unit, inferInstance, (Equiv.addRight 1).prodCongr (Equiv.refl _), fun _ => Equiv.refl _,
    fun _ => 1, fun _ => zero_le_one, by simp, fun a τ => ?_⟩, fun h => ?_, fun h => ?_⟩
  · rw [show τ = Fin.cons (τ 0) fun _ => τ 1 from funext fun i => by fin_cases i <;> rfl,
      show a = fun _ => () from Subsingleton.elim _ _, combReal_one]
    simp [step1, combLaw, hist, zT, pt, eq_comm]
  · exact Set.infinite_univ (α := ℤ) (((h fun _ => ()).image fun τ => τ 0).subset fun x _ =>
      ⟨Fin.cons x fun _ => x + 1, by simp [combLaw, hist, zT, pt, hl], rfl⟩)
  · refine Set.infinite_of_injective_forall_mem (f := fun x : ℤ => pt (x + 1))
      (fun x x' e => (by simpa [pt] using congrFun e (x' + 1) : x' = x).symm) (fun x => ?_) h
    exact ⟨fun _ => (), fun _ => x, 0, zero_lt_one, by simp [pre, hl], by simp [zT, hist]⟩
/-- CC4: `A = ℕ`, distinct laws on `Bool`: D1's conclusion fails (`n4c_ctr`, `combReal_one`). -/
theorem cc4 {H : Type} [Fintype H] [DecidableEq H] (φ : Equiv.Perm (Bool × H)) (μ : H → ℝ)
    (I : ℕ → Equiv.Perm (Bool × H)) : ¬ ∀ (a : Fin 1 → ℕ) τ, combReal φ I μ (pt false) a τ =
      combLaw (pt false) (fun c => L (c.headD (false, 0)).2) a τ := fun h =>
  n4c_ctr φ μ I fun n y => by
    simpa [combReal_one, combLaw, hist, pt] using h (fun _ => n) (Fin.cons false fun _ => y)

end FinCap4

#print axioms FinCap4.d1
#print axioms FinCap4.d2
#print axioms FinCap4.d_iff
#print axioms FinCap4.d3
#print axioms FinCap4.d5
#print axioms FinCap4.d4_nec
#print axioms FinCap4.d4_ins
#print axioms FinCap4.c3_i
#print axioms FinCap4.combReal_one
#print axioms FinCap4.c3_ii
#print axioms FinCap4.c3_iii
#print axioms FinCap4.c3_iv
#print axioms FinCap4.cc0a
#print axioms FinCap4.cc0b
#print axioms FinCap4.cc2
#print axioms FinCap4.cc4
