import QMR.States
import R3.Notes

/-! # Three conditions instead of six -/
namespace QMR
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

/-- a reading that is certain at `w` and impossible at the opposite state is even at right angles -/
theorem even_at_right_angles {X : W.Exact} {n : ℕ} (C : Coord X n) {φ : W.V →ₗ[ℝ] ℝ}
    (hφ : ∀ x ∈ W.K, φ x ≤ 1) {w y : W.V} (hw : W.Sharp w) (hy : W.Sharp y)
    (h1 : φ w = 1) (h0 : φ (X.opp w) = 0) (hp : inner ℝ (C.vec y) (C.vec w) = (0 : ℝ)) :
    φ y = 1 / 2 := by
  have hc : φ X.c = 1 / 2 := by
    rw [map_sub, map_smul, h1, smul_eq_mul] at h0; linarith
  set δ := φ y - 1 / 2 with hδ
  set q := Real.sqrt (1 + (2 * δ) ^ 2) with hq
  have hq2 : q ^ 2 = 1 + (2 * δ) ^ 2 := Real.sq_sqrt (by positivity)
  have hq0 : 0 < q := Real.sqrt_pos.2 (by positivity)
  have nw := C.norm_sharp hw
  have ny := C.norm_sharp hy
  let z := X.c + q⁻¹ • ((w - X.c) + (2 * δ) • (y - X.c))
  have hz : z ∈ W.K := by
    rw [C.mem_K]
    constructor
    · simp [z, W.Ω_unit hw.1, W.Ω_unit hy.1, X.u_c]
    · have e : C.vec z = q⁻¹ • (C.vec w + (2 * δ) • C.vec y) := by simp [z]
      have h2 : ‖C.vec w + (2 * δ) • C.vec y‖ ^ 2 = q ^ 2 := by
        rw [← real_inner_self_eq_norm_sq, inner_add_left, inner_add_right, inner_add_right,
          real_inner_smul_left, real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
          real_inner_comm (C.vec y) (C.vec w), hp, real_inner_self_eq_norm_sq,
          real_inner_self_eq_norm_sq, nw, ny, hq2]
        ring
      have h3 : ‖C.vec w + (2 * δ) • C.vec y‖ = q :=
        (sq_eq_sq₀ (norm_nonneg _) hq0.le).1 h2
      rw [e, norm_smul, h3, norm_inv, Real.norm_of_nonneg hq0.le, inv_mul_cancel₀ hq0.ne']
  have h4 := hφ z hz
  have e : φ z = 1 / 2 + q⁻¹ * (1 / 2 + 2 * δ * δ) := by
    simp only [z, map_add, map_smul, map_sub, hc, h1, smul_eq_mul]
    rw [hδ]; ring
  rw [e] at h4
  have h5 : q⁻¹ * (1 / 2 + 2 * δ * δ) ≤ 1 / 2 := by linarith
  have h6 : 1 / 2 + 2 * δ * δ ≤ 1 / 2 * q := by
    rw [inv_mul_le_iff₀ hq0] at h5; linarith
  have h7 : (1 / 2 + 2 * δ * δ) ^ 2 ≤ (1 / 2 * q) ^ 2 :=
    pow_le_pow_left₀ (by nlinarith [mul_self_nonneg δ]) h6 2
  have h8 : δ = 0 := by nlinarith [sq_nonneg δ, sq_nonneg (δ ^ 2)]
  linarith

section
variable (Q : W.Full)

/-- with exact questions a sum of two parts that gives a sharp state has both parts along it -/
theorem along {X : W.Exact} {a : W.V} (ha : W.Sharp a) {p q : ℝ} {y z : W.V} (hp : 0 ≤ p)
    (hq : 0 ≤ q) (hy : y ∈ W.K) (hz : z ∈ W.K) (h : p • y + q • z = a) : p • y = p • a :=
  E.split (E.noFlat_of_question (X.e a) (X.yes ha) (X.yes_only ha)) hp hq hy hz ha.1 h

/-- one half of the lemma below -/
theorem half_way {X : W.Exact} {n : ℕ} (C : Coord X n) {L : W.P ≃ₗ[ℝ] W.P}
    (hL : ∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) {w y : W.V} (hw : W.Sharp w) (hy : W.Sharp y)
    (hp : inner ℝ (C.vec y) (C.vec w) = (0 : ℝ))
    {x x1 x0 : W.V} (hx : x ∈ W.K) (L1 : L (W.prod x w) = W.prod x1 w)
    (L2 : L (W.prod x (X.opp w)) = W.prod x0 (X.opp w))
    (r : W.Read W.cell) (r1 : W.val r x1 = 1) (r0 : W.val r x0 = 0) :
    W.condL r (L (W.prod x y)) = (1 / 2 : ℝ) • w := by
  let A : W.V →ₗ[ℝ] W.V := W.condL r ∘ₗ L.toLinearMap ∘ₗ W.prod x
  have A1 : A w = w := by
    change W.condL r (L (W.prod x w)) = w
    rw [L1, W.condL_prod, r1, one_smul]
  have A0 : A (X.opp w) = 0 := by
    change W.condL r (L (W.prod x (X.opp w))) = 0
    rw [L2, W.condL_prod, r0, zero_smul]
  have hA : ∀ s ∈ W.K, A s = W.u _ (A s) • w := by
    intro s hs
    obtain ⟨p, hp, s1, hs1, e1⟩ := W.condL_mem r ((hL _).2 (W.prod_mem hx hs))
    obtain ⟨q, hq, s2, hs2, e2⟩ := W.condL_mem r ((hL _).2 (W.prod_mem hx (Exact.opp_mem (X := X) hs)))
    have e1' : A s = p • s1 := e1
    have e2' : A (X.opp s) = q • s2 := e2
    have h : p • s1 + q • s2 = w := by
      rw [← e1', ← e2', ← map_add, ← A1]
      have : s + X.opp s = w + X.opp w := by simp only [Exact.opp]; abel
      rw [this, map_add, A0, add_zero]
    have h2 := along (X := X) hw hp hq hs1 hs2 h
    rw [e1', h2, map_smul, W.Ω_unit hw.1, smul_eq_mul, mul_one]
  have h3 := even_at_right_angles C (φ := W.u _ ∘ₗ A) (w := w) (y := y) (fun s hs => by
      change W.u _ (W.condL r (L (W.prod x s))) ≤ 1
      have h1 := W.val_nonneg (W.one W.cell) (x := W.condL (W.one _) (L (W.prod x s)))
        (W.condL_one_mem ((hL _).2 (W.prod_mem hx hs)))
      obtain ⟨p, hp, s1, hs1, e1⟩ := W.condL_mem (W.compl r) ((hL _).2 (W.prod_mem hx hs))
      have h2 := congrArg (W.u _) e1
      rw [W.condL_compl, map_sub, map_smul, W.Ω_unit hs1,
        W.Ω_unit (W.condL_one_mem ((hL _).2 (W.prod_mem hx hs))), smul_eq_mul] at h2
      linarith) hw hy (by simp [A1, W.Ω_unit hw.1]) (by simp only [LinearMap.comp_apply, A0, map_zero]) hp
  have h4 := hA y hy.1
  change A y = _
  rw [h4]; congr 1

include Q in
/-- **No contact reverses a cell in every direction.** With notes that find everything, no law can
leave a cell alone for one recorder state and carry EVERY state to its opposite for the other. -/
theorem no_full_reversal {n : ℕ} (C : Coord Q.X n) {L : W.P ≃ₗ[ℝ] W.P}
    (hL : ∀ x, L x ∈ W.Ω _ ↔ x ∈ W.Ω _) {w y : W.V} (hw : W.Sharp w) (hy : W.Sharp y)
    (hp : inner ℝ (C.vec y) (C.vec w) = (0 : ℝ))
    (L1 : ∀ x ∈ W.K, L (W.prod x w) = W.prod x w)
    (L2 : ∀ x ∈ W.K, L (W.prod x (Q.X.opp w)) = W.prod (Q.X.opp x) (Q.X.opp w)) : False := by
  have hU := Q.unlinked
  -- for every sharp `x`, what the question of `x` leaves for the partner doesn't depend on `y`
  have key : ∀ y, W.Sharp y → inner ℝ (C.vec y) (C.vec w) = (0 : ℝ) → ∀ x, W.Sharp x →
      W.condL (Q.X.e x) (L (W.prod Q.X.c y)) = (1 / 2 : ℝ) • Q.X.c := by
    intro y hy hp x hx
    have hx' := Q.X.opp_sharp hx
    have h1 := half_way C hL hw hy hp hx.1 (L1 x hx.1) (L2 x hx.1) (Q.X.e x) (Q.X.yes hx) (Q.X.no hx)
    have oo : ∀ x, Q.X.opp (Q.X.opp x) = x := Exact.opp_opp (X := Q.X)
    have hopp : W.condL (Q.X.e x) (L (W.prod (Q.X.opp x) y)) = (1 / 2 : ℝ) • Q.X.opp w := by
      refine half_way (X := Q.X) C hL (w := Q.X.opp w) (y := y) (x := Q.X.opp x) (x1 := x)
        (x0 := Q.X.opp x) (Q.X.opp_sharp hw) hy
        (by rw [C.vec_opp, inner_neg_right, hp, neg_zero]) hx'.1 ?_ ?_ _ (Q.X.yes hx) (Q.X.no hx)
      · rw [L2 _ hx'.1, oo]
      · rw [oo, L1 _ hx'.1]
    have hc : Q.X.c = (1 / 2 : ℝ) • x + (1 / 2 : ℝ) • Q.X.opp x := by simp only [Exact.opp]; module
    conv_lhs => rw [hc]
    rw [map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      map_add, map_smul, map_smul, map_add, map_smul, map_smul, h1, hopp]
    simp only [Exact.opp]; module
  have hy' := Q.X.opp_sharp hy
  have k1 := key y hy hp
  have k2 := key _ hy' (by rw [C.vec_opp, inner_neg_left, hp, neg_zero])
  have sep : ∀ v : W.V, (∀ x, W.Sharp x → W.val (Q.X.e x) v = 0) → v = 0 := by
    intro v hv
    have h1 : ∀ x, W.Sharp x → W.u _ v + inner ℝ (C.vec v) (C.vec x) = 0 := fun x hx => by
      have := hv x hx; rw [C.val_e (Q.G hx) hx hU] at this; linarith
    have hu : W.u _ v = 0 := by
      have a1 := h1 w hw
      have a2 := h1 _ (Q.X.opp_sharp hw)
      rw [C.vec_opp, inner_neg_right] at a2; linarith
    refine C.ext (by rw [hu, map_zero]) ?_
    rw [map_zero]
    by_contra h0
    have hn : ‖C.vec v‖ ≠ 0 := norm_ne_zero_iff.2 h0
    have h2 := h1 _ (C.sharp_pt (v := ‖C.vec v‖⁻¹ • C.vec v) (by rw [norm_smul]; simp [hn]))
    rw [hu, C.vec_pt, real_inner_smul_right, real_inner_self_eq_norm_sq, zero_add] at h2
    have : ‖C.vec v‖⁻¹ * ‖C.vec v‖ ^ 2 = ‖C.vec v‖ := by field_simp
    exact hn (this ▸ h2)
  have h5 : L (W.prod Q.X.c y) = L (W.prod Q.X.c (Q.X.opp y)) := by
    refine Q.seen _ _ _ _ fun e r _ _ => ?_
    rw [W.val_joint, W.val_joint]
    congr 1
    rw [← sub_eq_zero, ← map_sub]
    refine sep _ fun x hx => ?_
    rw [← W.val_joint', map_sub, k1 x hx, k2 x hx, sub_self, map_zero]
  have h6 := congrArg (W.condL (W.one W.cell)) (L.injective h5)
  rw [W.condL_prod, W.condL_prod, W.val_one, Q.X.u_c, one_smul, one_smul] at h6
  have h7 := Q.X.no hy
  rw [show (2 : ℝ) • Q.X.c - y = Q.X.opp y from rfl, ← h6, Q.X.yes hy] at h7
  exact one_ne_zero h7
end

section
variable (Q : W.Full)

include Q in
/-- **Not two numbers.** -/
theorem not_two : finrank ℝ W.V0 ≠ 2 := by
  intro h2
  have hU := Q.unlinked
  obtain ⟨C⟩ := exists_coord Q.X (fun ha => Q.G ha) hU
  rw [h2] at C
  let s : ℝ := Real.sqrt 2 / 2
  have hs : s * s = 1 / 2 := by
    have := Real.mul_self_sqrt (show (0:ℝ) ≤ 2 by norm_num)
    simp only [s]; nlinarith
  let α : EuclideanSpace ℝ (Fin 2) := !₂[1, 0]
  let β : EuclideanSpace ℝ (Fin 2) := !₂[s, s]
  have hα : ‖α‖ = 1 := by simp [α, EuclideanSpace.norm_eq]
  have hβ : ‖β‖ = 1 := by
    rw [EuclideanSpace.norm_eq, Real.sqrt_eq_one]
    simp [β, sq]; linarith
  have ha := C.sharp_pt hα
  have hb := C.sharp_pt hβ
  obtain ⟨L, hL, L1, L2, -⟩ := N3.exists_controlled Q C ha hb
  have hw : W.Sharp (Q.G ha).w := (Q.G ha).w_sharp
  set w := (Q.G ha).w
  have ta : ∀ x, C.vec ((Q.G ha).turn x) = !₂[C.vec x 0, -C.vec x 1] := fun x => by
    rw [C.vec_turn _ ha hU, C.vec_pt]
    ext i; fin_cases i <;> (simp [α, PiLp.inner_apply]; try ring)
  have tb : ∀ x, C.vec ((Q.G hb).turn x) = !₂[C.vec x 1, C.vec x 0] := fun x => by
    rw [C.vec_turn _ hb hU, C.vec_pt]
    ext i; fin_cases i <;> simp [β, PiLp.inner_apply] <;> linear_combination (2 * (C.vec x 0 + C.vec x 1)) * hs
  have hR : ∀ x ∈ W.K, (Q.G hb).turn ((Q.G ha).turn ((Q.G hb).turn ((Q.G ha).turn x))) = Q.X.opp x := by
    intro x hx
    refine C.ext ?_ ?_
    · rw [Coord.u_turn _ hb hU, Coord.u_turn _ ha hU, Coord.u_turn _ hb hU, Coord.u_turn _ ha hU]
      simp [W.Ω_unit hx, Q.X.u_c]; norm_num
    · rw [tb, ta, tb, ta, C.vec_opp]
      ext i; fin_cases i <;> simp
  have nw := C.norm_sharp hw
  let v : EuclideanSpace ℝ (Fin 2) := !₂[-C.vec w 1, C.vec w 0]
  have hv : ‖v‖ = 1 := by
    rw [EuclideanSpace.norm_eq] at nw ⊢
    rw [← nw]; congr 1; simp [v]; ring
  exact no_full_reversal Q C hL hw (C.sharp_pt hv)
    (by rw [C.vec_pt]; simp [v, PiLp.inner_apply]; ring)
    (fun x _ => L1 x) (fun x hx => by rw [L2, hR x hx])

include Q in
theorem three : finrank ℝ W.V0 = 3 := by
  obtain ⟨C⟩ := exists_coord Q.X (fun ha => Q.G ha) Q.unlinked
  have h1 := N3.dim_le_three Q C
  have h2 := two_le Q.X (fun ha => Q.G ha) Q.unlinked
  have h3 := not_two Q
  omega

/-- **Principles 4 and 6 are conclusions.** -/
theorem Full.six : ∃ P : W.Principles, P.X = Q.X := by
  have hU := Q.unlinked
  obtain ⟨C⟩ := exists_coord Q.X (fun ha => Q.G ha) hU
  rw [three Q] at C
  let α : EuclideanSpace ℝ (Fin 3) := !₂[1, 0, 0]
  have hα : ‖α‖ = 1 := by simp [α, EuclideanSpace.norm_eq, Fin.sum_univ_three]
  have ha := C.sharp_pt hα
  let M : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] EuclideanSpace ℝ (Fin 3) :=
    { toFun := fun v => !₂[v 0, -v 2, v 1]
      map_add' := fun x y => by ext i; fin_cases i <;> simp <;> ring
      map_smul' := fun r x => by ext i; fin_cases i <;> simp }
  let L : Module.End ℝ W.V :=
    { toFun := fun x => C.pt (W.u _ x) (M (C.vec x))
      map_add' := fun x y => C.ext (by simp) (by simp)
      map_smul' := fun r x => C.ext (by simp) (by simp) }
  have hLa : ∀ x, L x = C.pt (W.u _ x) (M (C.vec x)) := fun _ => rfl
  refine ⟨⟨Q.X, Q.G, hU, E.covert_of_LT (fun R x y h => Q.seen _ _ x y fun e r _ hr => by
    rw [W.val_joint, W.val_joint, h r hr]) Q.G, _, ha, L, fun x hx => ?_, ?_⟩, rfl⟩
  · rw [C.mem_K] at hx ⊢
    rw [hLa, C.u_pt, C.vec_pt]
    refine ⟨hx.1, le_of_eq_of_le ?_ hx.2⟩
    rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
    congr 1; simp [M, Fin.sum_univ_three]; ring
  · refine LinearMap.ext fun x => C.ext ?_ ?_
    · rw [Coord.u_turn _ ha hU, Module.End.mul_apply, hLa, hLa]; simp
    · rw [C.vec_turn _ ha hU, Module.End.mul_apply, hLa, hLa]
      ext i; fin_cases i <;> simp [M, α, PiLp.inner_apply, Fin.sum_univ_three] <;> ring
end

/-- **Three conditions give `n` quantum bits.** Principle 1 (exact questions); notes on single cells
find everything; and for every sharp question a contact that leaves its statistics alone, records it
perfectly from ONE sharp start and can be undone, also when linked (principle 5 is part of
`Contact`). That no link hides, that nothing is covert, that a recorder can stay blank and that a
half turn is something done twice are conclusions. -/
theorem three_conditions (X : W.Exact) (N : W.Notes) (G : ∀ {a}, W.Sharp a → Nonempty (Plain X a))
    (Z : W.Regroup) :
    ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
      (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
      (∀ n, Function.Injective (ρ n)) ∧
      (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
      (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
        (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
      (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
      ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a := by
  obtain ⟨P, rfl⟩ := Full.six ⟨X, fun ha => (G ha).some.record N ha, N.unlinked X, N⟩
  exact six_principles P Z

end World
end QMR
#print axioms QMR.World.three_conditions

open QMR QMR.World
#print QMR.World.Regroup
#print QMR.World.jr
#print QMR.World.ten
-- hostile check: `Notes` empties every system that has no local reading but `one`
example (W : World) (N : W.Notes) (s : W.Sys) (hs : ∀ e : W.Read s, W.Local e → e = W.one s)
    {x y : W.E s} (hx : x ∈ W.Ω s) (hy : y ∈ W.Ω s) : x = y := by
  obtain ⟨k, hk⟩ := W.Ω_nonempty W.cell
  have h : W.prod x k = W.prod y k := N _ _ _ _ fun e r he _ => by
    rw [hs e he, W.val_joint, W.val_joint, W.condR_prod, W.condR_prod, map_smul, map_smul,
      W.val_one, W.Ω_unit hx, W.Ω_unit hy]
  have h2 := congrArg (W.condR (W.one _)) h
  simpa [W.condR_prod, W.val_one, W.Ω_unit hk] using h2
