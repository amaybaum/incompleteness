import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
/-!
Hidden states `H`. Settings `x y : Bool`. Answers with sign: `A x y h`, `B x y h` in {1,-1}; each may depend on the far setting.
A preparation is any weight `m : H → ℝ`. `P` is the set of preparations observers can make.
-/
open Finset
namespace Balance
variable {H : Type*} [Fintype H]

/-- mean of `f` under the preparation `m` -/
def E (m f : H → ℝ) : ℝ := ∑ h, m h * f h

/-- no signals for the preparation `m`: neither mean depends on the far setting -/
def NoSignal (A B : Bool → Bool → H → ℝ) (m : H → ℝ) : Prop :=
  (∀ x y y', E m (A x y) = E m (A x y')) ∧ (∀ y x x', E m (B x y) = E m (B x' y))

/-- value of Bell's experiment -/
def S (A B : Bool → Bool → H → ℝ) (m : H → ℝ) : ℝ :=
  E m (fun h => A false false h * B false false h) + E m (fun h => A false true h * B false true h)
  + E m (fun h => A true false h * B true false h) - E m (fun h => A true true h * B true true h)

/-- the preparations show every feature: only the zero function has mean 0 in all of them -/
def ShowsAll (P : Set (H → ℝ)) : Prop := ∀ f : H → ℝ, (∀ m ∈ P, E m f = 0) → f = 0

theorem E_sub (m f g : H → ℝ) : E m (fun h => f h - g h) = E m f - E m g := by
  simp [E, mul_sub, Finset.sum_sub_distrib]

/-- If the preparations show every feature and none of them signals, no answer depends on the far setting at all. -/
theorem local_of_showsAll (A B : Bool → Bool → H → ℝ) (P : Set (H → ℝ)) (hP : ShowsAll P)
    (ns : ∀ m ∈ P, NoSignal A B m) :
    (∀ x y y' h, A x y h = A x y' h) ∧ (∀ y x x' h, B x y h = B x' y h) := by
  constructor
  · intro x y y' h
    have := hP (fun h => A x y h - A x y' h) (fun m hm => by rw [E_sub, (ns m hm).1 x y y', sub_self])
    have := congrFun this h; simpa [sub_eq_zero] using this
  · intro y x x' h
    have := hP (fun h => B x y h - B x' y h) (fun m hm => by rw [E_sub, (ns m hm).2 y x x', sub_self])
    have := congrFun this h; simpa [sub_eq_zero] using this

theorem four (a a' b b' : ℝ) (ha : a = 1 ∨ a = -1) (ha' : a' = 1 ∨ a' = -1) (hb : b = 1 ∨ b = -1)
    (hb' : b' = 1 ∨ b' = -1) : a * b + a * b' + a' * b - a' * b' ≤ 2 := by
  rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases hb' with rfl | rfl <;> norm_num

theorem S_le_two_of_local (A B : Bool → Bool → H → ℝ) (hA : ∀ x y h, A x y h = 1 ∨ A x y h = -1)
    (hB : ∀ x y h, B x y h = 1 ∨ B x y h = -1)
    (lA : ∀ x y y' h, A x y h = A x y' h) (lB : ∀ y x x' h, B x y h = B x' y h)
    (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) : S A B m ≤ 2 := by
  have e : S A B m = ∑ h, m h * (A false false h * B false false h + A false false h * B false true h
      + A true false h * B false false h - A true false h * B false true h) := by
    simp only [S, E, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [lA false true false h, lA true true false h, lB false true false h, lB true true false h]; ring
  rw [e]
  calc _ ≤ ∑ h, m h * 2 := Finset.sum_le_sum fun h _ =>
        mul_le_mul_of_nonneg_left (four _ _ _ _ (hA _ _ _) (hA _ _ _) (hB _ _ _) (hB _ _ _)) (m0 h)
    _ = 2 := by rw [← Finset.sum_mul, m1, one_mul]

/-- **Main statement.** One preparation above 2 and no signals in any: then some feature of the hidden state,
namely how one answer depends on the far setting, has mean 0 in every preparation, although it isn't 0. -/
theorem hidden_balance (A B : Bool → Bool → H → ℝ) (hA : ∀ x y h, A x y h = 1 ∨ A x y h = -1)
    (hB : ∀ x y h, B x y h = 1 ∨ B x y h = -1) (P : Set (H → ℝ)) (ns : ∀ m ∈ P, NoSignal A B m)
    (m : H → ℝ) (m0 : ∀ h, 0 ≤ m h) (m1 : ∑ h, m h = 1) (big : 2 < S A B m) :
    ∃ f : H → ℝ, ((∃ x y y', f = fun h => A x y h - A x y' h) ∨ (∃ y x x', f = fun h => B x y h - B x' y h)) ∧
      f ≠ 0 ∧ ∀ k ∈ P, E k f = 0 := by
  by_contra hn
  push Not at hn
  have lA : ∀ x y y' h, A x y h = A x y' h := by
    intro x y y' h
    by_contra hne
    obtain ⟨k, hk, h0⟩ := hn (fun h => A x y h - A x y' h) (Or.inl ⟨x, y, y', rfl⟩)
      (fun h0 => hne (by simpa [sub_eq_zero] using congrFun h0 h))
    exact h0 (by rw [E_sub, (ns k hk).1 x y y', sub_self])
  have lB : ∀ y x x' h, B x y h = B x' y h := by
    intro y x x' h
    by_contra hne
    obtain ⟨k, hk, h0⟩ := hn (fun h => B x y h - B x' y h) (Or.inr ⟨y, x, x', rfl⟩)
      (fun h0 => hne (by simpa [sub_eq_zero] using congrFun h0 h))
    exact h0 (by rw [E_sub, (ns k hk).2 y x x', sub_self])
  linarith [S_le_two_of_local A B hA hB lA lB m m0 m1]

/-- keep only the runs in which an earlier record shows `v` -/
def keep {V : Type*} [DecidableEq V] (r : H → V) (v : V) (m : H → ℝ) : H → ℝ := fun h => if r h = v then m h else 0

/-- **Unpreparable = unreadable.** If keeping runs by the record `r` never gives signals, a record that settles the
answers in both far settings can't exist above 2: every answer that is settled by `r` ignores the far setting. -/
theorem record_blind {V : Type*} [DecidableEq V] (A B : Bool → Bool → H → ℝ) (r : H → V) (m : H → ℝ)
    (ns : ∀ v, NoSignal A B (keep r v m)) (x y y' : Bool) (g : V → ℝ)
    (hg : ∀ h, A x y h - A x y' h = g (r h)) : ∀ v, g v * ∑ h, keep r v m h = 0 := by
  intro v
  have h1 : E (keep r v m) (fun h => A x y h - A x y' h) = 0 := by rw [E_sub, (ns v).1 x y y', sub_self]
  rw [← h1, E, Finset.mul_sum]
  refine Finset.sum_congr rfl fun h _ => ?_
  rw [hg h]; unfold keep; split_ifs with hr
  · rw [hr]; ring
  · ring

/-- **No signals aren't stable.** Mix a share `e` of one definite state into a preparation without signals. If one answer
of that state depends on the far setting, the mean of this answer now moves by exactly `2e`. -/
theorem unstable [DecidableEq H] (A B : Bool → Bool → H → ℝ) (hA : ∀ x y h, A x y h = 1 ∨ A x y h = -1) (m : H → ℝ)
    (ns : NoSignal A B m) (h0 : H) (x y y' : Bool) (d : A x y h0 ≠ A x y' h0) (e : ℝ) (e0 : 0 ≤ e) :
    |E (fun h => (1 - e) * m h + e * (if h = h0 then 1 else 0)) (A x y)
      - E (fun h => (1 - e) * m h + e * (if h = h0 then 1 else 0)) (A x y')| = 2 * e := by
  have key : ∀ f : H → ℝ, E (fun h => (1 - e) * m h + e * (if h = h0 then 1 else 0)) f = (1 - e) * E m f + e * f h0 := by
    intro f
    simp only [E, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]
    congr 1
    rw [← Finset.mul_sum]; congr 1
    simp
  rw [key, key, ns.1 x y y']
  have : (1 - e) * E m (A x y') + e * A x y h0 - ((1 - e) * E m (A x y') + e * A x y' h0) = e * (A x y h0 - A x y' h0) := by ring
  rw [this, abs_mul, abs_of_nonneg e0]
  rcases hA x y h0 with h | h <;> rcases hA x y' h0 with h' | h' <;> rw [h, h'] at d ⊢ <;>
    first | exact absurd rfl d | (norm_num; try ring)

/-! ### Half-known cells already show every feature -/

/-- the even preparation on a line: one combination `a*x + b*p = c` of the two digits is known, nothing else -/
noncomputable def line (a b c : ZMod 2) : ZMod 2 × ZMod 2 → ℝ := fun s => if a * s.1 + b * s.2 = c then 1 / 2 else 0

theorem two (g : ZMod 2 × ZMod 2 → ℝ) : ∑ s, g s = g (0,0) + g (0,1) + g (1,0) + g (1,1) := by
  rw [Fintype.sum_prod_type]
  have : ∀ k : ZMod 2 → ℝ, ∑ i, k i = k 0 + k 1 := fun k => Fin.sum_univ_two k
  rw [this, this, this]; ring

theorem line_val (a b c s t : ZMod 2) : line a b c (s, t) = if a * s + b * t = c then 1 / 2 else 0 := rfl

theorem bit (c : ZMod 2) : c = 0 ∨ c = 1 := by revert c; decide

/-- For two-valued digits the preparations "x known", "p known", "x+p known" together show every feature of the cell. -/
theorem half_known_shows_all :
    ShowsAll {m : ZMod 2 × ZMod 2 → ℝ | ∃ c, m = line 1 0 c ∨ m = line 0 1 c ∨ m = line 1 1 c} := by
  intro f hf
  have h1 := hf _ ⟨0, Or.inl rfl⟩
  have h2 := hf _ ⟨1, Or.inl rfl⟩
  have h3 := hf _ ⟨0, Or.inr (Or.inl rfl)⟩
  have h4 := hf _ ⟨1, Or.inr (Or.inl rfl)⟩
  have h5 := hf _ ⟨0, Or.inr (Or.inr rfl)⟩
  have h6 := hf _ ⟨1, Or.inr (Or.inr rfl)⟩
  simp only [E, two, line_val] at h1 h2 h3 h4 h5 h6
  simp +decide only [if_true, if_false] at h1 h2 h3 h4 h5 h6
  funext s
  obtain ⟨s, t⟩ := s
  rcases bit s with rfl | rfl <;> rcases bit t with rfl | rfl <;> simp only [Pi.zero_apply] <;> linarith

/-- the sign of `x+p` -/
def sg (s : ZMod 2 × ZMod 2) : ℝ := if s.1 + s.2 = 0 then 1 else -1

/-- the strongest link: one side answers the sign, the other the sign too, reversed if both settings are 1 -/
def A₀ (_ _ : Bool) (s : ZMod 2 × ZMod 2) : ℝ := sg s
def B₀ (x y : Bool) (s : ZMod 2 × ZMod 2) : ℝ := if x && y then - sg s else sg s

/-- **The edge.** If only "x known" and "p known" can be prepared, a link that uses `x+p` never signals and reaches 4. -/
theorem edge (m : ZMod 2 × ZMod 2 → ℝ) (hm : ∃ c, m = line 1 0 c ∨ m = line 0 1 c) :
    NoSignal A₀ B₀ m ∧ S A₀ B₀ m = 4 ∧ ∑ s, m s = 1 := by
  obtain ⟨c, rfl | rfl⟩ := hm <;> rcases bit c with rfl | rfl <;>
  · refine ⟨⟨fun x y y' => rfl, fun y x x' => ?_⟩, ?_, ?_⟩
    · cases x <;> cases x' <;> cases y <;> simp only [E, two, line_val, B₀, sg] <;> simp +decide 
    · simp only [S, E, two, line_val, A₀, B₀, sg]; simp +decide; norm_num
    · simp only [two, line_val]; simp +decide; norm_num

/-- With "x+p known" as well, the same link signals. -/
theorem edge_breaks : ¬ NoSignal A₀ B₀ (line 1 1 0) := by
  intro h
  have := h.2 true false true
  simp only [E, two, line_val, B₀, sg] at this
  simp +decide at this
  norm_num at this
end Balance
#print axioms Balance.local_of_showsAll
#print axioms Balance.hidden_balance
#print axioms Balance.record_blind
#print axioms Balance.unstable
#print axioms Balance.half_known_shows_all
#print axioms Balance.edge
#print axioms Balance.edge_breaks
