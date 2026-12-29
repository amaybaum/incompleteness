import OIBridge.EnergyLattice

/-!
# No local energy with ordinary number values, `d ≥ 2`

* `RoundedMod.any_window_no_conserved_quantity`, `RoundedMod.torus_any_window` : the rule
  `x' = ⌊(S x + r)/C⌋ - x_before` mod `q` with `q ≥ C + 2`.
* `RoundedMod.rounded_rule_no_local_energy` : the rounded rule, `C = 3`, `r = 1`, `q ≥ 5`.
* `RoundedMod.basic_rule_no_conserved_quantity`, `RoundedMod.torus_basic_rule` : the basic rule, every `q`.
* `RoundedMod.one_dimension_gliders` : for `d = 1` the basic rule keeps a non-constant sum.

In each case a sum of local terms that the rule multiplies by a fixed factor (for example one) never
notices a finite change.  Not covered: values with `q`-torsion such as `ZMod q`, quantities kept only
approximately or only on some states, and quantities that are not sums of local terms.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

namespace RoundedMod
open Rounded (IsRounding IsNbr nbr)

section side
variable {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A] {N : Finset V} {e f : V} {C : ℕ} {G : ℤ → ℤ} {κ : A ≃+ A}
  {lam : V →+ ℤ} {E : Cfg q V → A} {D : V}

/-- `f` is a second forward neighbour: `e` and `f` have height `1`, all others at most `0`, and
cells of positive height are positive. -/
structure Side (N : Finset V) (e f : V) (lam : V →+ ℤ) : Prop where
  mem : f ∈ N
  lt : f < e
  pos : ∀ x, 0 < lam x → 0 < x
  he : lam e = 1
  hf : lam f = 1
  oth : ∀ v ∈ N, v ≠ e → v ≠ f → lam v ≤ 0

lemma Side.le_one (h : Side N e f lam) {v : V} (hv : v ∈ N) : lam v ≤ 1 := by
  by_cases h1 : v = e
  · rw [h1, h.he]
  by_cases h2 : v = f
  · rw [h2, h.hf]
  · have := h.oth v hv h1 h2; omega

lemma Side.lamr (h : Side N e f lam) (i : ℕ) : lam (i • (f - e)) = 0 := by
  rw [map_nsmul, map_sub, h.he, h.hf]; simp

lemma Side.rne (h : Side N e f lam) {i : ℕ} (hi : 1 ≤ i) : i • (f - e) < 0 := by
  have hr : f - e < 0 := sub_neg.2 h.lt
  induction i, hi using Nat.le_induction with
  | base => rwa [one_smul]
  | succ i _ ih => rw [succ_nsmul]; exact add_neg ih hr

/-- Transport of the leading interaction, with any change `t` of `p` at `n`. -/
lemma coreT (hN : IsNbr N e) (hE : Cons N G κ E) (hL : Lead (D - e) D E) (heD : e < D)
    (c : Cfg q V) (n : V) (t : ℤ) (h1 : (c.2 (n + e)).val + 1 < q)
    (h2 : G (S N c.2 n + 1) - G (S N c.2 n) = t) :
    M E (F N G c) (P (n + e)) ((G (S N c.2 (n + e - D) + dv c (n - D) 1)
      - G (S N c.2 (n + e - D))) • Y (n + e - D)) = κ (M E c (t • P n) (Y (n - D))) := by
  have he := hN.pos
  have hdv : dv c (n + e) 1 = 1 := by exact_mod_cast dv_eq c (n + e) 1 h1
  set m := n - D with hm
  have hmD : n + e - D = m + e := by rw [hm]; abel
  rw [hmD]
  have hne : m ≠ n + e := by grind
  have hcomm : ∀ v ∈ N, S N (c + (1 : ℤ) • Y (n + e)).2 (m - v) = S N c.2 (m - v) := fun v hv => by
    rw [S_Y, if_neg, add_zero]
    intro hh
    have h3 := hN.le _ hh
    have h4 := hN.ge v hv
    grind
  set d : V → ℤ := fun v => G (S N c.2 (m - v) + dv c m 1) - G (S N c.2 (m - v)) with hd
  set r : Cfg q V := ∑ v ∈ N.erase e, (G (S N c.2 (n + e - v) + 1) - G (S N c.2 (n + e - v))) •
    Y (n + e - v) with hr
  set w : Cfg q V := (1 : ℤ) • P m + ∑ v ∈ N, d v • Y (m - v) with hw
  have h1 : F N G (c + (t • P n + (1 : ℤ) • Y (n + e))) = F N G c + ((1 : ℤ) • P (n + e) + r) := by
    rw [← add_assoc, F_Y, F_P, addP_snd, dv_P, ← add_sum_erase N _ hN.mem, add_sub_cancel_right,
      hdv, h2, hr, neg_smul]
    abel
  have h2' : F N G (c + (1 : ℤ) • Y m) = F N G c + w := F_Y N G c 1 m
  have h3 : F N G (c + (t • P n + (1 : ℤ) • Y (n + e)) + (1 : ℤ) • Y m) =
      F N G (c + (t • P n + (1 : ℤ) • Y (n + e))) + w := by
    rw [F_Y, hw]
    congr 2
    refine sum_congr rfl fun v hv => ?_
    rw [show c + (t • P n + (1 : ℤ) • Y (n + e)) = c + (1 : ℤ) • Y (n + e) + t • P n by abel,
      addP_snd, dv_P]
    rw [show dv (c + (1 : ℤ) • Y (n + e)) m 1 = dv c m 1 by unfold dv; rw [addY_ne _ _ hne],
      hcomm v hv]
  have hA := M_F hE ((U q V).add_mem ((U q V).zsmul_mem (P_mem n) _)
    ((U q V).zsmul_mem (Y_mem (n + e)) _)) ((U q V).zsmul_mem (Y_mem m) _) h1 h2' h3
  have hB : Ind E ((1 : ℤ) • Y (n + e)) ((1 : ℤ) • Y m) :=
    ((hL.yy _ _ (by grind)).zsmul_left _).zsmul_right _
  rw [M_add_left E c, hB _, add_zero, one_smul ℤ (P (n + e) : Cfg q V),
    one_smul ℤ (Y m : Cfg q V)] at hA
  have hlt : ∀ v ∈ N.erase e, v < e := fun v hv =>
    lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
  have hgt : ∀ v ∈ N.erase (-e), -e < v := fun v hv =>
    lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
  have hrw : Ind E r w := by
    refine Ind.symm ((IndS E w).sum_mem fun v hv => ?_)
    have hve := hlt v hv
    refine (IndS E w).zsmul_mem (Ind.symm ?_) _
    refine (IndS E (Y (n + e - v))).add_mem ((IndS E _).zsmul_mem (hL.yp _ _ (by grind)) _)
      ((IndS E _).sum_mem fun v' hv' => (IndS E _).zsmul_mem (hL.yy _ _ ?_) _)
    have := hN.ge v' hv'
    grind
  rw [M_add_left, hrw _, add_zero] at hA
  have hw2 : w = d (-e) • Y (m + e) + ((1 : ℤ) • P m + ∑ v ∈ N.erase (-e), d v • Y (m - v)) := by
    rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add]; abel
  have hP : Ind E (P (n + e)) ((1 : ℤ) • P m + ∑ v ∈ N.erase (-e), d v • Y (m - v)) := by
    refine (IndS E (P (n + e))).add_mem ((IndS E _).zsmul_mem (hL.pp _ _ (by grind)) _)
      ((IndS E _).sum_mem fun v hv => (IndS E _).zsmul_mem (hL.py _ _ ?_) _)
    have := hgt v hv
    grind
  rw [hw2, M_add_right, hP _, add_zero] at hA
  simpa only [hd, sub_neg_eq_add] using hA

/-- Changes that do not alter the leading interaction at `n`. -/
def Irr (E : Cfg q V → A) (D n : V) : AddSubgroup (Cfg q V) :=
  IndS (fun c => E (c + P n) - E c) (Y (n - D))

lemma dM (E : Cfg q V → A) (c u g v : Cfg q V) :
    M (fun c => E (c + u) - E c) c g v = M E (c + g) u v - M E c u v := by
  unfold M
  simp only
  rw [add_right_comm (c + g) v u, add_right_comm c v u]; abel

lemma irr {n : V} {g : Cfg q V} (h : g ∈ Irr E D n) (c : Cfg q V) (w : ℤ) :
    M E (c + g) (P n) (w • Y (n - D)) = M E c (P n) (w • Y (n - D)) := by
  have h' : Ind (fun c => E (c + P n) - E c) (Y (n - D)) g := h
  have := h'.symm.zsmul_right w c
  rw [dM] at this
  exact sub_eq_zero.1 this

lemma irr1 {n : V} {g : Cfg q V} (h : g ∈ Irr E D n) (c : Cfg q V) :
    M E (c + g) (P n) (Y (n - D)) = M E c (P n) (Y (n - D)) := by
  have := irr h c 1
  rwa [one_smul] at this

lemma irr_iff {n : V} {g : Cfg q V}
    (h : ∀ c, M E (c + g) (P n) (Y (n - D)) = M E c (P n) (Y (n - D))) : g ∈ Irr E D n := by
  have : Ind (fun c => E (c + P n) - E c) g (Y (n - D)) := fun c => by
    rw [dM, h, sub_self]
  exact this.symm

lemma irr_ind {n : V} {g : Cfg q V} (h : Ind E (Y (n - D)) g) : g ∈ Irr E D n :=
  irr_iff fun c => M_shift h c _

/-- Change of `y` at `k - v` after a step, when `y` at `k` changes by `z`. -/
def dG (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) (k : V) (z : ℤ) (v : V) : ℤ :=
  G (S N c.2 (k - v) + dv c k z) - G (S N c.2 (k - v))

/-- A change at the sideways cell `q₀`, compensated in `p` behind it, does not alter the leading
interaction after the step. -/
lemma slide (hN : IsNbr N e) (hS : Side N e f lam) (hL : Lead (D - e) D E) (i : ℕ)
    (hdep : ∀ n, P (n + i • (f - e)) ∈ Irr E D n) (c : Cfg q V) (n q₀ : V)
    (hq₀ : q₀ = n + e + i • (f - e)) (z : ℤ) :
    ∃ g' ∈ Irr E D (n + e), F N G (c + z • Y q₀ +
      (dG N G c q₀ z f • P (q₀ - f) + dG N G c q₀ z e • P (q₀ - e))) = F N G c + g' := by
  refine ⟨z • P q₀ + ∑ v ∈ (N.erase e).erase f, dG N G c q₀ z v • Y (q₀ - v),
    add_mem (zsmul_mem (by rw [hq₀]; exact hdep (n + e)) z)
      (sum_mem fun v hv => zsmul_mem (irr_ind ?_) _), ?_⟩
  · obtain ⟨h1, h2⟩ := mem_erase.1 hv
    obtain ⟨h3, h4⟩ := mem_erase.1 h2
    have h5 := hS.oth v h4 h3 h1
    have h6 := hS.pos (e + i • (f - e) - v) (by rw [map_sub, map_add, hS.lamr, hS.he]; omega)
    exact (hL.yy _ _ (by rw [hq₀]; grind)).symm
  · have h1 : F N G (c + z • Y q₀) = F N G c + (z • P q₀ + ∑ v ∈ N, dG N G c q₀ z v • Y (q₀ - v)) :=
      F_Y N G c z q₀
    rw [← add_assoc, F_P, F_P, h1, ← add_sum_erase N _ hN.mem,
      ← add_sum_erase (N.erase e) _ (mem_erase.2 ⟨hS.lt.ne, hS.mem⟩), neg_smul, neg_smul]
    abel

lemma prepv {v₀ : V} (hv₀ : v₀ ∈ N) (hG : IsRounding C G) (hq : C + 2 ≤ q) (c : Cfg q V) (n : V) :
    ∃ b : ℕ, ((sy c (n + v₀) b).2 (n + v₀)).val + 1 < q ∧
      G (S N (sy c (n + v₀) b).2 n + 1) = G (S N (sy c (n + v₀) b).2 n) + 1 := by
  obtain ⟨b, hb, h⟩ := cross_res hG (∑ v ∈ N.erase v₀, ((c.2 (n + v)).val : ℤ))
  have hv : ((b : ZMod q)).val = b := ZMod.val_natCast_of_lt (by omega)
  refine ⟨b, by rw [sy_self, hv]; omega, ?_⟩
  have hS : S N (sy c (n + v₀) b).2 n = b + ∑ v ∈ N.erase v₀, ((c.2 (n + v)).val : ℤ) := by
    rw [S_erase _ _ hv₀, sy_self, hv]
    congr 1
    refine sum_congr rfl fun v hv => ?_
    rw [sy_ne _ _ (fun h => (ne_of_mem_erase hv) (add_left_cancel h))]
  rw [hS]; exact h

lemma S_off {x y : Cfg q V} {q₀ n : V} (h : ∀ s, s ≠ q₀ → x.2 s = y.2 s)
    (hn : ∀ v ∈ N, n + v ≠ q₀) : S N x.2 n = S N y.2 n :=
  sum_congr rfl fun v hv => by rw [h _ (hn v hv)]

/-- The change of the far partner does not see `q₀`. -/
lemma W_off (hS : Side N e f lam) (hD : 3 ≤ lam D) {x y : Cfg q V} {q₀ n : V} (i : ℕ)
    (hq₀ : q₀ = n + e + i • (f - e)) (h : ∀ s, s ≠ q₀ → x.2 s = y.2 s) :
    G (S N x.2 (n + e - D) + dv x (n - D) 1) - G (S N x.2 (n + e - D)) =
      G (S N y.2 (n + e - D) + dv y (n - D) 1) - G (S N y.2 (n + e - D)) := by
  have h0 : lam q₀ = lam n + 1 := by rw [hq₀, map_add, hS.lamr, map_add, hS.he, add_zero]
  have h1 : S N x.2 (n + e - D) = S N y.2 (n + e - D) := S_off h fun v hv hh => by
    have h2 := hS.le_one hv
    have h3 := congrArg lam hh
    simp only [h0, map_add, map_sub, hS.he] at h3
    omega
  have h2 : x.2 (n - D) = y.2 (n - D) := h _ fun hh => by
    have h3 := congrArg lam hh
    simp only [h0, map_sub] at h3
    omega
  unfold dv
  rw [h1, h2]

lemma sy_off {c : Cfg q V} {k : V} {t : ℕ} (s : V) (h : s ≠ k) : (sy c k t).2 s = c.2 s :=
  sy_ne c t h

lemma slid_off (c : Cfg q V) (k a b : V) (z x y : ℤ) (s : V) (h : s ≠ k) :
    (c + z • Y k + (x • P a + y • P b)).2 s = c.2 s := by
  rw [← add_assoc, addP_snd, addP_snd, addY_ne _ _ h]

/-- If the leading interaction does not feel `p` at `n + (j+1)(f-e)`, it does not feel `p` at
`n + j(f-e)` either (`j ≥ 1`). -/
lemma dep_step (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) (hE : Cons N G κ E)
    (hS : Side N e f lam) (hL : Lead (D - e) D E) (heD : e < D) (hD : 3 ≤ lam D) (j : ℕ)
    (hj : 1 ≤ j) (hdep : ∀ n, P (n + (j + 1) • (f - e)) ∈ Irr E D n) (n : V) :
    P (n + j • (f - e)) ∈ Irr E D n := by
  have he := hN.pos
  refine irr_iff fun c => ?_
  obtain ⟨q₀, hq₀⟩ : ∃ q₀, q₀ = n + e + (j + 1) • (f - e) := ⟨_, rfl⟩
  have hj1 := hS.rne hj
  have hj2 := hS.rne (show 1 ≤ j + 1 by omega)
  have hsucc : (j + 1) • (f - e) = j • (f - e) + (f - e) := succ_nsmul _ _
  have hg : q₀ - f = n + j • (f - e) := by rw [hq₀, hsucc]; abel
  have hg' : n + j • (f - e) + f = q₀ := by rw [← hg]; abel
  have hqe : q₀ - e = n + (j + 1) • (f - e) := by rw [hq₀]; abel
  have hnq : ∀ v ∈ N, n + v ≠ q₀ := fun v hv hh => by
    have h1 : v = e + (j + 1) • (f - e) := by rw [hq₀, add_assoc] at hh; exact add_left_cancel hh
    have h2 := congrArg lam h1
    rw [map_add, hS.lamr, hS.he] at h2
    by_cases h3 : v = e
    · grind
    by_cases h4 : v = f
    · rw [h4, hsucc] at h1; grind
    · have := hS.oth v hv h3 h4; omega
  obtain ⟨b, hb1, hb2⟩ := prepv hN.mem hG hq c n
  obtain ⟨c1, hc1⟩ : ∃ c1, c1 = sy c (n + e) b := ⟨_, rfl⟩
  rw [← hc1] at hb1 hb2
  obtain ⟨b2, hb3, hb4⟩ := prepv hS.mem hG hq c1 (n + j • (f - e))
  obtain ⟨c2, hc2⟩ : ∃ c2, c2 = sy c1 q₀ b2 := ⟨_, rfl⟩
  rw [hg', ← hc2] at hb3 hb4
  have hya : Y (n + e) ∈ Irr E D n := irr_ind (hL.yy _ _ (by grind)).symm
  have hyq : Y q₀ ∈ Irr E D n := by
    have := hS.pos (e + (j + 1) • (f - e)) (by rw [map_add, hS.lamr, hS.he]; omega)
    exact irr_ind (hL.yy _ _ (by rw [hq₀]; grind)).symm
  obtain ⟨s, hs, hcs⟩ : ∃ s ∈ Irr E D n, c2 = c + s := by
    refine ⟨((b : ℤ) - ((c.2 (n + e)).val : ℤ)) • Y (n + e) +
      ((b2 : ℤ) - ((c1.2 q₀).val : ℤ)) • Y q₀, add_mem (zsmul_mem hya _) (zsmul_mem hyq _), ?_⟩
    rw [hc2, sy, ← add_assoc]
    congr 1
  obtain ⟨g', hg1, hg2⟩ := slide (G := G) hN hS hL (j + 1) hdep c2 n q₀ hq₀ 1
  have hdv : dv c2 q₀ 1 = 1 := by exact_mod_cast dv_eq c2 q₀ 1 hb3
  have hdt : dG N G c2 q₀ 1 f = 1 := by unfold dG; rw [hdv, hg, hb4]; ring
  have h32 := slid_off c2 q₀ (q₀ - f) (q₀ - e) 1 (dG N G c2 q₀ 1 f) (dG N G c2 q₀ 1 e)
  generalize dG N G c2 q₀ 1 e = te at hg2 h32
  rw [hdt] at hg2 h32
  obtain ⟨c3, hc3⟩ : ∃ c3, c3 = c2 + (1 : ℤ) • Y q₀ + ((1 : ℤ) • P (q₀ - f) + te • P (q₀ - e)) :=
    ⟨_, rfl⟩
  rw [← hc3] at hg2 h32
  have h21 : ∀ s, s ≠ q₀ → c2.2 s = c1.2 s := by rw [hc2]; exact sy_off
  have t2 := coreT hN hE hL heD c2 n 1 (by rw [h21 _ (hnq e hN.mem)]; exact hb1)
    (by rw [S_off h21 hnq, hb2]; ring)
  have t3 := coreT hN hE hL heD c3 n 1
    (by rw [h32 _ (hnq e hN.mem), h21 _ (hnq e hN.mem)]; exact hb1)
    (by rw [S_off h32 hnq, S_off h21 hnq, hb2]; ring)
  rw [W_off hS hD (j + 1) hq₀ h32, hg2, irr hg1, t2, one_smul] at t3
  have t4 := κ.injective t3
  have h3c : c3 = c + P (n + j • (f - e)) +
      (s + ((1 : ℤ) • Y q₀ + te • P (n + (j + 1) • (f - e)))) := by
    rw [hc3, hcs, hg, hqe, one_smul ℤ (P (n + j • (f - e)) : Cfg q V)]; abel
  rw [h3c, irr1 (add_mem hs (add_mem (zsmul_mem hyq _) (zsmul_mem (hdep n) _))), hcs, irr1 hs] at t4
  exact t4.symm

/-- If the leading interaction does not feel `p` at `n + (f-e)`, it is zero. -/
lemma dep_zero (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) (hE : Cons N G κ E)
    (hS : Side N e f lam) (hL : Lead (D - e) D E) (heD : e < D) (hD : 3 ≤ lam D)
    (hdep : ∀ n, P (n + 1 • (f - e)) ∈ Irr E D n) (n : V) (c : Cfg q V) :
    M E c (P n) (Y (n - D)) = 0 := by
  have he := hN.pos
  have hq₀ : n + f = n + e + 1 • (f - e) := by rw [one_smul]; abel
  obtain ⟨c1, hc1⟩ : ∃ c1, c1 = sy c (n + e) 0 := ⟨_, rfl⟩
  obtain ⟨K, hK⟩ : ∃ K, K = ∑ v ∈ N.erase f, ((c1.2 (n + v)).val : ℤ) := ⟨_, rfl⟩
  obtain ⟨b, hb, hcr⟩ := cross_res hG K
  obtain ⟨t, ht, hflat⟩ : ∃ t : ℕ, t ≤ 1 ∧ G (t + K + 1) = G (t + K) := by
    rcases flat_two hG K with h | h
    · exact ⟨0, by omega, by simpa using h⟩
    · exact ⟨1, le_rfl, by rw [show ((1 : ℕ) : ℤ) + K = K + 1 by push_cast; ring]; exact h⟩
  obtain ⟨c2, hc2⟩ : ∃ c2, c2 = sy c1 (n + f) b := ⟨_, rfl⟩
  have hya : Y (n + e) ∈ Irr E D n := irr_ind (hL.yy _ _ (by grind)).symm
  have hyq : Y (n + f) ∈ Irr E D n := by
    have := hS.pos f (by rw [hS.hf]; omega)
    exact irr_ind (hL.yy _ _ (by grind)).symm
  obtain ⟨s, hs, hcs⟩ : ∃ s ∈ Irr E D n, c2 = c + s := by
    refine ⟨(((0 : ℕ) : ℤ) - ((c.2 (n + e)).val : ℤ)) • Y (n + e) +
      ((b : ℤ) - ((c1.2 (n + f)).val : ℤ)) • Y (n + f),
      add_mem (zsmul_mem hya _) (zsmul_mem hyq _), ?_⟩
    rw [hc2, sy, ← add_assoc]
    congr 1
  obtain ⟨g', hg1, hg2⟩ := slide (G := G) hN hS hL 1 hdep c2 n (n + f) hq₀ ((t : ℤ) - (b : ℤ))
  have h32 := slid_off c2 (n + f) (n + f - f) (n + f - e) ((t : ℤ) - (b : ℤ))
    (dG N G c2 (n + f) ((t : ℤ) - (b : ℤ)) f) (dG N G c2 (n + f) ((t : ℤ) - (b : ℤ)) e)
  have hq0 : c2.2 (n + f) = b := by rw [hc2]; exact sy_self _ _ _
  generalize dG N G c2 (n + f) ((t : ℤ) - (b : ℤ)) f = tf at hg2 h32
  generalize dG N G c2 (n + f) ((t : ℤ) - (b : ℤ)) e = te at hg2 h32
  obtain ⟨c3, hc3⟩ : ∃ c3, c3 = c2 + ((t : ℤ) - (b : ℤ)) • Y (n + f) +
    (tf • P (n + f - f) + te • P (n + f - e)) := ⟨_, rfl⟩
  rw [← hc3] at hg2 h32
  have h21 : ∀ s, s ≠ n + f → c2.2 s = c1.2 s := by rw [hc2]; exact sy_off
  have hne : n + e ≠ n + f := fun h => hS.lt.ne (add_left_cancel h).symm
  have hq3 : c3.2 (n + f) = t := by
    rw [hc3, ← add_assoc, addP_snd, addP_snd, addY_self, hq0]; push_cast; ring
  have hvb : ((b : ZMod q)).val = b := ZMod.val_natCast_of_lt (by omega)
  have hvt : ((t : ZMod q)).val = t := ZMod.val_natCast_of_lt (by omega)
  have hS2 : S N c2.2 n = b + K := by
    rw [S_erase _ _ hS.mem, hq0, hvb, hK]
    congr 1
    exact sum_congr rfl fun v hv => by
      rw [h21 _ fun h => (ne_of_mem_erase hv) (add_left_cancel h)]
  have hS3 : S N c3.2 n = t + K := by
    rw [S_erase _ _ hS.mem, hq3, hvt, hK]
    congr 1
    exact sum_congr rfl fun v hv => by
      rw [h32 _ fun h => (ne_of_mem_erase hv) (add_left_cancel h),
        h21 _ fun h => (ne_of_mem_erase hv) (add_left_cancel h)]
  have hy1 : (c1.2 (n + e)).val + 1 < q := by
    rw [hc1, sy_self, ZMod.val_natCast_of_lt (by omega)]; omega
  have t2 := coreT hN hE hL heD c2 n 1 (by rw [h21 _ hne]; exact hy1) (by rw [hS2, hcr]; ring)
  have t3 := coreT hN hE hL heD c3 n 0 (by rw [h32 _ hne, h21 _ hne]; exact hy1)
    (by rw [hS3, hflat]; ring)
  rw [W_off hS hD 1 hq₀ h32, hg2, irr hg1, t2, zero_smul, M_zero, one_smul] at t3
  rw [← irr1 hs c, ← hcs]
  exact κ.injective t3

/-- The leading `p`-`y` interaction vanishes if it reaches three steps or more. -/
lemma kill_side (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) (hE : Cons N G κ E)
    (hS : Side N e f lam) (hL : Lead (D - e) D E) (heD : e < D) (hD : 3 ≤ lam D) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (P a) (Y b)) (n : V) : Ind E (P n) (Y (n - D)) := by
  have hr : f - e < 0 := sub_neg.2 hS.lt
  have hanti : StrictAnti fun j : ℕ => D + j • (f - e) := strictAnti_nat_of_succ_lt fun j => by
    rw [succ_nsmul]; grind
  obtain ⟨J, hJ⟩ := (R.finite_toSet.preimage hanti.injective.injOn).bddAbove
  have key : ∀ t j : ℕ, J < j + t → 1 ≤ j → ∀ n, P (n + j • (f - e)) ∈ Irr E D n := by
    intro t
    induction t with
    | zero =>
      intro j hj _ n
      refine irr_ind (hR _ _ fun hh => ?_).symm
      have : j ≤ J := hJ (by
        show D + j • (f - e) ∈ R
        rwa [show D + j • (f - e) = n + j • (f - e) - (n - D) by abel])
      omega
    | succ t ih =>
      intro j hj hj1
      exact dep_step hN hG hq hE hS hL heD hD j hj1 (ih (j + 1) (by omega) (by omega))
  exact dep_zero hN hG hq hE hS hL heD hD (key J 1 (by omega) le_rfl) n

/-- No `p`-`y` interaction reaches three steps, whatever the window. -/
lemma short (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) (hE : Cons N G κ E)
    (hS : Side N e f lam) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b)) (a b : V)
    (hab : (2 * (0 + 1)) • e + e ≤ a - b) : Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) := by
  have he := hN.pos
  by_contra hn
  have hQR : ∀ a b, (¬ Ind E (P a) (Y b) ∨ ¬ Ind E (Y a) (P b)) → a - b ∈ R := fun a b h => by
    by_contra hn; have := hR a b hn; exact h.elim (fun h => h this.2.1) (fun h => h this.2.2)
  obtain ⟨a1, b1, hq1, hmax⟩ := Rounded.exMax R _ hQR ⟨a, b, not_and_or.1 hn⟩
  have hD : (2 * (0 + 1)) • e + e ≤ a1 - b1 := by
    by_contra hlt
    exact hmax a b ((not_le.1 hlt).trans_le hab) (not_and_or.1 hn)
  have hlamD : 3 ≤ lam (a1 - b1) := by
    by_contra hlt
    have h3 : lam ((2 * (0 + 1)) • e + e) = 3 := by rw [map_add, map_nsmul, hS.he]; norm_num
    have := hS.pos ((2 * (0 + 1)) • e + e - (a1 - b1)) (by rw [map_sub, h3]; omega)
    exact absurd hD (not_le.2 (sub_pos.1 this))
  rw [two_succ, mul_zero, zero_smul, zero_add] at hD
  have heD : e < a1 - b1 := by grind
  have hpy : ∀ x y, a1 - b1 < x - y → Ind E (P x) (Y y) := fun x y h =>
    not_not.1 fun h' => hmax x y h (Or.inl h')
  have hyp : ∀ x y, a1 - b1 < x - y → Ind E (Y x) (P y) := fun x y h =>
    not_not.1 fun h' => hmax x y h (Or.inr h')
  have hyy : ∀ x y, a1 - b1 - e < x - y → Ind E (Y x) (Y y) := by
    intro x y hxy
    by_contra hh
    obtain ⟨x1, y1, h1, h2⟩ := Rounded.exMax R (fun a b => ¬ Ind E (Y a) (Y b))
      (fun a b h => by by_contra hn; exact h (hR a b hn).1) ⟨x, y, hh⟩
    simp only [not_not] at h2
    have h3 : a1 - b1 - e < x1 - y1 := by
      by_contra hlt
      exact hh (h2 x y ((not_lt.1 hlt).trans_lt hxy))
    exact h1 (yy_step hN hG (by omega) hE x1 y1 h2 (hpy _ _ (by grind)) (hyp _ _ (by grind)))
  have hL : Lead (a1 - b1 - e) (a1 - b1) E :=
    ⟨hyy, fun x y h => (Ind_pp_iff hE x y).2 (hyy x y h), hpy, hyp⟩
  have hL' : Lead (a1 - b1 - e) (a1 - b1) (fun c => E (swp c)) :=
    ⟨fun x y h c => by rw [M_comp]; exact hL.pp x y h _,
     fun x y h c => by rw [M_comp]; exact hL.yy x y h _,
     fun x y h c => by rw [M_comp]; exact hL.yp x y h _,
     fun x y h c => by rw [M_comp]; exact hL.py x y h _⟩
  have k1 := kill_side hN hG hq hE hS hL heD hlamD R (fun a b h => (hR a b h).2.1) a1
  have k2 : Ind E (Y a1) (P (a1 - (a1 - b1))) := fun c => by
    have := kill_side hN hG hq (hE.rev swp (F_swp N G) swp_mem) hS hL' heD hlamD R
      (fun a b h c => by rw [M_comp]; exact (hR a b h).2.2 _) a1 (swp c)
    rw [M_comp] at this; exact this
  rw [sub_sub_cancel] at k1 k2
  exact hq1.elim (fun h => h k1) (fun h => h k2)

/-- General form for a cell group with a second forward neighbour (`Side`): densities with any
finite window have no conserved total change except zero. -/
theorem no_conserved_side (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G)
    (hS : Side N e f lam) (κ : A ≃+ A) (htor : ∀ a : A, q • a = 0 → a = 0) (hq : C + 2 ≤ q)
    (h : V → Cfg q V → A) (R : Finset V) (hl : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (F N G c) (F N G c') = κ (tot h c c'))
    (c c' : Cfg q V) (hd : FinDiff c c') : tot h c c' = 0 := by
  obtain ⟨E, hE⟩ := exists_pot hl
  have hC : Cons N G κ E := fun c u hu => by
    have h1 : FinDiff c (c + u) := finDiff_iff.2 (by rwa [add_sub_cancel_left])
    rw [hE _ _ h1, hE _ _ (finDiff_iff.2 (F_mem N G hu c)), hcons _ _ h1]
  have hp : ∀ a s : V, s ≠ a → (P a : Cfg q V).1 s = 0 ∧ (P a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [P, hs]
  have hy : ∀ a s : V, s ≠ a → (Y a : Cfg q V).1 s = 0 ∧ (Y a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [Y, hs]
  have hR : ∀ a b, a - b ∉ Finset.image₂ (fun x y => x - y) R R →
      Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) := fun a b hab =>
    ⟨pot_ind hl hE (Y_mem a) (hy a) (hy b) hab,
      pot_ind hl hE (P_mem a) (hp a) (hy b) hab, pot_ind hl hE (Y_mem a) (hy a) (hp b) hab⟩
  have := const_on_U hN hs hG hC htor 0 (by rw [pow_zero]; omega) _ hR
    (short hN hG hq hC hS _ hR) c (c' - c) (finDiff_iff.1 hd)
  rw [← hE _ _ hd, ← this, add_sub_cancel, sub_self]

end side

/-! ### The order on `ℤ^d`, `d ≥ 2` -/

/-- `ℤ^(k+2)` ordered by `x₀ + x₁`, then `x₀`, then the other coordinates. -/
def Dg (k : ℕ) : Type := Fin (k + 2) → ℤ

section diag
variable {k : ℕ}

instance : AddCommGroup (Dg k) := inferInstanceAs (AddCommGroup (Fin (k + 2) → ℤ))

/-- The sorting key. -/
def toD (x : Dg k) : Lex (Fin (k + 2) → ℤ) :=
  toLex fun i => if i = 0 then x 0 + x 1 else if i = 1 then x 0 else x i

lemma toD_inj : Function.Injective (toD : Dg k → _) := fun x y h => funext fun i => by
  have h' := fun i => congrFun (toLex.injective h) i
  have h0 := h' 0
  have h1 := h' 1
  have hi := h' i
  simp only [if_true, one_ne_zero, if_false] at h0 h1 hi
  by_cases hi0 : i = 0
  · rw [hi0]; exact h1
  by_cases hi1 : i = 1
  · rw [hi1]; omega
  · simpa [hi0, hi1] using hi

noncomputable instance : LinearOrder (Dg k) := LinearOrder.lift' toD toD_inj

lemma toD_add (x y : Dg k) : toD (x + y) = toD x + toD y := by
  refine congrArg toLex (funext fun i => ?_)
  show (if i = 0 then (x 0 + y 0) + (x 1 + y 1) else if i = 1 then x 0 + y 0 else x i + y i) =
    (if i = 0 then x 0 + x 1 else if i = 1 then x 0 else x i) +
      (if i = 0 then y 0 + y 1 else if i = 1 then y 0 else y i)
  split_ifs <;> ring

instance : IsOrderedAddMonoid (Dg k) :=
  Function.Injective.isOrderedAddMonoid toD toD_add Iff.rfl

lemma lt_dg {x y : Dg k} (h : x 0 + x 1 < y 0 + y 1) : x < y := by
  show toD x < toD y
  exact ⟨0, fun j hj => absurd hj (by simp), by simpa [toD] using h⟩

lemma lt_dg' {x y : Dg k} (h : x 0 + x 1 = y 0 + y 1) (h' : x 0 < y 0) : x < y := by
  show toD x < toD y
  refine ⟨1, fun j hj => ?_, by simpa [toD] using h'⟩
  have hj0 : j = 0 := by first | exact (Fin.lt_one_iff j).1 hj | simpa using hj
  subst hj0
  simpa [toD] using h

/-- The height `x₀ + x₁`. -/
def ht (k : ℕ) : Dg k →+ ℤ where
  toFun x := x 0 + x 1
  map_zero' := rfl
  map_add' x y := by
    show (x 0 + y 0) + (x 1 + y 1) = (x 0 + x 1) + (y 0 + y 1)
    ring

/-- Unit vectors. -/
def un (i : Fin (k + 2)) : Dg k := (Pi.single i 1 : Fin (k + 2) → ℤ)

lemma un0 (i : Fin (k + 2)) : un i 0 = if i = 0 then 1 else 0 := by
  show (Pi.single i 1 : Fin (k + 2) → ℤ) 0 = _
  by_cases h : i = 0
  · rw [h, if_pos rfl, Pi.single_eq_same]
  · rw [if_neg h]; exact Pi.single_eq_of_ne (Ne.symm h) 1

lemma un1 (i : Fin (k + 2)) : un i 1 = if i = 1 then 1 else 0 := by
  show (Pi.single i 1 : Fin (k + 2) → ℤ) 1 = _
  by_cases h : i = 1
  · rw [h, if_pos rfl, Pi.single_eq_same]
  · rw [if_neg h]; exact Pi.single_eq_of_ne (Ne.symm h) 1

lemma dg_cases {v : Dg k} (hv : v ∈ nbr (k + 2)) :
    v = un 0 ∨ v = un 1 ∨ (v 0 + v 1 ≤ 0) := by
  rcases nbr_cases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · by_cases h0 : i = 0
    · subst h0; exact Or.inl rfl
    by_cases h1 : i = 1
    · subst h1; exact Or.inr (Or.inl rfl)
    · refine Or.inr (Or.inr ?_)
      show un i 0 + un i 1 ≤ 0
      rw [un0, un1, if_neg h0, if_neg h1]; norm_num
  · refine Or.inr (Or.inr ?_)
    show -(un i 0) + -(un i 1) ≤ 0
    rw [un0, un1]; split_ifs <;> norm_num

lemma ht_un0 : (un 0 : Dg k) 0 + (un 0 : Dg k) 1 = 1 := by simp [un0, un1]

lemma ht_un1 : (un 1 : Dg k) 0 + (un 1 : Dg k) 1 = 1 := by simp [un0, un1]

lemma un1_lt : (un 1 : Dg k) < un 0 := lt_dg' (ht_un1.trans ht_un0.symm) (by simp [un0])

lemma dg_le {v : Dg k} (hv : v ∈ nbr (k + 2)) : v ≤ un 0 := by
  rcases dg_cases hv with h | h | h
  · exact h.le
  · rw [h]; exact un1_lt.le
  · exact (lt_dg (by rw [ht_un0]; omega)).le

lemma isNbr_dg : IsNbr (V := Dg k) (nbr (k + 2)) (un 0) := by
  refine ⟨lt_dg ?_, single_mem _, neg_single_mem _, fun v hv => dg_le hv, fun v hv => ?_, fun v => ?_⟩
  · rw [ht_un0]; exact zero_lt_one
  · exact neg_le.1 (dg_le (nbr_neg v hv))
  · refine ⟨(v 0 + v 1).toNat + 1, lt_dg ?_⟩
    show v 0 + v 1 < ((v 0 + v 1).toNat + 1) • (un 0 : Dg k) 0
      + ((v 0 + v 1).toNat + 1) • (un 0 : Dg k) 1
    have := Int.self_le_toNat (v 0 + v 1)
    rw [← smul_add, ht_un0, nsmul_eq_mul, mul_one]
    push_cast
    omega

lemma side_dg : Side (V := Dg k) (nbr (k + 2)) (un 0) (un 1) (ht k) where
  mem := single_mem _
  lt := un1_lt
  pos x hx := lt_dg (by
    show (0 : ℤ) + 0 < x 0 + x 1
    rw [add_zero]; exact hx)
  he := ht_un0
  hf := ht_un1
  oth v hv h0 h1 := by
    rcases dg_cases hv with h | h | h
    exacts [absurd h h0, absurd h h1, h]

end diag

/-- **Two or more dimensions, any finite window (infinite net).**
Setting: values in `ZMod q` on the infinite net `ℤ^d` with `d ≥ 2`; rule
`x' = ⌊(S x + r)/C⌋ - x_before` mod `q`, `S x` the whole-number sum of the representatives
`0, …, q-1` at the `2d` nearest neighbours, `C ≥ 2`, any `r`, and `q ≥ C + 2`.
Statement: let `h n` be densities, one per cell and possibly different from cell to cell, with
values in an abelian group `A` without elements of order dividing `q`; `h n` depends only on the
values in `n + R`, with ANY finite window `R`. If, for all pairs of states differing at finitely
many cells, the total change `∑ₙ (hₙ c' - hₙ c)` after one step is `κ` of the total change before it
(`κ` a fixed automorphism of `A`, e.g. the identity), then this total change is always zero.
What it does NOT state: nothing about `d = 1` (there short windows
would need their own proof); nothing about `q < C + 2`; nothing about values
in groups with `q`-torsion; nothing about densities without a common finite window, non-additive
quantities, or ones conserved only on part of the states. For a torus see `torus_any_window`. -/
theorem any_window_no_conserved_quantity {d C q : ℕ} (hd : 2 ≤ d) (hC : 2 ≤ C) (r : ℤ)
    (hq : C + 2 ≤ q) {A : Type*} [AddCommGroup A] (htor : ∀ x : A, q • x = 0 → x = 0) (κ : A ≃+ A)
    (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → A) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (step C r c) (step C r c') = κ (tot h c c')) :
    ∀ c c', FinDiff c c' → tot h c c' = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 2 := ⟨d - 2, by omega⟩
  have : NeZero q := ⟨by omega⟩
  rw [step_eq] at hcons
  exact no_conserved_side (V := Dg k) isNbr_dg nbr_neg
    (Rounded.isRounding_floor (by exact_mod_cast hC) r) side_dg κ htor hq h R hlocal hcons

/-- **Two or more dimensions, any window, finite torus.**
Setting: the same rule on a torus with sides `L i`, `d ≥ 2`, `q ≥ C + 2`, `C ≥ 2`, any `r`.
Statement: let `h n` be densities, one per cell and possibly different from cell to cell, with
values in a field of characteristic zero (real or complex numbers), depending only on the values in
`n + R`. `R` may be any finite window that is small compared with the torus: if the coordinates
of two cells of `R` along axis `i` differ by at most `w - 1`, then `L i ≥ 2 w + 3`. If `E = ∑ₙ hₙ` satisfies `E (F c) = k E c + b` for all states
`c`, with fixed `k ≠ 0` and `b`, then `E` has the same value on all states.
What it does NOT state: nothing about windows larger than about half the torus, `d = 1`,
`q < C + 2`, non-additive quantities, or ones conserved only on part of the states. -/
theorem torus_any_window {d C q : ℕ} (hd : 2 ≤ d) (hC : 2 ≤ C) (r : ℤ) (hq : C + 2 ≤ q)
    {K : Type*} [Field K] [CharZero K] (k : K) (hk : k ≠ 0) (b : K) (L : Fin d → ℕ)
    [∀ i, NeZero (L i)] (h : Tor L → Cfg q (Tor L) → K) (R : Finset (Fin d → ℤ))
    (hlocal : LocalOn (R.image (red L)) h)
    (hL : ∀ i, ∀ u ∈ R, ∀ v ∈ R, 2 * (u i - v i) + 4 < L i)
    (hcons : ∀ c, ∑ n, h n (torStep L C r c) = k * ∑ n, h n c + b) :
    ∀ c c', ∑ n, h n c = ∑ n, h n c' := by
  have : NeZero q := ⟨by omega⟩
  have ht : ∀ c c', tot h c c' = ∑ n, h n c' - ∑ n, h n c := fun c c' => by
    unfold tot; rw [finsum_eq_sum_of_fintype, Finset.sum_sub_distrib]
  intro c c'
  refine (sub_eq_zero.1 ((ht c c').symm.trans ?_)).symm
  refine transfer (big_tor L R hL) (fun x => ?_) (mulE k hk) (N := nbr d)
    (G := fun s => ⌊((s + r : ℤ) : ℚ) / (C : ℤ)⌋) hlocal (fun c c' _ => ?_)
    (fun h' hl' hc' => ?_) c c' (Set.toFinite _)
  · choose y hy using fun i => ZMod.intCast_surjective (x i)
    exact ⟨y, funext hy⟩
  · rw [← torStep_eq, ht, ht, hcons, hcons]
    show _ = k * _
    ring
  · rw [← step_eq] at hc'
    exact any_window_no_conserved_quantity hd hC r hq (fun x hx => by
      rw [nsmul_eq_mul, mul_eq_zero] at hx
      exact hx.resolve_left (Nat.cast_ne_zero.2 (by omega))) (mulE k hk) h' R hl' hc'

/-- **The rounded rule** `x' = ⌊(S x + 1)/3⌋ - x_before` mod `q`, `q ≥ 5`, on the infinite net
`ℤ^d`, `d ≥ 2`, real densities with any finite window: no conserved total change except zero.
Same limits as `any_window_no_conserved_quantity`. -/
theorem rounded_rule_no_local_energy {d q : ℕ} (hd : 2 ≤ d) (hq : 5 ≤ q)
    (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → ℝ) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (step 3 1 c) (step 3 1 c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  any_window_no_conserved_quantity (C := 3) hd (by norm_num) 1 hq (fun x hx => by
    rw [nsmul_eq_mul, mul_eq_zero] at hx
    exact hx.resolve_left (Nat.cast_ne_zero.2 (by omega))) (AddEquiv.refl ℝ) h R hlocal hcons

end RoundedMod

namespace RoundedMod
open Rounded (IsNbr nbr)

/-- No rounding. -/
def idG : ℤ → ℤ := fun s => s

section basic
variable {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A] {N : Finset V} {e f : V} {κ : A ≃+ A}
  {lam : V →+ ℤ} {E : Cfg q V → A} {D : V}

lemma dv_Y (c : Cfg q V) (n s : V) : dv c n 1 • (Y s : Cfg q V) = Y s := by
  have h : ((dv c n 1 : ℤ) : ZMod q) = 1 := by simp [dv]
  refine Prod.ext (by simp [Y]) ?_
  show dv c n 1 • (Pi.single s 1 : V → ZMod q) = Pi.single s 1
  rw [zs, h]

lemma linY (N : Finset V) (c : Cfg q V) (n : V) :
    F N idG (c + Y n) = F N idG c + (P n + ∑ v ∈ N, Y (n - v)) := by
  have h := F_Y N idG c 1 n
  rw [one_smul ℤ (Y n : Cfg q V), one_smul ℤ (P n : Cfg q V)] at h
  rw [h]
  congr 2
  refine sum_congr rfl fun v _ => ?_
  show (S N c.2 (n - v) + dv c n 1 - S N c.2 (n - v)) • (Y (n - v) : Cfg q V) = _
  rw [add_sub_cancel_left, dv_Y]

lemma linP (N : Finset V) (c : Cfg q V) (n : V) :
    F N idG (c + P n) = F N idG c + -Y n := by
  have h := F_P N idG c 1 n
  rwa [one_smul, neg_smul, one_smul] at h

/-- Transport of the leading interaction by one step. -/
lemma coreB (hN : IsNbr N e) (hE : Cons N idG κ E) (hL : Lead (D - e) D E) (c : Cfg q V) (n : V) :
    M E (F N idG c) (P (n + e)) (Y (n + e - D)) = κ (M E c (P n) (Y (n - D))) := by
  have he := hN.pos
  obtain ⟨m, hm⟩ : ∃ m, m = n - D := ⟨_, rfl⟩
  have hmD : n + e - D = m + e := by rw [hm]; abel
  rw [hmD, ← hm]
  obtain ⟨r, hr⟩ : ∃ r : Cfg q V, r = ∑ v ∈ N.erase e, Y (n + e - v) := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w : Cfg q V, w = P m + ∑ v ∈ N, Y (m - v) := ⟨_, rfl⟩
  have h1 : F N idG (c + (P n + Y (n + e))) = F N idG c + (P (n + e) + r) := by
    rw [← add_assoc, linY, linP, ← add_sum_erase N _ hN.mem, add_sub_cancel_right, hr]
    abel
  have h2 : F N idG (c + Y m) = F N idG c + w := by rw [linY, hw]
  have h3 : F N idG (c + (P n + Y (n + e)) + Y m) = F N idG (c + (P n + Y (n + e))) + w := by
    rw [linY N _ m, hw]
  have hA := M_F hE ((U q V).add_mem (P_mem n) (Y_mem (n + e))) (Y_mem m) h1 h2 h3
  have hB : Ind E (Y (n + e)) (Y m) := hL.yy _ _ (by grind)
  rw [M_add_left E c, hB _, add_zero] at hA
  have hlt : ∀ v ∈ N.erase e, v < e := fun v hv =>
    lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
  have hgt : ∀ v ∈ N.erase (-e), -e < v := fun v hv =>
    lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
  have hrw : Ind E r w := by
    rw [hr]
    refine Ind.symm ((IndS E w).sum_mem fun v hv => ?_)
    have hve := hlt v hv
    refine Ind.symm (?_ : Ind E (Y (n + e - v)) w)
    rw [hw]
    refine (IndS E (Y (n + e - v))).add_mem (hL.yp _ _ (by grind))
      ((IndS E _).sum_mem fun v' hv' => hL.yy _ _ ?_)
    have := hN.ge v' hv'
    grind
  rw [M_add_left, hrw _, add_zero] at hA
  have hw2 : w = Y (m + e) + (P m + ∑ v ∈ N.erase (-e), Y (m - v)) := by
    rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add]; abel
  have hP : Ind E (P (n + e)) (P m + ∑ v ∈ N.erase (-e), Y (m - v)) := by
    refine (IndS E (P (n + e))).add_mem (hL.pp _ _ (by grind))
      ((IndS E _).sum_mem fun v hv => hL.py _ _ ?_)
    have := hgt v hv
    grind
  rwa [hw2, M_add_right, hP _, add_zero] at hA

lemma yy_stepB (hN : IsNbr N e) (hE : Cons N idG κ E) (a b : V)
    (hm : ∀ a' b' : V, a - b < a' - b' → Ind E (Y a') (Y b'))
    (h1 : Ind E (P a) (Y (b - e))) (h1' : Ind E (Y a) (P (b - e))) : Ind E (Y a) (Y b) := by
  have h2 : Ind E (P (b - e) + ∑ v ∈ N, Y (b - e - v)) (-Y a) := by
    refine Ind.symm fun c => ?_
    have := M_F hE (c := Finv N idG c) (P_mem a) (Y_mem (b - e)) (linP N _ _) (linY N _ _)
      (linY N _ _)
    rwa [F_Finv, h1 _, map_zero] at this
  have h3 : Ind E (Y a) (P (b - e) + ∑ v ∈ N, Y (b - e - v)) := by
    have := (IndS E _).neg_mem h2
    rw [neg_neg] at this
    exact Ind.symm this
  have h4 : Ind E (Y a) (P (b - e) + ∑ v ∈ N.erase (-e), Y (b - e - v)) :=
    (IndS E (Y a)).add_mem h1' ((IndS E (Y a)).sum_mem fun v hv => hm _ _ (by
      have hve : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
      grind))
  have h5 := (IndS E (Y a)).sub_mem h3 h4
  rw [← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add, sub_add_cancel] at h5
  rwa [show (P (b - e) + (Y b + ∑ v ∈ N.erase (-e), Y (b - e - v)) -
    (P (b - e) + ∑ v ∈ N.erase (-e), Y (b - e - v)) : Cfg q V) = Y b by abel] at h5

/-- A change at the sideways cell `q₀`, compensated in `p` behind it, does not alter the leading
interaction after the step.  Here `d ≥ 2` is used (two different forward neighbours `e`, `f`). -/
lemma slideB (hN : IsNbr N e) (hS : Side N e f lam) (hL : Lead (D - e) D E) (i : ℕ)
    (hdep : ∀ n, P (n + i • (f - e)) ∈ Irr E D n) (c : Cfg q V) (n q₀ : V)
    (hq₀ : q₀ = n + e + i • (f - e)) :
    ∃ g' ∈ Irr E D (n + e), F N idG (c + Y q₀ + (P (q₀ - f) + P (q₀ - e))) = F N idG c + g' := by
  refine ⟨P q₀ + ∑ v ∈ (N.erase e).erase f, Y (q₀ - v),
    add_mem (by rw [hq₀]; exact hdep (n + e)) (sum_mem fun v hv => irr_ind ?_), ?_⟩
  · obtain ⟨h1, h2⟩ := mem_erase.1 hv
    obtain ⟨h3, h4⟩ := mem_erase.1 h2
    have h5 := hS.oth v h4 h3 h1
    have h6 := hS.pos (e + i • (f - e) - v) (by rw [map_sub, map_add, hS.lamr, hS.he]; omega)
    exact (hL.yy _ _ (by rw [hq₀]; grind)).symm
  · rw [← add_assoc, linP, linP, linY, ← add_sum_erase N _ hN.mem,
      ← add_sum_erase (N.erase e) _ (mem_erase.2 ⟨hS.lt.ne, hS.mem⟩)]
    abel

lemma dep_stepB (hN : IsNbr N e) (hE : Cons N idG κ E) (hS : Side N e f lam)
    (hL : Lead (D - e) D E) (j : ℕ) (hdep : ∀ n, P (n + (j + 1) • (f - e)) ∈ Irr E D n) (n : V) :
    P (n + j • (f - e)) ∈ Irr E D n := by
  have he := hN.pos
  refine irr_iff fun c => ?_
  obtain ⟨q₀, hq₀⟩ : ∃ q₀, q₀ = n + e + (j + 1) • (f - e) := ⟨_, rfl⟩
  have hg : q₀ - f = n + j • (f - e) := by rw [hq₀, succ_nsmul]; abel
  have hqe : q₀ - e = n + (j + 1) • (f - e) := by rw [hq₀]; abel
  have hyq : Y q₀ ∈ Irr E D n := by
    have := hS.pos (e + (j + 1) • (f - e)) (by rw [map_add, hS.lamr, hS.he]; omega)
    exact irr_ind (hL.yy _ _ (by rw [hq₀]; grind)).symm
  obtain ⟨g', hg1, hg2⟩ := slideB hN hS hL (j + 1) hdep c n q₀ hq₀
  have t := coreB hN hE hL (c + Y q₀ + (P (q₀ - f) + P (q₀ - e))) n
  rw [hg2, irr1 hg1, coreB hN hE hL c n, hg, hqe] at t
  have t' := κ.injective t
  rw [show c + Y q₀ + (P (n + j • (f - e)) + P (n + (j + 1) • (f - e))) =
    c + P (n + j • (f - e)) + (Y q₀ + P (n + (j + 1) • (f - e))) by abel,
    irr1 (add_mem hyq (hdep n))] at t'
  exact t'.symm

lemma kill_sideB (hN : IsNbr N e) (hE : Cons N idG κ E) (htor : ∀ a : A, q • a = 0 → a = 0)
    (hS : Side N e f lam) (hL : Lead (D - e) D E) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (P a) (Y b)) (n : V) : Ind E (P n) (Y (n - D)) := by
  have hr : f - e < 0 := sub_neg.2 hS.lt
  have hanti : StrictAnti fun j : ℕ => D + j • (f - e) := strictAnti_nat_of_succ_lt fun j => by
    rw [succ_nsmul]; grind
  obtain ⟨J, hJ⟩ := (R.finite_toSet.preimage hanti.injective.injOn).bddAbove
  have key : ∀ t j : ℕ, J < j + t → ∀ n, P (n + j • (f - e)) ∈ Irr E D n := by
    intro t
    induction t with
    | zero =>
      intro j hj n
      refine irr_ind (hR _ _ fun hh => ?_).symm
      have : j ≤ J := hJ (by
        show D + j • (f - e) ∈ R
        rwa [show D + j • (f - e) = n + j • (f - e) - (n - D) by abel])
      omega
    | succ t ih =>
      intro j hj
      exact dep_stepB hN hE hS hL j (ih (j + 1) (by omega))
  have h0 : P n ∈ Irr E D n := by
    have := key (J + 1) 0 (by omega) n
    rwa [zero_smul, add_zero] at this
  intro c
  have hk : ∀ k : ℕ, M E c (k • P n) (Y (n - D)) = k • M E c (P n) (Y (n - D)) := by
    intro k
    induction k with
    | zero => rw [zero_smul, zero_smul, M_zero]
    | succ k ih => rw [succ_nsmul, M_add_left, ih, irr1 (nsmul_mem h0 k), succ_nsmul]
  have := hk q
  rw [q_P, M_zero] at this
  exact htor _ this.symm

/-- General form of the basic rule for a cell group with a second forward neighbour. -/
theorem no_conserved_basic (hN : IsNbr N e) (hS : Side N e f lam) (κ : A ≃+ A)
    (htor : ∀ a : A, q • a = 0 → a = 0) (h : V → Cfg q V → A) (R : Finset V) (hl : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (F N idG c) (F N idG c') = κ (tot h c c'))
    (c c' : Cfg q V) (hd : FinDiff c c') : tot h c c' = 0 := by
  have he := hN.pos
  obtain ⟨E, hE⟩ := exists_pot hl
  have hC : Cons N idG κ E := fun c u hu => by
    have h1 : FinDiff c (c + u) := finDiff_iff.2 (by rwa [add_sub_cancel_left])
    rw [hE _ _ h1, hE _ _ (finDiff_iff.2 (F_mem N idG hu c)), hcons _ _ h1]
  have hp : ∀ a s : V, s ≠ a → (P a : Cfg q V).1 s = 0 ∧ (P a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [P, hs]
  have hy : ∀ a s : V, s ≠ a → (Y a : Cfg q V).1 s = 0 ∧ (Y a : Cfg q V).2 s = 0 := fun a s hs => by
    simp [Y, hs]
  obtain ⟨R', hR⟩ : ∃ R' : Finset V, ∀ a b, a - b ∉ R' →
      Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) :=
    ⟨Finset.image₂ (fun x y => x - y) R R, fun a b hab =>
    ⟨pot_ind hl hE (Y_mem a) (hy a) (hy b) hab,
      pot_ind hl hE (P_mem a) (hp a) (hy b) hab, pot_ind hl hE (Y_mem a) (hy a) (hp b) hab⟩⟩
  -- no `p`-`y` interaction at all
  have hQ : ∀ a b, Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) := by
    by_contra hn
    push Not at hn
    obtain ⟨a, b, hn⟩ := hn
    have hQR : ∀ a b, (¬ Ind E (P a) (Y b) ∨ ¬ Ind E (Y a) (P b)) → a - b ∈ R' := fun a b h => by
      by_contra hn; have := hR a b hn; exact h.elim (fun h => h this.2.1) (fun h => h this.2.2)
    obtain ⟨a1, b1, hq1, hmax⟩ := Rounded.exMax R' _ hQR
      ⟨a, b, not_and_or.1 fun h => hn h.1 h.2⟩
    have hpy : ∀ x y, a1 - b1 < x - y → Ind E (P x) (Y y) := fun x y h =>
      not_not.1 fun h' => hmax x y h (Or.inl h')
    have hyp : ∀ x y, a1 - b1 < x - y → Ind E (Y x) (P y) := fun x y h =>
      not_not.1 fun h' => hmax x y h (Or.inr h')
    have hyy : ∀ x y, a1 - b1 - e < x - y → Ind E (Y x) (Y y) := by
      intro x y hxy
      by_contra hh
      obtain ⟨x1, y1, h1, h2⟩ := Rounded.exMax R' (fun a b => ¬ Ind E (Y a) (Y b))
        (fun a b h => by by_contra hn; exact h (hR a b hn).1) ⟨x, y, hh⟩
      simp only [not_not] at h2
      have h3 : a1 - b1 - e < x1 - y1 := by
        by_contra hlt
        exact hh (h2 x y ((not_lt.1 hlt).trans_lt hxy))
      exact h1 (yy_stepB hN hC x1 y1 h2 (hpy _ _ (by grind)) (hyp _ _ (by grind)))
    have hL : Lead (a1 - b1 - e) (a1 - b1) E :=
      ⟨hyy, fun x y h => (Ind_pp_iff hC x y).2 (hyy x y h), hpy, hyp⟩
    have hL' : Lead (a1 - b1 - e) (a1 - b1) (fun c => E (swp c)) :=
      ⟨fun x y h c => by rw [M_comp]; exact hL.pp x y h _,
       fun x y h c => by rw [M_comp]; exact hL.yy x y h _,
       fun x y h c => by rw [M_comp]; exact hL.yp x y h _,
       fun x y h c => by rw [M_comp]; exact hL.py x y h _⟩
    have k1 := kill_sideB hN hC htor hS hL R' (fun a b h => (hR a b h).2.1) a1
    have k2 : Ind E (Y a1) (P (a1 - (a1 - b1))) := fun c => by
      have := kill_sideB hN (hC.rev swp (F_swp N idG) swp_mem) htor hS hL' R'
        (fun a b h c => by rw [M_comp]; exact (hR a b h).2.2 _) a1 (swp c)
      rw [M_comp] at this; exact this
    rw [sub_sub_cancel] at k1 k2
    exact hq1.elim (fun h => h k1) (fun h => h k2)
  have hYY : ∀ a b, Ind E (Y a) (Y b) := by
    by_contra hn
    push Not at hn
    obtain ⟨a, b, h1, h2⟩ := Rounded.exMax R' (fun a b => ¬ Ind E (Y a) (Y b))
      (fun a b h => by by_contra hn; exact h (hR a b hn).1) hn
    simp only [not_not] at h2
    exact h1 (yy_stepB hN hC a b h2 (hQ _ _).1 (hQ _ _).2)
  -- one-cell changes do nothing
  have hy1 : ∀ n c, E (c + Y n) = E c := by
    intro n c
    have h0 : Y n ∈ IndS E (Y n) := hYY n n
    have hk : ∀ k : ℕ, E (c + k • Y n) - E c = k • (E (c + Y n) - E c) := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have h1 : M E c (k • Y n) (Y n) = 0 := Ind.symm ((IndS E (Y n)).nsmul_mem h0 k) c
        unfold M at h1
        rw [succ_nsmul, ← add_assoc, succ_nsmul, ← ih, ← sub_eq_zero, ← h1]; abel
    have := hk q
    rw [q_Y, add_zero, sub_self] at this
    exact sub_eq_zero.1 (htor _ this.symm)
  have hp1 : ∀ n c, E (c + P n) = E c := by
    intro n c
    have h1 := hC c _ (P_mem n)
    have h3 := hy1 n (F N idG c + -Y n)
    rw [neg_add_cancel_right] at h3
    rw [linP, ← h3, sub_self, eq_comm, κ.map_eq_zero_iff] at h1
    exact sub_eq_zero.1 h1
  have hU : ∀ u ∈ U q V, ∀ c, E (c + u) = E c :=
    fun u hu => U_le (T := { carrier := {u | ∀ c, E (c + u) = E c}
                             zero_mem' := fun c => by rw [add_zero]
                             add_mem' := fun {a b} ha hb c => by rw [← add_assoc, hb, ha]
                             neg_mem' := fun {a} ha c => by
                               rw [← ha (c + -a), neg_add_cancel_right] }) hp1 hy1 hu
  have := hU _ (finDiff_iff.1 hd) c
  rw [← hE _ _ hd, ← this, add_sub_cancel, sub_self]

end basic

/-- **The basic rule** mod `q` on `ℤ^d`: `(p, y) ↦ (y, S y - p)`, `S y` the sum in `ZMod q` over the
`2d` nearest neighbours; factor `1`, no rounding. -/
def basicStep {d q : ℕ} (c : Cfg q (Fin d → ℤ)) : Cfg q (Fin d → ℤ) :=
  (c.2, fun n => ∑ i, (c.2 (n + Pi.single i 1) + c.2 (n - Pi.single i 1)) - c.1 n)

/-- The basic rule on the torus with sides `L i`. -/
def torBasic {d q : ℕ} (L : Fin d → ℕ) (c : Cfg q (Tor L)) : Cfg q (Tor L) :=
  (c.2, fun n => ∑ i, (c.2 (n + Pi.single i 1) + c.2 (n - Pi.single i 1)) - c.1 n)

lemma basicStep_eq {d q : ℕ} [NeZero q] : basicStep (d := d) = F (q := q) (nbr d) idG := by
  funext c
  refine Prod.ext rfl (funext fun n => ?_)
  show _ = ((Rounded.S (nbr d) (fun m => ((c.2 m).val : ℤ)) n : ℤ) : ZMod q) - c.1 n
  rw [Rounded.S_nbr]
  simp [basicStep, Rounded.nsum]

lemma torBasic_eq {d q : ℕ} [NeZero q] (L : Fin d → ℕ) :
    torBasic L = Fq (q := q) (red L) (nbr d) idG := by
  funext c
  refine Prod.ext rfl (funext fun n => ?_)
  have h := Rounded.S_nbr (fun v => ((c.2 (n + red L v)).val : ℤ)) 0
  have h1 : ∑ v ∈ nbr d, ((c.2 (n + red L v)).val : ℤ) = ∑ i,
      (((c.2 (n + Pi.single i 1)).val : ℤ) + ((c.2 (n - Pi.single i 1)).val : ℤ)) := by
    refine Eq.trans ?_ (h.trans ?_)
    · unfold Rounded.S; simp only [zero_add]
    · unfold Rounded.nsum
      simp only [zero_add, zero_sub, map_neg, red_single, sub_eq_add_neg]
  show _ = ((∑ v ∈ nbr d, ((c.2 (n + red L v)).val : ℤ) : ℤ) : ZMod q) - c.1 n
  rw [h1]
  simp [torBasic]

/-- **The basic rule keeps no additive quantity (infinite net, `d ≥ 2`, any `q ≥ 1`, any window).**
Setting: values in `ZMod q` on `ℤ^d`, `d ≥ 2`; rule `x' = S x - x_before` in `ZMod q`, `S` the sum over
the `2d` nearest neighbours.
Statement: let `h n` be densities, one per cell and possibly different from cell to cell, with
values in an abelian group `A` without elements of order dividing `q` (e.g. real or complex
numbers); `h n` depends only on the values in `n + R`, `R` any finite window. If, for all pairs of
states differing at finitely many cells, the total change after one step is `κ` of the total change
before it (`κ` a fixed automorphism of `A`, e.g. the identity), then the total change is always zero.
What it does NOT state: nothing about `d = 1`, where it is false for `q ≥ 2`
(`one_dimension_gliders`); nothing about values in groups with
`q`-torsion, such as `ZMod q` itself, where a quadratic energy is kept; nothing about non-additive
quantities or ones conserved only on part of the states. -/
theorem basic_rule_no_conserved_quantity {d q : ℕ} (hd : 2 ≤ d) (hq : 1 ≤ q) {A : Type*}
    [AddCommGroup A] (htor : ∀ x : A, q • x = 0 → x = 0) (κ : A ≃+ A)
    (h : (Fin d → ℤ) → Cfg q (Fin d → ℤ) → A) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (basicStep c) (basicStep c') = κ (tot h c c')) :
    ∀ c c', FinDiff c c' → tot h c c' = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 2 := ⟨d - 2, by omega⟩
  have : NeZero q := ⟨by omega⟩
  rw [basicStep_eq] at hcons
  exact no_conserved_basic (V := Dg k) isNbr_dg side_dg κ htor h R hlocal hcons

/-- **The basic rule on a finite torus.** Same rule on a torus with sides `L i`, `d ≥ 2`, any
`q ≥ 1`. Densities with values in a field of characteristic zero (real or complex numbers), possibly
different from cell to cell, with a window `R` that is small compared with the torus: if the
coordinates of two cells of `R` along axis `i` differ by at most `w - 1`, then `L i ≥ 2 w + 3`. If `E = ∑ₙ hₙ` satisfies `E (F c) = k E c + b` for all
states `c`, with fixed `k ≠ 0` and `b`, then `E` has the same value on all states.
What it does NOT state: nothing about larger windows, `d = 1`, `ZMod q`-valued or non-additive
quantities, or ones conserved only on part of the states. -/
theorem torus_basic_rule {d q : ℕ} (hd : 2 ≤ d) (hq : 1 ≤ q)
    {K : Type*} [Field K] [CharZero K] (k : K) (hk : k ≠ 0) (b : K) (L : Fin d → ℕ)
    [∀ i, NeZero (L i)] (h : Tor L → Cfg q (Tor L) → K) (R : Finset (Fin d → ℤ))
    (hlocal : LocalOn (R.image (red L)) h)
    (hL : ∀ i, ∀ u ∈ R, ∀ v ∈ R, 2 * (u i - v i) + 4 < L i)
    (hcons : ∀ c, ∑ n, h n (torBasic L c) = k * ∑ n, h n c + b) :
    ∀ c c', ∑ n, h n c = ∑ n, h n c' := by
  have : NeZero q := ⟨by omega⟩
  have ht : ∀ c c', tot h c c' = ∑ n, h n c' - ∑ n, h n c := fun c c' => by
    unfold tot; rw [finsum_eq_sum_of_fintype, Finset.sum_sub_distrib]
  intro c c'
  refine (sub_eq_zero.1 ((ht c c').symm.trans ?_)).symm
  refine transfer (big_tor L R hL) (fun x => ?_) (mulE k hk) (N := nbr d) (G := idG) hlocal
    (fun c c' _ => ?_) (fun h' hl' hc' => ?_) c c' (Set.toFinite _)
  · choose y hy using fun i => ZMod.intCast_surjective (x i)
    exact ⟨y, funext hy⟩
  · rw [← torBasic_eq, ht, ht, hcons, hcons]
    show _ = k * _
    ring
  · rw [← basicStep_eq] at hc'
    exact basic_rule_no_conserved_quantity hd hq (fun x hx => by
      rw [nsmul_eq_mul, mul_eq_zero] at hx
      exact hx.resolve_left (Nat.cast_ne_zero.2 (by omega))) (mulE k hk) h' R hl' hc'

/-- **One dimension is different.** On a ring (torus with `d = 1`), `q ≥ 2`, the number of cells with
`y n ≠ p (n - 1)` is kept exactly by the basic rule and is not constant (gliders). Its window covers
two cells, so `2 ≤ d` can't be left out in `torus_basic_rule`. -/
theorem one_dimension_gliders {q : ℕ} (hq : 2 ≤ q) (L : Fin 1 → ℕ) [∀ i, NeZero (L i)] :
    ∃ h : Tor L → Cfg q (Tor L) → ℝ,
      LocalOn (({0, -Pi.single 0 1} : Finset (Fin 1 → ℤ)).image (red L)) h ∧
      (∀ c, ∑ n, h n (torBasic L c) = ∑ n, h n c) ∧ ∃ c c', ∑ n, h n c ≠ ∑ n, h n c' := by
  have : Fact (1 < q) := ⟨by omega⟩
  let h : Tor L → Cfg q (Tor L) → ℝ := fun n c => if c.2 n = c.1 (n - Pi.single 0 1) then 0 else 1
  refine ⟨h, fun n c c' hh => ?_, fun c => ?_, 0, (Pi.single 0 1, 0), ne_of_lt ?_⟩
  · have h0 := hh (red L 0) (Finset.mem_image_of_mem _ (by simp))
    have h1 := hh (red L (-Pi.single 0 1)) (Finset.mem_image_of_mem _ (by simp))
    rw [map_zero, add_zero] at h0
    rw [map_neg, red_single, ← sub_eq_add_neg] at h1
    show (if c.2 n = c.1 (n - Pi.single 0 1) then (0 : ℝ) else 1) = _
    rw [h0.2, h1.1]
  · have hs : ∀ n, h n (torBasic L c) = h (n + Pi.single 0 1) c := fun n => by
      show (if ∑ i : Fin 1, (c.2 (n + Pi.single i 1) + c.2 (n - Pi.single i 1)) - c.1 n
        = c.2 (n - Pi.single 0 1) then (0 : ℝ) else 1) =
        if c.2 (n + Pi.single 0 1) = c.1 (n + Pi.single 0 1 - Pi.single 0 1) then 0 else 1
      rw [add_sub_cancel_right, Finset.univ_unique, Finset.sum_singleton, Fin.default_eq_zero]
      refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
      · linear_combination h
      · linear_combination h
    rw [Finset.sum_congr rfl fun n _ => hs n]
    exact Equiv.sum_comp (Equiv.addRight (Pi.single 0 1)) fun n => h n c
  · have h0 : ∑ n, h n 0 = 0 := Finset.sum_eq_zero fun n _ => if_pos rfl
    rw [h0]
    refine Finset.sum_pos' (fun n _ => ?_) ⟨Pi.single 0 1, Finset.mem_univ _, ?_⟩
    · show (0 : ℝ) ≤ if _ then 0 else 1
      split_ifs <;> norm_num
    · show (0 : ℝ) < if (0 : ZMod q) = (Pi.single 0 1 : Tor L → ZMod q)
        (Pi.single 0 1 - Pi.single 0 1) then 0 else 1
      rw [sub_self, Pi.single_eq_same, if_neg zero_ne_one]; exact zero_lt_one

end RoundedMod

#print axioms RoundedMod.any_window_no_conserved_quantity
#print axioms RoundedMod.torus_any_window
#print axioms RoundedMod.rounded_rule_no_local_energy
#print axioms RoundedMod.basic_rule_no_conserved_quantity
#print axioms RoundedMod.torus_basic_rule
#print axioms RoundedMod.one_dimension_gliders
