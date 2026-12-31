/-! Lane rule of the gate in light-cone coordinates u = (n-z)/2, v = (n+z)/2:  s(u+1,v+1) = s(u,v) xor (s(u+1,v) or s(u,v+1)),
"and" instead of "or" at the contact cell when it is wrong.  Explicit solution for endless words of bits a (signals) and c ≤ a (echoes). -/
namespace Word

/-- one crossing at (X,Y) in empty surroundings; a, c = 0 or 1 -/
def L1 (a c X Y u v : Int) : Prop :=
    (a = 1 ∧ (v ≤ Y ∧ u = X ∨ Y + 1 ≤ v ∧ u = X + c)) ∨ (c = 1 ∧ (u ≤ X ∧ v = Y ∨ X + 1 ≤ u ∧ v = Y + a))
theorem iffT {p : Prop} (h : p) : p ↔ True := ⟨fun _ => trivial, fun _ => h⟩
theorem iffF {p : Prop} (h : ¬ p) : p ↔ False := ⟨h, False.elim⟩
theorem cross (a c X Y u v : Int) (ha : a = 0 ∨ a = 1) (hc : c = 0 ∨ c = 1) :
    L1 a c X Y (u+1) (v+1) ↔ ¬ (L1 a c X Y u v ↔ (L1 a c X Y (u+1) v ∨ L1 a c X Y u (v+1))) := by
  have hu : u+1 < X ∨ u+1 = X ∨ u = X ∨ u = X+1 ∨ X+1 < u := by omega
  have hv : v+1 < Y ∨ v+1 = Y ∨ v = Y ∨ v = Y+1 ∨ Y+1 < v := by omega
  rcases ha with rfl | rfl <;> rcases hc with rfl | rfl <;>
    rcases hu with hu | hu | hu | hu | hu <;> rcases hv with hv | hv | hv | hv | hv <;>
    (first
      | rw [iffT (show L1 _ _ X Y (u+1) (v+1) by unfold L1; omega)]
      | rw [iffF (show ¬ L1 _ _ X Y (u+1) (v+1) by unfold L1; omega)]) <;>
    (first
      | rw [iffT (show L1 _ _ X Y u v by unfold L1; omega)]
      | rw [iffF (show ¬ L1 _ _ X Y u v by unfold L1; omega)]) <;>
    (first
      | rw [iffT (show L1 _ _ X Y (u+1) v by unfold L1; omega)]
      | rw [iffF (show ¬ L1 _ _ X Y (u+1) v by unfold L1; omega)]) <;>
    (first
      | rw [iffT (show L1 _ _ X Y u (v+1) by unfold L1; omega)]
      | rw [iffF (show ¬ L1 _ _ X Y u (v+1) by unfold L1; omega)]) <;> simp

/-- one meeting at the contact cell in empty surroundings -/
def L0 (a c X u v : Int) : Prop := (a = 1 ∧ u = X) ∨ (c = 1 ∧ X + 1 ≤ u ∧ v = X + 1)
theorem emit (a c X u v : Int) (ha : a = 0 ∨ a = 1) (hc : c = 0 ∨ c = 1) (hca : c ≤ a) :
    L0 a c X (u+1) (v+1) ↔ ¬ (L0 a c X u v ↔ ((c = 1 ∧ u = v ∧ u = X) ∧ (L0 a c X (u+1) v ∧ L0 a c X u (v+1))) ∨
      (¬ (c = 1 ∧ u = v ∧ u = X) ∧ (L0 a c X (u+1) v ∨ L0 a c X u (v+1)))) := by
  have hu : u+1 < X ∨ u+1 = X ∨ u = X ∨ X < u := by omega
  have hv : v < X ∨ v = X ∨ v = X+1 ∨ X+1 < v := by omega
  rcases ha with rfl | rfl <;> rcases hc with rfl | rfl <;> (try omega) <;>
    rcases hu with hu | hu | hu | hu <;> rcases hv with hv | hv | hv | hv <;>
    (first
      | rw [iffT (show L0 _ _ X (u+1) (v+1) by unfold L0; omega)]
      | rw [iffF (show ¬ L0 _ _ X (u+1) (v+1) by unfold L0; omega)]) <;>
    (first
      | rw [iffT (show L0 _ _ X u v by unfold L0; omega)]
      | rw [iffF (show ¬ L0 _ _ X u v by unfold L0; omega)]) <;>
    (first
      | rw [iffT (show L0 _ _ X (u+1) v by unfold L0; omega)]
      | rw [iffF (show ¬ L0 _ _ X (u+1) v by unfold L0; omega)]) <;>
    (first
      | rw [iffT (show L0 _ _ X u (v+1) by unfold L0; omega)]
      | rw [iffF (show ¬ L0 _ _ X u (v+1) by unfold L0; omega)]) <;> simp <;> omega

/-- 0 or 1 -/
def bi (a : Nat → Bool) (k : Nat) : Int := if a k then 1 else 0
/-- number of ones before bit k -/
def cnt (a : Nat → Bool) : Nat → Int
  | 0 => 0
  | k+1 => cnt a k + bi a k
/-- p + j q -/
def tick (p q : Int) : Nat → Int
  | 0 => p
  | k+1 => tick p q k + q

theorem bi01 (a k) : 0 ≤ bi a k ∧ bi a k ≤ 1 := by unfold bi; split <;> omega
theorem bi_iff (a k) : a k = true ↔ bi a k = 1 := by unfold bi; split <;> simp_all
theorem cnt_add (a) (k d : Nat) : cnt a k ≤ cnt a (k+d) ∧ cnt a (k+d) ≤ cnt a k + d := by
  induction d with
  | zero => simp
  | succ d ih => have := bi01 a (k+d); rw [← Nat.add_assoc]; simp only [cnt]; omega
theorem cnt_le (a) {k l : Nat} (h : k ≤ l) : cnt a k ≤ cnt a l ∧ cnt a l ≤ cnt a k + ((l:Int) - k) := by
  have := cnt_add a k (l-k); rw [show k + (l-k) = l by omega] at this; omega
theorem tick_add (p q) (hq : 3 ≤ q) (k d : Nat) : tick p q k + q + 3 * (d:Int) ≤ tick p q (k+1+d) := by
  induction d with
  | zero => simp [tick]
  | succ d ih => rw [← Nat.add_assoc]; simp only [tick]; omega
theorem tick_lt (p q) (hq : 3 ≤ q) {k l : Nat} (h : k < l) : tick p q k + q + 3 * ((l:Int) - k - 1) ≤ tick p q l := by
  have := tick_add p q hq k (l-k-1); rw [show k + 1 + (l-k-1) = l by omega] at this; omega

section
variable (p q : Int) (a c : Nat → Bool)
/-- signal j after passing the echoes of bits before k; echo k after passing the signals between k and j -/
def U (j k : Nat) : Int := tick p q j + cnt c k
def V (k j : Nat) : Int := tick p q k + cnt c k + 1 + cnt a j - cnt a (k+1)
def Sg (u v : Int) : Prop := ∃ j k : Nat, bi a j = 1 ∧ k ≤ j ∧ u = U p q c j k ∧ (∀ i, k = i+1 → V p q a c i j + 1 ≤ v) ∧ (k < j → v ≤ V p q a c k j)
def Ec (u v : Int) : Prop := ∃ j k : Nat, bi c k = 1 ∧ k < j ∧ v = V p q a c k j ∧ U p q c j k - q + 1 ≤ u ∧ u ≤ U p q c j k
def S (u v : Int) : Prop := Sg p q a c u v ∨ Ec p q a c u v

/-- the surroundings of the crossing of signal j with echo k (k = j: of the emission of echo j) -/
def Reg (j k : Nat) (u v : Int) : Prop :=
  k ≤ j ∧ (∀ i, k = i+1 → V p q a c i j + 1 + bi c i ≤ v) ∧ (k < j → v ≤ V p q a c (k+1) j - bi c (k+1)) ∧
  (∀ i, j = i+1 → U p q c j k - q + 1 + (if k < j then bi a i else 0) ≤ u) ∧ u ≤ U p q c j k + q - bi a (j+1)
def Loc (j k : Nat) (u v : Int) : Prop :=
  if k < j then
    (bi a j = 1 ∧ (v ≤ V p q a c k j ∧ u = U p q c j k ∨ V p q a c k j + 1 ≤ v ∧ u = U p q c j k + bi c k)) ∨
    (bi c k = 1 ∧ (u ≤ U p q c j k ∧ v = V p q a c k j ∨ U p q c j k + 1 ≤ u ∧ v = V p q a c k j + bi a j))
  else (bi a j = 1 ∧ u = U p q c j j) ∨ (bi c j = 1 ∧ U p q c j j + 1 ≤ u ∧ v = U p q c j j + 1)
end

variable {p q : Int} {a c : Nat → Bool} (hq : 3 ≤ q) (hca : ∀ k, bi c k ≤ bi a k)
include hq hca

omit hca in
theorem rel (i i' : Nat) :
    (i < i' ∧ tick p q i + q + 3 * ((i':Int) - i - 1) ≤ tick p q i' ∧ cnt c i ≤ cnt c i' ∧ cnt c i' ≤ cnt c i + ((i':Int) - i) ∧
      cnt a i ≤ cnt a i' ∧ cnt a i' ≤ cnt a i + ((i':Int) - i)) ∨
    (i = i' ∧ tick p q i = tick p q i' ∧ cnt c i = cnt c i' ∧ cnt a i = cnt a i' ∧ bi a i = bi a i' ∧ bi c i = bi c i') ∨
    (i' < i ∧ tick p q i' + q + 3 * ((i:Int) - i' - 1) ≤ tick p q i ∧ cnt c i' ≤ cnt c i ∧ cnt c i ≤ cnt c i' + ((i:Int) - i') ∧
      cnt a i' ≤ cnt a i ∧ cnt a i ≤ cnt a i' + ((i:Int) - i')) := by
  rcases Nat.lt_trichotomy i i' with h | h | h
  · have := tick_lt p q hq h; have := cnt_le a (Nat.le_of_lt h); have := cnt_le c (Nat.le_of_lt h); omega
  · subst h; exact .inr (.inl ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩)
  · have := tick_lt p q hq h; have := cnt_le a (Nat.le_of_lt h); have := cnt_le c (Nat.le_of_lt h); omega

theorem sg_loc {j k : Nat} {u v : Int} (R : Reg p q a c j k u v) (h : Sg p q a c u v) : Loc p q a c j k u v := by
  obtain ⟨j', k', ha, hk, hu, h1, h2⟩ := h
  obtain ⟨r0, r1, r2, r3, r4⟩ := R
  have cj := bi01 a j; have cj' := bi01 a (j+1); have ck := bi01 c k; have ck1 := bi01 c (k+1); have ck' := bi01 c k'
  have ak := bi01 a k; have ak1 := bi01 a (k+1); have ak' := bi01 a k'
  have hk1 := hca k; have hk2 := hca (k+1); have hk3 := hca k'
  have jj : j' = j := by
    rcases rel hq (p := p) (a := a) (c := c) j' j with J | J | J
    · exfalso
      have r4 := r4
      cases k' with
      | zero =>
        have K := rel hq (p := p) (a := a) (c := c) 0 k
        cases j with
        | zero => omega
        | succ i =>
          have r3 := r3 i rfl
          have ci := bi01 a i; have cci := bi01 c i
          have : 0 ≤ (if k < i+1 then bi a i else 0) := by split <;> omega
          have Ji := rel hq (p := p) (a := a) (c := c) j' i
          simp only [U, V, cnt, tick] at *
          omega
      | succ l =>
        have h1 := h1 l rfl
        have := bi01 c l; have := bi01 a l; have := hca l
        have K := rel hq (p := p) (a := a) (c := c) k l
        have K' := rel hq (p := p) (a := a) (c := c) (k+1) l
        cases j with
        | zero => omega
        | succ i =>
          have r3 := r3 i rfl
          have ci := bi01 a i; have cci := bi01 c i; have hi := hca i
          have Ji := rel hq (p := p) (a := a) (c := c) j' i
          by_cases kj : k < i+1
          · have r2 := r2 kj
            simp only [kj, ite_true] at r3
            simp only [U, V, cnt, tick] at *
            omega
          · have : k = i+1 := by omega
            subst this
            simp only [kj, ite_false] at r3
            have K2 := rel hq (p := p) (a := a) (c := c) (l+1) i
            simp only [U, V, cnt, tick] at *
            omega
    · exact J.1
    · exfalso
      have J1 := rel hq (p := p) (a := a) (c := c) (j+1) j'
      cases k with
      | zero =>
        have K := rel hq (p := p) (a := a) (c := c) 0 k'
        simp only [U, V, cnt, tick] at *
        omega
      | succ i =>
        have r1 := r1 i rfl
        have := bi01 c i; have := bi01 a i; have := hca i
        have K := rel hq (p := p) (a := a) (c := c) i k'
        have K' := rel hq (p := p) (a := a) (c := c) (i+1) k'
        by_cases kj : k' < j'
        · have h2 := h2 kj
          simp only [U, V, cnt, tick] at *
          omega
        · have : k' = j' := by omega
          subst this
          simp only [U, V, cnt, tick] at *
          omega
  subst jj
  unfold Loc
  by_cases kj : k < j'
  · simp only [kj, ite_true]
    have r2 := r2 kj
    left
    refine ⟨ha, ?_⟩
    rcases rel hq (p := p) (a := a) (c := c) k' k with K | K | K
    · exfalso
      have h2 := h2 (by omega)
      cases k with
      | zero => omega
      | succ i =>
        have r1 := r1 i rfl
        have := bi01 c i; have := bi01 a i; have := hca i
        have K := rel hq (p := p) (a := a) (c := c) k' i
        simp only [U, V, cnt, tick] at *
        omega
    · have := K.1; subst this; exact .inl ⟨h2 kj, hu⟩
    · right
      cases k' with
      | zero => omega
      | succ l =>
        have h1 := h1 l rfl
        have := bi01 c l; have := bi01 a l; have := hca l
        have K := rel hq (p := p) (a := a) (c := c) (k+1) l
        have K1 := rel hq (p := p) (a := a) (c := c) k l
        by_cases e : l = k
        · subst e; simp only [U, V, cnt, tick] at *; omega
        · exfalso; simp only [U, V, cnt, tick] at *; omega
  · have : k = j' := by omega
    subst this
    simp only [kj, ite_false]
    left
    refine ⟨ha, ?_⟩
    by_cases e : k' = k
    · subst e; exact hu
    · exfalso
      have h2 := h2 (by omega)
      cases k with
      | zero => omega
      | succ i =>
        have r1 := r1 i rfl
        have := bi01 c i; have := bi01 a i; have := hca i
        have K := rel hq (p := p) (a := a) (c := c) k' i
        simp only [U, V, cnt, tick] at *
        omega

theorem ec_loc {j k : Nat} {u v : Int} (R : Reg p q a c j k u v) (h : Ec p q a c u v) : Loc p q a c j k u v := by
  obtain ⟨j', k', hc, hk, hv, h1, h2⟩ := h
  obtain ⟨r0, r1, r2, r3, r4⟩ := R
  have cj := bi01 a j; have cj' := bi01 a (j+1); have ck := bi01 c k; have ck1 := bi01 c (k+1); have ck' := bi01 c k'
  have ak := bi01 a k; have ak1 := bi01 a (k+1); have ak' := bi01 a k'
  have hk1 := hca k; have hk2 := hca (k+1); have hk3 := hca k'
  have J := rel hq (p := p) (a := a) (c := c) j' j
  have J1 := rel hq (p := p) (a := a) (c := c) (j+1) j'
  have K := rel hq (p := p) (a := a) (c := c) k' k
  have K1 := rel hq (p := p) (a := a) (c := c) (k+1) k'
  have J2 := rel hq (p := p) (a := a) (c := c) (j+1+1) j'
  have K3 := rel hq (p := p) (a := a) (c := c) (k+1+1) k'
  have kk : k' = k := by
    rcases Nat.lt_trichotomy k' k with h | h | h
    · exfalso
      cases k with
      | zero => omega
      | succ i =>
        have r1 := r1 i rfl
        have := bi01 c i; have := bi01 a i; have := hca i
        have K2 := rel hq (p := p) (a := a) (c := c) k' i
        simp only [U, V, cnt, tick] at *
        omega
    · exact h
    · exfalso
      by_cases kj : k < j
      · have r2 := r2 kj
        cases j with
        | zero => omega
        | succ i =>
          have r3 := r3 i rfl
          simp only [kj, ite_true] at r3
          have := bi01 a i
          have Ji := rel hq (p := p) (a := a) (c := c) j' i
          simp only [U, V, cnt, tick] at *
          omega
      · simp only [U, V, cnt, tick] at *
        omega
  subst kk
  unfold Loc
  by_cases kj : k' < j
  · simp only [kj, ite_true]
    right
    refine ⟨hc, ?_⟩
    have r2 := r2 kj
    cases j with
    | zero => omega
    | succ i =>
      have r3 := r3 i rfl
      simp only [kj, ite_true] at r3
      have := bi01 a i
      have Ji := rel hq (p := p) (a := a) (c := c) j' i
      simp only [U, V, cnt, tick] at *
      omega
  · have : k' = j := by omega
    subst this
    simp only [kj, ite_false]
    right
    refine ⟨hc, ?_⟩
    simp only [U, V, cnt, tick] at *
    omega

theorem loc_s {j k : Nat} {u v : Int} (R : Reg p q a c j k u v) (h : Loc p q a c j k u v) : S p q a c u v := by
  obtain ⟨r0, r1, r2, r3, r4⟩ := R
  have cj := bi01 a j; have cj' := bi01 a (j+1); have ck := bi01 c k; have ck1 := bi01 c (k+1)
  have ak := bi01 a k; have ak1 := bi01 a (k+1)
  have hk1 := hca k; have hk2 := hca (k+1)
  unfold Loc at h
  by_cases kj : k < j
  · simp only [kj, ite_true] at h
    have r2 := r2 kj
    rcases h with ⟨ha, h⟩ | ⟨hc, h⟩
    · left
      rcases h with ⟨hv, hu⟩ | ⟨hv, hu⟩
      · exact ⟨j, k, ha, by omega, hu, fun i e => by have := r1 i e; have := bi01 c i; omega, fun _ => hv⟩
      · refine ⟨j, k+1, ha, by omega, by rw [hu]; simp only [U, cnt]; omega, fun i e => ?_, fun _ => by omega⟩
        have : i = k := by omega
        subst this; exact hv
    · right
      rcases h with ⟨hu, hv⟩ | ⟨hu, hv⟩
      · refine ⟨j, k, hc, kj, hv, ?_, hu⟩
        cases j with
        | zero => omega
        | succ i => have r3 := r3 i rfl; have := bi01 a i; simp only [kj, ite_true] at r3; omega
      · exact ⟨j+1, k, hc, by omega, by rw [hv]; simp only [V, cnt]; omega, by simp only [U, tick] at *; omega, by simp only [U, tick] at *; omega⟩
  · have : k = j := by omega
    subst this
    simp only [kj, ite_false] at h
    rcases h with ⟨ha, hu⟩ | ⟨hc, hu, hv⟩
    · exact .inl ⟨k, k, ha, by omega, hu, fun i e => by have := r1 i e; have := bi01 c i; omega, fun h => absurd h kj⟩
    · exact .inr ⟨k+1, k, hc, by omega, by simp only [U, V, cnt] at *; omega, by simp only [U, tick] at *; omega, by simp only [U, tick] at *; omega⟩

theorem s_loc {j k : Nat} {u v : Int} (R : Reg p q a c j k u v) : S p q a c u v ↔ Loc p q a c j k u v :=
  ⟨fun h => h.elim (sg_loc hq hca R) (ec_loc hq hca R), loc_s hq hca R⟩

/-- the 2×2 square with lowest corner (u,v) -/
def Sq (p q : Int) (a c : Nat → Bool) (j k : Nat) (u v : Int) : Prop :=
  Reg p q a c j k u v ∧ Reg p q a c j k (u+1) v ∧ Reg p q a c j k u (v+1) ∧ Reg p q a c j k (u+1) (v+1)

omit hq hca in
/-- two rows and two columns suffice -/
theorem sq_of {j k : Nat} {u v : Int} (h0 : k ≤ j) (h1 : ∀ i, k = i+1 → V p q a c i j + 1 + bi c i ≤ v)
    (h2 : k < j → v + 1 ≤ V p q a c (k+1) j - bi c (k+1))
    (h3 : ∀ i, j = i+1 → U p q c j k - q + 1 + (if k < j then bi a i else 0) ≤ u) (h4 : u + 1 ≤ U p q c j k + q - bi a (j+1)) :
    Sq p q a c j k u v :=
  ⟨⟨h0, h1, fun h => by have := h2 h; omega, h3, by omega⟩, ⟨h0, h1, fun h => by have := h2 h; omega, fun i e => by have := h3 i e; omega, h4⟩,
   ⟨h0, fun i e => by have := h1 i e; omega, h2, h3, by omega⟩, ⟨h0, fun i e => by have := h1 i e; omega, h2, fun i e => by have := h3 i e; omega, h4⟩⟩

omit hq hca in
theorem Vs (k j : Nat) : V p q a c (k+1) j = V p q a c k j + q + bi c k - bi a (k+1) := by simp only [V, cnt, tick]; omega
omit hq hca in
theorem Us (j k : Nat) : U p q c j (k+1) = U p q c j k + bi c k := by simp only [U, cnt]; omega

/-- every square with a wrong cell lies in the surroundings of one crossing or emission -/
theorem cover {u v x y : Int} (hx : x = u ∨ x = u+1) (hy : y = v ∨ y = v+1) (h : S p q a c x y) : ∃ j k, Sq p q a c j k u v := by
  rcases h with ⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩
  · have b1 := bi01 a (j+1); have b2 := bi01 c (k+1); have b3 := bi01 a (k+1); have b4 := hca (k+1); have b5 := bi01 c k
    have low : ∀ i, j = i+1 → ∀ d : Int, (if k < j then bi a i else d) ≤ 1 ∨ d > 1 := by
      intro i _ d; have := bi01 a i; split <;> omega
    have lo0 : ∀ i, ((if k < j then bi a i else 0) : Int) ≤ 1 := by intro i; have := bi01 a i; split <;> omega
    cases k with
    | zero =>
      refine ⟨j, 0, sq_of (by omega) (fun i e => by omega) (fun h => ?_) (fun i e => by have := lo0 i; omega) (by omega)⟩
      have := h2 h; have := Vs (p := p) (q := q) (a := a) (c := c) 0 j; omega
    | succ l =>
      have h1 := h1 l rfl
      have c1 := bi01 c l; have c2 := bi01 a l; have c3 := bi01 a (l+1); have c4 := hca (l+1)
      by_cases e : V p q a c l j + 1 + bi c l ≤ v
      · refine ⟨j, l+1, sq_of (by omega) (fun i e' => ?_) (fun h => ?_) (fun i e => by have := lo0 i; omega) (by omega)⟩
        · have : i = l := by omega
          subst this; exact e
        · have := h2 h; have := Vs (p := p) (q := q) (a := a) (c := c) (l+1) j; omega
      · have lo1 : ∀ i, ((if l < j then bi a i else 0) : Int) ≤ 1 := by intro i; have := bi01 a i; split <;> omega
        refine ⟨j, l, sq_of (by omega) (fun i e' => ?_) (fun h => ?_) (fun i e => ?_) ?_⟩
        · subst e'; have := bi01 c i; have := bi01 a i; have := bi01 a (i+1)
          have := Vs (p := p) (q := q) (a := a) (c := c) i j; omega
        · have := Vs (p := p) (q := q) (a := a) (c := c) l j; omega
        · have := lo1 i; have := Us (p := p) (q := q) (c := c) j l; omega
        · have := Us (p := p) (q := q) (c := c) j l; omega
  · have b1 := bi01 a (j+1); have b2 := bi01 c (k+1); have b3 := bi01 a (k+1); have b4 := hca (k+1); have b5 := bi01 c k
    cases j with
    | zero => omega
    | succ i =>
      have b6 := bi01 a i; have b7 := bi01 a (i+1)
      by_cases e : U p q c (i+1) k - q + 1 + bi a i ≤ u
      · refine ⟨i+1, k, sq_of (by omega) (fun l e' => ?_) (fun h => ?_) (fun l e' => ?_) (by omega)⟩
        · subst e'; have := bi01 c l; have := bi01 a (l+1); simp only [U, V, cnt, tick] at *; omega
        · simp only [U, V, cnt, tick] at *; omega
        · have : l = i := by omega
          subst this; simp only [hk, ite_true]; exact e
      · by_cases ki : k < i
        · refine ⟨i, k, sq_of (by omega) (fun l e' => ?_) (fun h => ?_) (fun l e' => ?_) ?_⟩
          · subst e'; have := bi01 c l; have := bi01 a (l+1); simp only [U, V, cnt, tick] at *; omega
          · simp only [U, V, cnt, tick] at *; omega
          · subst e'; simp only [ki, ite_true]; have := bi01 a l; simp only [U, V, cnt, tick] at *; omega
          · simp only [U, V, cnt, tick] at *; omega
        · have : k = i := by omega
          subst this
          refine ⟨k, k, sq_of (by omega) (fun l e' => ?_) (fun h => by omega) (fun l e' => ?_) ?_⟩
          · subst e'; have := bi01 c l; have := bi01 a (l+1); simp only [U, V, cnt, tick] at *; omega
          · simp only [ki, ite_false]; simp only [U, V, cnt, tick] at *; omega
          · simp only [U, V, cnt, tick] at *; omega

/-- echo j is emitted at (t,t)+(1,1), t = tick j + ones before j: there the contact cell is wrong -/
def Fire (p q : Int) (c : Nat → Bool) (u : Int) : Prop := ∃ j, bi c j = 1 ∧ u = U p q c j j

theorem fire_reg {i j k : Nat} {u : Int} (hi : bi c i = 1) (hu : u = U p q c i i) (R : Reg p q a c j k u u)
    (R' : Reg p q a c j k (u+1) (u+1)) : i = j ∧ k = j := by
  obtain ⟨r0, r1, r2, r3, r4⟩ := R
  obtain ⟨-, -, r2', -, r4'⟩ := R'
  have ci := hca i; have b1 := bi01 a i; have b2 := bi01 c k; have b3 := bi01 a j; have b4 := bi01 a (j+1); have b5 := bi01 c j
  have b6 := bi01 c (k+1); have b7 := bi01 a (k+1); have b8 := hca j
  have I := rel hq (p := p) (a := a) (c := c) i j
  have I1 := rel hq (p := p) (a := a) (c := c) (j+1) i
  have K := rel hq (p := p) (a := a) (c := c) k i
  have K1 := rel hq (p := p) (a := a) (c := c) (k+1) i
  have J := rel hq (p := p) (a := a) (c := c) k j
  have J1 := rel hq (p := p) (a := a) (c := c) (k+1) j
  have J2 := rel hq (p := p) (a := a) (c := c) (k+1+1) j
  have vs := Vs (p := p) (q := q) (a := a) (c := c) k j
  by_cases kj : k < j
  · exfalso
    have r2 := r2' kj
    cases j with
    | zero => omega
    | succ l =>
      have r3 := r3 l rfl
      simp only [kj, ite_true] at r3
      have b := bi01 a l; have b' := bi01 c l; have b'' := hca l
      have L1 := rel hq (p := p) (a := a) (c := c) i l
      have L2 := rel hq (p := p) (a := a) (c := c) (k+1) l
      simp only [U, V, cnt, tick] at *
      omega
  · refine ⟨?_, by omega⟩
    have : k = j := by omega
    subst this
    cases k with
    | zero => simp only [U, V, cnt, tick] at *; omega
    | succ l =>
      have r3 := r3 l rfl
      have r1 := r1 l rfl
      simp only [kj, ite_false] at r3
      have b := bi01 a l; have b' := bi01 c l; have b'' := hca l
      have L1 := rel hq (p := p) (a := a) (c := c) i l
      simp only [U, V, cnt, tick] at *
      omega

/-- **The lane rule holds everywhere for the explicit field**, for all endless words. -/
theorem lane_law (u v : Int) : S p q a c (u+1) (v+1) ↔
    ¬ (S p q a c u v ↔ ((u = v ∧ Fire p q c u) ∧ (S p q a c (u+1) v ∧ S p q a c u (v+1))) ∨
        (¬ (u = v ∧ Fire p q c u) ∧ (S p q a c (u+1) v ∨ S p q a c u (v+1)))) := by
  by_cases h : ∃ j k, Sq p q a c j k u v
  · obtain ⟨j, k, R1, R2, R3, R4⟩ := h
    rw [s_loc hq hca R1, s_loc hq hca R2, s_loc hq hca R3, s_loc hq hca R4]
    have f : (u = v ∧ Fire p q c u) ↔ (k = j ∧ bi c j = 1 ∧ u = v ∧ u = U p q c j j) := by
      constructor
      · rintro ⟨rfl, i, hi, hu⟩
        have ri := fire_reg hq hca hi hu R1 R4
        exact ⟨ri.2, ri.1 ▸ hi, rfl, ri.1 ▸ hu⟩
      · rintro ⟨rfl, h1, h2, h3⟩; exact ⟨h2, k, h1, h3⟩
    rw [f]
    have := bi01 c k; have := bi01 a j; have := hca k; have := hca j; have := bi01 c j; have := bi01 a k
    obtain ⟨r0, -⟩ := R1
    have aj : bi a j = 0 ∨ bi a j = 1 := by omega
    have cj : bi c j = 0 ∨ bi c j = 1 := by omega
    have ck : bi c k = 0 ∨ bi c k = 1 := by omega
    unfold Loc
    by_cases kj : k < j
    · simp only [kj, ite_true, show ¬ k = j by omega, false_and, not_false_iff, true_and, false_or]
      exact cross _ _ _ _ u v aj ck
    · have : k = j := by omega
      subst this
      simp only [kj, ite_false, true_and]
      exact emit _ _ _ u v aj ck (hca k)
  · have n1 : ¬ S p q a c u v := fun x => h (cover hq hca (.inl rfl) (.inl rfl) x)
    have n2 : ¬ S p q a c (u+1) v := fun x => h (cover hq hca (.inr rfl) (.inl rfl) x)
    have n3 : ¬ S p q a c u (v+1) := fun x => h (cover hq hca (.inl rfl) (.inr rfl) x)
    have n4 : ¬ S p q a c (u+1) (v+1) := fun x => h (cover hq hca (.inr rfl) (.inr rfl) x)
    simp [n1, n2, n3, n4]

end Word
