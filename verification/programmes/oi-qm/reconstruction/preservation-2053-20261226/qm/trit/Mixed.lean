import Bridge
/-! Explicit ordered mixed experiments. Width-one agreement returns the input
tree unchanged. Equal subtrees give disjoint occurrences in the supply. -/
open Lean.Grind Std Join Distill Branches Records Maximal T9 T9Mask T9Circuit T9Compile
namespace T9Mixed
variable {R : Type}

/-- The unused zero case makes this a total function. Width claims are for
positive n and m only. -/
def repeatPlan (b : Bool) (t : Plan R) : Nat → Plan R
 | 0 => t
 | 1 => t
 | n+2 => .step b 0 (repeatPlan b t (n+1)) t

def branch (w : Tab R) (n m : Nat) : Plan R :=
  repeatPlan true (repeatPlan false (.triple w) n) m

def experiment (w v : Tab R) (i j : Z) (n m : Nat) : Finish R :=
  .cmp i j (branch w n m) v

theorem unary (t : Plan R) (b : Bool) : repeatPlan b t 1 = t := rfl

theorem repeat_labels {t : Plan R} {w : Tab R} {k : Nat}
    (h : t.supply.labels = List.replicate k w) (b : Bool) {n : Nat} (hn : 0<n) :
    (repeatPlan b t n).supply.labels = List.replicate (k*n) w := by
  cases n with
  | zero => omega
  | succ d =>
    induction d with
    | zero => rw [unary,Nat.mul_one]; exact h
    | succ d ih =>
      rw [repeatPlan,Plan.supply,Supply.labels,ih (by omega),h,Nat.mul_succ k (d+1),Records.copies]

theorem inputs (w v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment w v i j n m).supply.labels = List.replicate (3*n*m) w ++ [v] := by
  have h : (Plan.triple w).supply.labels = List.replicate 3 w := rfl
  exact congrArg (fun a => a ++ [v]) (repeat_labels (repeat_labels h false hn) true hm)

theorem width (w v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment w v i j n m).code.out.width = 3*n*m+1 := by
  let f := experiment w v i j n m
  change f.code.out.width = _
  rw [← f.code.p.width,f.supply.width,inputs w v i j hn hm,List.length_append,
    List.length_replicate]
  rfl

/-- A D seed has one unread output. No other node introduces one. -/
def skips : (a : Layout) → Mask a → Nat
 | .empty, _ => 0
 | .single, .skip => 1
 | .single, .x _ => 0
 | .single, .y _ => 0
 | .fork a b, m => skips a m.1 + skips b m.2

def pairSeeds : Plan R → Nat
 | .pair _ => 1
 | .triple _ => 0
 | .step _ _ l r => pairSeeds l + pairSeeds r

theorem unused (t : Plan R) : skips t.code.aux t.code.prior = pairSeeds t := by
  induction t with
  | pair _ => rfl
  | triple _ => rfl
  | step b s l r ih jh =>
    cases b <;> simp only [Plan.code,Open.merge,skips,test,Bool.false_eq_true,
      if_true,if_false,ih,jh,pairSeeds,Nat.zero_add]

theorem repeat_no_pair {t : Plan R} (h : pairSeeds t = 0) (b : Bool) (n : Nat) :
    pairSeeds (repeatPlan b t n) = 0 := by
  induction n with
  | zero => exact h
  | succ d ih =>
    cases d with
    | zero => exact h
    | succ d => rw [repeatPlan,pairSeeds,ih,h]

theorem mixed_reads_all (w v : Tab R) (i j : Z) (n m : Nat) :
    let f := experiment w v i j n m
    skips f.code.out f.code.tests = 0 := by
  have h : pairSeeds (branch w n m) = 0 :=
    repeat_no_pair (repeat_no_pair (t:=.triple w) rfl false n) true m
  change 0+(0+(skips (branch w n m).code.aux (branch w n m).code.prior + 0)) = 0
  rw [unused,h]

variable [Field R]

theorem repeat_grid (b : Bool) (t : Plan R) {n : Nat} (hn : 0<n) :
    (repeatPlan b t n).grid = chain b t.grid n := by
  cases n with
  | zero => omega
  | succ d =>
    induction d with
    | zero => rw [unary,chain_one]
    | succ d ih => rw [repeatPlan,Plan.grid,ih (by omega),chain_next b t.grid (d+1),Records.zero]

theorem scalar (w v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment w v i j n m).scalar = Reduced.probe w v i j n m := by
  unfold experiment branch
  rw [Finish.scalar,repeat_grid true _ hm,repeat_grid false _ hn]
  rfl

theorem weight (w v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    (experiment w v i j n m).weight = Reduced.probe w v i j n m :=
  (experiment w v i j n m).correct.trans (scalar w v i j hn hm)

theorem global (w v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    let f := experiment w v i j n m
    f.supply.labels = List.replicate (3*n*m) w ++ [v] ∧
    f.code.out.width = 3*n*m+1 ∧ skips f.code.out f.code.tests = 0 ∧
    InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
    fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests =
      Reduced.probe w v i j n m :=
  ⟨inputs w v i j hn hm,width w v i j hn hm,mixed_reads_all w v i j n m,
    (experiment w v i j n m).code.p.valid,weight w v i j hn hm⟩

theorem raw {S : Fam R} {w v : Tab R} (hw : S w) (hv : S v) (i j : Z) {n m : Nat}
    (hn : 0<n) (hm : 0<m) :
    let f := experiment w v i j n m
    Raw S f.weight f.supply.labels := by
  dsimp only
  rw [inputs w v i j hn hm,weight w v i j hn hm]
  exact Records.mixed hw hv i j hn hm

variable [LE R]

theorem cross_iff (S : Fam R) : Reduced.CrossPass S ↔
    ∀ w v, S w → S v → w ≠ v → ∀ i j n m, 0<n → 0<m →
      0 ≤ (experiment w v i j n m).weight := by
  constructor
  · intro h w v hw hv ne i j n m hn hm
    rw [weight w v i j hn hm]
    exact h w v hw hv ne i j n m hn hm
  · intro h w v hw hv ne i j n m hn hm
    rw [← weight w v i j hn hm]
    exact h w v hw hv ne i j n m hn hm

end T9Mixed
