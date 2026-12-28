import OIBridge.CellsTwo
import OIBridge.CellsLinksModel
import OIBridge.CellsWhole

/-! # Alike alone, alike in company

* `Alike` (AC): two random mixtures of procedures on ONE cell that agree for every state of a free cell
  agree for a cell in any group. Procedures: do nothing, or read the cell, forget the answer and put a
  fresh cell, prepared according to the answer, in its place (`Swap`).
* `alike_iff`: with exact questions, in a world of cells that can be listed in any order, `Alike` holds
  exactly when joint readings of single cells fix the state of every group (`Notes`).
* `Driven`: a law of a system that is what one sees of a law of a whole that reaches every state of the
  whole. Such a law can be undone (`Driven.equiv`).
* `bits_of_company`: exact questions, `Alike`, and for every sharp question a driven perfect record from
  one start leave exactly `n` quantum bits. `driven_iff` shows that "driven" is equivalent to undoing.
* `strong_iff`: when sharp cells are linked to nothing and the contact can be undone, it gives a strong link for some sharp start exactly when two states with
  the same chance of `a` can be told apart afterwards by joint single-cell readings. -/
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-! ### Procedures on one cell -/

/-- Read the cell with `e`, forget the answer, and put a fresh cell in its place: in the state `s` after
"yes", in the state `t` after "no". -/
structure Swap (W : World) where
  e : W.Read W.cell
  s : W.V
  t : W.V
  s_mem : s ∈ W.K
  t_mem : t ∈ W.K

namespace Swap
/-- what the procedure does to a free cell -/
noncomputable def alone (A : W.Swap) : W.V →ₗ[ℝ] W.V :=
  (W.val A.e).smulRight A.s + (W.val (W.compl A.e)).smulRight A.t
/-- what it does when the cell stands beside `R`: the fresh cell is linked to nothing, and `R` is left in
the state that belongs to the answer -/
noncomputable def company (A : W.Swap) (R : W.Sys) : Module.End ℝ (W.E (W.comp W.cell R)) :=
  W.prod A.s ∘ₗ W.condL A.e + W.prod A.t ∘ₗ W.condL (W.compl A.e)

theorem alone_apply (A : W.Swap) (x) :
    A.alone x = W.val A.e x • A.s + W.val (W.compl A.e) x • A.t := by simp [alone]
theorem company_apply (A : W.Swap) (R) (z) : A.company R z =
    W.prod A.s (W.condL A.e z) + W.prod A.t (W.condL (W.compl A.e) z) := by simp [company]

/-- a separately prepared `R` is left alone -/
theorem company_prod (A : W.Swap) (R) (x : W.V) (y : W.E R) :
    A.company R (W.prod x y) = W.prod (A.alone x) y := by
  simp [company_apply, alone_apply, W.condL_prod]

/-- given any result on `R`, it acts on the cell as on a free one -/
theorem company_cond (A : W.Swap) (R) (r : W.Read R) (z) :
    W.condR r (A.company R z) = A.alone (W.condR r z) := by
  simp [company_apply, alone_apply, W.condR_prod, W.val_joint']
end Swap

/-- **Alike alone, alike in company (AC).** `p`, `A` is a random mixture of swaps; `q₀`, `q`, `B` is a
random mixture of "do nothing" (chance `q₀`) and swaps. If they give the same for every state of a free
cell, they give the same for a cell beside any `R`, linked or not. "Do nothing" stands on one side only;
this is enough, as terms can be moved across, and it makes the hypothesis weaker. -/
def Alike (W : World) : Prop :=
  ∀ (ι κ : Type) [Fintype ι] [Fintype κ] (p : ι → ℝ) (A : ι → W.Swap) (q₀ : ℝ) (q : κ → ℝ)
    (B : κ → W.Swap), (∀ i, 0 ≤ p i) → 0 ≤ q₀ → (∀ j, 0 ≤ q j) → ∑ i, p i = 1 → q₀ + ∑ j, q j = 1 →
    (∀ x ∈ W.K, ∑ i, p i • (A i).alone x = q₀ • x + ∑ j, q j • (B j).alone x) →
    ∀ R, ∀ z ∈ W.Ω (W.comp W.cell R),
      ∑ i, p i • (A i).company R z = q₀ • z + ∑ j, q j • (B j).company R z

/-- The same without normalisation: any weights, and "on yes put `s i`" without a rule for "no". -/
def AlikeW (W : World) : Prop :=
  ∀ (ι κ : Type) [Fintype ι] [Fintype κ] (p : ι → ℝ) (e : ι → W.Read W.cell) (s : ι → W.V) (q₀ : ℝ)
    (q : κ → ℝ) (e' : κ → W.Read W.cell) (s' : κ → W.V), (∀ i, 0 ≤ p i) → 0 ≤ q₀ → (∀ j, 0 ≤ q j) →
    (∀ i, s i ∈ W.K) → (∀ j, s' j ∈ W.K) →
    (∀ x, ∑ i, p i • (W.val (e i) x • s i) = q₀ • x + ∑ j, q j • (W.val (e' j) x • s' j)) →
    ∀ R, ∀ z : W.E (W.comp W.cell R),
      ∑ i, p i • W.prod (s i) (W.condL (e i) z) = q₀ • z + ∑ j, q j • W.prod (s' j) (W.condL (e' j) z)

theorem AlikeW.alike (H : W.AlikeW) : W.Alike := by
  intro ι κ _ _ p A q₀ q B hp h0 hq _ _ h R z _
  have hl : (∑ i, p i • (A i).alone) = q₀ • LinearMap.id + ∑ j, q j • (B j).alone :=
    ext_states fun x hx => by simpa [LinearMap.sum_apply] using h x hx
  have := H (ι ⊕ ι) (κ ⊕ κ) (Sum.elim p p) (Sum.elim (fun i => (A i).e) fun i => W.compl (A i).e)
    (Sum.elim (fun i => (A i).s) fun i => (A i).t) q₀ (Sum.elim q q)
    (Sum.elim (fun i => (B i).e) fun i => W.compl (B i).e) (Sum.elim (fun i => (B i).s) fun i => (B i).t)
    (by rintro (i | i) <;> exact hp i) h0 (by rintro (i | i) <;> exact hq i)
    (by rintro (i | i); exacts [(A i).s_mem, (A i).t_mem])
    (by rintro (i | i); exacts [(B i).s_mem, (B i).t_mem])
    (fun x => by
      have := congrArg (fun f : W.V →ₗ[ℝ] W.V => f x) hl
      simpa [LinearMap.sum_apply, Swap.alone_apply, Fintype.sum_sum_type, smul_add,
        Finset.sum_add_distrib] using this) R z
  simpa [Swap.company_apply, Fintype.sum_sum_type, smul_add, Finset.sum_add_distrib] using this

/-- **Single-cell readings that find everything make procedures alike in company.** -/
theorem alikeW_of_notes (N : W.Notes) : W.AlikeW := by
  intro ι κ _ _ p e s q₀ q e' s' _ _ _ _ _ h R z
  refine N _ _ _ _ fun d r _ _ => ?_
  have := congrArg (W.val d) (h (W.condR r z))
  simpa [W.val_joint, W.condR_prod, W.val_joint'] using this

/-! ### From procedures to readings -/

/-- "Do nothing" is a sum of terms "read, and on yes put a fresh cell", with weights of both signs. -/
theorem nothing_sum (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) :
    ∃ (n : ℕ) (c : Fin n → ℝ) (e : Fin n → W.Read W.cell) (s : Fin n → W.V), (∀ i, s i ∈ W.K) ∧
      ∀ x, ∑ i, (c i * W.val (e i) x) • s i = x := by
  let S : Set (W.V →ₗ[ℝ] W.V) := {f | ∃ e, ∃ s ∈ W.K, f = (W.val e).smulRight s}
  have hd : Submodule.span ℝ (Set.range fun e : W.Read W.cell => (W.val e : Module.Dual ℝ W.V)) = ⊤ := by
    have h0 : (Submodule.span ℝ
        (Set.range fun e : W.Read W.cell => (W.val e : Module.Dual ℝ W.V))).dualCoannihilator = ⊥ := by
      refine (Submodule.eq_bot_iff _).2 fun y hy => fixed y fun r => ?_
      exact (Submodule.mem_dualCoannihilator _).1 hy _ (Submodule.subset_span ⟨r, rfl⟩)
    rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := Submodule.span ℝ _), h0,
      Submodule.dualAnnihilator_bot]
  have h1 : ∀ e s, (W.val e).smulRight s ∈ Submodule.span ℝ S := fun e s => by
    have hs : s ∈ Submodule.span ℝ W.K := by rw [W.Ω_span]; trivial
    induction hs using Submodule.span_induction with
    | mem s hs => exact Submodule.subset_span ⟨e, s, hs, rfl⟩
    | zero => convert Submodule.zero_mem _; ext; simp
    | add s t _ _ h h' => convert Submodule.add_mem _ h h' using 1; ext; simp
    | smul c s _ h => convert Submodule.smul_mem _ c h using 1; ext x; simp [smul_comm c]
  have h2 : ∀ (f : Module.Dual ℝ W.V) (s : W.V), LinearMap.smulRight f s ∈ Submodule.span ℝ S := fun f s => by
    have hf : f ∈ Submodule.span ℝ (Set.range fun e : W.Read W.cell => (W.val e : Module.Dual ℝ W.V)) := by
      rw [hd]; trivial
    induction hf using Submodule.span_induction with
    | mem f hf => obtain ⟨e, rfl⟩ := hf; exact h1 e s
    | zero => convert Submodule.zero_mem _; ext; simp
    | add f g _ _ h h' => convert Submodule.add_mem _ h h' using 1; ext; simp [add_smul]
    | smul c f _ h => convert Submodule.smul_mem _ c h using 1; ext x; simp [mul_smul]
  have h3 : (LinearMap.id : W.V →ₗ[ℝ] W.V) ∈ Submodule.span ℝ S := by
    have e : (LinearMap.id : W.V →ₗ[ℝ] W.V) =
        ∑ i, LinearMap.smulRight ((finBasis ℝ W.V).coord i) (finBasis ℝ W.V i) := by
      ext x; simp [LinearMap.sum_apply, (finBasis ℝ W.V).sum_repr]
    rw [e]; exact Submodule.sum_mem _ fun i _ => h2 _ _
  obtain ⟨n, c, g, h⟩ := Submodule.mem_span_set'.1 h3
  choose e s hs hg using fun i => (g i).2
  refine ⟨n, c, e, s, hs, fun x => ?_⟩
  have := congrArg (fun f : W.V →ₗ[ℝ] W.V => f x) h
  simpa [LinearMap.sum_apply, hg, mul_smul] using this

/-- **Nothing is hidden from the readings of a cell** in a world in which procedures alike alone are alike
in company: a cell and `R` together are fixed by what each result on the cell leaves for `R`. No labels are
needed here. -/
theorem Alike.nothing_hidden (H : W.Alike) (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) {R : W.Sys}
    {z : W.E (W.comp W.cell R)} (hz : ∀ e, W.condL e z = 0) : z = 0 := by
  obtain ⟨n, c, e, s, hs, hid⟩ := nothing_sum fixed
  obtain ⟨o, ho⟩ := W.Ω_nonempty W.cell
  -- swaps with signed weights `d` of total 1 that do nothing
  let T : Option (Fin n) → W.Swap := fun k => k.elim ⟨W.one _, o, o, ho, ho⟩ fun i => ⟨e i, s i, o, hs i, ho⟩
  let d : Option (Fin n) → ℝ := fun k => k.elim (1 - ∑ i, c i) c
  have hd : ∑ k, d k = 1 := by simp [d, Fintype.sum_option]
  have hT : ∀ x ∈ W.K, ∑ k, d k • (T k).alone x = x := by
    intro x hx
    have hu : ∑ i, c i * W.val (e i) x = 1 := by
      have := congrArg (W.u _) (hid x)
      simpa [W.Ω_unit (hs _), W.Ω_unit hx] using this
    have h1 : ∀ i, c i • (T (some i)).alone x =
        (c i * W.val (e i) x) • s i + (c i - c i * W.val (e i) x) • o := fun i => by
      simp only [T, Option.elim, Swap.alone_apply, W.val_compl, LinearMap.sub_apply, W.Ω_unit hx]
      module
    have h2 : (T none).alone x = o := by
      simp only [T, Option.elim, Swap.alone_apply, W.val_compl, LinearMap.sub_apply, W.val_one, W.Ω_unit hx]
      module
    rw [Fintype.sum_option, h2]
    simp only [d, Option.elim]
    rw [Finset.sum_congr rfl fun i _ => h1 i, Finset.sum_add_distrib, hid, ← Finset.sum_smul,
      Finset.sum_sub_distrib, hu]
    module
  -- move the negative terms across and divide by the total weight
  let N := ∑ k, max (d k) 0
  have hN : 1 ≤ N := by rw [← hd]; exact Finset.sum_le_sum fun k _ => le_max_left _ _
  have hN0 : 0 < N := by linarith
  have pn : ∀ k, max (d k) 0 = d k + max (-d k) 0 := fun k => by
    rcases le_total (d k) 0 with h | h
    · rw [max_eq_right h, max_eq_left (by linarith)]; ring
    · rw [max_eq_left h, max_eq_right (by linarith)]; ring
  have key := H (Option (Fin n)) (Option (Fin n)) (fun k => N⁻¹ * max (d k) 0) T N⁻¹
    (fun k => N⁻¹ * max (-d k) 0) T (fun k => by positivity) (by positivity) (fun k => by positivity)
    (by rw [← Finset.mul_sum]; exact inv_mul_cancel₀ hN0.ne')
    (by
      have : N = 1 + ∑ k, max (-d k) 0 := by
        rw [← hd, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun k _ => pn k
      rw [← Finset.mul_sum, ← mul_one_add, ← this]; exact inv_mul_cancel₀ hN0.ne')
    (fun x hx => by
      nth_rewrite 2 [← hT x hx]
      rw [Finset.smul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [pn k]; module) R
  have kl : (∑ k, (N⁻¹ * max (d k) 0) • (T k).company R) =
      N⁻¹ • LinearMap.id + ∑ k, (N⁻¹ * max (-d k) 0) • (T k).company R :=
    ext_states fun z hz => by simpa [LinearMap.sum_apply] using key z hz
  have h0 : ∀ k, (T k).company R z = 0 := fun k => by simp [Swap.company_apply, hz]
  have := congrArg (fun f : Module.End ℝ (W.E (W.comp W.cell R)) => f z) kl
  simp only [LinearMap.sum_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, h0,
    smul_zero, Finset.sum_const_zero, add_zero] at this
  exact (smul_eq_zero.1 this.symm).resolve_left (by positivity)

theorem Alike.fix_cell (H : W.Alike) (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) {R : W.Sys}
    {P : W.Read R → Prop} (hp : Fix R P) : Fix (W.comp W.cell R) (JP (fun _ => True) P) := fun z h =>
  H.nothing_hidden fixed fun e => hp _ fun r hr => by
    rw [W.val_joint', ← W.val_joint]; exact h _ ⟨e, r, trivial, hr, rfl⟩

theorem Alike.sep_node (H : W.Alike) (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) (Z : W.Regroup) :
    ∀ (t p : Tree), p.Sep W → Tree.Sep W (.node t p)
  | .leaf, _, hp => H.fix_cell fixed hp
  | .node a b, p, hp => fix_assoc Z (sep_node H fixed Z a (.node b p) (sep_node H fixed Z b p hp))

theorem Alike.sep_all (H : W.Alike) (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) (Z : W.Regroup) :
    ∀ t : Tree, t.Sep W
  | .leaf => fun y h => fixed y fun r => h r trivial
  | .node s t => H.sep_node fixed Z s t (sep_all H fixed Z t)

/-- **Alike in company gives single-cell readings that find everything.** Only this is used of exact
questions: the readings of a cell fix its state. -/
theorem Alike.notes (H : W.Alike) (fixed : ∀ y : W.V, (∀ r, W.val r y = 0) → y = 0) (Z : W.Labels) :
    W.Notes := by
  intro s t x y h
  obtain ⟨s, rfl⟩ := Z.onlyCells s
  obtain ⟨t, rfl⟩ := Z.onlyCells t
  exact fix_diff (Tree.PR.isLocal s) (Tree.PR.isLocal t) (H.sep_all fixed Z.regroup (.node s t)) x y h

/-- **The principle and local tomography are the same condition** in the frame. -/
theorem alike_iff (Z : W.Labels) (X : W.Exact) : W.Alike ↔ W.Notes :=
  ⟨fun H => H.notes (fun _ => cell_fixed X) Z, fun N => (alikeW_of_notes N).alike⟩
theorem alikeW_iff (Z : W.Labels) (X : W.Exact) : W.AlikeW ↔ W.Notes :=
  ⟨fun H => H.alike.notes (fun _ => cell_fixed X) Z, alikeW_of_notes⟩

/-! ### Laws of a whole -/

/-- `T` is what is seen of a law of a whole: `H` are the allowed states of the whole, `π h` is the visible
state, every state of the system is seen for some `h`, the law `φ` of the whole reaches every allowed state,
and the next visible state depends only on the present one, by `T`. -/
def Driven {s : W.Sys} (T : W.E s →ₗ[ℝ] W.E s) : Prop :=
  ∃ (H : Type) (π : H → W.E s) (φ : H → H), Set.range π = W.Ω s ∧ Function.Surjective φ ∧
    ∀ h, π (φ h) = T (π h)

/-- **Such a law can be undone**, and both ways it carries states to states. -/
theorem Driven.equiv {s : W.Sys} {T : W.E s →ₗ[ℝ] W.E s} (h : Driven T) :
    ∃ S : W.E s ≃ₗ[ℝ] W.E s, (∀ x, S x = T x) ∧ ∀ x, S x ∈ W.Ω s ↔ x ∈ W.Ω s := by
  obtain ⟨H, π, φ, hπ, hφ, hT⟩ := h
  obtain ⟨S, h1, h2, h3⟩ := Whole.undo π (by rw [hπ]; exact W.Ω_span s) φ hφ T hT
  rw [hπ] at h2 h3
  refine ⟨S, fun x => by rw [← h1]; rfl, fun x => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [← h3]; exact ⟨_, h, S.symm_apply_apply x⟩
  · rw [← h2]; exact ⟨x, h, rfl⟩

/-- the exact content of `Driven`: the allowed states before and after are the same set -/
theorem driven_iff {s : W.Sys} (T : W.E s →ₗ[ℝ] W.E s) : Driven T ↔ T '' W.Ω s = W.Ω s := by
  constructor
  · rintro ⟨H, π, φ, hπ, hφ, hT⟩
    rw [← hπ]; exact Whole.image_eq π φ hφ T hT
  · intro h
    refine ⟨{x // x ∈ W.Ω s}, Subtype.val, fun x => ⟨T x, h.subset ⟨x, x.2, rfl⟩⟩, Subtype.range_val, ?_,
      fun _ => rfl⟩
    rintro ⟨y, hy⟩
    obtain ⟨x, hx, rfl⟩ := h.superset hy
    exact ⟨⟨x, hx⟩, rfl⟩

/-- Control: replacing a cell by noise is not seen of any such whole. -/
theorem erase_not_driven (X : W.Exact) : ¬ Driven ((W.u W.cell).smulRight X.c) := by
  intro h
  rw [driven_iff] at h
  obtain ⟨x, hx, y, hy, hne⟩ := X.exists_ne
  have : ∀ x ∈ W.K, x = X.c := fun x hx => by
    obtain ⟨v, hv, rfl⟩ := h.superset hx
    simp [W.Ω_unit hv]
  exact hne ((this x hx).trans (this y hy).symm)

/-- A contact of two cells, alone and beside any `R`, each time seen of some whole. Undoing is not asked.
`natural`: given results of single-cell readings on `R`, the pair is treated as a free pair. -/
structure DrivenContact (W : World) where
  g : W.P →ₗ[ℝ] W.P
  whole : Driven g
  ext : ∀ R, W.E (W.comp (W.comp W.cell W.cell) R) →ₗ[ℝ] W.E (W.comp (W.comp W.cell W.cell) R)
  ext_whole : ∀ R, Driven (ext R)
  natural : ∀ R (r : W.Read R), W.Local r → ∀ z, W.condR r (ext R z) = g (W.condR r z)

/-- **It can be undone, alone and in company.** -/
noncomputable def DrivenContact.contact (G : W.DrivenContact) : W.Contact where
  g := G.whole.equiv.choose
  g_mem := G.whole.equiv.choose_spec.2
  ext R := (G.ext_whole R).equiv.choose
  ext_mem R := (G.ext_whole R).equiv.choose_spec.2
  natural R r hr z := by
    rw [(G.ext_whole R).equiv.choose_spec.1, G.whole.equiv.choose_spec.1, G.natural R r hr]

theorem DrivenContact.contact_g (G : W.DrivenContact) (x) : G.contact.g x = G.g x :=
  G.whole.equiv.choose_spec.1 x

/-- the converse: every contact that can be undone is seen of a whole, for instance of itself -/
theorem driven_of_mem {s : W.Sys} (S : W.E s ≃ₗ[ℝ] W.E s) (h : ∀ x, S x ∈ W.Ω s ↔ x ∈ W.Ω s) :
    Driven S.toLinearMap := by
  rw [driven_iff]; ext y; constructor
  · rintro ⟨x, hx, rfl⟩; exact (h x).2 hx
  · intro hy; exact ⟨S.symm y, by rw [← h]; simpa using hy, by simp⟩

/-- A driven contact that keeps the chances of the question of `a` and records it perfectly from ONE sharp
start `r`, read with `f`. Neither undoing nor a blank start is asked. -/
structure DrivenRecord (X : W.Exact) (a : W.V) extends W.DrivenContact where
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x)
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (g (W.prod ((2 : ℝ) • X.c - a) r))) = 0

noncomputable def DrivenRecord.plain {X : W.Exact} {a : W.V} (G : DrivenRecord X a) : Plain X a where
  toContact := G.contact
  keeps x hx := by rw [G.contact_g]; exact G.keeps x hx
  r := G.r
  r_sharp := G.r_sharp
  f := G.f
  rec_yes := by rw [G.contact_g]; exact G.rec_yes
  rec_no := by rw [G.contact_g]; exact G.rec_no

noncomputable def Plain.driven {X : W.Exact} {a : W.V} (G : Plain X a) : DrivenRecord X a where
  g := G.g.toLinearMap
  whole := driven_of_mem _ G.g_mem
  ext R := (G.ext R).toLinearMap
  ext_whole R := driven_of_mem _ (G.ext_mem R)
  natural := G.natural
  keeps := G.keeps
  r := G.r
  r_sharp := G.r_sharp
  f := G.f
  rec_yes := G.rec_yes
  rec_no := G.rec_no

/-- **Quantum bits from company.** Exact questions, cells that can be listed in any order, procedures alike
alone are alike in company, and for every sharp question a perfect record from one start whose law is seen
of a whole that reaches all its states: then single-cell readings find everything and `n` cells are exactly
`n` quantum bits. -/
theorem bits_of_company (Z : W.Labels) (X : W.Exact) (H : W.Alike)
    (G : ∀ {a}, W.Sharp a → Nonempty (DrivenRecord X a)) : W.Notes ∧ AreBits X := by
  have N := (alike_iff Z X).1 H
  obtain ⟨P, e⟩ := Full.six ⟨X, fun ha => (G ha).some.plain.record N ha, N.unlinked X, N⟩
  have := six_principles P Z.regroup
  rw [e] at this
  exact ⟨N, this⟩

/-! ### When a difference proves a strong link -/

/-- the readings of the two cells are those of a mixture of separately prepared cells -/
def Looks (z : W.P) : Prop :=
  ∃ m ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q},
    ∀ e f : W.Read W.cell, W.val (W.joint e f) z = W.val (W.joint e f) m

theorem Looks.mix {z z' : W.P} (h : Looks z) (h' : Looks z') {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β)
    (h1 : α + β = 1) : Looks (α • z + β • z') := by
  obtain ⟨m, hm, e⟩ := h
  obtain ⟨m', hm', e'⟩ := h'
  exact ⟨_, convex_convexHull ℝ _ hm hm' hα hβ h1, fun d f => by simp [e, e']⟩

theorem val_prod (e f : W.Read W.cell) (p q : W.V) :
    W.val (W.joint e f) (W.prod p q) = W.val f q * W.val e p := by
  rw [W.val_joint, W.condR_prod, map_smul, smul_eq_mul]

namespace Plain
variable {X : W.Exact} {a : W.V} (G : Plain X a)

/-- the pair after a contact with the start `r`, the cell being in `x` -/
def aft (x : W.V) : W.P := G.g (W.prod x G.r)

theorem aft_mem {x : W.V} (hx : x ∈ W.K) : G.aft x ∈ W.Ω _ := (G.g_mem _).2 (W.prod_mem hx G.r_sharp.1)

theorem aft_margL {x : W.V} (hx : x ∈ W.K) : W.val (X.e a) (margL (G.aft x)) = W.val (X.e a) x :=
  (G.keeps _ (W.prod_mem hx G.r_sharp.1)).trans (congrArg _ (margL_prod x G.r_sharp.1))

theorem aft_mix (α β : ℝ) (x y : W.V) : G.aft (α • x + β • y) = α • G.aft x + β • G.aft y := by
  simp [aft]

variable (hU : W.Unlinked) (ha : W.Sharp a)
include hU ha

theorem aft_a : ∃ q ∈ W.K, G.aft a = W.prod a q ∧ W.val G.f q = 1 := by
  have h1 := X.yes_only ha _ (W.condR_one_mem (G.aft_mem ha.1)) ((G.aft_margL ha.1).trans (X.yes ha))
  obtain ⟨q, hq, h⟩ := hU.left (G.aft_mem ha.1) ha h1
  exact ⟨q, hq, h, by have := G.rec_yes; change W.val G.f (margR (G.aft a)) = 1 at this
                      rwa [h, margR_prod ha.1] at this⟩

theorem aft_opp : ∃ q ∈ W.K, G.aft (X.opp a) = W.prod (X.opp a) q ∧ W.val G.f q = 0 := by
  have hs := X.opp_sharp ha
  have h1 := X.no_only ha _ (W.condR_one_mem (G.aft_mem hs.1)) ((G.aft_margL hs.1).trans (X.no ha))
  obtain ⟨q, hq, h⟩ := hU.left (G.aft_mem hs.1) hs h1
  exact ⟨q, hq, h, by have := G.rec_no; change W.val G.f (margR (G.aft (X.opp a))) = 0 at this
                      rwa [h, margR_prod hs.1] at this⟩

/-- chance that the cell and the record disagree -/
noncomputable def off (_ : Plain X a) (f : W.Read W.cell) : W.P →ₗ[ℝ] ℝ :=
  W.val (W.joint (X.e a) (W.compl f)) + W.val (W.joint (W.compl (X.e a)) f)

/-- **The record always agrees**, whatever the state of the cell. -/
theorem off_aft {x : W.V} (hx : x ∈ W.K) : G.off G.f (G.aft x) = 0 := by
  obtain ⟨q, hq, h1, h2⟩ := G.aft_a hU ha
  obtain ⟨q', hq', h1', h2'⟩ := G.aft_opp hU ha
  have z1 : G.off G.f (G.aft a) = 0 := by
    simp [off, h1, val_prod, W.val_compl, h2, X.yes ha, W.Ω_unit hq, W.Ω_unit ha.1]
  have z2 : G.off G.f (G.aft (X.opp a)) = 0 := by
    have := X.no ha
    rw [h1', off, LinearMap.add_apply, val_prod, val_prod, h2', this]; ring
  let φ : W.V →ₗ[ℝ] ℝ := G.off G.f ∘ₗ G.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip G.r
  refine Exact.eq_zero_of_c (X := X) (φ := φ) (fun x hx => ?_) ?_ hx
  · exact add_nonneg (W.val_nonneg _ (G.aft_mem hx)) (W.val_nonneg _ (G.aft_mem hx))
  · have hc : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
    change G.off G.f (G.aft X.c) = 0
    rw [hc, aft_mix, map_add, map_smul, map_smul, z1, z2]; simp

/-- **Separate cells that always agree** are a mixture of the two cases "yes, yes" and "no, no". -/
theorem segment_of_off {m : W.P} (hm : m ∈ convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q})
    (h0 : G.off G.f m = 0) : m ∈ segment ℝ (G.aft a) (G.aft (X.opp a)) := by
  obtain ⟨q₁, hq₁, h1, h2⟩ := G.aft_a hU ha
  obtain ⟨q₂, hq₂, h1', h2'⟩ := G.aft_opp hU ha
  have fc : 0 < W.val G.f X.c := by
    refine lt_of_le_of_ne (W.val_nonneg _ Exact.c_mem) fun h => ?_
    rw [Exact.eq_zero_of_c (X := X) (fun x hx => W.val_nonneg G.f hx) h.symm hq₁] at h2
    norm_num at h2
  have fc' : 0 < W.val (W.compl G.f) X.c := by
    refine lt_of_le_of_ne (W.val_nonneg _ Exact.c_mem) fun h => ?_
    have := Exact.eq_zero_of_c (X := X) (fun x hx => W.val_nonneg (W.compl G.f) hx) h.symm hq₂
    rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hq₂, h2'] at this
    norm_num at this
  have key : m ∈ {m | 0 ≤ G.off G.f m ∧ (G.off G.f m = 0 → m ∈ segment ℝ (G.aft a) (G.aft (X.opp a)))} := by
    refine convexHull_min ?_ ?_ hm
    · rintro _ ⟨p, hp, q, hq, rfl⟩
      have e : G.off G.f (W.prod p q) = (1 - W.val G.f q) * W.val (X.e a) p +
          W.val G.f q * (1 - W.val (X.e a) p) := by
        simp [off, val_prod, W.val_compl, W.Ω_unit hp, W.Ω_unit hq]
      have p0 := W.val_nonneg (X.e a) hp
      have p1 := val_le_one (X.e a) hp
      have r0 := W.val_nonneg G.f hq
      have r1 := val_le_one G.f hq
      have t1 : 0 ≤ (1 - W.val G.f q) * W.val (X.e a) p := mul_nonneg (by linarith) p0
      have t2 : 0 ≤ W.val G.f q * (1 - W.val (X.e a) p) := mul_nonneg r0 (by linarith)
      refine ⟨by rw [e]; linarith, fun h => ?_⟩
      rw [e] at h
      have t1' : (1 - W.val G.f q) * W.val (X.e a) p = 0 := by linarith
      have t2' : W.val G.f q * (1 - W.val (X.e a) p) = 0 := by linarith
      by_cases hz : W.val (X.e a) p = 0
      · have hf : W.val G.f q = 0 := by rw [hz] at t2'; linarith
        have e1 := X.no_only ha p hp hz
        have e2 := Exact.zero_unique (X := X) (fun x hx => W.val_nonneg G.f hx) fc hq hq₂ hf h2'
        rw [e1, e2, ← h1']; exact right_mem_segment _ _ _
      · have hf : W.val G.f q = 1 := by
          have := (mul_eq_zero.1 t1').resolve_right hz; linarith
        have e1 := X.yes_only ha p hp (by rw [hf] at t2'; linarith)
        have cz : ∀ {q}, q ∈ W.K → W.val G.f q = 1 → W.val (W.compl G.f) q = 0 := fun hq h => by
          rw [W.val_compl, LinearMap.sub_apply, W.Ω_unit hq, h, sub_self]
        have e2 := Exact.zero_unique (X := X) (fun x hx => W.val_nonneg (W.compl G.f) hx) fc' hq hq₁
          (cz hq hf) (cz hq₁ h2)
        rw [e1, e2, ← h1]; exact left_mem_segment _ _ _
    · rintro m ⟨m1, m2⟩ m' ⟨m1', m2'⟩ α β hα hβ hαβ
      have e : G.off G.f (α • m + β • m') = α * G.off G.f m + β * G.off G.f m' := by simp
      have u1 := mul_nonneg hα m1
      have u2 := mul_nonneg hβ m1'
      refine ⟨by rw [e]; linarith, fun h => ?_⟩
      rw [e] at h
      rcases hα.eq_or_lt with rfl | hα'
      · have : β = 1 := by linarith
        subst this
        have := m2' (by linarith); simpa using this
      rcases hβ.eq_or_lt with rfl | hβ'
      · have : α = 1 := by linarith
        subst this
        have := m2 (by linarith); simpa using this
      have v1 : α * G.off G.f m = 0 := by linarith
      have v2 : β * G.off G.f m' = 0 := by linarith
      exact convex_segment _ _ (m2 ((mul_eq_zero.1 v1).resolve_left hα'.ne'))
        (m2' ((mul_eq_zero.1 v2).resolve_left hβ'.ne')) hα hβ hαβ
  exact key.2 h0

/-- **What "looks separate" means after a perfect record**: the readings are those of the mixture of the
two recorded cases with the chance of `a`. -/
theorem looks_iff {x : W.V} (hx : x ∈ W.K) : Looks (G.aft x) ↔ ∀ e f : W.Read W.cell,
    W.val (W.joint e f) (G.aft x) = W.val (W.joint e f)
      (G.aft (W.val (X.e a) x • a + (1 - W.val (X.e a) x) • X.opp a)) := by
  obtain ⟨q₁, hq₁, h1, -⟩ := G.aft_a hU ha
  obtain ⟨q₂, hq₂, h1', -⟩ := G.aft_opp hU ha
  constructor
  · rintro ⟨m, hm, h⟩
    have h0 : G.off G.f m = 0 := by
      have := G.off_aft hU ha hx
      rw [off, LinearMap.add_apply, h, h] at this; exact this
    obtain ⟨t, t', ht, ht', htt, rfl⟩ := G.segment_of_off hU ha hm h0
    have hP : W.val (X.e a) x = t := by
      have e1 := h (X.e a) (W.one _)
      rw [W.val_joint] at e1
      have e2 := (G.aft_margL hx).symm.trans e1
      have hn : W.val (X.e a) (X.opp a) = 0 := X.no ha
      rw [h1, h1', map_add, map_smul, map_smul, val_prod, val_prod, hn, X.yes ha, W.val_one,
        W.Ω_unit hq₁] at e2
      simpa using e2
    have : t' = 1 - t := by linarith
    subst this
    intro e f
    rw [h, hP, aft_mix]
  · intro h
    refine ⟨_, ?_, h⟩
    rw [aft_mix, h1, h1']
    have hs : ∀ p ∈ W.K, ∀ q ∈ W.K, W.prod p q ∈
        convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q} := fun p hp q hq =>
      subset_convexHull ℝ _ ⟨p, hp, q, hq, rfl⟩
    exact convex_convexHull ℝ _ (hs _ ha.1 _ hq₁) (hs _ (X.opp_sharp ha).1 _ hq₂) (W.val_nonneg _ hx)
      (sub_nonneg.2 (val_le_one _ hx)) (by ring)

/-- **A visible difference is a strong link.** For a perfect record from the start `r`: some sharp state of
the cell gives a strong link exactly when two states with the same chance of `a` give pairs that joint
single-cell readings tell apart. -/
theorem strong_iff : (∃ x, W.Sharp x ∧ ¬ Looks (G.aft x)) ↔ ∃ x ∈ W.K, ∃ y ∈ W.K,
    W.val (X.e a) x = W.val (X.e a) y ∧
      ∃ e f : W.Read W.cell, W.val (W.joint e f) (G.aft x) ≠ W.val (W.joint e f) (G.aft y) := by
  constructor
  · rintro ⟨x, hx, hn⟩
    have hP0 := W.val_nonneg (X.e a) hx.1
    have hP1 := val_le_one (X.e a) hx.1
    refine ⟨x, hx.1, W.val (X.e a) x • a + (1 - W.val (X.e a) x) • X.opp a,
      W.Ω_convex _ ha.1 (X.opp_sharp ha).1 hP0 (by linarith) (by ring), ?_, ?_⟩
    · have hn : W.val (X.e a) (X.opp a) = 0 := X.no ha
      rw [map_add, map_smul, map_smul, X.yes ha, hn]; simp
    · by_contra h
      push Not at h
      exact hn ((G.looks_iff hU ha hx.1).2 h)
  · rintro ⟨x, hx, y, hy, hxy, e, f, hne⟩
    by_contra h
    push Not at h
    have all : ∀ x ∈ W.K, Looks (G.aft x) := by
      have hc : Looks (G.aft X.c) := by
        have hc : X.c = (1/2 : ℝ) • a + (1/2 : ℝ) • X.opp a := by module
        rw [hc, aft_mix]
        exact (h a ha).mix (h _ (X.opp_sharp ha)) (by norm_num) (by norm_num) (by norm_num)
      intro x hx
      by_cases hxc : x = X.c
      · rw [hxc]; exact hc
      obtain ⟨b, hb, hb', t, ht, ht1, hxt⟩ :=
        exists_frontier_ray (W.Ω_compact _) (Exact.c_mem (X := X)) hx hxc
      have : x = (1 - t) • X.c + t • b := by rw [hxt]; module
      rw [this, aft_mix]
      exact hc.mix (h b ⟨hb, hb'⟩) (by linarith) ht.le (by ring)
    refine hne ?_
    rw [(G.looks_iff hU ha hx).1 (all x hx) e f, (G.looks_iff hU ha hy).1 (all y hy) e f, hxy]

end Plain

/-- fact 1 of `CellsLinks`, said without "separately prepared" -/
theorem strongLink_iff (Z : W.Labels) (X : W.Exact) (hU : W.Unlinked) : StrongLink Z X ↔
    ∃ a, W.Sharp a ∧ ∃ G : Rec Z X a, ∃ x ∈ W.K, ∃ y ∈ W.K, W.val (X.e a) x = W.val (X.e a) y ∧
      ∃ e f : W.Read W.cell,
        W.val (W.joint e f) (G.g (W.prod x G.r)) ≠ W.val (W.joint e f) (G.g (W.prod y G.r)) := by
  constructor
  · rintro ⟨a, ha, G, h⟩; exact ⟨a, ha, G, (G.toPlain.strong_iff hU ha).1 h⟩
  · rintro ⟨a, ha, G, h⟩; exact ⟨a, ha, G, (G.toPlain.strong_iff hU ha).2 h⟩

end World

/-! ### Control -/
namespace Qu
open World

/-- **Control.** Quantum bits satisfy all hypotheses of `bits_of_company` together. -/
theorem company_holds : ∃ (W : World) (_ : W.Labels) (X : W.Exact), W.Alike ∧
    ∀ {a}, W.Sharp a → Nonempty (DrivenRecord X a) :=
  ⟨QW, labels, exact, (alikeW_of_notes qw_notes).alike, fun ha => ⟨(recC ha).toPlain.driven⟩⟩

end Qu
end OIBridge.Cells

#print axioms OIBridge.Cells.World.alike_iff
#print axioms OIBridge.Cells.World.alikeW_iff
#print axioms OIBridge.Cells.World.Driven.equiv
#print axioms OIBridge.Cells.World.erase_not_driven
#print axioms OIBridge.Cells.World.bits_of_company
#print axioms OIBridge.Cells.World.strongLink_iff
#print axioms OIBridge.Cells.Qu.company_holds
