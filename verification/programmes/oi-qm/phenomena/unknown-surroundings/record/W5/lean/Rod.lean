import Use
/-! The two columns of the source inside a rod of 4 x 3 columns whose ten outer columns are exact stripes: any world outside. -/
namespace Count
open Copies
def In (x y : Int) : Prop := -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 2
theorem fclean (u : Nat → Int → Bool) (t x y z) (h : ¬ (x = 0 ∧ 0 ≤ y ∧ y ≤ 1)) : field (Line2.marks u) t x y z = bg t x y := by
  unfold field; rw [Line2.off u t x y z (by omega)]; rfl
/-- X obeys the raw rule inside the rod, is 0 or 1, and starts there like the prepared field.  Then it equals the prepared field in the rod for ever. -/
theorem rod_safe (u : Nat → Int → Bool) (hu : Line2.LineLaw u) (X : Nat → Int → Int → Int → Int)
    (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1)
    (law : ∀ t x y z, In x y → RuleAt X t x y z)
    (s0 : ∀ x y z, In x y → X 0 x y z = field (Line2.marks u) 0 x y z)
    (s1 : ∀ x y z, In x y → X 1 x y z = field (Line2.marks u) 1 x y z) :
    ∀ t x y z, In x y → X t x y z = field (Line2.marks u) t x y z := by
  have both : ∀ t, (∀ x y z, In x y → X t x y z = field (Line2.marks u) t x y z) ∧
      (∀ x y z, In x y → X (t+1) x y z = field (Line2.marks u) (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨s0, s1⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z hin => ?_⟩
      have r := law t x y z hin
      by_cases core : x = 0 ∧ 0 ≤ y ∧ y ≤ 1
      · have e := Line2.two_columns u hu t x y z
        unfold RuleAt S6 at r e
        show X (t+2) x y z = _
        rw [r, ih.1 _ _ _ hin, ih.2 (x-1) y z (by unfold In; omega), ih.2 (x+1) y z (by unfold In; omega),
          ih.2 x (y-1) z (by unfold In; omega), ih.2 x (y+1) z (by unfold In; omega), ih.2 x y (z-1) hin, ih.2 x y (z+1) hin]
        exact e.symm
      · have side : ∀ x' y', In x' y' → ¬ (x' = 0 ∧ 0 ≤ y' ∧ y' ≤ 1) →
            (x' = x-1 ∧ y' = y ∨ x' = x+1 ∧ y' = y ∨ x' = x ∧ y' = y-1 ∨ x' = x ∧ y' = y+1) → X (t+1) x' y' z = 1 - bg (t+1) x y := by
          intro x' y' h1 h2 h3
          rw [ih.2 _ _ _ h1, fclean _ _ _ _ _ h2]
          rcases h3 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact bxm ..
          · exact bxp ..
          · exact bym ..
          · exact byp ..
        have u1 : X (t+1) x y (z-1) = bg (t+1) x y := by rw [ih.2 _ _ _ hin, fclean _ _ _ _ _ core]
        have u2 : X (t+1) x y (z+1) = bg (t+1) x y := by rw [ih.2 _ _ _ hin, fclean _ _ _ _ _ core]
        have b2 := bg2 t x y
        have bb := bg01 t x y
        have bv := bg01 (t+1) x y
        have p1 := bin (t+1) (x-1) y z
        have p2 := bin (t+1) (x+1) y z
        have p3 := bin (t+1) x (y-1) z
        have p4 := bin (t+1) x (y+1) z
        show X (t+2) x y z = field _ (t+2) x y z
        unfold RuleAt S6 at r
        rw [r, u1, u2, ih.1 _ _ _ hin, fclean _ _ _ _ _ core, fclean _ _ _ _ _ core, b2]
        have two : 2 * (1 - bg (t+1) x y) ≤ X (t+1) (x-1) y z + X (t+1) (x+1) y z + X (t+1) x (y-1) z + X (t+1) x (y+1) z ∧
            X (t+1) (x-1) y z + X (t+1) (x+1) y z + X (t+1) x (y-1) z + X (t+1) x (y+1) z ≤ 2 * (1 - bg (t+1) x y) + 2 := by
          unfold In at hin
          by_cases hy : y = -1 ∨ y = 2
          · by_cases hx : x = -1 ∨ x = 1
            · rcases hx with hx | hx <;> rcases hy with hy | hy
              · have q1 := side (x+1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x+1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y-1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
              · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side x (y-1) (by unfold In; omega) (by omega) (by omega); omega
            · have q1 := side (x-1) y (by unfold In; omega) (by omega) (by omega); have q2 := side (x+1) y (by unfold In; omega) (by omega) (by omega); omega
          · have q1 := side x (y-1) (by unfold In; omega) (by omega) (by omega); have q2 := side x (y+1) (by unfold In; omega) (by omega) (by omega); omega
        omega
  exact fun t => (both t).1

/-- **Keep and use in any world.**  X: any world of zeros and ones that obeys the raw rule in the rod and starts there as prepared.
At tick 3Qj+10 the cell (0, y, 3) with y = 0 or 1 and t + y odd differs from the stripes iff bit j and bit j-1 of the endless word are 1. -/
theorem keep_and_any_world (x : Nat → Bool) (Q : Int) (hQ : 4 ≤ Q) : ∃ F G : Int → Int, Cnt F ∧ Cnt G ∧
    (∀ w, Dn G w ↔ ∃ m : Nat, x m = true ∧ w = 4+2*(Q*m)) ∧ (∀ w, Up F w ↔ ∃ m : Nat, x m = true ∧ w = 2*Q+7+2*(Q*m)) ∧
    ∀ X : Nat → Int → Int → Int → Int, (∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) → (∀ t x y z, In x y → RuleAt X t x y z) →
      (∀ x y z, In x y → X 0 x y z = field (Line2.marks (light F G)) 0 x y z) →
      (∀ x y z, In x y → X 1 x y z = field (Line2.marks (light F G)) 1 x y z) →
      ∀ j t : Nat, 1 ≤ j → (t:Int) = 3*(Q*j)+10 → ∀ y : Int, (y = 0 ∨ y = 1) → ((t:Int)+y+3) % 2 = 0 →
        (X t 0 y 3 ≠ bg t 0 y ↔ (x j = true ∧ x (j-1) = true)) := by
  obtain ⟨G, hG⟩ := track_exists x 2 Q (by omega) (by omega)
  obtain ⟨F, hF⟩ := track_exists x (Q+3) Q (by omega) (by omega)
  refine ⟨F, G, hF.1, hG.1, fun w => ?_, fun w => ?_, ?_⟩
  · rw [track_dn (by omega) hG]
    constructor <;> rintro ⟨m, m1, m2⟩ <;> exact ⟨m, m1, by omega⟩
  · rw [track_up (by omega) hF]
    constructor <;> rintro ⟨m, m1, m2⟩ <;> exact ⟨m, m1, by omega⟩
  · intro X bin law s0 s1 j t hj ht y hy par
    rw [rod_safe _ (lineLaw hF.1 hG.1) X bin law s0 s1 t 0 y 3 (by unfold In; omega)]
    unfold field
    rw [Line2.on _ t 3 y hy (by omega), keep_and x Q hQ F G hG hF j hj t ht]
    have := bg01 t 0 y
    cases x j <;> cases x (j-1) <;> simp [fl] <;> omega
/-- **Counting in any world.**  Finite words (N ups, M downs, slots up to K): late enough the rod shows, within r cells of height M - N, the lone source moved by M - N. -/
theorem count_any_world {F G : Int → Int} (cF : Cnt F) (cG : Cnt G) (N M K : Int) (hK : 0 ≤ K) (fN : ∀ n, K ≤ n → F n = N) (gM : ∀ n, K ≤ n → G n = M)
    (X : Nat → Int → Int → Int → Int) (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) (law : ∀ t x y z, In x y → RuleAt X t x y z)
    (s0 : ∀ x y z, In x y → X 0 x y z = field (Line2.marks (light F G)) 0 x y z)
    (s1 : ∀ x y z, In x y → X 1 x y z = field (Line2.marks (light F G)) 1 x y z)
    (r : Int) (hr : 0 ≤ r) (t : Nat) (ht : 3*(K+N+M)+5*r+3 ≤ t) (h y : Int) (h1 : -r ≤ h) (h2 : h ≤ r) (hy : y = 0 ∨ y = 1)
    (par : ((t:Int)+y+(h+(M-N))) % 2 = 0) : X t 0 y (h+(M-N)) = fl (lone t h) (bg t 0 y) := by
  rw [rod_safe _ (lineLaw cF cG) X bin law s0 s1 t 0 y _ (by unfold In; omega)]
  unfold field
  rw [Line2.on _ t _ y hy par, after cF cG N M K hK fN gM r hr t ht h h1 h2]
end Count
#print axioms Count.keep_and_any_world
#print axioms Count.count_any_world
