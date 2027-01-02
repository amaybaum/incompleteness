/- KR.  Bodies with OWN contents, one-to-one contacts, likeness beside every helper.  Lean with Mathlib.
FX: the functions of one body's contents whose averages some plan can find (contains 1, tells contents apart).
Two bodies: a function of the pair is countable iff it is countable in each body when the other's contents are held fixed (`Pair`).  For finitely many
contents this is the same as sums of products.  Ordinary: a function m that can be counted together with everything (m·f is countable for all countable f). -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Matrix.Mul
open Finset Matrix
namespace Parts
set_option linter.unusedSectionVars false

/-! ### A. An ordinary note learns only what was ordinary already (any contents, linked or not, finite or not) -/
section note
variable {Z Z' : Type} (F : Set (Z → ℝ)) (F' : Set (Z' → ℝ))
def Ordinary (F : Set (Z → ℝ)) (m : Z → ℝ) : Prop := ∀ f ∈ F, (fun z => m z * f z) ∈ F
/-- T one-to-one; what can be counted after T is exactly what can be counted before, seen through T.  Then a note m, ordinary after the contact,
is, as a function of the contents before the contact, ordinary before. -/
theorem note_learns_nothing (T : Z → Z') (into : ∀ f ∈ F', (fun z => f (T z)) ∈ F) (onto : ∀ f ∈ F, ∃ f' ∈ F', f = fun z => f' (T z))
    (m : Z' → ℝ) (om : Ordinary F' m) : Ordinary F (fun z => m (T z)) := by
  intro f hf; obtain ⟨f', hf', rfl⟩ := onto f hf; exact into _ (om f' hf')
/-- two bodies: as a function of body X (helper held at y) an ordinary function of the pair is ordinary -/
theorem slice_ordinary {X Y : Type} (FX : Set (X → ℝ)) (FY : Set (Y → ℝ)) (one : (fun _ => 1) ∈ FY) (sm : ∀ c : ℝ, ∀ g ∈ FY, (fun y => c * g y) ∈ FY)
    (m : X × Y → ℝ)
    (om : Ordinary {H : X × Y → ℝ | (∀ y, (fun x => H (x, y)) ∈ FX) ∧ ∀ x, (fun y => H (x, y)) ∈ FY} m) (y : Y) : Ordinary FX (fun x => m (x, y)) := by
  intro f hf
  have := (om (fun z => f z.1) ⟨fun _ => hf, fun x => by simpa using sm (f x) _ one⟩).1 y
  exact this
end note

/-! ### B. Distances that add: two ways of cutting one space into factors have a common refinement -/
section metric
variable {X Y U V : Type} (T : X × Y → U × V)
/-- N's: distances on the four factors (only the triangle rule in V's partner U and `zero ⇒ equal` in V are used).
If a and b have the same V-part, the corner with b's X and a's Y has it too. -/
theorem corner (NX : X → X → ℝ) (NY : Y → Y → ℝ) (NU : U → U → ℝ) (NV : V → V → ℝ)
    (add : ∀ a b, NX a.1 b.1 + NY a.2 b.2 = NU (T a).1 (T b).1 + NV (T a).2 (T b).2)
    (x0 : ∀ x, NX x x = 0) (y0 : ∀ y, NY y y = 0) (v0 : ∀ v, NV v v = 0) (vp : ∀ v v', 0 ≤ NV v v') (ve : ∀ v v', NV v v' = 0 → v = v')
    (tri : ∀ u u' u'', NU u u'' ≤ NU u u' + NU u' u'') (a b : X × Y) (h : (T a).2 = (T b).2) : (T (b.1, a.2)).2 = (T a).2 := by
  have p := add a b; have q := add a (b.1, a.2); have r := add (b.1, a.2) b
  simp only [x0, y0] at q r
  rw [h, v0] at p
  have t := tri (T a).1 (T (b.1, a.2)).1 (T b).1
  have n1 := vp (T a).2 (T (b.1, a.2)).2; have n2 := vp (T (b.1, a.2)).2 (T b).2
  exact (ve _ _ (by linarith)).symm
end metric

/-! ### C. The kernel of a space of countable functions -/
variable {X Y U V : Type} [Fintype X] [Fintype Y] [Fintype U] [Fintype V] [DecidableEq X] [DecidableEq Y] [DecidableEq U] [DecidableEq V]
/-- k is the kernel of F: k(x, ·) is countable and gives back every countable f -/
structure Kernel (F : Set (X → ℝ)) (k : X → X → ℝ) : Prop where
  mem : ∀ x, k x ∈ F
  rep : ∀ f ∈ F, ∀ x, ∑ w, k x w * f w = f x
theorem Kernel.unique {F : Set (X → ℝ)} {k l : X → X → ℝ} (hk : Kernel F k) (hl : Kernel F l) (x y : X) : k x y = l y x := by
  rw [← hl.rep _ (hk.mem x) y, ← hk.rep _ (hl.mem y) x]; exact Finset.sum_congr rfl fun w _ => mul_comm _ _
theorem kernel_exists (F : Submodule ℝ (X → ℝ)) : ∃ k, Kernel (F : Set (X → ℝ)) k := by
  let E := EuclideanSpace ℝ X
  let e : E ≃ₗ[ℝ] (X → ℝ) := WithLp.linearEquiv 2 ℝ (X → ℝ)
  let G : Submodule ℝ E := F.comap e.toLinearMap
  refine ⟨fun x => e (G.starProjection (EuclideanSpace.single x (1:ℝ))), ⟨fun x => ?_, fun f hf x => ?_⟩⟩
  · exact (Submodule.starProjection_apply_mem G _ : _ ∈ G)
  · have m : e.symm f ∈ G := by show e (e.symm f) ∈ F; simpa using hf
    have s : inner ℝ (G.starProjection (EuclideanSpace.single x (1:ℝ))) (e.symm f) = inner ℝ (EuclideanSpace.single x (1:ℝ)) (e.symm f) := by
      rw [Submodule.inner_starProjection_left_eq_right, Submodule.starProjection_eq_self_iff.2 m]
    rw [EuclideanSpace.inner_single_left] at s
    have t : inner ℝ (G.starProjection (EuclideanSpace.single x (1:ℝ))) (e.symm f) = ∑ w, e (G.starProjection (EuclideanSpace.single x (1:ℝ))) w * f w := by
      rw [PiLp.inner_apply]; exact Finset.sum_congr rfl fun w _ => by simp [e]; exact mul_comm _ _
    rw [← t, s]; simp; rfl

/-- **A kept relation always exists** (linked contents included): a one-to-one contact that keeps the countable functions keeps the kernel. -/
theorem kernel_kept {F : Set (X → ℝ)} {F' : Set (Y → ℝ)} {k : X → X → ℝ} {l : Y → Y → ℝ} (hk : Kernel F k) (hl : Kernel F' l) (T : X ≃ Y)
    (keep : ∀ H : Y → ℝ, H ∈ F' ↔ (fun z => H (T z)) ∈ F) (a b : X) : l (T a) (T b) = k a b := by
  have KT : Kernel F (fun a b => l (T a) (T b)) := by
    refine ⟨fun a => (keep _).1 (hl.mem (T a)), fun f hf a => ?_⟩
    have m : (fun w => f (T.symm w)) ∈ F' := (keep _).2 (by simpa using hf)
    have r := hl.rep _ m (T a); simp only [Equiv.symm_apply_apply] at r
    rw [← r]; exact Fintype.sum_equiv T _ _ fun w => by simp
  rw [KT.unique hk a b, hk.unique hk]
/-- an ordinary fact that tells x from y has kernel 0 between them -/
theorem ordinary_zero {F : Set (X → ℝ)} {k : X → X → ℝ} (hk : Kernel F k) (m : X → ℝ) (om : Ordinary F m) (x y : X) (h : m x ≠ m y) : k x y = 0 := by
  have a : m x * k x y = m y * k x y := by
    have e1 := hk.rep _ (om _ (hk.mem x)) y   -- Σ k(y,w) m(w) k(x,w) = m y k(x,y)
    have e2 := hk.rep _ (om _ (hk.mem y)) x   -- Σ k(x,w) m(w) k(y,w) = m x k(y,x)
    rw [hk.unique hk y x] at e2; rw [← e1, ← e2]; exact Finset.sum_congr rfl fun w _ => by ring
  exact (mul_eq_zero.1 (by linarith : (m x - m y) * k x y = 0)).resolve_left (sub_ne_zero.2 h)

/-- countable functions of a pair -/
def Pair (FX : Set (X → ℝ)) (FY : Set (Y → ℝ)) : Set (X × Y → ℝ) := {H | (∀ y, (fun x => H (x, y)) ∈ FX) ∧ ∀ x, (fun y => H (x, y)) ∈ FY}
theorem pair_kernel (FX : Submodule ℝ (X → ℝ)) (FY : Submodule ℝ (Y → ℝ)) {k : X → X → ℝ} {l : Y → Y → ℝ}
    (hk : Kernel (FX : Set (X → ℝ)) k) (hl : Kernel (FY : Set (Y → ℝ)) l) : Kernel (Pair (FX : Set (X → ℝ)) (FY : Set (Y → ℝ))) (fun a b => k a.1 b.1 * l a.2 b.2) := by
  constructor
  · intro a; constructor
    · intro y; have := FX.smul_mem (l a.2 y) (hk.mem a.1)
      have e : (fun x => (fun b : X × Y => k a.1 b.1 * l a.2 b.2) (x, y)) = l a.2 y • k a.1 := by funext x; simp [mul_comm]
      rw [e]; exact this
    · intro x; exact FY.smul_mem (k a.1 x) (hl.mem a.2)
  · intro H hH a
    rw [Fintype.sum_prod_type]
    have : ∀ x, ∑ y, k a.1 x * l a.2 y * H (x, y) = k a.1 x * H (x, a.2) := by
      intro x; rw [← hl.rep _ (hH.2 x) a.2, Finset.mul_sum]; exact Finset.sum_congr rfl fun y _ => by ring
    simp only [this]; exact hk.rep _ (hH.1 a.2) a.1

/-! ### D. From the kernel to an additive distance -/
/-- what is asked of one body: 1 is countable, contents are told apart, nothing but constants is ordinary -/
structure Body (F : Submodule ℝ (X → ℝ)) : Prop where
  one : (fun _ => (1:ℝ)) ∈ F
  sep : ∀ x x', (∀ f ∈ F, f x = f x') → x = x'
  prot : ∀ m : X → ℝ, Ordinary (F : Set (X → ℝ)) m → ∀ x x', m x = m x'
/-- normalised square of the kernel: 1 on the diagonal, below 1 elsewhere -/
noncomputable def c (k : X → X → ℝ) : Matrix X X ℝ := fun x y => k x y ^ 2 / (k x x * k y y)
variable {F : Submodule ℝ (X → ℝ)} {k : X → X → ℝ}
theorem k_symm (hk : Kernel (F : Set (X → ℝ)) k) (x y : X) : k x y = k y x := hk.unique hk x y
theorem k_diag (hk : Kernel (F : Set (X → ℝ)) k) (x : X) : k x x = ∑ w, k x w ^ 2 := by
  rw [← hk.rep _ (hk.mem x) x]; exact Finset.sum_congr rfl fun w _ => by ring
theorem k_pos (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) (x : X) : 0 < k x x := by
  have n : 0 ≤ k x x := by rw [k_diag hk]; exact Finset.sum_nonneg fun w _ => sq_nonneg _
  refine lt_of_le_of_ne n fun e => ?_
  rw [k_diag hk] at e
  have z := (Finset.sum_eq_zero_iff_of_nonneg fun w _ => sq_nonneg (k x w)).1 e.symm
  have := hk.rep _ B.one x
  rw [Finset.sum_eq_zero fun w _ => by simp [(pow_eq_zero_iff (by norm_num)).1 (z w (mem_univ w))]] at this
  exact zero_ne_one this
theorem c_nonneg (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) (x y : X) : 0 ≤ c k x y := div_nonneg (sq_nonneg _) (mul_pos (k_pos B hk x) (k_pos B hk y)).le
theorem c_self (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) (x : X) : c k x x = 1 := by
  have := (k_pos B hk x).ne'; unfold c; field_simp
theorem c_eq_one (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) {x y : X} (h : c k x y = 1) : x = y := by
  have px := k_pos B hk x; have py := k_pos B hk y
  have e : k x y ^ 2 = k x x * k y y := by unfold c at h; rwa [div_eq_one_iff_eq (mul_pos px py).ne'] at h
  -- the vector k(x,·)·k(y,y) − k(y,·)·k(x,y) has square sum 0
  have z : ∑ w, (k y y * k x w - k x y * k y w) ^ 2 = 0 := by
    have a : ∑ w, k x w * k y w = k x y := by
      have := hk.rep _ (hk.mem x) y; rw [← this]; exact Finset.sum_congr rfl fun w _ => mul_comm _ _
    have : ∑ w, (k y y * k x w - k x y * k y w) ^ 2 = k y y ^ 2 * ∑ w, k x w ^ 2 - 2 * (k y y * k x y) * ∑ w, k x w * k y w + k x y ^ 2 * ∑ w, k y w ^ 2 := by
      simp only [Finset.mul_sum]; rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun w _ => by ring
    rw [this, ← k_diag hk x, ← k_diag hk y, a]; linear_combination (-k y y) * e
  have z' := (Finset.sum_eq_zero_iff_of_nonneg fun w _ => sq_nonneg (k y y * k x w - k x y * k y w)).1 z
  have pr : ∀ f ∈ F, k y y * f x = k x y * f y := by
    intro f hf
    rw [← hk.rep f hf x, ← hk.rep f hf y, Finset.mul_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun w _ => ?_
    have := (pow_eq_zero_iff (by norm_num)).1 (z' w (mem_univ w)); linear_combination f w * this
  refine B.sep x y fun f hf => ?_
  have o := pr _ B.one; have q := pr f hf
  rw [mul_one, mul_one] at o; rw [← o] at q; exact mul_left_cancel₀ py.ne' q
/-- no ordinary part ⇒ chains of non-zero kernel entries join everything; one length n does for all -/
theorem reach (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) : ∃ n₀, ∀ n ≥ n₀, ∀ x y, 0 < (c k ^ n) x y := by
  have nn : ∀ n x y, 0 ≤ (c k ^ n) x y := by
    intro n; induction n with
    | zero => intro x y; rw [pow_zero, Matrix.one_apply]; split_ifs <;> norm_num
    | succ n ih => intro x y; rw [pow_succ, Matrix.mul_apply]; exact Finset.sum_nonneg fun w _ => mul_nonneg (ih x w) (c_nonneg B hk w y)
  have st : ∀ n x w y, 0 < (c k ^ n) x w → 0 < c k w y → 0 < (c k ^ (n+1)) x y := by
    intro n x w y a b; rw [pow_succ, Matrix.mul_apply]
    exact lt_of_lt_of_le (mul_pos a b) (Finset.single_le_sum (f := fun w => (c k ^ n) x w * c k w y) (fun w _ => mul_nonneg (nn n x w) (c_nonneg B hk w y)) (mem_univ w))
  have up : ∀ n m x y, n ≤ m → 0 < (c k ^ n) x y → 0 < (c k ^ m) x y := by
    intro n m x y h p; induction h with
    | refl => exact p
    | step _ ih => exact st _ x y y ih (by rw [c_self B hk]; norm_num)
  have all : ∀ x y, ∃ n, 0 < (c k ^ n) x y := by
    intro x
    classical
    let m : X → ℝ := fun y => if ∃ n, 0 < (c k ^ n) x y then 1 else 0
    have zero : ∀ w y, m w = 1 → m y = 0 → k w y = 0 := by
      intro w y hw hy
      have a : ∃ n, 0 < (c k ^ n) x w := by by_contra h; simp [m, h] at hw
      have b : ¬ ∃ n, 0 < (c k ^ n) x y := by intro h; simp [m, h] at hy
      obtain ⟨n, a⟩ := a
      by_contra h
      exact b ⟨n+1, st n x w y a (div_pos (by positivity) (mul_pos (k_pos B hk w) (k_pos B hk y)))⟩
    have m01 : ∀ w, m w = 1 ∨ m w = 0 := by intro w; simp only [m]; split_ifs <;> simp
    have om : Ordinary (F : Set (X → ℝ)) m := by
      intro f hf
      have : (fun z => m z * f z) = ∑ w, (m w * f w) • k w := by
        funext y; rw [Finset.sum_apply]; simp only [Pi.smul_apply, smul_eq_mul]
        rcases m01 y with h | h
        · rw [h, one_mul, ← hk.rep f hf y]; refine Finset.sum_congr rfl fun w _ => ?_
          rcases m01 w with g | g
          · rw [g, k_symm hk y w]; ring
          · rw [g, zero y w h g]; ring
        · rw [h, zero_mul]; symm; refine Finset.sum_eq_zero fun w _ => ?_
          rcases m01 w with g | g
          · rw [zero w y g h]; ring
          · rw [g]; ring
      show _ ∈ F; rw [this]; exact Submodule.sum_mem _ fun w _ => F.smul_mem _ (hk.mem w)
    intro y
    have := B.prot m om x y
    have mx : m x = 1 := by have : ∃ n, 0 < (c k ^ n) x x := ⟨0, by simp⟩; simp [m, this]
    by_contra h; rw [mx] at this; simp [m, h] at this
  choose n hn using all
  refine ⟨∑ x, ∑ y, n x y, fun N hN x y => up (n x y) N x y ?_ (hn x y)⟩
  exact ((Finset.single_le_sum (f := fun y => n x y) (fun _ _ => Nat.zero_le _) (mem_univ y)).trans
    (Finset.single_le_sum (f := fun x => ∑ y, n x y) (fun _ _ => Nat.zero_le _) (mem_univ x))).trans hN
/-- cross ratio of two columns, seen from two places -/
noncomputable def cr (M : Matrix X X ℝ) (x x' : X) (p : X × X) : ℝ := Real.log (M p.1 x) - Real.log (M p.1 x') - (Real.log (M p.2 x) - Real.log (M p.2 x'))
/-- the distance: the largest cross ratio -/
noncomputable def dist (M : Matrix X X ℝ) (x x' : X) : ℝ := ⨆ p : X × X, cr M x x' p
theorem bdd (M : Matrix X X ℝ) (x x' : X) : BddAbove (Set.range (cr M x x')) := Set.Finite.bddAbove (Set.finite_range _)
theorem dist_self (M : Matrix X X ℝ) (x : X) : dist M x x = 0 := by
  have : Nonempty X := ⟨x⟩; unfold dist cr; simp
theorem dist_nonneg (M : Matrix X X ℝ) (x x' : X) : 0 ≤ dist M x x' :=
  le_trans (by simp [cr]) (le_ciSup (bdd M x x') (x, x))
theorem dist_tri (M : Matrix X X ℝ) (x y z : X) : dist M x z ≤ dist M x y + dist M y z := by
  have : Nonempty (X × X) := ⟨(x, x)⟩
  refine ciSup_le fun p => ?_
  have a := le_ciSup (bdd M x y) p; have b := le_ciSup (bdd M y z) p
  have : cr M x z p = cr M x y p + cr M y z p := by unfold cr; ring
  unfold dist; linarith
/-- equal to 0 only for equal contents -/
theorem ker_pow (A : Matrix X X ℝ) (As : Aᵀ = A) (n : ℕ) (v : X → ℝ) (h : (A ^ n) *ᵥ v = 0) : A *ᵥ v = 0 ∨ n = 0 := by
  have sq : ∀ (C : Matrix X X ℝ), Cᵀ = C → ∀ v : X → ℝ, C *ᵥ (C *ᵥ v) = 0 → C *ᵥ v = 0 := by
    intro C Cs v h
    have : (C *ᵥ v) ⬝ᵥ (C *ᵥ v) = 0 := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Cs, h, zero_dotProduct]
    funext i; have q := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg ((C *ᵥ v) i))).1 this i (mem_univ i); exact mul_self_eq_zero.1 q
  have key : ∀ n, ∀ v : X → ℝ, (A ^ (n+1)) *ᵥ v = 0 → A *ᵥ v = 0 := by
    intro n; induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro v h
      rcases Nat.eq_zero_or_pos n with rfl | pos
      · simpa using h
      · -- A^(n+1) v = 0 ⇒ A (A (A^(n-1) v)) = 0 ⇒ A^n v = 0
        obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        refine ih m (by omega) v ?_
        have : A *ᵥ (A *ᵥ ((A ^ m) *ᵥ v)) = 0 := by
          have p : A ^ (m + 1 + 1) = A * A * A ^ m := by rw [pow_succ', pow_succ', mul_assoc]
          rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← p]; exact h
        have := sq A As _ this; rwa [Matrix.mulVec_mulVec, ← pow_succ'] at this
  cases n with
  | zero => exact Or.inr rfl
  | succ n => exact Or.inl (key n v h)
theorem dist_zero (B : Body F) (hk : Kernel (F : Set (X → ℝ)) k) {n : ℕ} (n0 : n ≠ 0) (pos : ∀ x y, 0 < (c k ^ n) x y) {x x' : X} (h : dist (c k ^ n) x x' = 0) : x = x' := by
  let M := c k ^ n
  have le : ∀ p, cr M x x' p ≤ 0 := fun p => h ▸ le_ciSup (bdd M x x') p
  have eq : ∀ w, Real.log (M w x) - Real.log (M w x') = Real.log (M x x) - Real.log (M x x') := by
    intro w; have a := le (w, x); have b := le (x, w); unfold cr at a b; simp only at a b; linarith
  let l := M x x / M x x'
  have lp : 0 < l := div_pos (pos x x) (pos x x')
  have col : ∀ w, M w x = l * M w x' := by
    intro w
    have : Real.log (M w x) = Real.log (l * M w x') := by
      rw [Real.log_mul lp.ne' (pos w x').ne', Real.log_div (pos x x).ne' (pos x x').ne']; linarith [eq w]
    exact Real.log_injOn_pos (pos w x) (mul_pos lp (pos w x')) this
  have sym : (c k)ᵀ = c k := by ext a b; simp only [Matrix.transpose_apply, c]; rw [k_symm hk b a, mul_comm (k b b)]
  have v0 : M *ᵥ (Pi.single x 1 - l • Pi.single x' 1) = 0 := by
    funext w; rw [Matrix.mulVec_sub, Matrix.mulVec_smul]; simp [col w]
  rcases ker_pow (c k) sym n _ v0 with h | h
  · have e : ∀ w, c k w x = l * c k w x' := by
      intro w; have := congrFun h w; rw [Matrix.mulVec_sub, Matrix.mulVec_smul] at this; simp at this; linarith
    have a := e x; have b := e x'
    rw [c_self B hk] at a b
    have s : c k x' x = c k x x' := by have := congrFun (congrFun sym x) x'; simpa using this
    have l1 : l = 1 := by have : l * l = 1 := by nlinarith
                          nlinarith
    exact (c_eq_one B hk (by rw [← s, b, l1]; norm_num)).symm ▸ rfl
  · exact (n0 h).elim

/-! ### E. Two bodies -/
theorem c_pair (k : X → X → ℝ) (l : Y → Y → ℝ) : c (fun a b : X × Y => k a.1 b.1 * l a.2 b.2) = Matrix.kroneckerMap (· * ·) (c k) (c l) := by
  ext a b; simp only [c, Matrix.kroneckerMap_apply]; rw [div_mul_div_comm]; congr 1 <;> ring
theorem kron_pow (A : Matrix X X ℝ) (C : Matrix Y Y ℝ) (n : ℕ) : (Matrix.kroneckerMap (· * ·) A C) ^ n = Matrix.kroneckerMap (· * ·) (A ^ n) (C ^ n) := by
  induction n with
  | zero => simp only [pow_zero]; exact (Matrix.one_kronecker_one).symm
  | succ n ih => rw [pow_succ, pow_succ, pow_succ, ih]; exact (Matrix.mul_kronecker_mul _ _ _ _).symm
theorem dist_pair (A : Matrix X X ℝ) (C : Matrix Y Y ℝ) (pa : ∀ x y, 0 < A x y) (pc : ∀ x y, 0 < C x y) (a b : X × Y) :
    dist (Matrix.kroneckerMap (· * ·) A C) a b = dist A a.1 b.1 + dist C a.2 b.2 := by
  have : Nonempty (X × X) := ⟨(a.1, a.1)⟩; have : Nonempty (Y × Y) := ⟨(a.2, a.2)⟩; have : Nonempty ((X × Y) × (X × Y)) := ⟨(a, a)⟩
  have e : ∀ p : (X × Y) × (X × Y), cr (Matrix.kroneckerMap (· * ·) A C) a b p = cr A a.1 b.1 (p.1.1, p.2.1) + cr C a.2 b.2 (p.1.2, p.2.2) := by
    intro p; simp only [cr, Matrix.kroneckerMap_apply]
    rw [Real.log_mul (pa _ _).ne' (pc _ _).ne', Real.log_mul (pa _ _).ne' (pc _ _).ne', Real.log_mul (pa _ _).ne' (pc _ _).ne', Real.log_mul (pa _ _).ne' (pc _ _).ne']; ring
  apply le_antisymm
  · refine ciSup_le fun p => ?_; rw [e]; exact add_le_add (le_ciSup (bdd A _ _) _) (le_ciSup (bdd C _ _) _)
  · obtain ⟨p, hp⟩ := exists_eq_ciSup_of_finite (f := cr A a.1 b.1); obtain ⟨q, hq⟩ := exists_eq_ciSup_of_finite (f := cr C a.2 b.2)
    have := le_ciSup (bdd (Matrix.kroneckerMap (· * ·) A C) a b) ((p.1, q.1), (p.2, q.2))
    rw [e] at this; unfold dist at *; rw [← hp, ← hq]; exact this
/-! AX. Everything above is KR's `Parts.lean`, unchanged. New: KR proves only the corner property; here is the exchange of parts itself. -/
theorem dist_symm (M : Matrix X X ℝ) (x y : X) : dist M x y = dist M y x :=
  (Equiv.prodComm X X).iSup_congr fun p => by simp only [cr, Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap]; ring
structure Dist (N : X → X → ℝ) : Prop where
  self : ∀ x, N x x = 0
  pos : ∀ x y, 0 ≤ N x y
  eq : ∀ x y, N x y = 0 → x = y
  symm : ∀ x y, N x y = N y x
  tri : ∀ x y z, N x z ≤ N x y + N y z
/-- if x and x' give the second body the same contents beside ONE y, they do so beside every y' -/
theorem parallel {U V : Type} (T : X × Y → U × V) {NX : X → X → ℝ} {NY : Y → Y → ℝ} {NU : U → U → ℝ} {NV : V → V → ℝ}
    (add : ∀ a b, NX a.1 b.1 + NY a.2 b.2 = NU (T a).1 (T b).1 + NV (T a).2 (T b).2) (x0 : ∀ x, NX x x = 0) (xs : ∀ x y, NX x y = NX y x) (y0 : ∀ y, NY y y = 0) (v0 : ∀ v, NV v v = 0) (vp : ∀ v w, 0 ≤ NV v w) (ve : ∀ v w, NV v w = 0 → v = w)
    (us : ∀ u v, NU u v = NU v u) (vs : ∀ u v, NV u v = NV v u) (ut : ∀ u v w, NU u w ≤ NU u v + NU v w) (vt : ∀ u v w, NV u w ≤ NV u v + NV v w)
    (x x' : X) (y y' : Y) (h : (T (x, y)).2 = (T (x', y)).2) : (T (x, y')).2 = (T (x', y')).2 := by
  have e1 := add (x, y) (x', y); have e2 := add (x, y') (x', y'); have e3 := add (x, y) (x, y'); have e4 := add (x', y) (x', y')
  have e5 := add (x, y) (x', y'); have e6 := add (x', y) (x, y')
  simp only [x0, y0, h, v0] at e1 e2 e3 e4 e5 e6
  have t1 := ut (T (x, y)).1 (T (x, y')).1 (T (x', y')).1; have t2 := vt (T (x', y)).2 (T (x, y')).2 (T (x', y')).2
  have t3 := ut (T (x', y)).1 (T (x', y')).1 (T (x, y')).1; have t4 := vt (T (x', y)).2 (T (x', y')).2 (T (x, y')).2
  have s1 := us (T (x', y')).1 (T (x, y')).1; have s2 := vs (T (x', y')).2 (T (x, y')).2; have s3 := xs x x'
  have p := vp (T (x, y')).2 (T (x', y')).2
  exact ve _ _ (by linarith)
theorem additive {FX : Submodule ℝ (X → ℝ)} {FY : Submodule ℝ (Y → ℝ)} {FU : Submodule ℝ (U → ℝ)} {FV : Submodule ℝ (V → ℝ)}
    (BX : Body FX) (BY : Body FY) (BU : Body FU) (BV : Body FV) (T : X × Y ≃ U × V)
    (keep : ∀ H : U × V → ℝ, H ∈ Pair (FU : Set (U → ℝ)) (FV : Set (V → ℝ)) ↔ (fun z => H (T z)) ∈ Pair (FX : Set (X → ℝ)) (FY : Set (Y → ℝ)))
    : ∃ (NX : X → X → ℝ) (NY : Y → Y → ℝ) (NU : U → U → ℝ) (NV : V → V → ℝ), (∀ a b, NX a.1 b.1 + NY a.2 b.2 = NU (T a).1 (T b).1 + NV (T a).2 (T b).2) ∧
      Dist NX ∧ Dist NY ∧ Dist NU ∧ Dist NV := by
  obtain ⟨kx, hx⟩ := kernel_exists FX; obtain ⟨ky, hy⟩ := kernel_exists FY; obtain ⟨ku, hu⟩ := kernel_exists FU; obtain ⟨kv, hv⟩ := kernel_exists FV
  have KX := pair_kernel FX FY hx hy; have KU := pair_kernel FU FV hu hv
  have same : ∀ a b : X × Y, kx a.1 b.1 * ky a.2 b.2 = ku (T a).1 (T b).1 * kv (T a).2 (T b).2 := fun a b => (kernel_kept KX KU T keep a b).symm
  have cs : c (fun a b : X × Y => kx a.1 b.1 * ky a.2 b.2) = (c (fun a b : U × V => ku a.1 b.1 * kv a.2 b.2)).submatrix T T := by
    ext a b; simp only [c, Matrix.submatrix_apply, same]
  obtain ⟨n1, h1⟩ := reach BX hx; obtain ⟨n2, h2⟩ := reach BY hy; obtain ⟨n3, h3⟩ := reach BU hu; obtain ⟨n4, h4⟩ := reach BV hv
  let n := n1 + n2 + n3 + n4 + 1
  have p1 := h1 n (by omega); have p2 := h2 n (by omega); have p3 := h3 n (by omega); have p4 := h4 n (by omega)
  have ps : ∀ m, (c (fun a b : X × Y => kx a.1 b.1 * ky a.2 b.2)) ^ m = ((c (fun a b : U × V => ku a.1 b.1 * kv a.2 b.2)) ^ m).submatrix T T := by
    intro m; induction m with
    | zero => ext a b; simp [Matrix.one_apply]
    | succ m ih => rw [pow_succ, pow_succ, ih, cs, Matrix.submatrix_mul_equiv]
  have tr : ∀ a b, dist ((c (fun a b : X × Y => kx a.1 b.1 * ky a.2 b.2)) ^ n) a b = dist ((c (fun a b : U × V => ku a.1 b.1 * kv a.2 b.2)) ^ n) (T a) (T b) := by
    intro a b; rw [ps]; unfold dist
    exact Equiv.iSup_congr (T.prodCongr T) (fun p => by simp [cr])
  have add : ∀ a b : X × Y, dist (c kx ^ n) a.1 b.1 + dist (c ky ^ n) a.2 b.2 = dist (c ku ^ n) (T a).1 (T b).1 + dist (c kv ^ n) (T a).2 (T b).2 := by
    intro a b
    rw [← dist_pair _ _ p1 p2, ← dist_pair _ _ p3 p4, ← kron_pow, ← kron_pow, ← c_pair, ← c_pair, tr]
  have D {W : Type} [Fintype W] [DecidableEq W] {F : Submodule ℝ (W → ℝ)} {k : W → W → ℝ} (B : Body F) (hk : Kernel (F : Set (W → ℝ)) k) (p : ∀ x y, 0 < (c k ^ n) x y) : Dist (dist (c k ^ n)) :=
    ⟨dist_self _, dist_nonneg _, fun _ _ h => dist_zero B hk (by omega) p h, dist_symm _, dist_tri _⟩
  exact ⟨_, _, _, _, add, D BX hx p1, D BY hy p2, D BU hu p3, D BV hv p4⟩
/-- **Exchange of parts, in full.**  Same premises.  Which x's give the second body the same contents doesn't depend on y; which y's do doesn't depend on x; likewise for the first body.
With KR's corner property and one-to-one this is the cut of X and of Y into two parts each. -/
theorem exchange_full {FX : Submodule ℝ (X → ℝ)} {FY : Submodule ℝ (Y → ℝ)} {FU : Submodule ℝ (U → ℝ)} {FV : Submodule ℝ (V → ℝ)}
    (BX : Body FX) (BY : Body FY) (BU : Body FU) (BV : Body FV) (T : X × Y ≃ U × V)
    (keep : ∀ H : U × V → ℝ, H ∈ Pair (FU : Set (U → ℝ)) (FV : Set (V → ℝ)) ↔ (fun z => H (T z)) ∈ Pair (FX : Set (X → ℝ)) (FY : Set (Y → ℝ)))
    (x x' : X) (y y' : Y) : ((T (x, y)).2 = (T (x', y)).2 → (T (x, y')).2 = (T (x', y')).2) ∧ ((T (x, y)).1 = (T (x', y)).1 → (T (x, y')).1 = (T (x', y')).1) ∧
      ((T (x, y)).2 = (T (x, y')).2 → (T (x', y)).2 = (T (x', y')).2) ∧ ((T (x, y)).1 = (T (x, y')).1 → (T (x', y)).1 = (T (x', y')).1) := by
  obtain ⟨NX, NY, NU, NV, add, DX, DY, DU, DV⟩ := additive BX BY BU BV T keep
  have sw : ∀ a b, NX a.1 b.1 + NY a.2 b.2 = NV (T a).2 (T b).2 + NU (T a).1 (T b).1 := fun a b => by rw [add, add_comm]
  have fl : ∀ a b : Y × X, NY a.1 b.1 + NX a.2 b.2 = NU (T a.swap).1 (T b.swap).1 + NV (T a.swap).2 (T b.swap).2 := fun a b => by rw [← add]; exact add_comm _ _
  refine ⟨parallel T add DX.self DX.symm DY.self DV.self DV.pos DV.eq DU.symm DV.symm DU.tri DV.tri x x' y y', parallel (fun z => (T z).swap) sw DX.self DX.symm DY.self DU.self DU.pos DU.eq DV.symm DU.symm DV.tri DU.tri x x' y y',
    parallel (fun z => T z.swap) fl DY.self DY.symm DX.self DV.self DV.pos DV.eq DU.symm DV.symm DU.tri DV.tri y y' x x',
    parallel (fun z => (T z.swap).swap) (fun a b => by rw [fl, add_comm]; rfl) DY.self DY.symm DX.self DU.self DU.pos DU.eq DV.symm DU.symm DV.tri DU.tri y y' x x'⟩
end Parts
#print axioms Parts.additive
#print axioms Parts.exchange_full
