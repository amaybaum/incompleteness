import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Finset.Max
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# No exact record of a finite region under the rounded rule

Rule on `ℤ^d`, values in `ZMod q`: `x (t+1) r = F (neighbours of r at t) - x (t-1) r`.  The content of a set of sites is the pair
of slices on it.  Two properties of `F` are used: it reads the `2d` nearest neighbours, and, whatever the other neighbours hold,
some change of one neighbour changes `F` by exactly one (`Lively`).  The rounded rule `⌊(sum + 1) / 3⌋`, evaluated on the
representatives `0 .. q-1`, has this for `q ≥ 4` (`rounded_lively`).

* `no_record`, `rounded_no_record` : if a function of the content of a finite set `B` can be read, for every initial
  configuration, from the content of a finite set `B'` after `T` steps, and `2 T > W + W'` for the widths of `B` and `B'` along
  two axes, then the function is constant.
* `rounded_no_wall` : every `q ≥ 2`.  A family of contents of a finite set that is kept, forwards and backwards, by `T ≥ 1` steps
  in all surroundings is empty or contains every content.

Not stated: anything about functions read with some error, or read for some contents only (particular contents can stay
distinguishable for longer); independence of the two contents, which fails for this rule; the first statement for `q = 2, 3`.

The front argument (`turn` ... `fronts_abs`) is the one of `BasicRuleFronts`, with "the additive solution is not zero here"
replaced by "the observable depends on this site".
-/

open Finset

namespace LocalRecord

section fronts
variable {V ι : Type*} [AddCommGroup V] [Fintype ι] {st : ι → V} {v : ℤ → V → Prop}

/-- `f` goes down along exactly one step, by one. -/
def Ax (st : ι → V) (f : V →+ ℤ) : Prop := ∃ l₀, f (st l₀) = -1 ∧ ∀ l, l ≠ l₀ → 0 ≤ f (st l)

/-- What the supports of a run satisfy, in both directions of time. -/
structure Run (st : ι → V) (v : ℤ → V → Prop) : Prop where
  up : ∀ t x, v (t + 1) x → v (t - 1) x ∨ ∃ l, v t (x + st l)
  dn : ∀ t x, v (t - 1) x → v (t + 1) x ∨ ∃ l, v t (x + st l)
  tipUp : ∀ (f : V →+ ℤ) l₀, f (st l₀) = -1 → (∀ l, l ≠ l₀ → 0 ≤ f (st l)) → ∀ t y, v t y →
    (∀ x, v t x → f x ≤ f y) → (∀ x, v (t - 1) x → f x ≤ f y) → v (t + 1) (y - st l₀)
  tipDn : ∀ (f : V →+ ℤ) l₀, f (st l₀) = -1 → (∀ l, l ≠ l₀ → 0 ≤ f (st l)) → ∀ t y, v t y →
    (∀ x, v t x → f x ≤ f y) → (∀ x, v (t + 1) x → f x ≤ f y) → v (t - 1) (y - st l₀)

omit [Fintype ι] in
lemma Run.rev (hv : Run st v) (t : ℤ) : Run st fun s => v (t - 1 - s) := by
  have e1 : ∀ s : ℤ, t - 1 - (s + 1) = t - 1 - s - 1 := fun s => by ring
  have e2 : ∀ s : ℤ, t - 1 - (s - 1) = t - 1 - s + 1 := fun s => by ring
  constructor
  · intro s x h; simp only [e1, e2] at h ⊢; exact hv.dn _ _ h
  · intro s x h; simp only [e1, e2] at h ⊢; exact hv.up _ _ h
  · intro f l h0 h1 s y hy h h'; simp only [e1, e2] at h' ⊢; exact hv.tipDn f l h0 h1 _ y hy h h'
  · intro f l h0 h1 s y hy h h'; simp only [e1, e2] at h' ⊢; exact hv.tipUp f l h0 h1 _ y hy h h'

omit [Fintype ι] in
lemma speed1 (hv : Run st v) (f : V →+ ℤ) (hl : ∀ l, -1 ≤ f (st l)) {t a : ℤ}
    (h : ∀ x, v t x → f x ≤ a) (h' : ∀ x, v (t - 1) x → f x ≤ a + 1) (x : V)
    (hx : v (t + 1) x) : f x ≤ a + 1 := by
  rcases hv.up t x hx with h1 | ⟨l, h1⟩
  · exact h' x h1
  · have h2 := h _ h1
    have h3 := hl l
    rw [map_add] at h2; omega

omit [Fintype ι] in
/-- A front moves at most one cell per tick. -/
lemma speed (hv : Run st v) (f : V →+ ℤ) (hl : ∀ l, -1 ≤ f (st l)) {t a : ℤ}
    (h : ∀ x, v t x → f x ≤ a) (h' : ∀ x, v (t - 1) x → f x ≤ a) (s : ℕ) :
    (∀ x, v (t + s) x → f x ≤ a + s) ∧ ∀ x, v (t + s - 1) x → f x ≤ a + s := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring,
      show a + ((s + 1 : ℕ) : ℤ) = a + s + 1 by push_cast; ring]
    exact ⟨speed1 hv f hl ih.1 (fun x hx => (ih.2 x hx).trans (by omega)), fun x hx => by have := ih.1 x hx; omega⟩

omit [Fintype ι] in
lemma Ax.ge {f : V →+ ℤ} (h : Ax st f) (l : ι) : -1 ≤ f (st l) := by
  obtain ⟨l₀, h0, h1⟩ := h
  by_cases hl : l = l₀
  · rw [hl, h0]
  · have := h1 l hl; omega

omit [Fintype ι] in
/-- A front that is reached by the newer layer moves out by one cell per tick for ever. -/
lemma expand (hv : Run st v) (f : V →+ ℤ) (hf : Ax st f) {t a : ℤ}
    (h : ∀ x, v t x → f x ≤ a) (h' : ∀ x, v (t - 1) x → f x ≤ a) (x : V)
    (hx : v t x) (hxa : f x = a) (s : ℕ) : ∃ y, v (t + s) y ∧ f y = a + s := by
  have hge := hf.ge
  obtain ⟨l₀, h0, h1⟩ := hf
  induction s with
  | zero => exact ⟨x, by simpa using hx, by simpa using hxa⟩
  | succ s ih =>
    obtain ⟨y, hy, hya⟩ := ih
    obtain ⟨b1, b2⟩ := speed hv f hge h h' s
    refine ⟨y - st l₀, ?_, by rw [map_sub, hya, h0]; push_cast; ring⟩
    rw [show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring]
    exact hv.tipUp f l₀ h0 h1 _ y hy (fun x hx => by rw [hya]; exact b1 x hx)
      (fun x hx => by rw [hya]; exact b2 x hx)

/-- At tick `t` the front of `f` lies at `N`, and it moves out by one cell per tick for ever. -/
def Fw (v : ℤ → V → Prop) (f : V →+ ℤ) (t N : ℤ) : Prop :=
  (∀ x, v t x ∨ v (t - 1) x → f x ≤ N) ∧ ∀ s : ℕ, ∃ y, v (t + s) y ∧ f y = N + s

/-- A front moves out for ever, either forwards or backwards in time. In the second case the newer
layer lies strictly behind it. The run seen backwards from tick `T` is `fun s => v (T - 1 - s)`. -/
lemma turn (hv : Run st v) (f : V →+ ℤ) (hf : Ax st f) (T t : ℤ)
    (hfin : {x | v t x ∨ v (t - 1) x}.Finite) (hne : ∃ x, v t x ∨ v (t - 1) x) :
    (∃ N, Fw v f t N) ∨
      ∃ N, Fw (fun s => v (T - 1 - s)) f (T - t) N ∧ ∀ x, v t x → f x ≤ N - 1 := by
  obtain ⟨x, hx, hmax⟩ := Set.exists_max_image _ f hfin hne
  by_cases h : ∃ y, v t y ∧ f y = f x
  · obtain ⟨y, hy, hyx⟩ := h
    exact Or.inl ⟨f x, hmax, expand hv f hf (fun y hy => hmax y (Or.inl hy))
      (fun y hy => hmax y (Or.inr hy)) y hy hyx⟩
  · push Not at h
    have hx' : v (t - 1) x := hx.resolve_left fun h' => h x h' rfl
    have e1 : T - 1 - (T - t) = t - 1 := by ring
    have e2 : T - 1 - (T - t - 1) = t := by ring
    refine Or.inr ⟨f x, ⟨fun y hy => ?_, ?_⟩, fun y hy => ?_⟩
    · simp only [e1, e2] at hy
      exact hmax y hy.symm
    · exact expand (hv.rev T) f hf (t := T - t) (a := f x)
        (fun y hy => hmax y (Or.inr (by simpa only [e1] using hy)))
        (fun y hy => hmax y (Or.inl (by simpa only [e2] using hy))) x (by simpa only [e1] using hx') rfl
    · have h1 := hmax y (Or.inl hy)
      have h2 := h y hy
      omega

omit [Fintype ι] in
lemma zero_fwd (hv : Run st v) {t : ℤ} (h : ∀ x, ¬ v t x) (h' : ∀ x, ¬ v (t - 1) x) (s : ℕ) :
    (∀ x, ¬ v (t + s) x) ∧ ∀ x, ¬ v (t + s - 1) x := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring]
    refine ⟨fun x hx => ?_, ih.1⟩
    rcases hv.up _ x hx with h1 | ⟨l, h1⟩
    · exact ih.2 _ h1
    · exact ih.1 _ h1

omit [Fintype ι] in
lemma zero_all (hv : Run st v) {t : ℤ} (h : ∀ x, ¬ v t x) (h' : ∀ x, ¬ v (t - 1) x) (s : ℤ)
    (x : V) : ¬ v s x := by
  rcases le_total t s with hs | hs
  · obtain ⟨n, rfl⟩ := Int.le.dest hs
    exact (zero_fwd hv h h' n).1 x
  · obtain ⟨n, rfl⟩ := Int.le.dest hs
    have := (zero_fwd (hv.rev (s + n)) (t := 0) (fun x => by rw [sub_zero]; exact h' x)
      (fun x => by rw [show s + (n : ℤ) - 1 - (0 - 1) = s + n by ring]; exact h x) n).2 x
    rwa [show s + (n : ℤ) - 1 - (0 + n - 1) = s by ring] at this

lemma fin_fwd (hv : Run st v) {t : ℤ} (h : {x | v t x}.Finite)
    (h' : {x | v (t - 1) x}.Finite) (s : ℕ) :
    {x | v (t + s) x}.Finite ∧ {x | v (t + s - 1) x}.Finite := by
  induction s with
  | zero => simpa using ⟨h, h'⟩
  | succ s ih =>
    rw [show t + ((s + 1 : ℕ) : ℤ) - 1 = t + s by push_cast; ring,
      show t + ((s + 1 : ℕ) : ℤ) = t + s + 1 by push_cast; ring]
    refine ⟨((Set.finite_iUnion fun l => ih.1.preimage
      (add_left_injective (st l)).injOn).union ih.2).subset fun x hx => ?_, ih.1⟩
    rcases hv.up _ x hx with h1 | ⟨l, h1⟩
    · exact Or.inr h1
    · exact Or.inl (Set.mem_iUnion.2 ⟨l, h1⟩)

/-- The earliest tick `a` from which two given fronts both move out, and what this costs in width. -/
lemma first (hv : Run st v) (f g : V →+ ℤ) (hf : Ax st f) (hg : Ax st g) (T : ℤ) {t₀ : ℕ}
    (hfin : ∀ t : ℕ, {x | v t x ∨ v (t - 1) x}.Finite)
    (hne : ∀ t : ℕ, ∃ x, v t x ∨ v (t - 1) x)
    (h1 : ∃ N, Fw v f t₀ N) (h2 : ∃ N, Fw v g t₀ N) :
    ∃ a : ℕ, a ≤ t₀ ∧ ∃ M M', Fw v f a M ∧ Fw v g a M' ∧
      (a = 0 ∨ (∃ y, v (-1) y ∧ M + a - 1 ≤ f y) ∨ ∃ y, v (-1) y ∧ M' + a - 1 ≤ g y) := by
  classical
  have hex : ∃ a : ℕ, (∃ N, Fw v f a N) ∧ ∃ N, Fw v g a N := ⟨t₀, h1, h2⟩
  have key : ∀ h : V →+ ℤ, Ax st h → ∀ (a : ℕ) (M : ℤ), Fw v h ((a + 1 : ℕ) : ℤ) M →
      (¬ ∃ N, Fw v h a N) → ∃ y, v (-1) y ∧ M + (a + 1 : ℕ) - 1 ≤ h y := fun h hh a M hM hno => by
    obtain ⟨N, hN, hlt⟩ := (turn hv h hh T a (hfin a) (hne a)).resolve_left hno
    obtain ⟨y, hy, hy'⟩ := hN.2 a
    obtain ⟨z, hz, hz'⟩ := hM.2 0
    have h3 := speed1 hv h hh.ge (t := a) (a := N - 1) hlt
      (fun x hx => (hN.1 x (Or.inl (by
        show v (T - 1 - (T - a)) x
        rwa [show T - 1 - (T - (a : ℤ)) = a - 1 by ring]))).trans (by omega)) z
      (by simpa using hz)
    refine ⟨y, ?_, ?_⟩
    · have : v (T - 1 - (T - a + a)) y := hy
      rwa [show T - 1 - (T - (a : ℤ) + a) = -1 by ring] at this
    · push_cast at hz' ⊢
      omega
  obtain ⟨⟨M, hM⟩, M', hM'⟩ := Nat.find_spec hex
  refine ⟨Nat.find hex, Nat.find_min' hex ⟨h1, h2⟩, M, M', hM, hM', ?_⟩
  rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
  · exact Or.inl h0
  · obtain ⟨a, ha⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
    have hno := Nat.find_min hex (m := a) (by omega)
    rw [ha] at hM hM' ⊢
    rcases not_and_or.1 hno with h | h
    · exact Or.inr (Or.inl (key f hf a M hM h))
    · exact Or.inr (Or.inr (key g hg a M' hM' h))

/-- On one axis, in the middle of the run: one front moves out forwards, the other one backwards. -/
lemma split (hv : Run st v) (A : V →+ ℤ) (hA : Ax st A) (hA' : Ax st (-A)) {W W' T t₀ : ℕ}
    (h1 : W ≤ 2 * t₀) (hT : t₀ ≤ T) (h2 : W' + 2 * t₀ ≤ 2 * T)
    (hfin : {x | v t₀ x ∨ v (t₀ - 1) x}.Finite)
    (hne : ∃ x, v t₀ x ∨ v (t₀ - 1) x)
    (w0 : ∀ x y, v (-1) x → v (-1) y → A x - A y < W)
    (w1 : ∀ x y, v T x → v T y → A x - A y < W') :
    ∃ f : V →+ ℤ, (f = A ∨ f = -A) ∧ (∃ N, Fw v f t₀ N) ∧
      ∃ N, Fw (fun s => v (T - 1 - s)) (-f) ((T - t₀ : ℕ) : ℤ) N := by
  have e0 : ((T - t₀ : ℕ) : ℤ) = T - t₀ := by omega
  have e1 : (t₀ : ℤ) + ((T - t₀ : ℕ) : ℤ) = T := by omega
  have e2 : (T : ℤ) - 1 - (T - t₀ + t₀) = -1 := by ring
  rw [e0]
  obtain ⟨x, hx⟩ := hne
  rcases turn hv A hA T t₀ hfin ⟨x, hx⟩ with ⟨N, hN⟩ | ⟨N, hN, -⟩ <;>
    rcases turn hv (-A) hA' T t₀ hfin ⟨x, hx⟩ with ⟨N', hN'⟩ | ⟨N', hN', -⟩
  · exfalso
    obtain ⟨y, hy, hy'⟩ := hN.2 (T - t₀)
    obtain ⟨z, hz, hz'⟩ := hN'.2 (T - t₀)
    rw [e1] at hy hz
    have := w1 y z hy hz
    have h3 := hN.1 x hx
    have h4 := hN'.1 x hx
    rw [AddMonoidHom.neg_apply] at h4 hz'
    omega
  · exact ⟨A, Or.inl rfl, ⟨N, hN⟩, N', hN'⟩
  · exact ⟨-A, Or.inr rfl, ⟨N', hN'⟩, N, by rwa [neg_neg]⟩
  · exfalso
    obtain ⟨y, hy, hy'⟩ := hN.2 t₀
    obtain ⟨z, hz, hz'⟩ := hN'.2 t₀
    simp only [e2] at hy hz
    have := w0 y z hy hz
    have e3 : (T : ℤ) - 1 - (T - t₀) = t₀ - 1 := by ring
    have e4 : (T : ℤ) - 1 - (T - t₀ - 1) = t₀ := by ring
    have h3 := hN.1 x (by simpa only [e3, e4] using hx.symm)
    have h4 := hN'.1 x (by simpa only [e3, e4] using hx.symm)
    rw [AddMonoidHom.neg_apply] at h4 hz'
    omega

lemma fronts_abs (hv : Run st v) (A B : V →+ ℤ) (hA : Ax st A) (hA' : Ax st (-A)) (hB : Ax st B)
    (hB' : Ax st (-B)) (hX : ∀ f g : V →+ ℤ, (f = A ∨ f = -A) → (g = B ∨ g = -B) →
      ∀ l, -1 ≤ (f + g) (st l)) {W W' T : ℕ} (hT : W + W' < 2 * T)
    (f0 : {x | v 0 x}.Finite) (f1 : {x | v (-1) x}.Finite)
    (h0 : ∀ x y, (v 0 x ∨ v (-1) x) → (v 0 y ∨ v (-1) y) →
      A x - A y < W ∧ B x - B y < W)
    (h1 : ∀ x y, (v T x ∨ v (T - 1) x) → (v T y ∨ v (T - 1) y) →
      A x - A y < W' ∧ B x - B y < W') (t : ℤ) (x : V) : ¬ v t x := by
  obtain ⟨t₀, ht₀⟩ : ∃ t₀ : ℕ, t₀ = (W + 1) / 2 := ⟨_, rfl⟩
  have hfin : ∀ t : ℕ, {x | v t x ∨ v (t - 1) x}.Finite := fun t => by
    have := fin_fwd hv (t := 0) f0 (by simpa using f1) t
    rw [zero_add] at this
    exact this.1.union this.2
  intro hx
  have hne : ∀ s : ℤ, ∃ x, v s x ∨ v (s - 1) x := fun s => by
    by_contra h
    push Not at h
    exact (zero_all hv (fun x => (h x).1) (fun x => (h x).2) t x) hx
  have htT : t₀ ≤ T := by omega
  obtain ⟨f, hf, F1, F2⟩ := split hv A hA hA' (W := W) (W' := W') (T := T) (by omega) htT (by omega)
    (hfin t₀) (hne t₀) (fun x y hx hy => (h0 x y (Or.inr hx) (Or.inr hy)).1)
    (fun x y hx hy => (h1 x y (Or.inl hx) (Or.inl hy)).1)
  obtain ⟨g, hg, G1, G2⟩ := split hv B hB hB' (W := W) (W' := W') (T := T) (by omega) htT (by omega)
    (hfin t₀) (hne t₀) (fun x y hx hy => (h0 x y (Or.inr hx) (Or.inr hy)).2)
    (fun x y hx hy => (h1 x y (Or.inl hx) (Or.inl hy)).2)
  have af : Ax st f := by rcases hf with rfl | rfl <;> assumption
  have ag : Ax st g := by rcases hg with rfl | rfl <;> assumption
  have af' : Ax st (-f) := by rcases hf with rfl | rfl <;> simpa
  have ag' : Ax st (-g) := by rcases hg with rfl | rfl <;> simpa
  -- widths, along `f` and `g`
  have wf0 : ∀ x y, (v 0 x ∨ v (-1) x) → (v 0 y ∨ v (-1) y) →
      f x + (-f) y < W ∧ g x + (-g) y < W := fun x y hx hy => by
    have h2 := h0 x y hx hy
    have h3 := h0 y x hy hx
    rcases hf with rfl | rfl <;> rcases hg with rfl | rfl <;>
      simp only [AddMonoidHom.neg_apply, neg_neg] <;> constructor <;> omega
  have wf1 : ∀ x y, (v T x ∨ v (T - 1) x) → (v T y ∨ v (T - 1) y) →
      f x + (-f) y < W' ∧ g x + (-g) y < W' := fun x y hx hy => by
    have h2 := h1 x y hx hy
    have h3 := h1 y x hy hx
    rcases hf with rfl | rfl <;> rcases hg with rfl | rfl <;>
      simp only [AddMonoidHom.neg_apply, neg_neg] <;> constructor <;> omega
  obtain ⟨a, ha, M, M', hM, hM', ca⟩ := first hv f g af ag T hfin (fun s => hne s) F1 G1
  have hrev := hv.rev (T : ℤ)
  -- the run seen backwards from tick `T`
  obtain ⟨c, hc, L, L', hL, hL', cc⟩ := first hrev (-f) (-g) af' ag' T (t₀ := T - t₀)
    (fun s => by
      have := fin_fwd hrev (t := 0)
        ((hfin T).subset fun x (hx : v (T - 1 - 0) x) => Or.inr (by rwa [sub_zero] at hx))
        ((hfin T).subset fun x (hx : v (T - 1 - (0 - 1)) x) => Or.inl (by
          rwa [show (T : ℤ) - 1 - (0 - 1) = T by ring] at hx)) s
      rw [zero_add] at this
      exact this.1.union this.2)
    (fun s => by
      obtain ⟨x, hx⟩ := hne (T - s)
      exact ⟨x, by
        rw [show (T : ℤ) - 1 - (s - 1) = T - s by ring, show (T : ℤ) - 1 - s = T - s - 1 by ring]
        exact hx.symm⟩) F2 G2
  have hac : a + c ≤ T := by omega
  -- no point is ahead of both fronts
  have hsp := (speed hv (f + g) (hX f g hf hg) (t := a) (a := M + M')
    (fun x hx => add_le_add (hM.1 x (Or.inl hx)) (hM'.1 x (Or.inl hx)))
    (fun x hx => add_le_add (hM.1 x (Or.inr hx)) (hM'.1 x (Or.inr hx))) (T - c - a)).1
  have eb : (a : ℤ) + ((T - c - a : ℕ) : ℤ) = T - c := by omega
  rw [eb] at hsp
  have back : ∀ y, v (T - c) y → (-f) y ≤ L ∧ (-g) y ≤ L' := fun y hy =>
    ⟨hL.1 y (Or.inr (by
      show v (T - 1 - (c - 1)) y
      rwa [show (T : ℤ) - 1 - (c - 1) = T - c by ring])),
      hL'.1 y (Or.inr (by
      show v (T - 1 - (c - 1)) y
      rwa [show (T : ℤ) - 1 - (c - 1) = T - c by ring]))⟩
  have k1 : 0 ≤ M' + L' := by
    obtain ⟨y, hy, hy'⟩ := hM.2 (T - c - a)
    rw [eb] at hy
    have h2 := hsp y hy
    have h3 := (back y hy).2
    rw [AddMonoidHom.add_apply] at h2
    rw [AddMonoidHom.neg_apply] at h3
    omega
  have k2 : 0 ≤ M + L := by
    obtain ⟨y, hy, hy'⟩ := hM'.2 (T - c - a)
    rw [eb] at hy
    have h2 := hsp y hy
    have h3 := (back y hy).1
    rw [AddMonoidHom.add_apply] at h2
    rw [AddMonoidHom.neg_apply] at h3
    omega
  -- the fronts at the first pair and at the last pair
  have p0 : ∀ y, v (T - 1 - (c + (T - c : ℕ))) y → v (-1) y := fun y hy => by
    rwa [show (T : ℤ) - 1 - (c + (T - c : ℕ)) = -1 by omega] at hy
  have p1 : ∀ y, v (a + (T - a : ℕ)) y → v T y := fun y hy => by
    rwa [show (a : ℤ) + (T - a : ℕ) = T by omega] at hy
  have s1 : a + (T - c) ≤ W := by
    obtain ⟨y, hy, hy'⟩ := hL.2 (T - c)
    obtain ⟨z, hz, hz'⟩ := hL'.2 (T - c)
    have hy := p0 y hy
    have hz := p0 z hz
    rcases ca with ca | ⟨u, hu, hu'⟩ | ⟨u, hu, hu'⟩
    · obtain ⟨u, hu, hu'⟩ := hM.2 0
      have h2 := (wf0 u y (Or.inl (by simpa [ca] using hu)) (Or.inr hy)).1
      push_cast at hu'
      omega
    · have h2 := (wf0 u y (Or.inr hu) (Or.inr hy)).1
      omega
    · have h2 := (wf0 u z (Or.inr hu) (Or.inr hz)).2
      omega
  have s2 : c + (T - a) ≤ W' := by
    obtain ⟨y, hy, hy'⟩ := hM.2 (T - a)
    obtain ⟨z, hz, hz'⟩ := hM'.2 (T - a)
    have hy := p1 y hy
    have hz := p1 z hz
    rcases cc with cc | ⟨u, hu, hu'⟩ | ⟨u, hu, hu'⟩
    · obtain ⟨u, hu, hu'⟩ := hL.2 0
      have h2 := (wf1 y u (Or.inl hy) (Or.inr (by simpa [cc] using hu))).1
      push_cast at hu'
      omega
    · have hu : v (T - 1 - -1) u := hu
      rw [show (T : ℤ) - 1 - -1 = T by ring] at hu
      have h2 := (wf1 y u (Or.inl hy) (Or.inl hu)).1
      omega
    · have hu : v (T - 1 - -1) u := hu
      rw [show (T : ℤ) - 1 - -1 = T by ring] at hu
      have h2 := (wf1 z u (Or.inl hz) (Or.inl hu)).2
      omega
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
  cases s <;> by_cases h : a = i <;> simp [co, hop, h]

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
    cases s <;> split_ifs <;> omega


/-- The step opposite to `l`. -/
def opp (l : Fin d × Bool) : Fin d × Bool := (l.1, !l.2)

lemma hop_opp (l : Fin d × Bool) : hop (opp l) = -hop l := by
  obtain ⟨i, s⟩ := l; cases s <;> simp [hop, opp]

/-! ### The dynamics -/

variable {q : ℕ} {β : Type*}

/-- States: the values one tick ago and now. -/
abbrev Cf (d q : ℕ) := ((Fin d → ℤ) → ZMod q) × ((Fin d → ℤ) → ZMod q)

/-- What the cell `x` reads. -/
def nb (y : (Fin d → ℤ) → ZMod q) (x : Fin d → ℤ) : Fin d × Bool → ZMod q := fun l => y (x + hop l)

/-- One tick, `(p, y) ↦ (y, F y - p)`, as a permutation of the states. -/
def E (F : (Fin d × Bool → ZMod q) → ZMod q) : Equiv.Perm (Cf d q) where
  toFun c := (c.2, fun x => F (nb c.2 x) - c.1 x)
  invFun c := (fun x => F (nb c.1 x) - c.2 x, c.1)
  left_inv c := by ext x <;> simp
  right_inv c := by ext x <;> simp

/-- Whatever the other neighbours hold, some change of neighbour `l` changes `F` by exactly one. -/
def Lively (F : (Fin d × Bool → ZMod q) → ZMod q) : Prop :=
  ∀ w l, ∃ u u', F (Function.update w l u') = F (Function.update w l u) + 1

/-- The observable `G`, read `t` ticks later, as a function of the state now. -/
def obs (F : (Fin d × Bool → ZMod q) → ZMod q) (G : Cf d q → β) (t : ℤ) (c : Cf d q) : β :=
  G ((E F ^ t) c)

/-- `obs t` depends on the present value of cell `x`. -/
def S (F : (Fin d × Bool → ZMod q) → ZMod q) (G : Cf d q → β) (t : ℤ) (x : Fin d → ℤ) : Prop :=
  ∃ c : Cf d q, ∃ z, obs F G t c ≠ obs F G t (c.1, Function.update c.2 x z)

variable {F : (Fin d × Bool → ZMod q) → ZMod q} {G : Cf d q → β}

lemma obs_succ (t : ℤ) (c : Cf d q) : obs F G (t + 1) c = obs F G t (E F c) := by
  unfold obs; rw [zpow_add, zpow_one]; rfl

lemma nb_congr {y y' : (Fin d → ℤ) → ZMod q} {x : Fin d → ℤ} (h : ∀ l, y (x + hop l) = y' (x + hop l)) :
    nb y x = nb y' x := funext h

/-- Dependence on the older value of `x` at `t + 1` is dependence on the present one at `t`. -/
lemma old_iff (t : ℤ) (x : Fin d → ℤ) :
    (∃ c : Cf d q, ∃ z, obs F G (t + 1) c ≠ obs F G (t + 1) (Function.update c.1 x z, c.2)) ↔
      S F G t x := by
  constructor
  · rintro ⟨c, z, h⟩
    refine ⟨E F c, F (nb c.2 x) - z, ?_⟩
    rw [obs_succ, obs_succ] at h
    convert h using 2
    refine Prod.ext rfl (funext fun k => ?_)
    by_cases hk : k = x
    · subst hk; simp [E]
    · simp [E, hk]
  · rintro ⟨c, z, h⟩
    refine ⟨(E F).symm c, F (nb c.1 x) - z, ?_⟩
    rw [obs_succ, obs_succ, Equiv.apply_symm_apply]
    convert h using 2
    refine Prod.ext rfl (funext fun k => ?_)
    by_cases hk : k = x
    · subst hk; simp [E]
    · simp [E, hk]

lemma old_eq {t : ℤ} {x : Fin d → ℤ} (h : ¬ S F G (t - 1) x) (c : Cf d q) (z : ZMod q) :
    obs F G t (Function.update c.1 x z, c.2) = obs F G t c := by
  by_contra hne
  refine h ((old_iff (t - 1) x).1 ⟨c, z, ?_⟩)
  rw [sub_add_cancel]; exact fun e => hne e.symm

/-- Present values on a finite set of cells on which `obs t` does not depend can be changed. -/
lemma new_eq {t : ℤ} (A : Finset (Fin d → ℤ)) (h : ∀ x ∈ A, ¬ S F G t x) :
    ∀ (p y y' : (Fin d → ℤ) → ZMod q), (∀ x, x ∉ A → y x = y' x) → obs F G t (p, y) = obs F G t (p, y') := by
  classical
  induction A using Finset.induction_on with
  | empty => intro p y y' hy; rw [funext fun x => hy x (by simp)]
  | insert a A ha ih =>
    intro p y y' hy
    have h1 : obs F G t (p, y) = obs F G t (p, Function.update y a (y' a)) := by
      by_contra hne; exact h a (by simp) ⟨(p, y), y' a, hne⟩
    rw [h1]
    refine ih (fun x hx => h x (by simp [hx])) p _ _ fun x hx => ?_
    by_cases hxa : x = a
    · subst hxa; simp
    · rw [Function.update_of_ne hxa]; exact hy x (by simp [hxa, hx])

/-- The neighbours of a cell. -/
def ring (x : Fin d → ℤ) : Finset (Fin d → ℤ) := univ.image fun l : Fin d × Bool => x + hop l

lemma mem_ring {x k : Fin d → ℤ} (l : Fin d × Bool) (h : k + hop l = x) : k ∈ ring x := by
  refine mem_image.2 ⟨opp l, mem_univ _, ?_⟩
  rw [hop_opp, ← h]; abel

lemma not_nb {x k : Fin d → ℤ} (h : k ∉ ring x) (y : (Fin d → ℤ) → ZMod q) (z : ZMod q) :
    nb (Function.update y x z) k = nb y k :=
  nb_congr fun l => Function.update_of_ne (fun e => h (mem_ring l e)) _ _

lemma S_up (t : ℤ) (x : Fin d → ℤ) (h : S F G (t + 1) x) :
    S F G (t - 1) x ∨ ∃ l, S F G t (x + hop l) := by
  by_contra hno
  push Not at hno
  obtain ⟨c, z, hne⟩ := h
  refine hne ?_
  rw [obs_succ, obs_succ]
  have h1 := old_eq hno.1 (E F (c.1, Function.update c.2 x z)) (c.2 x)
  rw [← h1]
  have e : Function.update (E F (c.1, Function.update c.2 x z)).1 x (c.2 x) = c.2 := by simp [E]
  rw [e]
  refine new_eq (ring x) ?_ _ _ _ fun k hk => ?_
  · intro k hk
    obtain ⟨l, -, rfl⟩ := mem_image.1 hk
    exact hno.2 l
  · simp only [E, Equiv.coe_fn_mk]
    rw [not_nb hk]

lemma walk [NeZero q] (g : ZMod q → β) (a z : ZMod q) (h : g a ≠ g z) : ∃ b, g b ≠ g (b + 1) := by
  by_contra hno
  push Not at hno
  have : ∀ n : ℕ, g (a + n) = g a := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [← ih, hno (a + n)]; push_cast; rw [add_assoc]
  refine h ?_
  rw [← this (z - a).val, ZMod.natCast_val, ZMod.cast_id', id, add_sub_cancel]

lemma S_tip [NeZero q] (hF : Lively F) (f : (Fin d → ℤ) →+ ℤ) (l₀ : Fin d × Bool) (h0 : f (hop l₀) = -1)
    (h1 : ∀ l, l ≠ l₀ → 0 ≤ f (hop l)) (t : ℤ) (y : Fin d → ℤ) (hy : S F G t y)
    (hm : ∀ x, S F G t x → f x ≤ f y) (hm' : ∀ x, S F G (t - 1) x → f x ≤ f y) :
    S F G (t + 1) (y - hop l₀) := by
  classical
  obtain ⟨⟨P, C⟩, z, hne⟩ := hy
  obtain ⟨b, hb⟩ := walk (fun a => obs F G t (P, Function.update C y a)) (C y) z (by simpa using hne)
  set y1 := y - hop l₀ with hy1
  have hfy : f y1 = f y + 1 := by rw [hy1, map_sub, h0]; ring_nf
  obtain ⟨u, u', huu⟩ := hF (nb P y) (opp l₀)
  have hnb : ∀ u, nb (Function.update P y1 u) y = Function.update (nb P y) (opp l₀) u := fun u => by
    funext l
    unfold nb
    by_cases hl : l = opp l₀
    · subst hl; rw [hop_opp, ← sub_eq_add_neg]; simp [hy1]
    · rw [Function.update_of_ne hl, Function.update_of_ne]
      intro e
      refine hl ?_
      have e' : hop l = hop (opp l₀) := by
        rw [hop_opp]; rw [hy1, sub_eq_add_neg] at e; exact add_left_cancel e
      by_contra hne'
      have h2 := h1 (opp l) (fun e2 => hne' (by rw [← e2]; simp [opp]))
      rw [hop_opp, map_neg, e', hop_opp, map_neg, h0] at h2
      omega
  have hfar : ¬ S F G (t - 1) y1 := fun h => by have := hm' _ h; omega
  -- the common older slice
  let p : (Fin d → ℤ) → ZMod q := fun x => F (nb (Function.update P y1 u) x) - Function.update C y b x
  refine ⟨(p, Function.update P y1 u), u', ?_⟩
  rw [obs_succ, obs_succ]
  have eA : E F (p, Function.update P y1 u) = (Function.update P y1 u, Function.update C y b) := by
    refine Prod.ext rfl (funext fun x => ?_)
    show F _ - (F _ - _) = _
    abel
  have rA : obs F G t (E F (p, Function.update P y1 u)) = obs F G t (P, Function.update C y b) := by
    rw [eA]; exact old_eq hfar (P, Function.update C y b) u
  have rB : obs F G t (E F (p, Function.update (Function.update P y1 u) y1 u')) =
      obs F G t (P, Function.update C y (b + 1)) := by
    rw [Function.update_idem, ← old_eq hfar (P, Function.update C y (b + 1)) u']
    refine new_eq ((ring y1).erase y) ?_ _ _ _ fun k hk => ?_
    · intro k hk hS
      obtain ⟨hky, hk⟩ := mem_erase.1 hk
      obtain ⟨l, -, rfl⟩ := mem_image.1 hk
      have hl : l ≠ l₀ := fun e => hky (by rw [e, hy1, sub_add_cancel])
      have h2 := hm _ hS
      have h3 := h1 l hl
      rw [map_add] at h2
      omega
    · show F (nb (Function.update P y1 u') k) - (F (nb (Function.update P y1 u) k) - _) = _
      by_cases hky : k = y
      · subst hky
        rw [hnb, hnb, huu]
        simp only [Function.update_self]
        abel
      · have hk' : k ∉ ring y1 := fun h => hk (mem_erase.2 ⟨hky, h⟩)
        rw [not_nb hk', not_nb hk', Function.update_of_ne hky]
        show _ = Function.update C y (b + 1) k
        rw [Function.update_of_ne hky]
        abel
  rw [rA]
  show obs F G t (P, Function.update C y b) ≠ obs F G t (E F (p, Function.update (Function.update P y1 u) y1 u'))
  rw [rB]
  exact hb

/-! ### Time reversal -/

lemma swap_zpow (n : ℕ) (c : Cf d q) : ((E F ^ (n : ℤ)) c).swap = (E F ^ (-(n : ℤ))) c.swap := by
  have h1 : ∀ c : Cf d q, (E F c).swap = (E F)⁻¹ c.swap := fun c => rfl
  rw [zpow_neg, zpow_natCast, ← inv_pow]
  induction n generalizing c with
  | zero => rfl
  | succ n ih => rw [pow_succ, pow_succ, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih, h1]

lemma swap_z (t : ℤ) (c : Cf d q) : ((E F ^ t) c).swap = (E F ^ (-t)) c.swap := by
  obtain ⟨n, rfl | rfl⟩ := t.eq_nat_or_neg
  · exact swap_zpow n c
  · have := swap_zpow (F := F) n c.swap
    rw [Prod.swap_swap] at this
    rw [neg_neg, ← this, Prod.swap_swap]

lemma obs_swap (t : ℤ) (c : Cf d q) : obs F (fun c => G c.swap) t c = obs F G (-t) c.swap := by
  show G ((E F ^ t) c).swap = G ((E F ^ (-t)) c.swap)
  rw [swap_z]

lemma S_swap (t : ℤ) (x : Fin d → ℤ) : S F (fun c => G c.swap) t x ↔ S F G (-1 - t) x := by
  rw [← old_iff (-1 - t) x, show -1 - t + 1 = -t by ring]
  constructor
  · rintro ⟨c, z, h⟩
    rw [obs_swap, obs_swap] at h
    exact ⟨c.swap, z, h⟩
  · rintro ⟨c, z, h⟩
    refine ⟨c.swap, z, ?_⟩
    rw [obs_swap, obs_swap]
    exact h

theorem S_run [NeZero q] (hF : Lively F) : Run hop (S F G) where
  up := S_up
  dn t x h := by
    have := S_up (F := F) (G := fun c => G c.swap) (-1 - t) x
      ((S_swap _ _).2 (by rwa [show -1 - (-1 - t + 1) = t - 1 by ring]))
    simp only [S_swap] at this
    rwa [show -1 - (-1 - t - 1) = t + 1 by ring, show -1 - (-1 - t) = t by ring] at this
  tipUp := S_tip hF
  tipDn f l₀ h0 h1 t y hy hm hm' := by
    have e1 : -1 - (-1 - t) = t := by ring
    have e2 : -1 - (-1 - t - 1) = t + 1 := by ring
    have e3 : -1 - (-1 - t + 1) = t - 1 := by ring
    have := S_tip (G := fun c => G c.swap) hF f l₀ h0 h1 (-1 - t) y ((S_swap _ _).2 (by rwa [e1]))
      (fun x hx => hm x (by rw [S_swap, e1] at hx; exact hx))
      (fun x hx => hm' x (by rw [S_swap, e2] at hx; exact hx))
    rwa [S_swap, e3] at this

/-! ### No exact record -/

/-- `g` reads only the pair of slices on `B`. -/
def Reads (g : Cf d q → β) (B : Set (Fin d → ℤ)) : Prop :=
  ∀ c c' : Cf d q, (∀ x ∈ B, c.1 x = c'.1 x ∧ c.2 x = c'.2 x) → g c = g c'

/-- **No exact record.**  `g₀` reads the finite region `B` at one time, `g₁` the finite region `B'`
`T` ticks later.  If `g₁` returns `g₀` for every initial configuration and `W + W' < 2 T`, where `W`
and `W'` bound the number of layers met by `B` and `B'` along two axes, then `g₀` is constant. -/
theorem no_record [NeZero q] (hF : Lively F) {a b : Fin d} (hab : a ≠ b) {W W' T : ℕ}
    (hT : W + W' < 2 * T) {B B' : Set (Fin d → ℤ)} (hB : B.Finite) (hB' : B'.Finite)
    (w : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (w' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W')
    (g₀ g₁ : Cf d q → β) (r₀ : Reads g₀ B) (r₁ : Reads g₁ B')
    (rec : ∀ c, g₁ ((E F ^ T) c) = g₀ c) (c c' : Cf d q) : g₀ c = g₀ c' := by
  classical
  have o0 : ∀ c, obs F g₁ 0 c = g₁ c := fun c => by simp [obs]
  have oT : ∀ c, obs F g₁ T c = g₀ c := fun c => by unfold obs; rw [zpow_natCast]; exact rec c
  have in' : ∀ x, S F g₁ 0 x ∨ S F g₁ (0 - 1) x → x ∈ B' := by
    intro x hx
    by_contra hn
    rcases hx with ⟨c, z, h⟩ | hx
    · refine h ?_
      rw [o0, o0]
      exact r₁ _ _ fun k hk => ⟨rfl, (Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm⟩
    · obtain ⟨c, z, h⟩ := (old_iff _ _).2 hx
      refine h ?_
      rw [sub_add_cancel, o0, o0]
      exact r₁ _ _ fun k hk => ⟨(Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm, rfl⟩
  have inn : ∀ x, S F g₁ T x ∨ S F g₁ (T - 1) x → x ∈ B := by
    intro x hx
    by_contra hn
    rcases hx with ⟨c, z, h⟩ | hx
    · refine h ?_
      rw [oT, oT]
      exact r₀ _ _ fun k hk => ⟨rfl, (Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm⟩
    · obtain ⟨c, z, h⟩ := (old_iff _ _).2 hx
      refine h ?_
      rw [sub_add_cancel, oT, oT]
      exact r₀ _ _ fun k hk => ⟨(Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm, rfl⟩
  have none := fronts_abs (S_run (G := g₁) hF) (co a) (co b) (ax_co a) (ax_neg a) (ax_co b)
    (ax_neg b) (cross hab) (W := W') (W' := W) (T := T) (by omega)
    (hB'.subset fun x hx => in' x (Or.inl hx))
    (hB'.subset fun x hx => in' x (Or.inr (by rwa [zero_sub])))
    (fun x y hx hy => w' x (in' x (by simpa using hx)) y (in' y (by simpa using hy)))
    (fun x y hx hy => w x (inn x hx) y (inn y hy))
  -- change the present values on `B`, then the older ones
  have s1 : g₀ c = g₀ (c.1, c'.2) := by
    rw [← oT, ← oT]
    have h := new_eq (F := F) (G := g₁) (t := T) hB.toFinset (fun x _ => none T x) c.1 c.2
      (fun x => if x ∈ B then c'.2 x else c.2 x) (fun x hx => by
        have : x ∉ B := fun h => hx (hB.mem_toFinset.2 h)
        simp [this])
    refine h.trans ?_
    rw [oT, oT]
    exact r₀ _ _ fun k hk => ⟨rfl, by simp [hk]⟩
  have s2 : ∀ A : Finset (Fin d → ℤ), g₀ (c.1, c'.2) =
      g₀ (fun x => if x ∈ A then c'.1 x else c.1 x, c'.2) := by
    intro A
    induction A using Finset.induction_on with
    | empty => simp
    | insert k A _ ih =>
      rw [ih, ← oT, ← oT, ← old_eq (none (T - 1) k) _ (c'.1 k)]
      congr 2
      funext x
      by_cases hx : x = k
      · subst hx; simp
      · simp [hx]
  rw [s1, s2 hB.toFinset]
  exact r₀ _ _ fun k hk => ⟨by simp [hk], rfl⟩

/-! ### The rounded rule -/

/-- `R (sum of the six neighbours)`, `R m = ⌊(m+1)/3⌋`, representatives `0 .. q-1`. -/
def rounded (d q : ℕ) (w : Fin d × Bool → ZMod q) : ZMod q := (((∑ l, (w l).val + 1) / 3 : ℕ) : ZMod q)

theorem rounded_lively (hq : 4 ≤ q) : Lively (rounded d q) := by
  classical
  have : NeZero q := ⟨by omega⟩
  intro w l
  have key : ∀ n : ℕ, n < q → rounded d q (Function.update w l (n : ZMod q)) =
      (((n + ∑ k ∈ univ.erase l, (w k).val + 1) / 3 : ℕ) : ZMod q) := by
    intro n hn
    have h : ∑ k, (Function.update w l (n : ZMod q) k).val = n + ∑ k ∈ univ.erase l, (w k).val := by
      rw [← Finset.add_sum_erase _ _ (mem_univ l), Function.update_self, ZMod.val_natCast_of_lt hn]
      congr 1
      refine Finset.sum_congr rfl fun k hk => ?_
      rw [Function.update_of_ne (Finset.ne_of_mem_erase hk)]
    unfold rounded
    rw [h]
  set s := ∑ k ∈ univ.erase l, (w k).val
  obtain ⟨n, hn, hs⟩ : ∃ n : ℕ, n < 3 ∧ (n + 1 + s + 1) / 3 = (n + s + 1) / 3 + 1 :=
    ⟨(3 * s + 1 - s) % 3, Nat.mod_lt _ (by norm_num), by omega⟩
  refine ⟨(n : ℕ), ((n + 1 : ℕ) : ZMod q), ?_⟩
  rw [key n (by omega), key (n + 1) (by omega), hs]
  push_cast; ring_nf

/-- **The rounded rule on `ℤ³`, `q ≥ 4`.**  No non-constant function of a finite region is exactly
readable from a finite region once `2 T > W + W'`. -/
theorem rounded_no_record (hq : 4 ≤ q) {a b : Fin 3} (hab : a ≠ b) {W W' T : ℕ}
    (hT : W + W' < 2 * T) {B B' : Set (Fin 3 → ℤ)} (hB : B.Finite) (hB' : B'.Finite)
    (w : ∀ x ∈ B, ∀ y ∈ B, x a - y a < W ∧ x b - y b < W)
    (w' : ∀ x ∈ B', ∀ y ∈ B', x a - y a < W' ∧ x b - y b < W')
    (g₀ g₁ : Cf 3 q → β) (r₀ : Reads g₀ B) (r₁ : Reads g₁ B')
    (rec : ∀ c, g₁ ((E (rounded 3 q) ^ T) c) = g₀ c) (c c' : Cf 3 q) : g₀ c = g₀ c' :=
  haveI : NeZero q := ⟨by omega⟩
  no_record (rounded_lively hq) hab hT hB hB' w w' g₀ g₁ r₀ r₁ rec c c'

/-! ### No wall for every alphabet, `q = 2` and `q = 3` included

With two or three levels one free neighbour may have no effect on the rounded value.  Along the slanted
direction `4 x + 2 y + z` an extreme cell has three free neighbours, which is enough. -/

/-- After free changes of the neighbours with `f > 0`, neighbour `l₁` can change `F` by exactly one. -/
def LivelyAt (F : (Fin d × Bool → ZMod q) → ZMod q) (f : (Fin d → ℤ) →+ ℤ) (l₁ : Fin d × Bool) : Prop :=
  ∀ w : Fin d × Bool → ZMod q, ∃ w' : Fin d × Bool → ZMod q, (∀ l, f (hop l) ≤ 0 → w' l = w l) ∧
    ∃ u u', F (Function.update w' l₁ u') = F (Function.update w' l₁ u) + 1

lemma olds_eq {t : ℤ} (A : Finset (Fin d → ℤ)) (h : ∀ x ∈ A, ¬ S F G (t - 1) x) :
    ∀ (p p' y : (Fin d → ℤ) → ZMod q), (∀ x, x ∉ A → p x = p' x) → obs F G t (p, y) = obs F G t (p', y) := by
  classical
  induction A using Finset.induction_on with
  | empty => intro p p' y hy; rw [funext fun x => hy x (by simp)]
  | insert a A ha ih =>
    intro p p' y hy
    rw [← old_eq (h a (by simp)) (p, y) (p' a)]
    refine ih (fun x hx => h x (by simp [hx])) _ _ _ fun x hx => ?_
    by_cases hxa : x = a
    · subst hxa; simp
    · show Function.update p a (p' a) x = p' x
      rw [Function.update_of_ne hxa]; exact hy x (by simp [hxa, hx])

lemma tip [NeZero q] (f : (Fin d → ℤ) →+ ℤ) (l₁ : Fin d × Bool) (hF : LivelyAt F f l₁)
    (h0 : 0 < f (hop l₁)) (h1 : ∀ l, l ≠ l₁ → f (hop l) < f (hop l₁)) (t : ℤ) (y : Fin d → ℤ)
    (hy : S F G t y) (hm : ∀ x, S F G t x → f x ≤ f y) (hm' : ∀ x, S F G (t - 1) x → f x ≤ f y) :
    S F G (t + 1) (y + hop l₁) := by
  classical
  obtain ⟨⟨P₀, C⟩, z, hne⟩ := hy
  obtain ⟨w', hw', u, u', huu⟩ := hF (nb P₀ y)
  -- set the free neighbours of `y`
  let P : (Fin d → ℤ) → ZMod q := fun x =>
    if h : ∃ l, x = y + hop l ∧ 0 < f (hop l) then w' h.choose else P₀ x
  have hP : ∀ x, f x ≤ f y → P x = P₀ x := fun x hx => by
    refine dif_neg ?_
    rintro ⟨l, rfl, h⟩
    rw [map_add] at hx; omega
  have hPr : ∀ C', obs F G t (P₀, C') = obs F G t (P, C') := fun C' => by
    refine olds_eq ((ring y).filter fun x => f y < f x) (fun x hx hS => ?_) _ _ _ fun x hx => ?_
    · have := hm' x hS; have := (mem_filter.1 hx).2; omega
    · by_cases hf : f x ≤ f y
      · exact (hP x hf).symm
      · symm
        show (if h : ∃ l, x = y + hop l ∧ 0 < f (hop l) then w' h.choose else P₀ x) = P₀ x
        refine dif_neg ?_
        rintro ⟨l, rfl, h⟩
        exact hx (mem_filter.2 ⟨mem_image.2 ⟨l, mem_univ _, rfl⟩, by omega⟩)
  have hne' : obs F G t (P, C) ≠ obs F G t (P, Function.update C y z) := by
    rw [← hPr, ← hPr]; exact hne
  obtain ⟨b, hb⟩ := walk (fun a => obs F G t (P, Function.update C y a)) (C y) z (by simpa using hne')
  set y1 := y + hop l₁ with hy1
  have hfy : f y1 = f y + f (hop l₁) := by rw [hy1, map_add]
  have hhop : Function.Injective (hop : Fin d × Bool → Fin d → ℤ) := by
    rintro ⟨i, s⟩ ⟨j, r⟩ h
    have h2 := congrFun h i
    have e1 : ∀ (i j : Fin d) (s : Bool), hop (i, s) j = if j = i then (if s then 1 else -1) else 0 :=
      fun i j s => co_hop j i s
    rw [e1, e1] at h2
    by_cases hij : i = j
    · subst hij
      cases s <;> cases r <;> simp_all
    · cases s <;> simp [hij] at h2
  have hnb : ∀ u, nb (Function.update P y1 u) y = Function.update w' l₁ u := fun u => by
    funext l
    unfold nb
    by_cases hl : l = l₁
    · subst hl; simp [hy1]
    · rw [Function.update_of_ne hl, Function.update_of_ne
        (fun e => hl (hhop (add_left_cancel (e.trans hy1))))]
      by_cases hf : 0 < f (hop l)
      · have hex : ∃ l', y + hop l = y + hop l' ∧ 0 < f (hop l') := ⟨l, rfl, hf⟩
        show dite _ _ _ = _
        rw [dif_pos hex]
        exact congrArg w' (hhop (add_left_cancel hex.choose_spec.1)).symm
      · rw [hP _ (by rw [map_add]; omega), hw' l (by omega)]; rfl
  have hfar : ¬ S F G (t - 1) y1 := fun h => by have := hm' _ h; omega
  let p : (Fin d → ℤ) → ZMod q := fun x => F (nb (Function.update P y1 u) x) - Function.update C y b x
  refine ⟨(p, Function.update P y1 u), u', ?_⟩
  rw [obs_succ, obs_succ]
  have eA : E F (p, Function.update P y1 u) = (Function.update P y1 u, Function.update C y b) := by
    refine Prod.ext rfl (funext fun x => ?_)
    show F _ - (F _ - _) = _
    abel
  have rA : obs F G t (E F (p, Function.update P y1 u)) = obs F G t (P, Function.update C y b) := by
    rw [eA]; exact old_eq hfar (P, Function.update C y b) u
  have rB : obs F G t (E F (p, Function.update (Function.update P y1 u) y1 u')) =
      obs F G t (P, Function.update C y (b + 1)) := by
    rw [Function.update_idem, ← old_eq hfar (P, Function.update C y (b + 1)) u']
    refine new_eq ((ring y1).erase y) ?_ _ _ _ fun k hk => ?_
    · intro k hk hS
      obtain ⟨hky, hk⟩ := mem_erase.1 hk
      obtain ⟨l, -, rfl⟩ := mem_image.1 hk
      have hl : opp l ≠ l₁ := fun e => hky (by
        rw [hy1, ← e, hop_opp, neg_add_cancel_right])
      have h2 := hm _ hS
      have h3 := h1 _ hl
      rw [hop_opp, map_neg] at h3
      rw [map_add] at h2
      omega
    · show F (nb (Function.update P y1 u') k) - (F (nb (Function.update P y1 u) k) - _) = _
      by_cases hky : k = y
      · subst hky
        rw [hnb, hnb, huu]
        simp only [Function.update_self]
        abel
      · have hk' : k ∉ ring y1 := fun h => hk (mem_erase.2 ⟨hky, h⟩)
        rw [not_nb hk', not_nb hk', Function.update_of_ne hky]
        show _ = Function.update C y (b + 1) k
        rw [Function.update_of_ne hky]
        abel
  rw [rA]
  show obs F G t (P, Function.update C y b) ≠ obs F G t (E F (p, Function.update (Function.update P y1 u) y1 u'))
  rw [rB]
  exact hb

/-- A front reached by the present values advances for ever. -/
lemma advance [NeZero q] (f : (Fin d → ℤ) →+ ℤ) (l₁ : Fin d × Bool) (hF : LivelyAt F f l₁)
    (h0 : 0 < f (hop l₁)) (h1 : ∀ l, l ≠ l₁ → f (hop l) < f (hop l₁)) (t : ℤ) (y : Fin d → ℤ)
    (hy : S F G t y) (hm : ∀ x, S F G t x → f x ≤ f y) (hm' : ∀ x, S F G (t - 1) x → f x ≤ f y) (n : ℕ) :
    ∃ y', S F G (t + n) y' ∧ f y' = f y + n * f (hop l₁) ∧ (∀ x, S F G (t + n) x → f x ≤ f y') ∧
      ∀ x, S F G (t + n - 1) x → f x ≤ f y' := by
  induction n with
  | zero => exact ⟨y, by simpa using hy, by simp, by simpa using hm, by simpa using hm'⟩
  | succ n ih =>
    obtain ⟨y', a, b, c, e⟩ := ih
    rw [show t + ((n + 1 : ℕ) : ℤ) - 1 = t + n by push_cast; ring,
      show t + ((n + 1 : ℕ) : ℤ) = t + n + 1 by push_cast; ring]
    refine ⟨y' + hop l₁, tip f l₁ hF h0 h1 _ y' a c e, by rw [map_add, b]; push_cast; ring, ?_, ?_⟩
    · intro x hx
      rw [map_add]
      rcases S_up _ x hx with h | ⟨l, h⟩
      · have := e x h; omega
      · have h2 := c _ h
        rw [map_add] at h2
        have h3 : f (hop (opp l)) ≤ f (hop l₁) := by
          by_cases hl : opp l = l₁
          · rw [hl]
          · exact (h1 _ hl).le
        rw [hop_opp, map_neg] at h3
        omega
    · intro x hx
      rw [map_add]
      have := c x hx; omega

/-- **No wall, general form.** -/
theorem no_wall_gen [NeZero q] (f : (Fin d → ℤ) →+ ℤ) (l₁ : Fin d × Bool) (hF : LivelyAt F f l₁)
    (h0 : 0 < f (hop l₁)) (h1 : ∀ l, l ≠ l₁ → f (hop l) < f (hop l₁)) {B : Set (Fin d → ℤ)}
    (hB : B.Finite) (P : Cf d q → Prop) (r : Reads P B) {T : ℕ} (hT : 0 < T)
    (keep : ∀ c, P ((E F ^ T) c) ↔ P c) (c c' : Cf d q) : P c ↔ P c' := by
  classical
  -- both time directions at once
  have key : ∀ (G : Cf d q → Prop), Reads G B → (∀ c, G ((E F ^ T) c) = G c) →
      ∀ y, S F G 0 y → ∃ x, S F G (0 - 1) x ∧ f y < f x := by
    intro G rG kG
    have it : ∀ n : ℕ, obs F G ((T * n : ℕ) : ℤ) = G := by
      intro n
      funext c
      unfold obs
      rw [zpow_natCast]
      induction n generalizing c with
      | zero => simp
      | succ n ih => rw [Nat.mul_succ, add_comm, pow_add, Equiv.Perm.mul_apply, kG, ih]
    have inn : ∀ n : ℕ, ∀ x, S F G ((T * n : ℕ) : ℤ) x → x ∈ B := by
      rintro n x ⟨c, z, h⟩
      by_contra hn
      refine h ?_
      rw [it]
      exact rG _ _ fun k hk => ⟨rfl, (Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm⟩
    intro y₀ hy₀
    have fin0 : {x | S F G 0 x}.Finite := hB.subset fun x hx => inn 0 x (by simpa using hx)
    obtain ⟨y, hy, hmax⟩ := Set.exists_max_image {x | S F G 0 x} f fin0 ⟨y₀, hy₀⟩
    by_contra hno
    push Not at hno
    obtain ⟨M, hM⟩ := (hB.image f).bddAbove
    obtain ⟨y', a, b, -, -⟩ := advance f l₁ hF h0 h1 0 y hy hmax
      (fun x hx => (hno x hx).trans (hmax _ hy₀)) (T * (M - f y + 1).toNat)
    rw [zero_add] at a
    have h2 := hM ⟨y', inn _ _ a, rfl⟩
    rw [b] at h2
    have h3 := Int.self_le_toNat (M - f y + 1)
    have h4 : (M - f y + 1).toNat ≤ T * (M - f y + 1).toNat := Nat.le_mul_of_pos_left _ hT
    have h5 : ((M - f y + 1).toNat : ℤ) ≤ ((T * (M - f y + 1).toNat : ℕ) : ℤ) := by exact_mod_cast h4
    nlinarith
  have kP : ∀ c, P ((E F ^ T) c) = P c := fun c => propext (keep c)
  have kQ : ∀ c : Cf d q, P ((E F ^ T) c).swap = P c.swap := fun c => by
    have h := swap_z (F := F) T c
    rw [zpow_natCast, zpow_neg, zpow_natCast] at h
    rw [h, ← kP, ← Equiv.Perm.mul_apply, mul_inv_cancel, Equiv.Perm.one_apply]
  have k1 := key P r kP
  have k2 := key (fun c => P c.swap) (fun c c' h => r _ _ fun x hx => (h x hx).symm) kQ
  have o0 : ∀ c, obs F P 0 c = P c := fun c => by simp [obs]
  -- a site of the older slice beyond the newer one, and conversely: impossible
  have finB : ∀ x, S F P 0 x ∨ S F P (0 - 1) x → x ∈ B := by
    intro x hx
    by_contra hn
    rcases hx with ⟨c, z, h⟩ | hx
    · refine h ?_
      rw [o0, o0]
      exact r _ _ fun k hk => ⟨rfl, (Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm⟩
    · obtain ⟨c, z, h⟩ := (old_iff _ _).2 hx
      refine h ?_
      rw [sub_add_cancel, o0, o0]
      exact r _ _ fun k hk => ⟨(Function.update_of_ne (fun e : k = x => hn (e ▸ hk)) _ _).symm, rfl⟩
  have k2' : ∀ y, S F P (0 - 1) y → ∃ x, S F P 0 x ∧ f y < f x := fun y hy => by
    obtain ⟨x, hx, h⟩ := k2 y ((S_swap _ _).2 (by simpa using hy))
    exact ⟨x, by simpa [S_swap] using hx, h⟩
  have none : ∀ x, ¬ (S F P 0 x ∨ S F P (0 - 1) x) := by
    intro x hx
    obtain ⟨y, hy, hmax⟩ := Set.exists_max_image {x | S F P 0 x ∨ S F P (0 - 1) x} f
      (hB.subset finB) ⟨x, hx⟩
    rcases hy with hy | hy
    · obtain ⟨x, hx, h⟩ := k1 y hy; have := hmax x (Or.inr hx); omega
    · obtain ⟨x, hx, h⟩ := k2' y hy; have := hmax x (Or.inl hx); omega
  have s1 : P c = P (c.1, c'.2) := by
    rw [← o0, ← o0]
    refine (new_eq (F := F) (G := P) (t := 0) hB.toFinset (fun x _ h => none x (Or.inl h)) c.1 c.2
      (fun x => if x ∈ B then c'.2 x else c.2 x) (fun x hx => by
        have : x ∉ B := fun h => hx (hB.mem_toFinset.2 h)
        simp [this])).trans ?_
    rw [o0, o0]
    exact r _ _ fun k hk => ⟨rfl, by simp [hk]⟩
  have s2 : P (c.1, c'.2) = P c' := by
    rw [← o0, ← o0]
    refine (olds_eq (F := F) (G := P) (t := 0) hB.toFinset (fun x _ h => none x (Or.inr h)) c.1
      (fun x => if x ∈ B then c'.1 x else c.1 x) c'.2 (fun x hx => by
        have : x ∉ B := fun h => hx (hB.mem_toFinset.2 h)
        simp [this])).trans ?_
    rw [o0, o0]
    exact r _ _ fun k hk => ⟨by simp [hk], rfl⟩
  exact iff_of_eq (s1.trans s2)

/-- The slanted height `4 x + 2 y + z`. -/
def slant : (Fin 3 → ℤ) →+ ℤ := 4 • co 0 + 2 • co 1 + co 2

lemma slant_hop (i : Fin 3) (s : Bool) :
    slant (hop (i, s)) = (if s then 1 else -1) * (if i = 0 then 4 else if i = 1 then 2 else 1) := by
  simp only [slant, AddMonoidHom.add_apply, AddMonoidHom.smul_apply, co_hop]
  fin_cases i <;> cases s <;> decide

theorem rounded_livelyAt (hq : 2 ≤ q) : LivelyAt (rounded 3 q) slant (0, true) := by
  classical
  have : NeZero q := ⟨by omega⟩
  intro w
  let W : ℕ → ℕ → ℕ → Fin 3 × Bool → ZMod q := fun u a b l =>
    if l = (0, true) then (u : ZMod q) else if l = (1, true) then a else if l = (2, true) then b else w l
  set s := (w (0, false)).val + (w (1, false)).val + (w (2, false)).val with hs
  have sum : ∀ u a b : ℕ, u < 2 → a < 2 → b < 2 → rounded 3 q (W u a b) = (((s + u + a + b + 1) / 3 : ℕ) : ZMod q) := by
    intro u a b hu ha hb
    have e : ∑ l, (W u a b l).val = s + u + a + b := by
      rw [Fintype.sum_prod_type]
      simp only [Fin.sum_univ_three, Fintype.sum_bool]
      simp only [W, Prod.mk.injEq, Fin.isValue, reduceCtorEq, and_true, and_false, if_true, if_false,
        one_ne_zero, Fin.reduceEq, and_self]
      rw [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega),
        ZMod.val_natCast_of_lt (by omega)]
      omega
    unfold rounded
    rw [e]
  have upd : ∀ u u' a b : ℕ, Function.update (W u a b) (0, true) (u' : ZMod q) = W u' a b := by
    intro u u' a b
    funext l
    by_cases hl : l = (0, true)
    · subst hl; simp [W]
    · rw [Function.update_of_ne hl]; simp [W, hl]
  obtain ⟨a, b, ha, hb, h⟩ : ∃ a b : ℕ, a < 2 ∧ b < 2 ∧ (s + 1 + a + b + 1) / 3 = (s + 0 + a + b + 1) / 3 + 1 := by
    have : s % 3 = 0 ∨ s % 3 = 1 ∨ s % 3 = 2 := by omega
    rcases this with h | h | h
    · exact ⟨1, 0, by omega, by omega, by omega⟩
    · exact ⟨0, 0, by omega, by omega, by omega⟩
    · exact ⟨1, 1, by omega, by omega, by omega⟩
  refine ⟨W 0 a b, ?_, ((0 : ℕ) : ZMod q), ((1 : ℕ) : ZMod q), ?_⟩
  · rintro ⟨i, r⟩ h
    rw [slant_hop] at h
    cases r
    · simp [W]
    · exfalso; revert h; fin_cases i <;> decide
  · rw [upd, upd, sum 1 a b (by omega) ha hb, sum 0 a b (by omega) ha hb, h]
    push_cast; rfl

/-- **No wall in the rounded rule, every `q ≥ 2`.**  If a family `P` of contents of a finite region of `ℤ³`
is preserved by `T ≥ 1` ticks in all surroundings, it is empty or contains every content. -/
theorem rounded_no_wall (hq : 2 ≤ q) {B : Set (Fin 3 → ℤ)} (hB : B.Finite) (P : Cf 3 q → Prop)
    (r : Reads P B) {T : ℕ} (hT : 0 < T) (keep : ∀ c, P ((E (rounded 3 q) ^ T) c) ↔ P c) (c c' : Cf 3 q) :
    P c ↔ P c' :=
  have : NeZero q := ⟨by omega⟩
  no_wall_gen slant (0, true) (rounded_livelyAt hq) (by rw [slant_hop]; decide)
    (fun ⟨i, s⟩ h => by rw [slant_hop, slant_hop]; revert h; fin_cases i <;> cases s <;> decide)
    hB P r hT keep c c'

#print axioms no_record
#print axioms rounded_lively
#print axioms rounded_no_record
#print axioms no_wall_gen
#print axioms rounded_no_wall
end lattice
end LocalRecord
