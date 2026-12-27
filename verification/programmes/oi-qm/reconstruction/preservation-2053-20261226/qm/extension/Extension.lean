import Std

namespace Projective

variable {A O S T W : Type}

structure Machine (S A O : Type) where
  out : S → A → O
  next : S → A → S

structure Factors (big : Machine S A O) (small : Machine T A O) (f : S → T) : Prop where
  read : ∀ s a, big.out s a = small.out (f s) a
  move : ∀ s a, f (big.next s a) = small.next (f s) a

abbrev Hist (A O : Type) := List (A × O)
abbrev Policy (A O : Type) := Hist A O → Option A

-- Most recent public action and output at the head. A stopped run stays put.
def run (M : Machine S A O) (p : Policy A O) : Nat → S → Hist A O → Hist A O × S
  | 0, s, h => (h, s)
  | k+1, s, h =>
    match p h with
    | none => run M p k s h
    | some a => run M p k (M.next s a) ((a, M.out s a) :: h)

def play (M : Machine S A O) (p : Policy A O) (k : Nat) (s : S) (h : Hist A O) :=
  (run M p k s h).1

theorem halted (M : Machine S A O) (p : Policy A O) (h : Hist A O)
    (stop : p h = none) (k : Nat) (s : S) : run M p k s h = (h,s) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [run, stop, ih]

def mapped (f : S → T) (r : Hist A O × S) : Hist A O × T := (r.1, f r.2)

theorem run_factor {big : Machine S A O} {small : Machine T A O} {f : S → T}
    (F : Factors big small f) (p : Policy A O) (k : Nat) (s : S) (h : Hist A O) :
    mapped f (run big p k s h) = run small p k (f s) h := by
  induction k generalizing s h with
  | zero => rfl
  | succ k ih =>
    simp only [run]
    cases p h with
    | none => exact ih s h
    | some a => simp only [ih, F.read, F.move]

theorem play_factor {big : Machine S A O} {small : Machine T A O} {f : S → T}
    (F : Factors big small f) (p : Policy A O) (k : Nat) (s : S) (h : Hist A O) :
    play big p k s h = play small p k (f s) h :=
  congrArg Prod.fst (run_factor F p k s h)

variable {X : Nat → Type}

abbrev Links (X : Nat → Type) := (n : Nat) → X (n+1) → X n
abbrev Views (X : Nat → Type) (S : Type) := (n : Nat) → S → X n

def Covers (r : Links X) : Prop := ∀ n x, ∃ y, r n y = x

structure Thread (r : Links X) where
  val : (n : Nat) → X n
  agree : ∀ n, r n (val (n+1)) = val n

noncomputable def climb (r : Links X) (c : Covers r) (x : X 0) : (n : Nat) → X n
  | 0 => x
  | n+1 => Classical.choose (c n (climb r c x n))

theorem through (r : Links X) (c : Covers r) (i : Nat) (x : X i) :
    ∃ t : Thread r, t.val i = x := by
  induction i generalizing X with
  | zero =>
    have h : ∀ n, r n (climb r c x (n+1)) = climb r c x n :=
      fun n => Classical.choose_spec (c n (climb r c x n))
    exact ⟨⟨climb r c x,h⟩, rfl⟩
  | succ i ih =>
    obtain ⟨t, ht⟩ := ih (X := fun k => X (k+1))
      (fun k => r (k+1)) (fun k => c (k+1)) x
    let f : (k : Nat) → X k
      | 0 => r 0 (t.val 0)
      | k+1 => t.val k
    have h : ∀ k, r k (f (k+1)) = f k := by
      intro k
      cases k with
      | zero => rfl
      | succ k => exact t.agree k
    exact ⟨⟨f,h⟩,ht⟩

structure Tower (X : Nat → Type) (A O : Type) where
  drop : Links X
  read : (n : Nat) → X (n+1) → A → O
  down : (n : Nat) → X (n+1) → A → X n

structure Squares (D : Tower X A O) : Prop where
  see : ∀ n x a, D.read (n+1) x a = D.read n (D.drop (n+1) x) a
  move : ∀ n x a, D.drop n (D.down (n+1) x a) = D.down n (D.drop (n+1) x) a

structure Projects (r : Links X) (v : Views X S) : Prop where
  onto : ∀ n x, ∃ s, v n s = x
  agree : ∀ n s, r n (v (n+1) s) = v n s

structure Implements (D : Tower X A O) (M : Machine S A O) (v : Views X S)
    : Prop extends Projects D.drop v where
  see : ∀ n s a, M.out s a = D.read n (v (n+1) s) a
  move : ∀ n s a, v n (M.next s a) = D.down n (v (n+1) s) a

variable {r : Links X} {v : Views X S} {D : Tower X A O} {M : Machine S A O}

theorem covers_of_projects (P : Projects r v) : Covers r := by
  intro n x
  obtain ⟨s, rfl⟩ := P.onto n x
  exact ⟨v (n+1) s, P.agree n s⟩

theorem squares_of_implements (I : Implements D M v) : Squares D := by
  constructor
  · intro n x a
    obtain ⟨s, rfl⟩ := I.onto (n+2) x
    rw [I.agree, ← I.see, ← I.see]
  · intro n x a
    obtain ⟨s, rfl⟩ := I.onto (n+2) x
    rw [I.agree (n+1), ← I.move, ← I.move, I.agree]

def views (r : Links X) : Views X (Thread r) := fun n t => t.val n

def limit (C : Squares D) : Machine (Thread D.drop) A O where
  out t a := D.read 0 (t.val 1) a
  next t a :=
    { val := fun n => D.down n (t.val (n+1)) a
      agree := by
        intro n
        rw [C.move, t.agree] }

theorem implements_limit (c : Covers D.drop) (C : Squares D) :
    Implements D (limit C) (views D.drop) := by
  constructor
  · exact ⟨through D.drop c, fun n s => s.agree n⟩
  · intro n s a
    induction n with
    | zero => rfl
    | succ n ih =>
      change _ = D.read (n+1) (s.val (n+2)) a
      rw [C.see, s.agree]
      exact ih
  · intro n s a
    rfl

-- A stopped computation drops only the excess description of its current state.
def windowRun (D : Tower X A O) (p : Policy A O) (j : Nat) :
    (k : Nat) → X (j+k) → Hist A O → Hist A O × X j
  | 0, x, h => (h,x)
  | k+1, x, h =>
    match p h with
    | none => windowRun D p j k (D.drop (j+k) x) h
    | some a => windowRun D p j k (D.down (j+k) x a) ((a,D.read (j+k) x a) :: h)

theorem project_run (I : Implements D M v) (p : Policy A O) (j k : Nat)
    (s : S) (h : Hist A O) :
    mapped (v j) (run M p k s h) = windowRun D p j k (v (j+k) s) h := by
  induction k generalizing s h with
  | zero => rfl
  | succ k ih =>
    simp only [run, windowRun]
    cases p h with
    | none => simp only [ih, Nat.add_succ, I.agree]
    | some a => simp only [ih, I.see (j+k), I.move, Nat.add_succ]

-- W is an arbitrary codomain. This checks agreement of cylinder weights,
-- without assuming numerical operations, probability or countable extension.
abbrev Law (S W : Type) := (S → Prop) → W
abbrev Levels (X : Nat → Type) (W : Type) := (n : Nat) → Law (X n) W

def Consistent (r : Links X) (μ : Levels X W) : Prop :=
  ∀ n E, μ (n+1) (fun x => E (r n x)) = μ n E

def Mass (v : Views X S) (μ : Levels X W) (E : S → Prop) (w : W) : Prop :=
  ∃ n P, E = (fun s => P (v n s)) ∧ μ n P = w

def UniqueMass (v : Views X S) (μ : Levels X W) : Prop :=
  ∀ E u w, Mass v μ E u → Mass v μ E w → u = w

variable {μ : Levels X W}

theorem raise_level (P : Projects r v) (L : Consistent r μ) (k n : Nat)
    (E : X n → Prop) (F : X (n+k) → Prop)
    (same : ∀ s, E (v n s) = F (v (n+k) s)) :
    μ n E = μ (n+k) F := by
  induction k generalizing n with
  | zero =>
    have h : E = F := by
      funext x
      obtain ⟨s, rfl⟩ := P.onto n x
      exact same s
    rw [h]
    rfl
  | succ k ih =>
    revert F
    rw [Nat.add_succ, ← Nat.succ_add]
    intro F same
    rw [← L n E]
    apply ih (n+1) (fun x => E (r n x)) F
    intro s
    exact (congrArg E (P.agree n s)).trans (same s)

theorem unique_mass_iff (P : Projects r v) (μ : Levels X W) :
    UniqueMass v μ ↔ Consistent r μ := by
  constructor
  · intro U n E
    apply U (fun s => E (v n s))
    · refine ⟨n+1, fun x => E (r n x), ?_, rfl⟩
      funext s
      exact (congrArg E (P.agree n s)).symm
    · exact ⟨n,E,rfl,rfl⟩
  · intro L E u w U V
    obtain ⟨n,B,rfl,rfl⟩ := U
    obtain ⟨m,F,h,rfl⟩ := V
    cases Nat.le_total n m with
    | inl le =>
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le
      exact raise_level P L k n B F (congrFun h)
    | inr le =>
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le
      exact (raise_level P L k m F B (congrFun h.symm)).symm

theorem exact_tower (D : Tower X A O) (μ : Levels X W) :
    (Covers D.drop ∧ Squares D ∧ Consistent D.drop μ) ↔
    ∃ (S : Type) (M : Machine S A O) (v : Views X S), Implements D M v ∧ UniqueMass v μ := by
  constructor
  · rintro ⟨c,C,L⟩
    have I := implements_limit c C
    exact ⟨Thread D.drop,limit C,views D.drop,I,(unique_mass_iff I.toProjects μ).mpr L⟩
  · rintro ⟨S,M,v,I,U⟩
    exact ⟨covers_of_projects I.toProjects,squares_of_implements I,
      (unique_mass_iff I.toProjects μ).mp U⟩

theorem adaptive_mass (I : Implements D M v) (U : UniqueMass v μ)
    (p : Policy A O) (j k : Nat) (h : Hist A O) (E : Hist A O × X j → Prop) (w : W) :
    Mass v μ (fun s => E (mapped (v j) (run M p k s h))) w ↔
      μ (j+k) (fun x => E (windowRun D p j k x h)) = w := by
  have witness : Mass v μ (fun s => E (mapped (v j) (run M p k s h)))
      (μ (j+k) (fun x => E (windowRun D p j k x h))) := by
    refine ⟨j+k, fun x => E (windowRun D p j k x h), ?_, rfl⟩
    funext s
    rw [project_run I]
  exact ⟨fun hyp => U _ _ _ witness hyp, fun eq => eq ▸ witness⟩

-- Fully specified, all-time factors on a common alphabet form a special case.
def literal (r : Links X) (N : (n : Nat) → Machine (X n) A O) : Tower X A O where
  drop := r
  read n := (N (n+1)).out
  down n x a := (N n).next (r n x) a

variable {N : (n : Nat) → Machine (X n) A O}

theorem literal_squares (F : ∀ n, Factors (N (n+1)) (N n) (r n)) :
    Squares (literal r N) := by
  constructor
  · exact fun n => (F (n+1)).read
  · exact fun n x a => (F n).move (r (n+1) x) a

theorem literal_factors (F : ∀ n, Factors (N (n+1)) (N n) (r n))
    (I : Implements (literal r N) M v) (n : Nat) : Factors M (N n) (v n) := by
  have drop : ∀ s, r n (v (n+1) s) = v n s := I.agree n
  constructor
  · intro s a
    rw [I.see n]
    change (N (n+1)).out (v (n+1) s) a = _
    rw [(F n).read, drop]
  · intro s a
    rw [I.move n]
    change (N n).next (r n (v (n+1) s)) a = _
    rw [drop]

theorem collapse (F : ∀ n, Factors (N (n+1)) (N n) (r n))
    (I : Implements (literal r N) M v) (p : Policy A O) (k : Nat) (s : S) (h : Hist A O) :
    play M p k s h = play (N 0) p k (v 0 s) h :=
  play_factor (literal_factors F I 0) p k s h

-- Growing windows with a bit exposed or complemented on each chosen action.
abbrev Bits (n : Nat) := Fin n → Bool

def tape : Machine (Nat → Bool) Bool Bool where
  out s a := if a then !(s 0) else s 0
  next s _ := fun i => s (i+1)

def windows : Tower Bits Bool Bool where
  drop _ x i := x i.castSucc
  read _ x a := if a then !(x 0) else x 0
  down _ x _ i := x i.succ

def initialBits : Views Bits (Nat → Bool) := fun _ s i => s i.val

def fillBits {n : Nat} (x : Bits n) : Nat → Bool :=
  fun i => if h : i < n then x ⟨i,h⟩ else false

theorem tape_implements : Implements windows tape initialBits := by
  constructor
  · constructor
    · intro n x
      refine ⟨fillBits x, ?_⟩
      funext i
      exact dif_pos i.isLt
    · intro n s
      rfl
  · intro n s a
    rfl
  · intro n s a
    rfl

theorem tape_nonconstant :
    tape.out (fun _ => false) false ≠ tape.out (fun _ => true) false ∧
    tape.out (fun _ => false) false ≠ tape.out (fun _ => false) true := by
  constructor <;> decide

def repeatFrom (M : Machine S Bool Bool) (s : S) : Nat → S
  | 0 => s
  | i+1 => M.next (repeatFrom M s i) false

def bitAt (M : Machine S Bool Bool) (s : S) (i : Nat) :=
  M.out (repeatFrom M s i) false

theorem tape_shift (s : Nat → Bool) (i j : Nat) : repeatFrom tape s i j = s (j+i) := by
  induction i generalizing j with
  | zero => rfl
  | succ i ih =>
    change repeatFrom tape s i (j+1) = _
    rw [ih, Nat.succ_add, Nat.add_succ]

theorem tape_all_words {n : Nat} (x : Bits n) :
    ∃ s, ∀ i : Fin n, bitAt tape s i.val = x i := by
  refine ⟨fillBits x, ?_⟩
  intro i
  change repeatFrom tape (fillBits x) i.val 0 = _
  rw [tape_shift, Nat.zero_add]
  exact dif_pos i.isLt

theorem finite_misses_word (M : Machine S Bool Bool) {n : Nat}
    (e : Fin n → S) (onto : ∀ s, ∃ i, e i = s) :
    ∃ x : Bits n, ∀ s, ∃ i : Fin n, bitAt M s i.val ≠ x i := by
  refine ⟨fun i => !(bitAt M (e i) i.val), ?_⟩
  intro s
  obtain ⟨i,rfl⟩ := onto s
  refine ⟨i, ?_⟩
  change bitAt M (e i) i.val ≠ !(bitAt M (e i) i.val)
  cases bitAt M (e i) i.val <;> decide

def restrictLaw (v : Views X S) (law : Law S W) : Levels X W :=
  fun n E => law (fun s => E (v n s))

theorem restrict_consistent (P : Projects r v) (law : Law S W) :
    Consistent r (restrictLaw v law) := by
  intro n E
  apply congrArg law
  funext s
  exact congrArg E (P.agree n s)

end Projective
