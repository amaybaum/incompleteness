import Family
import Spectrum

/- A fixed schedule may use different machines at different times. At each
   common acquired state the two decoders are evaluated for accounting.
   Only the scheduled request acts on the state. -/
namespace OrgBridge
open Formation (Machine Datum)
open OrgC (diff total)

variable {S : Type}
abbrev Schedule (S : Type) := List (Machine S × Bool)
abbrev Start (S : Type) := S × List Datum
abbrev Code (S : Type) := S × List Bool

def guess (m : Machine S) (a : S) : Datum :=
  ((m.read false a).getD false, (m.read true a).getD false)

/-- Chronological error bits, X then Y at each actual acquired state.
    The final branch is padding. Theorems require matching input lengths. -/
def run : Schedule S → S → List Datum → Code S
  | (m,r) :: q, s, d :: ds =>
    let a := m.take d s
    let t := run q (m.keep r a) ds
    let e := diff d (guess m a)
    (t.1, e.1 :: e.2 :: t.2)
  | _, s, _ => (s, [])

def key (q : Schedule S) (z : Start S) : Code S := run q z.1 z.2

/-- Count physical misses for both possible questions at each acquired state.
    An absent reply always misses. -/
def miss (x : Bool) (reply : Option Bool) : Nat := if reply = some x then 0 else 1

def losses : Schedule S → S → List Datum → Nat
  | (m,r) :: q, s, d :: ds =>
    let a := m.take d s
    miss d.1 (m.read false a) + miss d.2 (m.read true a) +
      losses q (m.keep r a) ds
  | _, _, _ => 0

def weight : List Bool → Nat
  | [] => 0
  | b :: bs => b.toNat + weight bs

theorem bit_loss (x : Bool) (o : Option Bool) :
    (x ^^ o.getD false).toNat ≤ miss x o := by
  cases o with
  | none => cases x <;> decide
  | some y => cases x <;> cases y <;> decide

theorem shape (q : Schedule S) (s : S) (ds : List Datum)
    (hl : ds.length = q.length) :
    (run q s ds).2.length = 2*q.length ∧ weight (run q s ds).2 ≤ losses q s ds := by
  induction q generalizing s ds with
  | nil => cases ds <;> simp_all [run, weight, losses]
  | cons mr q ih =>
    rcases mr with ⟨m,r⟩
    cases ds with
    | nil => simp at hl
    | cons d ds =>
      have h := ih (m.keep r (m.take d s)) ds (by simpa using hl)
      have hx := bit_loss d.1 (m.read false (m.take d s))
      have hy := bit_loss d.2 (m.read true (m.take d s))
      simp only [run, List.length_cons, weight, diff, guess, losses]
      omega

/-- A mathematical inverse on the image. Outside it, return the argument. -/
noncomputable def pre (f : S → S) (y : S) : S := by
  classical
  exact if h : ∃ x, f x = y then Classical.choose h else y

theorem pre_left (f : S → S) (hi : ∀ x y, f x = f y → x = y) (x : S) :
    pre f (f x) = x := by
  have h : ∃ y, f y = f x := ⟨x,rfl⟩
  unfold pre
  rw [dif_pos h]
  exact hi _ _ (Classical.choose_spec h)

theorem unmask (d g : Datum) : diff (diff d g) g = d := by
  rcases d with ⟨x,y⟩
  rcases g with ⟨a,b⟩
  cases x <;> cases y <;> cases a <;> cases b <;> rfl

/-- Decode the suffix first. Undo the actual request, recover both data
    bits from the acquired state and the two errors, then undo acquisition. -/
noncomputable def undo : Schedule S → Code S → Start S
  | (m,r) :: q, (s, x :: y :: es) =>
    let t := undo q (s, es)
    let a := pre (m.keep r) t.1
    let d := diff (x,y) (guess m a)
    (pre (m.take d) a, d :: t.2)
  | _, (s, _) => (s, [])

theorem recover (q : Schedule S) (s : S) (ds : List Datum)
    (hl : ds.length = q.length) : undo q (run q s ds) = (s,ds) := by
  induction q generalizing s ds with
  | nil => cases ds <;> simp_all [run, undo]
  | cons mr q ih =>
    rcases mr with ⟨m,r⟩
    cases ds with
    | nil => simp at hl
    | cons d ds =>
      have h := ih (m.keep r (m.take d s)) ds (by simpa using hl)
      have eta (x : Datum) : (x.1,x.2) = x := rfl
      simp only [run, undo, eta, h, pre_left _ (m.keepInj r), unmask,
                 pre_left _ (m.takeInj d)]

section Rows
variable {A B : Type}

def rows (xs : List A) : List B → List (A × B)
  | [] => []
  | y :: ys => (xs.map fun x => (x,y)) ++ rows xs ys

theorem mem_rows (xs : List A) (ys : List B) (z : A × B) :
    z ∈ rows xs ys ↔ z.1 ∈ xs ∧ z.2 ∈ ys := by
  rcases z with ⟨x,y⟩
  induction ys with
  | nil => simp [rows]
  | cons b bs ih =>
    simp only [rows, List.mem_append, List.mem_map, Prod.mk.injEq, ih, List.mem_cons]
    constructor
    · rintro (⟨a,ha,rfl,he⟩ | ⟨hx,hy⟩)
      · exact ⟨ha,.inl he.symm⟩
      · exact ⟨hx,.inr hy⟩
    · rintro ⟨hx,he|hy⟩
      · exact .inl ⟨x,hx,rfl,he.symm⟩
      · exact .inr ⟨hx,hy⟩

theorem rows_length (xs : List A) (ys : List B) :
    (rows xs ys).length = xs.length * ys.length := by
  induction ys with
  | nil => simp [rows]
  | cons b bs ih =>
    rw [rows, List.length_append, List.length_map, ih, List.length_cons, Nat.mul_succ,
        Nat.add_comm]

theorem rows_nd (xs : List A) (ys : List B) (hx : xs.Nodup) (hy : ys.Nodup) :
    (rows xs ys).Nodup := by
  induction ys with
  | nil => simp [rows]
  | cons b bs ih =>
    obtain ⟨hn,hb⟩ := List.nodup_cons.mp hy
    rw [rows, List.nodup_append]
    refine ⟨Formation.nd_image _ _ hx ?_, ih hb, ?_⟩
    · intro u _ v _ h
      exact congrArg Prod.fst h
    · intro u hu v hv he
      subst v
      obtain ⟨a,_,rfl⟩ := List.mem_map.mp hu
      exact hn ((mem_rows _ _ _).mp hv).2

theorem total_append (w : A → Nat) (l k : List A) :
    total w (l ++ k) = total w l + total w k := by
  induction l with
  | nil => simp [total]
  | cons a l ih => simp only [List.cons_append, total, ih, Nat.add_assoc]

theorem rows_total (xs : List A) (ys : List B) (w : A → Nat) :
    total (fun z => w z.1) (rows xs ys) = ys.length * total w xs := by
  induction ys with
  | nil => simp [rows,total]
  | cons b bs ih =>
    have eq : total (fun z : A × B => w z.1) (xs.map fun x => (x,b)) = total w xs := by
      clear ih
      induction xs with
      | nil => rfl
      | cons x xs ih' => simp only [List.map_cons, total, ih']
    rw [rows,total_append,eq,ih,List.length_cons,Nat.succ_mul,Nat.add_comm]
end Rows

/-- Arbitrary weighted, distinct joint starts and an arbitrary predicate.
    Accepted starts must have errors covered by the given pattern list.
    The lists of slots and patterns may be overestimates. -/
theorem weighted (q : Schedule S) (xs : List (Start S)) (hd : xs.Nodup)
    (hl : ∀ z ∈ xs, z.2.length = q.length) (w : Start S → Nat)
    (ok : Start S → Bool) (slots : List S) (patterns : List (List Bool))
    (hs : ∀ z ∈ xs, ok z = true → (key q z).1 ∈ slots)
    (hp : ∀ z ∈ xs, ok z = true → (key q z).2 ∈ patterns) (b : Nat) :
    total w (xs.filter ok) ≤
      b * (slots.length * patterns.length) + total (fun z => w z - b) xs := by
  have h1 : (xs.map id).Nodup := by simpa using hd
  have h2 (z : Start S) (hz : z ∈ xs) : undo q (key q z) = id z :=
    recover q z.1 z.2 (hl z hz)
  have h3 (z : Start S) (hz : z ∈ xs) (ho : ok z = true) :
      key q z ∈ rows slots patterns :=
    (mem_rows _ _ _).mpr ⟨hs z hz ho, hp z hz ho⟩
  simpa only [rows_length] using
    OrgC.weighted xs id (key q) (undo q) h1 h2 w ok (rows slots patterns) h3 b

/-- Enumerate all fresh histories once each. -/
def histories : Nat → List (List Datum)
  | 0 => [[]]
  | n+1 => (Formation.expand (histories n)).map (fun p => p.1 :: p.2)

theorem histories_length (n : Nat) : (histories n).length = 4^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [histories, List.length_map, Formation.expand_length, ih, Nat.pow_succ, Nat.mul_comm]

theorem histories_nd (n : Nat) : (histories n).Nodup := by
  induction n with
  | zero => simp [histories]
  | succ n ih =>
    rw [histories]
    apply Formation.nd_image _ _ (Formation.expand_nd _ ih)
    intro u _ v _ h
    obtain ⟨hx,hy⟩ := List.cons.inj h
    exact Prod.ext hx hy

theorem expand_has {A : Type} (ss : List A) (a : A) (ha : a ∈ ss) (d : Datum) :
    (d,a) ∈ Formation.expand ss := by
  induction ss with
  | nil => simp at ha
  | cons t ss ih =>
    rw [Formation.expand,List.mem_append]
    rcases List.mem_cons.mp ha with he | h
    · subst t
      rcases d with ⟨x,y⟩
      cases x <;> cases y <;> simp
    · exact .inr (ih h)

theorem mem_histories (n : Nat) (ds : List Datum) :
    ds ∈ histories n ↔ ds.length = n := by
  induction n generalizing ds with
  | zero => simp [histories]
  | succ n ih =>
    rw [histories, List.mem_map]
    constructor
    · rintro ⟨p,hp,rfl⟩
      rw [List.length_cons, (ih _).mp (Formation.expand_mem _ p hp)]
    · intro h
      cases ds with
      | nil => simp at h
      | cons d ds =>
        have hm := (ih ds).mpr (by simpa using h)
        exact ⟨(d,ds),expand_has _ _ hm d,rfl⟩

/-- Fresh pairs multiply the stock list into 4^n equally weighted columns.
    Division by the common denominator is unnecessary. -/
theorem fresh (q : Schedule S) (stocks : List S) (hd : stocks.Nodup)
    (w : S → Nat) (ok : Start S → Bool) (slots : List S)
    (patterns : List (List Bool))
    (hs : ∀ s ∈ stocks, ∀ ds : List Datum, ds.length = q.length →
      ok (s,ds) = true → (run q s ds).1 ∈ slots)
    (hp : ∀ s ∈ stocks, ∀ ds : List Datum, ds.length = q.length →
      ok (s,ds) = true → (run q s ds).2 ∈ patterns) (b : Nat) :
    total (fun z => w z.1) ((rows stocks (histories q.length)).filter ok) ≤
      b * (slots.length * patterns.length) +
      4^q.length * total (fun s => w s - b) stocks := by
  let xs := rows stocks (histories q.length)
  have adm (z : Start S) (hz : z ∈ xs) : z.1 ∈ stocks ∧ z.2.length = q.length := by
    obtain ⟨ha,hb⟩ := (mem_rows _ _ _).mp hz
    exact ⟨ha,(mem_histories _ _).mp hb⟩
  have h := weighted q xs (rows_nd _ _ hd (histories_nd _))
    (fun z hz => (adm z hz).2) (fun z => w z.1) ok slots patterns
    (fun z hz => hs z.1 (adm z hz).1 z.2 (adm z hz).2)
    (fun z hz => hp z.1 (adm z hz).1 z.2 (adm z hz).2) b
  have e := rows_total stocks (histories q.length) (fun s => w s - b)
  rw [histories_length] at e
  unfold xs at h
  rw [e] at h
  exact h

theorem allowed (q : Schedule S) (stocks : List S) (hd : stocks.Nodup)
    (w : S → Nat) (slots : List S) (hs : ∀ s, s ∈ slots)
    (patterns : List (List Bool)) (b : Nat) :
    total (fun z => w z.1) ((rows stocks (histories q.length)).filter
      (fun z => patterns.contains (key q z).2)) ≤
      b * (slots.length * patterns.length) +
      4^q.length * total (fun s => w s - b) stocks := by
  apply fresh q stocks hd w _ slots patterns _ _ b
  · exact fun _ _ _ _ _ => hs _
  · exact fun _ _ _ _ h => List.contains_iff_mem.mp h

/-- Binary Hamming-ball volume, by splitting on the first bit. -/
def volume : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | n+1, h+1 => volume n (h+1) + volume n h

def ball : Nat → Nat → List (List Bool)
  | 0, _ => [[]]
  | n+1, 0 => (ball n 0).map (false :: ·)
  | n+1, h+1 =>
      (ball n (h+1)).map (false :: ·) ++ (ball n h).map (true :: ·)

theorem ball_length (n h : Nat) : (ball n h).length = volume n h := by
  induction n generalizing h with
  | zero => simp [ball, volume]
  | succ n ih =>
    cases h with
    | zero => rw [ball,List.length_map,ih]; induction n <;> rfl
    | succ h => rw [ball,List.length_append,List.length_map,List.length_map,ih,ih,volume]

theorem ball_covers (bs : List Bool) (h : Nat) (hw : weight bs ≤ h) :
    bs ∈ ball bs.length h := by
  induction bs generalizing h with
  | nil => simp [ball]
  | cons bit bs ih =>
    cases bit with
    | false =>
      have h0 : weight bs ≤ h := by simpa [weight] using hw
      have hm := List.mem_map_of_mem (f := (false :: ·)) (ih h h0)
      cases h with
      | zero => rw [List.length_cons, ball]; exact hm
      | succ h => rw [List.length_cons, ball, List.mem_append]; exact .inl hm
    | true =>
      have h1 : 1 + weight bs ≤ h := by simpa [weight] using hw
      cases h with
      | zero => omega
      | succ h =>
        rw [List.length_cons, ball, List.mem_append]
        exact .inr (List.mem_map_of_mem (f := (true :: ·)) (ih h (by omega)))

/-- Missing replies count as errors here. Only the proof uses a filled decoder. -/
theorem radius (q : Schedule S) (stocks : List S) (hd : stocks.Nodup)
    (w : S → Nat) (slots : List S) (hs : ∀ s, s ∈ slots) (h b : Nat) :
    total (fun z => w z.1) ((rows stocks (histories q.length)).filter
      (fun z => decide (losses q z.1 z.2 ≤ h))) ≤
      b * (slots.length * volume (2*q.length) h) +
      4^q.length * total (fun s => w s - b) stocks := by
  rw [← ball_length]
  apply fresh q stocks hd w _ slots (ball (2*q.length) h) _ _ b
  · exact fun _ _ _ _ _ => hs _
  · intro s _ ds hlen hp
    obtain ⟨he,hw⟩ := shape q s ds hlen
    rw [← he]
    exact ball_covers _ _ (Nat.le_trans hw (of_decide_eq_true hp))

#print axioms shape
#print axioms recover
#print axioms weighted
#print axioms histories_nd
#print axioms mem_histories
#print axioms fresh
#print axioms allowed
#print axioms ball_covers
#print axioms ball_length
#print axioms radius
end OrgBridge
