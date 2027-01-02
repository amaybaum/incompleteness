import AndSafe
/-! One AND device of #2145 as an observer that is asked one of two questions in every cycle, for ever.
Cycle j has four slots 4j+s, s = 0..3.  Question c j: signals in the two slots 2c, 2c+1 of the question lane (upwards).
Fact i of cycle j with value y i j: one signal in slot 2i + y i j of the fact lane (downwards).
So exactly one slot per cycle has both signals: slot 2c + (answer).  Everything below holds for all endless streams. -/
namespace Observer
open Copies Word Endless Classical

variable (c : Nat → Bool) (y : Bool → Nat → Bool)
/-- question word, fact word -/
def qw (k : Nat) : Bool := decide (k % 4 / 2 = (c (k/4)).toNat)
def fw (k : Nat) : Bool := decide (k % 2 = (y (decide (k % 4 / 2 = 1)) (k/4)).toNat)
/-- the answer to the question of cycle j, and the slot that tells question and answer -/
def ans (j : Nat) : Bool := y (c j) j
def slot (j : Nat) : Nat := 2 * (c j).toNat + (ans c y j).toNat
theorem slot_lt (j) : slot c y j < 4 := by unfold slot; cases c j <;> cases ans c y j <;> decide
/-- the slot determines question and answer -/
theorem slot_inj (b a b' a' : Bool) (h : 2 * b.toNat + a.toNat = 2 * b'.toNat + a'.toNat) : b = b' ∧ a = a' := by
  revert h; cases b <;> cases a <;> cases b' <;> cases a' <;> decide

theorem qw_at (j s : Nat) (h : s < 4) : qw c (4*j+s) = decide (s/2 = (c j).toNat) := by
  unfold qw; rw [show (4*j+s)%4 = s by omega, show (4*j+s)/4 = j by omega]
theorem an_at (j s : Nat) (h : s < 4) : an (qw c) (fw y) (4*j+s) = decide (s = slot c y j) := by
  unfold an qw fw slot ans
  rw [show (4*j+s)%4 = s by omega, show (4*j+s)/4 = j by omega, show (4*j+s)%2 = s%2 by omega]
  have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by omega
  rcases hs with rfl | rfl | rfl | rfl <;> cases h : c j <;> cases h0 : y false j <;> cases h1 : y true j <;> simp [h0, h1]

/-- **equal delay:** after j full cycles there were exactly j answers, whatever was asked and whatever the facts were -/
theorem cnt_at (j : Nat) : ∀ s, s ≤ 4 → cnt (an (qw c) (fw y)) (4*j+s) = (j:Int) + (if slot c y j < s then 1 else 0) := by
  have inner : ∀ j, cnt (an (qw c) (fw y)) (4*j) = (j:Int) → ∀ s, s ≤ 4 → cnt (an (qw c) (fw y)) (4*j+s) = (j:Int) + (if slot c y j < s then 1 else 0) := by
    intro j h s
    induction s with
    | zero => intro _; simp [h]
    | succ s ih =>
      intro hs
      rw [show 4*j+(s+1) = (4*j+s)+1 by omega, cnt, ih (by omega), bi, an_at c y j s (by omega)]
      by_cases e : s = slot c y j
      · simp [← e]
      · by_cases e' : slot c y j < s
        · simp [e, e', show slot c y j < s+1 by omega]
        · simp [e, e', show ¬ slot c y j < s+1 by omega]
  have base : ∀ j, cnt (an (qw c) (fw y)) (4*j) = (j:Int) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      have := inner j ih 4 (by omega)
      rw [show 4*(j+1) = 4*j+4 by omega, this]; simp [slot_lt c y j]
  exact inner j (base j)

theorem tick_eq (p q : Int) (k : Nat) : tick p q k = p + k * q := by
  induction k with
  | zero => simp [tick]
  | succ k ih => simp only [tick, ih, Int.natCast_add, Int.add_mul]; omega

/-- timetable: slot s of cycle j stands at the device at this tick; it does not depend on any datum -/
def T (p q : Int) (j s : Nat) : Int := 2 * (p + (4*j+s : Nat) * q + j)

section
variable {p q : Int} {a c' : Nat → Bool} (hq : 2 ≤ q) (hca : ∀ k, bi c' k ≤ bi a k)
include hq hca
/-- above the device the question lane holds the passed question signals and nothing else -/
theorem above {u v : Int} (h : u < v) : S p q a c' u v ↔ ∃ j, bi a j = 1 ∧ u = U p q c' j j := by
  constructor
  · rintro (⟨j, k, ha, hk, hu, h1, h2⟩ | ⟨j, k, hc, hk, hv, h1, h2⟩)
    · by_cases kj : k < j
      · exfalso
        have h2 := h2 kj
        have := rel2 hq (p := p) (a := a) (c := c') (k+1) j
        have := bi01 a k; have := bi01 c' k
        simp only [U, V, cnt, tick] at *; omega
      · have : k = j := by omega
        subst this; exact ⟨k, ha, hu⟩
    · exfalso
      have := rel2 hq (p := p) (a := a) (c := c') (k+1) j
      have := bi01 a k; have := bi01 c' k
      simp only [U, V, cnt, tick] at *; omega
  · rintro ⟨j, ha, hu⟩
    subst hu; exact up hq hca ha (by omega)
end

variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p)

/-- the world: six wrong cells, question lane, fact lane, stripes -/
noncomputable abbrev World (p q : Int) (c : Nat → Bool) (y : Bool → Nat → Bool) := W p q (qw c) (fw y)

theorem use_at (j s : Nat) (h : s ≤ slot c y j) (h4 : s < 4) : use p q (qw c) (fw y) (4*j+s) = T p q j s := by
  unfold use T; rw [cnt_at c y j s (by omega), tick_eq]; simp [show ¬ slot c y j < s by omega]

include hq hp in
/-- **1. Selection.** The contact cell is wrong exactly once per cycle, one tick after slot 2·question + answer. -/
theorem selects (n : Nat) : World p q c y n (-1) 1 0 = true ↔ ∃ j, (n:Int) = T p q j (slot c y j) + 1 := by
  rw [(and_all_words hq hp (qw c) (fw y)).2.2.1 n]
  constructor
  · rintro ⟨k, h, e⟩
    have k4 : k = 4*(k/4) + k%4 := by omega
    have h' : an (qw c) (fw y) k = true := by simp [an, h]
    rw [k4, an_at c y _ _ (by omega)] at h'
    have h' := of_decide_eq_true h'
    refine ⟨k/4, ?_⟩
    rw [e, ← h', k4, use_at c y _ _ (by omega) (by omega)]
    rw [show (4*(k/4)+k%4)/4 = k/4 by omega, show (4*(k/4)+k%4)%4 = k%4 by omega]
  · rintro ⟨j, e⟩
    have h := an_at c y j (slot c y j) (slot_lt c y j)
    refine ⟨4*j + slot c y j, by simpa [an] using h, ?_⟩
    rw [e, use_at c y _ _ (Nat.le_refl _) (slot_lt c y j)]

include hq hp in
/-- **2. Record.** At every height h ≥ 1 and for every cycle: the lane cell there, looked at h ticks after slot s, is wrong iff the
question signal of slot s was sent and no answer had come before it in this cycle. -/
theorem record (j s : Nat) (hs : s < 4) (h : Int) (hh : 1 ≤ h) (n : Nat) (hn : (n:Int) = T p q j s + h) :
    World p q c y n (-2) 1 h = decide (s / 2 = (c j).toNat ∧ s ≤ slot c y j) := by
  rw [World, W, Gate.cA, show (Gate.run _ _ _ _ n).a h = _ from (run_eq hq hp (qw c) (fw y) n).1.1 h, decide_eq_decide]
  have e : la p q (qw c) (an (qw c) (fw y)) n h ↔ S p q (qw c) (an (qw c) (fw y)) (T p q j s / 2) (T p q j s / 2 + h) := by
    unfold la
    rw [show ((n:Int)-h)/2 = T p q j s / 2 by omega, show ((n:Int)+h)/2 = T p q j s / 2 + h by unfold T at *; omega]
    exact ⟨fun h => h.2, fun h => ⟨by unfold T at *; omega, h⟩⟩
  rw [e, above hq (ca _ _) (by omega)]
  have u0 : U p q (an (qw c) (fw y)) (4*j+s) (4*j+s) = T p q j s / 2 + (if slot c y j < s then 1 else 0) := by
    unfold U T; rw [cnt_at c y j s (by omega), tick_eq]; omega
  constructor
  · rintro ⟨i, hi, hu⟩
    have d : (0:Int) ≤ (if slot c y j < s then 1 else 0) ∧ (if slot c y j < s then 1 else 0) ≤ (1:Int) := by split <;> omega
    have := inj hq (p := p) (c := an (qw c) (fw y)) (i := 4*j+s) (j := i) (d := if slot c y j < s then 1 else 0) (by omega) d
    obtain ⟨rfl, z⟩ := this
    refine ⟨?_, ?_⟩
    · have := (bi_iff _ _).2 hi; rw [qw_at c j s hs] at this; exact of_decide_eq_true this
    · by_cases w : slot c y j < s
      · simp [w] at z
      · omega
  · rintro ⟨h1, h2⟩
    refine ⟨4*j+s, (bi_iff _ _).1 (by rw [qw_at c j s hs]; exact decide_eq_true h1), ?_⟩
    rw [u0]; simp [show ¬ slot c y j < s by omega]

include hq hp in
/-- **3. Reading the record.** Four looks at one cell of ONE lane, at any height h ≥ 1, i.e. arbitrarily late:
slot 2 tells the question; slots 1 and 3 tell "question 0 and answer 1", "question 1 and answer 1". -/
theorem readable (j : Nat) (h : Int) (hh : 1 ≤ h) (n : Nat → Nat) (hn : ∀ s, (n s : Int) = T p q j s + h) :
    World p q c y (n 2) (-2) 1 h = c j ∧ World p q c y (n 1) (-2) 1 h = (!c j && ans c y j) ∧
    World p q c y (n 3) (-2) 1 h = (c j && ans c y j) ∧ World p q c y (n 0) (-2) 1 h = !c j := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (rw [record c y hq hp j _ (by omega) h hh _ (hn _)]; unfold slot; cases c j <;> cases ans c y j <;> decide)
end Observer

namespace Observer
open Copies Word Endless Classical
/-- influence travels one cell per tick -/
theorem cone {X Y : Nat → Int → Int → Int → Int} (hX : ∀ t x y z, RuleAt X t x y z) (hY : ∀ t x y z, RuleAt Y t x y z) (L : Int)
    (s0 : ∀ x y z, L ≤ z → X 0 x y z = Y 0 x y z) (s1 : ∀ x y z, L ≤ z → X 1 x y z = Y 1 x y z) :
    ∀ n : Nat, ∀ x y z, L + n ≤ z → X n x y z = Y n x y z := by
  have both : ∀ n : Nat, (∀ x y z, L + n ≤ z → X n x y z = Y n x y z) ∧ (∀ x y z, L + n ≤ z → X (n+1) x y z = Y (n+1) x y z) := by
    intro n
    induction n with
    | zero => exact ⟨fun x y z h => s0 x y z (by omega), fun x y z h => s1 x y z (by omega)⟩
    | succ n ih =>
      refine ⟨fun x y z h => ih.2 x y z (by omega), fun x y z h => ?_⟩
      have a := hX n x y z; have b := hY n x y z
      unfold RuleAt S6 at a b
      show X (n+2) x y z = Y (n+2) x y z
      rw [a, b, ih.1 x y z (by omega), ih.2 _ _ z (by omega), ih.2 _ _ z (by omega), ih.2 _ _ z (by omega), ih.2 _ _ z (by omega),
        ih.2 _ _ (z-1) (by omega), ih.2 _ _ (z+1) (by omega)]
  exact fun n => (both n).1

/-- **4. Common past.** Two question streams that agree before cycle J: at slice n the two worlds are equal at every cell of height
z ≥ n + 2 - 2(p+4Jq).  So with R = any distance, the whole region z ≥ -R is the same until tick 2(p+4Jq) - 2 - R. -/
theorem common_past {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (c c' : Nat → Bool) (y : Bool → Nat → Bool) (J : Nat) (h : ∀ j < J, c j = c' j)
    (n : Nat) (x y' z : Int) (hz : (n:Int) + 2 - 2 * (p + (4*J : Nat) * q) ≤ z) :
    field (World p q c y) n x y' z = field (World p q c' y) n x y' z := by
  have far : ∀ k, qw c k = true ∨ qw c' k = true → qw c k = qw c' k ∨ p + (4*J : Nat) * q ≤ tick p q k := by
    intro k _
    by_cases hk : k < 4*J
    · left; unfold qw; rw [h (k/4) (by omega)]
    · right
      rw [← tick_eq]
      have := rel2 hq (p := p) (a := qw c) (c := qw c) (4*J) k; omega
  have e0 : ∀ z, 2 - 2 * (p + (4*J : Nat) * q) ≤ z → st0 p q (qw c) z = st0 p q (qw c') z ∧ st1 p q (qw c) z = st1 p q (qw c') z := by
    intro z hz
    unfold st0 st1
    constructor <;> refine decide_eq_decide.2 ⟨?_, ?_⟩ <;> rintro ⟨k, a, b⟩ <;>
      (refine ⟨k, ?_, b⟩; rcases far k (by simp [a]) with w | w <;> first | omega | (rw [← a, w]))
  refine cone (Gate.eternal_gate _ _ _ _ (shield hq hp _ _)) (Gate.eternal_gate _ _ _ _ (shield hq hp _ _)) (2 - 2 * (p + (4*J : Nat) * q)) ?_ ?_ n x y' z (by omega) <;>
  · intro x y' z hz
    have := e0 z hz
    simp only [field, Gate.M, Gate.run, this.1, this.2]

/-- **5. Any surroundings.** All this is unchanged if outside the rod of 35 columns anything whatever happens: the values in the rod are the same. -/
theorem in_any_world {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (c : Nat → Bool) (y : Bool → Nat → Bool) (X : Nat → Int → Int → Int → Int)
    (bin : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) (law : ∀ t x y z, GateRod.In x y → RuleAt X t x y z)
    (s0 : ∀ x y' z, GateRod.In x y' → X 0 x y' z = field (World p q c y) 0 x y' z)
    (s1 : ∀ x y' z, GateRod.In x y' → X 1 x y' z = field (World p q c y) 1 x y' z) :
    ∀ t x y' z, GateRod.In x y' → X t x y' z = field (World p q c y) t x y' z :=
  AndSafe.rod_safe _ _ _ _ (shield hq hp _ _) X bin law s0 s1
end Observer
#print axioms Observer.selects
#print axioms Observer.readable
#print axioms Observer.cnt_at
#print axioms Observer.common_past
#print axioms Observer.in_any_world
