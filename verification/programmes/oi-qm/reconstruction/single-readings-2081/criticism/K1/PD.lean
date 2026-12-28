import R3.Flat
import QMR.Three
namespace QMR
namespace World
open Module
variable {W : World}

/-- **PD.** Two fully known states of a cell with `R` that agree in all joint readings of single
cells are equal. -/
def PD (W : World) : Prop := ∀ R (x y : W.E (W.comp W.cell R)), x ∈ (W.Ω _).extremePoints ℝ →
  y ∈ (W.Ω _).extremePoints ℝ → (∀ (e : W.Read W.cell) (r : W.Read R), W.Local r →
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

/-- **PD gives principle 4** from principles 1, 2, 3, 5; principle 6 isn't used. -/
theorem covert_of_PD (D : W.PD) {X : W.Exact} (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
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
    D R _ _ ((sy L).extreme hx) hx fun e r hr => by rw [W.val_joint, W.val_joint, key L r hr, h]; rfl
  -- states where `S` and `1` agree: closed convex, contains the extreme points
  refine ext_states fun x hx => ?_
  have hc : IsClosed {x | S x = x} := isClosed_eq S.continuous_of_finiteDimensional continuous_id
  have hv : Convex ℝ {x | S x = x} := fun x hx y hy s t _ _ _ => by
    simp only [Set.mem_ofPred_eq] at hx hy ⊢; rw [map_add, map_smul, map_smul, hx, hy]
  have hk := closure_convexHull_extremePoints (W.Ω_compact (W.comp W.cell R)) (W.Ω_convex _)
  exact closure_minimal (convexHull_min ex hv) hc (hk.symm.subset hx)

/-- with principle 6: all six principles -/
def six_of_PD (D : W.PD) (X : W.Exact) (hU : W.Unlinked) (G : ∀ {a}, W.Sharp a → Record X a)
    (halving : ∃ (a : W.V) (h : W.Sharp a) (L : Module.End ℝ W.V), (∀ x ∈ W.K, L x ∈ W.K) ∧ L * L = (G h).turn) :
    W.Principles := ⟨X, G, hU, covert_of_PD D hU G, halving⟩
end World
end QMR
#print axioms QMR.World.six_of_PD
