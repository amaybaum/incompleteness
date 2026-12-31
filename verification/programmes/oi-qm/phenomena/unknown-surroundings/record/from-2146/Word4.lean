import Word
/-! The densest period Q = 4 (q = 2): neighbouring crossings touch.  Same field, finer surroundings. -/
namespace Word

section
variable (p q : Int) (a c : Nat → Bool)
/-- the surroundings of one crossing, tight form, used at q = 2 -/
def Reg4 (j k : Nat) (u v : Int) : Prop :=
  k ≤ j ∧ (∀ i, k = i+1 → V p q a c i j + bi c i ≤ v ∧ ¬ (v = V p q a c i j + 1 ∧ bi a j = 1 ∧ bi c i = 1 ∧ U p q c j k < u)) ∧
  (k < j → v ≤ V p q a c (k+1) j ∧ (v = V p q a c (k+1) j ∧ k+1 < j ∧ bi c (k+1) = 1 → bi a j = 1 ∧ U p q c j (k+1) ≤ u)) ∧
  (∀ i, j = i+1 → U p q c j k - q + 1 ≤ u ∧ ¬ (k < j ∧ u = U p q c j k - q + 1 ∧ bi a i = 1 ∧ bi c k = 1 ∧ V p q a c k j < v)) ∧
  u ≤ U p q c j k + q ∧ (u = U p q c j k + q ∧ bi a (j+1) = 1 → bi c k = 1 ∧ (k < j → V p q a c k j + bi a j ≤ v) ∧ (k = j → U p q c j j + 1 ≤ v))
end

variable {p : Int} {a c : Nat → Bool} (hca : ∀ k, bi c k ≤ bi a k)

theorem tick2 (p : Int) (j : Nat) : tick p 2 j = p + 2 * j := by
  induction j with
  | zero => simp [tick]
  | succ j ih => simp only [tick, ih]; omega
theorem U2 (j k : Nat) : U p 2 c j k = p + 2 * j + cnt c k := by simp only [U, tick2]
theorem V2 (k j : Nat) : V p 2 a c k j = p + 2 * k + cnt c k + 1 + cnt a j - (cnt a k + bi a k) := by simp only [V, tick2, cnt]
theorem cs (a) (k : Nat) : cnt a (k+1) = cnt a k + bi a k := rfl
include hca

theorem sg_loc4 {j k : Nat} {u v : Int} (R : Reg4 p 2 a c j k u v) (h : Sg p 2 a c u v) : Loc p 2 a c j k u v := by
  obtain ⟨j', k', ha, hk, hu, h1, h2⟩ := h
  obtain ⟨r0, r1, r2, r3, r4, r5⟩ := R
  have cj := bi01 a j; have cj' := bi01 a (j+1); have ck := bi01 c k; have ck1 := bi01 c (k+1); have ck' := bi01 c k'
  have ak := bi01 a k; have ak1 := bi01 a (k+1); have ak' := bi01 a k'
  have hk1 := hca k; have hk2 := hca (k+1); have hk3 := hca k'
  rcases Nat.lt_trichotomy j' j with J | J | J
  · obtain ⟨i, rfl⟩ : ∃ i, j = i+1 := ⟨j-1, by omega⟩
    obtain ⟨r3, r3'⟩ := r3 i rfl
    have ai := bi01 a i
    have A1 := cnt_le a (show j' ≤ i by omega)
    cases k' with
    | zero => exfalso; have := cnt_le c (Nat.zero_le k); simp only [U2, V2, cs] at *; omega
    | succ l =>
      have h1 := h1 l rfl
      have cl := bi01 c l; have al := bi01 a l; have hl := hca l
      rcases (by omega : l < k ∨ l = k ∨ l = k+1 ∨ k+2 ≤ l) with K | K | K | K
      · exfalso; have := cnt_le c (show l+1 ≤ k by omega); simp only [U2, V2, cs] at *; omega
      · subst K
        have kj : l < i+1 := by omega
        have r2 := r2 kj
        have e : j' = i := by clear r1 r3' r5 h2 h1; simp only [U2, V2, cs] at *; omega
        subst e
        unfold Loc; simp only [kj, ite_true]; right
        simp only [U2, V2, cs, kj, true_and] at *
        omega
      · subst K; exfalso
        have kj : k < i+1 := by omega
        have r2 := r2 kj
        simp only [U2, V2, cs, kj, true_and] at *
        omega
      · exfalso
        have r2 := (r2 (by omega)).1
        have := cnt_le c (show k+1 ≤ l by omega); have := cnt_le a (show k+2 ≤ l by omega)
        clear r1 r3' r5 h2
        simp only [U2, V2, cs] at *
        omega
  · subst J
    unfold Loc
    by_cases kj : k < j'
    · have r2 := (r2 kj).1
      simp only [kj, ite_true]; left; refine ⟨ha, ?_⟩
      rcases (by omega : k' < k ∨ k' = k ∨ k' = k+1 ∨ k+2 ≤ k') with K | K | K | K
      · obtain ⟨m, rfl⟩ : ∃ m, k = m+1 := ⟨k-1, by omega⟩
        obtain ⟨r1, -⟩ := r1 m rfl
        have cm := bi01 c m; have am := bi01 a m
        have := cnt_le c (show k' ≤ m by omega); have := cnt_le a (show k' ≤ m by omega)
        have h2 := h2 (by omega)
        clear r3 r5 h1
        by_cases e : k' = m
        · subst e; simp only [U2, V2, cs] at *; omega
        · exfalso; have := cnt_le a (show k'+1 ≤ m by omega); simp only [U2, V2, cs] at *; omega
      · subst K; exact .inl ⟨h2 kj, hu⟩
      · subst K; have h1 := h1 k rfl; exact .inr ⟨by omega, by simp only [U2, cs] at *; omega⟩
      · exfalso
        obtain ⟨l, rfl⟩ : ∃ l, k' = l+1 := ⟨k'-1, by omega⟩
        have h1 := h1 l rfl
        have := cnt_le c (show k+1 ≤ l by omega); have := cnt_le a (show k+1 ≤ l by omega)
        have := bi01 a l
        clear r1 r3 r5 h2
        by_cases e : l = k+1
        · subst e; simp only [U2, V2, cs] at *; omega
        · have := cnt_le a (show k+2 ≤ l by omega); simp only [U2, V2, cs] at *; omega
    · have : k = j' := by omega
      subst this
      simp only [kj, ite_false]; left; refine ⟨ha, ?_⟩
      by_cases e : k' = k
      · subst e; exact hu
      · obtain ⟨m, rfl⟩ : ∃ m, k = m+1 := ⟨k-1, by omega⟩
        obtain ⟨r1, -⟩ := r1 m rfl
        have cm := bi01 c m; have am := bi01 a m
        have := cnt_le c (show k' ≤ m by omega); have := cnt_le a (show k' ≤ m by omega)
        have h2 := h2 (by omega)
        clear r3 r5 h1
        by_cases e : k' = m
        · subst e; simp only [U2, V2, cs] at *; omega
        · exfalso; have := cnt_le a (show k'+1 ≤ m by omega); simp only [U2, V2, cs] at *; omega
  · have A1 := cnt_le a (show j+1 ≤ j' by omega)
    clear r3
    rcases (by omega : k < k' ∨ k' = k ∨ k' < k) with K | K | K
    · exfalso
      have := cnt_le c (show k+1 ≤ k' by omega)
      by_cases e : j' = j+1
      · subst e; clear r1 r2 h1 h2; simp only [U2, V2, cs] at *; omega
      · clear r1 r2 h1 h2 r5; simp only [U2, V2, cs] at *; omega
    · subst K
      have e : j' = j+1 := by clear r1 r2 h1 h2 r5; simp only [U2, V2, cs] at *; omega
      subst e
      have h2 := h2 (by omega)
      unfold Loc
      by_cases kj : k' < j
      · simp only [kj, ite_true]; right
        have : k' ≠ j := by omega
        clear r1 r2 h1
        simp only [U2, V2, cs, kj, true_implies] at *
        omega
      · have : k' = j := by omega
        subst this
        simp only [kj, ite_false]; right
        clear r1 r2 h1
        simp only [U2, V2, cs, true_implies, false_implies, Nat.lt_irrefl, true_and] at *
        omega
    · exfalso
      obtain ⟨m, rfl⟩ : ∃ m, k = m+1 := ⟨k-1, by omega⟩
      obtain ⟨r1, r1'⟩ := r1 m rfl
      have cm := bi01 c m; have am := bi01 a m; have hm := hca m
      have h2 := h2 (by omega)
      have := cnt_le c (show k' ≤ m by omega); have := cnt_le a (show k' ≤ m by omega)
      clear h1 r2
      by_cases e : j' = j+1
      · subst e
        by_cases kj : m+1 < j
        · have := show m+1 ≠ j by omega
          by_cases e : k' = m
          · subst e; simp only [U2, V2, cs, kj, true_implies] at *; omega
          · have := cnt_le a (show k'+1 ≤ m by omega); simp only [U2, V2, cs, kj, true_implies] at *; omega
        · have : j = m+1 := by omega
          subst this
          by_cases e : k' = m
          · subst e; simp only [U2, V2, cs, true_implies, false_implies, Nat.lt_irrefl, true_and] at *; omega
          · have := cnt_le a (show k'+1 ≤ m by omega); simp only [U2, V2, cs, true_implies, false_implies, Nat.lt_irrefl, true_and] at *; omega
      · clear r1' r5
        by_cases e : k' = m
        · subst e; simp only [U2, V2, cs] at *; omega
        · have := cnt_le a (show k'+1 ≤ m by omega); simp only [U2, V2, cs] at *; omega

theorem ec_loc4 {j k : Nat} {u v : Int} (R : Reg4 p 2 a c j k u v) (h : Ec p 2 a c u v) : Loc p 2 a c j k u v := by
  obtain ⟨j', k', hc, hk, hv, h1, h2⟩ := h
  obtain ⟨r0, r1, r2, r3, r4, r5⟩ := R
  have cj := bi01 a j; have cj' := bi01 a (j+1); have ck := bi01 c k; have ck1 := bi01 c (k+1); have ck' := bi01 c k'
  have ak := bi01 a k; have ak1 := bi01 a (k+1); have ak' := bi01 a k'; have cjj := bi01 c j
  have hk1 := hca k; have hk2 := hca (k+1); have hk3 := hca k'; have hj := hca j
  rcases Nat.lt_trichotomy k' k with K | K | K
  · obtain ⟨m, rfl⟩ : ∃ m, k = m+1 := ⟨k-1, by omega⟩
    obtain ⟨r1, r1'⟩ := r1 m rfl
    have cm := bi01 c m; have am := bi01 a m; have hm := hca m
    clear r3
    by_cases J : j' ≤ j
    · exfalso
      have := cnt_le a J; have := cnt_le c (show k' ≤ m by omega); have := cnt_le a (show k' ≤ m by omega)
      clear r1' r2 r5
      by_cases e : k' = m
      · subst e; simp only [U2, V2, cs] at *; omega
      · have := cnt_le a (show k'+1 ≤ m by omega); have := cnt_le c (show k'+1 ≤ m by omega); simp only [U2, V2, cs] at *; omega
    · by_cases e : k' = m
      · subst e
        by_cases e1 : j' = j+1
        · subst e1
          unfold Loc
          by_cases kj : k'+1 < j
          · simp only [kj, ite_true]; left
            clear r2 r5; simp only [U2, V2, cs] at *; omega
          · have : j = k'+1 := by omega
            subst this
            simp only [kj, ite_false]; left
            clear r2 r5; simp only [U2, V2, cs] at *; omega
        · exfalso
          have e2 : j' = j+1+1 := by clear r1' r2 r5; simp only [U2, V2, cs] at *; omega
          subst e2
          by_cases kj : k'+1 < j
          · have := show k'+1 ≠ j by omega
            clear r2; simp only [U2, V2, cs, kj, true_implies] at *; omega
          · have : j = k'+1 := by omega
            subst this
            clear r2; simp only [U2, V2, cs, true_implies, false_implies, Nat.lt_irrefl, true_and] at *; have z : bi a (k'+2) = bi a (k'+1+1) := rfl; omega
      · exfalso
        have := cnt_le a (show j+1 ≤ j' by omega); have := cnt_le c (show k'+1 ≤ m by omega); have := cnt_le a (show k'+1 ≤ m by omega)
        have e2 : j' = j+1+1 := by clear r1' r2 r5; simp only [U2, V2, cs] at *; omega
        subst e2
        by_cases kj : m+1 < j
        · have := show m+1 ≠ j by omega
          clear r2 r1'; simp only [U2, V2, cs, kj, true_implies] at *; omega
        · have : j = m+1 := by omega
          subst this
          clear r2 r1'; simp only [U2, V2, cs, true_implies, false_implies, Nat.lt_irrefl, true_and] at *; have z : bi a (m+2) = bi a (m+1+1) := rfl; omega
  · subst K
    unfold Loc
    by_cases kj : k' < j
    · simp only [kj, ite_true]; right; refine ⟨hc, ?_⟩
      have r3 := (r3 (j-1) (by omega)).1
      clear r1 r2 r5
      have : j' = j ∨ j' = j+1 := by simp only [U2, V2, cs] at *; omega
      rcases this with rfl | rfl
      · exact .inl ⟨h2, hv⟩
      · right; simp only [U2, V2, cs] at *; omega
    · have : k' = j := by omega
      subst this
      simp only [kj, ite_false]; right; refine ⟨hc, ?_⟩
      clear r1 r2 r5 r3
      have : j' = k'+1 := by simp only [U2, V2, cs] at *; omega
      subst this
      simp only [U2, V2, cs] at *; omega
  · have C := cnt_le c (show k+1 ≤ k' by omega)
    by_cases kj : k < j
    · obtain ⟨i, rfl⟩ : ∃ i, j = i+1 := ⟨j-1, by omega⟩
      obtain ⟨r2, r2'⟩ := r2 kj
      obtain ⟨r3, r3'⟩ := r3 i rfl
      have ai := bi01 a i
      clear r1
      rcases (by omega : j' ≤ i ∨ j' = i+1 ∨ i+2 ≤ j') with J | J | J
      · exfalso
        have A := cnt_le a J
        clear r5
        by_cases e : k' = k+1
        · subst e
          have kk : k+1 < i+1 := by omega
          by_cases e2 : j' = i
          · subst e2; simp only [U2, V2, cs, kj, kk, true_and] at *; omega
          · clear r2' r3'; have := cnt_le a (show j'+1 ≤ i by omega); simp only [U2, V2, cs] at *; omega
        · have := cnt_le a (show k+2 ≤ k' by omega); have := cnt_le c (show k+2 ≤ k' by omega)
          have := hca (k+1)
          clear r2'
          by_cases e2 : j' = i
          · subst e2; simp only [U2, V2, cs, kj, true_and] at *; omega
          · clear r3'; have := cnt_le a (show j'+1 ≤ i by omega); simp only [U2, V2, cs] at *; omega
      · subst J
        clear r5 r3'
        by_cases e : k' = k+1
        · subst e
          have kk : k+1 < i+1 := by omega
          unfold Loc
          simp only [kj, ite_true]; left
          simp only [U2, V2, cs, kk, true_and] at *; omega
        · exfalso
          clear r2'
          have := cnt_le a (show k+2 ≤ k' by omega)
          simp only [U2, V2, cs] at *; omega
      · exfalso
        have := cnt_le a J
        clear r5 r3'
        by_cases e : k' = k+1
        · subst e
          by_cases kk : k+1 < i+1
          · simp only [U2, V2, cs, kk, true_and] at *; omega
          · have : k = i := by omega
            subst this; clear r2'
            simp only [U2, V2, cs] at *; omega
        · clear r2'
          have := cnt_le a (show k+2 ≤ k' by omega)
          simp only [U2, V2, cs] at *; omega
    · exfalso
      have : k = j := by omega
      subst this
      clear r1 r2 r3 r5
      simp only [U2, V2, cs] at *; omega

theorem loc_s4 {j k : Nat} {u v : Int} (R : Reg4 p 2 a c j k u v) (h : Loc p 2 a c j k u v) : S p 2 a c u v := by
  obtain ⟨r0, r1, r2, r3, r4, -⟩ := R
  have low : ∀ i, k = i+1 → bi a j = 1 → u = U p 2 c j k → ((k < j → v ≤ V p 2 a c k j) ∧ (k = j → True)) → Sg p 2 a c u v := by
    intro i e ha hu hv
    subst e
    have r1 := (r1 i rfl).1
    have ci := bi01 c i
    by_cases e : V p 2 a c i j + 1 ≤ v
    · refine ⟨j, i+1, ha, r0, hu, fun l e' => ?_, hv.1⟩
      have : l = i := by omega
      subst this; exact e
    · refine ⟨j, i, ha, by omega, by simp only [U2, cs] at *; omega, fun l e' => ?_, fun _ => by omega⟩
      subst e'
      have := bi01 c l; have := bi01 a (l+1)
      simp only [V2, cs] at *; omega
  have sg : bi a j = 1 → u = U p 2 c j k → (k < j → v ≤ V p 2 a c k j) → Sg p 2 a c u v := by
    intro ha hu hv
    cases k with
    | zero => exact ⟨j, 0, ha, by omega, hu, fun i e => by omega, hv⟩
    | succ i => exact low i rfl ha hu ⟨hv, fun _ => trivial⟩
  unfold Loc at h
  by_cases kj : k < j
  · simp only [kj, ite_true] at h
    have r2 := (r2 kj).1
    have r3 := (r3 (j-1) (by omega)).1
    rcases h with ⟨ha, ⟨hv, hu⟩ | ⟨hv, hu⟩⟩ | ⟨hc, ⟨hu, hv⟩ | ⟨hu, hv⟩⟩
    · exact .inl (sg ha hu (fun _ => hv))
    · refine .inl ⟨j, k+1, ha, by omega, by simp only [U2, cs] at *; omega, fun i e => ?_, fun _ => r2⟩
      have : i = k := by omega
      subst this; exact hv
    · exact .inr ⟨j, k, hc, kj, hv, r3, hu⟩
    · exact .inr ⟨j+1, k, hc, by omega, by simp only [V2, cs] at *; omega, by simp only [U2] at *; omega, by simp only [U2] at *; omega⟩
  · have : k = j := by omega
    subst this
    simp only [kj, ite_false] at h
    rcases h with ⟨ha, hu⟩ | ⟨hc, hu, hv⟩
    · exact .inl (sg ha hu (fun h => absurd h kj))
    · exact .inr ⟨k+1, k, hc, by omega, by simp only [U2, V2, cs] at *; omega, by simp only [U2] at *; omega, by simp only [U2] at *; omega⟩

theorem s_loc4 {j k : Nat} {u v : Int} (R : Reg4 p 2 a c j k u v) : S p 2 a c u v ↔ Loc p 2 a c j k u v :=
  ⟨fun h => h.elim (sg_loc4 hca R) (ec_loc4 hca R), loc_s4 hca R⟩
end Word
