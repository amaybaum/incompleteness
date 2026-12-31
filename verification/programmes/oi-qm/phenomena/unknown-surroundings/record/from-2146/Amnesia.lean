import Reader
import Waste
/-! V3.  What the endless reader still has of its past: nothing but the arrival time of the next bit.  Core Lean; field from Reader/Endless (U2). -/
namespace Amnesia
open Word Endless Classical

variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a : Nat → Bool)
/-- the word from bit J on -/
def rest (a : Nat → Bool) (J : Nat) : Nat → Bool := fun i => a (J+i)
/-- half the tick at which bit J is read: p + qJ + (ones before J) -/
def E (p q : Int) (a : Nat → Bool) (J : Nat) : Int := tick p q J + cnt a J

theorem tick_shift (p q e : Int) (J : Nat) : ∀ i, tick p q (J+i) = tick (tick p q J + e) q i - e
  | 0 => by simp [tick]
  | i+1 => by rw [← Nat.add_assoc]; simp only [tick]; rw [tick_shift p q e J i]; omega
theorem cnt_shift (a : Nat → Bool) (J : Nat) : ∀ i, cnt a (J+i) = cnt a J + cnt (rest a J) i
  | 0 => by simp [cnt]
  | i+1 => by rw [← Nat.add_assoc]; simp only [cnt]; rw [cnt_shift a J i]; unfold bi rest; omega
theorem bi_shift (a : Nat → Bool) (J i : Nat) : bi a (J+i) = bi (rest a J) i := rfl
theorem Ut (J j k) : U p q a (J+j) (J+k) = U (E p q a J) q (rest a J) j k := by
  unfold U E; rw [tick_shift p q (cnt a J), cnt_shift]; omega
theorem Vt (J j k) : V p q a a (J+k) (J+j) = V (E p q a J) q (rest a J) (rest a J) k j := by
  unfold V E; rw [tick_shift p q (cnt a J), cnt_shift a J k, cnt_shift a J j, show J+k+1 = J+(k+1) by omega, cnt_shift a J (k+1)]; omega

include hq in
/-- an echo or an old crossing leaves every window: bits before J are gone from |z| ≤ R at slice 2E + 3R - 1 -/
theorem old {J j k : Nat} {R u v : Int} (kJ : k < J) (kj : k < j) (h1 : U p q a j k - q + 1 ≤ u) (h2 : v ≤ V p q a a k j)
    (r1 : v - u ≤ R) (r2 : u - v ≤ R) (n : 2 * E p q a J + 3 * R - 1 ≤ u + v) : False := by
  have e1 := rel2 hq (p := p) (a := a) (c := a) k j
  have e2 := rel2 hq (p := p) (a := a) (c := a) (k+1) j
  have e3 := rel2 hq (p := p) (a := a) (c := a) k J
  have := bi01 a k
  simp only [U, V, E, cnt, tick] at *
  omega

include hq in
theorem S_late (J : Nat) {R u v : Int} (r0 : 0 ≤ R) (r1 : v - u ≤ R) (r2 : u - v ≤ R) (n : 2 * E p q a J + 3 * R - 1 ≤ u + v) :
    S p q a a u v ↔ S (E p q a J) q (rest a J) (rest a J) u v := by
  constructor
  · rintro (⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩)
    · by_cases kJ : k < J
      · exfalso
        by_cases kj : k < j
        · exact old hq a kJ kj (by omega) (h2 kj) r1 r2 n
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
      · exact (old hq a kJ hk h1 (by omega) r1 r2 n).elim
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
          refine old hq a (J := J) (j := J+j) (k := i) (by omega) (by omega) ?_ (by omega) r1 r2 n
          have : cnt a i ≤ cnt a (J+0) := (cnt_le a (by omega)).1
          simp only [U] at *; omega
      · rw [Vt]; exact h2 (by omega)
    · exact .inr ⟨J+j, J+k, hc, by omega, by rw [Vt]; exact hv, by rw [Ut]; exact h1, by rw [Ut]; exact h2⟩

/-- the reader's world for the word a, first arrival p -/
noncomputable abbrev World (p q : Int) (a : Nat → Bool) : Nat → Int → Int → Int → Bool := Eternal.M (st0 p q a) (st1 p q a)

include hq hp in
/-- **Fresh start.**  From slice 2E + 3R - 1 on (R ≥ 1) the window |z| ≤ R, all columns, is exactly the window of a device that never saw the bits before J:
its word is the rest, its first arrival is 2E. -/
theorem fresh (J : Nat) {R : Int} (r0 : 1 ≤ R) {n : Nat} (hn : 2 * E p q a J + 3 * R - 1 ≤ n) (x y : Int) {z : Int} (r1 : z ≤ R) (r2 : -R ≤ z) :
    World p q a n x y z = World (E p q a J) q (rest a J) n x y z := by
  have E1 : 1 ≤ E p q a J := by
    have := rel2 hq (p := p) (a := a) (c := a) 0 J; simp only [E, cnt, tick] at *; omega
  have A := (Reader.run_eq hq hp a n).1
  have B := (Reader.run_eq hq E1 (rest a J) n).1
  have l : decide (la p q a a n z) = decide (la (E p q a J) q (rest a J) (rest a J) n z) := by
    refine decide_eq_decide.2 (and_congr_right fun e => S_late hq a J (R := R) (by omega) (by omega) (by omega) (by omega))
  have c : decide (Con p q a n) = decide (Con (E p q a J) q (rest a J) n) := by
    refine decide_eq_decide.2 ⟨fun ⟨j, h1, h2⟩ => ?_, fun ⟨j, h1, h2⟩ => ⟨J+j, h1, by rw [Ut]; exact h2⟩⟩
    by_cases h : j < J
    · have e3 := rel2 hq (p := p) (a := a) (c := a) j J
      simp only [U, E] at *; omega
    · obtain ⟨j, rfl⟩ : ∃ i, j = J+i := ⟨j-J, by omega⟩
      exact ⟨j, h1, by rw [← Ut]; exact h2⟩
  unfold World Eternal.M
  rw [show (Eternal.run _ _ n).2 = _ from A.2, show (Eternal.run _ _ n).2 = _ from B.2, show (Eternal.run _ _ n).1 z = _ from A.1 z, show (Eternal.run _ _ n).1 z = _ from B.1 z, l, c]

include hq hp in
/-- **Permanent incompleteness of this device.**  Two pasts (J bits a, J' bits a') with a common rest and with qJ + ones = qJ' + ones' :
every window shows the same for ever after, contact cell included.  In particular two pasts of equal length and equal number of ones. -/
theorem amnesia (a' : Nat → Bool) (J J' : Nat) (same : ∀ i, a (J+i) = a' (J'+i)) (clock : E p q a J = E p q a' J') {R : Int} (r0 : 1 ≤ R)
    {n : Nat} (hn : 2 * E p q a J + 3 * R - 1 ≤ n) (x y : Int) {z : Int} (r1 : z ≤ R) (r2 : -R ≤ z) :
    World p q a n x y z = World p q a' n x y z := by
  rw [fresh hq hp a J r0 hn x y r1 r2, fresh hq hp a' J' r0 (clock ▸ hn) x y r1 r2, clock, show rest a J = rest a' J' from funext same]

/-! ### The upper archive -/
include hq in
theorem upper {n : Nat} {z : Int} (hz : 1 ≤ z) : la p q a a n z ↔ ∃ j, a j = true ∧ (n:Int) - z = 2 * E p q a j := by
  constructor
  · rintro ⟨e, ⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩⟩
    · by_cases kj : k < j
      · exfalso
        have := h2 kj
        have e1 := rel2 hq (p := p) (a := a) (c := a) k j
        have e2 := rel2 hq (p := p) (a := a) (c := a) (k+1) j
        have := bi01 a k
        simp only [U, V, cnt, tick] at *; omega
      · have : k = j := by omega
        subst this
        exact ⟨k, (bi_iff a k).2 ha, by simp only [U, E] at *; omega⟩
    · exfalso
      have e1 := rel2 hq (p := p) (a := a) (c := a) k j
      have e2 := rel2 hq (p := p) (a := a) (c := a) (k+1) j
      have := bi01 a k
      simp only [U, V, cnt, tick] at *; omega
  · rintro ⟨j, ha, h⟩
    refine ⟨by omega, ?_⟩
    rw [show ((n:Int)-z)/2 = U p q a j j by simp only [U, E] at *; omega]
    exact up hq (Reader.refl a) ((bi_iff _ _).1 ha) (by simp only [U, E] at *; omega)

/-- what crosses the plane above the device -/
noncomputable def record (p q : Int) (a : Nat → Bool) (x y τ : Int) : Bool :=
  if x = 0 ∧ y = 0 then decide (τ = 2)
  else if x = 0 ∧ y = 2 then decide (2 ≤ τ ∧ τ % 4 = 2)
  else if x = 1 ∧ y = 1 then decide (0 ≤ τ ∧ τ % 4 = 0)
  else if x = 2 ∧ y = 2 then decide (∃ j, a j = true ∧ τ = 2 * E p q a j)
  else false
include hq hp in
/-- **Everything read is above, readable, and runs away at one cell per tick**: for z ≥ 1 the world is the record at time n - z. -/
theorem archive (n : Nat) (x y : Int) {z : Int} (hz : 1 ≤ z) : World p q a n x y z = record p q a x y (n - z) := by
  have A := (Reader.run_eq hq hp a n).1
  unfold World Eternal.M record
  rw [show (Eternal.run _ _ n).1 z = _ from A.1 z, decide_eq_decide.2 (upper hq a hz), decide_eq_false (show ¬ z = 0 by omega)]
  repeat' split
  all_goals first | rfl | simp <;> omega | (refine decide_eq_decide.2 ?_; simp only [Eternal.Q, Eternal.P]; omega) | (refine decide_eq_false ?_; simp only [Eternal.B]; omega)

include hq hp in
/-- the record is free in the sense of U5: his `never_returns` applies to this device, whatever happens below afterwards -/
theorem record_free : Waste.Free (record p q a) := by
  intro x y τ
  -- choose a height z ≥ 2 with n - z = τ
  have key : ∀ (n : Nat) (z : Int), 2 ≤ z → (n:Int) - z = τ → Copies.LawAt (World p q a) n x y z := fun n z _ _ =>
    (Copies.law_iff _ _ _ _ _).1 (Eternal.eternal_reader (st0 p q a) (st1 p q a) n x y z)
  have L := key ((τ+2).toNat + 2) ((τ+2).toNat + 2 - τ) (by omega) (by omega)
  generalize hn : (τ+2).toNat + 2 = n at L
  generalize hz : ((τ+2).toNat:Int) + 2 - τ = z at L
  unfold Copies.LawAt Copies.kk at L; dsimp only at L
  have h2 : 2 ≤ z := by omega
  have hh : (n:Int) - z = τ := by omega
  rw [archive hq hp a (n+2) x y (by omega), archive hq hp a n x y (by omega), archive hq hp a (n+1) _ _ (by omega), archive hq hp a (n+1) _ _ (by omega),
    archive hq hp a (n+1) _ _ (by omega), archive hq hp a (n+1) _ _ (by omega), archive hq hp a (n+1) _ _ (by omega), archive hq hp a (n+1) _ _ (by omega),
    show ((n+2:Nat):Int) - z = τ+2 by omega, show ((n+1:Nat):Int) - z = τ+1 by omega, show ((n+1:Nat):Int) - (z-1) = τ+2 by omega, show ((n+1:Nat):Int) - (z+1) = τ by omega, hh] at L
  refine L.trans ?_; unfold Waste.tog; congr 1
end Amnesia
/-! ### Light cones: when is something out of reach for good? -/
namespace Amnesia
open Waste
/-- The rule holds outside the slab |z| ≤ L.  Inside anything may happen. -/
def Outside (D : Field) (L T : Int) : Prop := ∀ t x y z, T ≤ t → (L < z ∨ z < -L) → Law (raw D) t x y z
/-- **Out of reach.**  X, X' : two worlds left to themselves (two pasts).  Y, Y' : the same two worlds in which from tick T on something acts in the slab |z| ≤ L:
any machine, errors included, as long as what it does at tick t is the same whenever all it has met in |z| ≤ L+1 since T is the same (`act`).
If the two free worlds differ only ahead of the light cone, |z| > L + (t - T) + 2, then the machine never meets a difference: nothing it can do brings the past back. -/
theorem out_of_reach {X X' Y Y' : Field} {L T : Int} (rX : Outside X L T) (rX' : Outside X' L T) (rY : Outside Y L T) (rY' : Outside Y' L T)
    (s : ∀ x y z, (L < z ∨ z < -L) → Y T x y z = X T x y z ∧ Y' T x y z = X' T x y z ∧ Y (T+1) x y z = X (T+1) x y z ∧ Y' (T+1) x y z = X' (T+1) x y z)
    (ahead : ∀ (n : Nat) x y z, z ≤ L+n+2 → -(L+n+2) ≤ z → X (T+n) x y z = X' (T+n) x y z)
    (act : ∀ n : Nat, (∀ m : Nat, m < n → ∀ x y z, z ≤ L+1 → -(L+1) ≤ z → Y (T+m) x y z = Y' (T+m) x y z) → ∀ x y z, z ≤ L → -L ≤ z → Y (T+n) x y z = Y' (T+n) x y z) :
    ∀ (n : Nat) x y z, z ≤ L+n+2 → -(L+n+2) ≤ z → Y (T+n) x y z = Y' (T+n) x y z := by
  -- beyond the influence cone both machines leave the free world untouched
  have cone : ∀ {X Y : Field}, Outside X L T → Outside Y L T → (∀ x y z, (L < z ∨ z < -L) → Y T x y z = X T x y z ∧ Y (T+1) x y z = X (T+1) x y z) →
      ∀ n : Nat, (∀ x y z, (L+n < z ∨ z < -(L+n)) → Y (T+n) x y z = X (T+n) x y z) ∧ (∀ x y z, (L+n < z ∨ z < -(L+n)) → Y (T+n+1) x y z = X (T+n+1) x y z) := by
    intro X Y rX rY s n; induction n with
    | zero => exact ⟨fun x y z h => by simpa using (s x y z (by omega)).1, fun x y z h => by simpa using (s x y z (by omega)).2⟩
    | succ n ih =>
      rw [show T + ((n+1:Nat):Int) = T+n+1 by omega]
      refine ⟨fun x y z h => ih.2 x y z (by omega), fun x y z h => ?_⟩
      have a := (law_iff _ _ _ _ _).1 (rX (T+n) x y z (by omega) (by omega))
      have b := (law_iff _ _ _ _ _).1 (rY (T+n) x y z (by omega) (by omega))
      unfold Wrong sides at a b
      rw [show T + (n:Int) + 1 + 1 = T + n + 2 by omega, a, b, ih.1 x y z (by omega), ih.2 x y (z-1) (by omega), ih.2 x y (z+1) (by omega), ih.2 (x-1) y z (by omega),
        ih.2 (x+1) y z (by omega), ih.2 x (y-1) z (by omega), ih.2 x (y+1) z (by omega)]
  have c1 := cone rX rY fun x y z h => ⟨(s x y z h).1, (s x y z h).2.2.1⟩
  have c2 := cone rX' rY' fun x y z h => ⟨(s x y z h).2.1, (s x y z h).2.2.2⟩
  have far : ∀ (n : Nat) x y z, (L+n < z ∨ z < -(L+n)) → z ≤ L+n+2 → -(L+n+2) ≤ z → Y (T+n) x y z = Y' (T+n) x y z := fun n x y z h h1 h2 => by
    rw [(c1 n).1 x y z h, (c2 n).1 x y z h, ahead n x y z h1 h2]
  intro n; induction n using Nat.strongRecOn with
  | _ n ih =>
    intro x y z h1 h2
    by_cases h : L+n < z ∨ z < -(L+n)
    · exact far n x y z h h1 h2
    by_cases i : z ≤ L ∧ -L ≤ z
    · exact act n (fun m hm x y z a b => ih m hm x y z (by omega) (by omega)) x y z i.1 i.2
    match n, ih, h, h1, h2 with
    | 0, _, h, _, _ => omega
    | 1, _, h, h1, h2 =>
      have w := s x y z (by omega)
      have v := ahead 1 x y z h1 h2
      exact (w.2.2.1.trans v).trans w.2.2.2.symm
    | n+2, ih, h, h1, h2 =>
      have a := (law_iff _ _ _ _ _).1 (rY (T+n) x y z (by omega) (by omega))
      have b := (law_iff _ _ _ _ _).1 (rY' (T+n) x y z (by omega) (by omega))
      unfold Wrong sides at a b
      have k := fun x y z h1 h2 => ih (n+1) (by omega) x y z h1 h2
      rw [show T + ((n+1:Nat):Int) = T+n+1 by omega] at k
      rw [show T + ((n+2:Nat):Int) = T+n+2 by omega, a, b, ih n (by omega) x y z (by omega) (by omega), k x y (z-1) (by omega) (by omega), k x y (z+1) (by omega) (by omega),
        k (x-1) y z (by omega) (by omega), k (x+1) y z (by omega) (by omega), k x (y-1) z (by omega) (by omega), k x (y+1) z (by omega) (by omega)]
/-! The reader with a word that ends (or pauses for good) after J bits -/
section instance_
open Word Endless Classical
variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a : Nat → Bool)
include hq in
theorem gone (J : Nat) (z0 : ∀ j, J ≤ j → a j = false) {n : Nat} {z : Int} (h : z + 2 * E p q a J + 3 ≤ n) (h' : -z + 2 * E p q a J + 3 ≤ n) : ¬ la p q a a n z := by
  have b0 : ∀ j, J ≤ j → bi a j = 0 := fun j h => by unfold bi; rw [z0 j h]; rfl
  have c0 : ∀ i, cnt a (J+i) = cnt a J := fun i => by
    induction i with
    | zero => rfl
    | succ i ih => rw [← Nat.add_assoc]; simp only [cnt]; rw [ih, b0 _ (by omega)]; omega
  have cj : ∀ j, cnt a j ≤ cnt a J := fun j => by
    by_cases h : J ≤ j
    · obtain ⟨i, rfl⟩ : ∃ i, j = J+i := ⟨j-J, by omega⟩
      rw [c0]; exact Int.le_refl _
    · exact (cnt_le a (by omega)).1
  have lt : ∀ j, bi a j = 1 → j < J := fun j h => by false_or_by_contra; have := b0 j (by omega); omega
  rintro ⟨e, ⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩⟩
  · have e3 := rel2 hq (p := p) (a := a) (c := a) j J
    have := lt j ha; have := (cnt_le a hk).1
    simp only [U, E] at *; omega
  · have e3 := rel2 hq (p := p) (a := a) (c := a) k J
    have := lt k hc; have := cj j; have := bi01 a k
    simp only [V, E, cnt] at *; omega
/-- the reader as a field with integer time -/
noncomputable def F (p q : Int) (a : Nat → Bool) : Field := fun t x y z => World p q a t.toNat x y z
theorem F_rule (L T : Int) (h : 0 ≤ T) : Outside (F p q a) L T := by
  intro t x y z ht _
  refine (law_iff _ _ _ _ _).2 ?_
  have k := (Copies.law_iff _ _ _ _ _).1 (Eternal.eternal_reader (st0 p q a) (st1 p q a) t.toNat x y z)
  unfold Copies.LawAt Copies.kk at k; dsimp only at k
  unfold Wrong sides F
  rw [show (t+2).toNat = t.toNat+2 by omega, show (t+1).toNat = t.toNat+1 by omega]
  refine k.trans ?_; unfold tog; congr 1
include hq hp in
/-- **What this device has read is out of reach for good.**  Two pasts of J bits each (or J, J'), nothing after them.  From slice T ≥ 2E + 2E' + L + 5 on, whatever
is done in the slab |z| ≤ L (new machines, errors, other uses; the same for both pasts), nothing in the slab ever depends on which past it was. -/
theorem reader_out_of_reach (a' : Nat → Bool) (J J' : Nat) (z0 : ∀ j, J ≤ j → a j = false) (z0' : ∀ j, J' ≤ j → a' j = false) {L T : Int} (l0 : 0 ≤ L)
    (hT : 2 * E p q a J + 2 * E p q a' J' + L + 5 ≤ T) {Y Y' : Field} (rY : Outside Y L T) (rY' : Outside Y' L T)
    (s : ∀ x y z, (L < z ∨ z < -L) → Y T x y z = F p q a T x y z ∧ Y' T x y z = F p q a' T x y z ∧ Y (T+1) x y z = F p q a (T+1) x y z ∧ Y' (T+1) x y z = F p q a' (T+1) x y z)
    (act : ∀ n : Nat, (∀ m : Nat, m < n → ∀ x y z, z ≤ L+1 → -(L+1) ≤ z → Y (T+m) x y z = Y' (T+m) x y z) → ∀ x y z, z ≤ L → -L ≤ z → Y (T+n) x y z = Y' (T+n) x y z) :
    ∀ (n : Nat) x y z, z ≤ L → -L ≤ z → Y (T+n) x y z = Y' (T+n) x y z := by
  have E1 : ∀ (a : Nat → Bool) J, 1 ≤ E p q a J := fun a J => by
    have := rel2 hq (p := p) (a := a) (c := a) 0 J; simp only [E, cnt, tick] at *; omega
  have e := E1 a J; have e' := E1 a' J'
  refine fun n x y z h1 h2 => out_of_reach (F_rule a L T (by omega)) (F_rule a' L T (by omega)) rY rY' s ?_ act n x y z (by omega) (by omega)
  intro n x y z h1 h2
  have key : ∀ (b : Nat → Bool) K, (∀ j, K ≤ j → b j = false) → 1 ≤ E p q b K → 2 * E p q b K + L + 5 ≤ T →
      (Eternal.run (st0 p q b) (st1 p q b) (T+n).toNat).1 z = false ∧ (Eternal.run (st0 p q b) (st1 p q b) (T+n).toNat).2 = false := by
    intro b K zb e hT
    have A := (Reader.run_eq hq hp b (T+n).toNat).1
    refine ⟨(A.1 z).trans (decide_eq_false (gone hq b K zb (by omega) (by omega))), A.2.trans (decide_eq_false ?_)⟩
    rintro ⟨j, k1, k2⟩
    have j1 : j < K := by
      false_or_by_contra; have := zb j (by omega); unfold bi at k1; rw [this] at k1; exact absurd k1 (by decide)
    have e3 := rel2 hq (p := p) (a := b) (c := b) j K
    simp only [U, E] at *; omega
  have A := key a J z0 e (by omega)
  have B := key a' J' z0' e' (by omega)
  unfold F World Eternal.M
  rw [A.1, A.2, B.1, B.2]
end instance_
/-- **No clock on board at full speed.**  Something that moves along z with its waste, one cell per tick, never changes in its own frame. -/
theorem frozen (S : Int → Int → Int → Bool) (t x y z n : Int) : train S (t+n) x y (z+n) = train S t x y z := by
  unfold train; congr 1; omega
end Amnesia
#print axioms Amnesia.out_of_reach
#print axioms Amnesia.reader_out_of_reach
#print axioms Amnesia.fresh
#print axioms Amnesia.amnesia
#print axioms Amnesia.archive
#print axioms Amnesia.record_free
