import Std

/- Finite stock and terminal selection. All scripts other than the input word
are fixed throughout the comparison. No sampling, stability or closure axiom. -/
namespace RecoveryFibre

/-- A reversible transformation on the stock. -/
structure Turn (S : Type) where
  go : S → S
  back : S → S
  undo : ∀ s, back (go s) = s
  redo : ∀ s, go (back s) = s

variable {S A B : Type}

def Turn.unit (S : Type) : Turn S := ⟨id, id, fun _ => rfl, fun _ => rfl⟩

def Turn.thenDo (u v : Turn S) : Turn S where
  go s := v.go (u.go s)
  back s := u.back (v.back s)
  undo s := by rw [v.undo, u.undo]
  redo s := by rw [u.redo, v.redo]

theorem Turn.cancel (u : Turn S) {x y : S} (h : u.go x = u.go y) : x = y := by
  rw [← u.undo x, h, u.undo]

abbrev BitPair := Bool × Bool

def addError (x y : BitPair) : BitPair := (x.1 ^^ y.1, x.2 ^^ y.2)

private theorem twice (x y : BitPair) : addError (addError x y) y = x := by
  simp [addError]

/-- Word n contains n ordered pairs. -/
abbrev Word : Nat → Type
  | 0 => Unit
  | n+1 => BitPair × Word n

/-- The estimate may use the whole post-input cut and all subsequent inputs.
In particular this allows delayed decisions and comparison at a common end. -/
structure Round (S : Type) (n : Nat) where
  acquire : BitPair → Turn S
  guess : S → Word n → BitPair

def Script (S : Type) : Nat → Type
  | 0 => Unit
  | n+1 => Round S n × Script S n

variable {n : Nat}

private theorem etaPair (p : A × B) : (p.1,p.2) = p := rfl

def first (r : Round S n) : Turn (S × Word (n+1)) where
  go p :=
    let cut := (r.acquire p.2.1).go p.1
    (cut, addError p.2.1 (r.guess cut p.2.2), p.2.2)
  back p :=
    let x := addError p.2.1 (r.guess p.1 p.2.2)
    ((r.acquire x).back p.1, x, p.2.2)
  undo p := by simp only [twice, etaPair, Turn.undo]
  redo p := by simp only [twice, etaPair, Turn.redo]

def remaining (t : Turn (S × Word n)) : Turn (S × Word (n+1)) where
  go p :=
    let u := t.go (p.1,p.2.2)
    (u.1, p.2.1, u.2)
  back p :=
    let u := t.back (p.1,p.2.2)
    (u.1, p.2.1, u.2)
  undo p := by simp only [etaPair, Turn.undo]
  redo p := by simp only [etaPair, Turn.redo]

/-- Forward gives the terminal stock and error word. Back recovers a launch. -/
def history : {k : Nat} → Script S k → Turn (S × Word k)
  | 0, _ => Turn.unit _
  | k+1, req => (first req.1).thenDo (remaining (history (k := k) req.2))

theorem terminal_bijection (a : Script S n) :
    (∀ launch, (history a).back ((history a).go launch) = launch) ∧
    (∀ code, (history a).go ((history a).back code) = code) :=
  ⟨(history a).undo,(history a).redo⟩

def box (as : List A) (bs : List B) :=
  as.flatMap fun a => bs.map fun b => (a,b)

theorem box_nodup {as : List A} {bs : List B} (ha : as.Nodup) (hb : bs.Nodup) :
    (box as bs).Nodup := by
  unfold box List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · intro a _
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h e => h (Prod.mk.inj e).2) hb
  · apply List.Pairwise.imp _ ha
    intro a b h x hx y hy eq
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
    exact h (Prod.mk.inj eq).1

theorem box_mem {as : List A} {bs : List B} {a : A} {b : B}
    (ha : a ∈ as) (hb : b ∈ bs) : (a,b) ∈ box as bs :=
  List.mem_flatMap.mpr ⟨a,ha,List.mem_map.mpr ⟨b,hb,rfl⟩⟩

theorem box_length (as : List A) (bs : List B) :
    (box as bs).length = as.length * bs.length := by
  induction as with
  | nil => simp [box]
  | cons a as ih =>
    change ((bs.map fun b => (a,b)) ++ box as bs).length = _
    rw [List.length_append,List.length_map,ih,List.length_cons,Nat.succ_mul,Nat.add_comm]

def pairs : List BitPair :=
  [(false,false),(false,true),(true,false),(true,true)]

def words : (k : Nat) → List (Word k)
  | 0 => [()]
  | k+1 => box pairs (words k)

theorem words_nodup (k : Nat) : (words k).Nodup := by
  induction k with
  | zero => exact (by decide : [()].Nodup)
  | succ k ih => exact box_nodup (by decide : pairs.Nodup) ih

theorem words_mem (k : Nat) (w : Word k) : w ∈ words k := by
  induction k with
  | zero => cases w; exact List.mem_cons_self ..
  | succ k ih =>
    exact box_mem (show w.1 ∈ pairs from
      (by intro x; rcases x with ⟨a,b⟩; cases a <;> cases b <;> decide : ∀ x : BitPair, x ∈ pairs) w.1) (ih w.2)

theorem words_length (k : Nat) : (words k).length = 4^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [words,box_length,ih,Nat.pow_succ,Nat.mul_comm]
    rfl

theorem transport (t : Turn S) (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l) :
    (l.map t.go).Perm l := by
  have d : (l.map t.go).Nodup := by
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun a e => a (t.cancel e)) h
  apply (List.perm_ext_iff_of_nodup d h).mpr
  intro s
  exact ⟨fun _ => cover s, fun _ => List.mem_map.mpr ⟨t.back s,cover _,t.redo s⟩⟩

theorem at_terminal (a : Script S n) (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (p : S × Word n → Bool) :
    (box l (words n)).countP (fun launch => p ((history a).go launch)) =
    (box l (words n)).countP p := by
  have perm := transport (history a) (box l (words n)) (box_nodup h (words_nodup n))
    (fun x => box_mem (cover x.1) (words_mem n x.2))
  have eq := perm.countP_eq p
  rw [List.countP_map] at eq
  exact eq

/- A chart selects any subset of bit positions, using the terminal stock
alone. Its target pattern may also depend on that stock. -/
def selected (m e p : BitPair) :=
  (!m.1 || e.1 == p.1) && (!m.2 || e.2 == p.2)

def fits : {k : Nat} → Word k → Word k → Word k → Bool
  | 0, _, _, _ => true
  | k+1, mask, err, pat =>
    selected mask.1 err.1 pat.1 && fits (k := k) mask.2 err.2 pat.2

def weight : {k : Nat} → Word k → Nat
  | 0, _ => 0
  | k+1, mask => mask.1.1.toNat + mask.1.2.toNat + weight (k := k) mask.2

theorem box_product (as : List A) (bs : List B) (p : A → Bool) (q : B → Bool) :
    (box as bs).countP (fun x => p x.1 && q x.2) = as.countP p * bs.countP q := by
  induction as with
  | nil => simp [box]
  | cons a as ih =>
    unfold box at *
    cases ha : p a <;> simp [List.countP_append,List.countP_map,Function.comp_def,ha,ih,
      Nat.add_mul,Nat.add_comm]

theorem pair_factor (m p : BitPair) :
    2^(m.1.toNat+m.2.toNat) * pairs.countP (fun e => selected m e p) = 4 := by
  rcases m with ⟨a,b⟩
  rcases p with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem word_cylinder (m p : Word n) :
    2^weight m * (words n).countP (fun e => fits m e p) = 4^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [words,weight,Nat.pow_add]
    have ef := box_product pairs (words n) (fun u => selected m.1 u p.1)
      (fun e => fits m.2 e p.2)
    simp only [fits]
    rw [ef,Nat.pow_succ]
    have a := pair_factor m.1 p.1
    have b := ih m.2 p.2
    rw [← b,← a]
    ac_rfl

def eventAt (keep : S → Bool) (mask pat : S → Word n) (x : S × Word n) :=
  keep x.1 && fits (mask x.1) x.2 (pat x.1)

theorem count_fibres (l : List S) (keep : S → Bool) (mask pat : S → Word n)
    (k : Nat) (size : ∀ s, keep s = true → weight (mask s) = k) :
    2^k * (box l (words n)).countP (eventAt keep mask pat) = l.countP keep * 4^n := by
  induction l with
  | nil => simp [box]
  | cons s l ih =>
    change 2^k * (((words n).map fun e => (s,e)) ++ box l (words n)).countP _ = _
    rw [List.countP_append,Nat.mul_add,List.countP_map,ih,List.countP_cons,Nat.add_mul]
    cases h : keep s
    · simp [eventAt, Function.comp_def,h]
    · have a := word_cylinder (mask s) (pat s)
      rw [size s h] at a
      simp [eventAt,Function.comp_def,h,a,Nat.add_comm]

/-- At fixed script, among the selected terminal stocks, each selected k-bit
error pattern has exactly the same number of launches. -/
theorem terminal_fibres (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (keep : S → Bool) (mask pat : S → Word n)
    (k : Nat) (size : ∀ s, keep s = true → weight (mask s) = k) :
    2^k * (box l (words n)).countP
      (fun launch => eventAt keep mask pat ((history a).go launch)) =
      l.countP keep * 4^n := by
  rw [at_terminal a l h cover]
  exact count_fibres l keep mask pat k size

/- Dropping the terminal selector restriction. Even an external observer
cannot select a hit on an error sequence containing no hit. -/
def allMiss (good : BitPair → Bool) : {k : Nat} → Word k → Bool
  | 0, _ => true
  | k+1, x => !(good x.1) && allMiss good (k := k) x.2

def badCount (good : BitPair → Bool) := pairs.countP (fun e => !good e)

theorem allMiss_count (good : BitPair → Bool) (k : Nat) :
    (words k).countP (allMiss good) = badCount good ^ k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change (box pairs (words k)).countP (fun x => !good x.1 && allMiss good x.2) = _
    rw [box_product pairs (words k) (fun e => !good e) (allMiss good),ih,Nat.pow_succ,
      Nat.mul_comm]
    rfl

theorem terminal_misses (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (good : BitPair → Bool) :
    (box l (words n)).countP (fun launch => allMiss good ((history a).go launch).2) =
      l.length * badCount good ^ n := by
  rw [at_terminal a l h cover (fun x => allMiss good x.2)]
  have c := box_product l (words n) (fun _ => true) (allMiss good)
  rw [allMiss_count] at c
  simpa using c

theorem disjoint_count (l : List A) (p q : A → Bool)
    (apart : ∀ x, p x = true → q x = false) :
    l.countP p + l.countP q ≤ l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.countP_cons,List.countP_cons,List.length_cons]
    specialize apart a
    cases e : p a <;> cases f : q a <;> simp [e,f] at apart ⊢ <;> omega

/-- Arbitrary timing, even when selection uses the preceding trajectory.
The counted event must imply at least one successful candidate. -/
theorem any_stop (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (good : BitPair → Bool) (win : S × Word n → Bool)
    (actual : ∀ x, win x = true → allMiss good ((history a).go x).2 = false) :
    (box l (words n)).countP win + l.length * badCount good ^ n ≤ l.length * 4^n := by
  have v := disjoint_count (box l (words n)) win
    (fun x => allMiss good ((history a).go x).2) actual
  rw [terminal_misses a l h cover, box_length, words_length] at v
  exact v

theorem complementary_count (l : List A) (p : A → Bool) :
    l.countP (fun x => !(p x)) + l.countP p = l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.countP_cons,List.countP_cons,List.length_cons]
    cases e : p a <;> simp <;> omega

/-- If the stopped procedure always finds a success when there is one,
the ceiling is attained. Implementing such a rule costs information. -/
theorem stop_attainment (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (good : BitPair → Bool) (win : S × Word n → Bool)
    (actual : ∀ x, win x = !(allMiss good ((history a).go x).2)) :
    (box l (words n)).countP win + l.length * badCount good ^ n = l.length * 4^n := by
  have v := complementary_count (box l (words n))
    (fun x => allMiss good ((history a).go x).2)
  rw [terminal_misses a l h cover, box_length, words_length] at v
  rw [funext actual]
  exact v

def pairHit (e : BitPair) := !e.1 && !e.2

def bitHit (e : BitPair) := !e.1

theorem sizes : badCount pairHit = 3 ∧ badCount bitHit = 2 := by decide

/- The actual two-slice law. The six neighbour maps may describe any
finite spatial graph. An axial torus is one instance. -/
namespace Rounded

abbrev D := Fin 8
abbrev Slice (V : Type) := V → D
abbrev Stock (V : Type) := Slice V × Slice V

variable {V : Type}

def sub8 (j : Nat) (d : D) : D := ⟨(j + 8 - d.val)%8, Nat.mod_lt _ (by decide)⟩

theorem sub8_twice (j : Nat) (d : D) : sub8 j (sub8 j d) = d := by
  apply Fin.ext
  simp only [sub8]
  omega

def rounded (edge : Fin 6 → V → V) (z : Slice V) (v : V) : Nat :=
  ((z (edge 0 v)).val + (z (edge 1 v)).val + (z (edge 2 v)).val +
   (z (edge 3 v)).val + (z (edge 4 v)).val + (z (edge 5 v)).val + 1) / 3

def evolve (edge : Fin 6 → V → V) (u : V → Nat) : Turn (Stock V) where
  go p := (p.2, fun v => sub8 (rounded edge p.2 v + u v) (p.1 v))
  back p := (fun v => sub8 (rounded edge p.1 v + u v) (p.2 v), p.1)
  undo p := by simp [sub8_twice]
  redo p := by simp [sub8_twice]

def zeroDrive (edge : Fin 6 → V → V) := evolve edge (fun _ => 0)

def odd (v : D) : Bool := v.val%2 == 1

def sample (s t : V) (p : Stock V) : BitPair :=
  (!(odd (p.2 s)), !(odd (p.2 t)))

def residual (edge : Fin 6 → V → V) (s t : V) (p : Stock V) : BitPair :=
  let c := ((zeroDrive edge).go p).2
  (odd (c s),odd (c t))

theorem bit_residual (j : Nat) (d : D) (x : Bool) :
    (x ^^ !odd (sub8 (j+(!x).toNat) d)) = odd (sub8 j d) := by
  cases x <;> simp [odd,sub8]
  apply Bool.eq_iff_iff.mpr
  simp
  omega

/-- The reload can act at all the stripe sites. Only the centre amplitudes
are fixed in this implication. No quiet hypothesis is used. -/
structure Loading (V : Type) where
  edge : Fin 6 → V → V
  s : V
  t : V
  add : BitPair → V → Nat
  hs : ∀ x, add x s = (!x.1).toNat
  ht : ∀ x, add x t = (!x.2).toNat

def Loading.applyTo (g : Loading V) (x : BitPair) := evolve g.edge (g.add x)

def Loading.error (g : Loading V) := residual g.edge g.s g.t

theorem physical_residual (g : Loading V) (x : BitPair) (p : Stock V) :
    addError x (sample g.s g.t ((g.applyTo x).go p)) = g.error p := by
  simp only [Loading.applyTo,Loading.error,residual,sample,zeroDrive,addError,evolve,
    g.hs,g.ht,Nat.add_zero,bit_residual]

/-- The window from the first post-load slice pair to the pair before the
second data injection may include arbitrary fixed reversible dynamics. -/
def frame (g : Loading V) (before : Turn (Stock V)) (k : Nat) : Round (Stock V) k where
  acquire x := before.thenDo (g.applyTo x)
  guess p _ := sample g.s g.t p

def two (g : Loading V) (between : Turn (Stock V)) : Script (Stock V) 2 :=
  (frame g (Turn.unit _) 1, frame g between 0, ())

/-- At the first cut, test the residual of the next prescribed pre-load.
If it predicts a failure then take the current response, else continue.
At the second cut use that response with no further choice. -/
def timed (g : Loading V) (between : Turn (Stock V)) (good : BitPair → Bool)
    (x : Stock V × Word 2) : Bool :=
  let m := (g.applyTo x.2.1).go x.1
  let pre := between.go m
  if good (g.error pre) then
    good (addError x.2.2.1 (sample g.s g.t ((g.applyTo x.2.2.1).go pre)))
  else good (addError x.2.1 (sample g.s g.t m))

theorem timed_exact (g : Loading V) (between : Turn (Stock V)) (good : BitPair → Bool)
    (x : Stock V × Word 2) :
    timed g between good x = !(allMiss good ((history (two g between)).go x).2) := by
  simp only [timed,two,history,first,Turn.thenDo,Turn.unit,remaining,
    frame,id_eq,physical_residual,allMiss]
  split <;> simp_all

theorem two_stops (g : Loading V) (between : Turn (Stock V))
    (l : List (Stock V)) (h : l.Nodup) (cover : ∀ s, s ∈ l) :
    (box l (words 2)).countP (timed g between pairHit) = 7*l.length ∧
    (box l (words 2)).countP (timed g between bitHit) = 12*l.length := by
  have a := stop_attainment (two g between) l h cover pairHit _ (timed_exact g between _)
  have b := stop_attainment (two g between) l h cover bitHit _ (timed_exact g between _)
  rw [sizes.1] at a
  rw [sizes.2] at b
  omega

end Rounded

/- Finite robustness under arbitrary reweighting, including formation,
feedback correlations and apparatus-dependent survival selection. -/
def total (w : A → Nat) (p : A → Bool) : List A → Nat
  | [] => 0
  | x::xs => (if p x then w x else 0) + total w p xs

def extra (u v : A → Nat) : List A → Nat
  | [] => 0
  | x::xs => (u x - v x) + extra u v xs

theorem total_perm (w : A → Nat) (p : A → Bool) {xs ys : List A} (h : xs.Perm ys) :
    total w p xs = total w p ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [total,ih]
  | swap _ _ _ => simp only [total]; omega
  | trans _ _ ih ij => exact Eq.trans ih ij

theorem total_map (w : B → Nat) (p : B → Bool) (f : A → B) (l : List A) :
    total w p (l.map f) = total (fun x => w (f x)) (fun x => p (f x)) l := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons,total,ih]

theorem total_append (w : A → Nat) (p : A → Bool) (l r : List A) :
    total w p (l++r) = total w p l + total w p r := by
  induction l with
  | nil => simp [total]
  | cons a l ih => simp only [List.cons_append,total,ih,Nat.add_assoc]

theorem total_const (c : Nat) (p : A → Bool) (l : List A) :
    total (fun _ => c) p l = c * l.countP p := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    rw [total,List.countP_cons,ih]
    cases e : p a <;> simp [Nat.mul_succ,Nat.add_comm]

/-- Any target reference weights depending only on the terminal stock.
The launch weights need not be comparable across different terminals. -/
theorem weighted_chart (l : List S) (w : S → Nat)
    (keep : S → Bool) (mask pat : S → Word n)
    (k : Nat) (size : ∀ s, keep s = true → weight (mask s) = k) :
    2^k * total (fun x => w x.1) (eventAt keep mask pat) (box l (words n)) =
      total (fun x => w x.1) (fun x => keep x.1) (box l (words n)) := by
  induction l with
  | nil => simp [box,total]
  | cons s l ih =>
    have mx : box (s::l) (words n) =
        ((words n).map fun e => (s,e)) ++ box l (words n) := rfl
    rw [mx,total_append,total_append,Nat.mul_add,ih,total_map,total_map]
    simp only [total_const]
    cases hkept : keep s
    · simp [eventAt,hkept]
    · have a := word_cylinder (mask s) (pat s)
      rw [size s hkept] at a
      simp [eventAt,hkept,words_length]
      rw [← a]
      ac_rfl

/-- Hits, survivors and reference weights as functions of the launch row. -/
def hits (a : Script S n) (keep : S → Bool) (mask pat : S → Word n)
    (x : S × Word n) := eventAt keep mask pat ((history a).go x)

def stays (a : Script S n) (keep : S → Bool)
    (x : S × Word n) := keep ((history a).go x).1

def ref (a : Script S n) (w : S → Nat)
    (x : S × Word n) := w ((history a).go x).1

theorem weighted_fibres (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l) (w : S → Nat)
    (keep : S → Bool) (mask pat : S → Word n)
    (k : Nat) (size : ∀ s, keep s = true → weight (mask s) = k) :
    2^k * total (ref a w) (hits a keep mask pat) (box l (words n)) =
      total (ref a w) (stays a keep) (box l (words n)) := by
  have pr := transport (history a) (box l (words n)) (box_nodup h (words_nodup n))
    (fun x => box_mem (cover x.1) (words_mem n x.2))
  have hn := total_perm (fun x => w x.1) (eventAt keep mask pat) pr
  have hd := total_perm (fun x => w x.1) (fun x => keep x.1) pr
  rw [total_map] at hn hd
  unfold ref hits stays
  rw [hn,hd]
  exact weighted_chart l w keep mask pat k size

/-- Pointwise test K*hit-survived has range of width at most K. -/
theorem reweight (u v : A → Nat) (l : List A) (hit keep : A → Bool)
    (inside : ∀ x, hit x = true → keep x = true) (r : Nat) :
    (r+1) * total u hit l + total v keep l ≤ total u keep l + (r+1) * total v hit l +
      r * extra u v l + extra v u l := by
  induction l with
  | nil => simp [total,extra]
  | cons x l ih =>
    have pos := Nat.mul_le_mul_left r (show u x ≤ v x + (u x-v x) by omega)
    rw [Nat.mul_add] at pos
    specialize inside x
    simp only [total,extra,Nat.mul_add,Nat.succ_mul] at ih ⊢
    cases a : hit x <;> cases b : keep x <;> simp [a,b] at inside ⊢ <;> omega

/-- A one-sided excess bound with integer counts. After matching total mass,
each directional excess is the total variation numerator. -/
theorem robustness (a : Script S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (keep : S → Bool) (mask pat : S → Word n)
    (k : Nat) (size : ∀ s, keep s = true → weight (mask s) = k)
    (w : S → Nat) (u : S × Word n → Nat) :
    let z := box l (words n)
    let v := ref a w
    2^k * total u (hits a keep mask pat) z ≤ total u (stays a keep) z +
      (2^k-1) * extra u v z + extra v u z := by
  have hs : ∀ x, hits a keep mask pat x = true → stays a keep x = true := by
    intro x hx
    exact (Bool.and_eq_true_iff.mp hx).1
  have q := reweight u (ref a w) (box l (words n)) _ _ hs (2^k-1)
  rw [Nat.sub_add_cancel (Nat.pow_pos (by decide : 0 < 2)),weighted_fibres a l h cover w _ _ _ k size] at q
  dsimp only
  omega

/- Each ticket can inspect the post-load state and every later pair.
These data determine the entire remaining trajectory. -/
def Tickets (S : Type) : Nat → Type
  | 0 => Unit
  | k+1 => (S → Word k → BitPair → Nat) × Tickets S k

def normal (c : Nat) (b : S → Word n → BitPair → Nat) :=
  ∀ s x, b s x (false,false) + b s x (false,true) +
    b s x (true,false) + b s x (true,true) = 4*c

def valid (c : Nat) : {k : Nat} → Tickets S k → Prop
  | 0, _ => True
  | k+1, b => normal c b.1 ∧ valid c (k := k) b.2

def reward (terminal : S → Nat) : {k : Nat} → Script S k → Tickets S k → S × Word k → Nat
  | 0, _, _, x => terminal x.1
  | k+1, a, b, x =>
    let y := (first a.1).go x
    b.1 y.1 y.2.2 y.2.1 * reward terminal (k := k) a.2 b.2 (y.1,y.2.2)

def amount (f : A → Nat) := total f (fun _ => true)

private theorem amount_map (l : List A) (g : A → B) (f : B → Nat) :
    amount f (l.map g) = amount (fun a => f (g a)) l := total_map _ _ _ _

private theorem amount_append (f : A → Nat) (l r : List A) :
    amount f (l++r) = amount f l + amount f r := total_append ..

private theorem amount_scale (l : List A) (c : Nat) (f : A → Nat) :
    c * amount f l = amount (fun x => c * f x) l := by
  induction l with
  | nil => simp [amount,total]
  | cons a l ih =>
    unfold amount at *
    simp only [total,if_true,Nat.mul_add,ih]

private theorem amount_box (l : List A) (r : List B) (f : A × B → Nat) :
    amount f (box l r) = amount (fun a => amount (fun b => f (a,b)) r) l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have e : box (a::l) r = (r.map fun b => (a,b)) ++ box l r := rfl
    rw [e,amount_append,amount_map,ih]
    rfl

private theorem amount_four (l : List A) (u v w z : A → Nat) :
    amount u l + amount v l + amount w l + amount z l =
    amount (fun x => u x + v x + w x + z x) l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    unfold amount at *
    simp only [total,if_true]
    omega

theorem charge_one (l : List S) (c : Nat) (b : S → Word n → BitPair → Nat)
    (hb : normal c b) (f : S × Word n → Nat) :
    amount (fun y => b y.1 y.2.2 y.2.1 * f (y.1,y.2.2)) (box l (words (n+1))) =
    (4*c) * amount f (box l (words n)) := by
  rw [amount_box,amount_box l (words n) f,amount_scale]
  apply congrArg (fun g => amount g l)
  funext s
  simp only [words,box,pairs,List.flatMap_cons,List.flatMap_nil,List.append_nil,
    amount_append,amount_map]
  rw [← Nat.add_assoc,← Nat.add_assoc,amount_four,amount_scale]
  apply congrArg (fun g => amount g (words n))
  funext x
  simp only [← Nat.add_mul,hb s x]

/-- Reversible apparatus with variable timing and future-dependent wagers.
The terminal factor can be an arbitrary test on the entire terminal field. -/
theorem product_law (a : Script S n) (b : Tickets S n) (c : Nat) (v : valid c b)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l) (terminal : S → Nat) :
    amount (reward terminal a b) (box l (words n)) =
      (4*c)^n * amount terminal l := by
  induction n with
  | zero =>
    rw [amount_box,Nat.pow_zero,Nat.one_mul]
    simp [words,amount,total,reward]
  | succ n ih =>
    let f := reward terminal a.2 b.2
    let weight : S × Word (n+1) → Nat := fun y => b.1 y.1 y.2.2 y.2.1 * f (y.1,y.2.2)
    have perm := transport (first a.1) (box l (words (n+1)))
      (box_nodup h (words_nodup _)) (fun x => box_mem (cover x.1) (words_mem _ x.2))
    have pull : amount weight ((box l (words (n+1))).map (first a.1).go) =
        amount weight (box l (words (n+1))) := total_perm _ _ perm
    rw [amount_map] at pull
    change amount (fun x => weight ((first a.1).go x)) _ = _
    rw [pull]
    unfold weight f
    rw [charge_one l c b.1 v.1,ih a.2 b.2 v.2,Nat.pow_succ]
    ac_rfl

def Picks (S : Type) : Nat → Type
  | 0 => Unit
  | k+1 => (S → Word k → Bool) × Picks S k

def ticketsFor : {k : Nat} → Picks S k → Tickets S k
  | 0, _ => ()
  | k+1, p =>
    ((fun s x e => if p.1 s x then (if pairHit e then 4 else 0) else 1),
      ticketsFor (k := k) p.2)

theorem tickets_valid (p : Picks S n) : valid 1 (ticketsFor p) := by
  induction n with
  | zero => trivial
  | succ n ih =>
    simp only [ticketsFor,valid]
    refine ⟨?_,ih _⟩
    intro s x
    cases h : p.1 s x <;> simp [pairHit,h]

def picked : {k : Nat} → Script S k → Picks S k → S × Word k → Nat
  | 0, _, _, _ => 0
  | k+1, a, p, x =>
    let y := (first a.1).go x
    (p.1 y.1 y.2.2).toNat + picked (k := k) a.2 p.2 (y.1,y.2.2)

def allRight : {k : Nat} → Script S k → Picks S k → S × Word k → Bool
  | 0, _, _, _ => true
  | k+1, a, p, x =>
    let y := (first a.1).go x
    (!(p.1 y.1 y.2.2) || pairHit y.2.1) && allRight (k := k) a.2 p.2 (y.1,y.2.2)

private theorem add_ticket (take right kept others : Bool) (k : Nat) :
    ((if take then (if right then 4 else 0) else 1) *
      (if kept && others then 4^k else 0)) =
    (if kept && ((!take || right) && others) then 4^(take.toNat+k) else 0) := by
  cases take <;> cases right <;> cases kept <;> cases others <;> simp [Nat.pow_add]

theorem reward_formula (a : Script S n) (p : Picks S n) (K : S → Bool) (x : S × Word n) :
    reward (fun s => (K s).toNat) a (ticketsFor p) x =
    if stays a K x && allRight a p x then 4^picked a p x else 0 := by
  induction n with
  | zero =>
    simp [allRight,stays,reward,history,Turn.unit,picked]
    cases K x.1 <;> rfl
  | succ n ih =>
    simp only [reward,ticketsFor,allRight,picked,ih,stays,history,Turn.thenDo,remaining]
    exact add_ticket _ _ _ _ _

theorem exceeds (f : A → Nat) (p : A → Bool) (k : Nat)
    (hk : ∀ x, p x = true → k ≤ f x) (l : List A) :
    k * l.countP p ≤ amount f l := by
  induction l with
  | nil => simp [amount,total]
  | cons x l ih =>
    rw [List.countP_cons,Nat.mul_add]
    specialize hk x
    unfold amount at *
    cases e : p x <;> simp [total,e] at hk ⊢ <;> omega

theorem amount_test (K : S → Bool) (l : List S) :
    amount (fun s => (K s).toNat) l = l.countP K := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    unfold amount at *
    cases e : K x <;> simp [total,e,ih,Nat.add_comm]

/-- No conditioning on the number retained. The denominator may be
restricted to an arbitrary preassigned set of terminal fields. -/
theorem retained_bound (a : Script S n) (p : Picks S n)
    (l : List S) (h : l.Nodup) (cover : ∀ s, s ∈ l)
    (K : S → Bool) (m : Nat) :
    4^m * (box l (words n)).countP
      (fun x => stays a K x && allRight a p x && decide (m ≤ picked a p x)) ≤
    4^n * l.countP K := by
  have law := product_law a (ticketsFor p) 1 (tickets_valid p) l h cover
    (fun s => (K s).toNat)
  rw [Nat.mul_one,amount_test] at law
  rw [← law]
  apply exceeds
  intro x hx
  obtain ⟨hw,hm⟩ := Bool.and_eq_true_iff.mp hx
  rw [reward_formula,if_pos hw]
  exact Nat.pow_le_pow_right (by decide) (of_decide_eq_true hm)

namespace Rounded

/-- The two opposite signs of one binary loading stripe. -/
def dose (negative x : Bool) : Nat :=
  if x then 0 else if negative then 7 else 1

theorem tag_invariant (j k : Nat) (p q : D) (x : Bool) :
    ((sub8 (j+dose false x) p).val + (sub8 (k+dose true x) q).val)%8 =
    ((sub8 j p).val + (sub8 k q).val)%8 := by
  cases x <;> simp [dose,sub8] <;> omega

/-- A known previous digit plus the retained current slice gives a perfect
bit from a single driven contact, either polarity. -/
theorem known_old_bit (j : Nat) (p : D) (negative x y : Bool)
    (same : sub8 (j+dose negative x) p = sub8 (j+dose negative y) p) :
    x = y := by
  have eq := congrArg Fin.val same
  cases negative <;> cases x <;> cases y <;> simp [dose,sub8] at eq ⊢ <;> omega

end Rounded

end RecoveryFibre
