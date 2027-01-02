import Std

/- A 32-digit row with offset 16. A raw digit is stored in a group
   of 16 bits. Generic lane arithmetic adapted from Receive by A in
   the qualified predecessor (#2174). The axial step, witness and
   checks here use one signed stripe and its actual drives. -/

namespace ReadersService

set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def unit : Nat := ((1 <<< (32*16))-1) / 65535
def emit (k x : Nat) := x <<< (16*k)
def mask (x : Nat) := x &&& (7*unit)

def lane (x k : Nat) : Nat := (x >>> (16*k)) % 65536

theorem lane_div (x k : Nat) :
    lane x k = x / (65536 ^ k) % 65536 := by
  unfold lane
  rw [Nat.shiftRight_eq_div_pow, Nat.pow_mul]

theorem lane_succ (x k : Nat) : lane x (k+1) = lane (x/65536) k := by
  rw [lane_div, lane_div, Nat.pow_succ, Nat.div_div_eq_div_mul, Nat.mul_comm (65536^k)]

theorem lane_zero (x : Nat) : lane x 0 = x % 65536 := by
  simp [lane_div]

theorem lane_add (x y k : Nat)
    (h : ∀ j, j ≤ k → lane x j + lane y j < 65536) :
    lane (x+y) k = lane x k + lane y k := by
  induction k generalizing x y with
  | zero =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at *
    omega
  | succ k ih =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at h0
    have hd : (x+y)/65536 = x/65536 + y/65536 := by omega
    simp only [lane_succ, hd]
    apply ih
    intro j hj
    rw [←lane_succ, ←lane_succ]
    exact h _ (by omega)

theorem lane_sub (x y k : Nat) (hy : y ≤ x)
    (h : ∀ j, j ≤ k → lane y j ≤ lane x j) :
    lane (x-y) k = lane x k - lane y k := by
  induction k generalizing x y with
  | zero =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at *
    omega
  | succ k ih =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at h0
    have hd : (x-y)/65536 = x/65536 - y/65536 := by omega
    simp only [lane_succ, hd]
    apply ih _ _ (by omega)
    intro j hj
    rw [←lane_succ, ←lane_succ]
    exact h _ (by omega)

theorem lane_scale (x k : Nat)
    (h : ∀ j, j ≤ k → lane x j ≤ 43) :
    lane (171*x) k = 171*lane x k := by
  induction k generalizing x with
  | zero =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at *
    omega
  | succ k ih =>
    have h0 := h 0 (by omega)
    simp only [lane_zero] at h0
    have hd : (171*x)/65536 = 171*(x/65536) := by omega
    simp only [lane_succ, hd]
    apply ih
    intro j hj
    rw [←lane_succ]
    exact h _ (by omega)

theorem lane_and (x y k : Nat) : lane (x &&& y) k = lane x k &&& lane y k := by
  unfold lane
  rw [Nat.shiftRight_and_distrib]
  exact Nat.and_mod_two_pow (n := 16)

theorem lane_left (x k d : Nat) :
    lane (x <<< (16*d)) k = if d ≤ k then lane x (k-d) else 0 := by
  rw [lane_div, Nat.shiftLeft_eq, Nat.pow_mul]
  change x * 65536 ^ d / 65536 ^ k % 65536 = _
  split
  · rename_i h
    have he : 65536^k = 65536^(k-d) * 65536^d := by
      rw [←Nat.pow_add, Nat.sub_add_cancel h]
    rw [he, Nat.mul_div_mul_right _ _ (by exact Nat.pow_pos (by decide)), lane_div]
  · rename_i h
    have he : 65536^d = 65536^(d-k) * 65536^k := by
      rw [←Nat.pow_add, Nat.sub_add_cancel (by omega)]
    rw [he, ←Nat.mul_assoc, Nat.mul_div_cancel _ (Nat.pow_pos (by decide))]
    have hd : 65536^(d-k) = 65536^(d-k-1) * 65536 := by
      rw [←Nat.pow_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]
    rw [hd, ←Nat.mul_assoc, Nat.mul_mod_left]

theorem lane_right (x k d : Nat) : lane (x >>> (16*d)) k = lane x (k+d) := by
  rw [lane_div, lane_div, Nat.shiftRight_eq_div_pow, Nat.pow_mul]
  change x / 65536^d / 65536^k % 65536 = _
  rw [Nat.div_div_eq_div_mul, ←Nat.pow_add, Nat.add_comm d]

theorem mask_lane (x k : Nat) : lane x k &&& 65535 = lane x k := by
  rw [Nat.and_two_pow_sub_one_eq_mod (n:=16)]
  exact Nat.mod_mod _ _

theorem seven (x : Nat) : x &&& 7 = x % 8 := by
  exact Nat.and_two_pow_sub_one_eq_mod x 3

theorem shift_nine (x k : Nat) : lane (x >>> 9) k &&& 127 = lane x k / 512 := by
  rw [Nat.and_two_pow_sub_one_eq_mod (n:=7), lane_div, lane_div,
      Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, Nat.mul_comm (2^9),
      ←Nat.div_div_eq_div_mul, Nat.mod_mod_of_dvd _ (by decide : 2^7 ∣ 65536)]
  exact (Nat.mod_mul_right_div_self _ 512 128).symm
def fits (x : Nat) : Prop := x ≤ 7*unit ∧ ∀ i, i < 32 → lane x i ≤ 7

theorem constants : ∀ k : Fin 32,
    lane unit k = 1 ∧ lane (3*unit) k = 3 ∧ lane (7*unit) k = 7 ∧
    lane (8*unit) k = 8 ∧ lane (13*unit) k = 13 ∧ lane (127*unit) k = 127 ∧
    lane (emit 31 3) k = (if k.val = 31 then 3 else 0) ∧
    lane 3 k = (if k.val = 0 then 3 else 0) := by
  decide +kernel

theorem lane_or (x y k : Nat) : lane (x ||| y) k = lane x k ||| lane y k := by
  unfold lane
  rw [Nat.shiftRight_or_distrib]
  exact Nat.or_mod_two_pow (n:=16)

theorem mask_bound (x : Nat) : fits (mask x) := by
  constructor
  · exact Nat.and_le_right
  intro i hi
  rw [mask,lane_and,(constants ⟨i,hi⟩).2.2.1,seven]
  omega

theorem blank_bound : fits (3*unit) := by
  refine ⟨by omega, ?_⟩
  intro i hi
  rw [(constants ⟨i,hi⟩).2.1]
  decide

def left (y : Nat) := (y <<< 16) ||| 3
def right (y : Nat) := (y >>> 16) ||| emit 31 3

theorem shifts (y k : Nat) (hy : fits y) (hk : k < 32) :
    lane (left y) k = (if k = 0 then 3 else lane y (k-1)) ∧
    lane (right y) k = (if k = 31 then 3 else lane y (k+1)) := by
  have c := constants ⟨k,hk⟩
  have lc : lane 3 k = (if k = 0 then 3 else 0) := c.2.2.2.2.2.2.2
  have rc : lane (emit 31 3) k = (if k = 31 then 3 else 0) := c.2.2.2.2.2.2.1
  have b : lane y 32 = 0 := by
    have u : 7*unit < 65536^32 := by decide +kernel
    rw [lane_div, Nat.div_eq_of_lt (Nat.lt_of_le_of_lt hy.1 u)]
  unfold left right
  rw [lane_or,lc,lane_or,rc]
  rw [show 16 = 16 * 1 from rfl,lane_left,lane_right]
  constructor
  · by_cases z : k = 0
    · simp [z]
    simp [z,show 1 ≤ k by omega]
  · by_cases z : k = 31
    · subst k
      change lane y 32 ||| (if 31 = 31 then 3 else 0) = _
      simp [b]
    simp [z]

def numerator (y : Nat) := 13*unit + left y + right y

theorem sum_lanes (y k : Nat) (hy : fits y) (hk : k < 32) :
    lane (numerator y) k = 13 + lane (left y) k + lane (right y) k ∧
    lane (numerator y) k ≤ 43 := by
  have bounds : ∀ i, i ≤ k → lane (left y) i ≤ 7 ∧ lane (right y) i ≤ 7 := by
    intro i hi
    have ⟨l,r⟩ := shifts y i hy (by omega)
    rw [l,r]
    constructor
    · split
      · decide
      exact hy.2 _ (by omega)
    · split
      · decide
      exact hy.2 _ (by omega)
  have c (i : Nat) (hi : i ≤ k) : lane (13*unit) i = 13 :=
    (constants ⟨i,by omega⟩).2.2.2.2.1
  have h (i : Nat) (hi : i ≤ k) :
      lane (13*unit + left y) i = 13 + lane (left y) i := by
    rw [lane_add,c i hi]
    intro j hj
    have := bounds j (by omega)
    rw [c j (by omega)]
    omega
  have eq : lane (numerator y) k = 13 + lane (left y) k + lane (right y) k := by
    rw [numerator,lane_add,h _ (by omega)]
    intro j hj
    rw [h _ hj]
    have := bounds j hj
    omega
  have := bounds k (by omega)
  exact ⟨eq, by omega⟩

def average (y : Nat) := ((171 * numerator y) >>> 9) &&& (127*unit)

theorem quotient (y k : Nat) (hy : fits y) (hk : k < 32) :
    lane (average y) k = lane (numerator y) k / 3 := by
  rw [average,lane_and,(constants ⟨k,hk⟩).2.2.2.2.2.1,shift_nine,lane_scale]
  · have := (sum_lanes y k hy hk).2
    omega
  intro i hi
  exact (sum_lanes y i hy (by omega)).2

def tick (x y d : Nat) := mask (average y + (8*unit-x) + d)

theorem tick_lanes (x y d k : Nat) (hx : fits x) (hy : fits y) (hd : fits d)
    (hk : k < 32) :
    lane (tick x y d) k =
      ((13 + (if k = 0 then 3 else lane y (k-1)) +
        (if k = 31 then 3 else lane y (k+1))) / 3 + (8 - lane x k) + lane d k) % 8 := by
  have minus (i : Nat) (hi : i ≤ k) :
      lane (8*unit-x) i = 8 - lane x i := by
    rw [lane_sub,(constants ⟨i,by omega⟩).2.2.2.1]
    · have := hx.1
      omega
    intro j hj
    rw [(constants ⟨j,by omega⟩).2.2.2.1]
    have := hx.2 j (by omega)
    omega
  have add (i : Nat) (hi : i ≤ k) :
      lane (average y + (8*unit-x)) i = lane (numerator y) i / 3 + (8 - lane x i) := by
    rw [lane_add,minus i hi,quotient y i hy (by omega)]
    intro j hj
    rw [minus j (by omega),quotient y j hy (by omega)]
    have := (sum_lanes y j hy (by omega)).2
    omega
  rw [tick,mask,lane_and,(constants ⟨k,hk⟩).2.2.1,seven,lane_add,add _ (by omega)]
  · rw [(sum_lanes y k hy hk).1,(shifts y k hy hk).1,(shifts y k hy hk).2]
  intro j hj
  rw [add j hj]
  have := (sum_lanes y j hy (by omega)).2
  have := hd.2 j (by omega)
  omega

-- Generated commands start here.
def pulses0 : List Nat := [
  emit 14 7 + emit 16 2 + emit 18 1 + emit 22 1, -- 6
  emit 15 7 + emit 19 7, -- 7
  emit 14 7 + emit 18 1 + emit 22 6, -- 8
  emit 15 1 + emit 21 2, -- 9
  0, -- 10
  emit 17 7 + emit 19 1, -- 11
  0, -- 12
  emit 17 6 + emit 19 7, -- 13
  0, -- 14
  emit 17 7 + emit 19 7, -- 15
  emit 18 7, -- 16
  0, -- 17
  emit 12 7 + emit 14 1 + emit 16 7, -- 18
  emit 15 7, -- 19
  emit 12 7 + emit 14 1 + emit 16 7, -- 20
  emit 15 7 + emit 19 1, -- 21
  emit 16 7, -- 22
  emit 19 1, -- 23
  emit 24 7, -- 24
  emit 23 7, -- 25
  emit 22 7 + emit 24 7, -- 26
  emit 21 7 + emit 23 7, -- 27
  emit 22 6 + emit 24 1 + emit 26 7, -- 28
  emit 21 7, -- 29
  emit 20 1 + emit 22 6 + emit 24 2 + emit 26 7, -- 30
  0, -- 31
  0, -- 32
  emit 17 7 + emit 21 1, -- 33
  emit 20 7 + emit 22 1 + emit 24 7, -- 34
  emit 17 7 + emit 19 1 + emit 21 2, -- 35
  emit 14 1 + emit 16 7, -- 36
  emit 19 1 + emit 21 1, -- 37
  0, -- 38
  emit 19 7, -- 39
  emit 14 7 + emit 16 1 + emit 20 7, -- 40
  0, -- 41
  emit 20 7 + emit 22 7 + emit 24 1, -- 42
  emit 19 1 + emit 21 2, -- 43
  emit 20 7 + emit 24 1, -- 44
  emit 21 1 + emit 23 1, -- 45
  emit 22 1 + emit 24 1, -- 46
  emit 23 1, -- 47
  emit 24 1, -- 48
  0, -- 49
  emit 14 7 + emit 16 2, -- 50
  0, -- 51
  0, -- 52
  emit 17 7, -- 53
  emit 14 1 + emit 16 7 + emit 18 7, -- 54
  emit 17 7 + emit 21 7, -- 55
  0, -- 56
  emit 15 7 + emit 17 7 + emit 21 7, -- 57
  emit 16 1 + emit 18 1, -- 58
  emit 15 7 + emit 17 6 + emit 19 7, -- 59
  emit 16 1 + emit 18 2 + emit 20 1, -- 60
  emit 15 2 + emit 17 6 + emit 19 6 + emit 21 2, -- 61
  emit 14 6 + emit 16 1 + emit 18 1 + emit 20 7] -- 62

def pulses1 : List Nat := [
  emit 14 7 + emit 16 2 + emit 18 1 + emit 22 1, -- 6
  emit 15 7 + emit 19 7, -- 7
  emit 14 7 + emit 18 1 + emit 22 6, -- 8
  emit 15 1 + emit 21 2, -- 9
  0, -- 10
  emit 17 7 + emit 19 1, -- 11
  0, -- 12
  emit 15 7 + emit 17 6, -- 13
  emit 16 1 + emit 18 7, -- 14
  emit 15 7 + emit 17 6, -- 15
  emit 14 1 + emit 18 7, -- 16
  emit 17 7, -- 17
  emit 18 7, -- 18
  emit 21 7, -- 19
  emit 14 7 + emit 16 1 + emit 18 6 + emit 22 1, -- 20
  emit 19 1 + emit 21 7, -- 21
  emit 18 7 + emit 20 7 + emit 22 1, -- 22
  emit 19 1, -- 23
  emit 24 7, -- 24
  emit 23 7, -- 25
  emit 22 7 + emit 24 7, -- 26
  emit 21 7 + emit 23 7, -- 27
  emit 22 6 + emit 24 1 + emit 26 7, -- 28
  emit 21 7, -- 29
  emit 20 1 + emit 22 6 + emit 24 2 + emit 26 7, -- 30
  0, -- 31
  0, -- 32
  emit 17 7 + emit 21 1, -- 33
  emit 20 7 + emit 22 1 + emit 24 7, -- 34
  emit 17 7 + emit 19 1 + emit 21 2, -- 35
  emit 14 1 + emit 16 7, -- 36
  emit 19 1 + emit 21 1, -- 37
  0, -- 38
  emit 19 7, -- 39
  emit 14 7 + emit 16 1 + emit 20 7, -- 40
  0, -- 41
  emit 20 7 + emit 22 7 + emit 24 1, -- 42
  emit 19 1 + emit 21 2, -- 43
  emit 20 7 + emit 24 1, -- 44
  emit 21 1 + emit 23 1, -- 45
  emit 22 1 + emit 24 1, -- 46
  emit 23 1, -- 47
  emit 24 1, -- 48
  0, -- 49
  emit 12 7 + emit 14 1 + emit 16 2 + emit 20 1 + emit 22 7, -- 50
  emit 15 7 + emit 19 1, -- 51
  emit 12 7 + emit 14 1 + emit 16 2 + emit 18 7, -- 52
  emit 15 7, -- 53
  emit 18 6 + emit 22 1, -- 54
  emit 15 7 + emit 17 1, -- 55
  emit 18 7, -- 56
  emit 19 2, -- 57
  emit 16 1, -- 58
  emit 17 7, -- 59
  emit 16 1 + emit 18 2 + emit 20 1, -- 60
  emit 15 2 + emit 17 6 + emit 19 6 + emit 21 2, -- 61
  emit 14 6 + emit 16 1 + emit 18 1 + emit 20 7] -- 62

def pulses2 : List Nat := [
  emit 14 7 + emit 16 2 + emit 18 1 + emit 22 1, -- 6
  emit 15 7 + emit 19 7, -- 7
  emit 14 7 + emit 18 1 + emit 22 6, -- 8
  emit 15 1 + emit 21 2, -- 9
  0, -- 10
  emit 19 1, -- 11
  emit 18 1, -- 12
  emit 17 7, -- 13
  emit 20 7, -- 14
  emit 17 7, -- 15
  emit 18 7 + emit 20 7, -- 16
  emit 15 1 + emit 19 7, -- 17
  emit 16 7 + emit 18 7, -- 18
  emit 15 1 + emit 17 1 + emit 19 7, -- 19
  emit 18 6 + emit 22 1, -- 20
  0, -- 21
  emit 18 7 + emit 20 7 + emit 22 1, -- 22
  emit 19 1, -- 23
  emit 24 7, -- 24
  emit 23 7, -- 25
  emit 22 7 + emit 24 7, -- 26
  emit 21 7 + emit 23 7, -- 27
  emit 22 6 + emit 24 1 + emit 26 7, -- 28
  emit 21 7, -- 29
  emit 20 1 + emit 22 6 + emit 24 2 + emit 26 7, -- 30
  0, -- 31
  0, -- 32
  emit 17 7 + emit 21 1, -- 33
  emit 20 7 + emit 22 1 + emit 24 7, -- 34
  emit 17 7 + emit 19 1 + emit 21 2, -- 35
  emit 14 1 + emit 16 7, -- 36
  emit 19 1 + emit 21 1, -- 37
  0, -- 38
  emit 19 7, -- 39
  emit 14 7 + emit 16 1 + emit 20 7, -- 40
  0, -- 41
  emit 20 7 + emit 22 7 + emit 24 1, -- 42
  emit 19 1 + emit 21 2, -- 43
  emit 20 7 + emit 24 1, -- 44
  emit 21 1 + emit 23 1, -- 45
  emit 22 1 + emit 24 1, -- 46
  emit 23 1, -- 47
  emit 24 1, -- 48
  0, -- 49
  emit 14 7 + emit 16 1, -- 50
  0, -- 51
  emit 18 7, -- 52
  emit 15 7 + emit 19 7, -- 53
  emit 14 1 + emit 16 7 + emit 18 7 + emit 20 1, -- 54
  emit 15 6 + emit 17 1 + emit 19 7, -- 55
  emit 16 7 + emit 18 1, -- 56
  emit 15 6 + emit 17 2, -- 57
  emit 18 1, -- 58
  emit 15 7 + emit 19 7, -- 59
  emit 16 1 + emit 18 2 + emit 20 1, -- 60
  emit 15 2 + emit 17 6 + emit 19 6 + emit 21 2, -- 61
  emit 14 6 + emit 16 1 + emit 18 1 + emit 20 7] -- 62

-- Generated commands end here.

/- Internal update number n=0 produces physical tick -4.
   Station data are a,b in asked, other order. -/

def pulse (test : Fin 3) (n : Nat) :=
  if test.val == 0 then pulses0[n]?.getD 0
  else if test.val == 1 then pulses1[n]?.getD 0
  else pulses2[n]?.getD 0

def drive (test : Fin 3) (a b : Bool) (n : Nat) := mask (
  if n == 0 then emit 12 1 + emit 14 1 + emit 18 1 + emit 20 1
  else if n == 1 then emit 13 (1-a.toNat) + emit 19 (1-b.toNat)
  else if n == 4 then emit 12 1 + emit 14 7 + emit 18 1 + emit 20 7
  else if n < 10 then 0
  else pulse test (n-10))

def trace (test : Fin 3) (a b : Bool) : Nat → Nat × Nat
  | 0 => (3*unit, 3*unit)
  | n+1 =>
    let h := trace test a b n
    (h.2, tick h.1 h.2 (drive test a b n))

theorem bounded (q : Fin 3) (a b : Bool) (n : Nat) :
    fits (trace q a b n).1 ∧ fits (trace q a b n).2 := by
  induction n with
  | zero => exact ⟨blank_bound,blank_bound⟩
  | succ n ih => exact ⟨ih.2,mask_bound _⟩

theorem local_rule (q : Fin 3) (a b : Bool) (n k : Nat) (hk : k < 32) :
    let x := (trace q a b n).1
    let y := (trace q a b n).2
    lane (trace q a b (n+1)).2 k =
      ((13 + (if k = 0 then 3 else lane y (k-1)) +
        (if k = 31 then 3 else lane y (k+1))) / 3 +
        (8 - lane x k) + lane (drive q a b n) k) % 8 := by
  have h := bounded q a b n
  exact tick_lanes _ _ _ k h.1 h.2 (mask_bound _) hk

def digit (q : Fin 3) (a b : Bool) (t k : Nat) :=
  lane (trace q a b (t+5)).2 k

def answer (q : Fin 3) (a b : Bool) :=
  if q.val == 0 then a.toNat else if q.val == 1 then b.toNat else (a ^^ b).toNat

theorem record : ∀ (q : Fin 3) (a b : Bool),
    digit q a b 4 16 = 4-a.toNat ∧
    digit q a b 4 22 = 4-b.toNat ∧
    digit q a b 9 17 = 3-a.toNat ∧
    digit q a b 9 19 = 4-b.toNat ∧
    digit q a b 21 17 = 3+answer q a b ∧
    digit q a b 22 18 = 3+answer q a b ∧
    digit q a b 24 18 = 3-answer q a b ∧
    digit q a b 31 19 = 3+answer q a b := by
  decide +kernel


/- A bound on the shell in the directed coordinate. n=t+5, k=z+16.
   The rim forces 3 on the two sides of a shorter axial interval too.
   Carrying from a value of seven is detected by adding one. -/

def lo (n : Nat) := max 3 (max (((if n=1 then 39 else 40)-n)/3) ((n+2-25)/3))
def hi (n : Nat) := min 28 (((if n=1 then 59 else 58)+n)/3)
def rim (n : Nat) :=
  ((1 <<< 512)-1) - (((1 <<< (16*(hi n+1-lo n)))-1) <<< (16*lo n))

def safe (x n : Nat) : Bool :=
  ((x &&& rim n) == (3*unit &&& rim n)) && (((x+unit) &&& (8*unit)) == 0)

def checked (q : Fin 3) (a b : Bool) : Nat → Bool
  | 0 => safe (3*unit) 0
  | n+1 => checked q a b n && safe (trace q a b (n+1)).2 (n+1)

def shift (x : Nat) := mask ((x <<< 32) + 3 + emit 1 3)

theorem whole : ∀ (q : Fin 3) (a b : Bool),
    checked q a b 73 = true ∧
    (trace q a b 72).2 = shift (trace q a b 66).2 ∧
    (trace q a b 73).2 = shift (trace q a b 67).2 := by
  decide +kernel

theorem at_time (q : Fin 3) (a b : Bool) (n : Nat) (hn : n ≤ 73) :
    safe (trace q a b n).2 n = true := by
  have h : ∀ m, n ≤ m → checked q a b m = true → safe (trace q a b n).2 n = true := by
    intro m
    induction m with
    | zero =>
      intro k
      have : n = 0 := by omega
      subst n
      exact fun e => e
    | succ m ih =>
      intro k p
      rw [checked,Bool.and_eq_true] at p
      by_cases e : n = m+1
      · subst n
        exact p.2
      exact ih (by omega) p.1
  exact h 73 hn (whole q a b).1

theorem range_bound (q : Fin 3) (a b : Bool) (n k : Nat) (hn : n ≤ 73)
    (hk : k < 32) : lane (trace q a b n).2 k ≤ 6 := by
  let y := (trace q a b n).2
  have h := at_time q a b n hn
  simp only [safe,Bool.and_eq_true,beq_iff_eq] at h
  have e : lane ((y+unit) &&& (8*unit)) k = lane 0 k :=
    congrArg (fun x => lane x k) h.2
  have g : fits y := (bounded q a b n).2
  rw [lane_and,lane_add,(constants ⟨k,hk⟩).1,(constants ⟨k,hk⟩).2.2.2.1] at e
  · change lane y k ≤ 6
    apply Classical.byContradiction
    intro no
    have d := g.2 k hk
    rw [show lane y k = 7 by omega] at e
    simp [lane] at e
  intro i hi
  rw [(constants ⟨i,by omega⟩).1]
  have := g.2 i (by omega)
  omega

theorem rim_check : ∀ (n : Fin 74) (k : Fin 32),
    k.val < 3 ∨ k.val > 28 ∨ 3*k.val+25 < n.val ∨
    3*k.val > 59+n.val ∨ 3*k.val+n.val < 37 ∨
    (n.val ≠ 1 ∧ (3*k.val = 59+n.val ∨ 3*k.val+n.val = 37)) →
    lane (rim n.val) k.val = 65535 := by
  decide +kernel

theorem support (q : Fin 3) (a b : Bool) (n k : Nat) (hn : n ≤ 73)
    (hk : k < 32)
    (outside : k < 3 ∨ k > 28 ∨ 3*k+25 < n ∨ 3*k > 59+n ∨ 3*k+n < 37 ∨
      (n ≠ 1 ∧ (3*k = 59+n ∨ 3*k+n = 37))) :
    lane (trace q a b n).2 k = 3 := by
  have h := at_time q a b n hn
  simp only [safe,Bool.and_eq_true,beq_iff_eq] at h
  have e := congrArg (fun x => lane x k) h.1
  rw [lane_and,lane_and,rim_check ⟨n,by omega⟩ ⟨k,hk⟩ outside,
      mask_lane,mask_lane,(constants ⟨k,hk⟩).2.1] at e
  exact e

/-- A reflected stripe update at the same site gives the opposite deviation,
    including when the unsigned sum uses a modular representative of a drive. -/
theorem opposite (u v old d : Int)
    (h : ((13+u+v)/3 - old + d) % 8 ≤ 6) :
    ((13+(6-u)+(6-v))/3 - (6-old) - d) % 8 = 6 - ((13+u+v)/3 - old + d) % 8 := by
  omega

theorem seam : ∀ (q : Fin 3) (a b : Bool),
    lane (trace q a b 1).2 12 = 4 ∧ lane (trace q a b 1).2 20 = 4 ∧
    (digit q a b 62 14 = 2 ∨ digit q a b 62 14 = 3) := by
  decide +kernel

end ReadersService

#print axioms ReadersService.lane_div
#print axioms ReadersService.lane_succ
#print axioms ReadersService.lane_zero
#print axioms ReadersService.lane_add
#print axioms ReadersService.lane_sub
#print axioms ReadersService.lane_scale
#print axioms ReadersService.lane_and
#print axioms ReadersService.lane_left
#print axioms ReadersService.lane_right
#print axioms ReadersService.mask_lane
#print axioms ReadersService.seven
#print axioms ReadersService.shift_nine
#print axioms ReadersService.constants
#print axioms ReadersService.lane_or
#print axioms ReadersService.mask_bound
#print axioms ReadersService.blank_bound
#print axioms ReadersService.shifts
#print axioms ReadersService.sum_lanes
#print axioms ReadersService.quotient
#print axioms ReadersService.tick_lanes
#print axioms ReadersService.bounded
#print axioms ReadersService.local_rule
#print axioms ReadersService.record
#print axioms ReadersService.whole
#print axioms ReadersService.at_time
#print axioms ReadersService.range_bound
#print axioms ReadersService.rim_check
#print axioms ReadersService.support
#print axioms ReadersService.opposite
#print axioms ReadersService.seam
