import Mathlib

/-!
# The basic rule forgets every local quantity

Rule: `v (t+1) = S v(t) - v (t-1)`, `S` the sum over the `2d` nearest neighbours in `ℤ^d`, contents
in any abelian group.  For `d ≥ 2` a finite, non-zero pattern can't fit into a small box at two ticks
that are far apart (`fronts`).  Consequence: what a small box shows now and what a small box shows
later are independent (`box_independence`).
-/

open Finset

namespace BasicRuleForgets

section fronts
variable {V R ι : Type*} [AddCommGroup V] [AddCommGroup R] [Fintype ι] {st : ι → V} {v : ℤ → V → R}

/-- `v` follows the rule with the steps `st`. -/
def Run (st : ι → V) (v : ℤ → V → R) : Prop :=
  ∀ t x, v (t + 1) x = ∑ l, v t (x + st l) - v (t - 1) x

lemma Run.rev (hv : Run st v) (t : ℤ) : Run st fun s => v (t - 1 - s) := fun s x => by
  have h := hv (t - 1 - s) x
  show v (t - 1 - (s + 1)) x = ∑ l, v (t - 1 - s) (x + st l) - v (t - 1 - (s - 1)) x
  rw [show t - 1 - (s + 1) = t - 1 - s - 1 by ring, show t - 1 - (s - 1) = t - 1 - s + 1 by ring, h]
  abel

lemma speed1 (hv : Run st v) (f : V →+ ℤ) (hl : ∀ l, -1 ≤ f (st l)) {t a : ℤ}
    (h : ∀ x, v t x ≠ 0 → f x ≤ a) (h' : ∀ x, v (t - 1) x ≠ 0 → f x ≤ a) (x : V)
    (hx : v (t + 1) x ≠ 0) : f x ≤ a + 1 := by
  by_contra hlt
  refine hx ?_
  have h1 : ∀ l, v t (x + st l) = 0 := fun l => by
    by_contra hne
    have h2 := h _ hne
    have h3 := hl l
    rw [map_add] at h2; omega
  have h2 : v (t - 1) x = 0 := by
    by_contra hne
    have := h' _ hne; omega
  rw [hv, h2, Finset.sum_eq_zero fun l _ => h1 l, sub_zero]

/-- A front moves at most one cell per tick. -/
lemma speed (hv : Run st v) (f : V →+ ℤ) (hl : ∀ l, -1 ≤ f (st l)) {t a : ℤ}
    (h : ∀ x, v t x ≠ 0 → f x ≤ a) (h' : ∀ x, v (t - 1) x ≠ 0 → f x ≤ a) (s : ℕ) :
    (∀ x, v (t + s) x ≠ 0 → f x ≤ a + s) ∧ ∀ x, v (t + s - 1) x ≠ 0 → f x ≤ a + s := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring,
      show a + ((s + 1 : ℕ) : ℤ) = a + s + 1 by push_cast; ring]
    exact ⟨speed1 hv f hl ih.1 ih.2, fun x hx => by have := ih.1 x hx; omega⟩

/-- `f` goes down along exactly one step, by one. -/
def Ax (st : ι → V) (f : V →+ ℤ) : Prop := ∃ l₀, f (st l₀) = -1 ∧ ∀ l, l ≠ l₀ → 0 ≤ f (st l)

lemma Ax.ge {f : V →+ ℤ} (h : Ax st f) (l : ι) : -1 ≤ f (st l) := by
  obtain ⟨l₀, h0, h1⟩ := h
  by_cases hl : l = l₀
  · rw [hl, h0]
  · have := h1 l hl; omega

/-- A front that is reached by the newer layer moves out by one cell per tick for ever. -/
lemma expand (hv : Run st v) (f : V →+ ℤ) (hf : Ax st f) {t a : ℤ}
    (h : ∀ x, v t x ≠ 0 → f x ≤ a) (h' : ∀ x, v (t - 1) x ≠ 0 → f x ≤ a) (x : V)
    (hx : v t x ≠ 0) (hxa : f x = a) (s : ℕ) : ∃ y, v (t + s) y ≠ 0 ∧ f y = a + s := by
  have hge := hf.ge
  obtain ⟨l₀, h0, h1⟩ := hf
  induction s with
  | zero => exact ⟨x, by simpa using hx, by simpa using hxa⟩
  | succ s ih =>
    obtain ⟨y, hy, hya⟩ := ih
    obtain ⟨b1, b2⟩ := speed hv f hge h h' s
    refine ⟨y - st l₀, ?_, by rw [map_sub, hya, h0]; push_cast; ring⟩
    rw [show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring, hv]
    have h2 : v (t + s - 1) (y - st l₀) = 0 := by
      by_contra hne
      have := b2 _ hne
      rw [map_sub] at this; omega
    have h3 : ∀ l, l ≠ l₀ → v (t + s) (y - st l₀ + st l) = 0 := fun l hl => by
      by_contra hne
      have h4 := b1 _ hne
      have h5 := h1 l hl
      rw [map_add, map_sub] at h4; omega
    rw [h2, sub_zero, Finset.sum_eq_single l₀ (fun l _ hl => h3 l hl) (by simp), sub_add_cancel]
    exact hy

/-- The front at tick `t` moves out for ever, either forwards or backwards in time. -/
lemma turn (hv : Run st v) (f : V →+ ℤ) (hf : Ax st f) (t : ℤ)
    (hfin : {x | v t x ≠ 0 ∨ v (t - 1) x ≠ 0}.Finite) (hne : ∃ x, v t x ≠ 0 ∨ v (t - 1) x ≠ 0) :
    ∃ N, (∀ x, v t x ≠ 0 ∨ v (t - 1) x ≠ 0 → f x ≤ N) ∧
      ((∀ s : ℕ, ∃ y, v (t + s) y ≠ 0 ∧ f y = N + s) ∨
        ∀ s : ℕ, ∃ y, v (t - 1 - s) y ≠ 0 ∧ f y = N + s) := by
  obtain ⟨x, hx, hmax⟩ := Set.exists_max_image _ f hfin hne
  refine ⟨f x, hmax, ?_⟩
  rcases hx with hx | hx
  · exact Or.inl (expand hv f hf (fun y hy => hmax y (Or.inl hy)) (fun y hy => hmax y (Or.inr hy))
      x hx rfl)
  · refine Or.inr fun s => ?_
    have := expand (hv.rev t) f hf (t := 0) (a := f x)
      (fun y hy => hmax y (Or.inr (by rwa [sub_zero] at hy)))
      (fun y hy => hmax y (Or.inl (by rwa [show t - 1 - (0 - 1) = t by ring] at hy)))
      x (by rwa [sub_zero]) rfl s
    simpa only [zero_add] using this

lemma zero_fwd (hv : Run st v) {t : ℤ} (h : ∀ x, v t x = 0) (h' : ∀ x, v (t - 1) x = 0) (s : ℕ) :
    (∀ x, v (t + s) x = 0) ∧ ∀ x, v (t + s - 1) x = 0 := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring]
    exact ⟨fun x => by rw [hv, ih.2, Finset.sum_eq_zero fun l _ => ih.1 _, sub_zero], ih.1⟩

lemma zero_all (hv : Run st v) {t : ℤ} (h : ∀ x, v t x = 0) (h' : ∀ x, v (t - 1) x = 0) (s : ℤ)
    (x : V) : v s x = 0 := by
  rcases le_total t s with hs | hs
  · obtain ⟨n, rfl⟩ := Int.le.dest hs
    exact (zero_fwd hv h h' n).1 x
  · obtain ⟨n, rfl⟩ := Int.le.dest hs
    have := (zero_fwd (hv.rev (s + n)) (t := 0) (fun x => by rw [sub_zero]; exact h' x)
      (fun x => by rw [show s + (n : ℤ) - 1 - (0 - 1) = s + n by ring]; exact h x) n).2 x
    rwa [show s + (n : ℤ) - 1 - (0 + n - 1) = s by ring] at this

lemma fin_fwd (hv : Run st v) {t : ℤ} (h : {x | v t x ≠ 0}.Finite)
    (h' : {x | v (t - 1) x ≠ 0}.Finite) (s : ℕ) :
    {x | v (t + s) x ≠ 0}.Finite ∧ {x | v (t + s - 1) x ≠ 0}.Finite := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring]
    refine ⟨((Set.finite_iUnion fun l => ih.1.preimage
      (add_left_injective (st l)).injOn).union ih.2).subset fun x hx => ?_, ih.1⟩
    by_contra hh
    simp only [Set.mem_union, Set.mem_iUnion, Set.mem_preimage, Set.mem_setOf_eq, not_or, not_exists,
      not_not] at hh
    exact hx (by rw [hv, hh.2, Finset.sum_eq_zero fun l _ => hh.1 l, sub_zero])

/-- On one axis: one of the two fronts moves out for ever from tick `t₀` on. -/
lemma half (hv : Run st v) (A : V →+ ℤ) (hA : Ax st A) (hA' : Ax st (-A)) {W T t₀ : ℕ}
    (ht : W ≤ 2 * t₀) (hT : t₀ ≤ T) (hfin : {x | v t₀ x ≠ 0 ∨ v (t₀ - 1) x ≠ 0}.Finite)
    (hne : ∃ x, v t₀ x ≠ 0 ∨ v (t₀ - 1) x ≠ 0)
    (h0 : ∀ x y, v (-1) x ≠ 0 → v (-1) y ≠ 0 → A x - A y < W) :
    ∃ f : V →+ ℤ, (f = A ∨ f = -A) ∧ ∃ N, (∀ x, v t₀ x ≠ 0 ∨ v (t₀ - 1) x ≠ 0 → f x ≤ N) ∧
      ∃ y, v T y ≠ 0 ∧ f y = N + (T - t₀) := by
  have e1 : (t₀ : ℤ) + ((T - t₀ : ℕ) : ℤ) = T := by omega
  have e2 : (t₀ : ℤ) - 1 - (t₀ : ℕ) = -1 := by omega
  obtain ⟨N1, b1, c1⟩ := turn hv A hA t₀ hfin hne
  obtain ⟨N2, b2, c2⟩ := turn hv (-A) hA' t₀ hfin hne
  rcases c1 with c1 | c1
  · obtain ⟨y, hy, hy'⟩ := c1 (T - t₀)
    rw [e1] at hy
    exact ⟨A, Or.inl rfl, N1, b1, y, hy, by omega⟩
  rcases c2 with c2 | c2
  · obtain ⟨y, hy, hy'⟩ := c2 (T - t₀)
    rw [e1] at hy
    exact ⟨-A, Or.inr rfl, N2, b2, y, hy, by omega⟩
  exfalso
  obtain ⟨y1, h1, h1'⟩ := c1 t₀
  obtain ⟨y2, h2, h2'⟩ := c2 t₀
  rw [e2] at h1 h2
  obtain ⟨x, hx⟩ := hne
  have h3 := b1 x hx
  have h4 := b2 x hx
  have h5 := h0 y1 y2 h1 h2
  rw [AddMonoidHom.neg_apply] at h4 h2'
  omega

lemma fronts_abs (hv : Run st v) (A B : V →+ ℤ) (hA : Ax st A) (hA' : Ax st (-A)) (hB : Ax st B)
    (hB' : Ax st (-B)) (hX : ∀ f g : V →+ ℤ, (f = A ∨ f = -A) → (g = B ∨ g = -B) →
      ∀ l, -1 ≤ (f + g) (st l)) {W T : ℕ} (hT : 3 * W ≤ 2 * T)
    (f0 : {x | v 0 x ≠ 0}.Finite) (f1 : {x | v (-1) x ≠ 0}.Finite)
    (h0 : ∀ x y, v (-1) x ≠ 0 → v (-1) y ≠ 0 → A x - A y < W ∧ B x - B y < W)
    (h1 : ∀ x y, v T x ≠ 0 → v T y ≠ 0 → B x - B y < W) (t : ℤ) (x : V) : v t x = 0 := by
  obtain ⟨t₀, ht₀⟩ : ∃ t₀ : ℕ, t₀ = (W + 1) / 2 := ⟨_, rfl⟩
  have hfin : {x | v t₀ x ≠ 0 ∨ v (t₀ - 1) x ≠ 0}.Finite := by
    have := fin_fwd hv (t := 0) f0 (by simpa using f1) t₀
    rw [zero_add] at this
    exact this.1.union this.2
  by_cases hne : ∃ x, v t₀ x ≠ 0 ∨ v (t₀ - 1) x ≠ 0
  swap
  · push Not at hne
    exact zero_all hv (fun x => (hne x).1) (fun x => (hne x).2) t x
  exfalso
  obtain ⟨f, hf, N1, b1, y1, hy1, hz1⟩ := half hv A hA hA' (W := W) (T := T) (by omega) (by omega)
    hfin hne fun x y hx hy => (h0 x y hx hy).1
  obtain ⟨g, hg, N2, b2, y2, hy2, hz2⟩ := half hv B hB hB' (W := W) (T := T) (by omega) (by omega)
    hfin hne fun x y hx hy => (h0 x y hx hy).2
  have h2 := (speed hv (f + g) (hX f g hf hg) (t := t₀) (a := N1 + N2)
    (fun x hx => add_le_add (b1 x (Or.inl hx)) (b2 x (Or.inl hx)))
    (fun x hx => add_le_add (b1 x (Or.inr hx)) (b2 x (Or.inr hx))) (T - t₀)).1 y1
    (by rwa [show (t₀ : ℤ) + ((T - t₀ : ℕ) : ℤ) = T by omega])
  rw [AddMonoidHom.add_apply] at h2
  have h3 := h1 y1 y2 hy1 hy2
  have h4 := h1 y2 y1 hy2 hy1
  rcases hg with rfl | rfl
  · omega
  · rw [AddMonoidHom.neg_apply] at h2 hz2
    omega

end fronts

section lattice
variable {d : ℕ}

/-- The `2d` unit steps. -/
def hop (l : Fin d × Bool) : Fin d → ℤ := if l.2 then Pi.single l.1 1 else -Pi.single l.1 1

/-- The coordinate along axis `a`. -/
def co (a : Fin d) : (Fin d → ℤ) →+ ℤ := Pi.evalAddMonoidHom (fun _ => ℤ) a

lemma co_hop (a i : Fin d) (s : Bool) :
    co a (hop (i, s)) = if a = i then (if s then 1 else -1) else 0 := by
  cases s <;> by_cases h : a = i <;> simp [co, hop, Pi.single_apply, h]

lemma ax_co (a : Fin d) : Ax hop (co a) :=
  ⟨(a, false), by simp [co_hop], fun ⟨i, s⟩ h => by
    rw [co_hop]; cases s <;> by_cases h' : a = i <;> simp_all⟩

lemma ax_neg (a : Fin d) : Ax hop (-co a) :=
  ⟨(a, true), by simp [co_hop], fun ⟨i, s⟩ h => by
    rw [AddMonoidHom.neg_apply, co_hop]; cases s <;> by_cases h' : a = i <;> simp_all⟩

lemma cross {a b : Fin d} (hab : a ≠ b) (f g : (Fin d → ℤ) →+ ℤ) (hf : f = co a ∨ f = -co a)
    (hg : g = co b ∨ g = -co b) (l : Fin d × Bool) : -1 ≤ (f + g) (hop l) := by
  obtain ⟨i, s⟩ := l
  have h : ¬ (a = i ∧ b = i) := fun h => hab (h.1.trans h.2.symm)
  rcases hf with rfl | rfl <;> rcases hg with rfl | rfl <;>
    simp only [AddMonoidHom.add_apply, AddMonoidHom.neg_apply, co_hop] <;>
    cases s <;> split_ifs <;> first | omega | (exact absurd ⟨‹_›, ‹_›⟩ h)

/-- **Fronts (Theorem A).**
Setting: `R` any abelian group (e.g. `ZMod q`, any `q`), `v : ℤ → (ℤ^d → R)` with
`v (t+1) x = ∑ᵢ (v t (x+eᵢ) + v t (x-eᵢ)) - v (t-1) x`, and finite supports at the ticks `t₁` and
`t₁ - 1` (hence at all ticks). `a ≠ b` are two axes, so `d ≥ 2`.
Statement: if the supports of the pair `v t₁, v (t₁-1)` and of the pair at `t₁+T` each cover at most
`W` cells along axis `a` and along axis `b`, and `2 T ≥ 3 W` (so `T ≥ 3 W` is more than enough),
then `v` is zero at all ticks and cells.
What it does NOT state: nothing for `d = 1`, where it is false (gliders); nothing about infinite
supports or a torus; the bound on `T` is not claimed to be the best one. -/
theorem fronts {R : Type*} [AddCommGroup R] (v : ℤ → (Fin d → ℤ) → R)
    (hv : ∀ t x, v (t + 1) x = ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x)
    {a b : Fin d} (hab : a ≠ b) (W T : ℕ) (hT : 3 * W ≤ 2 * T) (t₁ : ℤ)
    (f0 : {x | v t₁ x ≠ 0}.Finite) (f1 : {x | v (t₁ - 1) x ≠ 0}.Finite)
    (h0 : ∀ x y, (v t₁ x ≠ 0 ∨ v (t₁ - 1) x ≠ 0) → (v t₁ y ≠ 0 ∨ v (t₁ - 1) y ≠ 0) →
      x a - y a < W ∧ x b - y b < W)
    (h1 : ∀ x y, (v (t₁ + T) x ≠ 0 ∨ v (t₁ + T - 1) x ≠ 0) →
      (v (t₁ + T) y ≠ 0 ∨ v (t₁ + T - 1) y ≠ 0) → x a - y a < W ∧ x b - y b < W) (t : ℤ)
    (x : Fin d → ℤ) : v t x = 0 := by
  have hr : Run hop fun s => v (t₁ + s) := fun s x => by
    have h := hv (t₁ + s) x
    show v (t₁ + (s + 1)) x = ∑ l, v (t₁ + s) (x + hop l) - v (t₁ + (s - 1)) x
    rw [← add_assoc, h, Fintype.sum_prod_type, add_sub_assoc]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]
  have := fronts_abs hr (co a) (co b) (ax_co a) (ax_neg a) (ax_co b) (ax_neg b) (cross hab) hT
    (by simpa using f0) (by simpa [← sub_eq_add_neg] using f1)
    (fun x y hx hy => h0 x y (Or.inr hx) (Or.inr hy))
    (fun x y hx hy => (h1 x y (Or.inl hx) (Or.inl hy)).2) (t - t₁) x
  simpa using this

/-! ### Independence of small boxes -/

/-- States: the values one step ago and now. -/
abbrev Cf (d : ℕ) (Z : Type*) := ((Fin d → ℤ) → Z) × ((Fin d → ℤ) → Z)

variable {Z : Type*} [AddCommGroup Z]

/-- The basic rule `(p, y) ↦ (y, S y - p)`. -/
def bstep (c : Cf d Z) : Cf d Z :=
  (c.2, fun x => ∑ i, (c.2 (x + Pi.single i 1) + c.2 (x - Pi.single i 1)) - c.1 x)

/-- The rule as an automorphism of the group of states. -/
def FE : AddAut (Cf d Z) where
  toFun := bstep
  invFun c := (fun x => ∑ i, (c.1 (x + Pi.single i 1) + c.1 (x - Pi.single i 1)) - c.2 x, c.1)
  left_inv c := by ext x <;> simp [bstep]
  right_inv c := by ext x <;> simp [bstep]
  map_add' c c' := by
    ext x
    · rfl
    · simp only [bstep, Prod.snd_add, Prod.fst_add, Pi.add_apply]
      rw [show ∀ A B C D : Z, A - B + (C - D) = A + C - (B + D) from fun _ _ _ _ => by abel,
        ← Finset.sum_add_distrib]
      congr 1
      exact Finset.sum_congr rfl fun i _ => by abel

/-- The rule applied `s` times, `s` any whole number (negative: backwards). -/
def FZ (s : ℤ) : Cf d Z ≃+ Cf d Z := s • (FE : AddAut (Cf d Z))

lemma FZ_zero (c : Cf d Z) : FZ 0 c = c := by unfold FZ; rw [zero_smul]; rfl

lemma FZ_add (s t : ℤ) (c : Cf d Z) : FZ (s + t) c = FZ s (FZ t c) := by
  unfold FZ; rw [add_zsmul]; rfl

lemma FZ_one (c : Cf d Z) : FZ 1 c = FE c := by unfold FZ; rw [one_smul]

/-- One present value `z` at cell `x`. -/
def ey (x : Fin d → ℤ) (z : Z) : Cf d Z := (0, Pi.single x z)

/-- One previous value `z` at cell `x`. -/
def ep (x : Fin d → ℤ) (z : Z) : Cf d Z := (Pi.single x z, 0)

lemma FE_ep (x : Fin d → ℤ) (z : Z) : FE (ep x z) = -ey x z := by
  show bstep (ep x z) = _
  ext k
  · simp [bstep, ep, ey]
  · simp [bstep, ep, ey]

lemma FE_ey (x : Fin d → ℤ) (z : Z) :
    FE (ey x z) = ep x z + ∑ i, (ey (x + Pi.single i 1) z + ey (x - Pi.single i 1) z) := by
  show bstep (ey x z) = _
  ext k
  · simp [bstep, ep, ey, Prod.fst_sum]
  · simp only [bstep, ep, ey, Prod.snd_add, Prod.snd_sum, Pi.add_apply, Finset.sum_apply,
      Pi.zero_apply, sub_zero, zero_add]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Pi.single_apply, eq_sub_iff_add_eq, sub_eq_iff_eq_add]
    rw [add_comm]

/-- **Small boxes are independent.**
Setting: the basic rule `x' = S x - x_before` on the infinite net `ℤ^d`, contents in any abelian
group `Z` (e.g. `ZMod q`, any `q`); `a ≠ b` are two axes, so `d ≥ 2`. A state holds the values one
step ago and now. `B` and `B'` are finite sets of cells, each covering at most `W` cells along axis
`a` and along axis `b`, and `2 T ≥ 3 W`.
Statement: any values on `B` now (`α`) and any values on `B'` after `T` ticks (`β`) occur together
in one run: there is a state `c` equal to `α` on `B` whose state after `T` ticks equals `β` on `B'`.
So the box `B` now puts no restriction at all on the box `B'` later.
What it does NOT state: averages or correlations as such; nothing for `d = 1`, tori, larger boxes or
shorter times. -/
theorem box_independence {a b : Fin d} (hab : a ≠ b) (W T : ℕ) (hT : 3 * W ≤ 2 * T)
    (B B' : Finset (Fin d → ℤ)) (hB : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (hB' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W ∧ x b - y b < W) (α β : Cf d Z) :
    ∃ c : Cf d Z, (∀ x ∈ B, c.1 x = α.1 x ∧ c.2 x = α.2 x) ∧
      ∀ x ∈ B', (bstep^[T] c).1 x = β.1 x ∧ (bstep^[T] c).2 x = β.2 x := by
  have hiter : ∀ (n : ℕ) (c : Cf d Z), (FZ (n : ℤ)) c = bstep^[n] c := by
    intro n
    induction n with
    | zero => intro c; exact FZ_zero c
    | succ n ih =>
      intro c
      rw [Function.iterate_succ_apply', ← ih, Nat.cast_succ, add_comm, FZ_add, FZ_one]; rfl
  -- states that vanish on a set of cells
  let K : Finset (Fin d → ℤ) → AddSubgroup (Cf d Z) := fun D =>
    { carrier := {c | ∀ x ∈ D, c.1 x = 0 ∧ c.2 x = 0}
      zero_mem' := fun x _ => ⟨rfl, rfl⟩
      add_mem' := fun {c c'} h h' x hx => by simp [(h x hx).1, (h x hx).2, (h' x hx).1, (h' x hx).2]
      neg_mem' := fun {c} h x hx => by simp [(h x hx).1, (h x hx).2] }
  let K' : AddSubgroup (Cf d Z) :=
    (K B').comap (FZ (d := d) (Z := Z) (T : ℤ)).toAddMonoidHom
  let Q := K B ⊔ K'
  let φ : Cf d Z →+ Cf d Z ⧸ Q := QuotientAddGroup.mk' Q
  have hφ : ∀ c, φ c = 0 ↔ c ∈ Q := fun c => QuotientAddGroup.eq_zero_iff c
  let v : ℤ → (Fin d → ℤ) → Z →+ Cf d Z ⧸ Q := fun s x =>
    (φ.comp (FZ (d := d) (Z := Z) s).toAddMonoidHom).comp
      ((AddMonoidHom.inr _ _).comp (AddMonoidHom.single (fun _ => Z) x))
  have hve : ∀ s x z, v s x z = φ ((FZ s) (ey x z)) := fun _ _ _ => rfl
  have hvp : ∀ s x z, φ ((FZ s) (ep x z)) = -v (s - 1) x z := fun s x z => by
    have h : FZ s (ep x z) = -FZ (s - 1) (ey x z) := by
      have h' := FZ_add (s - 1) 1 (ep x z)
      rwa [sub_add_cancel, FZ_one, FE_ep, map_neg] at h'
    rw [h, map_neg, hve]
  have hrun : ∀ t x, v (t + 1) x =
      ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x := fun t x => by
    ext z
    rw [hve, FZ_add, FZ_one, FE_ey, map_add, map_add, hvp, map_sum, map_sum]
    have h : ∑ i, φ (FZ t (ey (x + Pi.single i 1) z + ey (x - Pi.single i 1) z)) =
        (∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1))) z := by
      rw [AddMonoidHom.finset_sum_apply]
      exact Finset.sum_congr rfl fun i _ => by
        rw [map_add, map_add, AddMonoidHom.add_apply, hve, hve]
    rw [h, AddMonoidHom.sub_apply, neg_add_eq_sub]
  -- outside the boxes nothing is seen
  have hin : ∀ (D : Finset (Fin d → ℤ)) x z, x ∉ D → ey x z ∈ K D ∧ ep x z ∈ K D :=
    fun D x z hx => by
      constructor <;> intro k hk <;>
      · have : k ≠ x := fun h => hx (h ▸ hk)
        simp [ey, ep, this]
  have h0 : ∀ c ∈ K B, φ c = 0 := fun c hc => (hφ c).2 (AddSubgroup.mem_sup_left hc)
  have h1 : ∀ c ∈ K B', φ ((FZ (-(T : ℤ))) c) = 0 := fun c hc =>
    (hφ _).2 (AddSubgroup.mem_sup_right (by
      show (FZ (T : ℤ)) ((FZ (-(T : ℤ))) c) ∈ K B'
      rw [← FZ_add, add_neg_cancel, FZ_zero]; exact hc))
  have z0 : ∀ x, x ∉ B → v 0 x = 0 := fun x hx => by
    ext z; rw [hve, FZ_zero]; exact h0 _ (hin B x z hx).1
  have z0' : ∀ x, x ∉ B → v (0 - 1) x = 0 := fun x hx => by
    ext z
    have := hvp 0 x z
    rw [FZ_zero] at this
    exact neg_eq_zero.1 (this.symm.trans (h0 _ (hin B x z hx).2))
  have z1 : ∀ x, x ∉ B' → v (-(T : ℤ)) x = 0 := fun x hx => by
    ext z; rw [hve]; exact h1 _ (hin B' x z hx).1
  have z1' : ∀ x, x ∉ B' → v (-(T : ℤ) - 1) x = 0 := fun x hx => by
    ext z
    exact neg_eq_zero.1 ((hvp _ x z).symm.trans (h1 _ (hin B' x z hx).2))
  have m0 : ∀ {x}, (v 0 x ≠ 0 ∨ v (0 - 1) x ≠ 0) → x ∈ B := fun {x} h => by
    by_contra hx; exact h.elim (fun h => h (z0 x hx)) fun h => h (z0' x hx)
  have m1 : ∀ {x}, (v (-(T : ℤ)) x ≠ 0 ∨ v (-(T : ℤ) - 1) x ≠ 0) → x ∈ B' := fun {x} h => by
    by_contra hx; exact h.elim (fun h => h (z1 x hx)) fun h => h (z1' x hx)
  have hall := fronts v hrun hab W T hT (-(T : ℤ))
    (B'.finite_toSet.subset fun x hx => m1 (Or.inl hx))
    (B'.finite_toSet.subset fun x hx => m1 (Or.inr hx))
    (fun x y hx hy => hB' x (m1 hx) y (m1 hy))
    (fun x y hx hy => by
      rw [neg_add_cancel] at hx hy
      exact hB x (m0 hx) y (m0 hy))
  -- so the two conditions together cover all states
  have htop : ∀ c : Cf d Z, c ∈ Q := fun c => by
    have h2 : ∑ x ∈ B, (ep x (c.1 x) + ey x (c.2 x)) ∈ Q := by
      refine sum_mem fun x _ => add_mem ((hφ _).1 ?_) ((hφ _).1 ?_)
      · have := hvp 0 x (c.1 x)
        rw [hall, FZ_zero] at this
        simpa using this
      · have := hve 0 x (c.2 x)
        rw [hall, FZ_zero] at this
        exact this.symm
    have h3 : c - ∑ x ∈ B, (ep x (c.1 x) + ey x (c.2 x)) ∈ K B := fun x hx => by
      constructor
      · simp [ep, ey, Prod.fst_sum, Finset.sum_apply, Pi.single_apply, hx]
      · simp [ep, ey, Prod.snd_sum, Finset.sum_apply, Pi.single_apply, hx]
    have := add_mem (AddSubgroup.mem_sup_left (T := K') h3) h2
    rwa [sub_add_cancel] at this
  obtain ⟨k1, hk1, k2, hk2, hk⟩ := AddSubgroup.mem_sup.1
    (htop (α - (FZ (-(T : ℤ))) β))
  have hc : α - k1 = (FZ (-(T : ℤ))) β + k2 := by
    rw [sub_eq_iff_eq_add, add_assoc, add_comm k2 k1, hk]; abel
  refine ⟨α - k1, fun x hx => ?_, fun x hx => ?_⟩
  · have := hk1 x hx
    simp [this.1, this.2]
  · have h2 : (FZ (T : ℤ)) k2 ∈ K B' := hk2
    have h3 := h2 x hx
    rw [← hiter, hc, map_add, ← FZ_add, add_neg_cancel, FZ_zero]
    simp [h3.1, h3.2]

end lattice

end BasicRuleForgets

#print axioms BasicRuleForgets.fronts
#print axioms BasicRuleForgets.box_independence
