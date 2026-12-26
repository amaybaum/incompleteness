import Branches
/-! Translate all internal relabellings into actual reading offsets.
Each RawTree step joins separate subtrees, reads one difference on a
dropped wire, and sums the other coordinate of that wire. -/
open Lean.Grind Std Distill Join SplitCompare Maximal Branches
namespace Records
variable {R : Type} [Field R]

def take3 {A : Type} (u : Row A) (x : Z) :=
  if x = 0 then u.a else if x = 1 then u.b else u.c
def cell (u : Grid R) (x y : Z) := take3 (take3 u x) y
def pull (u : Grid R) (a b : Z) :=
  Join.mk (fun x y => cell u (x+a) (y+b))

theorem abc : ∀ i : Z, i=0 ∨ i=1 ∨ i=2 := by decide
omit [Field R] in
theorem cell_mk (v : Tab R) (x y : Z) : cell (Join.mk v) x y = v x y := by
  rcases abc x with rfl|rfl|rfl <;> rcases abc y with rfl|rfl|rfl <;> rfl

omit [Field R] in
theorem view (u : Grid R) (a b x y : Z) :
    cell (pull u a b) x y = cell u (x+a) (y+b) := cell_mk _ _ _

omit [Field R] in
theorem turn_cell (u : Grid R) (x y : Z) : cell (turn u) x y = cell u y x := by
  rcases abc x with rfl|rfl|rfl <;> rcases abc y with rfl|rfl|rfl <;> rfl

omit [Field R] in
theorem ext {u v : Grid R} (e : ∀ x y, cell u x y = cell v x y) : u=v :=
  congrArg Join.mk (funext fun x => funext fun y => e x y)

theorem add0 : ∀ i : Z, i+0=i := by decide
theorem assoc : ∀ i j k : Z, i+j+k=i+(j+k) := by decide

theorem moved (f : Z → R) (a : Z) : sum3 (fun i => f (i+a)) = sum3 f := by
  rcases abc a with rfl|rfl|rfl <;> simp only [sum3,plus3] <;> grind

omit [Field R] in
theorem roll_pull (u : Grid R) (x y : Z) (b : Bool) :
    roll b (pull u x y) = pull u ((if b then 0 else 1)+x) ((if b then 1 else 0)+y) := by
  have hx (t : Grid R) (i j : Z) : cell (roll false t) i j = cell t (i+1) (j+0) := by
    rcases abc i with rfl|rfl|rfl <;> rw [add0] <;> rfl
  have hy (t : Grid R) (i j : Z) : cell (roll true t) i j = cell t (i+0) (j+1) := by
    rw [add0]
    rcases abc j with rfl|rfl|rfl <;> rcases abc i with rfl|rfl|rfl <;> rfl
  apply ext
  intro i j
  cases b <;> simp only [hx,hy,view,assoc] <;> rfl

/-- Agreement fibre x₂−x₁=s with retained (x₁,y₁+y₂). -/
def X (s : Z) (u v : Grid R) :=
  Join.mk (fun x y => sum3 fun z => cell u x z * cell v (x+s) (y-z))
def contact (b : Bool) (s : Z) (u v : Grid R) :=
  if b then turn (X s (turn u) (turn v)) else X s u v

theorem zero (b : Bool) (u v : Grid R) : gate b u v = contact b 0 u v := by
  cases b <;> rfl

theorem X_move (u v : Grid R) (i j k l : Z) :
    X 0 (pull u i j) (pull v k l) = pull (X (k-i) u v) i (j+l) := by
  have first : ∀ x i k : Z, x+i+(k-i) = x+0+k := by decide
  have second : ∀ y j l z : Z, y+(j+l)-(z+j) = y-z+l := by decide
  apply ext
  intro x y
  simp only [view,X,cell_mk]
  rw [← moved (fun z => cell u (x+i) z * cell v (x+i+(k-i)) (y+(j+l)-z)) j]
  simp only [first,second]

omit [Field R] in
theorem swapped (u : Grid R) (i j : Z) : turn (pull u i j) = pull (turn u) j i := by
  apply ext
  intro x y
  simp only [turn_cell,view]

theorem gate_move (u v : Grid R) (i j k l : Z) (b : Bool) :
    gate b (pull u i j) (pull v k l) =
    pull (contact b (if b then l-j else k-i) u v)
      (if b then i+k else i) (if b then j else j+l) := by
  rw [zero]
  cases b
  · exact X_move u v i j k l
  · simp [contact,swapped,X_move]

def readX (u : Grid R) (i : Z) := sum3 (cell u i)
def readY (u : Grid R) (j : Z) := sum3 (fun i => cell u i j)

theorem readX_move (u : Grid R) (a b i : Z) : readX (pull u a b) i = readX u (i+a) := by
  unfold readX
  exact (congrArg sum3 (funext (view u a b i))).trans (moved _ b)

theorem readY_move (u : Grid R) (a b j : Z) : readY (pull u a b) j = readY u (j+b) := by
  unfold readY
  simp only [view]
  exact moved (fun i => cell u i (j+b)) a

theorem cmp_move (u : Grid R) (v : Tab R) (a b i j : Z) :
    matchAt (pull u a b) (shift v i j) = matchAt u (shift v (i-a) (j+b)) := by
  have xeq : ∀ i a x : Z, i-a+(x+a)=i+x := by decide
  have yeq : ∀ j b y : Z, j+b-(y+b)=j-y := by decide
  let z (x y : Z) := cell u x y * v (i-a+x) (j+b-y)
  change sigma (fun x y => cell (pull u a b) x y * v (i+x) (j-y)) = sigma z
  have h : (fun x y => cell (pull u a b) x y * v (i+x) (j-y)) =
      (fun x y => z (x+a) (y+b)) := by
    funext x y
    simp only [view,z,xeq,yeq]
  rw [h]
  unfold sigma
  simp only [moved]
  exact moved (fun x => sum3 (z x)) a

inductive RawTree (S : Fam R) : Grid R → List (Tab R) → Prop where
  | pair (w : Tab R) : S w → RawTree S (Join.mk (Join.pair w)) [w,w]
  | triple (w : Tab R) : S w → RawTree S (Join.mk (Join.triple w)) [w,w,w]
  | step {u v a d} (b : Bool) (s : Z) :
      RawTree S u a → RawTree S v d → RawTree S (contact b s u v) (a ++ d)

inductive Raw (S : Fam R) : R → List (Tab R) → Prop where
  | x {u a} (i : Z) : RawTree S u a → Raw S (readX u i) a
  | y {u a} (j : Z) : RawTree S u a → Raw S (readY u j) a
  | cmp {u a v} (i j : Z) :
      RawTree S u a → S v → Raw S (matchAt u (shift v i j)) (a ++ [v])

variable {S : Fam R}

theorem offsets {u : Grid R} {a} (t : Trace S u a) :
    ∃ v i j, RawTree S v a ∧ u=pull v i j := by
  induction t with
  | pair w hw => exact ⟨_,0,0,.pair w hw,rfl⟩
  | triple w hw => exact ⟨_,0,0,.triple w hw,rfl⟩
  | relabel b _ ih =>
    obtain ⟨v,i,j,h,rfl⟩ := ih
    exact ⟨_,_,_,h,roll_pull v i j b⟩
  | step b _ _ ih jh =>
    obtain ⟨u,i,j,h,rfl⟩ := ih
    obtain ⟨v,k,l,g,rfl⟩ := jh
    exact ⟨_,_,_,.step b _ h g,gate_move u v i j k l b⟩

theorem compile {p : R} {a} (t : Record S p a) : Raw S p a := by
  cases t with
  | row0 h =>
    obtain ⟨u,i,j,tree,rfl⟩ := offsets h
    change Raw S (readX (pull u i j) 0) _
    rw [readX_move]
    exact .x _ tree
  | row1 h =>
    obtain ⟨u,i,j,tree,rfl⟩ := offsets h
    change Raw S (readX (pull u i j) 1) _
    rw [readX_move]
    exact .x _ tree
  | col1 h =>
    obtain ⟨u,i,j,tree,rfl⟩ := offsets h
    change Raw S (readY (pull u i j) 1) _
    rw [readY_move]
    exact .y _ tree
  | cmp i j h hv =>
    obtain ⟨u,k,l,tree,rfl⟩ := offsets h
    rw [cmp_move]
    exact .cmp _ _ tree hv

theorem copies {A : Type} (n k : Nat) (w : A) :
    List.replicate (n+k) w = List.replicate n w ++ List.replicate k w := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_add,List.replicate_succ,ih,List.replicate_succ,List.cons_append]

theorem chain_raw {u : Grid R} {w : Tab R} {k : Nat}
    (h : RawTree S u (List.replicate k w)) (b : Bool) {n : Nat} (hn : 0<n) :
    RawTree S (chain b u n) (List.replicate (k*n) w) := by
  cases n with
  | zero => omega
  | succ d =>
    induction d with
    | zero => rw [chain_one,Nat.mul_one]; exact h
    | succ d ih =>
      rw [chain_next,zero,Nat.mul_succ,copies]
      exact .step _ _ (ih (by omega)) h

theorem mixed {w v : Tab R} (hw : S w) (hv : S v) (i j : Z) {n m : Nat}
    (hn : 0<n) (hm : 0<m) :
    Raw S (Reduced.probe w v i j n m) (List.replicate (3*n*m) w ++ [v]) := by
  have t : RawTree S (Join.mk (Join.triple w)) (List.replicate 3 w) := .triple w hw
  exact .cmp i j (chain_raw (chain_raw t false hn) true hm) hv

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- A finite sum with its individual unweighted record leaves. -/
inductive Combination (T : Fam R) : R → Prop where
  | leaf {p a} : Raw T p a → 0<a.length → (∀ w ∈ a, T w) → Combination T p
  | add {p q} : Combination T p → Combination T q → Combination T (p+q)
  | mul {p} (k : R) : 0≤k → Combination T p → Combination T (k*p)

theorem expansion {p : R} (k : Generated.Result S p) : Combination S p := by
  have out := Branches.expand k
  clear k
  induction out with
  | leaf t => exact .leaf (compile t) (record_inputs t).1 (record_inputs t).2
  | add _ _ i j => exact .add i j
  | mul a ha _ i => exact .mul a ha i

theorem extract {p : R} (k : Generated.Result S p) (neg : p < 0) :
    ∃ q a, Raw S q a ∧ 0 < a.length ∧ (∀ w ∈ a, S w) ∧ q < 0 := by
  obtain ⟨q,a,t,h⟩ := Branches.extract k neg
  exact ⟨q,a,compile t,(record_inputs t).1,(record_inputs t).2,h⟩

def PureTest (w : Tab R) := ∀ p a, Raw (fun u => u=w) p a → 0 ≤ p

theorem necessity (arch : Distill.Arch R) (T : Fam R) (norm : ∀ w, T w → sigma w=1)
    (solo : ∀ w, T w → PureTest w) (cross : Reduced.CrossPass T) :
    Maximal.below T ord ∨ Maximal.below T quant :=
  Branches.reduced arch T norm
    (fun w hw _ _ t => solo w hw _ _ (compile t)) cross
end Records
