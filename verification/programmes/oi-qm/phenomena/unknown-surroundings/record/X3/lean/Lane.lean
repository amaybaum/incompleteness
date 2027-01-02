import Turn
/-! X3.  Control for `Turn.lost_for_good`: the same three facts hold with NO device at all.
Empty stripes, signals running up column (0,0), one place every 12 ticks; the "reader" is the empty cell (0,0,0). -/
namespace Lane
open Turn
def lane (a : Int → Bool) : Field := fun t x y z => if x = 0 ∧ y = 0 ∧ (t-z)%12 = 0 then a ((t-z)/12) else false
theorem lane_law (a : Int → Bool) (t x y z : Int) : Law (raw (lane a)) t x y z := by
  refine (law_iff _ _ _ _ _).2 ?_
  unfold Wrong lane
  by_cases h : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := h
    simp only [true_and]
    rw [show t+1-(z-1) = t+2-z by omega, show t+1-(z+1) = t-z by omega]
    by_cases p : (t+2-z)%12 = 0
    · rw [ite_eq_right (show ¬ (t-z)%12 = 0 by omega)]
      simp only [p]; cases a ((t+2-z)/12) <;> simp <;> decide
    · rw [ite_eq_right p]; by_cases q : (t-z)%12 = 0
      · simp only [q]; cases a ((t-z)/12) <;> simp <;> decide
      · simp only [q]; simp; decide
  · rw [ite_eq_right (show ¬ (x = 0 ∧ y = 0 ∧ (t+2-z)%12 = 0) by omega), ite_eq_right (show ¬ (x = 0 ∧ y = 0 ∧ (t-z)%12 = 0) by omega),
      ite_eq_right (show ¬ (x = 0 ∧ y = 0 ∧ (t+1-(z-1))%12 = 0) by omega), ite_eq_right (show ¬ (x = 0 ∧ y = 0 ∧ (t+1-(z+1))%12 = 0) by omega)]
    generalize (t+1-z)/12 = i
    by_cases p : (t+1-z)%12 = 0
    · by_cases h1 : x = 1 ∧ y = 0
      · obtain ⟨rfl, rfl⟩ := h1; simp [p]; cases a i <;> decide
      by_cases h2 : x = -1 ∧ y = 0
      · obtain ⟨rfl, rfl⟩ := h2; simp [p]; cases a i <;> decide
      by_cases h3 : x = 0 ∧ y = 1
      · obtain ⟨rfl, rfl⟩ := h3; simp [p]; cases a i <;> decide
      by_cases h4 : x = 0 ∧ y = -1
      · obtain ⟨rfl, rfl⟩ := h4; simp [p]; cases a i <;> decide
      rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]; decide
    · rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]; decide
/-- the empty cell (0,0,0) "reads" every bit of every endless word -/
theorem lane_reads (a : Int → Bool) (j : Int) : lane a (12*j) 0 0 0 = a j := by
  unfold lane; rw [ite_eq_left (by omega), show (12*j-0)/12 = j by omega]
/-- **Loss against every action, without any device.** Same statement and same proof as `Turn.lost_for_good`. -/
theorem lane_lost (a a' : Int → Bool) (J L T : Int) (same : ∀ i, J ≤ i → a i = a' i) (hT : 12*J + L - 9 ≤ T) {Y Y' : Nat → Cell → Bool}
    (rY : Reach.Obeys F (Chase L) Y) (rY' : Reach.Obeys F (Chase L) Y')
    (s : ∀ n c, n ≤ 1 → ¬ Chase L n c → Y n c = from_ (raw (lane a)) T n c ∧ Y' n c = from_ (raw (lane a')) T n c)
    (act : ∀ n : Nat, (∀ (m : Nat) (c : Cell), m < n → c.2.2 ≤ L+m+2 → Y m c = Y' m c) → ∀ c, Chase L n c → Y n c = Y' n c) :
    ∀ (n : Nat) (c : Cell), c.2.2 ≤ L+n+2 → Y n c = Y' n c := by
  have seen : ∀ (n : Nat) (c : Cell), Reach.Seen nb (Chase L) n c ↔ c.2.2 ≤ L+n+2 := by
    intro n c; constructor
    · rintro (h | h | ⟨m, d, e, h, k⟩)
      · unfold Chase at h; omega
      · unfold Chase at h; omega
      · unfold Chase at k; rcases h with h | h | h | h | h | h <;> subst h <;> simp at * <;> omega
    · intro h; exact Or.inr (Or.inl (by unfold Chase; omega))
  have rX : ∀ b, Reach.Obeys F (Chase L) (from_ (raw (lane b)) T) := by
    intro b n c _
    have k := lane_law b (T+n) c.1 c.2.1 c.2.2
    unfold Law six at k; unfold from_ F
    rw [show T+((n+2:Nat):Int) = T+n+2 by omega, show T+((n+1:Nat):Int) = T+n+1 by omega]; exact k
  have r := Reach.out_of_reach F_local (chase_cone L) (rX a) (rX a') rY rY' s
    (fun n c h => by
      have h' := (seen n c).1 h
      unfold from_ raw lane
      by_cases p : c.1 = 0 ∧ c.2.1 = 0 ∧ (T+n-c.2.2)%12 = 0
      · rw [ite_eq_left p, ite_eq_left p, same _ (by omega)]
      · rw [ite_eq_right p, ite_eq_right p])
    (fun n k c u => act n (fun m c hm h => k m c hm ((seen m c).2 h)) c u)
  exact fun n c h => r n c ((seen n c).2 h)
end Lane
#print axioms Lane.lane_law
#print axioms Lane.lane_lost
