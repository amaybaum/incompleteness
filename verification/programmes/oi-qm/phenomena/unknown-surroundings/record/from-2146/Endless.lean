import GateRod
import Cover4
/-! Repeated AND for endless words, without isolation hypothesis. -/
namespace Endless
open Word Classical

/-- lane content at slice n, height z (signals going up) -/
def la (p q : Int) (a c : Nat → Bool) (n : Nat) (z : Int) : Prop := ((n:Int)+z) % 2 = 0 ∧ S p q a c (((n:Int)-z)/2) (((n:Int)+z)/2)
/-- the contact cell -/
def Con (p q : Int) (c : Nat → Bool) (n : Nat) : Prop := ∃ j, bi c j = 1 ∧ (n:Int) = 2 * U p q c j j + 1

section
variable {p q : Int} {a c : Nat → Bool} (hq : 2 ≤ q) (hca : ∀ k, bi c k ≤ bi a k)
include hq hca

theorem up {j : Nat} {v : Int} (ha : bi a j = 1) (hv : U p q c j j ≤ v) : S p q a c (U p q c j j) v := by
  refine .inl ⟨j, j, ha, by omega, rfl, fun i e => ?_, fun h => by omega⟩
  subst e
  have := Vs (p := p) (q := q) (a := a) (c := c) i (i+1); have := bi01 c i; have := bi01 a (i+1); have := bi01 a i
  simp only [U, V, cnt, tick] at *; omega

theorem diag (w : Int) : S p q a c w w ↔ ∃ j, (bi a j = 1 ∧ w = U p q c j j) ∨ (bi c j = 1 ∧ w = U p q c j j + 1) := by
  constructor
  · rintro (⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩)
    · by_cases kj : k < j
      · exfalso
        have h2 := h2 kj
        have := rel2 hq (p := p) (a := a) (c := c) (k+1) j
        have := bi01 a k; have := bi01 c k
        simp only [U, V, cnt, tick] at *; omega
      · have : k = j := by omega
        subst this; exact ⟨k, .inl ⟨ha, hu⟩⟩
    · refine ⟨k, .inr ⟨hc, ?_⟩⟩
      have := rel2 hq (p := p) (a := a) (c := c) (k+1) j
      have := bi01 a k; have := bi01 c k
      simp only [U, V, cnt, tick] at *; omega
  · rintro ⟨j, ⟨ha, hu⟩ | ⟨hc, hu⟩⟩
    · subst hu; exact up hq hca ha (by omega)
    · refine .inr ⟨j+1, j, hc, by omega, ?_, ?_, ?_⟩ <;> (have := bi01 c j; simp only [U, V, cnt, tick] at *; omega)

omit hca in
theorem inj {i j : Nat} {d : Int} (h : U p q c i i = U p q c j j + d) (hd : 0 ≤ d ∧ d ≤ 1) : i = j ∧ d = 0 := by
  have := rel2 hq (p := p) (a := c) (c := c) i j
  simp only [U] at h; omega

theorem la_step (n : Nat) (z : Int) (f : Bool) (hf : f = decide (Con p q c (n+1))) :
    xor (decide (la p q a c n z)) (decide ((decide (la p q a c (n+1) (z-1))).toNat + (decide (la p q a c (n+1) (z+1))).toNat >
      (decide (z = 0) && f).toNat)) = decide (la p q a c (n+2) z) := by
  by_cases e : ((n:Int)+z) % 2 = 0
  · have L := lane_all (p := p) hca hq (((n:Int)-z)/2) (((n:Int)+z)/2)
    have r0 : la p q a c n z ↔ S p q a c (((n:Int)-z)/2) (((n:Int)+z)/2) := by simp [la, e]
    have r1 : la p q a c (n+1) (z-1) ↔ S p q a c (((n:Int)-z)/2+1) (((n:Int)+z)/2) := by
      unfold la
      rw [show (((n+1:Nat):Int)-(z-1))/2 = ((n:Int)-z)/2+1 by omega, show (((n+1:Nat):Int)+(z-1))/2 = ((n:Int)+z)/2 by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have r2 : la p q a c (n+1) (z+1) ↔ S p q a c (((n:Int)-z)/2) (((n:Int)+z)/2+1) := by
      unfold la
      rw [show (((n+1:Nat):Int)-(z+1))/2 = ((n:Int)-z)/2 by omega, show (((n+1:Nat):Int)+(z+1))/2 = ((n:Int)+z)/2+1 by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have r3 : la p q a c (n+2) z ↔ S p q a c (((n:Int)-z)/2+1) (((n:Int)+z)/2+1) := by
      unfold la
      rw [show (((n+2:Nat):Int)-z)/2 = ((n:Int)-z)/2+1 by omega, show (((n+2:Nat):Int)+z)/2 = ((n:Int)+z)/2+1 by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have rf : (((n:Int)-z)/2 = ((n:Int)+z)/2 ∧ Fire p q c (((n:Int)-z)/2)) ↔ (z = 0 ∧ f = true) := by
      rw [hf, decide_eq_true_iff]
      constructor
      · rintro ⟨h, j, h1, h2⟩; exact ⟨by omega, j, h1, by omega⟩
      · rintro ⟨h, j, h1, h2⟩; exact ⟨by omega, j, h1, by omega⟩
    rw [rf] at L
    rw [← r0, ← r1, ← r2, ← r3] at L
    clear r0 r1 r2 r3 rf hf
    rw [Bool.eq_iff_iff, decide_eq_true_iff (p := la p q a c (n+2) z), L]
    generalize la p q a c n z = P0 at *
    generalize la p q a c (n+1) (z-1) = P1 at *
    generalize la p q a c (n+1) (z+1) = P2 at *
    by_cases h0 : P0 <;> by_cases h1 : P1 <;> by_cases h2 : P2 <;> by_cases hz : z = 0 <;> cases f <;> simp [h0, h1, h2, hz]
  · have r0 : ¬ la p q a c n z := fun h => e h.1
    have r1 : ¬ la p q a c (n+1) (z-1) := fun h => by have := h.1; omega
    have r2 : ¬ la p q a c (n+1) (z+1) := fun h => by have := h.1; omega
    have r3 : ¬ la p q a c (n+2) z := fun h => by have := h.1; omega
    simp [r0, r1, r2, r3]
end

section
variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a b : Nat → Bool)
/-- the answers -/
def an (a b : Nat → Bool) (j : Nat) : Bool := a j && b j
theorem ca (k) : bi (an a b) k ≤ bi a k := by unfold bi an; cases a k <;> cases b k <;> decide
theorem cb (k) : bi (an a b) k ≤ bi b k := by unfold bi an; cases a k <;> cases b k <;> decide
theorem cab (k) (h : bi a k = 1) (h' : bi b k = 1) : bi (an a b) k = 1 := by revert h h'; unfold bi an; cases a k <;> cases b k <;> decide

include hq in
theorem con_step (n : Nat) : xor (decide (Con p q (an a b) n)) (decide ((n+1) % 2 = 0) &&
    (decide (la p q a (an a b) (n+1) 0) && decide (la p q b (an a b) (n+1) (-0)))) = decide (Con p q (an a b) (n+2)) := by
  by_cases e : (n+1) % 2 = 0
  · generalize hw : ((n:Int)+1)/2 = w
    have ha : la p q a (an a b) (n+1) 0 ↔ S p q a (an a b) w w := by
      unfold la; rw [show (((n+1:Nat):Int)-0)/2 = w by omega, show (((n+1:Nat):Int)+0)/2 = w by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have hb : la p q b (an a b) (n+1) (-0) ↔ S p q b (an a b) w w := by
      unfold la; rw [show (((n+1:Nat):Int)- -0)/2 = w by omega, show (((n+1:Nat):Int)+ -0)/2 = w by omega]
      exact ⟨fun h => h.2, fun h => ⟨by omega, h⟩⟩
    have h0 : Con p q (an a b) n ↔ ∃ j, bi (an a b) j = 1 ∧ w = U p q (an a b) j j + 1 :=
      ⟨fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩, fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩⟩
    have h2 : Con p q (an a b) (n+2) ↔ ∃ j, bi (an a b) j = 1 ∧ w = U p q (an a b) j j :=
      ⟨fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩, fun ⟨j, x, y⟩ => ⟨j, x, by omega⟩⟩
    have ex : ¬ (Con p q (an a b) n ∧ Con p q (an a b) (n+2)) := by
      rw [h0, h2]; rintro ⟨⟨j, x, y⟩, i, x', y'⟩
      have := inj hq (y'.symm.trans y) (by omega); omega
    have both : (la p q a (an a b) (n+1) 0 ∧ la p q b (an a b) (n+1) (-0)) ↔ (Con p q (an a b) n ∨ Con p q (an a b) (n+2)) := by
      rw [ha, hb, h0, h2, diag hq (ca a b), diag hq (cb a b)]
      constructor
      · rintro ⟨⟨i, ⟨x, y⟩ | ⟨x, y⟩⟩, j, ⟨x', y'⟩ | ⟨x', y'⟩⟩
        · have := (inj hq (p := p) (c := an a b) (i := i) (j := j) (d := 0) (by omega) (by omega)).1
          subst this; exact .inr ⟨i, cab a b i x x', y⟩
        · exact .inl ⟨j, x', y'⟩
        · exact .inl ⟨i, x, y⟩
        · exact .inl ⟨i, x, y⟩
      · rintro (⟨j, x, y⟩ | ⟨j, x, y⟩)
        · exact ⟨⟨j, .inr ⟨x, y⟩⟩, j, .inr ⟨x, y⟩⟩
        · have := ca a b j; have := cb a b j; have := bi01 a j; have := bi01 b j
          exact ⟨⟨j, .inl ⟨by omega, y⟩⟩, j, .inl ⟨by omega, y⟩⟩
    have both' : (decide (la p q a (an a b) (n+1) 0) && decide (la p q b (an a b) (n+1) (-0))) = (decide (Con p q (an a b) n) || decide (Con p q (an a b) (n+2))) := by
      rw [Bool.eq_iff_iff]; simpa using both
    rw [both']
    by_cases x : Con p q (an a b) n <;> by_cases y : Con p q (an a b) (n+2)
    · exact absurd ⟨x, y⟩ ex
    · simp [x, y, e]
    · simp [x, y, e]
    · simp [x, y]
  · have h0 : ¬ Con p q (an a b) n := by rintro ⟨j, x, y⟩; omega
    have h2 : ¬ Con p q (an a b) (n+2) := by rintro ⟨j, x, y⟩; omega
    simp [h0, h2, e]

/-- start slices of a lane: signal j stands 2(p+jq) cells before the contact height -/
noncomputable def st0 (p q : Int) (a : Nat → Bool) (z : Int) : Bool := decide (∃ j : Nat, a j = true ∧ z = -(2 * tick p q j))
noncomputable def st1 (p q : Int) (a : Nat → Bool) (z : Int) : Bool := decide (∃ j : Nat, a j = true ∧ z = 1 - 2 * tick p q j)

include hq hp in
theorem start_la (c : Nat → Bool) (hca : ∀ k, bi c k ≤ bi a k) (n : Nat) (hn : n ≤ 1) (z : Int) :
    la p q a c n z ↔ ∃ j : Nat, a j = true ∧ z = n - 2 * tick p q j := by
  have pos : ∀ j, 1 ≤ tick p q j ∧ 0 ≤ cnt c j := fun j => by
    have := rel2 hq (p := p) (a := a) (c := c) 0 j; simp only [cnt, tick] at this; omega
  constructor
  · rintro ⟨e, ⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩⟩
    · cases k with
      | zero => exact ⟨j, (bi_iff a j).2 ha, by simp only [U, cnt] at hu; omega⟩
      | succ i =>
        exfalso
        have := h1 i rfl
        have := pos i; have := pos j; have := pos (i+1); have := rel2 hq (p := p) (a := a) (c := c) (i+1) j
        simp only [U, V] at *; omega
    · exfalso
      have := pos k; have := pos j; have := rel2 hq (p := p) (a := a) (c := c) (k+1) j
      have := bi01 a k; have := bi01 c k
      simp only [U, V, cnt, tick] at *; omega
  · rintro ⟨j, ha, hz⟩
    refine ⟨by omega, .inl ⟨j, 0, (bi_iff a j).1 ha, by omega, by simp only [U, cnt]; omega, fun i e => by omega, fun h => ?_⟩⟩
    have := pos 0; have := pos j; have := rel2 hq (p := p) (a := a) (c := c) 1 j; have := bi01 a 0
    simp only [V, cnt, tick] at *; omega

/-- the lanes of the gate for the words a, b -/
noncomputable abbrev R (p q : Int) (a b : Nat → Bool) (n : Nat) : Gate.St :=
  Gate.run (st0 p q a) (st1 p q a) (fun z => st0 p q b (-z)) (fun z => st1 p q b (-z)) n

include hq hp in
theorem run_eq (n : Nat) : ((∀ z, (R p q a b n).a z = decide (la p q a (an a b) n z)) ∧ (∀ z, (R p q a b n).b z = decide (la p q b (an a b) n (-z))) ∧
    (R p q a b n).f = decide (Con p q (an a b) n)) ∧
    ((∀ z, (R p q a b (n+1)).a z = decide (la p q a (an a b) (n+1) z)) ∧ (∀ z, (R p q a b (n+1)).b z = decide (la p q b (an a b) (n+1) (-z))) ∧
    (R p q a b (n+1)).f = decide (Con p q (an a b) (n+1))) := by
  induction n with
  | zero =>
    have nc : ∀ m : Nat, m ≤ 1 → ¬ Con p q (an a b) m := by
      rintro m hm ⟨j, x, y⟩
      have := rel2 hq (p := p) (a := a) (c := an a b) 0 j
      simp only [U, cnt, tick] at *; omega
    refine ⟨⟨fun z => ?_, fun z => ?_, ?_⟩, ⟨fun z => ?_, fun z => ?_, ?_⟩⟩
    · exact decide_eq_decide.2 (by rw [start_la hq hp a _ (ca a b) 0 (by omega)]; simp)
    · exact decide_eq_decide.2 (by rw [start_la hq hp b _ (cb a b) 0 (by omega)]; simp)
    · simp [Gate.run, nc 0 (by omega)]
    · exact decide_eq_decide.2 (by rw [start_la hq hp a _ (ca a b) 1 (by omega)]; simp)
    · exact decide_eq_decide.2 (by rw [start_la hq hp b _ (cb a b) 1 (by omega)]; simp)
    · simp [Gate.run, nc 1 (by omega)]
  | succ n ih =>
    obtain ⟨⟨A0, B0, F0⟩, A1, B1, F1⟩ := ih
    refine ⟨⟨A1, B1, F1⟩, fun z => ?_, fun z => ?_, ?_⟩
    · rw [show n+1+1 = n+2 from rfl, R, Gate.a_step, A0, A1, A1]
      exact la_step hq (ca a b) n z _ F1
    · rw [show n+1+1 = n+2 from rfl, R, Gate.b_step, B0, B1, B1, ← la_step hq (cb a b) n (-z) _ F1, show -(z-1) = -z+1 by omega, show -(z+1) = -z-1 by omega,
        show decide (-z = 0) = decide (z = 0) from decide_eq_decide.2 (by omega), Nat.add_comm (decide (la p q b (an a b) (n+1) (-z-1))).toNat]
    · rw [show n+1+1 = n+2 from rfl, R, Gate.f_step, F0, A1, B1]
      exact con_step hq a b n

include hq hp in
theorem shield : Gate.Shield (st0 p q a) (st1 p q a) (fun z => st0 p q b (-z)) (fun z => st1 p q b (-z)) := by
  intro n hf z hz
  obtain ⟨A, B, F⟩ := (run_eq hq hp a b n).1
  rw [show (Gate.run _ _ _ _ n).f = _ from F, decide_eq_true_iff] at hf
  obtain ⟨j, h1, h2⟩ := hf
  have := ca a b j; have := cb a b j; have := bi01 a j; have := bi01 b j
  rcases hz with rfl | rfl
  · have : la p q a (an a b) n 1 := ⟨by omega, by
      rw [show ((n:Int)-1)/2 = U p q (an a b) j j by omega]; exact up hq (ca a b) (by omega) (by omega)⟩
    rw [show (Gate.run _ _ _ _ n).a 1 = _ from A 1]; simp [this]
  · have : la p q b (an a b) n (- -1) := ⟨by omega, by
      rw [show ((n:Int)- - -1)/2 = U p q (an a b) j j by omega]; exact up hq (cb a b) (by omega) (by omega)⟩
    rw [show (Gate.run _ _ _ _ n).b (-1) = _ from B (-1)]; rw [decide_eq_true this]; simp

/-- the tick of use j: nominal tick 2(p+jq) plus 2 for every earlier answer 1 -/
def use (p q : Int) (a b : Nat → Bool) (j : Nat) : Int := 2 * (tick p q j + cnt (an a b) j)

/-- all wrong cells of the world: Y3's gate with the lanes started from the words a (upwards) and b (downwards) -/
noncomputable abbrev W (p q : Int) (a b : Nat → Bool) : Nat → Int → Int → Int → Bool :=
  Gate.M (st0 p q a) (st1 p q a) (fun z => st0 p q b (-z)) (fun z => st1 p q b (-z))

include hq hp in
/-- **Repeated AND for every pair of endless words.**  Period Q = 2q ≥ 4, first arrival 2p ≥ 2.  No isolation hypothesis. -/
theorem and_all_words :
    (∀ n x y z, Copies.RuleAt (Copies.field (W p q a b)) n x y z) ∧
    (∀ n x y z, Copies.RuleAt (GateRod.W (st0 p q a) (st1 p q a) (fun z => st0 p q b (-z)) (fun z => st1 p q b (-z))) n x y z) ∧
    (∀ n, W p q a b n (-1) 1 0 = true ↔ ∃ j, (a j = true ∧ b j = true) ∧ (n:Int) = use p q a b j + 1) ∧
    (∀ (j n : Nat), (n:Int) = use p q a b j → W p q a b n (-2) 1 0 = a j ∧ W p q a b n (-1) 2 0 = b j ∧
      W p q a b (n+1) (-1) 1 0 = (a j && b j) ∧ W p q a b (n+3) (-1) 1 0 = false) := by
  have key : ∀ n, W p q a b n (-1) 1 0 = true ↔ ∃ j, (a j = true ∧ b j = true) ∧ (n:Int) = use p q a b j + 1 := by
    intro n
    rw [W, Gate.cF, show (Gate.run _ _ _ _ n).f = _ from (run_eq hq hp a b n).1.2.2]
    simp only [decide_true, Bool.true_and, decide_eq_true_iff, Con, ← bi_iff, an, Bool.and_eq_true, U, use]
  have lane : ∀ (x y : Nat → Bool) (hx : ∀ k, bi (an a b) k ≤ bi x k) (j n : Nat), (n:Int) = use p q a b j → la p q x (an a b) n 0 → x j = true ∨ (n:Int) = 0 := by
    intro x y hx j n hn h
    have h := h.2
    rw [show ((n:Int)-0)/2 = U p q (an a b) j j by simp only [use, U] at *; omega, show ((n:Int)+0)/2 = U p q (an a b) j j by simp only [use, U] at *; omega, diag hq hx] at h
    obtain ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := h
    · have := (inj hq (p := p) (c := an a b) (i := i) (j := j) (d := 0) (by simp only [use, U] at *; omega) (by omega)).1
      subst this; exact .inl ((bi_iff _ _).2 h1)
    · have := (inj hq (d := 1) h2 (by omega)).2; omega
  refine ⟨Gate.eternal_gate _ _ _ _ (shield hq hp a b), GateRod.rod_exact _ _ _ _ (shield hq hp a b), key, ?_⟩
  intro j n hn
  have pos : (n:Int) ≠ 0 := by
    have := rel2 hq (p := p) (a := a) (c := an a b) 0 j; simp only [use, cnt, tick] at *; omega
  have uniq : ∀ i, use p q a b i = use p q a b j → i = j := fun i h => (inj hq (c := an a b) (p := p) (d := 0) (by simp only [use, U] at *; omega) (by omega)).1
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [W, Gate.cA, show (Gate.run _ _ _ _ n).a 0 = _ from (run_eq hq hp a b n).1.1 0, Bool.eq_iff_iff, decide_eq_true_iff]
    refine ⟨fun h => (lane a b (ca a b) j n hn h).resolve_right pos, fun h => ⟨by simp only [use] at hn; omega, ?_⟩⟩
    rw [show ((n:Int)-0)/2 = U p q (an a b) j j by simp only [use, U] at *; omega]
    exact up hq (ca a b) ((bi_iff _ _).1 h) (by simp only [use, U] at *; omega)
  · rw [W, Gate.cB, show (Gate.run _ _ _ _ n).b 0 = _ from (run_eq hq hp a b n).1.2.1 0, Bool.eq_iff_iff, decide_eq_true_iff]
    refine ⟨fun h => (lane b a (cb a b) j n hn h).resolve_right pos, fun h => ⟨by simp only [use] at hn; omega, ?_⟩⟩
    rw [show ((n:Int)- -0)/2 = U p q (an a b) j j by simp only [use, U] at *; omega]
    exact up hq (cb a b) ((bi_iff _ _).1 h) (by simp only [use, U] at *; omega)
  · rw [Bool.eq_iff_iff, key, Bool.and_eq_true]
    refine ⟨fun ⟨i, h1, h2⟩ => ?_, fun h => ⟨j, h, by omega⟩⟩
    have := uniq i (by omega); subst this; exact h1
  · rw [Bool.eq_false_iff]
    intro h
    obtain ⟨i, h1, h2⟩ := (key _).1 h
    have := (inj hq (c := an a b) (p := p) (i := i) (j := j) (d := 1) (by simp only [use, U] at *; omega) (by omega)).2
    omega
end
end Endless
#print axioms Endless.and_all_words
