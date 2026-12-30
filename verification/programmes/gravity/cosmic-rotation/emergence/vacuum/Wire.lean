import Mathlib.Tactic
namespace Wire
def R (m : ℤ) : ℤ := (m + 1) / 3

/-! ### 1. A one-cell-thick wire in the flat vacuum, every q ≥ 3 -/
def P (k z : ℤ) : Prop := -k ≤ z ∧ z ≤ k ∧ (z + k) % 2 = 0
instance (k z : ℤ) : Decidable (P k z) := by unfold P; infer_instance
def sg (t : ℕ) : ℤ := if (t/3) % 2 = 0 then -1 else 1
/-- undisturbed wire: 0,-1,-1,0,1,1 repeated, uniform along the wire -/
def base (t : ℕ) (_ : ℤ) : ℤ := if t % 3 = 0 then 0 else sg t
/-- the same wire after changing one cell on slice 0 -/
def pulse (t : ℕ) (z : ℤ) : ℤ :=
  if t % 3 = 0 then (if P ((t/3 : ℕ):ℤ) z then sg t else 0)
  else if t % 3 = 1 then sg t else (if P ((t/3 : ℕ):ℤ) z then 0 else sg t)
def bulk (b : ℤ) (e : ℕ → ℤ → ℤ) (t : ℕ) (x y z : ℤ) : ℤ := b + if x = 0 ∧ y = 0 then e t z else 0
def nn (f : ℤ → ℤ → ℤ → ℤ) (x y z : ℤ) : ℤ :=
  f (x+1) y z + f (x-1) y z + f x (y+1) z + f x (y-1) z + f x y (z+1) + f x y (z-1)

/-- Any one-dimensional solution of size ≤ 1 is a full three-dimensional raw solution on a wire. -/
theorem wire_lift (q b : ℤ) (h0 : 1 ≤ b) (h1 : b + 1 < q) (e : ℕ → ℤ → ℤ)
    (small : ∀ t z, -1 ≤ e t z ∧ e t z ≤ 1)
    (one : ∀ t z, e (t+2) z = R (e (t+1) (z+1) + e (t+1) (z-1)) - e t z) (t : ℕ) (x y z : ℤ) :
    bulk b e (t+2) x y z = (R (nn (bulk b e (t+1)) x y z) - bulk b e t x y z) % q := by
  have key : bulk b e (t+2) x y z = R (nn (bulk b e (t+1)) x y z) - bulk b e t x y z := by
    have a1 := small (t+1) z
    have o := one t z
    unfold nn bulk
    by_cases hx : x = 0
    · by_cases hy : y = 0
      · subst hx; subst hy; simp; rw [o]; unfold R; omega
      · subst hx
        by_cases h1 : y + 1 = 0
        · have : ¬ (y - 1 = 0) := by omega
          simp [hy, h1, this]; unfold R; omega
        · by_cases h2 : y - 1 = 0
          · simp [hy, h1, h2]; unfold R; omega
          · simp [hy, h1, h2]; unfold R; omega
    · by_cases hy : y = 0
      · subst hy
        by_cases h1 : x + 1 = 0
        · have : ¬ (x - 1 = 0) := by omega
          simp [hx, h1, this]; unfold R; omega
        · by_cases h2 : x - 1 = 0
          · simp [hx, h1, h2]; unfold R; omega
          · simp [hx, h1, h2]; unfold R; omega
      · simp [hx, hy]; unfold R; omega
  rw [← key]
  have a := small (t+2) z
  unfold bulk; split <;> rw [Int.emod_eq_of_lt] <;> omega

theorem small_base (t : ℕ) (z : ℤ) : -1 ≤ base t z ∧ base t z ≤ 1 := by
  unfold base sg; split_ifs <;> omega
theorem small_pulse (t : ℕ) (z : ℤ) : -1 ≤ pulse t z ∧ pulse t z ≤ 1 := by
  unfold pulse sg; split_ifs <;> omega
theorem base_solves (t : ℕ) (z : ℤ) : base (t+2) z = R (base (t+1) (z+1) + base (t+1) (z-1)) - base t z := by
  unfold base sg R; split_ifs <;> omega
theorem pulse_solves (t : ℕ) (z : ℤ) :
    pulse (t+2) z = R (pulse (t+1) (z+1) + pulse (t+1) (z-1)) - pulse t z := by
  obtain ⟨k, r, hr, rfl⟩ : ∃ k r, r < 3 ∧ t = 3*k + r := ⟨t/3, t%3, Nat.mod_lt _ (by norm_num), by omega⟩
  have hk : ∀ j, j < 3 → (3*k+j)/3 = k := by intro j hj; omega
  interval_cases r
  · have e1 : (3*k+0+2)%3 = 2 := by omega
    have e2 : (3*k+0+1)%3 = 1 := by omega
    have e3 : (3*k+0)%3 = 0 := by omega
    have f1 : (3*k+0+2)/3 = k := by omega
    have f2 : (3*k+0+1)/3 = k := by omega
    have f3 : (3*k+0)/3 = k := by omega
    unfold pulse sg R; rw [e1,e2,e3,f1,f2,f3]; simp only [P]; norm_num; split_ifs <;> omega
  · have e1 : (3*k+1+2)%3 = 0 := by omega
    have e2 : (3*k+1+1)%3 = 2 := by omega
    have e3 : (3*k+1)%3 = 1 := by omega
    have f1 : (3*k+1+2)/3 = k+1 := by omega
    have f2 : (3*k+1+1)/3 = k := by omega
    have f3 : (3*k+1)/3 = k := by omega
    unfold pulse sg R; rw [e1,e2,e3,f1,f2,f3]; simp only [P]; push_cast; norm_num; split_ifs <;> omega
  · have e1 : (3*k+2+2)%3 = 1 := by omega
    have e2 : (3*k+2+1)%3 = 0 := by omega
    have e3 : (3*k+2)%3 = 2 := by omega
    have f1 : (3*k+2+2)/3 = k+1 := by omega
    have f2 : (3*k+2+1)/3 = k+1 := by omega
    have f3 : (3*k+2)/3 = k := by omega
    unfold pulse sg R; rw [e1,e2,e3,f1,f2,f3]
    rcases Nat.mod_two_eq_zero_or_one k with h | h
    · have h' : (k+1)%2 = 1 := by omega
      simp only [h, h', P]; push_cast; norm_num; split_ifs <;> omega
    · have h' : (k+1)%2 = 0 := by omega
      simp only [h, h', P]; push_cast; norm_num; split_ifs <;> omega

/-- **Wire.** For every q ≥ 3 and 1 ≤ b ≤ q-2 the two histories below both obey the raw rule in 3-D. They differ
in exactly one cell at the start, yet the cell k steps along the wire differs at tick 3k, for every k. -/
theorem wire (q b : ℤ) (h0 : 1 ≤ b) (h1 : b + 1 < q) :
    (∀ t x y z, bulk b base (t+2) x y z = (R (nn (bulk b base (t+1)) x y z) - bulk b base t x y z) % q) ∧
    (∀ t x y z, bulk b pulse (t+2) x y z = (R (nn (bulk b pulse (t+1)) x y z) - bulk b pulse t x y z) % q) ∧
    (∀ x y z, bulk b pulse 0 x y z ≠ bulk b base 0 x y z ↔ x = 0 ∧ y = 0 ∧ z = 0) ∧
    (∀ x y z, bulk b pulse 1 x y z = bulk b base 1 x y z) ∧
    (∀ k : ℕ, bulk b pulse (3*k) 0 0 k ≠ bulk b base (3*k) 0 0 k) ∧
    (∀ t x y z, ¬ (x = 0 ∧ y = 0) → bulk b pulse t x y z = b) := by
  refine ⟨wire_lift q b h0 h1 base small_base base_solves, wire_lift q b h0 h1 pulse small_pulse pulse_solves,
    ?_, ?_, ?_, ?_⟩
  · intro x y z
    have e : bulk b pulse 0 x y z = b + if x = 0 ∧ y = 0 then (if z = 0 then -1 else 0) else 0 := by
      unfold bulk pulse sg
      have : P 0 z ↔ z = 0 := by unfold P; constructor <;> intro h <;> norm_num at * <;> omega
      simp [this]
    have e' : bulk b base 0 x y z = b := by unfold bulk base; simp
    rw [e, e']; split_ifs <;> omega
  · intro x y z; unfold bulk pulse base sg; norm_num
  · intro k; unfold bulk pulse base sg
    have e1 : (3*k)%3 = 0 := by omega
    have e2 : (3*k)/3 = k := by omega
    have p : P (k:ℤ) (k:ℤ) := by unfold P; omega
    rw [e1, e2]; simp only [p]; rcases Nat.mod_two_eq_zero_or_one k with h | h <;> simp [h]
  · intro t x y z h; unfold bulk; simp [h]

/-! ### 2. Insulated compartments when a cell cannot move by more than one level (q=2, or q=3 with b=1) -/
theorem compartments {V : Type*} (nb : V → Fin 6 → V) (q b : ℤ) (h0 : 0 ≤ b) (hq : b < q) (h1 : b ≤ 1) (h2 : q - 1 - b ≤ 1)
    (U : V → Prop) (hU : ∀ v, ¬ U v → ∃ i, ∀ j, j ≠ i → ¬ U (nb v j))
    (X : ℕ → V → ℤ) (hr : ∀ t v, 0 ≤ X t v ∧ X t v < q)
    (rule : ∀ t v, X (t+2) v = (R (∑ i, X (t+1) (nb v i)) - X t v) % q)
    (s0 : ∀ v, ¬ U v → X 0 v = b) (s1 : ∀ v, ¬ U v → X 1 v = b) :
    ∀ t v, ¬ U v → X t v = b := by
  have key : ∀ t, (∀ v, ¬ U v → X t v = b) ∧ (∀ v, ¬ U v → X (t+1) v = b) := by
    intro t; induction t with
    | zero => exact ⟨s0, s1⟩
    | succ t ih =>
      refine ⟨ih.2, fun v hv => ?_⟩
      obtain ⟨i, hi⟩ := hU v hv
      have hs : ∑ j, X (t+1) (nb v j) = X (t+1) (nb v i) + 5 * b := by
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
        rw [Finset.sum_congr rfl fun j hj => ih.2 _ (hi j (Finset.ne_of_mem_erase hj))]
        simp [Finset.card_erase_of_mem]
      have c := hr (t+1) (nb v i)
      rw [rule t v, hs, ih.1 v hv]
      have : R (X (t+1) (nb v i) + 5*b) = 2*b := by unfold R; omega
      rw [this, Int.emod_eq_of_lt] <;> omega
  exact fun t => (key t).1

/-! ### 3. No finite edit keeps up with the light front on a silent medium -/
/-- displacement rule on a silent medium -/
def Sol (d : ℕ → ℤ → ℤ → ℤ → ℤ) : Prop := ∀ t x y z, d (t+2) x y z = R (nn (d (t+1)) x y z) - d t x y z

theorem box (d : ℕ → ℤ → ℤ → ℤ → ℤ) (hd : Sol d) (B : ℤ)
    (s0 : ∀ x y z, (B < x ∨ B < y ∨ B < z) → d 0 x y z = 0) (s1 : ∀ x y z, (B < x ∨ B < y ∨ B < z) → d 1 x y z = 0) :
    ∀ t : ℕ, (∀ x y z, (B + t < x ∨ B + t < y ∨ B + t < z) → d t x y z = 0) ∧
      (∀ x y z, (B + t < x ∨ B + t < y ∨ B + t < z) → d (t+1) x y z = 0) := by
  intro t; induction t with
  | zero => exact ⟨fun x y z h => s0 x y z (by simpa using h), fun x y z h => s1 x y z (by simpa using h)⟩
  | succ t ih =>
    refine ⟨fun x y z h => ih.2 x y z (by push_cast at h; omega), fun x y z h => ?_⟩
    push_cast at h
    rw [show t + 1 + 1 = t + 2 from rfl, hd t x y z, ih.1 x y z (by omega)]; unfold nn
    rw [ih.2 (x+1) y z (by omega), ih.2 (x-1) y z (by omega), ih.2 x (y+1) z (by omega),
      ih.2 x (y-1) z (by omega), ih.2 x y (z+1) (by omega), ih.2 x y (z-1) (by omega)]; rfl

theorem halfspace (d : ℕ → ℤ → ℤ → ℤ → ℤ) (hd : Sol d) (C : ℤ)
    (s0 : ∀ x y z, C < x + y + z → d 0 x y z = 0) (s1 : ∀ x y z, C < x + y + z → d 1 x y z = 0) :
    ∀ t : ℕ, (∀ x y z, C + t < x + y + z → d t x y z = 0) ∧ (∀ x y z, C + t < x + y + z → d (t+1) x y z = 0) := by
  intro t; induction t with
  | zero => exact ⟨fun x y z h => s0 x y z (by simpa using h), fun x y z h => s1 x y z (by simpa using h)⟩
  | succ t ih =>
    refine ⟨fun x y z h => ih.2 x y z (by push_cast at h; omega), fun x y z h => ?_⟩
    push_cast at h
    rw [show t + 1 + 1 = t + 2 from rfl, hd t x y z, ih.1 x y z (by omega)]; unfold nn
    rw [ih.2 (x+1) y z (by omega), ih.2 (x-1) y z (by omega), ih.2 x (y+1) z (by omega),
      ih.2 x (y-1) z (by omega), ih.2 x y (z+1) (by omega), ih.2 x y (z-1) (by omega)]; rfl

/-- one-sided: a layer obeying the pure advance law has no positive value after some time -/
theorem layer_dies (f : ℕ → ℤ → ℤ → ℤ → ℤ) (K : ℤ) (T : ℕ)
    (adv : ∀ t, T ≤ t → ∀ x y z, x + y + z = (t:ℤ) + 1 - K →
      f (t+1) x y z = R (f t (x-1) y z + f t x (y-1) z + f t x y (z-1)))
    (fin : ∀ t, ∃ B : ℤ, ∀ x y z, (B < x ∨ B < y ∨ B < z) → f t x y z = 0)
    (M : ℕ) (hM : ∀ x y z, x + y + z = (T:ℤ) - K → f T x y z ≤ M) :
    ∃ T', T ≤ T' ∧ ∀ t, T' ≤ t → ∀ x y z, x + y + z = (t:ℤ) - K → f t x y z ≤ 0 := by
  induction M generalizing T with
  | zero =>
    refine ⟨T, le_rfl, fun t ht => ?_⟩
    induction t, ht using Nat.le_induction with
    | base => simpa using hM
    | succ t ht ih =>
      intro x y z h; push_cast at h
      rw [adv t ht x y z h]
      have a := ih (x-1) y z (by omega); have b := ih x (y-1) z (by omega); have c := ih x y (z-1) (by omega)
      unfold R; omega
  | succ M ihM =>
    obtain ⟨B, hB⟩ := fin T
    have track : ∀ t, T ≤ t → ∀ x y z, x + y + z = (t:ℤ) - K →
        f t x y z ≤ M + 1 ∧ (f t x y z = M + 1 → x ≤ B ∧ y ≤ B ∧ z ≤ B) := by
      intro t ht
      induction t, ht using Nat.le_induction with
      | base =>
        intro x y z h
        refine ⟨by have := hM x y z h; push_cast at this; exact this, fun e => ?_⟩
        by_contra hc
        have := hB x y z (by omega); omega
      | succ t ht ih =>
        intro x y z h; push_cast at h
        rw [adv t ht x y z h]
        have a := ih (x-1) y z (by omega); have b := ih x (y-1) z (by omega); have c := ih x y (z-1) (by omega)
        refine ⟨by unfold R; omega, fun e => ?_⟩
        unfold R at e
        have two : (f t (x-1) y z = M+1 ∧ f t x (y-1) z = M+1) ∨ (f t (x-1) y z = M+1 ∧ f t x y (z-1) = M+1)
            ∨ (f t x (y-1) z = M+1 ∧ f t x y (z-1) = M+1) := by omega
        rcases two with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have := a.2 h1; have := b.2 h2; omega
        · have := a.2 h1; have := c.2 h2; omega
        · have := b.2 h1; have := c.2 h2; omega
    obtain ⟨T1, hT1, hT2⟩ : ∃ T1 : ℕ, T ≤ T1 ∧ 3 * B + K < T1 := ⟨T + (3*B+K).toNat + 1, by omega, by push_cast; omega⟩
    obtain ⟨T', h1, h2⟩ := ihM T1 (fun t ht => adv t (hT1.trans ht)) (fun x y z h => by
      have := track T1 hT1 x y z h
      by_contra hc
      have := this.2 (by omega); omega)
    exact ⟨T', hT1.trans h1, h2⟩

theorem bounded (d : ℕ → ℤ → ℤ → ℤ → ℤ) (hd : Sol d) (M : ℕ) (b0 : ∀ x y z, |d 0 x y z| ≤ M) (b1 : ∀ x y z, |d 1 x y z| ≤ M) :
    ∀ t, ∃ m : ℕ, (∀ x y z, |d t x y z| ≤ m) ∧ (∀ x y z, |d (t+1) x y z| ≤ m) := by
  intro t; induction t with
  | zero => exact ⟨M, b0, b1⟩
  | succ t ih =>
    obtain ⟨m, h0, h1⟩ := ih
    refine ⟨3*m+1, fun x y z => by have := h1 x y z; push_cast; linarith [abs_nonneg (d (t+1) x y z)], fun x y z => ?_⟩
    rw [show t + 1 + 1 = t + 2 from rfl, hd t x y z]
    have a := abs_le.1 (h0 x y z)
    have p1 := abs_le.1 (h1 (x+1) y z); have p2 := abs_le.1 (h1 (x-1) y z); have p3 := abs_le.1 (h1 x (y+1) z)
    have p4 := abs_le.1 (h1 x (y-1) z); have p5 := abs_le.1 (h1 x y (z+1)); have p6 := abs_le.1 (h1 x y (z-1))
    rw [abs_le]; unfold R nn; push_cast; omega

/-- **Falling behind.** On a silent medium every finite edit falls behind the body-diagonal light plane by any
prescribed distance K, permanently: from some tick on, nothing at all has x+y+z ≥ t - K. -/
theorem falls_behind (d : ℕ → ℤ → ℤ → ℤ → ℤ) (hd : Sol d) (B : ℤ) (M : ℕ)
    (s0 : ∀ x y z, (B < x ∨ B < y ∨ B < z) → d 0 x y z = 0) (s1 : ∀ x y z, (B < x ∨ B < y ∨ B < z) → d 1 x y z = 0)
    (b0 : ∀ x y z, |d 0 x y z| ≤ M) (b1 : ∀ x y z, |d 1 x y z| ≤ M) (k : ℕ) :
    ∃ T : ℕ, ∀ t, T ≤ t → ∀ x y z, (t:ℤ) - (k - 3*B - 1) ≤ x + y + z → d t x y z = 0 := by
  induction k with
  | zero =>
    refine ⟨0, fun t _ x y z h => (halfspace d hd (3*B) (fun x y z h => s0 x y z (by omega))
      (fun x y z h => s1 x y z (by omega)) t).1 x y z (by push_cast at h; omega)⟩
  | succ k ih =>
    obtain ⟨T, hT⟩ := ih
    set K : ℤ := (k:ℤ) - 3*B - 1 + 1 with hK
    have adv : ∀ t, T + 1 ≤ t → ∀ x y z, x + y + z = (t:ℤ) + 1 - K →
        d (t+1) x y z = R (d t (x-1) y z + d t x (y-1) z + d t x y (z-1)) := by
      intro t ht x y z h
      obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t-1, by omega⟩
      push_cast at h
      rw [show s + 1 + 1 = s + 2 from rfl, hd s x y z, hT s (by omega) x y z (by omega)]; unfold nn
      rw [hT (s+1) (by omega) (x+1) y z (by push_cast; omega), hT (s+1) (by omega) x (y+1) z (by push_cast; omega),
        hT (s+1) (by omega) x y (z+1) (by push_cast; omega)]
      ring_nf
    have fin : ∀ t, ∃ B' : ℤ, ∀ x y z, (B' < x ∨ B' < y ∨ B' < z) → d t x y z = 0 :=
      fun t => ⟨B + t, (box d hd B s0 s1 t).1⟩
    obtain ⟨m, hm, -⟩ := bounded d hd M b0 b1 (T+1)
    obtain ⟨T1, h1, g1⟩ := layer_dies d K (T+1) adv fin m (fun x y z _ => (abs_le.1 (hm x y z)).2)
    obtain ⟨T2, h2, g2⟩ := layer_dies (fun t x y z => - d t x y z) K (T+1)
      (fun t ht x y z h => by show -d (t+1) x y z = _; rw [adv t ht x y z h]; unfold R; omega)
      (fun t => by obtain ⟨B', h⟩ := fin t; exact ⟨B', fun x y z hh => by simp [h x y z hh]⟩) m
      (fun x y z _ => by have := (abs_le.1 (hm x y z)).1; show -d (T+1) x y z ≤ _; omega)
    refine ⟨max T1 T2, fun t ht x y z h => ?_⟩
    push_cast at h
    by_cases e : x + y + z = (t:ℤ) - K
    · have a := g1 t (le_trans (le_max_left _ _) ht) x y z e
      have b := g2 t (le_trans (le_max_right _ _) ht) x y z e
      omega
    · exact hT t (by have := le_max_left T1 T2; omega) x y z (by omega)
end Wire
#print axioms Wire.wire
#print axioms Wire.compartments
#print axioms Wire.falls_behind
