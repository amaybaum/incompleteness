import Theorem1AnyWindow

/-!
# The basic rule: factor `1`, values mod `q`

Rule: `x' = S x - x_before` in `ZMod q`, `S` the sum over the `2d` nearest neighbours; no rounding.
In dimension `d ≥ 2`, for every `q ≥ 1` and every finite window, there is no conserved additive
quantity with values in a group without `q`-torsion.  The second forward neighbour is essential:
for `d = 1`, `q ≥ 2` the statement is false (`one_dimension_gliders`).
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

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

/-- **OI's basic rule** mod `q` on `ℤ^d`: `(p, y) ↦ (y, S y - p)`, `S y` the sum in `ZMod q` over the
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
different from cell to cell, with a window `R` that is small compared with the torus: if it covers
`w` cells along axis `i`, then `L i ≥ 2 w + 3`. If `E = ∑ₙ hₙ` satisfies `E (F c) = k E c + b` for all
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

#print axioms RoundedMod.one_dimension_gliders
#print axioms RoundedMod.basic_rule_no_conserved_quantity
#print axioms RoundedMod.torus_basic_rule
