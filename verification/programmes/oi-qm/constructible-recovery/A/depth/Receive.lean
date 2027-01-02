import Std
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
/-!
One scheduled receiver and two ordinary incoming supplies. The packed
calculation is an accelerator for explicit arithmetic. The theorems
scalar_step and physical give the corresponding six-neighbour raw rule.
Time n is physical n-6. The coordinate w of the finite array stands for
axial position w-32. The native theorems use actual integer coordinates.
-/
namespace Receive
namespace Packed

-- Each group of 16 bits stores one digit. j runs fastest, then i, then w.

def size : Nat := 16*16*64
def mask : Nat := (1 <<< size)-1
def unit : Nat := mask / 65535

def head (bits count : Nat) :=
  (mask / ((1 <<< (bits*count))-1)) * ((1 <<< bits)-1)

def across (x bits count : Nat) : Nat :=
  let origin := head bits count
  let wrap := bits*(count-1)
  let top := origin <<< wrap
  (((x <<< bits) &&& (mask-origin)) + ((x >>> wrap) &&& origin)) +
    (((x >>> bits) &&& (mask-top)) + ((x <<< wrap) &&& top))

def tick (x y drive : Nat) : Nat :=
  let h := unit + across y 16 4 + across y 64 4 + across y 256 64
  let r := ((171*h) >>> 9) &&& (127*unit)
  (r + (8*unit-x) + drive) &&& (7*unit)

def atZ (k v : Nat) : Nat := v <<< (k * 256)
def both (w v : Nat) : Nat := atZ (32-w) v + atZ (32+w) v
def mark (p : Nat) : Nat := 1 <<< (p*16)
def stripe (d : Nat) : Nat := (mark 0 + mark 10)*d + (mark 7 + mark 13)*((8-d)%8)
def aux (d : Nat) : Nat := (mark 2 + mark 8)*d + (mark 5 + mark 15)*((8-d)%8)
def spare0 (r : Bool) (w : Nat) : Nat :=
  if r then atZ w (aux 7) + atZ (w + 2) (aux 1) else atZ w (aux 6)

def spare1 (r : Bool) (w : Nat) : Nat :=
  if r then atZ (w + 2) (aux 2) else atZ w (aux 7) + atZ (w+2) (aux 1)

def back0 (r : Bool) (w : Nat) : Nat :=
  if r then atZ w (aux 7) + atZ (w - 2) (aux 1) else atZ w (aux 6)

def back1 (r : Bool) (w : Nat) : Nat :=
  if r then atZ (w - 2) (aux 2) else atZ w (aux 7) + atZ (w-2) (aux 1)

-- At tick -6 the active receiver is blank. The auxiliary stripe holds
-- the arriving unasked zeros, their spares and the two dormant units.
def start0 (p q : Bool) : Nat :=
  (3*unit + both 6 (mark 8) + both 12 (aux 6) + spare0 p 50 + back0 q 14) &&& (7*unit)
def start1 (p q : Bool) : Nat :=
  (3*unit + both 11 (aux 7) + both 13 (aux 1) + spare1 p 49 + back1 q 15) &&& (7*unit)
def cmd (a b n : Nat) : Nat :=
  if n == 0 then both 2 (stripe 1) + both 4 (stripe 1)
  else if n == 1 then atZ 29 (stripe (1-a)) + atZ 35 (stripe (1-b))
  else if n == 4 then atZ 28 (stripe 1) + atZ 30 (stripe 7) +
     atZ 34 (stripe 1) + atZ 36 (stripe 7)
  else 0

-- A bound on the entire off-auxiliary disturbance. A separate test
-- keeps both axial ends blank, including on the auxiliary stripe.
def inside (w : Nat) : Nat := ((1 <<< ((2*w+1)*256))-1) <<< ((32-w)*256)
def leave : Nat := (mark 2 + mark 5 + mark 8 + mark 15) * (mask / ((1 <<< 256)-1))
def good (x n : Nat) : Bool :=
  let bound := (mask-7*leave) &&& (mask-inside ((20+n)/3))
  let edges := mask-inside 30
  (x &&& bound == 3*unit &&& bound) && (x &&& edges == 3*unit &&& edges)

def run (a b : Nat) (p q : Bool) : Nat → Nat × Nat × Bool
| 0 => (start0 p q, start1 p q, good (start0 p q) 0 && good (start1 p q) 0)
| n+1 =>
  let last := run a b p q n
  let y := tick last.1 last.2.1 (cmd a b n)
  (last.2.1, y, last.2.2 && good y (n+1))

def val (r k : Nat) : Nat := (r >>> (32*256+k*16)) % 8

def answer (a b : Nat) (p q : Bool) : Bool :=
  let h := run a b p q 38
  (val h.1 0 == 1+2*a+b) && h.2.2 &&
  (val (run a b p q 9).2.1 0 == 4-a) &&
  (val ((run a b p q 9).2.1 >>> (256*6)) 0 == 4-b)
/-- A lane is a 16-bit natural. Three low bits are used for a stored digit. -/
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
def slot (d c k : Nat) := k % (d*c)
def prev (d c k : Nat) :=
  if slot d c k < d then k + d*(c-1) else k-d
def next (d c k : Nat) :=
  if slot d c k < d*(c-1) then k+d else k-d*(c-1)

def axisOK (d c : Nat) : Prop :=
  ∀ k : Fin 1024,
    let w := d*(c-1)
    let h := head (16*d) c
    let top := h <<< (16*w)
    let f := slot d c k.val
    prev d c k.val < 1024 ∧ next d c k.val < 1024 ∧
    (d ≤ f → d ≤ k.val) ∧ (w ≤ f → w ≤ k.val) ∧
    lane h k.val = (if f < d then 65535 else 0) ∧
    lane (mask-h) k.val = (if f < d then 0 else 65535) ∧
    lane top k.val = (if f < w then 0 else 65535) ∧
    lane (mask-top) k.val = (if f < w then 65535 else 0)

def fits (x : Nat) : Prop := ∀ k, k < 1024 → lane x k ≤ 7

theorem one_side (a b x : Nat) (f : Nat → Nat) (hx : fits x)
    (h : ∀ k, k < 1024 → f k < 1024 ∧ lane a k + lane b k = lane x (f k))
    (k : Nat) (hk : k < 1024) : lane (a+b) k = lane x (f k) := by
  rw [lane_add, (h k hk).2]
  intro j hj
  rw [(h j (by omega)).2]
  have := hx _ (h j (by omega)).1
  omega

theorem both_sides (x d c : Nat) (ho : axisOK d c) (hx : fits x)
    (k : Nat) (hk : k < 1024) :
    lane (across x (16*d) c) k = lane x (prev d c k) + lane x (next d c k) := by
  let h := head (16*d) c
  let w := d*(c-1)
  let top := h <<< (16*w)
  let l := ((x <<< (16*d)) &&& (mask-h)) + ((x >>> (16*w)) &&& h)
  let r := ((x >>> (16*d)) &&& (mask-top)) + ((x <<< (16*w)) &&& top)
  have hl : ∀ i, i < 1024 → lane l i = lane x (prev d c i) := by
    intro i hi
    apply one_side _ _ x (prev d c) hx _ i hi
    intro j hj
    have ⟨e,_,u,_,a,b,_,_⟩ := ho ⟨j,hj⟩
    refine ⟨e, ?_⟩
    dsimp at a b u
    dsimp [h,w,prev]
    rw [lane_and, lane_and, a, b, lane_right, lane_left]
    by_cases g : slot d c j < d
    · simp [g, mask_lane]
    · simp [g, u (by omega), mask_lane]
  have hr : ∀ i, i < 1024 → lane r i = lane x (next d c i) := by
    intro i hi
    apply one_side _ _ x (next d c) hx _ i hi
    intro j hj
    have ⟨_,e,_,u,_,_,a,b⟩ := ho ⟨j,hj⟩
    refine ⟨e, ?_⟩
    dsimp at a b u
    dsimp [top,h,w,next]
    rw [lane_and, lane_and, a, b, lane_right, lane_left]
    by_cases g : slot d c j < d*(c-1)
    · simp [g, mask_lane]
    · simp [g, u (by omega), mask_lane]
  have ha : across x (16*d) c = l+r := by
    dsimp [l,r,h,w,top,across]
    rw [Nat.mul_assoc]
  rw [ha, lane_add, hl _ hk, hr _ hk]
  intro j hj
  rw [hl _ (by omega),hr _ (by omega)]
  have ⟨g,f,_⟩ := ho ⟨j,by omega⟩
  have hp := hx _ g
  have hn := hx _ f
  dsimp at hp hn
  omega

theorem axes : axisOK 1 4 ∧ axisOK 4 4 ∧ axisOK 16 64 := by
  unfold axisOK
  decide +kernel

theorem units : ∀ k : Fin 1024,
    lane unit k.val = 1 ∧ lane (7*unit) k.val = 7 ∧ lane (8*unit) k.val = 8 ∧
    lane (127*unit) k.val = 127 := by
  decide +kernel
def tight (x : Nat) := x &&& (7*unit) = x

theorem tightBound {x : Nat} (h : tight x) : fits x ∧ x ≤ 7*unit := by
  unfold tight at h
  refine ⟨?_, by rw [←h]; exact Nat.and_le_right⟩
  intro k hk
  rw [←h, lane_and, (units ⟨k,hk⟩).2.1]
  exact Nat.and_le_right

theorem masked (x : Nat) : tight (x &&& (7*unit)) := by
  unfold tight
  rw [Nat.and_assoc,Nat.and_self]

def pairAt (y d c k : Nat) := lane y (prev d c k) + lane y (next d c k)
def countAt (y k : Nat) := 1 + pairAt y 1 4 k + pairAt y 4 4 k + pairAt y 16 64 k
def total (y : Nat) := unit + across y 16 4 + across y 64 4 + across y 256 64

theorem pairBound (x d c : Nat) (ho : axisOK d c) (hx : fits x)
    (k : Nat) (hk : k < 1024) : pairAt x d c k ≤ 14 := by
  have a := hx _ (ho ⟨k,hk⟩).1
  have b := hx _ (ho ⟨k,hk⟩).2.1
  dsimp at a b
  unfold pairAt
  omega

theorem total_lanes (y : Nat) (hy : fits y)
    (k : Nat) (hk : k < 1024) : lane (total y) k = countAt y k ∧ countAt y k ≤ 43 := by
  have ⟨a,b,c⟩ := axes
  have hh : ∀ j, j < 1024 → lane (unit + across y 16 4) j = 1 + pairAt y 1 4 j := by
    intro j hj
    rw [lane_add, (units ⟨j,hj⟩).1, both_sides y _ _ a hy j hj]
    · rfl
    intro l hl
    have h := pairBound y _ _ a hy l (by omega)
    rw [(units ⟨l,by omega⟩).1, both_sides y _ _ a hy l (by omega)]
    unfold pairAt at h
    omega
  have hi : ∀ j, j < 1024 →
      lane (unit + across y 16 4 + across y 64 4) j =
      1 + pairAt y 1 4 j + pairAt y 4 4 j := by
    intro j hj
    rw [lane_add, hh j hj, both_sides y _ _ b hy j hj]
    · rfl
    intro l hl
    have h := pairBound y _ _ a hy l (by omega)
    have h' := pairBound y _ _ b hy l (by omega)
    rw [hh l (by omega), both_sides y _ _ b hy l (by omega)]
    unfold pairAt at h'
    omega
  constructor
  · unfold total
    rw [lane_add, hi k hk, both_sides y _ _ c hy k hk]
    · rfl
    intro l hl
    have h := pairBound y _ _ a hy l (by omega)
    have h' := pairBound y _ _ b hy l (by omega)
    have h'' := pairBound y _ _ c hy l (by omega)
    rw [hi l (by omega), both_sides y _ _ c hy l (by omega)]
    unfold pairAt at h''
    omega
  · have h := pairBound y _ _ a hy k hk
    have h' := pairBound y _ _ b hy k hk
    have h'' := pairBound y _ _ c hy k hk
    unfold countAt
    omega

def rounded (y : Nat) : Nat := ((171*total y) >>> 9) &&& (127*unit)

theorem rounded_lanes (y : Nat) (hy : fits y)
    (k : Nat) (hk : k < 1024) : lane (rounded y) k = countAt y k / 3 := by
  unfold rounded
  rw [lane_and, (units ⟨k,hk⟩).2.2.2, shift_nine, lane_scale, (total_lanes y hy k hk).1]
  · have h := (total_lanes y hy k hk).2
    omega
  intro j hj
  exact (total_lanes y hy j (by omega)).1.symm ▸ (total_lanes y hy j (by omega)).2

theorem tick_lanes (x y drive : Nat) (hx : tight x) (hy : tight y) (hd : tight drive)
    (k : Nat) (hk : k < 1024) :
    lane (tick x y drive) k =
      (countAt y k / 3 + 8 - lane x k + lane drive k) % 8 := by
  have ⟨sx,wx⟩ := tightBound hx
  have sy := (tightBound hy).1
  have sd := (tightBound hd).1
  have sub : ∀ j, j < 1024 → lane (8*unit-x) j = 8-lane x j := by
    intro j hj
    rw [lane_sub, (units ⟨j,hj⟩).2.2.1]
    · omega
    intro l hl
    rw [(units ⟨l,by omega⟩).2.2.1]
    have := sx l (by omega)
    omega
  have plus : ∀ j, j < 1024 →
      lane (rounded y + (8*unit-x)) j = countAt y j / 3 + (8-lane x j) := by
    intro j hj
    rw [lane_add, rounded_lanes y sy j hj, sub j hj]
    intro l hl
    rw [rounded_lanes y sy l (by omega), sub l (by omega)]
    have := (total_lanes y sy l (by omega)).2
    omega
  change lane ((rounded y + (8*unit-x) + drive) &&& (7*unit)) k = _
  rw [lane_and,(units ⟨k,hk⟩).2.1,seven,lane_add,plus k hk]
  · have := sx k hk
    omega
  intro l hl
  rw [plus l (by omega)]
  have := sd l (by omega)
  have := (total_lanes y sy l (by omega)).2
  omega
theorem all_answers : ∀ a b p q : Bool, answer a.toNat b.toNat p q = true := by
  decide +kernel
def index (w i j : Nat) := 16*w + 4*i + j

theorem ifEq {p : Prop} [Decidable p] {x y n : Nat}
    (hp : p → x=n) (hn : ¬p → y=n) : (if p then x else y) = n := by
  split
  · exact hp (by assumption)
  · exact hn (by assumption)

theorem grid (w i j : Nat) (hw : w < 64) (hi : i < 4) (hj : j < 4) :
    let k := index w i j
    prev 1 4 k = index w i ((j+3)%4) ∧
    next 1 4 k = index w i ((j+1)%4) ∧
    prev 4 4 k = index w ((i+3)%4) j ∧
    next 4 4 k = index w ((i+1)%4) j ∧
    prev 16 64 k = index ((w+63)%64) i j ∧
    next 16 64 k = index ((w+1)%64) i j := by
  simp only [prev,next,index,slot]
  repeat' constructor
  all_goals apply ifEq <;> intro <;> omega

theorem cmd_bound (a b : Bool) (n : Nat) : tight (cmd a.toNat b.toNat n) := by
  by_cases h : n < 5
  · have t : ∀ r s : Bool, ∀ k : Fin 5, tight (cmd r.toNat s.toNat k.val) := by
      unfold tight
      decide +kernel
    exact t a b ⟨n,h⟩
  · have h0 : n ≠ 0 := by omega
    have h1 : n ≠ 1 := by omega
    have h4 : n ≠ 4 := by omega
    simp [cmd,h0,h1,h4,tight]

theorem run_bound (a b : Nat) (p q : Bool) (n : Nat) :
    tight (run a b p q n).1 ∧ tight (run a b p q n).2.1 := by
  induction n with
  | zero => exact ⟨masked _,masked _⟩
  | succ n ih => exact ⟨ih.2, masked _⟩

def readAt (x w i j : Nat) := lane x (index w i j)

theorem scalar_step (a b p q : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) :
    let f := run a.toNat b.toNat p q
    let old := (f n).1
    let r := readAt (f n).2.1
    let drive := readAt (cmd a.toNat b.toNat n) w i j
    let m := 1 + (r w i ((j+3)%4) + r w i ((j+1)%4)) +
      (r w ((i+3)%4) j + r w ((i+1)%4) j) +
      (r ((w+63)%64) i j + r ((w+1)%64) i j)
    readAt (f (n+1)).2.1 w i j = (m/3+8-readAt old w i j+drive)%8 := by
  have ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩ := grid w i j hw hi hj
  have ⟨hx,hy⟩ := run_bound a.toNat b.toNat p q n
  have hk : index w i j < 1024 := by unfold index; omega
  have e := tick_lanes _ _ _ hx hy (cmd_bound a b n) _ hk
  unfold countAt pairAt at e
  rw [h₁,h₂,h₃,h₄,h₅,h₆] at e
  exact e

theorem result (a b p q : Bool) :
    readAt (run a.toNat b.toNat p q 38).1 32 0 0 = 1+2*a.toNat+b.toNat := by
  have ha := all_answers a b p q
  simp only [answer,Bool.and_eq_true,beq_iff_eq] at ha
  have he := ha.1.1.1
  have hl := (tightBound (run_bound a.toNat b.toNat p q 38).1).1 (index 32 0 0) (by decide)
  unfold readAt
  rw [← Nat.mod_eq_of_lt (by omega : lane (run a.toNat b.toNat p q 38).1 (index 32 0 0) < 8)]
  unfold lane
  rw [Nat.mod_mod_of_dvd _ (by decide : 8 ∣ 65536)]
  exact he
theorem mask_shape : ∀ k : Fin 1024,
    lane mask k.val = 65535 ∧ lane (3*unit) k.val = 3 ∧
    ((k.val/4+k.val)%4 ≠ 2 → lane (mask-7*leave) k.val = 65535) := by
  decide +kernel

theorem outside (w i j r : Nat) (hw : w < 64) (hi : i < 4) (hj : j < 4)
    (hr : r ≤ 30) (far : w+r < 32 ∨ 32+r < w) :
    lane (mask-inside r) (index w i j) = 65535 := by
  let k := index w i j
  have hk : k < 1024 := by unfold k index; omega
  have hl : lane (inside r) k = 0 := by
    unfold inside
    rw [show (32-r)*256 = 16*((32-r)*16) by omega, lane_left]
    split
    · rename_i h
      have hr' : (2*r+1)*256 ≤ 16*(k-(32-r)*16) := by
        unfold k index at *
        omega
      have hpos : 0 < 2^((2*r+1)*256) := Nat.pow_pos (by decide)
      have hp := Nat.pow_le_pow_right (n:=2) (by decide) hr'
      rw [lane, Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, Nat.div_eq_of_lt (by omega)]
    · rfl
  change lane _ k = _
  have hm := (mask_shape ⟨k,hk⟩).1
  rw [lane_sub,hl,hm]
  · have ha : ∀ u : Fin 31, inside u.val ≤ mask := by decide +kernel
    exact ha ⟨r,by omega⟩
  intro l hh
  rw [(mask_shape ⟨l,by omega⟩).1]
  unfold lane
  omega

theorem masked_read {x m k : Nat} (hk : k < 1024)
    (he : x &&& m = 3*unit &&& m) (hm : lane m k = 65535) : lane x k = 3 := by
  have e := congrArg (fun z => lane z k) he
  rw [lane_and, lane_and, hm, mask_lane, mask_lane] at e
  exact e.trans (mask_shape ⟨k,hk⟩).2.1

theorem silent (x n w i j : Nat) (hg : good x n = true)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) (hn : n ≤ 38)
    (h : (w+30 < 32 ∨ 62 < w) ∨
      ((i+j)%4 ≠ 2 ∧ (3*w+(20+n) < 96 ∨ 96+20+n < 3*w))) :
    readAt x w i j = 3 := by
  have hk : index w i j < 1024 := by unfold index; omega
  simp only [good,Bool.and_eq_true,beq_iff_eq] at hg
  rcases h with h|⟨hz,h⟩
  · apply masked_read hk hg.2
    exact outside w i j 30 hw hi hj (by omega) h
  · apply masked_read hk hg.1
    have hp := (mask_shape ⟨_,hk⟩).2.2
    have hz' : (index w i j / 4 + index w i j)%4 ≠ 2 := by
      have he : index w i j / 4 + index w i j = (i+j)+4*(5*w+i) := by
        unfold index
        omega
      rw [he, Nat.add_mul_mod_self_left]
      exact hz
    rw [lane_and,hp hz',outside w i j _ hw hi hj (by omega) (by omega)]
    rfl

theorem prefix_good (a b : Nat) (p q : Bool) (n m : Nat) (hm : m ≤ n)
    (h : (run a b p q n).2.2 = true) : good (run a b p q m).2.1 m = true := by
  induction n with
  | zero =>
    have : m = 0 := by omega
    subst m
    exact (Bool.and_eq_true _ _ |>.mp h).2
  | succ n ih =>
    change ((run a b p q n).2.2 && good (run a b p q (n+1)).2.1 (n+1)) = true at h
    have ⟨h₁,h₂⟩ := (Bool.and_eq_true _ _ |>.mp h)
    by_cases he : m = n+1
    · rw [he]; exact h₂
    · exact ih (by omega) h₁

theorem controller_quiet (a b p q : Bool) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) (hn : n ≤ 38)
    (h : (w+30 < 32 ∨ 62 < w) ∨
      ((i+j)%4 ≠ 2 ∧ (3*w+(20+n) < 96 ∨ 96+20+n < 3*w))) :
    readAt (run a.toNat b.toNat p q n).2.1 w i j = 3 := by
  have ha := all_answers a b p q
  simp only [answer,Bool.and_eq_true,beq_iff_eq] at ha
  exact silent _ _ _ _ _ (prefix_good _ _ _ _ 38 n hn ha.1.1.2) hw hi hj hn h

def fan (a b : Nat) (p q : Bool) : Bool :=
  let state := run a b p q 37
  let reduced := state.2.1 &&& (mask - atZ 32 7)
  let altered := tick state.1 (reduced + atZ 32 3) 0
  let actual := (run a b p q 38).2.1
  let check := fun k =>
    (val actual k == (if a+b == 0 then 2 else if a+b == 2 then 5+p.toNat else 3)) &&
    (val altered k == (if a+b == 2 then 5 else 3+(1-a)*b*q.toNat))
  check 4 && check 12

theorem fanout : ∀ a b p q : Bool, fan a.toNat b.toNat p q = true := by decide +kernel
/-- The launch additions occupy four arm positions and two centres. -/
theorem cmd_out (a b : Bool) (n w i j : Nat) (hw : w < 64) (hi : i < 4)
    (hj : j < 4) (hz : w+4 < 32 ∨ 36 < w) :
    readAt (cmd a.toNat b.toNat n) w i j = 0 := by
  have h : cmd a.toNat b.toNat n &&& (mask-inside 4) = 0 := by
    by_cases he : n < 5
    · have t : ∀ r s : Bool, ∀ k : Fin 5,
          cmd r.toNat s.toNat k.val &&& (mask-inside 4) = 0 := by decide +kernel
      exact t a b ⟨n,he⟩
    · have h0 : n ≠ 0 := by omega
      have h1 : n ≠ 1 := by omega
      have h4 : n ≠ 4 := by omega
      simp [cmd,h0,h1,h4]
  have e := congrArg (fun z => lane z (index w i j)) h
  rw [lane_and, outside w i j 4 hw hi hj (by decide) hz, mask_lane] at e
  unfold readAt
  rw [e,lane_div]
  simp

structure Shot where
  a : Bool
  b : Bool
  p : Bool
  q : Bool

def word (s : Shot) (n : Nat) := (run s.a.toNat s.b.toNat s.p s.q n).1
def pulse (s : Shot) (n : Nat) := cmd s.a.toNat s.b.toNat n

theorem word_bounded (s : Shot) (n : Nat) : fits (word s n) :=
  (tightBound (run_bound s.a.toNat s.b.toNat s.p s.q n).1).1

theorem word_silent (s : Shot) (n w i j : Nat)
    (hw : w < 64) (hi : i < 4) (hj : j < 4) (hn : n ≤ 39)
    (h : (w+30 < 32 ∨ 62 < w) ∨
      ((i+j)%4 ≠ 2 ∧ (3*w+(19+n) < 96 ∨ 96+19+n < 3*w))) :
    readAt (word s n) w i j = 3 := by
  cases n with
  | zero =>
    have h0 : ∀ p q : Bool, good (start0 p q) 0 = true := by decide +kernel
    apply silent (start0 s.p s.q) 0 _ _ _ (h0 s.p s.q) hw hi hj (by decide)
    omega
  | succ n =>
    apply controller_quiet s.a s.b s.p s.q n _ _ _ hw hi hj (by omega)
    omega

end Packed

namespace Native
open Packed

abbrev Field := Nat → Int → Int → Int → Int

def pos (w : Int) := (w+32).toNat
def side (i : Int) := (i%4).toNat

def profile (s : Shot) : Field := fun n i j w =>
  if -32 ≤ w ∧ w < 32 then
    (readAt (word s n) (pos w) (side i) (side j) : Int)
  else 3

def drive (s : Shot) : Field := fun n i j w =>
  if -32 ≤ w ∧ w < 32 then
    (readAt (pulse s n) (pos w) (side i) (side j) : Int)
  else 0

theorem quiet (s : Shot) (n : Nat) (i j w : Int) (hn : n ≤ 39)
    (h : (w < -30 ∨ 30 < w) ∨
      ((i+j)%4 ≠ 2 ∧ (3*w > (n:Int)+19 ∨ -3*w > (n:Int)+19))) :
    profile s n i j w = 3 := by
  unfold profile
  split
  · have hm : (side i + side j)%4 = (i+j)%4 := by
      unfold side
      omega
    rw [word_silent s n _ _ _ (by unfold pos; omega)
        (by unfold side; omega) (by unfold side; omega) hn]
    · rfl
    unfold pos
    omega
  · rfl

theorem outDrive (s : Shot) (n : Nat) (i j w : Int) (hw : w < -4 ∨ w > 4) :
    drive s n i j w = 0 := by
  unfold drive pulse
  split
  · rw [cmd_out s.a s.b n _ _ _ (by unfold pos; omega)
        (by unfold side; omega) (by unfold side; omega) (by unfold pos; omega)]
    rfl
  · rfl

theorem onGrid (s : Shot) (n : Nat) (i j w : Int) (hw : -32 ≤ w ∧ w < 32) :
    profile s n i j w = readAt (word s n) (pos w) (side i) (side j) := by
  simp [profile,hw]

theorem wrapped (s : Shot) (n : Nat) (i j w : Int) (hw : -33 ≤ w ∧ w ≤ 32) (hn : n ≤ 39) :
    profile s n i j w =
      readAt (word s n) ((w+32)%64).toNat (side i) (side j) := by
  by_cases h : -32 ≤ w ∧ w < 32
  · rw [onGrid s n _ _ _ h, show ((w+32)%64).toNat = pos w by unfold pos; omega]
  rw [quiet s n i j w hn (by omega),
      word_silent s n _ _ _ (by omega) (by unfold side; omega) (by unfold side; omega) hn]
  · rfl
  omega

def neighbours (z : Field) (n : Nat) (i j w : Int) :=
  (z n i (j-1) w + z n i (j+1) w) + (z n (i-1) j w + z n (i+1) j w) +
    (z n i j (w-1) + z n i j (w+1))

def Law (z d : Field) : Prop :=
  ∀ (n : Nat), n ≤ 37 → ∀ (i j w : Int),
    z (n+2) i j w = ((1 + neighbours z (n+1) i j w) / 3 -
      z n i j w + d n i j w) % 8

theorem physical (s : Shot) : Law (profile s) (drive s) := by
  intro n hn i j w
  unfold neighbours
  by_cases hw : -32 ≤ w ∧ w < 32
  · have hi : side i < 4 := by unfold side; omega
    have hj : side j < 4 := by unfold side; omega
    have hz : pos w < 64 := by unfold pos; omega
    have he := scalar_step s.a s.b s.p s.q n _ _ _ hz hi hj
    have hb := word_bounded s n (index (pos w) (side i) (side j)) (by unfold index; omega)
    change readAt (word s n) (pos w) (side i) (side j) ≤ 7 at hb
    rw [onGrid s _ _ _ _ hw, onGrid s n _ _ _ hw, onGrid s (n+1) i (j-1) _ hw,
      onGrid s (n+1) i (j+1) _ hw, onGrid s (n+1) (i-1) j _ hw,
      onGrid s (n+1) (i+1) j _ hw, wrapped s (n+1) i j (w-1) (by omega) (by omega),
      wrapped s (n+1) i j (w+1) (by omega) (by omega)]
    rw [show side (i-1) = (side i+3)%4 by unfold side; omega,
        show side (i+1) = (side i+1)%4 by unfold side; omega,
        show side (j-1) = (side j+3)%4 by unfold side; omega,
        show side (j+1) = (side j+1)%4 by unfold side; omega,
        show ((w-1+32)%64).toNat = (pos w+63)%64 by unfold pos; omega,
        show ((w+1+32)%64).toNat = (pos w+1)%64 by unfold pos; omega]
    simp only [drive,if_pos hw,pulse]
    have hs : readAt (word s (n+2)) (pos w) (side i) (side j) =
        ((1 + (readAt (word s (n+1)) (pos w) (side i) ((side j+3)%4) +
               readAt (word s (n+1)) (pos w) (side i) ((side j+1)%4)) +
          (readAt (word s (n+1)) (pos w) ((side i+3)%4) (side j) +
           readAt (word s (n+1)) (pos w) ((side i+1)%4) (side j)) +
          (readAt (word s (n+1)) ((pos w+63)%64) (side i) (side j) +
           readAt (word s (n+1)) ((pos w+1)%64) (side i) (side j)))/3 +
          8 - readAt (word s n) (pos w) (side i) (side j) +
          readAt (cmd s.a.toNat s.b.toNat n) (pos w) (side i) (side j)) % 8 := he
    omega
  · rw [quiet s (n+2) _ _ _ (by omega) (by omega), quiet s n _ _ _ (by omega) (by omega),
        outDrive s n _ _ _ (by omega)]
    repeat' rw [quiet s (n+1) _ _ _ (by omega) (by omega)]
    rfl
/-- A residual field in deviations from 3. No assumptions on length,
direction, or data count are needed once these properties hold. -/
structure Outgoing (r : Field) : Prop where
  move : Law (fun n i j w => 3 + r n i j w) (fun _ _ _ _ => 0)
  signed : ∀ n i j w, (i+j)%4 ≠ 0 → r n i j w = 0
  cancel : ∀ n i j w, (r n i (j-1) w + r n i (j+1) w) +
    (r n (i-1) j w + r n (i+1) j w) = 0
  far : ∀ (n : Nat) i j w, 3*w < (n:Int)+26 → -3*w < (n:Int)+26 → r n i j w = 0

def join (s : Shot) (r : Field) : Field := fun n i j w => profile s n i j w + r n i j w

theorem combine (s : Shot) {r : Field} (hr : Outgoing r) : Law (join s r) (drive s) := by
  intro n hn i j w
  have hp := physical s n hn i j w
  have ho := hr.move n hn i j w
  have hc := hr.cancel (n+1) i j w
  simp only [join,neighbours]
  simp only [neighbours] at hp ho
  by_cases axis : (i+j)%4 = 0
  · by_cases far : 3*w ≥ (n:Int)+24 ∨ -3*w ≥ (n:Int)+24
    · have hz : (i+j)%4 ≠ 2 := by omega
      rw [quiet s (n+2) _ _ _ (by omega) (by omega),
          quiet s n _ _ _ (by omega) (by omega),outDrive s n _ _ _ (by omega)]
      repeat' rw [quiet s (n+1) _ _ _ (by omega) (by omega)]
      exact ho
    · rw [hr.far (n+2) _ _ _ (by omega) (by omega),
          hr.far n _ _ _ (by omega) (by omega)]
      repeat' rw [hr.far (n+1) _ _ _ (by omega) (by omega)]
      omega
  · rw [hr.signed (n+2) _ _ _ axis, hr.signed n _ _ _ axis,
        hr.signed (n+1) i j (w-1) axis, hr.signed (n+1) i j (w+1) axis]
    omega

theorem same (x y d : Field) (hx : Law x d) (hy : Law y d)
    (h₀ : x 0 = y 0) (h₁ : x 1 = y 1) (n : Nat) (hn : n ≤ 38) :
    x n = y n ∧ x (n+1) = y (n+1) := by
  induction n with
  | zero => exact ⟨h₀,h₁⟩
  | succ n ih =>
    have ⟨ha,hb⟩ := ih (by omega)
    refine ⟨hb, ?_⟩
    funext i j w
    rw [hx n (by omega), hy n (by omega), ha]
    unfold neighbours
    rw [hb]

/-- The arrays at 0 and 1 here denote physical ticks -6 and -5. -/
theorem joint_after (s : Shot) {r z : Field} (hr : Outgoing r)
    (hz : Law z (drive s))
    (h₀ : z 0 = join s r 0) (h₁ : z 1 = join s r 1) :
    z 38 0 0 0 = 1 + 2*(s.a.toNat:Int) + (s.b.toNat:Int) := by
  rw [(same _ _ _ hz (combine s hr) h₀ h₁ 38 (by decide)).1]
  unfold join
  rw [hr.far 38 0 0 0 (by decide) (by decide),Int.add_zero,
      onGrid s 38 _ _ _ (by decide)]
  change (readAt (run s.a.toNat s.b.toNat s.p s.q 38).1 32 0 0 : Int) = _
  rw [result]
  omega
/-- The ordinary origin is preserved, as is the leading read at six.
The later local output is computed by one more free update. -/
theorem first_and_use (a b p q : Bool) :
    let s : Shot := ⟨a,b,p,q⟩
    readAt (word s 10) 32 0 0 = 4-a.toNat ∧
    readAt (word s 10) 38 0 0 = 4-b.toNat ∧
    (readAt (word s 39) 32 1 0 =
        if a.toNat+b.toNat = 0 then 2 else if a.toNat+b.toNat = 2 then 5+p.toNat else 3) := by
  cases a <;> cases b <;> cases p <;> cases q <;> decide +kernel

def mirror (f : Field) : Field := fun n i j w => f n i j (-w)
def orient (right : Bool) (f : Field) : Field := if right then mirror f else f

theorem orient_law (right : Bool) {z d : Field} (h : Law z d) :
    Law (orient right z) (orient right d) := by
  cases right
  · exact h
  intro n hn i j w
  have h0 := h n hn i j (-w)
  simp only [orient,if_true,mirror,neighbours] at *
  rw [show -(w-1) = -w+1 by omega, show -(w+1) = -w-1 by omega, Int.add_comm (z _ _ _ (-w+1))]
  exact h0

theorem use_after (right : Bool) (s : Shot) {r z : Field} (hr : Outgoing r)
    (hz : Law z (orient right (drive s)))
    (h₀ : z 0 = orient right (join s r) 0) (h₁ : z 1 = orient right (join s r) 1) :
    z 10 0 0 0 = 4-(s.a.toNat:Int) ∧
    z 10 0 0 (if right then -6 else 6) = 4-(s.b.toNat:Int) ∧
    z 38 0 0 0 = 1+2*(s.a.toNat:Int)+(s.b.toNat:Int) ∧
    (z 39 1 0 0 = if s.a.toNat+s.b.toNat = 0 then 2 else
                      if s.a.toNat+s.b.toNat = 2 then 5+s.p.toNat else 3) := by
  have hc := combine s hr
  have hh := same _ _ _ hz (orient_law right hc) h₀ h₁
  have hu := joint_after s hr hc rfl rfl
  have hA : profile s 10 0 0 0 = (readAt (word s 10) 32 0 0 : Int) := onGrid _ _ _ _ _ (by decide)
  have hB : profile s 10 0 0 6 = (readAt (word s 10) 38 0 0 : Int) := onGrid _ _ _ _ _ (by decide)
  have hD : profile s 39 1 0 0 = (readAt (word s 39) 32 1 0 : Int) := onGrid _ _ _ _ _ (by decide)
  have ⟨a,b,c⟩ := first_and_use s.a s.b s.p s.q
  have ha : join s r 10 0 0 0 = 4-(s.a.toNat:Int) := by
    rw [join,hr.far 10 0 0 0 (by decide) (by decide),hA]
    rw [show readAt (word s 10) 32 0 0 = 4-s.a.toNat from a]
    cases s.a <;> decide
  have hb : join s r 10 0 0 6 = 4-(s.b.toNat:Int) := by
    rw [join,hr.far 10 0 0 6 (by decide) (by decide),hB]
    rw [show readAt (word s 10) 38 0 0 = 4-s.b.toNat from b]
    cases s.b <;> decide
  have hd : join s r 39 1 0 0 = if s.a.toNat+s.b.toNat = 0 then 2 else
                           if s.a.toNat+s.b.toNat = 2 then 5+s.p.toNat else 3 := by
    have he := c
    change readAt (word s 39) 32 1 0 = _ at he
    rw [join,hr.far 39 1 0 0 (by decide) (by decide),hD,he]
    split <;> first | rfl | split <;> omega
  rw [(hh 10 (by decide)).1, (hh 38 (by decide)).1, (hh 38 (by decide)).2]
  cases right <;> exact ⟨ha,hb,hu,hd⟩
end Native
end Receive
