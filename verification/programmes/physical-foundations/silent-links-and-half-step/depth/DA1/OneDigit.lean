import Mathlib
set_option linter.unusedSectionVars false
/-! Late pairs, sharp form. A has asked (setting x, answer a). Just before B asks, `k` is everything B's answer can still
draw on after the acts of the inhabitants: contents left in place, and fresh ones put in. `n x a k` = chances. `b y k` = B's
answer to question y. The only thing that matters is ONE digit of k: "would B's two answers differ?" -/
namespace OneDigit
open Finset
variable {K : Type*} [Fintype K]
def sg (b : Bool) : ℝ := if b then -1 else 1
def CH (E : Bool → Bool → ℝ) : ℝ := E false false + E false true + E true false - E true true
def corr (n : Bool → Bool → K → ℝ) (b : Bool → K → Bool) (x y : Bool) : ℝ := ∑ k, ∑ a, n x a k * (sg a * sg (b y k))
/-- chance that B's two answers would differ -/
def differ (n : Bool → Bool → K → ℝ) (b : Bool → K → Bool) (x : Bool) : ℝ :=
  ∑ k, ∑ a, n x a k * (if b false k = b true k then 0 else 1)

/-- **One digit.** S - 2 is at most twice the change, caused by A's question, of the chance that B's two answers differ. -/
theorem one_digit (n : Bool → Bool → K → ℝ) (hpos : ∀ x a k, 0 ≤ n x a k) (hone : ∀ x, ∑ k, ∑ a, n x a k = 1)
    (b : Bool → K → Bool) : CH (corr n b) ≤ 2 + 2 * (differ n b true - differ n b false) := by
  have key : CH (corr n b) - 2 * (differ n b true - differ n b false) ≤ ∑ k, 2 * ∑ a, n false a k := by
    unfold CH corr differ
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib, ← sum_sub_distrib, mul_sum, ← sum_sub_distrib]
    refine sum_le_sum fun k _ => ?_
    have p1 := hpos false false k; have p2 := hpos false true k
    have p3 := hpos true false k; have p4 := hpos true true k
    simp only [Fintype.sum_bool]
    cases b false k <;> cases b true k <;> simp [sg] <;> linarith
  rw [← mul_sum, hone false] at key
  linarith

/-- **Many separate acts.** Version i+1 of the world has one more local act than version i; each is noticed only through the
joint records of a and b, by at most `η i`. -/
theorem steps (E : ℕ → Bool → Bool → ℝ) (η : ℕ → ℝ) (N : ℕ) (h : ∀ i < N, ∀ x y, |E i x y - E (i+1) x y| ≤ η i) :
    CH (E 0) ≤ CH (E N) + 4 * ∑ i ∈ range N, η i := by
  induction N with
  | zero => simp
  | succ N ih =>
    have := ih fun i hi => h i (by omega)
    rw [sum_range_succ]
    have a := abs_le.1 (h N (by omega) false false); have b := abs_le.1 (h N (by omega) false true)
    have c := abs_le.1 (h N (by omega) true false); have d := abs_le.1 (h N (by omega) true true)
    unfold CH at this ⊢
    linarith [a.2, b.2, c.2, d.1]

/-- **A bad reading is enough.** A contact whose note is 1 with chance `lo + κ` if the two answers would differ and `lo`
otherwise (all noise allowed) moves with A's question by at least κ (S - 2 - 4 Σ η) / 2. -/
theorem late (E : ℕ → Bool → Bool → ℝ) (η : ℕ → ℝ) (N : ℕ) (h : ∀ i < N, ∀ x y, |E i x y - E (i+1) x y| ≤ η i)
    (n : Bool → Bool → K → ℝ) (hpos : ∀ x a k, 0 ≤ n x a k) (hone : ∀ x, ∑ k, ∑ a, n x a k = 1) (b : Bool → K → Bool)
    (last : ∀ x y, E N x y = corr n b x y) (lo κ : ℝ) (hκ : 0 ≤ κ) :
    κ * (CH (E 0) - 2 - 4 * ∑ i ∈ range N, η i) / 2
      ≤ (∑ k, ∑ a, n true a k * (lo + κ * (if b false k = b true k then 0 else 1)))
        - ∑ k, ∑ a, n false a k * (lo + κ * (if b false k = b true k then 0 else 1)) := by
  have e : ∀ x, ∑ k, ∑ a, n x a k * (lo + κ * (if b false k = b true k then 0 else 1)) = lo + κ * differ n b x := by
    intro x
    have : ∀ k, ∑ a, n x a k * (lo + κ * (if b false k = b true k then 0 else 1))
        = lo * ∑ a, n x a k + κ * ∑ a, n x a k * (if b false k = b true k then 0 else 1) := by
      intro k; rw [mul_sum, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun a _ => by ring
    simp_rw [this]; rw [sum_add_distrib, ← mul_sum, ← mul_sum, hone x, mul_one]; rfl
  rw [e, e]
  have s := steps E η N h
  have o := one_digit n hpos hone b
  have hE : CH (E N) = CH (corr n b) := by unfold CH; simp only [last]
  rw [hE] at s
  have : CH (E 0) - 2 - 4 * ∑ i ∈ range N, η i ≤ 2 * (differ n b true - differ n b false) := by linarith
  nlinarith [mul_le_mul_of_nonneg_left this hκ]

/-- **Fresh contents, full reading.** What is left in place (`m`, law `q x a m`) can be read with a trace of x of at most ε;
all else has been replaced by contents `w` that depend on x and a at most through m (law `ρ m w`): known, unknown, linked to m,
all are allowed. Then S ≤ 2 + 4 Σ η + ε. -/
theorem fresh {M W : Type*} [Fintype M] [Fintype W] (E : ℕ → Bool → Bool → ℝ) (η : ℕ → ℝ) (N : ℕ)
    (h : ∀ i < N, ∀ x y, |E i x y - E (i+1) x y| ≤ η i)
    (q : Bool → Bool → M → ℝ) (ρ : M → W → ℝ) (hq : ∀ x a m, 0 ≤ q x a m) (hr : ∀ m w, 0 ≤ ρ m w)
    (q1 : ∀ x, ∑ m, ∑ a, q x a m = 1) (r1 : ∀ m, ∑ w, ρ m w = 1) (b : Bool → M → W → Bool)
    (last : ∀ x y, E N x y = corr (fun x a (k : M × W) => q x a k.1 * ρ k.1 k.2) (fun y k => b y k.1 k.2) x y)
    (ε : ℝ) (read : ∑ m, |∑ a, q false a m - ∑ a, q true a m| ≤ ε) :
    CH (E 0) ≤ 2 + 4 * ∑ i ∈ range N, η i + ε := by
  let n : Bool → Bool → M × W → ℝ := fun x a k => q x a k.1 * ρ k.1 k.2
  have one : ∀ x, ∑ k, ∑ a, n x a k = 1 := by
    intro x; rw [Fintype.sum_prod_type, ← q1 x]
    refine sum_congr rfl fun m _ => ?_
    simp only [n]; rw [sum_comm]; exact sum_congr rfl fun a _ => by rw [← mul_sum, r1, mul_one]
  have o := one_digit n (fun x a k => mul_nonneg (hq _ _ _) (hr _ _)) one (fun y k => b y k.1 k.2)
  have s := steps E η N h
  have hE : CH (E N) = CH (corr n (fun y k => b y k.1 k.2)) := by unfold CH; simp only [last]; rfl
  let D : M → ℝ := fun m => ∑ w, ρ m w * (if b false m w = b true m w then 0 else 1)
  have hD : ∀ m, 0 ≤ D m ∧ D m ≤ 1 := by
    intro m
    refine ⟨sum_nonneg fun w _ => mul_nonneg (hr m w) (by split_ifs <;> norm_num), ?_⟩
    rw [← r1 m]; exact sum_le_sum fun w _ => by have := hr m w; split_ifs <;> linarith
  have hd : ∀ x, differ n (fun y k => b y k.1 k.2) x = ∑ m, (∑ a, q x a m) * D m := by
    intro x; unfold differ; rw [Fintype.sum_prod_type]
    refine sum_congr rfl fun m _ => ?_
    simp only [n, D]; rw [sum_comm, sum_mul]
    refine sum_congr rfl fun a _ => ?_
    rw [mul_sum]; exact sum_congr rfl fun w _ => by ring
  have bal : ∑ m, ((∑ a, q true a m) - ∑ a, q false a m) = 0 := by rw [sum_sub_distrib, q1, q1]; ring
  have fin : 2 * (differ n (fun y k => b y k.1 k.2) true - differ n (fun y k => b y k.1 k.2) false) ≤ ε := by
    rw [hd, hd, ← sum_sub_distrib]
    have : 2 * ∑ m, ((∑ a, q true a m) * D m - (∑ a, q false a m) * D m)
        = ∑ m, ((∑ a, q true a m) - ∑ a, q false a m) * (2 * D m - 1) := by
      have e : ∑ m, ((∑ a, q true a m) - ∑ a, q false a m) * (2 * D m - 1)
        = ∑ m, 2 * ((∑ a, q true a m) * D m - (∑ a, q false a m) * D m) - ∑ m, ((∑ a, q true a m) - ∑ a, q false a m) := by
        rw [← sum_sub_distrib]; exact sum_congr rfl fun m _ => by ring
      rw [e, bal, sub_zero, mul_sum]
    rw [this]
    refine le_trans (sum_le_sum fun m _ => ?_) read
    refine le_trans (le_abs_self _) ?_
    rw [abs_mul, abs_sub_comm]
    have : |2 * D m - 1| ≤ 1 := abs_le.2 ⟨by linarith [(hD m).1], by linarith [(hD m).2]⟩
    exact mul_le_of_le_one_right (abs_nonneg _) this
  rw [hE] at s
  linarith

/-- **Which act is the message.** If S > 2 and nobody near B sees x, one single act of the N moves a correlation of the records. -/
theorem some_step (E : ℕ → Bool → Bool → ℝ) (N : ℕ) (ε : ℝ) (end_le : CH (E N) ≤ 2 + ε) (hN : 0 < N) :
    ∃ i < N, ∃ x y, (CH (E 0) - 2 - ε) / (4 * N) ≤ |E i x y - E (i+1) x y| := by
  by_contra hno
  push Not at hno
  have s : ∀ M ≤ N, 0 < M → CH (E 0) < CH (E M) + 4 * (M * ((CH (E 0) - 2 - ε) / (4 * N))) := by
    intro M; induction M with
    | zero => intro _ h; omega
    | succ M ih =>
      intro hM _
      have a := abs_lt.1 (hno M (by omega) false false); have b := abs_lt.1 (hno M (by omega) false true)
      have c := abs_lt.1 (hno M (by omega) true false); have d := abs_lt.1 (hno M (by omega) true true)
      have r : CH (E 0) ≤ CH (E M) + 4 * (M * ((CH (E 0) - 2 - ε) / (4 * N))) := by
        rcases Nat.eq_zero_or_pos M with h0 | h0
        · subst h0; simp
        · exact (ih (by omega) h0).le
      have : CH (E M) < CH (E (M+1)) + 4 * ((CH (E 0) - 2 - ε) / (4 * N)) := by
        generalize (CH (E 0) - 2 - ε) / (4 * N) = z at a b c d ⊢
        unfold CH; linarith [a.2, b.2, c.2, d.1]
      push_cast; linarith
  have := s N le_rfl hN
  have hp : (0:ℝ) < N := by exact_mod_cast hN
  have e : 4 * ((N:ℝ) * ((CH (E 0) - 2 - ε) / (4 * N))) = CH (E 0) - 2 - ε := by field_simp
  rw [e] at this; linarith

/-- **Everything known before both asks** (any timing, also the same tick). `m`: read before, `p m` its chance; all else set to
prescribed contents. A's answer may depend on y, B's on x. Readers hold the note m. -/
theorem known {M : Type*} [Fintype M] (p : M → ℝ) (hp : ∀ m, 0 ≤ p m) (h1 : ∑ m, p m = 1) (a b : Bool → Bool → M → Bool) :
    CH (fun x y => ∑ m, p m * (sg (a x y m) * sg (b x y m)))
      ≤ 2 + 2 * ((∑ m, p m * (if b false false m = b true false m then 0 else 1))
        + (∑ m, p m * (if b false true m = b true true m then 0 else 1))
        + (∑ m, p m * (if a false false m = a false true m then 0 else 1))
        + (∑ m, p m * (if a true false m = a true true m then 0 else 1))) := by
  unfold CH
  rw [show (2:ℝ) = ∑ m, p m * 2 by rw [← sum_mul, h1, one_mul]]
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib,
    show (∑ m, p m * (2:ℝ)) = 2 by rw [← sum_mul, h1, one_mul], mul_sum,
    show (2:ℝ) = ∑ m, p m * 2 by rw [← sum_mul, h1, one_mul],
    show (∑ m, p m * (2:ℝ)) = 2 by rw [← sum_mul, h1, one_mul]]
  have : ∀ m, p m * (sg (a false false m) * sg (b false false m)) + p m * (sg (a false true m) * sg (b false true m))
      + p m * (sg (a true false m) * sg (b true false m)) - p m * (sg (a true true m) * sg (b true true m))
      ≤ p m * 2 + 2 * (p m * (if b false false m = b true false m then 0 else 1)
        + p m * (if b false true m = b true true m then 0 else 1)
        + p m * (if a false false m = a false true m then 0 else 1)
        + p m * (if a true false m = a true true m then 0 else 1)) := by
    intro m
    have := hp m
    cases a false false m <;> cases a false true m <;> cases a true false m <;> cases a true true m <;>
      cases b false false m <;> cases b false true m <;> cases b true false m <;> cases b true true m <;>
      simp [sg] <;> linarith
  refine le_trans (sum_le_sum fun m _ => this m) (le_of_eq ?_)
  rw [sum_add_distrib, ← sum_mul, h1, one_mul]
/-- **A's own notes.** They must survive until the records meet, so they can't be replaced; a law could let B's answer read them.
Keep one note cell for each possible note r = (x, a), cell j empty of news: it holds the fixed value j. In version j only cell j
holds the true note, the others their fixed values. In the runs with r = j ALL cells then hold their fixed values. `D x a y`: the
share of the true correlation from runs with note (x, a). If no version changes it by more than η, then S obeys the bound for a
world whose note cells are fixed. -/
theorem notes (n : Bool → Bool → K → ℝ) (hpos : ∀ x a k, 0 ≤ n x a k) (hone : ∀ x, ∑ k, ∑ a, n x a k = 1)
    (b : Bool → K → (Bool × Bool → Bool × Bool) → Bool) (D : Bool → Bool → Bool → ℝ) (η : ℝ)
    (h : ∀ x a y, |D x a y - ∑ k, n x a k * (sg a * sg (b y k (Function.update id (x, a) (x, a))))| ≤ η) :
    CH (fun x y => D x false y + D x true y)
      ≤ 2 + 2 * (differ n (fun y k => b y k id) true - differ n (fun y k => b y k id) false) + 8 * η := by
  have e : ∀ r : Bool × Bool, Function.update id r r = id := fun r => Function.update_eq_self r id
  simp only [e] at h
  have o := one_digit n hpos hone (fun y k => b y k id)
  have c : ∀ x y, |(D x false y + D x true y) - corr n (fun y k => b y k id) x y| ≤ 2 * η := by
    intro x y
    have a1 := abs_le.1 (h x false y); have a2 := abs_le.1 (h x true y)
    have : corr n (fun y k => b y k id) x y = (∑ k, n x false k * (sg false * sg (b y k id)))
        + ∑ k, n x true k * (sg true * sg (b y k id)) := by
      unfold corr; rw [← sum_add_distrib]; exact sum_congr rfl fun k _ => by rw [Fintype.sum_bool, add_comm]
    rw [this]; exact abs_le.2 ⟨by linarith [a1.1, a2.1], by linarith [a1.2, a2.2]⟩
  have c1 := abs_le.1 (c false false); have c2 := abs_le.1 (c false true)
  have c3 := abs_le.1 (c true false); have c4 := abs_le.1 (c true true)
  unfold CH at o ⊢; linarith [c1.2, c2.2, c3.2, c4.1]
end OneDigit
open OneDigit
#print axioms one_digit
#print axioms steps
#print axioms late
#print axioms fresh
#print axioms some_step
#print axioms known
#print axioms notes
