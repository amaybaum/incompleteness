import OIBridge.CellsThree
import OIBridge.CellsChain
import OIBridge.CellsFlat
import OIBridge.CellsLists

/-! # Two plainer facts in place of principles 4 and 6

* `PureSeen`: two different *fully known* (extreme) states of a group differ in single-cell readings.
* `NoReversal`: no sequence of half turns turns every state of a cell into its opposite.

With principles 1, 2 (blank start included), 3 and 5 they give principle 4 (`covert_of_pure`) and an odd
number of parameters (`odd_of_noReversal`), so single-cell readings are enough for all states of a
group of cells (`notes_of_facts`), and the cells are quantum bits (`two_facts`). Neither fact is derived
here. Real quantum bits meet the first and not the second. -/

namespace OIBridge.Cells
namespace World
open Module Matrix
open scoped ComplexOrder
variable {W : World}

/-- **Fully known states differ in single cells.** Two different extreme states of two groups together
never agree in all pairs of readings made of one-cell readings. -/
def PureSeen (W : World) : Prop :=
  ∀ (s t : W.Sys), ∀ x ∈ (W.Ω (W.comp s t)).extremePoints ℝ, ∀ y ∈ (W.Ω (W.comp s t)).extremePoints ℝ,
    (∀ (e : W.Read s) (r : W.Read t), W.Local e → W.Local r →
      W.val (W.joint e r) x = W.val (W.joint e r) y) → x = y

/-- a symmetry of the body: both directions send states to states -/
def Sy {s : W.Sys} (f : Module.End ℝ (W.E s)) : Prop :=
  ∃ g : Module.End ℝ (W.E s), f * g = 1 ∧ g * f = 1 ∧ (∀ x ∈ W.Ω s, f x ∈ W.Ω s) ∧ ∀ x ∈ W.Ω s, g x ∈ W.Ω s

theorem Sy.one {s : W.Sys} : Sy (1 : Module.End ℝ (W.E s)) :=
  ⟨1, one_mul 1, one_mul 1, fun _ h => h, fun _ h => h⟩
theorem Sy.mul {s : W.Sys} {f f' : Module.End ℝ (W.E s)} : Sy f → Sy f' → Sy (f * f') := by
  rintro ⟨g, a, b, c, d⟩ ⟨g', a', b', c', d'⟩
  refine ⟨g' * g, ?_, ?_, fun x h => c _ (c' x h), fun x h => d' _ (d x h)⟩
  · rw [mul_assoc, ← mul_assoc f', a', one_mul, a]
  · rw [mul_assoc, ← mul_assoc g, b, one_mul, b']
theorem Sy.extreme {s : W.Sys} {f : Module.End ℝ (W.E s)} (hf : Sy f) {x} (hx : x ∈ (W.Ω s).extremePoints ℝ) :
    f x ∈ (W.Ω s).extremePoints ℝ := by
  obtain ⟨g, a, b, c, d⟩ := hf
  let F : W.E s ≃ₗ[ℝ] W.E s := LinearEquiv.ofLinearMap f g a b
  have e : F '' W.Ω s = W.Ω s := by
    refine Set.Subset.antisymm (by rintro _ ⟨x, hx, rfl⟩; exact c x hx) fun x hx => ⟨g x, d x hx, ?_⟩
    exact LinearMap.congr_fun a x
  have h := image_extremePoints F (W.Ω s)
  rw [e] at h
  exact h ▸ ⟨x, hx, rfl⟩

/-- the opposite blank start is blank too -/
noncomputable def Record.flip {X : W.Exact} {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked) :
    Record X a := { G with
      w := X.opp G.w
      w_sharp := X.opp_sharp G.w_sharp
      none := (G.opp_w_a ha hU).trans (G.opp_w_b ha hU).symm }

theorem sy_turnR {X : W.Exact} {a : W.V} (G : Record X a) (ha : W.Sharp a) (hU : W.Unlinked) (R : W.Sys) :
    Sy (G.turnR R) := by
  let G' := G.flip ha hU
  have a1 : G.fwdR R G.w * G.bwdR R G.z = 1 := LinearMap.ext fun h => G.fwdR_bwdR ha hU h
  have a2 : G.fwdR R (X.opp G.w) * G.bwdR R G'.z = 1 := LinearMap.ext fun h => G'.fwdR_bwdR ha hU h
  have s1 : Sy (G.bwdR R G.z) := ⟨_, mul_eq_one_comm.1 a1, a1,
    fun h hh => W.condR_one_mem (G.inv.after_mem (G.z_sharp ha hU).1 hh),
    fun h hh => W.condR_one_mem (G.toContact.after_mem G.w_sharp.1 hh)⟩
  have s2 : Sy (G.fwdR R (X.opp G.w)) := ⟨_, a2, mul_eq_one_comm.1 a2,
    fun h hh => W.condR_one_mem (G.toContact.after_mem (X.opp_sharp G.w_sharp).1 hh),
    fun h hh => W.condR_one_mem (G.inv.after_mem (G'.z_sharp ha hU).1 hh)⟩
  exact s2.mul s1

/-- **Principle 4 follows** from principles 1, 2, 3, 5 when fully known states differ in single cells. -/
theorem covert_of_pure (D : W.PureSeen) {X : W.Exact} (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (L : List {a // W.Sharp a}) (h : (L.map fun a => (G a.2).turn).prod = 1) (R) :
    (L.map fun a => (G a.2).turnR R).prod = 1 := by
  have key : ∀ (L : List {a // W.Sharp a}) (r : W.Read R), W.Local r → ∀ x,
      W.condR r ((L.map fun a => (G a.2).turnR R).prod x) =
        (L.map fun a => (G a.2).turn).prod (W.condR r x) := by
    intro L r hr
    induction L with
    | nil => intro x; simp
    | cons a L ih => intro x; simp only [List.map_cons, List.prod_cons, Module.End.mul_apply,
        Record.turnR_cond _ _ hr, ih]
  have sy : ∀ L : List {a // W.Sharp a}, Sy (L.map fun a => (G a.2).turnR R).prod := by
    intro L
    induction L with
    | nil => simpa using Sy.one
    | cons a L ih => simpa using (sy_turnR (G a.2) a.2 hU R).mul ih
  set S := (L.map fun a => (G a.2).turnR R).prod with hS
  have ex : ∀ x ∈ (W.Ω (W.comp W.cell R)).extremePoints ℝ, S x = x := fun x hx =>
    D _ _ _ ((sy L).extreme hx) _ hx fun e r _ hr => by rw [W.val_joint, W.val_joint, key L r hr, h]; rfl
  -- states where `S` and `1` agree: closed convex, contains the extreme points
  refine ext_states fun x hx => ?_
  have hc : IsClosed {x | S x = x} := isClosed_eq S.continuous_of_finiteDimensional continuous_id
  have hv : Convex ℝ {x | S x = x} := fun x hx y hy s t _ _ _ => by
    simp only [Set.mem_ofPred_eq] at hx hy ⊢; rw [map_add, map_smul, map_smul, hx, hy]
  have hk := closure_convexHull_extremePoints (W.Ω_compact (W.comp W.cell R)) (W.Ω_convex _)
  exact closure_minimal (convexHull_min ex hv) hc (hk.symm.subset hx)

section
variable (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a) (hU : W.Unlinked)
include hU in
/-- Half turns about `m` perpendicular axes, one after the other, multiply every direction of a free
cell by `(-1)^(m+1)`. -/
theorem round : ∃ L : List {a // W.Sharp a}, L.length = finrank ℝ W.V0 ∧ ∀ x,
    (L.map fun a => (G a.2).turn).prod x =
      W.u _ x • X.c + ((-1 : ℝ) ^ (finrank ℝ W.V0 + 1)) • (X.dir x : W.V) := by
  obtain ⟨d, hd, Ψ, hB, hiso⟩ : ∃ d, d = finrank ℝ W.V0 ∧ ∃ Ψ : W.V0 ≃ₗ[ℝ] EuclideanSpace ℝ (Fin d),
      X.B = {x | ‖Ψ x‖ ≤ 1} ∧
      ∀ T : W.V0 ≃ₗ[ℝ] W.V0, T '' X.B = X.B → ∀ x, ‖Ψ (T x)‖ = ‖Ψ x‖ :=
    ⟨_, rfl, cell_ball X (fun ha => G ha) hU⟩
  let b : Fin d → W.V0 := fun i => Ψ.symm (EuclideanSpace.single i 1)
  have hb : ∀ i, Ψ (b i) = EuclideanSpace.single i 1 := fun i => by simp [b]
  have hn : ∀ i, ‖Ψ (b i)‖ = 1 := fun i => by rw [hb]; simp
  have hs : ∀ i, W.Sharp (X.c + (b i : W.V)) := fun i => sharp_of_norm X Ψ hB (hn i)
  let p : Fin d → {a // W.Sharp a} := fun i => ⟨_, hs i⟩
  have onb : ∀ i j, (G (hs i)).turn (b j : W.V) = (if i = j then (1 : ℝ) else -1) • (b j : W.V) := by
    intro i j
    rw [turn_coord X hU Ψ hiso (hn i) (hs i), hb, hb]
    by_cases hij : i = j
    · subst hij; simp only [EuclideanSpace.inner_single_left, if_true]; simp; module
    · simp [hij, Ne.symm hij, EuclideanSpace.inner_single_left]
  have listc : ∀ l : List (Fin d), ((l.map p).map fun a => (G a.2).turn).prod X.c = X.c := by
    intro l
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply] at ih ⊢
      rw [ih]; exact (G (hs i)).turn_c (hs i) hU
  have listb : ∀ (l : List (Fin d)) j, ((l.map p).map fun a => (G a.2).turn).prod (b j : W.V) =
      (l.map fun i => if i = j then (1 : ℝ) else -1).prod • (b j : W.V) := by
    intro l j
    induction l with
    | nil => simp
    | cons i l ih =>
      simp only [List.map_cons, List.prod_cons, Module.End.mul_apply] at ih ⊢
      rw [ih, map_smul]
      have := onb i j
      change _ • (G (hs i)).turn (b j : W.V) = _
      rw [this, smul_smul, mul_comm]
  have sign : ∀ j : Fin d, ((List.finRange d).map fun i => if i = j then (1 : ℝ) else -1).prod = (-1) ^ (d + 1) := by
    intro j
    rw [← Fin.prod_univ_def]
    have h1 : (∏ i : Fin d, if i = j then (1 : ℝ) else -1) * (∏ i : Fin d, if i = j then (-1 : ℝ) else 1) =
        (-1) ^ d := by
      rw [← Finset.prod_mul_distrib, ← Fin.prod_const]
      refine Finset.prod_congr rfl fun i _ => ?_
      split_ifs <;> norm_num
    rw [Finset.prod_ite_eq'] at h1
    simp at h1; rw [pow_succ, ← h1]; ring
  refine ⟨(List.finRange d).map p, by simpa using hd, ?_⟩
  set T := (((List.finRange d).map p).map fun a => (G a.2).turn).prod with hT
  have hbasis : ∀ v : W.V0, T (v : W.V) = ((-1 : ℝ) ^ (d + 1)) • (v : W.V) := by
    have : T ∘ₗ W.V0.subtype ∘ₗ Ψ.symm.toLinearMap =
        ((-1 : ℝ) ^ (d + 1)) • (W.V0.subtype ∘ₗ Ψ.symm.toLinearMap) := by
      refine (EuclideanSpace.basisFun (Fin d) ℝ).toBasis.ext fun j => ?_
      have h1 := listb (List.finRange d) j
      rw [sign j] at h1
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, OrthonormalBasis.coe_toBasis,
        EuclideanSpace.basisFun_apply]
      exact h1
    intro v
    have h1 := LinearMap.congr_fun this (Ψ v)
    simpa using h1
  intro x
  have hx : x = W.u _ x • X.c + (X.dir x : W.V) := by rw [X.dir_coe]; abel
  conv_lhs => rw [hx]
  rw [map_add, map_smul, hbasis, listc, ← hd]

/-- **Nothing reverses every state.** No sequence of half turns turns every state of a free cell into
its opposite. -/
def NoReversal : Prop := ∀ L : List {a // W.Sharp a},
  ¬ ∀ x ∈ W.K, (L.map fun a => (G a.2).turn).prod x = X.opp x

include hU in
/-- then a cell has an odd number of parameters -/
theorem odd_of_noReversal (hR : NoReversal X G) : Odd (finrank ℝ W.V0) := by
  by_contra h
  rw [Nat.not_odd_iff_even] at h
  obtain ⟨L, -, hL⟩ := round X G hU
  refine hR L fun x hx => ?_
  rw [hL, h.add_one.neg_one_pow, X.dir_coe, W.Ω_unit hx]
  simp only [Exact.opp]; module

include hU in
/-- on hidden numbers each half turn is `-1` -/
theorem list_hidden {R : W.Sys} (hsep : ∀ y : W.E R, (∀ r, W.Local r → W.val r y = 0) → y = 0)
    {h : W.E (W.comp W.cell R)} (hh : ∀ r, W.Local r → W.condR r h = 0) :
    ∀ L : List {a // W.Sharp a}, (L.map fun a => (G a.2).turnR R).prod h = ((-1 : ℝ) ^ L.length) • h
  | [] => by simp
  | a :: L => by
    simp only [List.map_cons, List.prod_cons, Module.End.mul_apply, List.length_cons]
    rw [list_hidden hsep hh L, map_smul, (G a.2).turnR_hidden a.2 hU hsep hh, pow_succ]; module

include hU in
/-- Principle 4 and an odd number of parameters: nothing is hidden. -/
theorem nothing_hidden_of_odd (hodd : Odd (finrank ℝ W.V0))
    (cov : ∀ L : List {a // W.Sharp a}, (L.map fun a => (G a.2).turn).prod = 1 →
      ∀ R, (L.map fun a => (G a.2).turnR R).prod = 1) {R : W.Sys}
    (hsep : ∀ y : W.E R, (∀ r, W.Local r → W.val r y = 0) → y = 0)
    (h : W.E (W.comp W.cell R)) (hh : ∀ r, W.Local r → W.condR r h = 0) : h = 0 := by
  obtain ⟨L, hL, free⟩ := round X G hU
  have h1 := list_hidden X G hU hsep hh L
  rw [cov L (LinearMap.ext fun x => ?_) R, hL, hodd.neg_one_pow, neg_one_smul] at h1
  · have h2 : h = -h := h1
    have h3 : (2 : ℝ) • h = 0 := by rw [two_smul]; nth_rewrite 2 [h2]; abel
    exact (smul_eq_zero.1 h3).resolve_left two_ne_zero
  · rw [free, hodd.add_one.neg_one_pow, one_smul, X.dir_coe]; simp
end

/-- **Single-cell readings are enough**, in a world made only of cells that can be regrouped. -/
theorem notes_of_facts (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (D : W.PureSeen) (hR : NoReversal X G) (Z : W.Regroup) (H : W.OnlyCells) : W.Notes := by
  have hidden := fun {R : W.Sys} => nothing_hidden_of_odd X G hU (odd_of_noReversal X G hU hR)
    (covert_of_pure D hU G) (R := R)
  have one : ∀ {R : W.Sys} {P : W.Read R → Prop}, (∀ r, P r → W.Local r) → Fix R P →
      Fix (W.comp W.cell R) (JP (fun _ => True) P) := fun hl hp x h => by
    refine hidden (fun y hy => hp y fun r hr => hy r (hl r hr)) x fun r _ => ?_
    refine cell_fixed X fun e => ?_
    have : W.condL e x = 0 := hp _ fun q hq => by
      rw [W.val_joint', ← W.val_joint]; exact h _ ⟨e, q, trivial, hq, rfl⟩
    rw [← W.val_joint', this, map_zero]
  have node : ∀ (t p : Tree), p.Sep W → Tree.Sep W (.node t p) := by
    intro t
    induction t with
    | leaf => exact fun p hp => one (Tree.PR.isLocal p) hp
    | node a b iha ihb => exact fun p hp => fix_assoc Z (iha (.node b p) (ihb p hp))
  have sep : ∀ t : Tree, t.Sep W := by
    intro t
    induction t with
    | leaf => exact fun y h => cell_fixed X fun r => h r trivial
    | node s t _ iht => exact node s t iht
  intro s t x y h
  obtain ⟨s, rfl⟩ := H s
  obtain ⟨t, rfl⟩ := H t
  exact fix_diff (Tree.PR.isLocal s) (Tree.PR.isLocal t) (sep (.node s t)) x y h

/-- **Two plainer facts give `n` quantum bits.** Exact questions; a sharp cell is linked to nothing; for
every sharp question a record with a blank start that can be undone; fully known states of a group
differ in single-cell readings; nothing reverses every state of a cell. -/
theorem two_facts (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (D : W.PureSeen) (hR : NoReversal X G) (Z : W.Regroup) (H : W.OnlyCells) :
    ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℂ)
      (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
      (∀ n, Function.Injective (ρ n)) ∧
      (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
      (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
        (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
      (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
      ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (X.e a)) = ρ 0 a := by
  obtain ⟨P, rfl⟩ := Full.six ⟨X, G, hU, notes_of_facts X hU G D hR Z H⟩
  exact six_principles P Z

/-! ### Both facts are also necessary -/

/-- a half turn of three numbers is one linear map done twice -/
theorem half_turn_sq {α : EuclideanSpace ℝ (Fin 3)} (hα : ‖α‖ = 1)
    (T : Module.End ℝ (EuclideanSpace ℝ (Fin 3))) (hT : ∀ v, T v = (2 * inner ℝ v α) • α - v) :
    0 ≤ LinearMap.det T := by
  have h1 : α 0 * α 0 + α 1 * α 1 + α 2 * α 2 = 1 := by
    have h := congrArg (· ^ 2) hα
    simp only [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three, Real.norm_eq_abs, sq_abs, one_pow] at h
    linarith
  let s : EuclideanSpace ℝ (Fin 3) → ℝ := fun v => α 0 * v 0 + α 1 * v 1 + α 2 * v 2
  let M : Module.End ℝ (EuclideanSpace ℝ (Fin 3)) :=
    { toFun := fun v => !₂[s v * α 0 + (α 1 * v 2 - α 2 * v 1), s v * α 1 + (α 2 * v 0 - α 0 * v 2),
        s v * α 2 + (α 0 * v 1 - α 1 * v 0)]
      map_add' := fun x y => by ext i; fin_cases i <;> simp [s] <;> ring
      map_smul' := fun r x => by ext i; fin_cases i <;> simp [s] <;> ring }
  have : T = M * M := by
    ext v i
    rw [hT, Module.End.mul_apply]
    fin_cases i <;> simp [M, s, PiLp.inner_apply, Fin.sum_univ_three]
    · linear_combination (-(s v * α 0 - v 0)) * h1
    · linear_combination (-(s v * α 1 - v 1)) * h1
    · linear_combination (-(s v * α 2 - v 2)) * h1
  rw [this, map_mul]; exact mul_self_nonneg _

/-- if single-cell readings are enough, nothing reverses every state -/
theorem Full.noReversal (Q : W.Full) : NoReversal Q.X fun ha => Q.G ha := by
  intro L hL
  obtain ⟨C⟩ := exists_coord Q.X (fun ha => Q.G ha) Q.unlinked
  rw [three Q] at C
  have key : ∀ L : List {a // W.Sharp a}, ∃ T : Module.End ℝ (EuclideanSpace ℝ (Fin 3)),
      0 ≤ LinearMap.det T ∧ ∀ x, C.vec ((L.map fun a => (Q.G a.2).turn).prod x) = T (C.vec x) := by
    intro L
    induction L with
    | nil => exact ⟨1, by simp, fun x => by simp⟩
    | cons a L ih =>
      obtain ⟨T, h0, hT⟩ := ih
      let A : Module.End ℝ (EuclideanSpace ℝ (Fin 3)) :=
        { toFun := fun v => (2 * inner ℝ v (C.vec a.1)) • C.vec a.1 - v
          map_add' := fun x y => by rw [inner_add_left]; module
          map_smul' := fun r x => by rw [real_inner_smul_left, RingHom.id_apply]; module }
      refine ⟨A * T, ?_, fun x => ?_⟩
      · rw [map_mul]; exact mul_nonneg (half_turn_sq (C.norm_sharp a.2) A fun _ => rfl) h0
      · simp only [List.map_cons, List.prod_cons, Module.End.mul_apply]
        rw [C.vec_turn _ a.2 Q.unlinked, hT]; rfl
  obtain ⟨T, h0, hT⟩ := key L
  have h1 : T = (-1 : ℝ) • 1 := by
    refine LinearMap.ext fun v => ?_
    -- every vector is a multiple of a sharp state's
    by_cases hv : v = 0
    · simp [hv]
    have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 hv
    have hs := C.sharp_pt (v := ‖v‖⁻¹ • v) (by rw [norm_smul]; simp [hn])
    have h2 := hT (C.pt 1 (‖v‖⁻¹ • v))
    rw [hL _ hs.1, C.vec_opp, C.vec_pt, map_smul] at h2
    have h3 := congrArg (‖v‖ • ·) h2
    simp only [smul_neg, smul_smul, mul_inv_cancel₀ hn, one_smul] at h3
    rw [← h3]; simp
  rw [h1, LinearMap.det_smul] at h0
  norm_num at h0

/-- **The two facts and the three conditions agree** in a world made only of cells that can be
regrouped: neither list is stronger than the other. -/
theorem facts_iff (Z : W.Regroup) (H : W.OnlyCells) :
    (∃ (X : W.Exact) (G : ∀ {a}, W.Sharp a → Record X a), W.Unlinked ∧ W.PureSeen ∧ NoReversal X G) ↔
      ∃ X : W.Exact, W.Notes ∧ ∀ {a}, W.Sharp a → Nonempty (Plain X a) := by
  constructor
  · rintro ⟨X, G, hU, D, hR⟩
    refine ⟨X, notes_of_facts X hU G D hR Z H, fun ha => ⟨?_⟩⟩
    exact { (G ha).toContact with
      keeps := (G ha).keeps, r := (G ha).r, r_sharp := (G ha).r_sharp, f := (G ha).f
      rec_yes := (G ha).rec_yes, rec_no := (G ha).rec_no }
  · rintro ⟨X, N, G⟩
    let Q : W.Full := ⟨X, fun ha => (G ha).some.record N ha, N.unlinked X, N⟩
    exact ⟨X, fun ha => Q.G ha, N.unlinked X, fun s t x _ y _ h => N s t x y h, Q.noReversal⟩

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.covert_of_pure
#print axioms OIBridge.Cells.World.notes_of_facts
#print axioms OIBridge.Cells.World.two_facts
#print axioms OIBridge.Cells.World.facts_iff
