import StripeWake

/-!
Packed range [-128,127], 16 bits per entry. Inspired by #2174
Receive.Packed. Only the positive stripe row is packed here. Each
edge takes value 3 outside the range. The proofs establish the
physical open-axis recurrence when both end digits stay blank.
-/
namespace StripeWake
namespace Bins

def unit := ((1 <<< 4096) - 1) / 65535
def border := 3 + (3 <<< 4080)
def lane (x k : Nat) := (x >>> (16*k)) % 65536
def put (k d : Nat) := d <<< (16*k)

def view (x : Nat) (w : Int) : Int :=
  if -128 ≤ w ∧ w < 128 then (lane x (w+128).toNat : Int) else 3

def shift (y : Nat) := 13*unit + border + (y <<< 16) + (y >>> 16)
def q (y : Nat) := ((171*shift y) >>> 9) &&& (127*unit)
def tick (x y d : Nat) := (q y + (8*unit-x) + d) &&& (7*unit)

def tight (x : Nat) := x &&& (7*unit) = x
def fits (x : Nat) := ∀ k, k < 256 → lane x k ≤ 7

def small (x : Nat) :=
  ((x + unit) &&& (8*unit) == 0) && (lane x 0 == 3) && (lane x 255 == 3)

theorem masks : ∀ k : Fin 256, lane unit k = 1 ∧ lane (7*unit) k = 7 ∧
    lane (8*unit) k = 8 ∧ lane (127*unit) k = 127 ∧
    lane (13*unit + border) k = (if k.val = 0 ∨ k.val = 255 then 16 else 13) := by
  decide +kernel

theorem splitLane (x k : Nat) : lane x (k+1) = lane (x / 65536) k := by
  unfold lane
  rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul,
      Nat.mul_succ,Nat.add_comm,Nat.pow_add]

theorem lane0 (x : Nat) : lane x 0 = x % 65536 := by
  simp [lane]

theorem sumLane (x y k : Nat) (h : ∀ j, j ≤ k → lane x j + lane y j < 65536) :
    lane (x+y) k = lane x k + lane y k := by
  induction k generalizing x y with
  | zero =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx ⊢
    omega
  | succ k ih =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx
    have hd : (x+y)/65536 = x/65536 + y/65536 := by omega
    rw [splitLane,hd,splitLane,splitLane]
    apply ih
    intro j hj
    rw [←splitLane,←splitLane]
    exact h _ (by omega)

theorem subLane (x y k : Nat) (b : y ≤ x) (h : ∀ j, j ≤ k → lane y j ≤ lane x j) :
    lane (x-y) k = lane x k - lane y k := by
  induction k generalizing x y with
  | zero =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx ⊢
    omega
  | succ k ih =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx
    have hd : (x-y)/65536 = x/65536 - y/65536 := by omega
    rw [splitLane,hd,splitLane,splitLane]
    apply ih _ _ (by omega)
    intro j hj
    rw [←splitLane,←splitLane]
    exact h _ (by omega)

theorem scaleLane (x k : Nat) (h : ∀ j, j ≤ k → lane x j ≤ 30) :
    lane (171*x) k = 171*lane x k := by
  induction k generalizing x with
  | zero =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx ⊢
    omega
  | succ k ih =>
    have hx := h 0 (by omega)
    simp only [lane0] at hx
    have hd : (171*x)/65536 = 171*(x/65536) := by omega
    rw [splitLane,hd,splitLane]
    apply ih
    intro j hj
    rw [←splitLane]
    exact h _ (by omega)

theorem andLane (x y k : Nat) : lane (x &&& y) k = lane x k &&& lane y k := by
  unfold lane
  rw [Nat.shiftRight_and_distrib]
  exact Nat.and_mod_two_pow (n:=16)

theorem left (y k : Nat) :
    lane (y <<< 16) k = if k = 0 then 0 else lane y (k-1) := by
  cases k with
  | zero =>
    simp [lane0,Nat.shiftLeft_eq]
  | succ k =>
    rw [splitLane,Nat.shiftLeft_eq,Nat.mul_div_cancel _ (by decide : 0 < 65536)]
    simp

theorem right (y k : Nat) : lane (y >>> 16) k = lane y (k+1) := by
  rw [splitLane,Nat.shiftRight_eq_div_pow]

theorem reduceLane (x k : Nat) : lane (x >>> 9) k &&& 127 = lane x k / 512 := by
  rw [Nat.and_two_pow_sub_one_eq_mod (n:=7)]
  unfold lane
  rw [Nat.mod_mod_of_dvd _ (by decide : 2^7 ∣ 65536),
      Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
      Nat.div_div_eq_div_mul,Nat.mul_comm (2^9),←Nat.div_div_eq_div_mul]
  exact (Nat.mod_mul_right_div_self _ 512 128).symm

theorem tightOfMask (x : Nat) : tight (x &&& (7*unit)) := by
  unfold tight
  rw [Nat.and_assoc,Nat.and_self]

theorem limits (x : Nat) (h : tight x) : fits x ∧ x ≤ 8*unit ∧ lane x 256 = 0 := by
  unfold tight at h
  have hl : x ≤ 7*unit := by rw [←h]; exact Nat.and_le_right
  refine ⟨?_, by omega, ?_⟩
  · intro k hk
    rw [←h,andLane,(masks ⟨k,hk⟩).2.1]
    exact Nat.and_le_right
  · rw [←h,andLane,show lane (7*unit) 256 = 0 by decide +kernel]
    simp

theorem guardOK (x : Nat) (ht : tight x) (hs : small x = true) :
    valid (view x) ∧ view x (-128) = 3 ∧ view x 127 = 3 := by
  simp only [small,Bool.and_eq_true,beq_iff_eq] at hs
  have hx := (limits _ ht).1
  refine ⟨?_,?_,?_⟩
  · intro z
    unfold view
    split
    · rename_i hz
      let k := (z+128).toNat
      have hk : k < 256 := by dsimp [k]; omega
      have h := congrArg (fun a => lane a k) hs.1.1
      change lane _ k = lane 0 k at h
      have he : lane (x + unit) k = lane x k + lane unit k := by
        apply sumLane
        intro j hj
        rw [(masks ⟨j,by omega⟩).1]
        have := hx j (by omega)
        omega
      rw [andLane,he,(masks ⟨k,hk⟩).1,(masks ⟨k,hk⟩).2.2.1,
          show lane 0 k = 0 by simp [lane]] at h
      have h7 := hx k hk
      have hne : lane x k ≠ 7 := by
        intro e
        rw [e] at h
        contradiction
      dsimp [k] at hne h7
      omega
    · omega
  · change (lane x 0 : Int) = 3
    rw [hs.1.2]
    rfl
  · change (lane x 255 : Int) = 3
    rw [hs.2]
    rfl

theorem shiftLane (y : Nat) (ht : tight y) (k : Nat) (hk : k < 256) :
    lane (shift y) k ≤ 30 ∧
    (lane (shift y) k : Int) =
       13 + view y ((k:Int)-128-1) + view y ((k:Int)-128+1) := by
  have ⟨hy,_,edge⟩ := limits y ht
  have l : ∀ j, j < 256 → lane (y <<< 16) j ≤ 7 := by
    intro j hj
    rw [left]
    split
    · omega
    exact hy _ (by omega)
  have r : ∀ j, j < 256 → lane (y >>> 16) j ≤ 7 := by
    intro j hj
    rw [right]
    by_cases hg : j+1 = 256
    · rw [hg,edge]
      omega
    exact hy _ (by omega)
  have s : ∀ j, j < 256 → lane (13*unit + border) j ≤ 16 := by
    intro j hj
    rw [(masks ⟨j,hj⟩).2.2.2.2]
    split <;> omega
  have p : ∀ j, j < 256 → lane (13*unit + border + (y <<< 16)) j =
      lane (13*unit + border) j + lane (y <<< 16) j := by
    intro j hj
    apply sumLane
    intro i hi
    have := l i (by omega)
    have := s i (by omega)
    omega
  unfold shift
  rw [sumLane, p k hk]
  · constructor
    · have := s k hk
      have := l k hk
      have := r k hk
      omega
    rw [(masks ⟨k,hk⟩).2.2.2.2,left,right]
    unfold view
    by_cases ha : k = 0
    · subst k
      simp
    by_cases hb : k = 255
    · subst k
      simp [edge]
      omega
    have h₁ : ((k:Int)-128-1+128).toNat = k-1 := by omega
    have h₂ : ((k:Int)-128+1+128).toNat = k+1 := by omega
    rw [h₁,h₂]
    simp only [if_neg (show ¬(k = 0 ∨ k = 255) by omega), if_neg ha,
      if_pos (show -128 ≤ (k:Int)-128-1 ∧ (k:Int)-128-1 < 128 by omega),
      if_pos (show -128 ≤ (k:Int)-128+1 ∧ (k:Int)-128+1 < 128 by omega)]
    omega
  intro i hi
  rw [p i (by omega)]
  have := s i (by omega)
  have := l i (by omega)
  have := r i (by omega)
  omega

theorem qLane (y : Nat) (ht : tight y) (k : Nat) (hk : k < 256) :
    lane (q y) k = lane (shift y) k / 3 := by
  unfold q
  rw [andLane,(masks ⟨k,hk⟩).2.2.2.1,reduceLane,scaleLane]
  · have h := (shiftLane y ht k hk).1
    omega
  intro j hj
  exact (shiftLane y ht j (by omega)).1

theorem tickLane (x y d k : Nat) (tx : tight x) (ty : tight y) (td : tight d)
    (hk : k < 256) :
    lane (tick x y d) k =
      (lane (shift y) k / 3 + (8-lane x k) + lane d k) % 8 := by
  have ⟨hx,b,_⟩ := limits _ tx
  have hd := (limits _ td).1
  have a : ∀ j, j < 256 → lane (8*unit-x) j = 8-lane x j := by
    intro j hj
    rw [subLane _ _ _ b,(masks ⟨j,hj⟩).2.2.1]
    intro i hi
    rw [(masks ⟨i,by omega⟩).2.2.1]
    exact Nat.le_trans (hx _ (by omega)) (by decide)
  have p : ∀ j, j < 256 → lane (q y + (8*unit-x)) j =
      lane (shift y) j / 3 + (8-lane x j) := by
    intro j hj
    rw [sumLane,qLane y ty j hj,a j hj]
    intro i hi
    rw [qLane _ ty i (by omega),a i (by omega)]
    have := (shiftLane _ ty i (by omega)).1
    omega
  unfold tick
  rw [andLane,(masks ⟨k,hk⟩).2.1,Nat.and_two_pow_sub_one_eq_mod (n:=3),sumLane,p k hk]
  intro i hi
  rw [p i (by omega)]
  have := hd i (by omega)
  have := (shiftLane _ ty i (by omega)).1
  omega
end Bins
end StripeWake
