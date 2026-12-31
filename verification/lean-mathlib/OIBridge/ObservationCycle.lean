import Mathlib.Data.Nat.Bitwise

/-!
# One observation cycle of the rounded rule on `ℤ³`, `q = 8`

Rule: `Z (j+2) = ((sum of the six neighbours of Z (j+1) + 1) / 3 - Z j) % 8`, background `3`.  The device consists of four
oscillators at the layers `0, 30, 31, 35` of one line `x + y = 0`; the signal is a reference pulse, a data pulse at the gap `360`
or `366`, and a query pulse.  `observer` : for every launch time `T` and both messages the device returns to its idle state after
the cycle, three pulses leave, and in between the cell `(0, 0, -4)` shows which message was sent.

The first part reduces the rule on a line to a row of integers and a row to one natural number, and proves both reductions; the
eight cases (`T mod 4`, message) are then evaluated by the kernel (`quick_all`).
-/
namespace Obs

/-- rounding used by the lattice rule -/
def R (m : Int) : Int := (m + 1) / 3

def pack : List Nat → Nat
  | [] => 0
  | x :: xs => 65536 * pack xs + x

def ones : Nat → Nat
  | 0 => 0
  | n+1 => 65536 * ones n + 1

theorem land_split (x y X Y : Nat) (hx : x < 65536) (hy : y < 65536) :
    (65536 * X + x) &&& (65536 * Y + y) = 65536 * (X &&& Y) + (x &&& y) := by
  have hxy : x &&& y < 2^16 := Nat.lt_of_le_of_lt Nat.and_le_left hx
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and, show (65536:Nat) = 2^16 from rfl,
    Nat.testBit_two_pow_mul_add X hx, Nat.testBit_two_pow_mul_add Y hy,
    Nat.testBit_two_pow_mul_add _ hxy]
  by_cases h : j < 16 <;> simp [h, Nat.testBit_and]

theorem third_small : ∀ x, x < 64 → x * 171 / 512 = x / 3 := by decide
theorem and127 : ∀ x, x < 64 → (x * 171 / 512) &&& 127 = x / 3 := by decide

/-- fieldwise division by three -/
theorem pack_third (xs : List Nat) (h : ∀ x ∈ xs, x < 64) :
    (pack xs * 171 / 512) &&& (127 * ones xs.length) = pack (xs.map (· / 3)) := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ih := ih (fun y hy => h y (by simp [hy]))
    simp only [pack, ones, List.length_cons, List.map_cons]
    -- split off the lowest field
    have e1 : (65536 * pack xs + x) * 171 / 512
        = 65536 * (pack xs * 171 / 512) + (128 * (pack xs * 171 % 512) + x * 171 / 512) := by omega
    have b1 : 128 * (pack xs * 171 % 512) + x * 171 / 512 < 65536 := by omega
    have e2 : 127 * (65536 * ones xs.length + 1) = 65536 * (127 * ones xs.length) + 127 := by omega
    rw [e1, e2, land_split _ _ _ _ b1 (by omega), ih]
    congr 1
    have e3 : (127:Nat) = 2^7 - 1 := rfl
    rw [e3, Nat.and_two_pow_sub_one_eq_mod]
    have := third_small x hx
    omega

theorem and_fff0 : ∀ x, x < 64 → x &&& 65520 = 0 → x < 16 := by decide

/-- a masked zero test bounds every field -/
theorem pack_bound (xs : List Nat) (h : ∀ x ∈ xs, x < 60)
    (hz : (pack xs + 4 * ones xs.length) &&& (65520 * ones xs.length) = 0) :
    ∀ x ∈ xs, x ≤ 11 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    simp only [pack, ones, List.length_cons] at hz
    have e1 : 65536 * pack xs + x + 4 * (65536 * ones xs.length + 1)
        = 65536 * (pack xs + 4 * ones xs.length) + (x + 4) := by omega
    have e2 : 65520 * (65536 * ones xs.length + 1) = 65536 * (65520 * ones xs.length) + 65520 := by omega
    rw [e1, e2, land_split _ _ _ _ (by omega) (by omega)] at hz
    have hz1 : (x + 4) &&& 65520 = 0 := by omega
    have hz2 : (pack xs + 4 * ones xs.length) &&& (65520 * ones xs.length) = 0 := by omega
    have := and_fff0 (x+4) (by omega) hz1
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · omega
    · exact ih (fun y hy => h y (by simp [hy])) hz2 y hy

theorem and_16 : ∀ x, x < 12 → (x + 11) &&& 16 = 16 → 5 ≤ x := by decide

theorem pack_lower (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 11)
    (hz : (pack xs + 11 * ones xs.length) &&& (16 * ones xs.length) = 16 * ones xs.length) :
    ∀ x ∈ xs, 5 ≤ x := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    simp only [pack, ones, List.length_cons] at hz
    have e1 : 65536 * pack xs + x + 11 * (65536 * ones xs.length + 1)
        = 65536 * (pack xs + 11 * ones xs.length) + (x + 11) := by omega
    have e2 : 16 * (65536 * ones xs.length + 1) = 65536 * (16 * ones xs.length) + 16 := by omega
    rw [e1, e2, land_split _ _ _ _ (by omega) (by omega)] at hz
    have hs : (x + 11) &&& 16 ≤ 16 := Nat.and_le_right
    have hz1 : (x + 11) &&& 16 = 16 := by omega
    have hz2 : (pack xs + 11 * ones xs.length) &&& (16 * ones xs.length) = 16 * ones xs.length := by omega
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · exact and_16 y (by omega) hz1
    · exact ih (fun y hy => h y (by simp [hy])) hz2 y hy

theorem pack_add : ∀ (xs ys : List Nat), xs.length = ys.length → ∀ c,
    pack (List.zipWith (fun l r => l + r + c) xs ys) = pack xs + pack ys + c * ones xs.length
  | [], [], _, c => by simp [pack, ones]
  | x :: xs, y :: ys, h, c => by
    have ih := pack_add xs ys (by simpa using h) c
    simp only [List.zipWith_cons_cons, pack, List.length_cons, ones, ih, Nat.mul_add, Nat.mul_one]
    have : c * (65536 * ones xs.length) = 65536 * (c * ones xs.length) := by
      rw [Nat.mul_left_comm]
    omega

theorem pack_sub : ∀ (xs as : List Nat), xs.length = as.length → (∀ x ∈ as, x ≤ 11) →
    (∀ x ∈ xs, 5 ≤ x) →
    pack (List.zipWith (fun s a => s + 6 - a) xs as) + pack as = pack xs + 6 * ones xs.length
  | [], [], _, _, _ => by simp [pack, ones]
  | x :: xs, a :: as, h, ha, hx => by
    have ih := pack_sub xs as (by simpa using h) (fun y hy => ha y (by simp [hy]))
      (fun y hy => hx y (by simp [hy]))
    have h1 := ha a (by simp)
    have h2 := hx x (by simp)
    simp only [List.zipWith_cons_cons, pack, List.length_cons, ones]
    omega

theorem pack_concat (xs : List Nat) (y : Nat) :
    pack (xs ++ [y]) = pack xs + y * 65536 ^ xs.length := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih =>
    simp only [List.cons_append, pack, ih, List.length_cons, Nat.pow_succ, Nat.mul_add]
    have : 65536 * (y * 65536 ^ xs.length) = y * (65536 ^ xs.length * 65536) := by
      rw [Nat.mul_comm (65536 ^ xs.length), Nat.mul_left_comm]
    omega

/-- one update of a row; value 8 codes displacement 0, also outside the row -/
def stepL (a b : List Nat) : List Nat :=
  List.zipWith (fun s x => s + 6 - x)
    ((List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8])).map (· / 3)) a

/-- the same update on packed rows; `o = ones n`, `h = 8 * 65536^(n-1)` -/
def stepN (o h A B : Nat) : Nat :=
  let U := (65536 * B + 8 - 65536 * h) + (B / 65536 + h) + 15 * o
  ((U * 171 / 512) &&& (127 * o)) + 6 * o - A

def okN (o h B : Nat) : Bool :=
  B % 65536 == 8 && Nat.ble h B && Nat.blt B (h + h / 8) &&
    ((B + 4 * o) &&& (65520 * o)) == 0 && ((B + 11 * o) &&& (16 * o)) == 16 * o

theorem pack_lt (xs : List Nat) (h : ∀ x ∈ xs, x < 65536) : pack xs < 65536 ^ xs.length := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih =>
    have := ih (fun y hy => h y (by simp [hy]))
    have := h x (by simp)
    simp only [pack, List.length_cons, Nat.pow_succ]
    omega

/-- what the numerical test guarantees -/
structure Good (n : Nat) (b : List Nat) : Prop where
  len : b.length = n + 1
  bd : ∀ x ∈ b, x ≤ 11
  lb : ∀ x ∈ b, 5 ≤ x
  hd : b.head? = some 8
  la : ∃ c, b = c ++ [8]

theorem good_of_ok (n : Nat) (b : List Nat) (hl : b.length = n + 1) (hb : ∀ x ∈ b, x < 60)
    (h : okN (ones (n+1)) (8 * 65536 ^ n) (pack b) = true) : Good n b := by
  simp only [okN, Bool.and_eq_true, beq_iff_eq, Nat.ble_eq, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  have hbd := pack_bound b hb (by rw [hl]; exact h4)
  refine ⟨hl, hbd, ?_, ?_, ?_⟩
  · exact pack_lower b hbd (by rw [hl]; exact h5)
  · cases b with
    | nil => simp at hl
    | cons x xs =>
      have := hb x (by simp)
      simp only [pack] at h1
      have : x = 8 := by omega
      simp [this]
  · have hne : b ≠ [] := by intro h; simp [h] at hl
    have e := List.dropLast_concat_getLast hne
    refine ⟨b.dropLast, ?_⟩
    have hy := hb (b.getLast hne) (List.getLast_mem hne)
    have hd : b.dropLast.length = n := by simp [hl]
    have hp := pack_lt b.dropLast (fun x hx => by
      have := hb x (List.dropLast_subset _ hx); omega)
    rw [hd] at hp
    have hc := pack_concat b.dropLast (b.getLast hne)
    rw [e, hd] at hc
    rw [hc] at h2 h3
    have h3' : pack b.dropLast + b.getLast hne * 65536 ^ n < 9 * 65536 ^ n := by
      have : 8 * 65536 ^ n / 8 = 65536 ^ n := by omega
      omega
    generalize 65536 ^ n = K at *
    generalize b.getLast hne = y at *
    have : y = 8 := by
      rcases Nat.lt_trichotomy y 8 with h | h | h
      · exfalso
        have : y * K ≤ 7 * K := Nat.mul_le_mul_right K (by omega)
        omega
      · exact h
      · exfalso
        have : 9 * K ≤ y * K := Nat.mul_le_mul_right K (by omega)
        omega
    subst this
    exact e.symm

theorem zip_len (_a b : List Nat) (n : Nat) (hb : Good n b) :
    (List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8])).length = n + 1 := by
  simp [hb.len]

theorem mem_zip (f : Nat → Nat → Nat) (P : Nat → Prop) : ∀ (xs ys : List Nat),
    (∀ x ∈ xs, ∀ y ∈ ys, P (f x y)) → ∀ z ∈ List.zipWith f xs ys, P z
  | [], _, _, z, hz => by simp at hz
  | _ :: _, [], _, z, hz => by simp at hz
  | x :: xs, y :: ys, h, z, hz => by
    simp only [List.zipWith_cons_cons, List.mem_cons] at hz
    rcases hz with rfl | hz
    · exact h x (by simp) y (by simp)
    · exact mem_zip f P xs ys (fun x hx y hy => h x (by simp [hx]) y (by simp [hy])) z hz

theorem stepN_eq (n : Nat) (a b : List Nat) (ha : Good n a) (hb : Good n b) :
    stepN (ones (n+1)) (8 * 65536 ^ n) (pack a) (pack b) = pack (stepL a b) := by
  have hzl := zip_len a b n hb
  have hlt : ∀ x ∈ List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8]), x < 64 := by
    apply mem_zip (fun l r => l + r + 15) (· < 64)
    intro x hx y hy
    have h1 : x ≤ 11 := by
      rcases List.mem_cons.1 hx with rfl | hx
      · omega
      · exact hb.bd x (List.dropLast_subset _ hx)
    have h2 : y ≤ 11 := by
      rcases List.mem_append.1 hy with hy | hy
      · exact hb.bd y (List.mem_of_mem_tail hy)
      · simp at hy; omega
    show x + y + 15 < 64
    omega
  have hge : ∀ x ∈ (List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8])).map (· / 3), 5 ≤ x := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    have : 15 ≤ y := mem_zip (fun l r => l + r + 15) (15 ≤ ·) _ _ (fun x _ y _ => Nat.le_add_left _ _) y hy
    show 5 ≤ y / 3
    omega
  have h3 := pack_third _ hlt
  rw [hzl] at h3
  have h4 := pack_sub ((List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8])).map (· / 3)) a
    (by rw [List.length_map, hzl, ha.len]) ha.bd hge
  rw [List.length_map, hzl] at h4
  have h5 := pack_add (8 :: b.dropLast) (b.tail ++ [8]) (by simp [hb.len]) 15
  obtain ⟨c, hc⟩ := hb.la
  have hcl : c.length = n := by have := hb.len; simp [hc] at this; exact this
  have h6 : pack b = pack b.dropLast + 8 * 65536 ^ n := by
    rw [hc, List.dropLast_concat, pack_concat, hcl]
  have h7 : 65536 * pack b.tail + 8 = pack b := by
    cases b with
    | nil => have := hb.len; simp at this
    | cons x xs =>
      have := hb.hd
      simp at this
      simp [pack, this]
  have h8 : pack (b.tail ++ [8]) = pack b.tail + 8 * 65536 ^ n := by
    rw [pack_concat]; simp [hb.len]
  have h9 : (8 :: b.dropLast).length = n + 1 := by simp [hb.len]
  rw [h9, h8, pack] at h5
  have hU : 65536 * pack b + 8 - 65536 * (8 * 65536 ^ n) + (pack b / 65536 + 8 * 65536 ^ n) + 15 * ones (n+1)
      = pack (List.zipWith (fun l r => l + r + 15) (8 :: b.dropLast) (b.tail ++ [8])) := by
    rw [h5]; omega
  unfold stepN stepL
  simp only [hU, h3]
  omega

theorem stepL_len (n : Nat) (a b : List Nat) (ha : Good n a) (hb : Good n b) :
    (stepL a b).length = n + 1 := by
  simp [stepL, ha.len, hb.len]

theorem stepL_lt (n : Nat) (a b : List Nat) (hb : Good n b) :
    ∀ x ∈ stepL a b, x < 60 := by
  unfold stepL
  apply mem_zip (fun s x => s + 6 - x) (· < 60)
  intro s hs y _
  obtain ⟨z, hz, rfl⟩ := List.mem_map.1 hs
  have : z < 64 := by
    refine mem_zip (fun l r => l + r + 15) (· < 64) _ _ ?_ z hz
    intro x hx y hy
    have h1 : x ≤ 11 := by
      rcases List.mem_cons.1 hx with rfl | hx
      · omega
      · exact hb.bd x (List.dropLast_subset _ hx)
    have h2 : y ≤ 11 := by
      rcases List.mem_append.1 hy with hy | hy
      · exact hb.bd y (List.mem_of_mem_tail hy)
      · simp at hy; omega
    show x + y + 15 < 64
    omega
  show z / 3 + 6 - y < 60
  omega

/-- packed run with a validity test at every update -/
def runN (o h : Nat) : Nat → Nat → Nat → Option (Nat × Nat)
  | 0, A, B => some (A, B)
  | k+1, A, B =>
    match stepN o h A B with
    | 0 => none
    | C+1 => if okN o h (C+1) then runN o h k B (C+1) else none

def runL : Nat → List Nat → List Nat → List Nat × List Nat
  | 0, a, b => (a, b)
  | k+1, a, b => runL k b (stepL a b)

/-- every state on a run is good -/
def AllGood (n k : Nat) (a b : List Nat) : Prop := ∀ j ≤ k, Good n (runL j a b).1 ∧ Good n (runL j a b).2

theorem runN_sound (n : Nat) : ∀ (k : Nat) (a b : List Nat) (A' B' : Nat), Good n a → Good n b →
    runN (ones (n+1)) (8 * 65536 ^ n) k (pack a) (pack b) = some (A', B') →
    pack (runL k a b).1 = A' ∧ pack (runL k a b).2 = B' ∧ AllGood n k a b
  | 0, a, b, A', B', ha, hb, h => by
    simp only [runN, Option.some.injEq, Prod.mk.injEq] at h
    refine ⟨h.1, h.2, ?_⟩
    intro j hj
    have : j = 0 := by omega
    subst this
    exact ⟨ha, hb⟩
  | k+1, a, b, A', B', ha, hb, h => by
    rw [runN, stepN_eq n a b ha hb] at h
    split at h
    · simp at h
    · rename_i C hC
      split at h
      · rename_i hok
        have hC : pack (stepL a b) = C + 1 := hC
        rw [← hC] at hok h
        have hg := good_of_ok n (stepL a b) (stepL_len n a b ha hb) (stepL_lt n a b hb) hok
        obtain ⟨h1, h2, h3⟩ := runN_sound n k b (stepL a b) A' B' hb hg h
        refine ⟨h1, h2, ?_⟩
        intro j hj
        cases j with
        | zero => exact ⟨ha, hb⟩
        | succ j => exact h3 j (by omega)
      · simp at h

theorem pack_inj : ∀ (xs ys : List Nat), xs.length = ys.length → (∀ x ∈ xs, x < 65536) →
    (∀ y ∈ ys, y < 65536) → pack xs = pack ys → xs = ys
  | [], [], _, _, _, _ => rfl
  | x :: xs, y :: ys, hl, hx, hy, h => by
    have h1 := hx x (by simp)
    have h2 := hy y (by simp)
    simp only [pack] at h
    have e1 : x = y := by omega
    have e2 : pack xs = pack ys := by omega
    rw [e1, pack_inj xs ys (by simpa using hl) (fun x h => hx x (by simp [h]))
      (fun x h => hy x (by simp [h])) e2]

/-- displacement field on all of the integers carried by a row starting at `lo` -/
def val (lo : Int) (xs : List Nat) (w : Int) : Int :=
  if lo ≤ w then ((xs[(w - lo).toNat]?.getD 8 : Nat) : Int) - 8 else 0

theorem val_out_right (n : Nat) (lo : Int) (xs : List Nat) (h : xs.length = n + 1) (w : Int)
    (hw : lo + n < w) : val lo xs w = 0 := by
  unfold val
  rw [List.getElem?_eq_none (by omega)]
  simp

theorem val_first (n : Nat) (lo : Int) (xs : List Nat) (h : Good n xs) : val lo xs lo = 0 := by
  have := h.hd
  unfold val
  cases xs with
  | nil => simp at this
  | cons x xs => simp at this; simp [this]

theorem val_last (n : Nat) (lo : Int) (xs : List Nat) (h : Good n xs) : val lo xs (lo + n) = 0 := by
  obtain ⟨c, hc⟩ := h.la
  have hl := h.len
  subst hc
  simp at hl
  unfold val
  have : (lo + (n:Int) - lo).toNat = c.length := by omega
  rw [this]
  simp

theorem val_step (n : Nat) (lo : Int) (a b : List Nat) (ha : Good n a) (hb : Good n b) (w : Int) :
    val lo (stepL a b) w = R (val lo b (w - 1) + val lo b (w + 1)) - val lo a w := by
  have hs := stepL_len n a b ha hb
  by_cases h1 : w < lo
  · have e1 : val lo (stepL a b) w = 0 := by unfold val; rw [if_neg (by omega)]
    have e2 : val lo a w = 0 := by unfold val; rw [if_neg (by omega)]
    have e3 : val lo b (w - 1) = 0 := by unfold val; rw [if_neg (by omega)]
    have e4 : val lo b (w + 1) = 0 := by
      by_cases h : w + 1 = lo
      · rw [h]; exact val_first n lo b hb
      · unfold val; rw [if_neg (by omega)]
    rw [e1, e2, e3, e4]; rfl
  · by_cases h2 : lo + n < w
    · rw [val_out_right n lo _ hs w h2, val_out_right n lo a ha.len w h2,
        val_out_right n lo b hb.len (w+1) (by omega)]
      have : val lo b (w - 1) = 0 := by
        by_cases h : w - 1 = lo + n
        · rw [h]; exact val_last n lo b hb
        · exact val_out_right n lo b hb.len _ (by omega)
      rw [this]; rfl
    · obtain ⟨i, hi⟩ : ∃ i : Nat, w = lo + i := ⟨(w - lo).toNat, by omega⟩
      subst hi
      have hin : i < n + 1 := by omega
      have hbl := hb.len
      have hal := ha.len
      have hai : i < a.length := by omega
      have va : val lo a (lo + i) = (a[i] : Int) - 8 := by
        unfold val
        rw [if_pos (by omega), show (lo + (i:Int) - lo).toNat = i by omega,
          List.getElem?_eq_getElem hai]; rfl
      have a11 : a[i] ≤ 11 := ha.bd _ (List.getElem_mem hai)
      -- left neighbour
      have hL : i < (8 :: b.dropLast).length := by simp [hbl]; omega
      have vl : val lo b (lo + i - 1) = ((8 :: b.dropLast)[i] : Int) - 8 := by
        cases i with
        | zero => unfold val; rw [if_neg (by omega)]; rfl
        | succ j =>
          have hj : j < b.length := by omega
          unfold val
          rw [if_pos (by omega), show (lo + ((j+1 : Nat):Int) - 1 - lo).toNat = j by omega,
            List.getElem?_eq_getElem hj]
          simp
      have hRr : i < (b.tail ++ [8]).length := by simp [hbl]; omega
      have vr : val lo b (lo + i + 1) = ((b.tail ++ [8])[i] : Int) - 8 := by
        by_cases hlast : i = n
        · subst hlast
          rw [val_out_right i lo b hbl _ (by omega)]
          have : (b.tail ++ [8])[i] = 8 := by
            rw [List.getElem_append_right (by simp [hbl])]; simp [hbl]
          rw [this]; rfl
        · have hj : i + 1 < b.length := by omega
          unfold val
          rw [if_pos (by omega), show (lo + (i:Int) + 1 - lo).toNat = i + 1 by omega,
            List.getElem?_eq_getElem hj, List.getElem_append_left (by simp [hbl]; omega)]
          simp
      have his : i < (stepL a b).length := by omega
      have vs : val lo (stepL a b) (lo + i) = ((stepL a b)[i] : Int) - 8 := by
        unfold val
        rw [if_pos (by omega), show (lo + (i:Int) - lo).toNat = i by omega,
          List.getElem?_eq_getElem his]; rfl
      have es : (stepL a b)[i] = ((8 :: b.dropLast)[i] + (b.tail ++ [8])[i] + 15) / 3 + 6 - a[i] := by
        simp only [stepL, List.getElem_zipWith, List.getElem_map]
      rw [vs, es, vl, vr, va]
      generalize (8 :: b.dropLast)[i] = p
      generalize (b.tail ++ [8])[i] = q
      generalize a[i] = z at *
      unfold R
      omega

/-! ## Signals and device -/

/-- period-four oscillator -/
def rc (n : Int) : Int := if n % 4 = 0 then 1 else if n % 4 = 2 then -1 else 0

def f (n : Int) : Int := if n = 0 then 1 else if n = 2 then -2 else if n = 4 then 2 else if n = 6 then -1 else 0

/-- right-moving pulse of lag `c`; the left-moving one is `pulse c (-w) t` -/
def pulse (c w t : Int) : Int := (if t % 2 = 0 then -1 else 1) * f (3 * w - t + c - 2)

/-- idle device: four oscillators, each present in both causal sectors -/
def osc (z s w t : Int) : Int := if w = z then s * (rc (t - z) + rc (t - z - 1)) else 0
def device (w t : Int) : Int := osc 0 1 w t + osc 30 1 w t + osc 31 (-1) w t + osc 35 1 w t

/-- the incoming signal: reference pulse, data pulse (gap 360 or 366), query pulse -/
def signal (opp : Bool) (w t : Int) : Int :=
  pulse 0 w t + pulse (if opp then 366 else 360) w t + pulse 500 w t

/-- lags of the three outgoing pulses, by launch phase and message -/
def out (T : Int) (opp : Bool) : Int × Int × Int :=
  if T % 4 < 2 then (if opp then (-12, 468, 590) else (-12, 348, 488))
  else (if opp then (280, 494, 620) else (280, 374, 518))

def before (T : Int) (opp : Bool) (w t : Int) : Int := device w t + signal opp w (t - T)
def after (T : Int) (opp : Bool) (w t : Int) : Int :=
  device w t + pulse (out T opp).1 (-w) (t - T) + pulse (out T opp).2.1 (-w) (t - T)
    + pulse (out T opp).2.2 (-w) (t - T)

/-- row window -260 ≤ w ≤ 45 -/
def rowOf (F : Int → Int) : List Nat := (List.range 306).map fun (i : Nat) => (F (-260 + i) + 8).toNat

def field (N i : Nat) : Nat := N / 65536 ^ i % 65536

def check (T : Nat) (opp : Bool) : Bool :=
  let o := ones 306
  let h := 8 * 65536 ^ 305
  let a := pack (rowOf fun w => before T opp w (-41))
  let b := pack (rowOf fun w => before T opp w (-40))
  okN o h a && okN o h b &&
  match runN o h (471 + T) a b with
  | none => false
  | some (A, B) => ((field A 256 != 8 || field B 256 != 8) == opp) &&
    match runN o h (310 - T) A B with
    | none => false
    | some (A', B') => A' == pack (rowOf fun w => after T opp w 740)
        && B' == pack (rowOf fun w => after T opp w 741)

/-- evaluate a number once before it is used -/
def once (x : Nat) (F : Nat → Bool) : Bool := match x with
  | 0 => false
  | k+1 => F (k+1)

theorem of_once {x : Nat} {F : Nat → Bool} (h : once x F = true) : F x = true := by
  cases x with
  | zero => simp [once] at h
  | succ k => exact h

/-- The same run with the number of remaining updates kept in the lowest digits of both rows.  The rows agree in their lowest
digits throughout, and the kernel's cache distinguishes large numbers by these. -/
def runM (o h : Nat) : Nat → Nat → Nat → Option (Nat × Nat)
  | 0, X, Y => some (X / 1048576, Y / 1048576)
  | k+1, X, Y =>
    match 1048576 * stepN o h (X / 1048576) (Y / 1048576) + k with
    | 0 => none
    | Z+1 => if okN o h ((Z+1) / 1048576) then runM o h k Y (Z+1) else none

theorem runM_eq (o h : Nat) : ∀ (k A B i j : Nat), k ≤ 1048576 → i < 1048576 → j < 1048576 →
    runM o h k (1048576 * A + i) (1048576 * B + j) = runN o h k A B
  | 0, A, B, i, j, _, hi, hj => by
    simp only [runM, runN]
    rw [show (1048576 * A + i) / 1048576 = A by omega, show (1048576 * B + j) / 1048576 = B by omega]
  | k+1, A, B, i, j, hk, hi, hj => by
    simp only [runM, runN]
    rw [show (1048576 * A + i) / 1048576 = A by omega, show (1048576 * B + j) / 1048576 = B by omega]
    cases e : stepN o h A B with
    | zero =>
      cases k with
      | zero => rfl
      | succ k =>
        have z : (k + 1) / 1048576 = 0 := by omega
        have n : okN o h 0 = false := by simp [okN]
        show (if okN o h ((Nat.add 0 k + 1) / 1048576) = true then _ else none) = none
        rw [show Nat.add 0 k + 1 = k + 1 by simp, z, n]; rfl
    | succ C =>
      have q : 1048576 * (C + 1) + k = (1048576 * C + 1048575 + k) + 1 := by omega
      rw [q]
      simp only []
      rw [show (1048576 * C + 1048575 + k + 1) / 1048576 = C + 1 by omega, ← q,
        runM_eq o h k B (C+1) j k (by omega) hj (by omega)]

/-- `check` with its constants evaluated first -/
def quick (T : Nat) (opp : Bool) : Bool :=
  once (ones 306) fun o => once (8 * 65536 ^ 305) fun h =>
  once (1048576 * pack (rowOf fun w => before T opp w (-41)) + 1000) fun a =>
  once (1048576 * pack (rowOf fun w => before T opp w (-40)) + 1001) fun b =>
  okN o h (a / 1048576) && okN o h (b / 1048576) &&
  match runM o h (471 + T) a b with
  | none => false
  | some (A, B) => ((field A 256 != 8 || field B 256 != 8) == opp) &&
    match runM o h (310 - T) (1048576 * A + 1002) (1048576 * B + 1003) with
    | none => false
    | some (A', B') => A' == pack (rowOf fun w => after T opp w 740)
        && B' == pack (rowOf fun w => after T opp w 741)

theorem quick_all : ∀ T : Fin 4, ∀ opp : Bool, quick T opp = true := by decide +kernel

theorem check_all (T : Fin 4) (opp : Bool) : check T opp = true := by
  have h := of_once (of_once (of_once (of_once (quick_all T opp))))
  have d (A i : Nat) (hi : i < 1048576) : (1048576 * A + i) / 1048576 = A := by omega
  have := T.isLt
  simp only [d _ 1000 (by decide), d _ 1001 (by decide), runM_eq _ _ (471 + T.val) _ _ 1000 1001 (by omega) (by decide) (by decide),
    runM_eq _ _ (310 - T.val) _ _ 1002 1003 (by omega) (by decide) (by decide)] at h
  exact h

/-! ## From rows to the lattice -/

theorem f_zero (n : Int) (h : n < 0 ∨ 6 < n) : f n = 0 := by
  unfold f; repeat (rw [if_neg (by omega)])

theorem pulse_zero (c w t : Int) (h : 3 * w - t + c - 2 < 0 ∨ 6 < 3 * w - t + c - 2) :
    pulse c w t = 0 := by unfold pulse; rw [f_zero _ h, Int.mul_zero]

theorem device_zero (w t : Int) (h : w < -260 ∨ 45 < w) : device w t = 0 := by
  unfold device osc; repeat (rw [if_neg (by omega)])
  rfl

theorem before_zero (T : Int) (hT : 0 ≤ T ∧ T < 4) (opp : Bool) (w t : Int) (ht : t = -41 ∨ t = -40)
    (h : w < -260 ∨ 45 < w) : before T opp w t = 0 := by
  unfold before signal
  rw [device_zero w t h, pulse_zero 0 _ _ (by omega), pulse_zero 500 _ _ (by omega),
    pulse_zero _ _ _ (by cases opp <;> simp <;> omega)]
  rfl

theorem after_zero (T : Int) (hT : 0 ≤ T ∧ T < 4) (opp : Bool) (w t : Int) (ht : t = 740 ∨ t = 741)
    (h : w < -260 ∨ 45 < w) : after T opp w t = 0 := by
  unfold after
  have h1 : -12 ≤ (out T opp).1 ∧ (out T opp).1 ≤ 620 := by unfold out; split <;> cases opp <;> decide
  have h2 : -12 ≤ (out T opp).2.1 ∧ (out T opp).2.1 ≤ 620 := by unfold out; split <;> cases opp <;> decide
  have h3 : -12 ≤ (out T opp).2.2 ∧ (out T opp).2.2 ≤ 620 := by unfold out; split <;> cases opp <;> decide
  rw [device_zero w t h, pulse_zero _ _ _ (by omega), pulse_zero _ _ _ (by omega),
    pulse_zero _ _ _ (by omega)]
  rfl

theorem rowOf_len (F : Int → Int) : (rowOf F).length = 305 + 1 := by simp [rowOf]

theorem val_rowOf (F : Int → Int) (h0 : ∀ w, w < -260 ∨ 45 < w → F w = 0)
    (hb : ∀ i < 306, -8 ≤ F (-260 + (i : Nat))) (w : Int) : val (-260) (rowOf F) w = F w := by
  unfold val
  by_cases h : -260 ≤ w
  · rw [if_pos h]
    by_cases h2 : 45 < w
    · rw [List.getElem?_eq_none (by rw [rowOf_len]; omega), h0 w (Or.inr h2)]; rfl
    · obtain ⟨i, hi⟩ : ∃ i : Nat, w = -260 + i := ⟨(w + 260).toNat, by omega⟩
      subst hi
      have hi : i < 306 := by omega
      rw [show (-260 + (i:Int) - -260).toNat = i by omega,
        List.getElem?_eq_getElem (by rw [rowOf_len]; exact hi)]
      have := hb i hi
      simp only [rowOf, List.getElem_map, List.getElem_range, Option.getD_some]
      omega
  · rw [if_neg h, h0 w (Or.inl (by omega))]

theorem small : ∀ T : Fin 4, ∀ opp : Bool, ∀ i < 306,
    (-8 ≤ before T opp (-260 + (i : Nat)) (-41) ∧ before T opp (-260 + (i : Nat)) (-41) < 50) ∧
    (-8 ≤ before T opp (-260 + (i : Nat)) (-40) ∧ before T opp (-260 + (i : Nat)) (-40) < 50) ∧
    (-8 ≤ after T opp (-260 + (i : Nat)) 740 ∧ after T opp (-260 + (i : Nat)) 740 < 50) ∧
    (-8 ≤ after T opp (-260 + (i : Nat)) 741 ∧ after T opp (-260 + (i : Nat)) 741 < 50) := by
  decide +kernel

theorem rowOf_lt (F : Int → Int) (h : ∀ i < 306, F (-260 + (i : Nat)) < 50) :
    ∀ x ∈ rowOf F, x < 60 := by
  intro x hx
  simp only [rowOf, List.mem_map, List.mem_range] at hx
  obtain ⟨i, hi, rfl⟩ := hx
  have := h i hi
  omega

theorem field_pack : ∀ (xs : List Nat) (i : Nat), (∀ x ∈ xs, x < 65536) → (h : i < xs.length) →
    field (pack xs) i = xs[i]
  | x :: xs, 0, hx, _ => by
    have := hx x (by simp)
    simp only [field, pack, Nat.pow_zero, Nat.div_one, List.getElem_cons_zero]; omega
  | x :: xs, i+1, hx, h => by
    have h1 := hx x (by simp)
    have ih := field_pack xs i (fun y hy => hx y (by simp [hy])) (by simpa using h)
    unfold field at ih ⊢
    rw [Nat.pow_succ, Nat.mul_comm, ← Nat.div_div_eq_div_mul]
    have : pack (x :: xs) / 65536 = pack xs := by simp only [pack]; omega
    rw [this, ih]; rfl

theorem runL_add : ∀ (j k : Nat) (a b : List Nat),
    runL (j + k) a b = runL k (runL j a b).1 (runL j a b).2
  | 0, k, a, b => by simp [runL]
  | j+1, k, a, b => by
    rw [show j + 1 + k = (j + k) + 1 by omega]
    simp only [runL]
    exact runL_add j k b (stepL a b)

theorem runL_succ (j : Nat) (a b : List Nat) :
    runL (j+1) a b = ((runL j a b).2, stepL (runL j a b).1 (runL j a b).2) := by
  rw [runL_add j 1]; rfl

/-- the reduced rule on all of the integers -/
def Axial (X : Nat → Int → Int) : Prop :=
  ∀ j w, X (j+2) w = R (X (j+1) (w-1) + X (j+1) (w+1)) - X j w

theorem follows (X : Nat → Int → Int) (hX : Axial X) (n k : Nat) (lo : Int) (a b : List Nat)
    (h0 : ∀ w, X 0 w = val lo a w) (h1 : ∀ w, X 1 w = val lo b w) (hg : AllGood n k a b) :
    ∀ j ≤ k, (∀ w, X j w = val lo (runL j a b).1 w) ∧ (∀ w, X (j+1) w = val lo (runL j a b).2 w) := by
  intro j
  induction j with
  | zero => intro _; exact ⟨h0, h1⟩
  | succ j ih =>
    intro hj
    obtain ⟨e1, e2⟩ := ih (by omega)
    obtain ⟨g1, g2⟩ := hg j (by omega)
    rw [runL_succ]
    refine ⟨e2, fun w => ?_⟩
    rw [hX j w, e2, e2, e1]
    exact (val_step n lo _ _ g1 g2 w).symm

theorem val_bound (n : Nat) (lo : Int) (xs : List Nat) (h : Good n xs) (w : Int) :
    -3 ≤ val lo xs w ∧ val lo xs w ≤ 3 := by
  unfold val
  split
  · by_cases hi : (w - lo).toNat < xs.length
    · rw [List.getElem?_eq_getElem hi]
      have h1 := h.bd _ (List.getElem_mem hi)
      have h2 := h.lb _ (List.getElem_mem hi)
      simp only [Option.getD_some]; omega
    · rw [List.getElem?_eq_none (by omega)]; decide
  · decide

theorem one_round (T : Fin 4) (opp : Bool) (X : Nat → Int → Int) (hX : Axial X)
    (h0 : ∀ w, X 0 w = before T opp w (-41)) (h1 : ∀ w, X 1 w = before T opp w (-40)) :
    (∀ w, X 781 w = after T opp w 740) ∧ (∀ w, X 782 w = after T opp w 741) ∧
    ((X (471 + T) (-4) ≠ 0 ∨ X (472 + T) (-4) ≠ 0) ↔ opp = true) ∧
    (∀ j ≤ 782, ∀ w, -3 ≤ X j w ∧ X j w ≤ 3) := by
  have hT : (0:Int) ≤ (T.val : Int) ∧ (T.val : Int) < 4 := by omega
  have hs := small T opp
  have hc := check_all T opp
  have lt1 := rowOf_lt (fun w => before T opp w (-41)) (fun i hi => (hs i hi).1.2)
  have lt2 := rowOf_lt (fun w => before T opp w (-40)) (fun i hi => (hs i hi).2.1.2)
  have lt3 := rowOf_lt (fun w => after T opp w 740) (fun i hi => (hs i hi).2.2.1.2)
  have lt4 := rowOf_lt (fun w => after T opp w 741) (fun i hi => (hs i hi).2.2.2.2)
  unfold check at hc
  simp only [Bool.and_eq_true] at hc
  obtain ⟨⟨c1, c2⟩, c3⟩ := hc
  have ga := good_of_ok 305 _ (rowOf_len _) lt1 c1
  have gb := good_of_ok 305 _ (rowOf_len _) lt2 c2
  split at c3
  · simp at c3
  · rename_i A B hAB
    obtain ⟨p1, p2, G1⟩ := runN_sound 305 (471 + T.val) _ _ A B ga gb hAB
    simp only [Bool.and_eq_true] at c3
    obtain ⟨c4, c5⟩ := c3
    split at c5
    · simp at c5
    · rename_i A' B' hAB'
      rw [← p1, ← p2] at hAB'
      obtain ⟨gA, gB⟩ := G1 (471 + T.val) (Nat.le_refl _)
      obtain ⟨q1, q2, G2⟩ := runN_sound 305 (310 - T.val) _ _ A' B' gA gB hAB'
      simp only [Bool.and_eq_true, beq_iff_eq] at c5
      have GG : AllGood 305 781 (rowOf fun w => before T opp w (-41)) (rowOf fun w => before T opp w (-40)) := by
        intro j hj
        by_cases h : j ≤ 471 + T.val
        · exact G1 j h
        · have := G2 (j - (471 + T.val)) (by omega)
          rw [← runL_add, show 471 + T.val + (j - (471 + T.val)) = j by omega] at this
          exact this
      have F := follows X hX 305 781 (-260) _ _
        (fun w => by rw [h0, val_rowOf _ (fun w h => before_zero _ hT opp w _ (Or.inl rfl) h) (fun i hi => (hs i hi).1.1)])
        (fun w => by rw [h1, val_rowOf _ (fun w h => before_zero _ hT opp w _ (Or.inr rfl) h) (fun i hi => (hs i hi).2.1.1)]) GG
      rw [← runL_add, show 471 + T.val + (310 - T.val) = 781 by omega] at q1 q2
      obtain ⟨g1, g2⟩ := GG 781 (Nat.le_refl _)
      have lt : ∀ {xs}, Good 305 xs → ∀ x ∈ xs, x < 65536 := fun g x hx => by have := g.bd x hx; omega
      have r1 := pack_inj _ _ (by rw [g1.len, rowOf_len]) (lt g1) (fun x hx => by have := lt3 x hx; omega) (q1.trans c5.1)
      have r2 := pack_inj _ _ (by rw [g2.len, rowOf_len]) (lt g2) (fun x hx => by have := lt4 x hx; omega) (q2.trans c5.2)
      obtain ⟨F1, F2⟩ := F 781 (Nat.le_refl _)
      refine ⟨fun w => ?_, fun w => ?_, ?_, ?_⟩
      · rw [F1, r1, val_rowOf _ (fun w h => after_zero _ hT opp w _ (Or.inl rfl) h) (fun i hi => (hs i hi).2.2.1.1)]
      · rw [F2, r2, val_rowOf _ (fun w h => after_zero _ hT opp w _ (Or.inr rfl) h) (fun i hi => (hs i hi).2.2.2.1)]
      · obtain ⟨E1, E2⟩ := F (471 + T.val) (by omega)
        have rd : ∀ {xs}, Good 305 xs → (val (-260) xs (-4) ≠ 0 ↔ field (pack xs) 256 ≠ 8) := by
          intro xs g
          have hl := g.len
          rw [field_pack xs 256 (lt g) (by omega)]
          unfold val
          rw [if_pos (by omega), show ((-4:Int) - -260).toNat = 256 by decide,
            List.getElem?_eq_getElem (by omega), Option.getD_some]
          omega
        rw [show 472 + T.val = 471 + T.val + 1 by omega, E1, E2, rd gA, rd gB, p1, p2]
        have : ((field A 256 != 8 || field B 256 != 8) = opp) := by simpa using c4
        rw [← this]; simp
      · intro j hj w
        cases j with
        | zero => rw [(F 0 (by omega)).1]; exact val_bound 305 _ _ (GG 0 (by omega)).1 w
        | succ j => rw [(F j (by omega)).2]; exact val_bound 305 _ _ (GG j (by omega)).2 w

/-! ## The full six-neighbour rule -/

def Raw (Z : Nat → Int → Int → Int → Int) : Prop := ∀ j x y w,
  Z (j+2) x y w = ((Z (j+1) (x+1) y w + Z (j+1) (x-1) y w + Z (j+1) x (y+1) w + Z (j+1) x (y-1) w
    + Z (j+1) x y (w+1) + Z (j+1) x y (w-1) + 1) / 3 - Z j x y w) % 8

/-- one signal line on the plane, background value three -/
def line (d : Int → Int) (x y w : Int) : Int :=
  if x + y = 0 then (if y % 2 = 0 then 3 + d w else 3 - d w) else 3

def axial (u v : Int → Int) : Nat → Int → Int
  | 0 => u
  | 1 => v
  | j+2 => fun w => R (axial u v (j+1) (w-1) + axial u v (j+1) (w+1)) - axial u v j w

theorem line_step (u v d : Int → Int) (hd : ∀ w, d w = R (v (w-1) + v (w+1)) - u w)
    (hv : ∀ w, -3 ≤ d w ∧ d w ≤ 3) (x y w : Int) :
    line d x y w = ((line v (x+1) y w + line v (x-1) y w + line v x (y+1) w + line v x (y-1) w
      + line v x y (w+1) + line v x y (w-1) + 1) / 3 - line u x y w) % 8 := by
  have h1 := hd w
  have h2 := hv w
  unfold R at h1
  unfold line
  have L {c : Prop} [Decidable c] {p q : Int} (h : c) : (if c then p else q) = p := if_pos h
  have N {c : Prop} [Decidable c] {p q : Int} (h : ¬ c) : (if c then p else q) = q := if_neg h
  by_cases h : x + y = 0
  · have c1 : ¬ (x + 1 + y = 0) := by omega
    have c2 : ¬ (x - 1 + y = 0) := by omega
    have c3 : ¬ (x + (y + 1) = 0) := by omega
    have c4 : ¬ (x + (y - 1) = 0) := by omega
    simp only [N c1, N c2, N c3, N c4, L h]
    by_cases p : y % 2 = 0
    · simp only [L p]; omega
    · simp only [N p]; omega
  · simp only [N h]
    by_cases a : x + y = 1
    · have c1 : ¬ (x + 1 + y = 0) := by omega
      have c2 : x - 1 + y = 0 := by omega
      have c3 : ¬ (x + (y + 1) = 0) := by omega
      have c4 : x + (y - 1) = 0 := by omega
      simp only [N c1, L c2, N c3, L c4]
      by_cases p : y % 2 = 0
      · have p' : ¬ ((y - 1) % 2 = 0) := by omega
        simp only [L p, N p']; omega
      · have p' : (y - 1) % 2 = 0 := by omega
        simp only [N p, L p']; omega
    · by_cases b : x + y = -1
      · have c1 : x + 1 + y = 0 := by omega
        have c2 : ¬ (x - 1 + y = 0) := by omega
        have c3 : x + (y + 1) = 0 := by omega
        have c4 : ¬ (x + (y - 1) = 0) := by omega
        simp only [L c1, N c2, L c3, N c4]
        by_cases p : y % 2 = 0
        · have p' : ¬ ((y + 1) % 2 = 0) := by omega
          simp only [L p, N p']; omega
        · have p' : (y + 1) % 2 = 0 := by omega
          simp only [N p, L p']; omega
      · have c1 : ¬ (x + 1 + y = 0) := by omega
        have c2 : ¬ (x - 1 + y = 0) := by omega
        have c3 : ¬ (x + (y + 1) = 0) := by omega
        have c4 : ¬ (x + (y - 1) = 0) := by omega
        simp only [N c1, N c2, N c3, N c4]
        decide

theorem raw_line (Z : Nat → Int → Int → Int → Int) (hZ : Raw Z) (u v : Int → Int)
    (h0 : ∀ x y w, Z 0 x y w = line u x y w) (h1 : ∀ x y w, Z 1 x y w = line v x y w) (K : Nat)
    (hb : ∀ j ≤ K, ∀ w, -3 ≤ axial u v j w ∧ axial u v j w ≤ 3) :
    ∀ j, (j ≤ K → ∀ x y w, Z j x y w = line (axial u v j) x y w) ∧
      (j + 1 ≤ K → ∀ x y w, Z (j+1) x y w = line (axial u v (j+1)) x y w) := by
  intro j
  induction j with
  | zero => exact ⟨fun _ => h0, fun _ => h1⟩
  | succ j ih =>
    refine ⟨ih.2, fun hj x y w => ?_⟩
    rw [hZ j x y w]
    simp only [ih.2 (by omega), ih.1 (by omega)]
    exact (line_step _ _ _ (fun w => rfl) (hb (j+2) hj) x y w).symm

theorem device_shift (k w t : Int) : device w (t + 4 * k) = device w t := by
  have r (n : Int) : rc (n + 4 * k) = rc n := by
    unfold rc
    rw [show (n + 4 * k) % 4 = n % 4 by omega]
  unfold device osc
  rw [show t + 4*k - 0 = (t - 0) + 4*k by omega, show t + 4*k - 30 = (t - 30) + 4*k by omega,
    show t + 4*k - 31 = (t - 31) + 4*k by omega, show t + 4*k - 35 = (t - 35) + 4*k by omega,
    show (t - 0) + 4*k - 1 = (t - 0 - 1) + 4*k by omega, show (t - 30) + 4*k - 1 = (t - 30 - 1) + 4*k by omega,
    show (t - 31) + 4*k - 1 = (t - 31 - 1) + 4*k by omega, show (t - 35) + 4*k - 1 = (t - 35 - 1) + 4*k by omega]
  simp only [r]

theorem out_shift (T k : Int) (opp : Bool) : out (T + 4 * k) opp = out T opp := by
  unfold out; rw [show (T + 4 * k) % 4 = T % 4 by omega]

theorem before_shift (T k : Int) (opp : Bool) (w t : Int) :
    before (T + 4*k) opp w (t + 4*k) = before T opp w t := by
  unfold before; rw [device_shift, show t + 4*k - (T + 4*k) = t - T by omega]

theorem after_shift (T k : Int) (opp : Bool) (w t : Int) :
    after (T + 4*k) opp w (t + 4*k) = after T opp w t := by
  unfold after; rw [device_shift, out_shift, show t + 4*k - (T + 4*k) = t - T by omega]

/-- Any launch time `T`, either message. `Z j` is the raw slice at tick `4*(T/4) - 41 + j`.
The device returns exactly to its idle state, the three pulses leave intact, and the cell
`(0,0,-4)` leaves the background value during the two ticks `T+430, T+431` iff the message is `opp`. -/
theorem observer (T : Int) (opp : Bool) (Z : Nat → Int → Int → Int → Int) (hZ : Raw Z)
    (h0 : ∀ x y w, Z 0 x y w = line (fun w => before T opp w (4*(T/4) - 41)) x y w)
    (h1 : ∀ x y w, Z 1 x y w = line (fun w => before T opp w (4*(T/4) - 40)) x y w) :
    (∀ x y w, Z 781 x y w = line (fun w => after T opp w (4*(T/4) + 740)) x y w) ∧
    (∀ x y w, Z 782 x y w = line (fun w => after T opp w (4*(T/4) + 741)) x y w) ∧
    ((Z (471 + (T % 4).toNat) 0 0 (-4) ≠ 3 ∨ Z (472 + (T % 4).toNat) 0 0 (-4) ≠ 3) ↔ opp = true) := by
  obtain ⟨S, hS⟩ : ∃ S : Fin 4, (S.val : Int) = T % 4 :=
    ⟨⟨(T % 4).toNat, by omega⟩, by simp only []; omega⟩
  have hT : T = (S.val : Int) + 4 * (T / 4) := by omega
  have hSn : (T % 4).toNat = S.val := by omega
  rw [hSn]
  generalize T / 4 = k at *
  subst hT
  have b1 : (fun w => before (S.val + 4*k) opp w (4*k - 41)) = fun w => before S.val opp w (-41) := by
    funext w; rw [show 4*k - 41 = -41 + 4*k by omega]; exact before_shift _ _ _ _ _
  have b2 : (fun w => before (S.val + 4*k) opp w (4*k - 40)) = fun w => before S.val opp w (-40) := by
    funext w; rw [show 4*k - 40 = -40 + 4*k by omega]; exact before_shift _ _ _ _ _
  have a1 : (fun w => after (S.val + 4*k) opp w (4*k + 740)) = fun w => after S.val opp w 740 := by
    funext w; rw [show 4*k + 740 = 740 + 4*k by omega]; exact after_shift _ _ _ _ _
  have a2 : (fun w => after (S.val + 4*k) opp w (4*k + 741)) = fun w => after S.val opp w 741 := by
    funext w; rw [show 4*k + 741 = 741 + 4*k by omega]; exact after_shift _ _ _ _ _
  rw [b1] at h0; rw [b2] at h1; rw [a1, a2]
  obtain ⟨e1, e2, e3, e4⟩ := one_round S opp
    (axial (fun w => before S.val opp w (-41)) (fun w => before S.val opp w (-40)))
    (fun j w => rfl) (fun w => rfl) (fun w => rfl)
  have L := fun j => (raw_line Z hZ _ _ h0 h1 782 e4 j).1
  refine ⟨fun x y w => ?_, fun x y w => ?_, ?_⟩
  · rw [L 781 (by omega), show axial _ _ 781 = _ from funext e1]
  · rw [L 782 (by omega), show axial _ _ 782 = _ from funext e2]
  · rw [← e3, L _ (by omega), L _ (by omega)]
    have (d : Int → Int) : line d 0 0 (-4) ≠ 3 ↔ d (-4) ≠ 0 := by
      show 3 + d (-4) ≠ 3 ↔ _
      omega
    rw [this, this]

end Obs

#print axioms Obs.observer
