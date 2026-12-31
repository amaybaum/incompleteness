import Amnesia
/-! The endless reader (records U2, V3): how fast it forgets, and that the speed (q-1)/(q+1) is sharp.  Statement of the speed limit: Codex.
Bound here: slice 2E + R + 2m + 1 - 2q, where m = floor(R/(q-1)).  For q = 2 it improves V3's 2E + 3R - 1 by two slices, for large q much more. -/
namespace Speed
open Word Endless Classical Amnesia

theorem tick_eq (p q : Int) : ∀ j : Nat, tick p q j = p + q * j
  | 0 => by simp [tick]
  | j+1 => by simp only [tick]; rw [tick_eq p q j, Int.natCast_succ, Int.mul_add, Int.mul_one]; omega

variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a : Nat → Bool)

include hq in
/-- a mark that a bit before J has left on a crossing or as an echo is outside |z| ≤ R from slice 2E + R + 2m + 1 - 2q on -/
theorem old {J j k : Nat} {R m u v : Int} (kJ : k < J) (kj : k < j) (hm : R < (q-1)*(m+1))
    (h : U p q a j k ≤ u ∨ (bi a k = 1 ∧ U p q a j k - q + 1 ≤ u)) (h2 : v ≤ V p q a a k j)
    (r2 : u - v ≤ R) (n : 2 * E p q a J + R + 2 * m + 1 - 2 * q ≤ u + v) : False := by
  have c1 := cnt_le a (show k+1 ≤ j from kj)
  have c2 := cnt_le a (show k+1 ≤ J from kJ)
  have b := bi01 a k
  have t1 : tick p q j = tick p q k + q * ((j:Int)-k) := by rw [tick_eq, tick_eq, Int.mul_sub]; omega
  have t2 : tick p q (k+1) ≤ tick p q J := by
    rw [tick_eq, tick_eq]
    have : q * ((k+1:Nat):Int) ≤ q * (J:Int) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  have e : q * ((j:Int)-k) = (q-1) * ((j:Int)-k) + ((j:Int)-k) := by rw [Int.sub_mul]; omega
  have e' : (q-1) * ((j:Int)-k) = (q-1) * ((j:Int)-k-1) + (q-1) := by rw [Int.mul_sub (q-1) ((j:Int)-k) 1]; omega
  simp only [U, V, E, cnt, tick] at *
  rcases h with h | ⟨ak, h⟩
  · have : (q-1) * ((j:Int)-k) < (q-1)*(m+1) := by omega
    have := Int.lt_of_mul_lt_mul_left this (by omega)
    omega
  · have : (q-1) * ((j:Int)-k-1) < (q-1)*(m+1) := by omega
    have := Int.lt_of_mul_lt_mul_left this (by omega)
    omega

include hq in
theorem S_late (J : Nat) {R m u v : Int} (hm : R < (q-1)*(m+1)) (m0 : 0 ≤ m) (r1 : v - u ≤ R) (r2 : u - v ≤ R)
    (n : 2 * E p q a J + R + 2 * m + 1 - 2 * q ≤ u + v) : S p q a a u v ↔ S (E p q a J) q (rest a J) (rest a J) u v := by
  constructor
  · rintro (⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩)
    · by_cases kJ : k < J
      · exfalso
        by_cases kj : k < j
        · exact old hq a kJ kj hm (.inl (by omega)) (h2 kj) r2 n
        · have : k = j := by omega
          subst this
          have e3 := rel2 hq (p := p) (a := a) (c := a) k J
          simp only [U, E] at *; omega
      · obtain ⟨k, rfl⟩ : ∃ i, k = J+i := ⟨k-J, by omega⟩
        obtain ⟨j, rfl⟩ : ∃ i, j = J+i := ⟨j-J, by omega⟩
        refine .inl ⟨j, k, ha, by omega, by rw [← Ut]; exact hu, fun i e => ?_, fun h => ?_⟩
        · subst e; rw [← Vt]; exact h1 (J+i) (by omega)
        · rw [← Vt]; exact h2 (by omega)
    · by_cases kJ : k < J
      · exact (old hq a kJ hk hm (.inr ⟨hc, h1⟩) (by omega) r2 n).elim
      · obtain ⟨k, rfl⟩ : ∃ i, k = J+i := ⟨k-J, by omega⟩
        obtain ⟨j, rfl⟩ : ∃ i, j = J+i := ⟨j-J, by omega⟩
        exact .inr ⟨j, k, hc, by omega, by rw [← Vt]; exact hv, by rw [← Ut]; exact h1, by rw [← Ut]; exact h2⟩
  · rintro (⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩)
    · refine .inl ⟨J+j, J+k, ha, by omega, by rw [Ut]; exact hu, fun i e => ?_, fun h => ?_⟩
      · cases k with
        | succ k => obtain rfl : i = J+k := by omega
                    rw [Vt]; exact h1 k rfl
        | zero =>
          rw [← Ut] at hu
          false_or_by_contra; rename_i h
          refine old hq a (J := J) (j := J+j) (k := i) (by omega) (by omega) hm (.inl ?_) (by omega) r2 n
          have : cnt a i ≤ cnt a (J+0) := (cnt_le a (by omega)).1
          simp only [U] at *; omega
      · rw [Vt]; exact h2 (by omega)
    · exact .inr ⟨J+j, J+k, hc, by omega, by rw [Vt]; exact hv, by rw [Ut]; exact h1, by rw [Ut]; exact h2⟩

include hq hp in
/-- **Forgetting, with the spacing.**  Same conclusion as V3 `fresh`, from slice 2E + R + 2m + 1 - 2q on. -/
theorem fresh (J : Nat) {R m : Int} (r0 : 0 ≤ R) (m0 : 0 ≤ m) (hm : R < (q-1)*(m+1)) {n : Nat} (hn : 2 * E p q a J + R + 2 * m + 1 - 2 * q ≤ n)
    (x y : Int) {z : Int} (r1 : z ≤ R) (r2 : -R ≤ z) : World p q a n x y z = World (E p q a J) q (rest a J) n x y z := by
  have E1 : 1 ≤ E p q a J := by
    have := rel2 hq (p := p) (a := a) (c := a) 0 J; simp only [E, cnt, tick] at *; omega
  have A := (Reader.run_eq hq hp a n).1
  have B := (Reader.run_eq hq E1 (rest a J) n).1
  have l : decide (la p q a a n z) = decide (la (E p q a J) q (rest a J) (rest a J) n z) := by
    refine decide_eq_decide.2 (and_congr_right fun e => S_late hq a J hm m0 (by omega) (by omega) (by omega))
  have c : decide (Con p q a n) = decide (Con (E p q a J) q (rest a J) n) := by
    refine decide_eq_decide.2 ⟨fun ⟨j, h1, h2⟩ => ?_, fun ⟨j, h1, h2⟩ => ⟨J+j, h1, by rw [Ut]; exact h2⟩⟩
    by_cases h : j < J
    · exfalso
      have e3 := rel2 hq (p := p) (a := a) (c := a) (j+1) J
      simp only [U, E, tick, cnt] at *; omega
    · obtain ⟨j, rfl⟩ : ∃ i, j = J+i := ⟨j-J, by omega⟩
      exact ⟨j, h1, by rw [← Ut]; exact h2⟩
  unfold World Eternal.M
  rw [show (Eternal.run _ _ n).2 = _ from A.2, show (Eternal.run _ _ n).2 = _ from B.2, show (Eternal.run _ _ n).1 z = _ from A.1 z, show (Eternal.run _ _ n).1 z = _ from B.1 z, l, c]

/-- **Only E is kept.**  Two pasts (J bits a, J' bits a') with the same E and the same rest: the window |z| ≤ R, all columns, is the same from slice
2E + R + 2m + 1 - 2q on, for ever; here R < (q-1)(m+1). -/
theorem forget (hq : 2 ≤ q) (hp : 1 ≤ p) (a a' : Nat → Bool) (J J' : Nat) (same : ∀ i, a (J+i) = a' (J'+i)) (clock : E p q a J = E p q a' J') {R m : Int}
    (r0 : 0 ≤ R) (m0 : 0 ≤ m) (hm : R < (q-1)*(m+1)) {n : Nat} (hn : 2 * E p q a J + R + 2 * m + 1 - 2 * q ≤ n) (x y : Int) {z : Int} (r1 : z ≤ R) (r2 : -R ≤ z) :
    World p q a n x y z = World p q a' n x y z := by
  rw [fresh hq hp a J r0 m0 hm hn x y r1 r2, fresh hq hp a' J' r0 m0 hm (clock ▸ hn) x y r1 r2, clock, show rest a J = rest a' J' from funext same]

/-- **The cone.**  From slice 2E + (q+1)m - q - 1 on, everything at |z| < (q-1)(m+1) is forgotten except E: every speed below (q-1)/(q+1) is covered. -/
theorem cone (hq : 2 ≤ q) (hp : 1 ≤ p) (a a' : Nat → Bool) (J J' : Nat) (same : ∀ i, a (J+i) = a' (J'+i)) (clock : E p q a J = E p q a' J') {m : Int}
    (m0 : 0 ≤ m) {n : Nat} (hn : 2 * E p q a J + (q+1) * m - q - 1 ≤ n) (x y : Int) {z : Int} (r1 : z < (q-1)*(m+1)) (r2 : -((q-1)*(m+1)) < z) :
    World p q a n x y z = World p q a' n x y z := by
  have e1 : (q+1)*m = q*m + m := by rw [Int.add_mul]; omega
  have e2 : (q-1)*(m+1) = q*m + q - m - 1 := by rw [Int.sub_mul, Int.mul_add]; omega
  have e3 : 2 * m ≤ q * m := Int.mul_le_mul_of_nonneg_right hq m0
  exact forget hq hp a a' J J' same clock (R := (q-1)*(m+1) - 1) (m := m) (by omega) m0 (by omega) (by omega) x y (by omega) (by omega)

/-! ### At the speed itself the order stays visible for ever -/
/-- 1 0 1 1 1 … and 0 1 1 1 1 … -/
def w10 : Nat → Bool := fun i => decide (i ≠ 1)
def w01 : Nat → Bool := fun i => decide (i ≠ 0)
theorem c10 : ∀ j : Nat, cnt w10 (j+2) = j + 1
  | 0 => by simp [cnt, bi, w10]
  | j+1 => by
    have h : cnt w10 (j+1+2) = cnt w10 (j+2) + bi w10 (j+2) := rfl
    rw [h, c10 j]; simp [bi, w10]
theorem c01 : ∀ j : Nat, cnt w01 (j+1) = j
  | 0 => by simp [cnt, bi, w01]
  | j+1 => by
    have h : cnt w01 (j+1+1) = cnt w01 (j+1) + bi w01 (j+1) := rfl
    rw [h, c01 j]; simp [bi, w01]

include hq hp in
/-- **Sharp.**  The two words agree from bit 2 on and have one 1 before; yet for every j ≥ 2 their worlds differ in the lane at slice 2p + (q+1)j - 2,
height -(q-1)j.  For p = 1 this is the ray |z|/n = (q-1)/(q+1) exactly. -/
theorem sharp {j : Nat} (hj : 2 ≤ j) {n : Nat} (hn : (n:Int) = 2*p + (q+1)*j - 2) :
    World p q w10 n 2 2 (-((q-1)*j)) = true ∧ World p q w01 n 2 2 (-((q-1)*j)) = false := by
  have A := (Reader.run_eq hq hp w10 n).1.1 (-((q-1)*j))
  have B := (Reader.run_eq hq hp w01 n).1.1 (-((q-1)*j))
  have e1 : (q+1)*(j:Int) = q*j + j := by rw [Int.add_mul]; omega
  have e2 : (q-1)*(j:Int) = q*j - j := by rw [Int.sub_mul]; omega
  rw [e2] at A B ⊢; rw [e1] at hn
  have hu : ((n:Int) - -(q*j - j))/2 = p + q*j - 1 := by omega
  have hv : ((n:Int) + -(q*j - j))/2 = p + j - 1 := by omega
  have par : ((n:Int) + -(q*j - j)) % 2 = 0 := by omega
  unfold World Eternal.M
  simp only [show ¬ ((2:Int) = 0) by omega, show ¬ ((2:Int) = 1) by omega, false_and, ite_false, and_self, ite_true]
  rw [show (Eternal.run _ _ n).1 _ = _ from A, show (Eternal.run _ _ n).1 _ = _ from B]
  constructor
  · rw [decide_eq_true_iff]
    refine ⟨par, ?_⟩
    rw [hu, hv]
    obtain ⟨i, rfl⟩ : ∃ i, j = i+2 := ⟨j-2, by omega⟩
    refine .inr ⟨i+2, 0, by simp [bi, w10], by omega, ?_, ?_, ?_⟩ <;>
      (simp only [U, V, tick_eq]; have := c10 i; have z0 : cnt w10 0 = 0 := rfl; have z1 : cnt w10 (0+1) = 1 := by simp [cnt, bi, w10]
       have z2 : q * ((0:Nat):Int) = 0 := by simp
       omega)
  · rw [decide_eq_false_iff_not]
    rintro ⟨_, h⟩
    rw [hu, hv] at h
    rcases h with ⟨i, k, ha, hk, h1, h2, _⟩ | ⟨i, k, hc, hk, h1, _, h3⟩
    · have i0 : i ≠ 0 := by rintro rfl; simp [bi, w01] at ha
      simp only [U, tick_eq] at h1
      have f : q * ((j:Int)-i) = cnt w01 k + 1 := by rw [Int.mul_sub]; omega
      have d1 : 1 ≤ (j:Int) - i := by
        false_or_by_contra
        have : q * ((j:Int)-i) ≤ q * 0 := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        have : 0 ≤ cnt w01 k := by have := (cnt_le w01 (Nat.zero_le k)).1; simpa [cnt] using this
        omega
      have g : 2 * ((j:Int)-i) ≤ q * ((j:Int)-i) := Int.mul_le_mul_of_nonneg_right hq (by omega)
      match k with
      | 0 => have : cnt w01 0 = 0 := rfl
             omega
      | 1 => have : cnt w01 1 = 0 := c01 0
             omega
      | k+2 =>
        have a1 := h2 (k+1) rfl
        obtain ⟨i, rfl⟩ : ∃ i', i = i'+1 := ⟨i-1, by omega⟩
        simp only [V, tick_eq] at a1
        have b1 := c01 (k+1); have b2 := c01 k; have b3 := c01 i
        have g2 : 1 * ((k+1:Nat):Int) ≤ q * ((k+1:Nat):Int) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
        rw [show k+1+1 = k+2 by omega] at *
        omega
    · match k with
      | 0 => simp [bi, w01] at hc
      | k+1 =>
        obtain ⟨i, rfl⟩ : ∃ i', i = i'+1 := ⟨i-1, by omega⟩
        simp only [U, V, tick_eq] at h1 h3
        have b1 := c01 (k+1); have b2 := c01 k; have b3 := c01 i
        have e : (j:Int) = q * ((k+1:Nat):Int) + ((i+1:Nat):Int) := by omega
        have e' : q * (j:Int) = q * (q * ((k+1:Nat):Int)) + q * ((i+1:Nat):Int) := by rw [e, Int.mul_add]
        have g1 : 1 * ((k+1:Nat):Int) ≤ q * ((k+1:Nat):Int) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
        have g2 : 2 * (q * ((k+1:Nat):Int)) ≤ q * (q * ((k+1:Nat):Int)) := Int.mul_le_mul_of_nonneg_right hq (by omega)
        omega
end Speed
#print axioms Speed.fresh
#print axioms Speed.forget
#print axioms Speed.sharp
#print axioms Speed.cone
