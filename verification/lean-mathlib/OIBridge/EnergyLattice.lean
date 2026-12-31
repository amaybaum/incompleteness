import OIBridge.EnergyCore

/-!
# Densities on the lattice `ℤ^d` and on finite tori

Sums of densities with a finite window: `tot h c c'` is the total change between two states that
differ at finitely many cells.  `transfer` carries a quantity from a torus to the infinite lattice.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

namespace RoundedMod
open Rounded (IsRounding IsNbr nbr)

section densities
variable {q : ℕ} {V : Type*} [AddCommGroup V] {A : Type*} [AddCommGroup A]

/-- `c` and `c'` differ at finitely many cells. -/
def FinDiff (c c' : Cfg q V) : Prop := {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}.Finite

/-- Total change `∑ₙ (hₙ c' - hₙ c)` of the densities `h` from state `c` to state `c'`. -/
noncomputable def tot (h : V → Cfg q V → A) (c c' : Cfg q V) : A := ∑ᶠ n, (h n c' - h n c)

/-- `hₙ` depends only on the values in the window `n + R`. -/
def LocalOn (R : Finset V) (h : V → Cfg q V → A) : Prop :=
  ∀ n c c', (∀ v ∈ R, c.1 (n + v) = c'.1 (n + v) ∧ c.2 (n + v) = c'.2 (n + v)) → h n c = h n c'

lemma FinDiff.refl (c : Cfg q V) : FinDiff c c := by simp [FinDiff]

lemma FinDiff.symm {c c' : Cfg q V} (h : FinDiff c c') : FinDiff c' c := by
  unfold FinDiff at *; simpa only [ne_comm] using h

lemma FinDiff.trans {a b c : Cfg q V} (h : FinDiff a b) (h' : FinDiff b c) : FinDiff a c := by
  refine (Set.Finite.union h h').subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not] at hh hn
  rw [hh.1.1, hh.1.2, hh.2.1, hh.2.2] at hn
  simp at hn

lemma finDiff_iff {c c' : Cfg q V} : FinDiff c c' ↔ c' - c ∈ U q V := by
  show Set.Finite _ ↔ Set.Finite _
  refine iff_of_eq (congrArg Set.Finite (Set.ext fun n => ?_))
  show (c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n) ↔ (c'.1 n - c.1 n ≠ 0 ∨ c'.2 n - c.2 n ≠ 0)
  rw [sub_ne_zero, sub_ne_zero, ne_comm, ne_comm (a := c.2 n)]

lemma supp_fin {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) {c c' : Cfg q V}
    (hd : FinDiff c c') : (Function.support fun n => h n c' - h n c).Finite := by
  have : (⋃ v ∈ R, (fun n => n + v) ⁻¹' {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}).Finite :=
    R.finite_toSet.biUnion fun v _ => Set.Finite.preimage (add_left_injective v).injOn hd
  refine this.subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_setOf_eq, not_exists, not_or, not_not] at hh
  exact hn (sub_eq_zero.2 (hl n c c' hh).symm)

lemma tot_add {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) {a b c : Cfg q V}
    (h1 : FinDiff a b) (h2 : FinDiff b c) : tot h a c = tot h a b + tot h b c := by
  unfold tot
  rw [← finsum_add_distrib (supp_fin hl h1) (supp_fin hl h2)]
  exact finsum_congr fun n => by abel

/-- A potential for the total change. -/
lemma exists_pot {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h) :
    ∃ E : Cfg q V → A, ∀ c c', FinDiff c c' → E c' - E c = tot h c c' := by
  let r : Setoid (Cfg q V) := ⟨FinDiff, FinDiff.refl, FinDiff.symm, FinDiff.trans⟩
  refine ⟨fun c => tot h (Quotient.mk r c).out c, fun c c' hd => ?_⟩
  have h1 : Quotient.mk r c = Quotient.mk r c' := Quotient.sound hd
  have h2 : FinDiff (Quotient.mk r c').out c := by
    rw [← h1]; exact Quotient.exact (Quotient.out_eq (Quotient.mk r c))
  show tot h (Quotient.mk r c').out c' - tot h (Quotient.mk r c).out c = _
  rw [h1, tot_add hl h2 hd, add_sub_cancel_left]

lemma pot_ind [DecidableEq V] {R : Finset V} {h : V → Cfg q V → A} (hl : LocalOn R h)
    {E : Cfg q V → A} (hE : ∀ c c', FinDiff c c' → E c' - E c = tot h c c') {u v : Cfg q V}
    (hu : u ∈ U q V) {a b : V} (hua : ∀ s, s ≠ a → u.1 s = 0 ∧ u.2 s = 0)
    (hvb : ∀ s, s ≠ b → v.1 s = 0 ∧ v.2 s = 0)
    (hab : a - b ∉ Finset.image₂ (fun x y => x - y) R R) : Ind E u v := by
  intro c
  have h1 := hE (c + v) (c + v + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h2 := hE c (c + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h3 : tot h (c + v) (c + v + u) = tot h c (c + u) := by
    refine finsum_congr fun k => ?_
    have hU : (∀ w ∈ R, k + w ≠ a) → ∀ x : Cfg q V, h k (x + u) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hua _ (hk w hw)).1, (hua _ (hk w hw)).2]
    have hV : (∀ w ∈ R, k + w ≠ b) → ∀ x : Cfg q V, h k (x + v) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hvb _ (hk w hw)).1, (hvb _ (hk w hw)).2]
    by_cases hk : ∀ w ∈ R, k + w ≠ a
    · rw [hU hk, hU hk, sub_self, sub_self]
    · push Not at hk
      obtain ⟨w, hw, hwa⟩ := hk
      have hk' : ∀ w ∈ R, k + w ≠ b := fun w' hw' hb => hab
        (Finset.mem_image₂.2 ⟨w, hw, w', hw', by rw [← hwa, ← hb]; abel⟩)
      rw [add_right_comm, hV hk', hV hk']
  unfold M
  rw [add_right_comm, ← sub_eq_zero.2 h3, ← h1, ← h2]; abel

end densities

/-! ### The lattice `ℤ^d` -/

/-- The rounded rule mod `q` on `ℤ^d`: `(p, y) ↦ (y, ⌊(S y + r) / C⌋ - p)`, where `S y` is the
whole-number sum of the representatives `0, …, q-1` at the `2d` nearest neighbours. -/
def step {d q : ℕ} (C : ℕ) (r : ℤ) (c : Cfg q (Fin d → ℤ)) : Cfg q (Fin d → ℤ) :=
  (c.2, fun n =>
    ((⌊((Rounded.nsum (fun m => ((c.2 m).val : ℤ)) n + r : ℤ) : ℚ) / C⌋ : ℤ) : ZMod q) - c.1 n)

lemma step_eq {d q : ℕ} (C : ℕ) (r : ℤ) :
    step C r = F (q := q) (nbr d) (fun s => ⌊((s + r : ℤ) : ℚ) / (C : ℤ)⌋) := by
  funext c; unfold step F; simp only [← Rounded.S_nbr, Int.cast_natCast]; rfl

section axis
variable {k : ℕ} {a : Fin (k + 1)}

lemma nbr_cases {d : ℕ} {v : Fin d → ℤ} (hv : v ∈ nbr d) :
    (∃ i, v = Pi.single i 1) ∨ ∃ i, v = -Pi.single i 1 := by
  simp only [nbr, Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at hv
  rcases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨i, rfl⟩]

lemma single_mem {d : ℕ} (i : Fin d) : (Pi.single i 1 : Fin d → ℤ) ∈ nbr d :=
  Finset.mem_union_left _ (Finset.mem_image.2 ⟨i, Finset.mem_univ _, rfl⟩)

lemma neg_single_mem {d : ℕ} (i : Fin d) : (-Pi.single i 1 : Fin d → ℤ) ∈ nbr d :=
  Finset.mem_union_right _ (Finset.mem_image.2 ⟨i, Finset.mem_univ _, rfl⟩)

lemma nbr_neg {d : ℕ} : ∀ v ∈ nbr d, -v ∈ nbr d := by
  intro v hv
  rcases nbr_cases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact neg_single_mem i
  · rw [neg_neg]; exact single_mem i

end axis

/-- Multiplication by `k ≠ 0` as an automorphism of the additive group. -/
def mulE {K : Type*} [Field K] (k : K) (hk : k ≠ 0) : K ≃+ K :=
  { Equiv.mulLeft₀ k hk with map_add' := mul_add k }

/-! ### The bijection lemma -/

end RoundedMod

namespace RoundedMod
open Rounded (IsRounding IsNbr nbr)

section transfer
variable {q : ℕ} [NeZero q] {V W : Type*} [AddCommGroup V] [AddCommGroup W] [DecidableEq V]
  [DecidableEq W] {A : Type*} [AddCommGroup A] {N R B : Finset V} {G : ℤ → ℤ} {π : V →+ W}

/-- The rule on the quotient `W` of `V`. -/
def Fq (π : V →+ W) (N : Finset V) (G : ℤ → ℤ) (c : Cfg q W) : Cfg q W :=
  (c.2, fun k => ((G (∑ v ∈ N, ((c.2 (k + π v)).val : ℤ)) : ℤ) : ZMod q) - c.1 k)

open Classical in
/-- The state on `W` that carries the values of `x` in the window at `n`. -/
noncomputable def rd (π : V →+ W) (R : Finset V) (n : V) (x : Cfg q V) : Cfg q W :=
  (fun k => if H : ∃ v ∈ R, π (n + v) = k then x.1 (n + H.choose) else 0,
   fun k => if H : ∃ v ∈ R, π (n + v) = k then x.2 (n + H.choose) else 0)

/-- Densities on `W` give densities on `V`. -/
noncomputable def lft (π : V →+ W) (R : Finset V) (h : W → Cfg q W → A) (n : V) (x : Cfg q V) : A :=
  h (π n) (rd π R n x)

/-- `x` at `s` equals `c` at the image of `s`. -/
def EqP (π : V →+ W) (x : Cfg q V) (c : Cfg q W) (s : V) : Prop :=
  x.1 s = c.1 (π s) ∧ x.2 s = c.2 (π s)

lemma rd_eq (hi : ∀ a ∈ R, ∀ b ∈ R, π a = π b → a = b) (n : V) (x : Cfg q V) {v : V} (hv : v ∈ R) :
    (rd π R n x).1 (π n + π v) = x.1 (n + v) ∧ (rd π R n x).2 (π n + π v) = x.2 (n + v) := by
  have H : ∃ w ∈ R, π (n + w) = π n + π v := ⟨v, hv, map_add _ _ _⟩
  have h1 := H.choose_spec
  have h2 : H.choose = v := hi _ h1.1 _ hv (by
    have := h1.2; rw [map_add] at this; exact add_left_cancel this)
  constructor <;> simp only [rd] <;> rw [dif_pos H, h2]

lemma lft_eq (hi : ∀ a ∈ R, ∀ b ∈ R, π a = π b → a = b) {h : W → Cfg q W → A}
    (hl : LocalOn (R.image π) h) {n : V} {x : Cfg q V} {c : Cfg q W}
    (hx : ∀ v ∈ R, EqP π x c (n + v)) : lft π R h n x = h (π n) c :=
  hl _ _ _ fun k hk => by
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hk
    have h1 := rd_eq hi n x hv
    have h2 := hx v hv
    unfold EqP at h2
    rw [map_add] at h2
    exact ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩

lemma lft_local (hi : ∀ a ∈ R, ∀ b ∈ R, π a = π b → a = b) {h : W → Cfg q W → A}
    (hl : LocalOn (R.image π) h) : LocalOn R (lft π R h) := fun n x x' hx =>
  hl _ _ _ fun k hk => by
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hk
    have h1 := rd_eq hi n x hv
    have h2 := rd_eq hi n x' hv
    exact ⟨h1.1.trans ((hx v hv).1.trans h2.1.symm), h1.2.trans ((hx v hv).2.trans h2.2.symm)⟩

/-- `B` contains the window and the window enlarged by one step; differences of `B` embed in `W`. -/
structure Big (π : V →+ W) (N R B : Finset V) : Prop where
  sub : ∀ v ∈ R, v ∈ B
  add : ∀ v ∈ R, ∀ w ∈ N, v + w ∈ B
  inj : ∀ a ∈ B, ∀ b ∈ B, ∀ a' ∈ B, ∀ b' ∈ B, π (a - b) = π (a' - b') → a - b = a' - b'

lemma Big.inj1 (H : Big π N R B) : ∀ a ∈ B, ∀ b ∈ B, π a = π b → a = b := fun a ha b hb h => by
  have := H.inj a ha b hb b hb b hb (by rw [map_sub, map_sub, h])
  rwa [sub_self, sub_eq_zero] at this

/-- Totals agree when the states agree near `m` and nothing changes elsewhere. -/
lemma cmp (H : Big π N R B) {h : W → Cfg q W → A} (hl : LocalOn (R.image π) h) (m : V)
    {y y' : Cfg q V} {d d' : Cfg q W}
    (h1 : ∀ b ∈ B, ∀ v ∈ R, EqP π y d (m - b + v)) (h1' : ∀ b ∈ B, ∀ v ∈ R, EqP π y' d' (m - b + v))
    (h2 : ∀ s, s ≠ m → (∀ w ∈ N, s + w ≠ m) → y.1 s = y'.1 s ∧ y.2 s = y'.2 s)
    (h3 : ∀ k, k ≠ π m → (∀ w ∈ N, k + π w ≠ π m) → d.1 k = d'.1 k ∧ d.2 k = d'.2 k) :
    tot (lft π R h) y y' = tot h d d' := by
  have hi : ∀ a ∈ R, ∀ b ∈ R, π a = π b → a = b := fun a ha b hb =>
    H.inj1 a (H.sub a ha) b (H.sub b hb)
  have e1 : tot (lft π R h) y y' = ∑ b ∈ B, (lft π R h (m - b) y' - lft π R h (m - b) y) := by
    unfold tot
    rw [finsum_eq_sum_of_support_subset (s := B.image fun b => m - b),
      sum_image fun a _ b _ hab => sub_right_injective hab]
    intro n hn
    by_contra hh
    refine hn (sub_eq_zero.2 (lft_local hi hl n _ _ fun v hv => ?_))
    have := h2 (n + v)
      (fun e => hh (mem_coe.2 (mem_image.2 ⟨v, H.sub v hv, by rw [← e]; abel⟩)))
      (fun w hw e => hh (mem_coe.2 (mem_image.2 ⟨v + w, H.add v hv w hw, by rw [← e]; abel⟩)))
    exact ⟨this.1.symm, this.2.symm⟩
  have e2 : tot h d d' = ∑ b ∈ B, (h (π (m - b)) d' - h (π (m - b)) d) := by
    unfold tot
    rw [finsum_eq_sum_of_support_subset (s := B.image fun b => π (m - b)),
      sum_image fun a ha b hb hab => H.inj1 a ha b hb (by
        simp only [map_sub] at hab; exact sub_right_injective hab)]
    intro k hk
    by_contra hh
    refine hk (sub_eq_zero.2 (hl k _ _ fun v' hv' => ?_))
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hv'
    have := h3 (k + π v)
      (fun e => hh (mem_coe.2 (mem_image.2 ⟨v, H.sub v hv, by rw [map_sub, ← e]; abel⟩)))
      (fun w hw e => hh (mem_coe.2 (mem_image.2 ⟨v + w, H.add v hv w hw, by
        rw [map_sub, ← e, map_add]; abel⟩)))
    exact ⟨this.1.symm, this.2.symm⟩
  rw [e1, e2]
  refine sum_congr rfl fun b hb => ?_
  rw [lft_eq hi hl (h1 b hb), lft_eq hi hl (h1' b hb)]

lemma F_EqP {x : Cfg q V} {c : Cfg q W} {s : V} (h0 : EqP π x c s)
    (h : ∀ w ∈ N, EqP π x c (s + w)) : EqP π (F N G x) (Fq π N G c) s := by
  refine ⟨h0.2, ?_⟩
  have hS : S N x.2 s = ∑ v ∈ N, ((c.2 (π s + π v)).val : ℤ) := sum_congr rfl fun w hw => by
    rw [(h w hw).2, map_add]
  show ((G (S N x.2 s) : ℤ) : ZMod q) - x.1 s = _
  rw [hS, h0.1]; rfl

/-- A change at one cell. -/
def su {V : Type*} [DecidableEq V] (m : V) (a b : ZMod q) : Cfg q V := (Pi.single m a, Pi.single m b)

lemma su_ne {V : Type*} [AddCommGroup V] [DecidableEq V] (x : Cfg q V) {m s : V} (a b : ZMod q)
    (h : s ≠ m) : x.1 s = (x + su m a b).1 s ∧ x.2 s = (x + su m a b).2 s := by
  simp [su, h]

lemma site (H : Big π N R B) {h : W → Cfg q W → A} (hl : LocalOn (R.image π) h) (m : V)
    {x : Cfg q V} {c : Cfg q W} (hx : ∀ b ∈ B, ∀ b' ∈ B, EqP π x c (m - b + b')) (a₁ a₂ : ZMod q) :
    tot (lft π R h) x (x + su m a₁ a₂) = tot h c (c + su (π m) a₁ a₂) ∧
    tot (lft π R h) (F N G x) (F N G (x + su m a₁ a₂)) =
      tot h (Fq π N G c) (Fq π N G (c + su (π m) a₁ a₂)) := by
  have hx' : ∀ b ∈ B, ∀ b' ∈ B, EqP π (x + su m a₁ a₂) (c + su (π m) a₁ a₂) (m - b + b') := by
    intro b hb b' hb'
    by_cases hbb : b' = b
    · subst hbb
      have := hx b' hb b' hb
      rw [sub_add_cancel] at this ⊢
      exact ⟨by simp [su, this.1], by simp [su, this.2]⟩
    · have h1 := su_ne x a₁ a₂ (show m - b + b' ≠ m from fun e => hbb (by
        rw [sub_add_eq_add_sub, sub_eq_iff_eq_add] at e; exact add_left_cancel e))
      have h2 := su_ne c a₁ a₂ (show π (m - b + b') ≠ π m from fun e => hbb (H.inj1 b' hb' b hb (by
        rw [map_add, map_sub, sub_add_eq_add_sub, sub_eq_iff_eq_add] at e
        exact add_left_cancel e)))
      have := hx b hb b' hb'
      exact ⟨by rw [← h1.1, ← h2.1]; exact this.1, by rw [← h1.2, ← h2.2]; exact this.2⟩
  constructor
  · exact cmp H hl m (fun b hb v hv => hx b hb v (H.sub v hv))
      (fun b hb v hv => hx' b hb v (H.sub v hv)) (fun s hs _ => su_ne x _ _ hs)
      (fun k hk _ => su_ne c _ _ hk)
  · refine cmp H hl m
      (fun b hb v hv => F_EqP (hx b hb v (H.sub v hv)) fun w hw => by
        rw [add_assoc]; exact hx b hb _ (H.add v hv w hw))
      (fun b hb v hv => F_EqP (hx' b hb v (H.sub v hv)) fun w hw => by
        rw [add_assoc]; exact hx' b hb _ (H.add v hv w hw)) (fun s hs hw => ?_) (fun k hk hw => ?_)
    · refine ⟨(su_ne x _ _ hs).2, ?_⟩
      have : S N x.2 s = S N (x + su m a₁ a₂).2 s := sum_congr rfl fun w hwN => by
        rw [← (su_ne x a₁ a₂ (hw w hwN)).2]
      show ((G (S N x.2 s) : ℤ) : ZMod q) - x.1 s = ((G (S N (x + su m a₁ a₂).2 s) : ℤ) : ZMod q) - _
      rw [this, (su_ne x a₁ a₂ hs).1]
    · refine ⟨(su_ne c _ _ hk).2, ?_⟩
      show ((G (∑ v ∈ N, ((c.2 (k + π v)).val : ℤ)) : ℤ) : ZMod q) - c.1 k =
        ((G (∑ v ∈ N, (((c + su (π m) a₁ a₂).2 (k + π v)).val : ℤ)) : ℤ) : ZMod q) - _
      rw [sum_congr rfl fun w hwN => by rw [(su_ne c a₁ a₂ (hw w hwN)).2],
        (su_ne c a₁ a₂ hk).1]

/-- An additive functional of pairs that vanishes on one-cell changes vanishes. -/
lemma chain (T : Cfg q V → Cfg q V → A)
    (hT : ∀ a b c, FinDiff a b → FinDiff b c → T a c = T a b + T b c)
    (h0 : ∀ c n a₁ a₂, T c (c + su n a₁ a₂) = 0) (c c' : Cfg q V) (hd : FinDiff c c') :
    T c c' = 0 := by
  have hf : ∀ (c : Cfg q V) {u : Cfg q V}, u ∈ U q V → FinDiff c (c + u) := fun c u hu =>
    finDiff_iff.2 (by rwa [add_sub_cancel_left])
  have hr : ∀ c, T c c = 0 := fun c => by
    have := hT c c c (FinDiff.refl c) (FinDiff.refl c)
    rwa [left_eq_add] at this
  let Z : AddSubgroup (Cfg q V) :=
    { carrier := {u | u ∈ U q V ∧ ∀ c, T c (c + u) = 0}
      zero_mem' := ⟨(U q V).zero_mem, fun c => by rw [add_zero]; exact hr c⟩
      add_mem' := fun {a b} ha hb => ⟨(U q V).add_mem ha.1 hb.1, fun c => by
        have := hT c (c + a) (c + a + b) (hf c ha.1) (hf _ hb.1)
        rw [ha.2, hb.2, add_zero, add_assoc] at this; exact this⟩
      neg_mem' := fun {a} ha => ⟨(U q V).neg_mem ha.1, fun c => by
        have h1 := hT c (c + -a) (c + -a + a) (hf c ((U q V).neg_mem ha.1)) (hf _ ha.1)
        rw [ha.2, neg_add_cancel_right, hr, add_zero] at h1; exact h1.symm⟩ }
  have hU : U q V ≤ Z := U_le
    (fun n => ⟨P_mem n, fun c => by
      have := h0 c n 1 0
      rwa [show su n 1 0 = (P n : Cfg q V) by simp [su, P]] at this⟩)
    (fun n => ⟨Y_mem n, fun c => by
      have := h0 c n 0 1
      rwa [show su n 0 1 = (Y n : Cfg q V) by simp [su, Y]] at this⟩)
  have := (hU (finDiff_iff.1 hd)).2 c
  rwa [add_sub_cancel] at this

/-- If the net has no conserved quantity with window `R`, neither has a quotient that is large
compared with `R`. -/
theorem transfer (H : Big π N R B) (hsurj : Function.Surjective π) (κ : A ≃+ A)
    {h : W → Cfg q W → A} (hl : LocalOn (R.image π) h)
    (hcons : ∀ c c', FinDiff c c' → tot h (Fq π N G c) (Fq π N G c') = κ (tot h c c'))
    (main : ∀ h' : V → Cfg q V → A, LocalOn R h' →
      (∀ c c', FinDiff c c' → tot h' (F N G c) (F N G c') = κ (tot h' c c')) →
      ∀ c c', FinDiff c c' → tot h' c c' = 0) (c c' : Cfg q W) (hd : FinDiff c c') :
    tot h c c' = 0 := by
  have hi : ∀ a ∈ R, ∀ b ∈ R, π a = π b → a = b := fun a ha b hb =>
    H.inj1 a (H.sub a ha) b (H.sub b hb)
  have hl' := lft_local hi hl
  have hfs' : ∀ (c : Cfg q W) (m : W) (a₁ a₂ : ZMod q), FinDiff c (c + su m a₁ a₂) :=
    fun c m a₁ a₂ => (Set.finite_singleton m).subset fun s hs => by
      by_contra hn
      have := su_ne c a₁ a₂ hn
      exact hs.elim (fun h => h this.1) (fun h => h this.2)
  have hF : ∀ {a b : Cfg q V}, FinDiff a b → FinDiff (F N G a) (F N G b) := fun {a b} hab => by
    have := F_mem N G (finDiff_iff.1 hab) a
    rw [add_sub_cancel] at this
    exact finDiff_iff.2 this
  have hnet := main (lft π R h) hl' fun x x' hxx => by
    refine sub_eq_zero.1 (chain (fun x x' => tot (lft π R h) (F N G x) (F N G x') -
      κ (tot (lft π R h) x x')) (fun a b c hab hbc => ?_) (fun x m a₁ a₂ => ?_) x x' hxx)
    · rw [tot_add hl' hab hbc, tot_add hl' (hF hab) (hF hbc), map_add]; abel
    · classical
      set c : Cfg q W :=
        (fun k => if K : ∃ t, (∃ b ∈ B, ∃ b' ∈ B, t = b' - b) ∧ π (m + t) = k
          then x.1 (m + K.choose) else 0,
         fun k => if K : ∃ t, (∃ b ∈ B, ∃ b' ∈ B, t = b' - b) ∧ π (m + t) = k
          then x.2 (m + K.choose) else 0) with hc
      have hx : ∀ b ∈ B, ∀ b' ∈ B, EqP π x c (m - b + b') := by
        intro b hb b' hb'
        have K : ∃ t, (∃ b ∈ B, ∃ b' ∈ B, t = b' - b) ∧ π (m + t) = π (m - b + b') :=
          ⟨b' - b, ⟨b, hb, b', hb', rfl⟩, by congr 1; abel⟩
        obtain ⟨⟨b1, hb1, b1', hb1', e⟩, e2⟩ := K.choose_spec
        have e3 : K.choose = b' - b := by
          rw [e]
          refine H.inj _ hb1' _ hb1 _ hb' _ hb ?_
          rw [← e]
          exact add_left_cancel ((map_add π _ _).symm.trans (e2.trans ((congrArg π
            (show m - b + b' = m + (b' - b) by abel)).trans (map_add π _ _))))
        have e4 : m - b + b' = m + (b' - b) := by abel
        constructor
        · rw [hc]; simp only; rw [dif_pos K, e3, ← e4]
        · rw [hc]; simp only; rw [dif_pos K, e3, ← e4]
      have h1 := site (G := G) H hl m hx a₁ a₂
      rw [h1.1, h1.2, hcons _ _ (hfs' _ _ _ _), sub_self]
  refine chain (fun c c' => tot h c c') (fun a b c hab hbc => tot_add hl hab hbc)
    (fun c k a₁ a₂ => ?_) c c' hd
  obtain ⟨m, rfl⟩ := hsurj k
  have h1 := site (G := G) H hl m (x := (fun s => c.1 (π s), fun s => c.2 (π s))) (c := c)
    (fun _ _ _ _ => ⟨rfl, rfl⟩) a₁ a₂
  rw [← h1.1]
  exact hnet _ _ (finDiff_iff.2 (by
    rw [add_sub_cancel_left]
    refine (Set.finite_singleton m).subset fun s hs => ?_
    by_contra hn
    rw [Set.mem_singleton_iff] at hn
    simp [su, hn] at hs))

end transfer

/-! ### The torus with sides `L i` -/

/-- The torus with sides `L i`. -/
abbrev Tor {d : ℕ} (L : Fin d → ℕ) := (i : Fin d) → ZMod (L i)

/-- Reduction of a cell of `ℤ^d` to the torus. -/
def red {d : ℕ} (L : Fin d → ℕ) : (Fin d → ℤ) →+ Tor L where
  toFun x i := (x i : ZMod (L i))
  map_zero' := by ext i; simp
  map_add' x y := by ext i; simp

/-- The rounded rule mod `q` on the torus: `(p, y) ↦ (y, ⌊(S y + r) / C⌋ - p)`, where `S y` is the
whole-number sum of the representatives `0, …, q-1` at the `2d` nearest neighbours. -/
def torStep {d q : ℕ} (L : Fin d → ℕ) (C : ℕ) (r : ℤ) (c : Cfg q (Tor L)) : Cfg q (Tor L) :=
  (c.2, fun n => ((⌊((∑ i, (((c.2 (n + Pi.single i 1)).val : ℤ) + ((c.2 (n - Pi.single i 1)).val : ℤ))
    + r : ℤ) : ℚ) / C⌋ : ℤ) : ZMod q) - c.1 n)

lemma red_single {d : ℕ} (L : Fin d → ℕ) (i : Fin d) :
    red L (Pi.single i 1) = (Pi.single i 1 : Tor L) := by
  funext s
  show (((Pi.single i 1 : Fin d → ℤ) s : ℤ) : ZMod (L s)) = _
  by_cases h : s = i
  · subst h; simp
  · simp [h]

lemma torStep_eq {d q : ℕ} (L : Fin d → ℕ) (C : ℕ) (r : ℤ) :
    torStep L C r = Fq (q := q) (red L) (nbr d) (fun s => ⌊((s + r : ℤ) : ℚ) / (C : ℤ)⌋) := by
  funext c
  refine Prod.ext rfl (funext fun n => ?_)
  have h := Rounded.S_nbr (fun v => ((c.2 (n + red L v)).val : ℤ)) 0
  have h1 : ∑ v ∈ nbr d, ((c.2 (n + red L v)).val : ℤ) = ∑ i,
      (((c.2 (n + Pi.single i 1)).val : ℤ) + ((c.2 (n - Pi.single i 1)).val : ℤ)) := by
    refine Eq.trans ?_ (h.trans ?_)
    · unfold Rounded.S; simp only [zero_add]
    · unfold Rounded.nsum
      simp only [zero_add, zero_sub, map_neg, red_single, sub_eq_add_neg]
  show _ = ((⌊((∑ v ∈ nbr d, ((c.2 (n + red L v)).val : ℤ) + r : ℤ) : ℚ) / (C : ℤ)⌋ : ℤ) : ZMod q) - _
  rw [h1, Int.cast_natCast]; rfl

lemma nbr_bd {d : ℕ} {w : Fin d → ℤ} (hw : w ∈ insert 0 (nbr d)) (i : Fin d) :
    -1 ≤ w i ∧ w i ≤ 1 := by
  rcases Finset.mem_insert.1 hw with rfl | hw
  · simp
  · rcases nbr_cases hw with ⟨s, rfl⟩ | ⟨s, rfl⟩ <;>
    · simp only [Pi.neg_apply, Pi.single_apply]; split_ifs <;> omega

lemma big_tor {d : ℕ} (L : Fin d → ℕ) (R : Finset (Fin d → ℤ))
    (hL : ∀ i, ∀ u ∈ R, ∀ v ∈ R, 2 * (u i - v i) + 4 < L i) :
    Big (red L) (nbr d) R (Finset.image₂ (fun x y => x + y) R (insert 0 (nbr d))) where
  sub v hv := Finset.mem_image₂.2 ⟨v, hv, 0, Finset.mem_insert_self _ _, add_zero v⟩
  add v hv w hw := Finset.mem_image₂.2 ⟨v, hv, w, Finset.mem_insert_of_mem hw, rfl⟩
  inj := by
    intro a ha b hb a' ha' b' hb' h
    obtain ⟨u1, hu1, w1, hw1, rfl⟩ := Finset.mem_image₂.1 ha
    obtain ⟨u2, hu2, w2, hw2, rfl⟩ := Finset.mem_image₂.1 hb
    obtain ⟨u3, hu3, w3, hw3, rfl⟩ := Finset.mem_image₂.1 ha'
    obtain ⟨u4, hu4, w4, hw4, rfl⟩ := Finset.mem_image₂.1 hb'
    funext i
    have h1 : (((u1 + w1 - (u2 + w2)) i : ℤ) : ZMod (L i)) = ((u3 + w3 - (u4 + w4)) i : ℤ) :=
      congrFun h i
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h1
    simp only [Pi.sub_apply, Pi.add_apply] at h1 ⊢
    have b1 := nbr_bd hw1 i
    have b2 := nbr_bd hw2 i
    have b3 := nbr_bd hw3 i
    have b4 := nbr_bd hw4 i
    have l1 := hL i u1 hu1 u2 hu2
    have l2 := hL i u2 hu2 u1 hu1
    have l3 := hL i u3 hu3 u4 hu4
    have l4 := hL i u4 hu4 u3 hu3
    have := Int.eq_zero_of_abs_lt_dvd h1 (by rw [abs_lt]; constructor <;> omega)
    omega

end RoundedMod
