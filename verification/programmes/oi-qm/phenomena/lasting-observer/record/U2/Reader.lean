import Rod
import Endless
/-! S1's endless reader for endless messages, without isolation hypothesis: the lane carries the word a, every bit is copied once. -/
namespace Reader
open Word Endless Classical
variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a : Nat → Bool)

theorem refl (k) : bi a k ≤ bi a k := Int.le_refl _

include hq in
theorem con_step (n : Nat) : xor (decide (Con p q a n)) (decide ((n+1) % 2 = 0) && decide (la p q a a (n+1) 0)) = decide (Con p q a (n+2)) := by
  by_cases e : (n+1) % 2 = 0
  · generalize hw : ((n:Int)+1)/2 = w
    have ha : la p q a a (n+1) 0 ↔ S p q a a w w := by
      unfold la; rw [show (((n+1:Nat):Int)-0)/2 = w by omega, show (((n+1:Nat):Int)+0)/2 = w by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have h0 : Con p q a n ↔ ∃ j, bi a j = 1 ∧ w = U p q a j j + 1 :=
      ⟨fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩, fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩⟩
    have h2 : Con p q a (n+2) ↔ ∃ j, bi a j = 1 ∧ w = U p q a j j :=
      ⟨fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩, fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩⟩
    have ex : ¬ (Con p q a n ∧ Con p q a (n+2)) := by
      rw [h0, h2]; rintro ⟨⟨j, x, y⟩, i, x', y'⟩
      have := inj hq (y'.symm.trans y) (by omega); omega
    have both : la p q a a (n+1) 0 ↔ (Con p q a n ∨ Con p q a (n+2)) := by
      rw [ha, h0, h2, diag hq (refl a)]
      constructor
      · rintro ⟨i, h | h⟩
        · exact .inr ⟨i, h⟩
        · exact .inl ⟨i, h⟩
      · rintro (⟨j, h⟩ | ⟨j, h⟩)
        · exact ⟨j, .inr h⟩
        · exact ⟨j, .inl h⟩
    have both' : decide (la p q a a (n+1) 0) = (decide (Con p q a n) || decide (Con p q a (n+2))) := by
      rw [Bool.eq_iff_iff]; simpa using both
    rw [both']
    by_cases x : Con p q a n <;> by_cases y : Con p q a (n+2)
    · exact absurd ⟨x, y⟩ ex
    · simp [x, y, e]
    · simp [x, y, e]
    · simp [x, y]
  · have h0 : ¬ Con p q a n := by rintro ⟨j, x, y⟩; omega
    have h2 : ¬ Con p q a (n+2) := by rintro ⟨j, x, y⟩; omega
    simp [h0, h2, e]

noncomputable abbrev R (p q : Int) (a : Nat → Bool) (n : Nat) := Eternal.run (st0 p q a) (st1 p q a) n

include hq hp in
theorem run_eq (n : Nat) : ((∀ z, (R p q a n).1 z = decide (la p q a a n z)) ∧ (R p q a n).2 = decide (Con p q a n)) ∧
    ((∀ z, (R p q a (n+1)).1 z = decide (la p q a a (n+1) z)) ∧ (R p q a (n+1)).2 = decide (Con p q a (n+1))) := by
  induction n with
  | zero =>
    have nc : ∀ m : Nat, m ≤ 1 → ¬ Con p q a m := by
      rintro m hm ⟨j, x, y⟩
      have := rel2 hq (p := p) (a := a) (c := a) 0 j
      simp only [U, cnt, tick] at *; omega
    refine ⟨⟨fun z => ?_, ?_⟩, fun z => ?_, ?_⟩
    · exact decide_eq_decide.2 (by rw [start_la hq hp a _ (refl a) 0 (by omega)]; simp)
    · simp [Eternal.run, nc 0 (by omega)]
    · exact decide_eq_decide.2 (by rw [start_la hq hp a _ (refl a) 1 (by omega)]; simp)
    · simp [Eternal.run, nc 1 (by omega)]
  | succ n ih =>
    obtain ⟨⟨A0, F0⟩, A1, F1⟩ := ih
    refine ⟨⟨A1, F1⟩, fun z => ?_, ?_⟩
    · rw [← la_step hq (refl a) n z _ F1, ← A0, ← A1, ← A1]; rfl
    · rw [← con_step hq a n, ← F0, ← A1]; rfl

include hq hp in
/-- **The endless reader for every endless message.**  Period 2q ≥ 4: bit j is read at tick 2(p+jq) + 2(ones before j), and the contact cell
is wrong at no other time. -/
theorem read_all_words :
    (∀ n x y z, Copies.RuleAt (Copies.field (Eternal.M (st0 p q a) (st1 p q a))) n x y z) ∧
    (∀ n x y z, Copies.RuleAt (Rod.W (st0 p q a) (st1 p q a)) n x y z) ∧
    (∀ n, Eternal.M (st0 p q a) (st1 p q a) n 1 2 0 = true ↔ ∃ j, a j = true ∧ (n:Int) = 2 * (tick p q j + cnt a j) + 1) ∧
    (∀ (j n : Nat), (n:Int) = 2 * (tick p q j + cnt a j) → Eternal.M (st0 p q a) (st1 p q a) (n+1) 1 2 0 = a j ∧
      Eternal.M (st0 p q a) (st1 p q a) (n+3) 1 2 0 = false) := by
  have key : ∀ n, Eternal.M (st0 p q a) (st1 p q a) n 1 2 0 = true ↔ ∃ j, a j = true ∧ (n:Int) = 2 * (tick p q j + cnt a j) + 1 := by
    intro n
    rw [Eternal.c12, show (Eternal.run _ _ n).2 = _ from (run_eq hq hp a n).1.2]
    simp only [decide_true, Bool.true_and, decide_eq_true_iff, Con, ← bi_iff, U]
  refine ⟨Eternal.eternal_reader _ _, Rod.rod_exact _ _, key, fun j n hn => ⟨?_, ?_⟩⟩
  · rw [Bool.eq_iff_iff, key]
    refine ⟨fun ⟨i, h1, h2⟩ => ?_, fun h => ⟨j, h, by omega⟩⟩
    have := (inj hq (c := a) (p := p) (i := i) (j := j) (d := 0) (by simp only [U]; omega) (by omega)).1
    subst this; exact h1
  · rw [Bool.eq_false_iff]
    intro h
    obtain ⟨i, h1, h2⟩ := (key _).1 h
    have := (inj hq (c := a) (p := p) (i := i) (j := j) (d := 1) (by simp only [U]; omega) (by omega)).2
    omega
end Reader
#print axioms Reader.read_all_words
