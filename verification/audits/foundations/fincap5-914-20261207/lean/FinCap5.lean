/- FinCap5.lean -- record-local kernel file of unit FINCAP-5 (#914): the finite-hidden-carrier
comb with infinitely many starts (F5-nec, F5-suf, F5-iff) with the plan's controls. Checked with
`lake env lean` (v4.33.0), OIBridge, Mathlib and oleans of `FinCapMin.lean`, `FinCap2.lean`,
`FinCap3.lean` and `FinCap4.lean` on `LEAN_PATH` (`comp/verdicts.py` builds them). -/
import FinCap4
open Finset
set_option linter.unusedSectionVars false
namespace FinCap5
open FinCapMin FinCap4 OIBridge.Equivalence

variable {V A : Type} [DecidableEq V] {K : ℕ} {P0 : V → ℝ} {T : List (V × A) → V → ℝ}

/-- **BF (bounded fan-in)**: conditioned on each start, at most `N` starts reach each record at
each slot with positive probability. -/
def BF (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (N : ℕ) : Prop :=
  ∀ (a : Fin K → A) (k : Fin (K + 1)) (y : V) (X : Finset V),
    (∀ x ∈ X, ∃ τ : Traj V K, τ 0 = x ∧ τ k = y ∧ combLaw P0 T a τ ≠ 0) → X.card ≤ N
/-- **VF (finitely many response values)**: the root-conditional record probabilities take
finitely many values. -/
def VF (K : ℕ) (P0 : V → ℝ) (T : List (V × A) → V → ℝ) : Prop :=
  {r : ℝ | ∃ (x : V) (a : Fin K → A) (τ : Traj V K), P0 x ≠ 0 ∧ τ 0 = x ∧
    r = combLaw P0 T a τ / P0 x}.Finite

/-! ## 1. F5-nec -/

/-- **F5-nec.** A finite-`H` realization gives BF with `N = |H|` and VF, with at most `2^|H|`
root-conditional values (from `d5`). -/
theorem f5_nec (H : Type) [Fintype H] (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
    (μ : H → ℝ) (h : ∀ (a : Fin K → A) τ, combReal φ I μ P0 a τ = combLaw P0 T a τ) :
    BF K P0 T (Fintype.card H) ∧ VF K P0 T ∧
      {r : ℝ | ∃ (x : V) (a : Fin K → A) (τ : Traj V K), P0 x ≠ 0 ∧ τ 0 = x ∧
        r = combLaw P0 T a τ / P0 x}.ncard ≤ 2 ^ Fintype.card H := by
  classical
  have hsub : {r : ℝ | ∃ (x : V) (a : Fin K → A) (τ : Traj V K), P0 x ≠ 0 ∧ τ 0 = x ∧
      r = combLaw P0 T a τ / P0 x} ⊆ ↑(univ.powerset.image fun S : Finset H => ∑ h ∈ S, μ h) := by
    rintro r ⟨x, a, τ, hx, rfl, rfl⟩
    obtain ⟨S, hS⟩ := (d5 (P0 := P0) H φ I μ a 0 (τ 0) ∅ (by simp)).2 τ
    rw [← h, hS, mul_div_cancel_left₀ _ hx]
    exact mem_coe.2 (mem_image.2 ⟨S, mem_powerset.2 (subset_univ _), rfl⟩)
  refine ⟨fun a k y X hX => (d5 (P0 := P0) H φ I μ a k y X fun x hx => ?_).1,
    (finite_toSet _).subset hsub, ?_⟩
  · obtain ⟨τ, h1, h2, h3⟩ := hX x hx; exact ⟨τ, h1, h2, by rwa [h]⟩
  · refine (Set.ncard_le_ncard hsub (finite_toSet _)).trans ?_
    rw [Set.ncard_coe_finset]; exact card_image_le.trans (card_powerset _).le

/-! ## 2. F5-suf -/

section Suf
theorem fin_of_bdd {X : Type} {s : Set X} {N : ℕ} (h : ∀ S : Finset X, ↑S ⊆ s → S.card ≤ N) :
    s.Finite := by
  by_contra hs
  obtain ⟨S, hS, hc⟩ := Set.Infinite.exists_subset_card_eq hs (N + 1)
  have := h S hS; omega
/-- Labels separating the points of each fibre of size at most `N`. -/
theorem exists_label {X Y : Type} (G : X → Prop) (key : X → Y) (N : ℕ)
    (h : ∀ y (S : Finset X), (∀ x ∈ S, G x ∧ key x = y) → S.card ≤ N) :
    ∃ ℓ : X → Fin (N + 1), ∀ x x', G x → G x' → key x = key x' → ℓ x = ℓ x' → x = x' := by
  classical
  have hj : ∀ y, ∃ j : X → Fin (N + 1), Set.InjOn j {x | G x ∧ key x = y} := fun y => by
    have hf : {x | G x ∧ key x = y}.Finite := fin_of_bdd fun S hS => h y S fun x hx => hS hx
    have hc : hf.toFinset.card ≤ N + 1 :=
      (h y _ fun x hx => hf.mem_toFinset.1 hx).trans (Nat.le_succ N)
    refine ⟨fun x => if hx : x ∈ hf.toFinset then Fin.castLE hc (hf.toFinset.equivFin ⟨x, hx⟩)
      else 0, fun x hx x' hx' e => ?_⟩
    have hx := hf.mem_toFinset.2 hx; have hx' := hf.mem_toFinset.2 hx'
    simp only [dif_pos hx, dif_pos hx'] at e
    exact congrArg Subtype.val (hf.toFinset.equivFin.injective (Fin.castLE_injective hc e))
  choose j hj using hj
  exact ⟨fun x => j (key x) x, fun x x' hx hx' hk e =>
    hj (key x) ⟨hx, rfl⟩ ⟨hx', hk.symm⟩ (by
      have e' : j (key x) x = j (key x') x' := e; rwa [← hk] at e')⟩
/-- Extension of a partial injection to a permutation of `X × H`, `X` infinite, `H` finite,
when a slice `X × {h₀}` misses both the domain and the image. -/
theorem perm_ext {X H : Type} [Infinite X] [Finite H] (D : Set (X × H)) (g : X × H → X × H)
    (hg : Set.InjOn g D) (h0 : H) (hD : ∀ v, (v, h0) ∉ D) (hgD : ∀ v, (v, h0) ∉ g '' D) :
    ∃ σ : Equiv.Perm (X × H), ∀ s ∈ D, σ s = g s := by
  have key : ∀ S : Set (X × H), (∀ v, (v, h0) ∉ S) → Cardinal.mk ↥Sᶜ = Cardinal.mk (X × H) :=
    fun S hS => le_antisymm (Cardinal.mk_set_le _) (by
      have : Nonempty H := ⟨h0⟩
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mul_eq_left
        (Cardinal.aleph0_le_mk X) ((Cardinal.lt_aleph0_of_finite H).le.trans
        (Cardinal.aleph0_le_mk X)) (Cardinal.mk_ne_zero H)]
      exact Cardinal.mk_le_of_injective (f := fun v => (⟨(v, h0), hS v⟩ : ↥Sᶜ))
        fun v w e => congrArg (fun s : ↥Sᶜ => s.1.1) e)
  let f : D ↪ X × H := ⟨fun s => g s, fun s t e => Subtype.ext (hg s.2 t.2 e)⟩
  obtain ⟨σ, hσ⟩ := Cardinal.extend_function f (by
    rw [show Set.range f = g '' D by
      ext s; exact ⟨fun ⟨t, ht⟩ => ⟨t.1, t.2, ht⟩, fun ⟨t, ht, e⟩ => ⟨⟨t, ht⟩, e⟩⟩]
    exact Cardinal.eq.1 ((key D hD).trans (key _ hgD).symm))
  exact ⟨σ, fun s hs => hσ ⟨s, hs⟩⟩
/-- The actions issued before slot `k`. -/
def apf (k : Fin (K + 1)) (a : Fin K → A) : Fin K → Option A :=
  fun i => if (i : ℕ) < k then some (a i) else none
theorem apf_agree {k : Fin (K + 1)} {a a' : Fin K → A} (h : apf k a = apf k a') (i : Fin K)
    (hi : (i : ℕ) < k) : a i = a' i := by
  simpa [apf, hi] using congrFun h i
theorem apf_succ (k : Fin K) (a a' : Fin K → A) :
    apf k.castSucc a = apf k.castSucc a' ∧ a k = a' k ↔ apf k.succ a = apf k.succ a' := by
  constructor
  · rintro ⟨h1, h2⟩; funext i; simp only [apf]
    by_cases hi : (i : ℕ) < k
    · have hs : (i : ℕ) < k.succ := by rw [Fin.val_succ]; omega
      rw [if_pos hs, if_pos hs, apf_agree h1 i (by rw [Fin.val_castSucc]; exact hi)]
    · by_cases hk : (i : ℕ) = k
      · rw [show i = k from Fin.ext hk, h2]
      · have hs : ¬ (i : ℕ) < k.succ := by rw [Fin.val_succ]; omega
        rw [if_neg hs, if_neg hs]
  · intro h; refine ⟨funext fun i => ?_, apf_agree h k (by rw [Fin.val_succ]; omega)⟩
    simp only [apf]
    by_cases hi : (i : ℕ) < k
    · have hs : (i : ℕ) < k.castSucc := by rw [Fin.val_castSucc]; exact hi
      rw [if_pos hs, if_pos hs, apf_agree h i (by rw [Fin.val_succ]; omega)]
    · have hs : ¬ (i : ℕ) < k.castSucc := by rw [Fin.val_castSucc]; exact hi
      rw [if_neg hs, if_neg hs]
/-- **Realization from a causal noise run with bounded fan-in.** `V` infinite; a finite noise
law `ν`, a run map `F` that starts at `x`, reads `a` causally and has the comb's
root-conditional law, and BF, give a finite-`H` realization. The hidden state carries the noise,
a slot clock, the actions issued, a pending action and a fan-in label. -/
theorem real_of_run [Infinite V] [Fintype A] {N : ℕ} (hBF : BF K P0 T N) {U : Type}
    [Fintype U] (ν : U → ℝ) (hν0 : ∀ u, 0 ≤ ν u) (hν1 : ∑ u, ν u = 1)
    (F : V → (Fin K → A) → U → Traj V K) (hF0 : ∀ x a u, F x a u 0 = x)
    (hFc : ∀ x a a' u (k : Fin (K + 1)), (∀ i : Fin K, (i : ℕ) < k → a i = a' i) →
      F x a u k = F x a' u k)
    (hFl : ∀ x a τ, P0 x ≠ 0 → τ 0 = x →
      (∑ u, if F x a u = τ then ν u else 0) * P0 x = combLaw P0 T a τ) :
    CombRealizable K P0 T := by
  classical
  have hpos : ∀ x a u, P0 x ≠ 0 → ν u ≠ 0 → combLaw P0 T a (F x a u) ≠ 0 := fun x a u hx hu => by
    rw [← hFl x a _ hx (hF0 x a u)]
    refine mul_ne_zero (lt_of_lt_of_le (lt_of_le_of_ne (hν0 u) (Ne.symm hu)) ?_).ne' hx
    simpa using single_le_sum (f := fun u' => if F x a u' = F x a u then ν u' else 0)
      (fun u' _ => by split_ifs; exacts [hν0 u', le_rfl]) (mem_univ u)
  have hlab : ∀ (k : Fin (K + 1)) (b : Fin K → Option A) (u : U), ∃ ℓ : V → Fin (N + 1),
      (k = 0 → ℓ = 0) ∧ ∀ x x' a, apf k a = b → P0 x ≠ 0 → P0 x' ≠ 0 → ν u ≠ 0 →
        F x a u k = F x' a u k → ℓ x = ℓ x' → x = x' := by
    intro k b u
    by_cases hk : k = 0
    · subst hk; exact ⟨0, fun _ => rfl, fun x x' a _ _ _ _ he _ => by rwa [hF0, hF0] at he⟩
    by_cases hb : ¬ ∃ a, apf k a = b
    · exact ⟨0, fun h => absurd h hk, fun x x' a ha => absurd ⟨a, ha⟩ hb⟩
    obtain ⟨a0, ha0⟩ := not_not.1 hb
    by_cases hu : ν u = 0
    · exact ⟨0, fun h => absurd h hk, fun _ _ _ _ _ _ h => absurd hu h⟩
    obtain ⟨ℓ, hℓ⟩ := exists_label (fun x => P0 x ≠ 0) (fun x => F x a0 u k) N fun y S hS =>
      hBF a0 k y S fun x hx => ⟨F x a0 u, hF0 x a0 u, (hS x hx).2, hpos x a0 u (hS x hx).1 hu⟩
    refine ⟨ℓ, fun h => absurd h hk, fun x x' a ha hx hx' _ he hl => hℓ x x' hx hx' ?_ hl⟩
    have ag := fun x => hFc x a a0 u k fun i hi => apf_agree (ha.trans ha0.symm) i hi
    exact (ag x).symm.trans (he.trans (ag x'))
  choose lab hlab using hlab
  let H := U × Fin (K + 1) × (Fin K → Option A) × Option A × Fin (N + 1)
  let Rs : Fin (K + 1) → V → (Fin K → A) → U → Option A → V × H := fun k x a u p =>
    (F x a u k, u, k, apf k a, p, lab k (apf k a) u x)
  have Rkey : ∀ k k' x x' a a' u u' p p', P0 x ≠ 0 → P0 x' ≠ 0 → ν u ≠ 0 →
      (Rs k x a u p = Rs k' x' a' u' p' ↔
        k = k' ∧ x = x' ∧ u = u' ∧ apf k a = apf k a' ∧ p = p') := by
    intro k k' x x' a a' u u' p p' hx hx' hu
    constructor
    · intro e
      have e2 : u = u' := congrArg (fun s : V × H => s.2.1) e
      have e3 : k = k' := congrArg (fun s : V × H => s.2.2.1) e
      have e5 : p = p' := congrArg (fun s : V × H => s.2.2.2.2.1) e
      subst e2 e3 e5
      have e1 : F x a u k = F x' a' u k := congrArg Prod.fst e
      have e4 : apf k a = apf k a' := congrArg (fun s : V × H => s.2.2.2.1) e
      have e6 : lab k (apf k a) u x = lab k (apf k a) u x' := by
        have h6 : lab k (apf k a) u x = lab k (apf k a') u x' :=
          congrArg (fun s : V × H => s.2.2.2.2.2) e
        rwa [← e4] at h6
      exact ⟨rfl, (hlab _ _ _).2 x x' a rfl hx hx' hu
        (e1.trans (hFc x' a' a _ _ fun i hi => (apf_agree e4 i hi).symm)) e6, rfl, e4, rfl⟩
    · rintro ⟨rfl, rfl, rfl, e, rfl⟩
      simp only [Rs, e, hFc _ a a' _ _ fun i hi => apf_agree e i hi]
  let dom : Fin K × V × (Fin K → A) × U → V × H := fun q =>
    Rs q.1.castSucc q.2.1 q.2.2.1 q.2.2.2 (some (q.2.2.1 q.1))
  let img : Fin K × V × (Fin K → A) × U → V × H := fun q =>
    Rs q.1.succ q.2.1 q.2.2.1 q.2.2.2 none
  let good : Fin K × V × (Fin K → A) × U → Prop := fun q => P0 q.2.1 ≠ 0 ∧ ν q.2.2.2 ≠ 0
  have hdi : ∀ q q', good q → good q' → (dom q = dom q' ↔ img q = img q') := by
    rintro ⟨k, x, a, u⟩ ⟨k', x', a', u'⟩ hq hq'
    obtain ⟨hx, hu⟩ : P0 x ≠ 0 ∧ ν u ≠ 0 := hq
    obtain ⟨hx', -⟩ : P0 x' ≠ 0 ∧ ν u' ≠ 0 := hq'
    show Rs k.castSucc x a u (some (a k)) = Rs k'.castSucc x' a' u' (some (a' k')) ↔
      Rs k.succ x a u none = Rs k'.succ x' a' u' none
    rw [Rkey _ _ _ _ _ _ _ _ _ _ hx hx' hu, Rkey _ _ _ _ _ _ _ _ _ _ hx hx' hu,
      Fin.castSucc_inj, Fin.succ_inj]
    constructor
    · rintro ⟨rfl, rfl, rfl, h1, h2⟩
      exact ⟨rfl, rfl, rfl, (apf_succ _ _ _).1 ⟨h1, Option.some.inj h2⟩, rfl⟩
    · rintro ⟨rfl, rfl, rfl, h1, -⟩
      exact ⟨rfl, rfl, rfl, ((apf_succ _ _ _).2 h1).1, congrArg some ((apf_succ _ _ _).2 h1).2⟩
  let D : Set (V × H) := {s | ∃ q, good q ∧ dom q = s}
  let g : V × H → V × H := fun s => if h : ∃ q, good q ∧ dom q = s then img h.choose else s
  have gdom : ∀ q, good q → g (dom q) = img q := fun q hq => by
    have h : ∃ q', good q' ∧ dom q' = dom q := ⟨q, hq, rfl⟩
    simp only [g, dif_pos h]
    exact (hdi _ _ h.choose_spec.1 hq).1 h.choose_spec.2
  have ginj : Set.InjOn g D := by
    rintro _ ⟨q, hq, rfl⟩ _ ⟨q', hq', rfl⟩ e
    rw [gdom q hq, gdom q' hq'] at e
    exact (hdi q q' hq hq').2 e
  obtain ⟨u0, -, -⟩ := exists_ne_zero_of_sum_ne_zero (s := univ) (f := ν)
    (by rw [hν1]; exact one_ne_zero)
  let init : U → H := fun u => (u, 0, fun _ => none, none, 0)
  obtain ⟨σ, hσ⟩ := perm_ext D g ginj (init u0)
    (fun v => by
      rintro ⟨q, -, e⟩
      simpa [dom, Rs, init] using congrArg (fun s : V × H => s.2.2.2.2.1) e)
    (fun v => by
      rintro ⟨_, ⟨q, hq, rfl⟩, e⟩
      rw [gdom q hq] at e
      simpa [img, Rs, init] using congrArg (fun s : V × H => s.2.2.1) e)
  let I : A → Equiv.Perm (V × H) := fun b => (Equiv.refl V).prodCongr ((Equiv.refl U).prodCongr
    ((Equiv.refl _).prodCongr ((Equiv.refl _).prodCongr
      ((Equiv.swap none (some b)).prodCongr (Equiv.refl _)))))
  have hI : ∀ b k x a u, I b (Rs k x a u none) = Rs k x a u (some b) := fun b k x a u => by
    rfl
  let μ : H → ℝ := fun h => ∑ u, if h = init u then ν u else 0
  refine ⟨H, inferInstance, σ, I, μ, fun h => sum_nonneg fun u _ => by
    split_ifs; exacts [hν0 u, le_rfl], ?_, fun a τ => ?_⟩
  · rw [sum_comm]; refine (sum_congr rfl fun u _ => ?_).trans hν1
    exact Eq.trans (sum_eq_single_of_mem (init u) (mem_univ _) fun h _ hne => by simp [hne]) (by simp)
  have fwd : ∀ x u, P0 x ≠ 0 → ν u ≠ 0 → ∀ n (hn : n ≤ K),
      cst σ I a n (x, init u) = Rs ⟨n, by omega⟩ x a u none := by
    intro x u hx hu n
    induction n with
    | zero =>
      intro _
      show (x, init u) = Rs 0 x a u none
      have h0 : apf (0 : Fin (K + 1)) a = fun _ => none := funext fun i => by simp [apf]
      simp only [Rs, hF0, h0, (hlab 0 (fun _ => none) u).1 rfl]
      rfl
    | succ n ih =>
      intro hn
      rw [cst, dif_pos (show n < K by omega), ih (by omega)]
      show σ (I (a ⟨n, hn⟩) (Rs (⟨n, hn⟩ : Fin K).castSucc x a u none)) =
        Rs (⟨n, hn⟩ : Fin K).succ x a u none
      rw [hI]
      exact (hσ _ ⟨(⟨n, hn⟩, x, a, u), ⟨hx, hu⟩, rfl⟩).trans (gdom (⟨n, hn⟩, x, a, u) ⟨hx, hu⟩)
  rw [combReal_root]
  by_cases hx : P0 (τ 0) = 0
  · rw [combLaw, hx, zero_mul]; exact sum_eq_zero fun h _ => by simp
  rw [← hFl (τ 0) a τ hx rfl, sum_mul]
  have hs : ∀ h : H, (if ctraj σ I a (τ 0, h) = τ then P0 (τ 0) * μ h else 0) =
      ∑ u, if h = init u then (if ctraj σ I a (τ 0, init u) = τ then ν u * P0 (τ 0) else 0)
        else 0 := by
    intro h
    by_cases hc : ctraj σ I a (τ 0, h) = τ
    · rw [if_pos hc]; simp only [μ, mul_sum]
      refine sum_congr rfl fun u _ => ?_
      by_cases e : h = init u
      · subst e; simp [hc, mul_comm]
      · simp [e]
    · rw [if_neg hc]
      refine (sum_eq_zero fun u _ => ?_).symm
      by_cases e : h = init u
      · subst e; simp [hc]
      · simp [e]
  rw [sum_congr rfl fun h _ => hs h, sum_comm]
  refine sum_congr rfl fun u _ => ?_
  refine Eq.trans (sum_eq_single_of_mem (init u) (mem_univ _) fun h _ hne => by simp [hne]) ?_
  simp only [if_true]
  by_cases hu : ν u = 0
  · simp [hu]
  have hc : ctraj σ I a (τ 0, init u) = F (τ 0) a u := funext fun k => by
    show (cst σ I a k _).1 = _
    rw [fwd _ _ hx hu k (by have := k.2; omega)]
  rw [hc]; split_ifs <;> ring

section Run
variable {W : Type}
/-- The run driven by `G` from `x` under actions `a` and noise `u`: state and reversed
history. -/
def run (G : List (V × A) → V → W → V) (x : V) (a : Fin K → A) (u : Fin K → W) :
    ℕ → V × List (V × A)
  | 0 => (x, [])
  | n + 1 => if h : n < K then
      (G (((run G x a u n).1, a ⟨n, h⟩) :: (run G x a u n).2) (run G x a u n).1 (u ⟨n, h⟩),
        ((run G x a u n).1, a ⟨n, h⟩) :: (run G x a u n).2) else run G x a u n
def rtraj (G : List (V × A) → V → W → V) (x : V) (a : Fin K → A) (u : Fin K → W) : Traj V K :=
  fun k => (run G x a u k).1
theorem run_hist (G : List (V × A) → V → W → V) (x : V) (a : Fin K → A) (u : Fin K → W) :
    ∀ n, (run G x a u n).2 = hist (rtraj G x a u) a n
  | 0 => rfl
  | n + 1 => by
    rw [run, hist]; split_ifs with h
    · rw [run_hist G x a u n]; rfl
    · exact run_hist G x a u n
theorem rtraj_succ (G : List (V × A) → V → W → V) (x : V) (a : Fin K → A) (u : Fin K → W)
    (n : ℕ) (h : n < K) : rtraj G x a u ⟨n + 1, by omega⟩ =
      G (hist (rtraj G x a u) a (n + 1)) (rtraj G x a u ⟨n, by omega⟩) (u ⟨n, h⟩) := by
  rw [hist, dif_pos h, ← run_hist]
  show (run G x a u (n + 1)).1 = _
  rw [run, dif_pos h]; rfl
theorem rtraj_eq_iff (G : List (V × A) → V → W → V) {x : V} (a : Fin K → A) (u : Fin K → W)
    {τ : Traj V K} (h0 : τ 0 = x) :
    rtraj G x a u = τ ↔ ∀ n : Fin K, G (hist τ a (n + 1)) (τ n.castSucc) (u n) = τ n.succ := by
  constructor
  · rintro rfl n; exact (rtraj_succ G x a u n n.2).symm
  · intro h
    have key : ∀ m, ∀ i : Fin (K + 1), (i : ℕ) ≤ m → rtraj G x a u i = τ i := by
      intro m; induction m with
      | zero => intro i hi; rw [show i = 0 from Fin.ext (by rw [Fin.val_zero]; omega), h0]; rfl
      | succ m ih =>
        intro i hi
        by_cases hi' : (i : ℕ) ≤ m
        · exact ih i hi'
        have hm : m < K := by have := i.2; omega
        rw [show i = ⟨m + 1, by omega⟩ from Fin.ext (show (i : ℕ) = m + 1 by omega), rtraj_succ G x a u m hm,
          hist_agree a fun j hj => ih j (by omega), ih ⟨m, by omega⟩ le_rfl]
        exact h ⟨m, hm⟩
    exact funext fun i => key K i (by omega)
theorem run_causal (G : List (V × A) → V → W → V) (x : V) (a a' : Fin K → A) (u : Fin K → W)
    (k : ℕ) (h : ∀ i : Fin K, (i : ℕ) < k → a i = a' i) :
    ∀ n ≤ k, run G x a u n = run G x a' u n
  | 0, _ => rfl
  | n + 1, hn => by
    rw [run, run, run_causal G x a a' u k h n (by omega)]
    by_cases hK : n < K
    · rw [dif_pos hK, dif_pos hK, h ⟨n, hK⟩ (by show n < k; omega)]
    · rw [dif_neg hK, dif_neg hK]
/-- **Noise outsourcing.** Steps pushing a noise law `ρ` forward to `T` at every
positive-probability context give the comb's root-conditional law under `ρ^{⊗K}`. -/
theorem noise_law [Fintype W] (ρ : W → ℝ) (G : List (V × A) → V → W → V)
    (hG : ∀ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (h : n < K), pre P0 T a τ n ≠ 0 → ∀ y,
      ∑ w, (if G (hist τ a (n + 1)) (τ ⟨n, by omega⟩) w = y then ρ w else 0) =
        T (hist τ a (n + 1)) y)
    (x : V) (a : Fin K → A) (τ : Traj V K) (h0 : τ 0 = x) :
    (∑ u : Fin K → W, if rtraj G x a u = τ then ∏ i, ρ (u i) else 0) * P0 x =
      combLaw P0 T a τ := by
  classical
  let B : Fin K → Finset W := fun n =>
    univ.filter fun w => G (hist τ a (n + 1)) (τ n.castSucc) w = τ n.succ
  have hB : ∀ u : Fin K → W, rtraj G x a u = τ ↔ u ∈ Fintype.piFinset B := fun u => by
    rw [rtraj_eq_iff G a u h0, Fintype.mem_piFinset]; simp [B]
  simp only [hB]
  rw [Fintype.sum_ite_mem, ← prod_univ_sum, combLaw_pre, pre, h0, mul_comm _ (P0 x),
    show ∏ n : Fin K, ∑ w ∈ B n, ρ w = ∏ n ∈ range K, (if h : n < K then
      ∑ w ∈ B ⟨n, h⟩, ρ w else 1) by
      rw [← Fin.prod_univ_eq_prod_range]; exact prod_congr rfl fun n _ => by rw [dif_pos n.2]]
  refine prefix_eq _ _ _ K fun n hn hp => ?_
  rw [dif_pos hn, dif_pos hn]
  simp only [B, sum_filter]
  exact hG a τ n hn (by rw [pre, h0]; exact hp) _
theorem rtraj_causal (G : List (V × A) → V → W → V) (x : V) (a a' : Fin K → A)
    (u : Fin K → W) (k : Fin (K + 1)) (h : ∀ i : Fin K, (i : ℕ) < k → a i = a' i) :
    rtraj G x a u k = rtraj G x a' u k :=
  congrArg Prod.fst (run_causal G x a a' u k h k le_rfl)

end Run
theorem pre_nn (hP : ∀ x, 0 ≤ P0 x) (hT : ∀ c, IsLaw (T c)) (a : Fin K → A) (τ : Traj V K)
    (n : ℕ) : 0 ≤ pre P0 T a τ n :=
  mul_nonneg (hP _) (prod_nonneg fun i _ => by split_ifs; exacts [(hT _).1 _, zero_le_one])
/-- **Marginal.** The comb law summed over a finite set of completions of a prefix is at most
the prefix probability, with equality when the set holds every positive-probability
completion. -/
theorem marg (hP : ∀ x, 0 ≤ P0 x) (hT : ∀ c, IsLaw (T c)) (a : Fin K → A) :
    ∀ m n, n + m = K → ∀ (τ : Traj V K) (S : Finset (Traj V K)),
      (∀ σ ∈ S, ∀ i : Fin (K + 1), (i : ℕ) ≤ n → σ i = τ i) →
      ∑ σ ∈ S, combLaw P0 T a σ ≤ pre P0 T a τ n ∧
      ((∀ σ : Traj V K, (∀ i : Fin (K + 1), (i : ℕ) ≤ n → σ i = τ i) → combLaw P0 T a σ ≠ 0 →
        σ ∈ S) → ∑ σ ∈ S, combLaw P0 T a σ = pre P0 T a τ n)
  | 0, n, h, τ, S, hS => by
    obtain rfl : n = K := by omega
    have hsub : ∀ σ ∈ S, σ = τ := fun σ hσ => funext fun i => hS σ hσ i (by omega)
    by_cases hτ : τ ∈ S
    · rw [sum_eq_single_of_mem τ hτ fun σ hσ hne => absurd (hsub σ hσ) hne, combLaw_pre]
      exact ⟨le_rfl, fun _ => rfl⟩
    · rw [sum_eq_zero fun σ hσ => absurd (by rwa [hsub σ hσ] at hσ) hτ]
      refine ⟨pre_nn hP hT a τ _, fun hc => ?_⟩
      by_contra hne
      exact hτ (hc τ (fun _ _ => rfl) (by rw [combLaw_pre]; exact Ne.symm hne))
  | m + 1, n, h, τ, S, hS => by
    have hn : n < K := by omega
    let i1 : Fin (K + 1) := ⟨n + 1, by omega⟩
    have ne1 : ∀ i : Fin (K + 1), (i : ℕ) ≤ n → i ≠ i1 := fun i hi e => by
      rw [e] at hi; exact absurd hi (by show ¬ (n + 1 ≤ n); omega)
    have hag : ∀ y, ∀ σ ∈ S.filter (fun σ => σ i1 = y), ∀ i : Fin (K + 1), (i : ℕ) ≤ n + 1 →
        σ i = Function.update τ i1 y i := fun y σ hσ i hi => by
      rw [mem_filter] at hσ
      by_cases hi' : (i : ℕ) = n + 1
      · rw [show i = i1 from Fin.ext hi', hσ.2, Function.update_self]
      · rw [Function.update_of_ne (ne1 i (by omega)), hS σ hσ.1 i (by omega)]
    have IH := fun y => marg hP hT a m (n + 1) (by omega) (Function.update τ i1 y) _ (hag y)
    simp only [pre_update τ a hn i1 rfl] at IH
    rw [← sum_fiberwise_of_maps_to (fun σ hσ => mem_image_of_mem (fun σ => σ i1) hσ)]
    have hle : ∑ y ∈ S.image (fun σ => σ i1), T (hist τ a (n + 1)) y ≤ 1 :=
      sum_le_hasSum _ (fun i _ => (hT _).1 i) (hT _).2
    refine ⟨(sum_le_sum fun y _ => (IH y).1).trans ?_, fun hc => ?_⟩
    · rw [← mul_sum]; exact mul_le_of_le_one_right (pre_nn hP hT a τ n) hle
    have cont : ∀ y (σ : Traj V K), (∀ i : Fin (K + 1), (i : ℕ) ≤ n + 1 →
        σ i = Function.update τ i1 y i) → combLaw P0 T a σ ≠ 0 →
          σ ∈ S.filter (fun σ => σ i1 = y) := fun y σ hσ hp =>
      mem_filter.2 ⟨hc σ (fun i hi => (hσ i (by omega)).trans
        (Function.update_of_ne (ne1 i hi) _ _)) hp, (hσ i1 le_rfl).trans (Function.update_self _ _ _)⟩
    rw [sum_congr rfl fun y _ => (IH y).2 (cont y), ← mul_sum]
    by_cases hp : pre P0 T a τ n = 0
    · rw [hp, zero_mul]
    have hz : ∀ y ∉ S.image (fun σ => σ i1), T (hist τ a (n + 1)) y = 0 := fun y hy => by
      by_contra hy'
      obtain ⟨τ', h1, h2⟩ := wfc_window hT a m (n + 1) (by omega) (Function.update τ i1 y)
        (by rw [pre_update τ a hn i1 rfl]; exact mul_ne_zero hp hy')
      exact hy (mem_image.2 ⟨τ', hc τ' (fun i hi => (h1 i (by omega)).trans
        (Function.update_of_ne (ne1 i hi) _ _)) h2, (h1 i1 le_rfl).trans (Function.update_self _ _ _)⟩)
    rw [(hasSum_sum_of_ne_finset_zero hz).unique (hT _).2, mul_one]
/-- VF bounds the positive-probability trajectories from each start (control C3(b) uses it). -/
theorem vf_bound (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) (hVF : VF K P0 T) :
    ∃ M : ℕ, ∀ x (a : Fin K → A) (S : Finset (Traj V K)), P0 x ≠ 0 →
      (∀ σ ∈ S, σ 0 = x ∧ combLaw P0 T a σ ≠ 0) → S.card ≤ M := by
  classical
  obtain ⟨v, hv0, hv⟩ : ∃ v : ℝ, 0 < v ∧ ∀ x (a : Fin K → A) (σ : Traj V K), P0 x ≠ 0 →
      σ 0 = x → combLaw P0 T a σ ≠ 0 → v ≤ combLaw P0 T a σ / P0 x := by
    let Rp := insert 1 ((Set.Finite.toFinset hVF).filter (0 < ·))
    have hpos : ∀ r ∈ Rp, 0 < r := fun r hr => by
      rcases mem_insert.1 hr with rfl | hr
      exacts [one_pos, (mem_filter.1 hr).2]
    refine ⟨Rp.min' (insert_nonempty _ _), hpos _ (min'_mem _ _),
      fun x a σ hx h0 hσ => min'_le _ _ (mem_insert_of_mem (mem_filter.2
        ⟨(Set.Finite.mem_toFinset hVF).2 ⟨x, a, σ, hx, h0, rfl⟩, div_pos (lt_of_le_of_ne
          (by rw [combLaw_pre]; exact pre_nn hP0.1 hT a σ K) (Ne.symm hσ))
          (lt_of_le_of_ne (hP0.1 x) (Ne.symm hx))⟩))⟩
  refine ⟨⌊1 / v⌋₊, fun x a S hx hS => Nat.le_floor ((le_div_iff₀ hv0).2 ?_)⟩
  have hxp : 0 < P0 x := lt_of_le_of_ne (hP0.1 x) (Ne.symm hx)
  have h1 := (marg hP0.1 hT a K 0 (by omega) (fun _ => x) S fun σ hσ i hi => by
    rw [show i = 0 from Fin.ext (by rw [Fin.val_zero]; omega)]; exact (hS σ hσ).1).1
  have h2 := card_nsmul_le_sum S (combLaw P0 T a) (v * P0 x) fun σ hσ =>
    (le_div_iff₀ hxp).1 (hv x a σ hx (hS σ hσ).1 (hS σ hσ).2)
  rw [nsmul_eq_mul] at h2
  have h3 : pre P0 T a (fun _ => x) 0 = P0 x := by simp [pre]
  refine le_of_mul_le_mul_right ?_ hxp
  rw [one_mul, mul_assoc]; linarith
/-- Sums of at most `n` elements of `R`. -/
def ssum (R : Set ℝ) : ℕ → Set ℝ
  | 0 => {0}
  | n + 1 => ssum R n ∪ Set.image2 (· + ·) R (ssum R n)
theorem ssum_finite {R : Set ℝ} (hR : R.Finite) : ∀ n, (ssum R n).Finite
  | 0 => Set.finite_singleton 0
  | n + 1 => (ssum_finite hR n).union (hR.image2 _ (ssum_finite hR n))
theorem ssum_mem {β : Type} [DecidableEq β] {R : Set ℝ} (g : β → ℝ) (S : Finset β) :
    ∀ n, S.card ≤ n → (∀ b ∈ S, g b ∈ R) → ∑ b ∈ S, g b ∈ ssum R n := by
  induction S using Finset.induction_on with
  | empty =>
    intro n _ _; rw [sum_empty]
    induction n with
    | zero => exact Set.mem_singleton _
    | succ n ih => exact Or.inl (ih (by simp))
  | insert b S hb ih =>
    intro n hn hR
    rw [card_insert_of_notMem hb] at hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [sum_insert hb]
    exact Or.inr ⟨g b, hR b (mem_insert_self _ _), _,
      ih m (by omega) fun b' hb' => hR b' (mem_insert_of_mem hb'), rfl⟩
/-- **Finite noise from VF.** One finite noise law and one step map push forward to every
conditional at a positive-probability context. -/
theorem noise_of_vf (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) (hVF : VF K P0 T) :
    ∃ (W : Type) (_ : Fintype W) (ρ : W → ℝ) (G : List (V × A) → V → W → V),
      (∀ w, 0 ≤ ρ w) ∧ ∑ w, ρ w = 1 ∧ ∀ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (h : n < K),
        pre P0 T a τ n ≠ 0 → ∀ y, ∑ w, (if G (hist τ a (n + 1)) (τ ⟨n, by omega⟩) w = y
          then ρ w else 0) = T (hist τ a (n + 1)) y := by
  classical
  obtain ⟨M, hM⟩ := vf_bound hP0 hT hVF
  let R : Set ℝ := {r : ℝ | ∃ (x : V) (a : Fin K → A) (τ : Traj V K), P0 x ≠ 0 ∧ τ 0 = x ∧
    r = combLaw P0 T a τ / P0 x}
  have hR : R.Finite := hVF
  have hx0 : ∀ (a : Fin K → A) τ n, pre P0 T a τ n ≠ 0 → P0 (τ 0) ≠ 0 := fun a τ n hp h =>
    hp (by rw [pre, h, zero_mul])
  have hpre : ∀ (a : Fin K → A) τ m, m ≤ K → pre P0 T a τ m ≠ 0 →
      pre P0 T a τ m / P0 (τ 0) ∈ ssum R M := by
    intro a τ m hm hp
    have hC : {σ : Traj V K | (∀ i : Fin (K + 1), (i : ℕ) ≤ m → σ i = τ i) ∧
        combLaw P0 T a σ ≠ 0}.Finite := fin_of_bdd fun S hS =>
      hM (τ 0) a S (hx0 a τ m hp) fun σ hσ => ⟨(hS hσ).1 0 (Nat.zero_le _), (hS hσ).2⟩
    rw [← (marg hP0.1 hT a (K - m) m (by omega) τ hC.toFinset fun σ hσ =>
      (hC.mem_toFinset.1 hσ).1).2 fun σ h1 h2 => hC.mem_toFinset.2 ⟨h1, h2⟩, sum_div]
    exact ssum_mem _ _ _ (hM (τ 0) a _ (hx0 a τ m hp) fun σ hσ =>
      ⟨(hC.mem_toFinset.1 hσ).1 0 (Nat.zero_le _), (hC.mem_toFinset.1 hσ).2⟩) fun σ hσ =>
        ⟨τ 0, a, σ, hx0 a τ m hp, (hC.mem_toFinset.1 hσ).1 0 (Nat.zero_le _), rfl⟩
  let Q : Set ℝ := insert 0 (Set.image2 (· / ·) (ssum R M) (ssum R M))
  have hQ : Q.Finite := ((ssum_finite hR M).image2 _ (ssum_finite hR M)).insert 0
  have hctx : ∀ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (hn : n < K), pre P0 T a τ n ≠ 0 →
      (∀ y, T (hist τ a (n + 1)) y ∈ Q) ∧
        ∃ Y : Finset V, Y.card ≤ M ∧ ∀ y ∉ Y, T (hist τ a (n + 1)) y = 0 := by
    intro a τ n hn hp
    let i1 : Fin (K + 1) := ⟨n + 1, by omega⟩
    have h0 : ∀ y, Function.update τ i1 y 0 = τ 0 := fun y =>
      Function.update_of_ne (fun e => by simp [i1, Fin.ext_iff] at e) _ _
    have hpu : ∀ y, pre P0 T a (Function.update τ i1 y) (n + 1) =
        pre P0 T a τ n * T (hist τ a (n + 1)) y := pre_update τ a hn i1 rfl
    refine ⟨fun y => ?_, ?_⟩
    · by_cases hy : T (hist τ a (n + 1)) y = 0
      · rw [hy]; exact Set.mem_insert _ _
      have hq := hpre a _ (n + 1) hn (by rw [hpu]; exact mul_ne_zero hp hy)
      rw [hpu, h0] at hq
      refine Set.mem_insert_of_mem _ ⟨_, hq, _, hpre a τ n hn.le hp, ?_⟩
      beta_reduce; rw [mul_div_right_comm, mul_div_cancel_left₀ _ (div_ne_zero hp (hx0 a τ n hp))]
    · have hw : ∀ y, ∃ σ : Traj V K, T (hist τ a (n + 1)) y ≠ 0 →
          σ i1 = y ∧ σ 0 = τ 0 ∧ combLaw P0 T a σ ≠ 0 := fun y => by
        by_cases hy : T (hist τ a (n + 1)) y = 0
        · exact ⟨τ, fun h => absurd hy h⟩
        obtain ⟨σ, h1, h2⟩ := wfc_window hT a (K - (n + 1)) (n + 1) (by omega) _
          (by rw [hpu]; exact mul_ne_zero hp hy)
        exact ⟨σ, fun _ => ⟨(h1 i1 le_rfl).trans (Function.update_self _ _ _),
          (h1 0 (Nat.zero_le _)).trans (h0 y), h2⟩⟩
      choose f hf using hw
      have hbd : ∀ S : Finset V, ↑S ⊆ {y | T (hist τ a (n + 1)) y ≠ 0} → S.card ≤ M :=
        fun S hS => by
          rw [← card_image_of_injOn fun y hy y' hy' e => (hf y (hS hy)).1.symm.trans
            ((congrFun e i1).trans (hf y' (hS hy')).1)]
          exact hM (τ 0) a _ (hx0 a τ n hp) fun σ hσ => by
            obtain ⟨y, hy, rfl⟩ := mem_image.1 hσ; exact (hf y (hS hy)).2
      have hS := fin_of_bdd hbd
      exact ⟨hS.toFinset, hbd _ fun y hy => hS.mem_toFinset.1 hy,
        fun y hy => Classical.byContradiction fun h => hy (hS.mem_toFinset.2 h)⟩
  let Sg := {p : Fin (M + 1) → ℝ // (∀ i, p i ∈ Q) ∧ (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1}
  have : Finite Sg := Finite.of_injective (β := Fin (M + 1) → hQ.toFinset)
    (fun p i => ⟨p.1 i, hQ.mem_toFinset.2 (p.2.1 i)⟩)
    fun p q e => Subtype.ext (funext fun i => congrArg Subtype.val (congrFun e i))
  let : Fintype Sg := Fintype.ofFinite Sg
  have hshape : ∀ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (hn : n < K), pre P0 T a τ n ≠ 0 →
      ∃ (p : Sg) (e : Fin (M + 1) → V), ∀ y,
        ∑ i, (if e i = y then p.1 i else 0) = T (hist τ a (n + 1)) y := by
    intro a τ n hn hp
    obtain ⟨hval, Y, hYc, hY⟩ := hctx a τ n hn hp
    set t := T (hist τ a (n + 1))
    let j : Y → Fin (M + 1) := fun y => Fin.castLE (by omega) (Y.equivFin y)
    have hj : Function.Injective j := fun y y' e =>
      Y.equivFin.injective (Fin.castLE_injective _ e)
    let e : Fin (M + 1) → V := fun i => if h : ∃ y, j y = i then (h.choose : V) else τ 0
    have hej : ∀ y, e (j y) = y := fun y => by
      have h : ∃ y', j y' = j y := ⟨y, rfl⟩
      simp only [e, dif_pos h]; exact congrArg Subtype.val (hj h.choose_spec)
    let p : Fin (M + 1) → ℝ := fun i => ∑ y : Y, if j y = i then t y else 0
    have hp1 : ∑ y ∈ Y, t y = 1 := (hasSum_sum_of_ne_finset_zero hY).unique (hT _).2
    refine ⟨⟨p, fun i => ?_, fun i => sum_nonneg fun y _ => by
      split_ifs; exacts [(hT _).1 _, le_rfl], ?_⟩, e, fun y' => ?_⟩
    · by_cases hi : ∃ y, j y = i
      · obtain ⟨y, rfl⟩ := hi
        rw [show p (j y) = t y from (Fintype.sum_eq_single y fun y' h =>
          if_neg (hj.ne h)).trans (if_pos rfl)]
        exact hval y
      · rw [show p i = 0 from sum_eq_zero fun y _ => if_neg fun h => hi ⟨y, h⟩]
        exact Set.mem_insert _ _
    · show ∑ i, ∑ y : Y, (if j y = i then t y else 0) = 1
      rw [sum_comm]; simp only [Fintype.sum_ite_eq]; rw [sum_coe_sort Y t]; exact hp1
    · show ∑ i, (if e i = y' then p i else 0) = t y'
      have h1 : ∀ i, (if e i = y' then p i else 0) =
          ∑ y : Y, if j y = i then (if (y : V) = y' then t y else 0) else 0 := fun i => by
        simp only [p]
        by_cases he : e i = y'
        · rw [if_pos he]; refine sum_congr rfl fun y _ => ?_
          by_cases hy : j y = i
          · rw [if_pos hy, if_pos hy, if_pos (show (y : V) = y' by rw [← he, ← hy, hej])]
          · rw [if_neg hy, if_neg hy]
        · rw [if_neg he]; refine (sum_eq_zero fun y _ => ?_).symm
          by_cases hy : j y = i
          · rw [if_pos hy, if_neg (show ¬ (y : V) = y' from fun h => he (by rw [← hy, hej, h]))]
          · rw [if_neg hy]
      rw [sum_congr rfl fun i _ => h1 i, sum_comm]
      simp only [Fintype.sum_ite_eq]
      rw [sum_coe_sort Y fun y => if y = y' then t y else 0, sum_ite_eq']
      by_cases h : y' ∈ Y
      · rw [if_pos h]
      · rw [if_neg h]; exact (hY y' h).symm
  have hsel : ∀ c : List (V × A), ∃ o : Option (Sg × (Fin (M + 1) → V)),
      ∀ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (hn : n < K), pre P0 T a τ n ≠ 0 →
        c = hist τ a (n + 1) → ∃ pe, o = some pe ∧
          ∀ y, ∑ i, (if pe.2 i = y then pe.1.1 i else 0) = T c y := by
    intro c
    by_cases hc : ∃ (a : Fin K → A) (τ : Traj V K) (n : ℕ) (hn : n < K),
        pre P0 T a τ n ≠ 0 ∧ c = hist τ a (n + 1)
    · obtain ⟨a, τ, n, hn, hp, rfl⟩ := hc
      obtain ⟨p, e, he⟩ := hshape a τ n hn hp
      exact ⟨some (p, e), fun _ _ _ _ _ _ => ⟨_, rfl, he⟩⟩
    · exact ⟨none, fun a τ n hn hp e => absurd ⟨a, τ, n, hn, hp, e⟩ hc⟩
  choose f hf using hsel
  let ρ : (Sg → Fin (M + 1)) → ℝ := fun w => ∏ p : Sg, p.1 (w p)
  have hmarg : ∀ (p : Sg) i, ∑ w, (if w p = i then ρ w else 0) = p.1 i := fun p i => by
    have := prod_marg_set (fun (q : Sg) (k : Fin (M + 1)) => q.1 k) (fun q => q.2.2.2) {p}
      fun _ => i
    simpa [ρ, ite_mul] using this
  refine ⟨Sg → Fin (M + 1), inferInstance, ρ, fun c x w => (f c).elim x fun pe => pe.2 (w pe.1),
    fun w => prod_nonneg fun p _ => p.2.2.1 _, ?_, fun a τ n hn hp y => ?_⟩
  · exact (Fintype.prod_sum fun (q : Sg) (k : Fin (M + 1)) => q.1 k).symm.trans
      (prod_eq_one fun q _ => q.2.2.2)
  obtain ⟨pe, hpe, hpush⟩ := hf _ a τ n hn hp rfl
  simp only [hpe, Option.elim_some]
  rw [← hpush y, ← sum_fiberwise univ fun w : Sg → Fin (M + 1) => w pe.1]
  refine sum_congr rfl fun i _ => ?_
  by_cases he : pe.2 i = y
  · rw [if_pos he, ← hmarg pe.1 i, sum_filter]
    exact sum_congr rfl fun w _ => by by_cases hw : w pe.1 = i <;> simp [hw, he]
  · rw [if_neg he]; exact sum_eq_zero fun w hw => by rw [(mem_filter.1 hw).2, if_neg he]
/-- **F5-suf.** BF and VF give a finite-`H` realization in Main's form, on any visible
carrier: D1's conclusion with WF-comb replaced by `BF K P0 T N ∧ VF K P0 T`. -/
theorem f5_suf [Fintype A] [DecidableEq A] (P0 : V → ℝ) (T : List (V × A) → V → ℝ) (N : ℕ)
    (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) (hBV : BF K P0 T N ∧ VF K P0 T) :
    ∃ (H : Type) (_ : Fintype H) (φ : Equiv.Perm (V × H)) (I : A → Equiv.Perm (V × H))
      (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧ ∑ h, μ h = 1 ∧
        ∀ (a : Fin K → A) (τ : Traj V K), combReal φ I μ P0 a τ = combLaw P0 T a τ := by
  rcases finite_or_infinite V with hV | hV
  · have := Fintype.ofFinite V
    exact d1 P0 T hP0 hT fun _ => Set.toFinite _
  obtain ⟨W, _, ρ, G, hρ0, hρ1, hG⟩ := noise_of_vf hP0 hT hBV.2
  exact real_of_run hBV.1 (fun u : Fin K → W => ∏ i, ρ (u i))
    (fun u => prod_nonneg fun i _ => hρ0 _)
    ((Fintype.prod_sum fun (_ : Fin K) w => ρ w).symm.trans (prod_eq_one fun _ _ => hρ1))
    (rtraj G) (fun _ _ _ => rfl) (fun x a a' u k h => rtraj_causal G x a a' u k h)
    (fun x a τ _ h0 => noise_law ρ G hG x a τ h0)

end Suf

/-! ## 3. F5-iff -/

/-- **F5-iff.** A finite-`H` realization of the comb exists exactly when BF and VF hold, on any
visible carrier, any `P_0`, finite `A`, any `K`. Directions: `f5_nec` (⇒), `f5_suf` (⇐). -/
theorem f5_iff [Fintype A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) :
    CombRealizable K P0 T ↔ (∃ N, BF K P0 T N) ∧ VF K P0 T := by
  classical exact ⟨fun ⟨H, _, φ, I, μ, _, _, h⟩ => ⟨⟨_, (f5_nec H φ I μ h).1⟩, (f5_nec H φ I μ h).2.1⟩,
    fun ⟨⟨N, hB⟩, hV⟩ => f5_suf P0 T N hP0 hT ⟨hB, hV⟩⟩

/-! ## 4. Controls: C3(a)-(c), CC1-CC3 -/

/-- C3(a): FS ∧ FHs ⇒ BF ∧ VF (through `d_iff` and `f5_nec`). -/
theorem c3a [Fintype A] [DecidableEq A] (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c))
    (hS : (Function.support P0).Finite) (hF : FHs K P0 T) : (∃ N, BF K P0 T N) ∧ VF K P0 T := by
  obtain ⟨H, _, φ, I, μ, -, -, h⟩ := (d_iff hP0 hT hS).2 hF
  exact ⟨⟨_, (f5_nec H φ I μ h).1⟩, (f5_nec H φ I μ h).2.1⟩
/-- C3(b): VF ⇒ RB. -/
theorem c3b (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) (hVF : VF K P0 T) : ∃ N, RB K P0 T N := by
  classical
  obtain ⟨M, hM⟩ := vf_bound hP0 hT hVF
  refine ⟨M, fun x a => ?_⟩
  by_cases hx : P0 x = 0
  · exact ⟨∅, by simp, fun τ h0 hτ => absurd (by rw [combLaw, h0, hx, zero_mul]) hτ⟩
  have hf : {τ : Traj V K | τ 0 = x ∧ combLaw P0 T a τ ≠ 0}.Finite :=
    fin_of_bdd fun S hS => hM x a S hx fun σ hσ => hS hσ
  exact ⟨hf.toFinset, hM x a _ hx fun σ hσ => hf.mem_toFinset.1 hσ,
    fun τ h0 hτ => hf.mem_toFinset.2 ⟨h0, hτ⟩⟩
/-- C3(c): FS ∧ VF ⇒ FHs, through C3(b) and RB ⇒ FHs. -/
theorem c3c (hP0 : IsLaw P0) (hT : ∀ c, IsLaw (T c)) (_hS : (Function.support P0).Finite)
    (hVF : VF K P0 T) : FHs K P0 T := fun x _ a => by
  obtain ⟨N, hN⟩ := c3b hP0 hT hVF
  obtain ⟨S, -, hS⟩ := hN x a
  exact S.finite_toSet.subset fun τ hτ => hS τ hτ.1 hτ.2
/-- CC1(a): the `ℤ` translation of FINCAP-4's `cc2` satisfies BF and VF. -/
theorem cc1a : (∃ N, BF 1 zP0 zT N) ∧ VF 1 zP0 zT := by
  obtain ⟨H, _, φ, I, μ, -, -, h⟩ := FinCap4.cc2.1
  exact ⟨⟨_, (f5_nec H φ I μ h).1⟩, (f5_nec H φ I μ h).2.1⟩
/-- The two-point law `r δ_p + (1 - r) δ_q`. -/
noncomputable def two (p q : V) (r : ℝ) : V → ℝ :=
  fun y => if y = p then r else if y = q then 1 - r else 0
theorem two_law {p q : V} (hpq : p ≠ q) {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    IsLaw (two p q r) := by
  refine ⟨fun y => by unfold two; split_ifs <;> linarith, ?_⟩
  convert (hasSum_ite_eq p r).add (hasSum_ite_eq q (1 - r)) using 1 <;> [funext y; ring]
  unfold two; split_ifs <;> simp_all
/-- `T(x)` uniform on `{2x, 2x + 1}`. -/
noncomputable def hT2 : List (ℤ × Unit) → ℤ → ℝ :=
  fun c => two (2 * (c.headD (0, ())).1) (2 * (c.headD (0, ())).1 + 1) (1 / 2)
/-- CC1(b): `V = ℤ`, `P_0 = zP0` (full support), `K = 1`, `T(x)` uniform on `{2x, 2x + 1}`: BF
(`N = 1`) and VF hold, and F5-suf gives a realization with value `zP0(3)/2` at `(3, 6)`. -/
theorem cc1b : BF 1 zP0 hT2 1 ∧ VF 1 zP0 hT2 ∧ ∃ (H : Type) (_ : Fintype H)
    (φ : Equiv.Perm (ℤ × H)) (I : Unit → Equiv.Perm (ℤ × H)) (μ : H → ℝ), (∀ h, 0 ≤ μ h) ∧
      ∑ h, μ h = 1 ∧ combReal φ I μ zP0 (fun _ => ()) (Fin.cons 3 fun _ => 6 : Traj ℤ 1) =
        zP0 3 / 2 := by
  have hc : ∀ (a : Fin 1 → Unit) (τ : Traj ℤ 1), combLaw zP0 hT2 a τ =
      zP0 (τ 0) * two (2 * τ 0) (2 * τ 0 + 1) (1 / 2) (τ 1) := fun a τ => by
    simp [combLaw, hist, hT2]
  have hz : ∀ (a : Fin 1 → Unit) (τ : Traj ℤ 1), combLaw zP0 hT2 a τ ≠ 0 →
      τ 1 = 2 * τ 0 ∨ τ 1 = 2 * τ 0 + 1 := fun a τ h => by
    by_contra hn; push Not at hn; apply h; rw [hc]; simp [two, hn.1, hn.2]
  have hB : BF 1 zP0 hT2 1 := fun a k y X hX => card_le_one.2 fun x hx x' hx' => by
    obtain ⟨τ, rfl, h1, h2⟩ := hX x hx; obtain ⟨τ', rfl, h1', h2'⟩ := hX x' hx'
    fin_cases k
    · exact h1.trans h1'.symm
    · have e1 : τ 1 = y := h1; have e1' : τ' 1 = y := h1'
      have := hz a τ h2; have := hz a τ' h2'; omega
  have hV : VF 1 zP0 hT2 := by
    refine (Set.toFinite ({1 / 2, 0} : Set ℝ)).subset ?_
    rintro r ⟨x, a, τ, hx, rfl, rfl⟩
    rw [hc, mul_div_cancel_left₀ _ hx]; unfold two; split_ifs <;> norm_num
  obtain ⟨H, _, φ, I, μ, h0, h1, h⟩ := f5_suf zP0 hT2 1 cc0b.2.2.1
    (fun c => two_law (by omega) (by norm_num) (by norm_num)) ⟨hB, hV⟩
  refine ⟨hB, hV, H, _, φ, I, μ, h0, h1, ?_⟩
  rw [h, hc]; norm_num [two]; ring
/-- CC2: the `δ_0` family of `d4_ins` satisfies VF, fails BF for every `N`, and has no
finite-`H` realization. -/
theorem cc2_bf : VF 1 geom (fun _ : List (ℕ × Unit) => pt 0) ∧
    (∀ N, ¬ BF 1 geom (fun _ : List (ℕ × Unit) => pt 0) N) ∧
      ¬ CombRealizable 1 geom (fun _ : List (ℕ × Unit) => pt 0) := by
  refine ⟨(Set.toFinite ({0, 1} : Set ℝ)).subset ?_, fun N hB => ?_, d4_ins.2⟩
  · rintro r ⟨x, a, τ, hx, rfl, rfl⟩
    have : combLaw geom (fun _ : List (ℕ × Unit) => pt 0) a τ = geom (τ 0) * pt 0 (τ 1) := by
      simp [combLaw]
    rw [this, mul_div_cancel_left₀ _ hx]; unfold pt; split_ifs <;> simp
  · have := hB (fun _ => ()) 1 0 (range (N + 1)) fun x _ =>
      ⟨Fin.cons x fun _ => 0, rfl, rfl, by simp [combLaw, pt, geom]⟩
    simp at this
/-- `T(x) = Bern(1/(x+2))` on `{2x, 2x + 1}`. -/
noncomputable def T3 : List (ℕ × Unit) → ℕ → ℝ := fun c =>
  two (2 * (c.headD (0, ())).1) (2 * (c.headD (0, ())).1 + 1) (1 / (((c.headD (0, ())).1 : ℝ) + 2))
/-- CC3: `V = ℕ`, `P_0 = geom`, `K = 1`, `T(x) = Bern(1/(x+2))` on `{2x, 2x + 1}` (laws): RB with
`N = 2`, BF with `N = 1`, VF fails, and there is no finite-`H` realization (through F5-nec). -/
theorem cc3 : (∀ c, IsLaw (T3 c)) ∧ RB 1 geom T3 2 ∧ BF 1 geom T3 1 ∧ ¬ VF 1 geom T3 ∧
    ¬ CombRealizable 1 geom T3 := by
  have hc : ∀ (a : Fin 1 → Unit) (τ : Traj ℕ 1), combLaw geom T3 a τ =
      geom (τ 0) * two (2 * τ 0) (2 * τ 0 + 1) (1 / ((τ 0 : ℝ) + 2)) (τ 1) := fun a τ => by
    simp [combLaw, hist, T3]
  have hz : ∀ (a : Fin 1 → Unit) (τ : Traj ℕ 1), combLaw geom T3 a τ ≠ 0 →
      τ 1 = 2 * τ 0 ∨ τ 1 = 2 * τ 0 + 1 := fun a τ h => by
    by_contra hn; push Not at hn; apply h; rw [hc]; simp [two, hn.1, hn.2]
  have hg : ∀ x, geom x ≠ 0 := fun x => by simp [geom]
  have hnv : ¬ VF 1 geom T3 := fun hV => by
    refine Set.infinite_of_injective_forall_mem (f := fun x : ℕ => 1 / ((x : ℝ) + 2))
      (fun x y e => by simpa using e) (fun x => ?_) hV
    refine ⟨x, fun _ => (), Fin.cons x fun _ => 2 * x, hg x, rfl, ?_⟩
    rw [hc]; simp [two, hg x]
  refine ⟨fun c => two_law (by omega) (by positivity) (by
    rw [div_le_one (by positivity)]; have := (Nat.cast_nonneg (c.headD (0, ())).1 : (0 : ℝ) ≤ _)
    linarith), fun x a => ⟨{Fin.cons x fun _ => 2 * x, Fin.cons x fun _ => 2 * x + 1},
      card_le_two, fun τ h0 hτ => ?_⟩, fun a k y X hX => card_le_one.2 fun x hx x' hx' => ?_,
    hnv, fun hR => hnv ?_⟩
  · have hτ' : τ = Fin.cons (τ 0) fun _ => τ 1 := funext fun i => by fin_cases i <;> rfl
    rcases hz a τ hτ with h | h <;> rw [hτ', h, h0] <;> simp
  · obtain ⟨τ, rfl, h1, h2⟩ := hX x hx; obtain ⟨τ', rfl, h1', h2'⟩ := hX x' hx'
    fin_cases k
    · exact h1.trans h1'.symm
    · have e1 : τ 1 = y := h1; have e1' : τ' 1 = y := h1'
      have := hz a τ h2; have := hz a τ' h2'; omega
  · obtain ⟨H, _, φ, I, μ, -, -, h⟩ := hR
    exact (f5_nec H φ I μ h).2.1

end FinCap5

#print axioms FinCap5.f5_nec
#print axioms FinCap5.real_of_run
#print axioms FinCap5.noise_law
#print axioms FinCap5.noise_of_vf
#print axioms FinCap5.f5_suf
#print axioms FinCap5.f5_iff
#print axioms FinCap5.c3a
#print axioms FinCap5.c3b
#print axioms FinCap5.c3c
#print axioms FinCap5.cc1a
#print axioms FinCap5.cc1b
#print axioms FinCap5.cc2_bf
#print axioms FinCap5.cc3
