import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic
/-! `slow`: Theorem 1 of MAIN for any growth L → L' > L (not only an integer factor per step).
    `reservoir`: a homogeneous bijection that doubles the lattice, with q values per visible cell (layer 0) and
    a stack of further cells of the same kind below every site.  So growth, homogeneity, fixed cell alphabet and reversibility are compatible. -/
namespace Opp2
abbrev Site := Fin 3 → ℤ
def shift {A : Type*} (v : Site) (x : Site → A) : Site → A := fun r => x (r + v)

theorem slow {A : Type*} [Fintype A] (two : 2 ≤ Fintype.card A) {L L' : ℕ} (hL : 1 ≤ L) (h : L < L')
    (f : (Site → A) → (Site → A)) (cov : ∀ v x, f (shift ((L:ℤ) • v) x) = shift ((L':ℤ) • v) (f x)) : ¬ Function.Bijective f := by
  classical
  rintro ⟨inj, sur⟩
  have p' : (0:ℤ) < L' := by omega
  have p : (0:ℤ) < L := by omega
  let red (n : ℕ) (hn : (0:ℤ) < n) (r : Site) : Fin 3 → Fin n := fun i =>
    ⟨(r i % n).toNat, by have := Int.emod_nonneg (r i) hn.ne'; have := Int.emod_lt_of_pos (r i) hn; omega⟩
  let y : ((Fin 3 → Fin L') → A) → Site → A := fun c r => c (red L' p' r)
  have per : ∀ c v, shift ((L':ℤ) • v) (y c) = y c := by
    intro c v; funext r; simp only [shift, y]; congr 1; funext i
    simp only [red, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Int.add_mul_emod_self_left]
  choose g hg using sur
  have perg : ∀ c v, shift ((L:ℤ) • v) (g (y c)) = g (y c) := fun c v => inj (by rw [cov, hg, per])
  let lift (n : ℕ) (d : Fin 3 → Fin n) : Site := fun i => (d i : ℤ)
  have det : ∀ c r, g (y c) r = g (y c) (lift L (red L p r)) := by
    intro c r
    have := congrFun (perg c (fun i => r i / L)) (lift L (red L p r))
    rw [← this]; simp only [shift]; congr 1; funext i
    have e := Int.emod_nonneg (r i) p.ne'
    have := Int.emod_add_mul_ediv (r i) L
    simp only [lift, red, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [Int.toNat_of_nonneg e]; exact this.symm
  have injy : Function.Injective fun (c : (Fin 3 → Fin L') → A) (d : Fin 3 → Fin L) => g (y c) (lift L d) := by
    intro c c' e
    have e1 : g (y c) = g (y c') := by funext r; rw [det, det c']; exact congrFun e _
    have e2 : y c = y c' := by rw [← hg (y c), ← hg (y c'), e1]
    funext d
    have := congrFun e2 (lift L' d)
    have rd : red L' p' (lift L' d) = d := by
      funext i; apply Fin.ext
      simp only [red, lift]
      have : ((d i : ℕ) : ℤ) % L' = (d i : ℕ) := Int.emod_eq_of_lt (by omega) (by have := (d i).2; omega)
      rw [this]; simp
    simpa only [y, rd] using this
  have c := Fintype.card_le_of_injective _ injy
  simp only [Fintype.card_fun, Fintype.card_fin] at c
  exact absurd c (not_le.2 (Nat.pow_lt_pow_right (by omega) (Nat.pow_lt_pow_left h (by norm_num))))

/-- cells: a site and a depth.  New cell (2r+e, m) takes the value of the old cell (r, 8m + number of e). -/
def cells : Site × ℕ ≃ Site × ℕ :=
  calc Site × ℕ ≃ (Fin 3 → ℤ × Fin 2) × ℕ := (Equiv.piCongrRight fun _ => Int.divModEquiv 2).prodCongr (Equiv.refl _)
    _ ≃ (Site × (Fin 3 → Fin 2)) × ℕ := (Equiv.arrowProdEquivProdArrow _ _ _).prodCongr (Equiv.refl _)
    _ ≃ (Site × Fin (2^3)) × ℕ := ((Equiv.refl _).prodCongr finFunctionFinEquiv).prodCongr (Equiv.refl _)
    _ ≃ Site × (ℕ × Fin (2^3)) := (Equiv.prodAssoc _ _ _).trans ((Equiv.refl _).prodCongr (Equiv.prodComm _ _))
    _ ≃ Site × ℕ := (Equiv.refl _).prodCongr (Nat.divModEquiv (2^3)).symm

theorem cells_cov (r v : Site) (m : ℕ) : cells (r + (2:ℤ) • v, m) = ((cells (r, m)).1 + v, (cells (r, m)).2) := by
  have h : ∀ i, Int.divModEquiv 2 ((r + (2:ℤ) • v) i) = ((Int.divModEquiv 2 (r i)).1 + v i, (Int.divModEquiv 2 (r i)).2) := by
    intro i
    simp only [Int.divModEquiv, Equiv.coe_fn_mk, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    refine Prod.ext (by push_cast; omega) ?_
    apply Fin.ext
    simp only [Fin.val_ofNat, Int.natMod]
    push_cast; rw [Int.add_mul_emod_self_left]
  have hp : (Equiv.piCongrRight fun _ : Fin 3 => Int.divModEquiv 2) (r + (2:ℤ) • v) =
      fun i => ((Int.divModEquiv 2 (r i)).1 + v i, (Int.divModEquiv 2 (r i)).2) := funext h
  simp only [cells, Trans.trans, Equiv.trans_apply, Equiv.prodCongr_apply, Prod.map, hp]
  rfl

theorem reservoir (A : Type*) : ∃ f : (Site → ℕ → A) → (Site → ℕ → A), Function.Bijective f ∧
    ∀ v x, f (shift v x) = shift ((2:ℤ) • v) (f x) := by
  refine ⟨fun x r m => x (cells (r, m)).1 (cells (r, m)).2, ⟨fun x y h => ?_, fun y => ?_⟩, fun v x => ?_⟩
  · funext r m
    have := congrFun (congrFun h (cells.symm (r, m)).1) (cells.symm (r, m)).2
    simpa using this
  · refine ⟨fun r m => y (cells.symm (r, m)).1 (cells.symm (r, m)).2, ?_⟩
    funext r m; simp
  · funext r m; simp only [shift, cells_cov]
end Opp2
#print axioms Opp2.slow
#print axioms Opp2.reservoir
