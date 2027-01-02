import Mathlib

/-!
# A one-to-one tensor rule with exactly kept constraints (D15/PROOFS.md, P1 and P2)

`h`, `p` are symmetric 3x3 tensors of fields.  One tick: `h' = h + 2p - δ tr p`,
`p' = p - inc(f(h'))`, `inc(f)_ij = ε_ikl ε_jmn D_k D_m f_ln`.

**Staggered places.**  D15 puts `xx, yy, zz` on the corners of the net and `xy, yz, zx` on the
middles of the squares, and `D_i` is the difference between neighbouring places.  Here all
places lie in one finer net `ℤ³` counted in *half cells*: corners have three even coordinates, the
middle of an `xy` square has `n₀, n₁` odd and `n₂` even, and `D_i f(n) = f(n+e_i) - f(n-e_i)`.
`step_onPlaces` proves that the rule keeps every component on its own places.
The general results hold for any commuting additive operators `D_i` on any abelian group of fields.
-/

namespace GravityTensorRule

/-- The sign of the permutation `(i,j,k)`, or 0. -/
def eps (i j k : Fin 3) : ℤ :=
  (![![![0, 0, 0], ![0, 0, 1], ![0, -1, 0]],
    ![![0, 0, -1], ![0, 0, 0], ![1, 0, 0]],
    ![![0, 1, 0], ![-1, 0, 0], ![0, 0, 0]]] : Fin 3 → Fin 3 → Fin 3 → ℤ) i j k

/-- Tensors with entries in `M`. -/
abbrev Tensor (M : Type*) := Fin 3 → Fin 3 → M

section general
variable {M : Type*} [AddCommGroup M] (D : Fin 3 → M →+ M)

/-- Trace. -/
def tr (h : Tensor M) : M := ∑ i, h i i

/-- `∑ D_k D_k`. -/
def lap (x : M) : M := ∑ k, D k (D k x)

/-- `inc(f)_ij = ε_ikl ε_jmn D_k D_m f_ln`. -/
def inc (f : Tensor M) : Tensor M := fun i j =>
  ∑ k, ∑ l, ∑ m, ∑ n, (eps i k l * eps j m n) • D k (D m (f l n))

/-- The three divergences `V_j = ∑_i D_i p_ij`. -/
def div (p : Tensor M) (j : Fin 3) : M := ∑ i, D i (p i j)

/-- The scalar constraint `s(h) = ∑_ij D_i D_j h_ij - Lap tr h`. -/
def scal (h : Tensor M) : M := ∑ i, ∑ j, D i (D j (h i j)) - lap D (tr h)

/-- `h + 2p - δ tr p`. -/
def push (h p : Tensor M) : Tensor M := fun i j => h i j + 2 • p i j - if i = j then tr p else 0

/-- One tick, for *any* function `f` of `h'`. -/
def step (f : Tensor M → Tensor M) (s : Tensor M × Tensor M) : Tensor M × Tensor M :=
  (push s.1 s.2, fun i j => s.2 i j - inc D (f (push s.1 s.2)) i j)

/-- One tick back. -/
def back (f : Tensor M → Tensor M) (s : Tensor M × Tensor M) : Tensor M × Tensor M :=
  let p : Tensor M := fun i j => s.2 i j + inc D (f s.1) i j
  (fun i j => s.1 i j - 2 • p i j + if i = j then tr p else 0, p)

/-- **P1: one-to-one, with explicit inverse**, for any `f`. -/
theorem back_step (f : Tensor M → Tensor M) (s : Tensor M × Tensor M) :
    back D f (step D f s) = s ∧ step D f (back D f s) = s := by
  constructor
  · have hp : (fun i j => (step D f s).2 i j + inc D (f (step D f s).1) i j) = s.2 := by
      funext i j; simp only [step]; abel
    refine Prod.ext ?_ hp
    simp only [back, hp]
    funext i j; simp only [step, push]; abel
  · have hh : push (back D f s).1 (back D f s).2 = s.1 := by
      funext i j; simp only [push, back]; abel
    refine Prod.ext hh ?_
    simp only [step, hh]
    funext i j; simp only [back]; abel

variable {D}

/-- `D_i inc_ij = 0`. -/
theorem div_inc (hD : ∀ i j x, D i (D j x) = D j (D i x)) (f : Tensor M) (j : Fin 3) :
    div D (inc D f) j = 0 := by
  have c10 := hD 1 0
  have c20 := hD 2 0
  have c21 := hD 2 1
  fin_cases j <;>
    simp [div, inc, Fin.sum_univ_three, eps, c10, c20, c21] <;> abel

/-- **P1: the three divergences are kept exactly**, for any `f`. -/
theorem div_kept (hD : ∀ i j x, D i (D j x) = D j (D i x)) (f : Tensor M → Tensor M)
    (s : Tensor M × Tensor M) (j : Fin 3) : div D (step D f s).2 j = div D s.2 j := by
  have h := div_inc hD (f (push s.1 s.2)) j
  simp only [div] at h ⊢
  simp only [step, map_sub, Finset.sum_sub_distrib, h, sub_zero]

/-- **P1: the scalar constraint** obeys `s' = s + 2 ∑_j D_j V_j`, for any `f`. -/
theorem scal_step (hD : ∀ i j x, D i (D j x) = D j (D i x)) (f : Tensor M → Tensor M)
    (s : Tensor M × Tensor M) :
    scal D (step D f s).1 = scal D s.1 + 2 • ∑ j, D j (div D s.2 j) := by
  have c10 := hD 1 0
  have c20 := hD 2 0
  have c21 := hD 2 1
  simp only [step, push, scal, div, lap, tr, Fin.sum_univ_three, map_add, map_sub, map_nsmul,
    c10, c20, c21, if_true, Fin.isValue, show (0 : Fin 3) ≠ 1 by decide,
    show (0 : Fin 3) ≠ 2 by decide, show (1 : Fin 3) ≠ 0 by decide, show (1 : Fin 3) ≠ 2 by decide,
    show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide, if_false, map_zero]
  abel

/-- **Constraints that hold at the start hold for ever**, for any `f`, rounding included. -/
theorem constraints_for_ever (hD : ∀ i j x, D i (D j x) = D j (D i x))
    (f : Tensor M → Tensor M) (s : Tensor M × Tensor M) (h0 : scal D s.1 = 0)
    (hV : ∀ j, div D s.2 j = 0) (t : ℕ) :
    scal D ((step D f)^[t] s).1 = 0 ∧ ∀ j, div D ((step D f)^[t] s).2 j = 0 := by
  induction t with
  | zero => exact ⟨h0, hV⟩
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    exact ⟨by rw [scal_step hD, ih.1]; simp [ih.2], fun j => by rw [div_kept hD, ih.2]⟩

/-- What P1 says of a choice of `f`: the rule is one-to-one, keeps the three divergences for every
start, and keeps `s = 0`, `V = 0` for ever. -/
def KeepsConstraints (D : Fin 3 → M →+ M) (f : Tensor M → Tensor M) : Prop :=
  Function.Bijective (step D f) ∧ (∀ s j, div D (step D f s).2 j = div D s.2 j) ∧
  ∀ s, scal D s.1 = 0 → (∀ j, div D s.2 j = 0) → ∀ t,
    scal D ((step D f)^[t] s).1 = 0 ∧ ∀ j, div D ((step D f)^[t] s).2 j = 0

/-- **P1**, for *any* `f`. -/
theorem constraints_kept (hD : ∀ i j x, D i (D j x) = D j (D i x)) (f : Tensor M → Tensor M) :
    KeepsConstraints D f :=
  ⟨Function.bijective_iff_has_inverse.2 ⟨back D f, fun s => (back_step D f s).1,
      fun s => (back_step D f s).2⟩, div_kept hD f, constraints_for_ever hD f⟩

/-- `inc` of a symmetric tensor, written out. -/
theorem inc_eq (hD : ∀ i j x, D i (D j x) = D j (D i x)) {h : Tensor M}
    (hs : ∀ i j, h i j = h j i) (i j : Fin 3) :
    inc D h i j = -lap D (h i j) + D i (div D h j) + D j (div D h i) - D i (D j (tr h))
      + if i = j then lap D (tr h) - ∑ k, ∑ l, D k (D l (h k l)) else 0 := by
  have c10 := hD 1 0
  have c20 := hD 2 0
  have c21 := hD 2 1
  have s10 := hs 1 0
  have s20 := hs 2 0
  have s21 := hs 2 1
  fin_cases i <;> fin_cases j <;>
    simp [inc, div, lap, tr, Fin.sum_univ_three, eps, c10, c20, c21, s10, s20, s21] <;> abel

/-- `inc` of a symmetric tensor is symmetric, so the rule keeps symmetric tensors symmetric if `f`
does. -/
theorem step_symm (hD : ∀ i j x, D i (D j x) = D j (D i x)) {f : Tensor M → Tensor M}
    (hf : ∀ h : Tensor M, (∀ i j, h i j = h j i) → ∀ i j, f h i j = f h j i)
    {s : Tensor M × Tensor M} (h1 : ∀ i j, s.1 i j = s.1 j i) (h2 : ∀ i j, s.2 i j = s.2 j i) :
    (∀ i j, (step D f s).1 i j = (step D f s).1 j i) ∧
      ∀ i j, (step D f s).2 i j = (step D f s).2 j i := by
  have a : ∀ i j, push s.1 s.2 i j = push s.1 s.2 j i := fun i j => by
    simp only [push, h1 i j, h2 i j, eq_comm (a := i)]
  refine ⟨a, fun i j => ?_⟩
  have b := hf _ a
  simp only [step]
  rw [h2 i j, inc_eq hD b, inc_eq hD b, b i j, hD i j (tr _)]
  simp only [eq_comm (a := i)]
  abel

/-- Symmetric, transverse and traceless. -/
structure TT (D : Fin 3 → M →+ M) (h : Tensor M) : Prop where
  symm : ∀ i j, h i j = h j i
  div : ∀ j, div D h j = 0
  tr : tr h = 0

/-- On a transverse traceless tensor `inc = -Lap`. -/
lemma TT.inc (hD : ∀ i j x, D i (D j x) = D j (D i x)) {h : Tensor M} (hh : TT D h)
    (i j : Fin 3) : inc D h i j = -lap D (h i j) := by
  have e : ∑ k, ∑ l, D k (D l (h k l)) = 0 := by
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [← map_sum]
    have := hh.div k
    rw [GravityTensorRule.div] at this
    rw [Finset.sum_congr rfl fun l _ => by rw [hh.symm k l], this, map_zero]
  rw [inc_eq hD hh.symm, hh.div, hh.div, hh.tr, e]
  simp [lap]

variable [Module ℚ M]

/-- **P2, general form.**  `f = h/6`; `h` and `p` transverse and traceless.  Then they stay so, and
two ticks give `h'' = 2h' - h + (1/3) Lap h'`, component by component. -/
theorem free_waves (hD : ∀ i j x, D i (D j x) = D j (D i x)) {h p : Tensor M} (hh : TT D h)
    (hp : TT D p) :
    let f : Tensor M → Tensor M := fun h i j => (1 / 6 : ℚ) • h i j
    TT D (step D f (h, p)).1 ∧ TT D (step D f (h, p)).2 ∧
      ∀ i j, ((step D f)^[2] (h, p)).1 i j
        = (2 : ℚ) • (step D f (h, p)).1 i j - h i j
          + (1 / 3 : ℚ) • lap D ((step D f (h, p)).1 i j) := by
  intro f
  have e1 : push h p = fun i j => h i j + 2 • p i j := by
    funext i j; simp only [push, hp.tr, ite_self, sub_zero]
  have t1 : TT D (push h p) := by
    rw [e1]
    refine ⟨fun i j => by rw [hh.symm, hp.symm], fun j => ?_, ?_⟩
    · have a := hh.div j
      have b := hp.div j
      simp only [GravityTensorRule.div] at a b ⊢
      simp only [map_add, map_nsmul, Finset.sum_add_distrib, ← Finset.smul_sum, a, b, smul_zero,
        add_zero]
    · have a := hh.tr
      have b := hp.tr
      simp only [GravityTensorRule.tr] at a b ⊢
      simp only [Finset.sum_add_distrib, ← Finset.smul_sum, a, b, smul_zero, add_zero]
  have inc6 : ∀ i j, inc D (f (push h p)) i j = -((1 / 6 : ℚ) • lap D (push h p i j)) := by
    intro i j
    rw [← smul_neg, ← t1.inc hD]
    simp only [inc, f, map_rat_smul, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ =>
      Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
    rw [smul_comm]
  have trlap : tr (fun i j => lap D (push h p i j)) = 0 := by
    have a := t1.tr
    simp only [GravityTensorRule.tr, lap] at a ⊢
    rw [Finset.sum_comm]
    simp only [← map_sum, a, map_zero, Finset.sum_const_zero]
  have t2 : TT D (step D f (h, p)).2 := by
    refine ⟨fun i j => ?_, fun j => ?_, ?_⟩
    · simp only [step, inc6]; rw [hp.symm i j, t1.symm i j]
    · rw [div_kept hD]; exact hp.div j
    · have b := hp.tr
      simp only [GravityTensorRule.tr] at b trlap ⊢
      simp only [step, inc6, sub_neg_eq_add, Finset.sum_add_distrib, ← Finset.smul_sum, b, trlap,
        smul_zero, add_zero]
  refine ⟨t1, t2, fun i j => ?_⟩
  have two : ((step D f)^[2] (h, p)).1 i j
      = (step D f (h, p)).1 i j + 2 • (step D f (h, p)).2 i j := by
    change push (step D f (h, p)).1 (step D f (h, p)).2 i j = _
    simp only [push, t2.tr, ite_self, sub_zero]
  rw [two]
  simp only [step, inc6]
  have e2 : push h p i j = h i j + 2 • p i j := by rw [e1]
  have e3 : (2 : ℕ) • p i j = push h p i j - h i j := by rw [e2]; abel
  rw [sub_neg_eq_add, smul_add, e3]
  module

end general

/-! ### The net -/

/-- Places, in half cells. -/
abbrev Place := Fin 3 → ℤ

section net
variable {R : Type*} [AddCommGroup R]

/-- Difference between the two neighbouring places along axis `i`. -/
def Dnet (i : Fin 3) : (Place → R) →+ (Place → R) where
  toFun f n := f (n + Pi.single i 1) - f (n - Pi.single i 1)
  map_zero' := by funext n; simp
  map_add' f g := by funext n; simp only [Pi.add_apply]; abel

lemma Dnet_comm (i j : Fin 3) (f : Place → R) : Dnet i (Dnet j f) = Dnet j (Dnet i f) := by
  funext n
  change (f _ - f _) - (f _ - f _) = (f _ - f _) - (f _ - f _)
  rw [add_right_comm n, sub_right_comm n, sub_add_eq_add_sub n, sub_add_eq_add_sub n]
  abel

/-- The sum over the six neighbouring cells (two half cells away), minus six times the centre. -/
lemma lap_net (f : Place → R) (n : Place) :
    lap Dnet f n = ∑ k, (f (n + 2 • Pi.single k 1) + f (n - 2 • Pi.single k 1)) - 6 • f n := by
  have e : ∀ k, Dnet k (Dnet k f) n
      = f (n + 2 • Pi.single k 1) + f (n - 2 • Pi.single k 1) - 2 • f n := by
    intro k
    change (f _ - f _) - (f _ - f _) = _
    rw [add_sub_cancel_right, sub_add_cancel, add_assoc, ← two_nsmul, sub_sub n, ← two_nsmul]
    abel
  rw [lap, Finset.sum_apply]
  simp only [e, Fin.sum_univ_three]
  abel

/-- `f` lives on the places of parity `q`. -/
def On (q : Fin 3 → ZMod 2) (f : Place → R) : Prop := ∀ n, (fun k => (n k : ZMod 2)) ≠ q → f n = 0

/-- Unit vector mod 2. -/
def u (i : Fin 3) : Fin 3 → ZMod 2 := Pi.single i 1

/-- Component `ij` lives on its places: `ii` on corners, `ij` on middles of squares. -/
def OnPlaces (h : Tensor (Place → R)) : Prop := ∀ i j, On (u i + u j) (h i j)

lemma On.D {q : Fin 3 → ZMod 2} {f : Place → R} (h : On q f) (i : Fin 3) :
    On (q + u i) (Dnet i f) := by
  intro n hn
  have c : ∀ k, (((Pi.single i 1 : Place) k : ℤ) : ZMod 2) = u i k := fun k => by
    by_cases hk : k = i
    · subst hk; simp [u]
    · simp [u, hk]
  have two : ∀ z : ZMod 2, z + z = 0 := by decide
  have a : f (n + Pi.single i 1) = 0 := h _ fun e => hn <| by
    funext k
    have := congrFun e k
    simp only [Pi.add_apply, Int.cast_add, c] at this ⊢
    linear_combination this - two (u i k)
  have b : f (n - Pi.single i 1) = 0 := h _ fun e => hn <| by
    funext k
    have := congrFun e k
    simp only [Pi.sub_apply, Pi.add_apply, Int.cast_sub, c] at this ⊢
    linear_combination this
  change f _ - f _ = 0
  rw [a, b, sub_zero]

lemma eps_places : ∀ i k l, eps i k l ≠ 0 → u l + u k = u i + 1 := by decide

lemma onPlaces_inc {h : Tensor (Place → R)} (hh : OnPlaces h) : OnPlaces (inc Dnet h) := by
  intro i j n hn
  simp only [inc, Finset.sum_apply, Pi.smul_apply]
  refine Finset.sum_eq_zero fun k _ => Finset.sum_eq_zero fun l _ => Finset.sum_eq_zero fun m _ =>
    Finset.sum_eq_zero fun o _ => ?_
  by_cases h0 : eps i k l * eps j m o = 0
  · rw [h0, zero_smul]
  · have a := eps_places i k l (left_ne_zero_of_mul h0)
    have b := eps_places j m o (right_ne_zero_of_mul h0)
    have two : (1 : Fin 3 → ZMod 2) + 1 = 0 := by decide
    have q : u l + u o + u m + u k = u i + u j := by linear_combination a + b + two
    have := ((hh l o).D m).D k
    rw [q] at this
    rw [this n hn, smul_zero]

/-- **The rule respects the staggered places**, if `f` does. -/
theorem step_onPlaces {f : Tensor (Place → R) → Tensor (Place → R)}
    (hf : ∀ h, OnPlaces h → OnPlaces (f h)) {s : Tensor (Place → R) × Tensor (Place → R)}
    (h1 : OnPlaces s.1) (h2 : OnPlaces s.2) :
    OnPlaces (step Dnet f s).1 ∧ OnPlaces (step Dnet f s).2 := by
  have a : OnPlaces (push s.1 s.2) := by
    intro i j n hn
    simp only [push, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, h1 i j n hn, h2 i j n hn, smul_zero,
      add_zero, zero_sub, neg_eq_zero]
    split_ifs with hij
    · subst hij
      have z : ∀ i j : Fin 3, u i + u i = u j + u j := by decide
      rw [tr, Finset.sum_apply]
      exact Finset.sum_eq_zero fun k _ => h2 k k n (by rwa [z k i])
    · rfl
  refine ⟨a, fun i j n hn => ?_⟩
  simp only [step, Pi.sub_apply, h2 i j n hn, onPlaces_inc (hf _ a) i j n hn, sub_zero]

/-- **P1 on the net**, for values in any abelian group (real or whole numbers) and *any* `f`. -/
theorem net_rule (f : Tensor (Place → R) → Tensor (Place → R)) :
    KeepsConstraints (Dnet (R := R)) f := constraints_kept (Dnet_comm (R := R)) f

/-- `h/6`, rounded to whole numbers. -/
def rounded (h : Tensor (Place → ℤ)) : Tensor (Place → ℤ) := fun i j n => (h i j n + 3) / 6

/-- **P1 on the net for whole numbers with rounding.**  Not stated: that solutions stay small, or that the rounded
rule has waves. -/
theorem rounded_rule : KeepsConstraints (Dnet (R := ℤ)) rounded := net_rule (R := ℤ) rounded

/-- **P2 on the net: OI's unrounded wave rule for transverse traceless tensors.**  With `f = h/6`
and `h`, `p` transverse and traceless, every component obeys
`h''(n) = (1/3) ∑ h'(six neighbouring cells) - h(n)`, and both tensors stay transverse and traceless.
Not stated: anything for starts that aren't transverse and traceless, for rounded `f`, or the count
of polarisations. -/
theorem wave_rule [Module ℚ R] {h p : Tensor (Place → R)} (hh : TT Dnet h) (hp : TT Dnet p) :
    let f : Tensor (Place → R) → Tensor (Place → R) := fun h i j => (1 / 6 : ℚ) • h i j
    TT Dnet (step Dnet f (h, p)).1 ∧ TT Dnet (step Dnet f (h, p)).2 ∧
      ∀ i j n, ((step Dnet f)^[2] (h, p)).1 i j n
        = (1 / 3 : ℚ) • ∑ k, ((step Dnet f (h, p)).1 i j (n + 2 • Pi.single k 1)
            + (step Dnet f (h, p)).1 i j (n - 2 • Pi.single k 1)) - h i j n := by
  intro f
  obtain ⟨a, b, c⟩ := free_waves Dnet_comm hh hp
  refine ⟨a, b, fun i j n => ?_⟩
  have := congrFun (c i j) n
  refine this.trans ?_
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, lap_net]
  module

/-- A wave along axis 2 with any profile `φ`: `h_00 = φ`, `h_11 = -φ`, on the corners of the net. -/
def example_ (φ : ℤ → R) : Tensor (Place → R) := fun i j n =>
  if ∀ k, (n k : ZMod 2) = 0 then
    (if i = 0 ∧ j = 0 then φ (n 2) else if i = 1 ∧ j = 1 then -φ (n 2) else 0) else 0

/-- **P2 isn't empty**: these tensors are transverse, traceless and on their places, and nonzero as
soon as `φ` is nonzero at an even number. -/
theorem example_ok (φ : ℤ → R) : TT Dnet (example_ φ) ∧ OnPlaces (example_ φ) ∧
    ∀ z : ℤ, example_ φ 0 0 ![0, 0, 2 * z] = φ (2 * z) := by
  have shift : ∀ (i : Fin 3), i ≠ 2 → ∀ (j : Fin 3) (n : Place),
      example_ φ i j (n + Pi.single i 1) = example_ φ i j (n - Pi.single i 1) := by
    intro i hi j n
    have e2 : (n + Pi.single i 1 : Place) 2 = (n - Pi.single i 1 : Place) 2 := by
      simp [hi.symm]
    have ek : ∀ k, (((n + Pi.single i 1 : Place) k : ℤ) : ZMod 2)
        = (((n - Pi.single i 1 : Place) k : ℤ) : ZMod 2) := by
      intro k
      rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
      refine ⟨-(Pi.single i 1 : Place) k, ?_⟩
      simp only [Pi.add_apply, Pi.sub_apply]; push_cast; ring
    simp only [example_, e2, ek]
  refine ⟨⟨fun i j => ?_, fun j => ?_, ?_⟩, fun i j n hn => ?_, fun z => ?_⟩
  · funext n; fin_cases i <;> fin_cases j <;> simp [example_]
  · refine Finset.sum_eq_zero fun i _ => ?_
    funext n
    change example_ φ i j _ - example_ φ i j _ = 0
    by_cases hi : i = 2
    · subst hi; simp [example_]
    · rw [shift i hi, sub_self]
  · funext n
    rw [tr, Finset.sum_apply]
    by_cases h : ∀ k, (n k : ZMod 2) = 0 <;> simp [example_, Fin.sum_univ_three, h]
  · have z : ∀ i : Fin 3, u i + u i = 0 := by decide
    have nz : i = j → ¬ ∀ k, (n k : ZMod 2) = 0 := by
      rintro rfl h
      exact hn (by rw [z]; funext k; exact h k)
    by_cases hij : i = j
    · simp only [example_, if_neg (nz hij)]
    · have h1 : ¬ (i = 0 ∧ j = 0) := fun h => hij (h.1.trans h.2.symm)
      have h2 : ¬ (i = 1 ∧ j = 1) := fun h => hij (h.1.trans h.2.symm)
      simp only [example_, if_neg h1, if_neg h2, ite_self]
  · have two : (2 : ZMod 2) = 0 := by decide
    have h : ∀ k, (((![0, 0, 2 * z] : Place) k : ℤ) : ZMod 2) = 0 := by
      intro k; fin_cases k <;> simp [two]
    simp only [example_, if_pos h]
    simp

end net

end GravityTensorRule

#print axioms GravityTensorRule.back_step
#print axioms GravityTensorRule.div_kept
#print axioms GravityTensorRule.scal_step
#print axioms GravityTensorRule.constraints_for_ever
#print axioms GravityTensorRule.step_symm
#print axioms GravityTensorRule.free_waves
#print axioms GravityTensorRule.step_onPlaces
#print axioms GravityTensorRule.constraints_kept
#print axioms GravityTensorRule.net_rule
#print axioms GravityTensorRule.rounded_rule
#print axioms GravityTensorRule.wave_rule
#print axioms GravityTensorRule.example_ok
