import Std
/-!
Once the reader first receives the translated noisy word, changing its
answer can create forbidden events. Count these events for a shared store
of arbitrary finite capacity, for two erasures chosen after encoding.
No assumption of physical access to this store is made.
-/
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
namespace Inside

abbrev Byte := Fin 256

def h : List Nat := [0,3,5,6,9,10,12,15,16,48,128,160,80,96,192,240]

def g : List Nat := [0,1,2,18,4,5,36,52,8,129,10,146,72,193,104,240]

def mask (s : List Nat) : Nat :=
  (s.map fun i => 2^i).sum

def carries (m i : Nat) : Bool := ((m >>> i) &&& 1) == 1

def excluded (s : List Nat) (v d : Nat) : Nat :=
  s.countP fun e => !(carries (mask s) (e ^^^ d) || carries (mask s) (e ^^^ d ^^^ v))

def paid (s : List Nat) (price : Nat) : Prop :=
  ∀ d : Byte,
    (d.val ≠ 0 → d.val ≠ 3 → price ≤ excluded s 3 d.val) ∧
    (d.val ≠ 0 → d.val ≠ 144 → price ≤ excluded s 144 d.val)


def paidBool (s : List Nat) (price d : Nat) : Bool :=
  (d == 0 || d == 3 || (price <= excluded s 3 d)) &&
  (d == 0 || d == 144 || (price <= excluded s 144 d))

theorem reflect (s : List Nat) (n : Nat)
    (hp : (List.range 256).all (paidBool s n) = true) : paid s n := by
  intro d
  have q := List.all_eq_true.mp hp d.val (List.mem_range.mpr d.isLt)
  simp only [paidBool,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,
    decide_eq_true_eq] at q
  constructor <;> omega

theorem hPrice : paid h 8 := reflect h 8 (by decide +kernel)

theorem gPrice : paid g 9 := reflect g 9 (by decide +kernel)
theorem size : g.Nodup ∧ h.Nodup ∧ g.length = 16 ∧ h.length = 16 := by
  decide +kernel

def disp (y z : Byte) : Byte :=
  ⟨y.val ^^^ z.val, Nat.xor_lt_two_pow (n:=8) y.isLt z.isLt⟩

theorem relabel (y z : Byte) (e : Nat) :
    (y.val ^^^ e) ^^^ z.val = e ^^^ (disp y z).val := by
  rw [Nat.xor_comm y.val, Nat.xor_assoc]
  rfl

theorem separate (x y a b : Byte)
    (ha : (disp x a).val = 0 ∨ (disp x a).val = 3)
    (hb : (disp x b).val = 0 ∨ (disp x b).val = 144)
    (ja : (disp y a).val = 0 ∨ (disp y a).val = 3)
    (jb : (disp y b).val = 0 ∨ (disp y b).val = 144) :
    x = y := by
  have h (z : Byte) : (disp x z).val ^^^ (disp y z).val = x.val ^^^ y.val := by
    change (x.val ^^^ z.val) ^^^ (y.val ^^^ z.val) = _
    rw [Nat.xor_comm y.val z.val, ← Nat.xor_assoc, Nat.xor_assoc x.val,
      Nat.xor_self, Nat.xor_zero]
  have p := h a
  have q := h b
  have hz : x.val ^^^ y.val = 0 := by
    rcases ha with h1|h1 <;> rcases hb with h2|h2 <;>
      rcases ja with h3|h3 <;> rcases jb with h4|h4 <;>
      rw [h1,h3] at p <;> rw [h2,h4] at q <;> simp at p q <;> omega
  apply Fin.ext
  have hp := congrArg (fun n => n ^^^ y.val) hz
  simpa [Nat.xor_assoc] using hp

variable {k : Nat}

def cost (s : List Nat) (f : Byte → Fin k) (a b : Fin k → Byte) (y : Byte) :=
  excluded s 3 (disp y (a (f y))).val + excluded s 144 (disp y (b (f y))).val

theorem count (c : Byte → Nat) (p : Nat) (l : List Byte) :
    p*l.length ≤ p*(l.filter (fun y => decide (c y < p))).length + (l.map c).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.filter_cons, List.length_cons, List.map_cons, List.sum_cons, Nat.mul_succ]
    by_cases low : c x < p
    · rw [if_pos (decide_eq_true low),List.length_cons,Nat.mul_succ]
      omega
    · rw [if_neg (by simpa using low)]
      omega

theorem commonCost (s : List Nat) (p : Nat) (hp : paid s p)
    (f : Byte → Fin k) (a b : Fin k → Byte) :
    p * 256 ≤ p * k + ((List.finRange 256).map (cost s f a b)).sum := by
  let c := cost s f a b
  let small := fun y => decide (c y < p)
  let ys := (List.finRange 256).filter small
  have hs (y : Byte) (m : y ∈ ys) :
      ((disp y (a (f y))).val = 0 ∨ (disp y (a (f y))).val = 3) ∧
      ((disp y (b (f y))).val = 0 ∨ (disp y (b (f y))).val = 144) := by
    have hl : cost s f a b y < p := of_decide_eq_true (List.mem_filter.mp m).2
    unfold cost at hl
    obtain ⟨ha,_⟩ := hp (disp y (a (f y)))
    obtain ⟨_,hb⟩ := hp (disp y (b (f y)))
    constructor <;> omega
  have orig : ys.Nodup := List.Pairwise.filter small (List.nodup_finRange 256)
  have clean : (ys.map f).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply (List.nodup_iff_pairwise_ne.mp orig).imp_of_mem
    intro x y hx hy ne e
    have q := hs x hx
    rw [e] at q
    exact ne (separate _ _ _ _ q.1 q.2 (hs y hy).1 (hs y hy).2)
  have incl : ys.map f ⊆ List.finRange k := fun z _ => List.mem_finRange z
  have bound := clean.length_le_of_subset incl
  rw [List.length_map,List.length_finRange] at bound
  have z := count c p (List.finRange 256)
  rw [List.length_finRange] at z
  exact Nat.le_trans z (Nat.add_le_add_right (Nat.mul_le_mul_left p bound) _)

def correct (s : List Nat) : Bool :=
  (List.range 256).all (fun i => carries (mask s) i == s.contains i)

theorem bits : correct h = true ∧ correct g = true := by decide +kernel

theorem interpretation (s : List Nat) (i : Byte) (ok : correct s = true) :
    carries (mask s) i.val = s.contains i.val := by
  exact eq_of_beq (List.all_eq_true.mp ok i.val (List.mem_range.mpr i.isLt))

theorem zeroCostH (f : Byte → Fin k) (a b : Fin k → Byte)
    (hz : ((List.finRange 256).map (cost h f a b)).sum = 0) : 256 ≤ k := by
  have z := commonCost h 8 hPrice f a b
  omega

end Inside
