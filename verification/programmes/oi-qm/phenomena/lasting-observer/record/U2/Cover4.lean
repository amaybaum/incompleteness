import Word4
/-! Q = 4: every square with a wrong cell is a corner behind a crossing or lies in the surroundings of one crossing; the lane law. -/
namespace Word
variable {p : Int} {a c : Nat → Bool} (hca : ∀ k, bi c k ≤ bi a k)

/-- lower left corner = the cell where signal j and echo k part -/
def Post (p : Int) (a c : Nat → Bool) (j k : Nat) (u v : Int) : Prop :=
  bi a j = 1 ∧ bi c k = 1 ∧ k ≤ j ∧ u = U p 2 c j k + 1 ∧ v = V p 2 a c k (j+1)
def Sq4 (p : Int) (a c : Nat → Bool) (j k : Nat) (u v : Int) : Prop :=
  Reg4 p 2 a c j k u v ∧ Reg4 p 2 a c j k (u+1) v ∧ Reg4 p 2 a c j k u (v+1) ∧ Reg4 p 2 a c j k (u+1) (v+1)

theorem sq4_of {j k : Nat} {u v : Int} (h0 : k ≤ j)
    (h1 : ∀ i, k = i+1 → V p 2 a c i j + bi c i ≤ v ∧ ¬ (v = V p 2 a c i j + 1 ∧ bi a j = 1 ∧ bi c i = 1 ∧ U p 2 c j k < u+1))
    (h2 : k < j → v+1 ≤ V p 2 a c (k+1) j ∧ (v+1 = V p 2 a c (k+1) j ∧ k+1 < j ∧ bi c (k+1) = 1 → bi a j = 1 ∧ U p 2 c j (k+1) ≤ u))
    (h3 : ∀ i, j = i+1 → U p 2 c j k - 1 ≤ u ∧ ¬ (k < j ∧ u = U p 2 c j k - 1 ∧ bi a i = 1 ∧ bi c k = 1 ∧ V p 2 a c k j < v+1))
    (h4 : u+1 ≤ U p 2 c j k + 2 ∧ (u+1 = U p 2 c j k + 2 ∧ bi a (j+1) = 1 → bi c k = 1 ∧ (k < j → V p 2 a c k j + bi a j ≤ v) ∧ (k = j → U p 2 c j j + 1 ≤ v))) :
    Sq4 p a c j k u v := by
  have low : ∀ (u' v' : Int), (u' = u ∨ u' = u+1) → (v' = v ∨ v' = v+1) → Reg4 p 2 a c j k u' v' := by
    intro u' v' hu hv
    refine ⟨h0, fun i e => ?_, fun h => ?_, fun i e => ?_, by omega, fun h => ?_⟩
    · have := h1 i e; have := bi01 c i; omega
    · obtain ⟨x, y⟩ := h2 h
      refine ⟨by omega, fun h' => ?_⟩
      have := y ⟨by omega, h'.2⟩; omega
    · have := h3 i e; omega
    · obtain ⟨x, y, z⟩ := h4.2 ⟨by omega, h.2⟩
      exact ⟨x, fun h => by have := y h; omega, fun h => by have := z h; omega⟩
  exact ⟨low _ _ (.inl rfl) (.inl rfl), low _ _ (.inr rfl) (.inl rfl), low _ _ (.inl rfl) (.inr rfl), low _ _ (.inr rfl) (.inr rfl)⟩

macro "arith" : tactic => `(tactic| (simp only [U2, V2, cs] at *; omega))
include hca

theorem cover4 {u v x y : Int} (hx : x = u ∨ x = u+1) (hy : y = v ∨ y = v+1) (h : S p 2 a c x y) :
    (∃ j k, Post p a c j k u v) ∨ ∃ j k, Sq4 p a c j k u v := by
  rcases h with ⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩
  · have b1 := bi01 c k; have b2 := bi01 a k; have b3 := bi01 c (k+1); have b4 := bi01 a (k+1); have b5 := hca (k+1); have b6 := hca k
    -- signal j behind the echoes before k
    by_cases L1 : ∃ i, k = i+1 ∧ bi c i = 1 ∧ (v = V p 2 a c i j ∨ v = V p 2 a c i j + 1 ∧ x = u)
    · obtain ⟨i, rfl, ci, e⟩ := L1
      have ai := hca i; have ai' := bi01 a i
      rcases e with e | ⟨e, e'⟩
      · by_cases R1 : x = u ∧ bi a (j+1) = 1
        · refine .inr ⟨j+1, i, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · subst e2; have := bi01 c m; arith
          · refine ⟨by arith, fun h => ?_⟩; exfalso; arith
          · have : m = j := by omega
            subst this; arith
          · arith
          · exfalso; arith
        · refine .inr ⟨j, i, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · subst e2; have := bi01 c m; arith
          · refine ⟨by arith, fun h => ?_⟩; exfalso; arith
          · subst e2; arith
          · arith
          · exfalso; arith
      · exact .inl ⟨j, i, ha, ci, by omega, by arith, by arith⟩
    · have low : ∀ i, k = i+1 → V p 2 a c i j + bi c i ≤ v ∧ ¬ (v = V p 2 a c i j + 1 ∧ bi a j = 1 ∧ bi c i = 1 ∧ U p 2 c j k < u+1) := by
        intro i e
        have h1 := h1 i e; have := bi01 c i
        have n1 : ¬ (bi c i = 1 ∧ (v = V p 2 a c i j ∨ v = V p 2 a c i j + 1 ∧ x = u)) := fun h => L1 ⟨i, e, h⟩
        omega
      by_cases X1 : x = u+1 ∧ k < j ∧ bi c k = 0 ∧ bi c (k+1) = 1 ∧ k+1 < j ∧ v = V p 2 a c k j
      · obtain ⟨e1, e2, e3, e4, e5, e6⟩ := X1
        refine .inr ⟨j, k+1, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
        · have : m = k := by omega
          subst this; arith
        · have := bi01 a (k+1+1); refine ⟨by arith, fun h => ?_⟩; exfalso; arith
        · subst e2; clear low h1 h2 L1; arith
        · arith
        · exfalso; arith
      · by_cases X2 : x = u+1 ∧ k < j ∧ bi c k = 1 ∧ v = V p 2 a c k j ∧ bi a (j-1) = 1
        · obtain ⟨e1, e2, e3, e4, e5⟩ := X2
          obtain ⟨i, rfl⟩ : ∃ i, j = i+1 := ⟨j-1, by omega⟩
          exact .inl ⟨i, k, e5, e3, by omega, by clear low h1 h2 L1; arith, by omega⟩
        · refine .inr ⟨j, k, sq4_of hk low (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · have h2 := h2 h
            clear low h1 L1
            refine ⟨by clear X1 X2; arith, fun h' => ⟨ha, ?_⟩⟩
            arith
          · subst e2
            clear low h1 L1 X1
            refine ⟨by omega, fun h' => X2 ⟨by omega, h'.1, h'.2.2.2.1, ?_, h'.2.2.1⟩⟩
            have := h2 h'.1; omega
          · omega
          · exfalso; omega
  · -- echo k between signals j-1 and j
    have b1 := bi01 c k; have b2 := bi01 a k; have b3 := bi01 c (k+1); have b4 := bi01 a (k+1); have b5 := hca (k+1); have b6 := hca k
    obtain ⟨l, rfl⟩ : ∃ l, j = l+1 := ⟨j-1, by omega⟩
    have al := bi01 a l
    by_cases E1 : u = U p 2 c (l+1) k - 2
    · by_cases kl : k < l
      · by_cases E2 : bi a l = 1 ∧ bi a (k+1) = 1 ∧ bi c (k+1) = 1 ∧ k+1 < l ∧ v = V p 2 a c k (l+1)
        · obtain ⟨e1, e2, e3, e4, e5⟩ := E2
          refine .inr ⟨l, k+1, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · have : m = k := by omega
            subst this; arith
          · have := bi01 a (k+1+1); refine ⟨by arith, fun h => ?_⟩; exfalso; arith
          · subst e2; arith
          · arith
          · exfalso; arith
        · refine .inr ⟨l, k, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · subst e2; have := bi01 c m; clear E2; arith
          · refine ⟨by clear E2; arith, fun h => ?_⟩; exfalso; arith
          · subst e2; clear E2; arith
          · clear E2; arith
          · exfalso; clear E2; arith
      · have : k = l := by omega
        subst this
        refine .inr ⟨k, k, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
        · subst e2; have := bi01 c m; have := bi01 a m; arith
        · omega
        · subst e2; arith
        · arith
        · exfalso; arith
    · by_cases E2 : u = U p 2 c (l+1) k - 1 ∧ v = V p 2 a c k (l+1) ∧ bi a l = 1
      · obtain ⟨e1, e2, e3⟩ := E2
        exact .inl ⟨l, k, e3, hc, by omega, by arith, e2⟩
      · by_cases E3 : ∃ i, k = i+1 ∧ bi c i = 1 ∧ bi a (l+1) = 1 ∧ u = U p 2 c (l+1) k ∧ v = V p 2 a c k (l+1) - 1
        · obtain ⟨i, rfl, ci, aj, e1, e2⟩ := E3
          have := hca i; have := bi01 a i
          exact .inl ⟨l+1, i, aj, ci, by omega, by clear E1 E2; arith, by clear E1 E2; arith⟩
        · refine .inr ⟨l+1, k, sq4_of (by omega) (fun m e2 => ?_) (fun h => ?_) (fun m e2 => ?_) ⟨?_, fun h => ?_⟩⟩
          · have n : ¬ (bi c m = 1 ∧ bi a (l+1) = 1 ∧ u = U p 2 c (l+1) k ∧ v = V p 2 a c k (l+1) - 1) := fun h => E3 ⟨m, e2, h⟩
            subst e2; have := bi01 c m; have := bi01 a (l+1); clear E1 E2 E3
            simp only [U2, V2, cs] at *; omega
          · refine ⟨by clear E1 E2 E3; arith, fun h => ?_⟩; exfalso; clear E1 E2 E3; arith
          · have : m = l := by omega
            subst this; clear E3; omega
          · omega
          · exfalso; omega

theorem post_law {j k : Nat} {u v : Int} (h : Post p a c j k u v) :
    S p 2 a c u v ∧ S p 2 a c (u+1) v ∧ ¬ S p 2 a c (u+1) (v+1) := by
  obtain ⟨ha, hc, hk, hu, hv⟩ := h
  refine ⟨.inr ⟨j+1, k, hc, by omega, hv, by arith, by arith⟩, .inr ⟨j+1, k, hc, by omega, hv, by arith, by arith⟩, ?_⟩
  have b3 := bi01 c (k+1); have b4 := bi01 a (k+1); have b5 := hca (k+1); have b6 := hca k; have b2 := bi01 a k
  have R : Reg4 p 2 a c (j+1) k (u+1) (v+1) := by
    refine ⟨by omega, fun i e => ?_, fun h => ⟨by arith, fun h => ?_⟩, fun i e => ?_, by arith, fun h => ?_⟩
    · subst e; have := bi01 c i; arith
    · exfalso; arith
    · have : i = j := by omega
      subst this; arith
    · exfalso; arith
  rw [s_loc4 hca R]
  unfold Loc
  simp only [show k < j+1 by omega, ite_true]
  arith

/-- the lane rule at q = 2 -/
theorem lane_law4 (u v : Int) : S p 2 a c (u+1) (v+1) ↔
    ¬ (S p 2 a c u v ↔ ((u = v ∧ Fire p 2 c u) ∧ (S p 2 a c (u+1) v ∧ S p 2 a c u (v+1))) ∨
        (¬ (u = v ∧ Fire p 2 c u) ∧ (S p 2 a c (u+1) v ∨ S p 2 a c u (v+1)))) := by
  have fire : u = v → Fire p 2 c u → S p 2 a c u u ∧ S p 2 a c u (u+1) ∧ S p 2 a c (u+1) (u+1) := by
    rintro - ⟨i, hi, hu⟩
    have b := hca i; have b' := bi01 a i
    have sg : ∀ w, u ≤ w → S p 2 a c u w := by
      intro w hw
      refine .inl ⟨i, i, by omega, by omega, hu, fun m e => ?_, fun h => by omega⟩
      subst e; have := bi01 c m; arith
    exact ⟨sg _ (by omega), sg _ (by omega), .inr ⟨i+1, i, hi, by omega, by arith, by arith, by arith⟩⟩
  by_cases P : ∃ j k, Post p a c j k u v
  · obtain ⟨j, k, P⟩ := P
    obtain ⟨p1, p2, p3⟩ := post_law hca P
    have nf : ¬ (u = v ∧ Fire p 2 c u) := by
      rintro ⟨rfl, f⟩; exact p3 (fire rfl f).2.2
    simp [p1, p2, p3, nf]
  by_cases h : ∃ j k, Sq4 p a c j k u v
  · obtain ⟨j, k, R1, R2, R3, R4⟩ := h
    have aj := bi01 a j; have ck := bi01 c k; have cj := bi01 c j
    have r0 := R1.1
    have f : (u = v ∧ Fire p 2 c u) ↔ (k = j ∧ bi c j = 1 ∧ u = v ∧ u = U p 2 c j j) := by
      constructor
      · rintro ⟨rfl, f⟩
        obtain ⟨f1, f2, f3⟩ := fire rfl f
        obtain ⟨i, hi, hu⟩ := f
        rw [s_loc4 hca R1] at f1; rw [s_loc4 hca R3] at f2; rw [s_loc4 hca R4] at f3
        unfold Loc at f1 f2 f3
        by_cases kj : k < j
        · exfalso
          simp only [kj, ite_true] at f1 f2 f3
          have := (cross (bi a j) (bi c k) (U p 2 c j k) (V p 2 a c k j) u u (by omega) (by omega)).1 f3
          exact this ⟨fun _ => .inr f2, fun _ => f1⟩
        · simp only [kj, ite_false] at f1 f2 f3
          have e : u = U p 2 c j j := by omega
          have : i = j := by
            rcases Nat.lt_trichotomy i j with h | h | h
            · have := cnt_le c (Nat.le_of_lt h); simp only [U2] at *; omega
            · exact h
            · have := cnt_le c (Nat.le_of_lt h); simp only [U2] at *; omega
          subst this
          exact ⟨by omega, hi, rfl, e⟩
      · rintro ⟨rfl, h1, h2, h3⟩; exact ⟨h2, k, h1, h3⟩
    rw [f, s_loc4 hca R1, s_loc4 hca R2, s_loc4 hca R3, s_loc4 hca R4]
    unfold Loc
    by_cases kj : k < j
    · simp only [kj, ite_true, show ¬ k = j by omega, false_and, not_false_iff, true_and, false_or]
      exact cross _ _ _ _ u v (by omega) (by omega)
    · have : k = j := by omega
      subst this
      simp only [kj, ite_false, true_and]
      exact emit _ _ _ u v (by omega) (by omega) (hca k)
  · have n : ∀ x y, (x = u ∨ x = u+1) → (y = v ∨ y = v+1) → ¬ S p 2 a c x y := fun x y hx hy s =>
      (cover4 hca hx hy s).elim P h
    simp [n u v (.inl rfl) (.inl rfl), n (u+1) v (.inr rfl) (.inl rfl), n u (v+1) (.inl rfl) (.inr rfl), n (u+1) (v+1) (.inr rfl) (.inr rfl)]

omit hca in
/-- order facts for two bit numbers, all q ≥ 2 -/
theorem rel2 {q : Int} (hq : 2 ≤ q) (i i' : Nat) :
    (i < i' ∧ tick p q i + q + 2 * ((i':Int) - i - 1) ≤ tick p q i' ∧ cnt c i ≤ cnt c i' ∧ cnt c i' ≤ cnt c i + ((i':Int) - i) ∧
      cnt a i ≤ cnt a i' ∧ cnt a i' ≤ cnt a i + ((i':Int) - i)) ∨
    (i = i' ∧ tick p q i = tick p q i' ∧ cnt c i = cnt c i' ∧ cnt a i = cnt a i' ∧ bi a i = bi a i' ∧ bi c i = bi c i') ∨
    (i' < i ∧ tick p q i' + q + 2 * ((i:Int) - i' - 1) ≤ tick p q i ∧ cnt c i' ≤ cnt c i ∧ cnt c i ≤ cnt c i' + ((i:Int) - i') ∧
      cnt a i' ≤ cnt a i ∧ cnt a i ≤ cnt a i' + ((i:Int) - i')) := by
  rcases (by omega : q = 2 ∨ 3 ≤ q) with rfl | h
  · rcases Nat.lt_trichotomy i i' with h | h | h
    · have := cnt_le a (Nat.le_of_lt h); have := cnt_le c (Nat.le_of_lt h); simp only [tick2]; omega
    · subst h; exact .inr (.inl ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩)
    · have := cnt_le a (Nat.le_of_lt h); have := cnt_le c (Nat.le_of_lt h); simp only [tick2]; omega
  · have := rel h (p := p) (a := a) (c := c) i i'; omega

/-- **The lane rule holds everywhere for the explicit field, for all endless words and all q ≥ 2.** -/
theorem lane_all {q : Int} (hq : 2 ≤ q) (u v : Int) : S p q a c (u+1) (v+1) ↔
    ¬ (S p q a c u v ↔ ((u = v ∧ Fire p q c u) ∧ (S p q a c (u+1) v ∧ S p q a c u (v+1))) ∨
        (¬ (u = v ∧ Fire p q c u) ∧ (S p q a c (u+1) v ∨ S p q a c u (v+1)))) := by
  rcases (by omega : q = 2 ∨ 3 ≤ q) with rfl | h
  · exact lane_law4 hca u v
  · exact lane_law h hca u v
end Word
#print axioms Word.lane_all
