import Shuffle
/-!
Bridge between line S (would-be answers, silence, two pairs side by side) and the overwriting theorem.
Needs neither capacity nor a half-step nor openness.
-/
namespace Q
open HD
variable {Qu : Type} {om : Qu → Qu → Bool} {W : World Qu om} {Λ H : Type}
/-- M is a set of occurring hidden states, each of which can be reached again from M by asking q -/
def Again (D : Hid W Λ H) (M : Λ → Prop) (q : Qu) : Prop := ∀ l, M l → ∃ m x, M m ∧ D.step q x m = l
def Occurs (D : Hid W Λ H) (M : Λ → Prop) : Prop := ∀ l, M l → ∃ s, D.sup s l
theorem settled_again (D : Hid W Λ H) {M} (occ : Occurs D M) {p q : Qu} (qp : om q p = false) (bp : Again D M p) (bq : Again D M q) {l} (hl : M l) :
    ∃ s, D.sup s l ∧ (∃ a, Sure W s p a) ∧ ∃ b, Sure W s q b := by
  obtain ⟨m, x, hm, e⟩ := bq l hl; obtain ⟨n, y, hn, e'⟩ := bp m hm; obtain ⟨s, hs⟩ := occ n hn
  have g1 := D.ok s n hs p y; rw [e'] at g1
  have g2 := D.ok _ m g1.2 q x; rw [e] at g2
  exact ⟨_, g2.2, ⟨_, gentle qp g2.1 (sure_next g1.1)⟩, _, sure_next g2.1⟩
/-- **Shuffling makes joint answers combinations.**  If a hidden state can be reached again by the single questions p and q, then at this state p, q and the
joint question r have definite answers (the push does not matter), and the joint answer is the combination of the two would-be single answers. -/
theorem joint_is_combination (D : Hid W Λ H) {M} (occ : Occurs D M) {p q r : Qu} {K} (f : Fixed W p q r K) (qp : om q p = false) (rp : om r p = false)
    (rq : om r q = false) (bp : Again D M p) (bq : Again D M q) {l} (hl : M l) (x y z : H) : (D.ans p x l ^^ D.ans q y l ^^ D.ans r z l) = K := by
  obtain ⟨s, hs, ⟨a, ha⟩, b, hb⟩ := settled_again D occ qp bp bq hl
  rw [D.sure hs ha, D.sure hs hb, D.sure hs (third_sure f rp rq ha hb)]
  cases a <;> cases b <;> cases K <;> rfl
/-- the contrapositive: **one context-dependent answer forces overwriting or export** -/
theorem context_forces_loss (D : Hid W Λ H) {M} (occ : Occurs D M) {p q r : Qu} {K} (f : Fixed W p q r K) (qp : om q p = false) (rp : om r p = false)
    (rq : om r q = false) {l} (hl : M l) {x y z : H} (ctx : (D.ans p x l ^^ D.ans q y l ^^ D.ans r z l) ≠ K) : ¬ (Again D M p ∧ Again D M q) :=
  fun h => ctx (joint_is_combination D occ f qp rp rq h.1 h.2 hl x y z)
/-- finitely many hidden states and one-to-one contacts: everything that occurs can be reached again -/
theorem again_of_shuffle [Finite Λ] (D : Hid W Λ H) {q : Qu} (x : H) (one : Function.Injective (D.step q x)) : Again D (fun l => ∃ s, D.sup s l) q := by
  intro l hl
  let g : {l // ∃ s, D.sup s l} → {l // ∃ s, D.sup s l} := fun m => ⟨D.step q x m.1, by obtain ⟨s, hs⟩ := m.2; exact ⟨_, (D.ok s _ hs q x).2⟩⟩
  have gi : Function.Injective g := fun a b e => Subtype.ext (one (congrArg Subtype.val e))
  obtain ⟨m, hm⟩ := Finite.surjective_of_injective gi ⟨l, hl⟩
  exact ⟨m.1, x, m.2, congrArg Subtype.val hm⟩

/-! ### Numbers -/
def sg (b : Bool) : ℝ := if b then -1 else 1
theorem sg_xor (a b : Bool) : sg (a ^^ b) = sg a * sg b := by cases a <;> cases b <;> norm_num [sg]
variable {Ω : Type} [Fintype Ω]
/-- mean sign of agreement of the two would-be answers of a half, far setting x -/
def G (w : Bool → Ω → ℝ) (u v : Bool → Ω → Bool) (x : Bool) : ℝ := ∑ o, w x o * (sg (u x o) * sg (v x o))
/-- Bell value: far answer a, near would-be answers u (question X) and v (question Z) -/
def Bell (w : Bool → Ω → ℝ) (a u v : Bool → Ω → Bool) : ℝ :=
  ∑ o, w false o * (sg (a false o) * (sg (u false o) + sg (v false o))) + ∑ o, w true o * (sg (a true o) * (sg (u true o) - sg (v true o)))
theorem bell_le (w : Bool → Ω → ℝ) (a u v : Bool → Ω → Bool) (w0 : ∀ x o, 0 ≤ w x o) (w1 : ∀ x, ∑ o, w x o = 1) :
    Bell w a u v ≤ 2 + (G w u v false - G w u v true) := by
  have h1 : ∀ o, w false o * (sg (a false o) * (sg (u false o) + sg (v false o))) ≤ w false o + w false o * (sg (u false o) * sg (v false o)) := by
    intro o; rw [← mul_one_add]; apply mul_le_mul_of_nonneg_left _ (w0 _ _)
    cases a false o <;> cases u false o <;> cases v false o <;> norm_num [sg]
  have h2 : ∀ o, w true o * (sg (a true o) * (sg (u true o) - sg (v true o))) ≤ w true o - w true o * (sg (u true o) * sg (v true o)) := by
    intro o; rw [← mul_one_sub]; apply mul_le_mul_of_nonneg_left _ (w0 _ _)
    cases a true o <;> cases u true o <;> cases v true o <;> norm_num [sg]
  have e1 := Finset.sum_le_sum fun o (_ : o ∈ Finset.univ) => h1 o
  have e2 := Finset.sum_le_sum fun o (_ : o ∈ Finset.univ) => h2 o
  rw [Finset.sum_add_distrib, w1] at e1; rw [Finset.sum_sub_distrib, w1] at e2
  unfold Bell G; linarith
/-- the far settings show in the comparison of two independent halves at least with size (G₀ − G₁)², unless the joint answers fail to be the combination:
c = the constant mean of the joint test, d = chance that the joint answers are not the combination, for the settings 00, 01, 11 -/
theorem defect (g0 g1 c d00 d01 d11 : ℝ) (h00 : |c - g0 * g0| ≤ 2 * d00) (h01 : |c - g0 * g1| ≤ 2 * d01) (h11 : |c - g1 * g1| ≤ 2 * d11) :
    (g0 - g1) ^ 2 ≤ 2 * d00 + 4 * d01 + 2 * d11 := by
  have a := abs_le.mp h00; have b := abs_le.mp h01; have e := abs_le.mp h11; nlinarith [a.1, a.2, b.1, b.2, e.1, e.2]

/-! ### The bridge -/
variable {V : World Two om2}
/-- **Bridge theorem.**  Two independent pairs with the same law; the near place holds one half of each (carriers 1 and 2 of V).
w x o = weight of course o of a pair at far setting x; a = far answer; l = hidden state of the two halves after the far acts.
Premises: (own) each half answers its own single questions from its own pair; (lines) XX and ZZ agree with the single answers of the same run, up to naming;
(again) the hidden states that occur can be reached again by asking X or Z on one half; (silent) the joint test "XX, then ZZ" has the same mean for all far settings.
Conclusion: the Bell value is at most 2. -/
theorem bridge (D : Hid V Λ H) {M : Λ → Prop} (occ : Occurs D M) (again : ∀ q, single q → Again D M q) {K0 K1}
    (lx : Fixed V (1,0) (0,1) (1,1) K0) (lz : Fixed V (2,0) (0,2) (2,2) K1)
    (w : Bool → Ω → ℝ) (a u v : Bool → Ω → Bool) (w0 : ∀ x o, 0 ≤ w x o) (w1 : ∀ x, ∑ o, w x o = 1)
    (l : Bool → Bool → Ω → Ω → Λ) (hl : ∀ x y o o', M (l x y o o')) (h : Ω → Ω → H) (h' : Ω → Ω → H)
    (own : ∀ x y o o', D.ans (1,0) (h o o') (l x y o o') = u x o ∧ D.ans (2,0) (h o o') (l x y o o') = v x o ∧
      D.ans (0,1) (h o o') (l x y o o') = u y o' ∧ D.ans (0,2) (h o o') (l x y o o') = v y o')
    (c : ℝ) (silent : ∀ x y, ∑ o, ∑ o', w x o * w y o' *
      (sg (D.ans (1,1) (h o o') (l x y o o')) * sg (D.ans (2,2) (h' o o') (D.step (1,1) (h o o') (l x y o o')))) = c) :
    Bell w a u v ≤ 2 := by
  have read : ∀ x y o o', sg (D.ans (1,1) (h o o') (l x y o o')) * sg (D.ans (2,2) (h' o o') (D.step (1,1) (h o o') (l x y o o'))) =
      sg (K0 ^^ K1) * ((sg (u x o) * sg (v x o)) * (sg (u y o') * sg (v y o'))) := by
    intro x y o o'
    obtain ⟨o1, o2, o3, o4⟩ := own x y o o'
    have jx := joint_is_combination D occ lx (by decide) (by decide) (by decide) (again _ (by simp [single])) (again _ (by simp [single])) (hl x y o o') (h o o') (h o o') (h o o')
    obtain ⟨s, hs, ⟨a, ha⟩, b, hb⟩ := settled_again D occ (p := (2,0)) (q := (0,2)) (by decide) (again _ (by simp [single])) (again _ (by simp [single])) (hl x y o o')
    have hz := third_sure lz (by decide) (by decide) ha hb
    have g := D.ok s _ hs (1,1) (h o o')
    rw [D.sure g.2 (gentle (by decide) g.1 hz)]
    rw [D.sure hs ha] at o2; rw [D.sure hs hb] at o4
    rw [o1, o3] at jx; rw [← o2, ← o4, ← jx]
    generalize D.ans (1,1) (h o o') (l x y o o') = m
    simp only [sg_xor]
    have sq : ∀ b, sg b * sg b = 1 := fun b => by cases b <;> norm_num [sg]
    have q1 := sq (u x o); have q2 := sq (u y o')
    linear_combination (- sg m * sg a * sg b * sg K1) * q1 - (sg m * sg a * sg b * sg K1 * sg (u x o) * sg (u x o)) * q2
  have prod : ∀ x y, sg (K0 ^^ K1) * (G w u v x * G w u v y) = c := by
    intro x y; rw [← silent x y]; unfold G; rw [Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun o _ => ?_
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun o' _ => ?_
    rw [read]; ring
  have e0 := prod false false; have e1 := prod false true; have e2 := prod true true
  have z : sg (K0 ^^ K1) * (G w u v false - G w u v true) ^ 2 = 0 := by linear_combination e0 - 2 * e1 + e2
  have nz : sg (K0 ^^ K1) ≠ 0 := by cases (K0 ^^ K1) <;> norm_num [sg]
  have := pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp z).resolve_left nz)
  have b := bell_le w a u v w0 w1; linarith
#print axioms joint_is_combination
#print axioms context_forces_loss
#print axioms again_of_shuffle
#print axioms bell_le
#print axioms defect
#print axioms bridge
end Q
