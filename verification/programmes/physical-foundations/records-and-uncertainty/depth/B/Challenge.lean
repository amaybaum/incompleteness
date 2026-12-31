import Std

/- A direction is the XOR of two configurations. D below is the set of
   directions of an affine ensemble, relative to any one supported state.
   Vectors are ordered lists of sites. The first site is used for one
   elimination or test, with permutations available for routing. -/
namespace Challenge

inductive V : Nat → Type
  | nil : V 0
  | site {n : Nat} (q p : Bool) (tail : V n) : V (n+1)

open V

def zero : {n : Nat} → V n
  | 0 => nil
  | _ + 1 => site false false zero

def add : {n : Nat} → V n → V n → V n
  | _, nil, nil => nil
  | _, site q p r, site a b s => site (q ^^ a) (p ^^ b) (add r s)

def B : {n : Nat} → V n → V n → Bool
  | _, nil, nil => false
  | _, site q p r, site a b s => (q && b) ^^ (p && a) ^^ B r s

def Q : {n : Nat} → V n → Bool
  | _, nil => false
  | _, site q p r => (q && p) ^^ Q r

def blank : {n : Nat} → V n → Prop
  | _, nil => True
  | _, site q _ r => q = false ∧ blank r

variable {n : Nat}

@[simp] theorem B_zero_left (v : V n) : B zero v = false := by
  induction v with
  | nil => rfl
  | site q p r ih => simp [B, zero, ih]

@[simp] theorem B_zero_right (v : V n) : B v zero = false := by
  induction v with
  | nil => rfl
  | site q p r ih => simp [B, zero, ih]

@[simp] theorem Q_zero : Q (zero : V n) = false := by
  induction n with
  | zero => rfl
  | succ k ih => simp [Q, zero, ih]

@[simp] theorem add_zero (v : V n) : add v zero = v := by
  induction v with
  | nil => rfl
  | site q p r ih => simp [add, zero, ih]

@[simp] theorem add_twice (v w : V n) : add (add v w) w = v := by
  induction v with
  | nil => cases w; rfl
  | site q p r ih =>
    cases w
    simp [add, ih]

theorem B_add (v w t : V n) : B v (add w t) = (B v w ^^ B v t) := by
  induction v with
  | nil => cases w; cases t; rfl
  | site q p r ih =>
    cases w; cases t
    simp only [B, add, Bool.and_xor_distrib_left, ih]
    simp only [Bool.xor_assoc, Bool.xor_left_comm]

theorem polar (v w : V n) : B v w = (Q (add v w) ^^ Q v ^^ Q w) := by
  induction v with
  | nil => cases w; rfl
  | site q p r ih =>
    cases w with
    | site a b s =>
      simp only [B, Q, add, ih]
      cases q <;> cases p <;> cases a <;> cases b <;>
        simp [Bool.xor_left_comm, Bool.xor_comm]

structure Family (D : V n → Prop) : Prop where
  exists_zero : D zero
  closed : ∀ x y, D x → D y → D (add x y)
  singular : ∀ x, D x → Q x = false
  dual : ∀ x, D x ↔ ∀ y, D y → B x y = false

structure WireMap (f : V n → V n) : Prop where
  onto : ∀ y, ∃ x, f x = y
  fixed : f zero = zero
  linear : ∀ x y, f (add x y) = add (f x) (f y)
  charge : ∀ x, Q (f x) = Q x

def image (D : V n → Prop) (f : V n → V n) : V n → Prop :=
  fun y => ∃ x, D x ∧ f x = y

theorem move {D : V n → Prop} (L : Family D) {f : V n → V n} (F : WireMap f) :
    Family (image D f) := by
  have hb : ∀ x y, B (f x) (f y) = B x y := by
    intro x y
    rw [polar, ← F.linear, F.charge, F.charge, F.charge, ← polar]
  constructor
  · exact ⟨zero, L.exists_zero, F.fixed⟩
  · rintro _ _ ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩
    exact ⟨add x y, L.closed x y hx hy, F.linear x y⟩
  · rintro _ ⟨x,hx,rfl⟩
    rw [F.charge, L.singular x hx]
  · intro z
    obtain ⟨x,rfl⟩ := F.onto z
    constructor
    · rintro ⟨u,hu,h⟩ _ ⟨y,hy,rfl⟩
      rw [← h, hb, (L.dual u).mp hu y hy]
    · intro h
      refine ⟨x,(L.dual x).mpr ?_,rfl⟩
      intro y hy
      rw [← hb]
      exact h (f y) ⟨y,hy,rfl⟩

def H : V (n+1) → V (n+1)
  | site q p r => site p q r

def C : V (n+2) → V (n+2)
  | site q p (site a b r) => site q (p ^^ b) (site (a ^^ q) b r)

def shift (f : V n → V n) : V (n+1) → V (n+1)
  | site q p r => site q p (f r)

theorem H_ok : WireMap (H (n := n)) := by
  constructor
  · intro y
    exact ⟨H y, by cases y; rfl⟩
  · rfl
  · intro x y
    cases x; cases y; rfl
  · intro x
    cases x
    simp only [H, Q, Bool.and_comm]

theorem C_ok : WireMap (C (n := n)) := by
  constructor
  · intro y
    refine ⟨C y, ?_⟩
    cases y with
    | site q p t => cases t; simp [C]
  · rfl
  · intro x y
    cases x with
    | site q p t =>
      cases y with
      | site a b s =>
        cases t; cases s
        simp only [C, add, Bool.xor_left_comm, Bool.xor_comm]
  · intro x
    cases x with
    | site q p t =>
      cases t with
      | site a b r =>
        cases q <;> cases p <;> cases a <;> cases b <;> simp [Q, C]

theorem shifted {f : V n → V n} (F : WireMap f) : WireMap (shift f) := by
  constructor
  · intro y
    cases y with
    | site q p t =>
      obtain ⟨x,rfl⟩ := F.onto t
      exact ⟨site q p x,rfl⟩
  · simp [shift, zero, F.fixed]
  · intro x y
    cases x; cases y
    simp [shift, add, F.linear]
  · intro x
    cases x
    simp [shift, Q, F.charge]

theorem composed {f g : V n → V n} (F : WireMap f) (G : WireMap g) :
    WireMap (fun x => g (f x)) := by
  constructor
  · intro y
    obtain ⟨z,rfl⟩ := G.onto y
    obtain ⟨x,rfl⟩ := F.onto z
    exact ⟨x,rfl⟩
  · rw [F.fixed, G.fixed]
  · intro x y
    rw [F.linear, G.linear]
  · intro x
    rw [G.charge, F.charge]

/- Hold the first q fixed and drop both coordinates of that site. -/
def retain (D : V (n+1) → Prop) : V n → Prop := fun s =>
  ∃ b, D (site false b s)

theorem reduction {D : V (n+1) → Prop} (L : Family D) : Family (retain D) := by
  constructor
  · exact ⟨false,L.exists_zero⟩
  · rintro x y ⟨b,hx⟩ ⟨c,hy⟩
    exact ⟨b ^^ c,L.closed _ _ hx hy⟩
  · rintro x ⟨b,hx⟩
    simpa [Q] using L.singular _ hx
  · intro x
    constructor
    · rintro ⟨b,hx⟩ y ⟨c,hy⟩
      simpa [B] using (L.dual _).mp hx _ hy
    · intro h
      by_cases h0 : D (site false false x)
      · exact ⟨false,h0⟩
      have bad := mt (L.dual _).mpr h0
      simp only [Classical.not_forall, Bool.not_eq_false] at bad
      obtain ⟨w,hw,hb⟩ := bad
      cases w with
      | site q p t =>
        simp [B] at hb
        cases q with
        | false =>
          have he := h t ⟨p,hw⟩
          simp [hb] at he
        | true =>
          refine ⟨true,(L.dual _).mpr ?_⟩
          intro y hy
          cases y with
          | site a b s =>
            cases a with
            | false => simpa [B] using h s ⟨b,hy⟩
            | true =>
              have he := h (add t s) ⟨p ^^ b,L.closed _ _ hw hy⟩
              rw [B_add, hb] at he
              simpa [B] using he

def exchange : V (n+2) → V (n+2)
  | site q p (site a b r) => site a b (site q p r)

theorem exchange_ok : WireMap (exchange (n := n)) := by
  constructor
  · intro y
    refine ⟨exchange y, ?_⟩
    cases y with
    | site q p t => cases t; rfl
  · rfl
  · intro x y
    cases x with
    | site q p t =>
      cases y with
      | site a b s => cases t; cases s; rfl
  · intro x
    cases x with
    | site q p t =>
      cases t
      simp only [exchange, Q, Bool.xor_left_comm]

def prepend (D : V n → Prop) : V (n+1) → Prop
  | site q _ t => q = false ∧ D t

theorem growth {D : V n → Prop} (L : Family D) : Family (prepend D) := by
  constructor
  · exact ⟨rfl,L.exists_zero⟩
  · intro x y
    cases x with
    | site q p t =>
      cases y with
      | site a b s =>
        rintro ⟨rfl,ht⟩ ⟨rfl,hs⟩
        exact ⟨rfl,L.closed t s ht hs⟩
  · intro x
    cases x with
    | site q p t =>
      rintro ⟨rfl,ht⟩
      simpa [Q] using L.singular _ ht
  · intro x
    cases x with
    | site q p t =>
      constructor
      · rintro ⟨rfl,ht⟩ y
        cases y with
        | site a b s =>
          rintro ⟨rfl,hs⟩
          simpa [B] using (L.dual _).mp ht _ hs
      · intro h
        constructor
        · simpa [B] using h (site false true zero) ⟨rfl,L.exists_zero⟩
        · apply (L.dual t).mpr
          intro s hs
          simpa [B] using h (site false false s) ⟨rfl,hs⟩

theorem blankFamily (n : Nat) : Family (blank (n := n)) := by
  induction n with
  | zero =>
    constructor
    · exact True.intro
    · intro x y _ _
      cases x; cases y; exact True.intro
    · intro x _
      cases x; rfl
    · intro x
      cases x
      constructor
      · intro _ y _
        cases y; rfl
      · exact fun _ => True.intro
  | succ n ih =>
    have e : (blank (n := n+1)) = prepend (blank (n := n)) := by
      funext x
      cases x
      rfl
    rw [e]
    exact growth ih

/- Derivations concern direction sets on one feasible branch. Admission,
   conditioning and gates can alternate. No erased record may still control
   which branch is being conditioned on. -/
inductive Built : {m : Nat} → (V m → Prop) → Prop
  | start (m) : Built (blank (n := m))
  | gate {m} {D : V m → Prop} (h : Built D) {f} (g : WireMap f) :
      Built (image D f)
  | read {m} {D : V (m+1) → Prop} (h : Built D) : Built (retain D)
  | fresh {m} {D : V m → Prop} (h : Built D) : Built (prepend D)

theorem invariant {D : V n → Prop} (h : Built D) : Family D := by
  induction h with
  | start k => exact blankFamily k
  | gate _ g ih => exact move ih g
  | read _ ih => exact reduction ih
  | fresh _ ih => exact growth ih

/- A local axis direction can vary even with the entire exterior fixed.
   If neither axis can do so, both bits are linear functions of two
   mutually incompatible exterior probes relative to a supported base. -/
def axis (d : Bool) : V (n+1) := site d (!d) zero

def witnesses (D : V (n+1) → Prop) (u v : V n) : Prop :=
  Q u = false ∧ Q v = false ∧ B u v = true ∧
  ∀ (q p : Bool) (r : V n), D (site q p r) → B u r = q ∧ B v r = p

theorem steering {D : V (n+1) → Prop} (L : Family D)
    (h : ∀ d, ¬ D (axis d)) :
    ∃ u v, witnesses D u v := by
  have variation : ∀ d : Bool, ∃ x y r, D (site x y r) ∧
      (if d then y else x) = true := by
    intro d
    have bad := mt (L.dual _).mpr (h d)
    simp only [Classical.not_forall, Bool.not_eq_false] at bad
    obtain ⟨w,hw,hb⟩ := bad
    cases w with
    | site x y r =>
      refine ⟨x,y,r,hw,?_⟩
      cases d <;> simpa [axis,B] using hb
  have different : ∃ x y r, D (site x y r) ∧ (x ^^ y) = true := by
    have no : ¬ D (site true true zero) := by
      intro hd
      have hh := L.singular _ hd
      simp [Q] at hh
    have bad := mt (L.dual _).mpr no
    simp only [Classical.not_forall, Bool.not_eq_false] at bad
    obtain ⟨w,hw,hb⟩ := bad
    cases w with
    | site x y r =>
      exact ⟨x,y,r,hw,by simpa [B,Bool.xor_comm] using hb⟩
  have both : ∃ u v, D (site false true u) ∧ D (site true false v) := by
    obtain ⟨x,y,r,hd,hxy⟩ := different
    cases x <;> cases y <;> try contradiction
    · obtain ⟨a,b,s,hs,ha⟩ := variation false
      change a = true at ha
      subst a
      cases b
      · exact ⟨r,s,hd,hs⟩
      · exact ⟨r,add r s,hd,L.closed _ _ hd hs⟩
    · obtain ⟨a,b,s,hs,hb⟩ := variation true
      change b = true at hb
      subst b
      cases a
      · exact ⟨s,r,hs,hd⟩
      · exact ⟨add r s,r,L.closed _ _ hd hs,hd⟩
  obtain ⟨u,v,hu,hv⟩ := both
  refine ⟨u,v,?_,?_,?_,?_⟩
  · simpa [Q] using L.singular _ hu
  · simpa [Q] using L.singular _ hv
  · simpa [B] using (L.dual _).mp hu _ hv
  · intro q p r hr
    constructor
    · have hb := (L.dual _).mp hu _ hr
      cases q <;> simpa [B] using hb
    · have hb := (L.dual _).mp hv _ hr
      cases p <;> simpa [B] using hb

theorem alternatives {D : V (n+1) → Prop} (h : Built D) :
    (∃ d, D (axis d)) ∨ (∃ u v, witnesses D u v) := by
  by_cases ex : ∃ d, D (axis d)
  · exact Or.inl ex
  · exact Or.inr (steering (invariant h) (fun d hd => ex ⟨d,hd⟩))

theorem oneLine {D : V 1 → Prop} (h : Built D) :
    ∃ d : Bool, ∀ x, D x ↔ x = zero ∨ x = axis d := by
  obtain ⟨d,hd⟩ : ∃ d, D (axis d) := by
    rcases alternatives h with good | ⟨u,v,_,_,huv,_⟩
    · exact good
    · cases u; cases v; contradiction
  have L := invariant h
  refine ⟨d,?_⟩
  intro x
  constructor
  · intro hx
    have hb := (L.dual _).mp hd _ hx
    cases x with
    | site q p r =>
      cases r
      cases d <;> cases q <;> cases p <;> simp_all [B,axis,zero]
  · rintro (rfl|rfl)
    · exact L.exists_zero
    · exact hd

/- Score counts correct guesses for the two alternative challenges. Guessing
   functions are generously allowed the whole remaining exterior. -/
def hits (a b : Bool) : Nat := if a = b then 1 else 0

def score (guess : V n → Bool × Bool) : V (n+1) → Nat
  | site q p r => hits (guess r).1 q + hits (guess r).2 p

private theorem scoreBits (d q p a b : Bool) :
    hits a q + hits b p + (hits a (q ^^ d) + hits b (p ^^ !d)) ≤ 3 := by
  cases d <;> cases q <;> cases p <;> cases a <;> cases b <;> decide

theorem scorePair (d : Bool) (guess : V n → Bool × Bool) (x : V (n+1)) :
    score guess x + score guess (add x (axis d)) ≤ 3 := by
  cases x with
  | site q p r =>
    simp only [score, axis, add, add_zero]
    exact scoreBits d q p _ _

theorem atCommitment {D : V 1 → Prop} (h : Built D) :
    ∃ d : Bool, D (axis d) ∧
      ∀ (guess : V 0 → Bool × Bool) (x : V 1),
        score guess x + score guess (add x (axis d)) ≤ 3 := by
  obtain ⟨d,hd⟩ := oneLine h
  exact ⟨d,(hd _).mpr (Or.inr rfl),scorePair d⟩

theorem fixedFirstBit {D : V (n+1) → Prop} (h : Built D)
    (known : ∀ q p r, D (site q p r) → q = false) :
    D (axis false) ∧
      ∀ (guess : V n → Bool × Bool) (x : V (n+1)),
        score guess x + score guess (add x (axis false)) ≤ 3 := by
  refine ⟨((invariant h).dual _).mpr ?_,scorePair false⟩
  intro y hy
  cases y with
  | site q p r =>
    simpa [axis,B] using known q p r hy

/- Pick one coordinate per site. We prove that the selected bits range
   jointly over all strings. Translation by directions pairs the fibres. -/
inductive Bits : Nat → Type
  | empty : Bits 0
  | cons {k : Nat} (b : Bool) (t : Bits k) : Bits (k+1)

def plus : {n : Nat} → Bits n → Bits n → Bits n
  | _, .empty, .empty => .empty
  | _, .cons a r, .cons b s => .cons (a ^^ b) (plus r s)

def choose : {n : Nat} → Bits n → V n → Bits n
  | _, .empty, nil => .empty
  | _, .cons k ks, site q p r => .cons (if k then p else q) (choose ks r)

theorem choose_add (ks : Bits n) (u v : V n) :
    choose ks (add u v) = plus (choose ks u) (choose ks v) := by
  induction ks with
  | empty => cases u; cases v; rfl
  | cons b bs ih =>
    cases u; cases v; cases b <;> simp [choose, add, plus, ih]

theorem reversePlus (u v : Bits n) : plus (plus u v) v = u := by
  induction u with
  | empty => cases v; rfl
  | cons b bs ih => cases v; simp [plus, ih]

def AllBits (D : V n → Prop) (ks : Bits n) : Prop :=
  ∀ w : Bits n, ∃ v, D v ∧ choose ks v = w

theorem firstPivot {D : V (n+1) → Prop} (L : Family D)
    {p : Bool} {r : V n} (ht : D (site true p r))
    {ks : Bits n} (h : AllBits (retain D) ks) :
    AllBits D (.cons false ks) := by
  intro w
  cases w with
  | cons b bs =>
    cases b
    · obtain ⟨v,⟨a,hv⟩,he⟩ := h bs
      exact ⟨site false a v,hv,by simp [choose,he]⟩
    · obtain ⟨v,⟨a,hv⟩,he⟩ := h (plus bs (choose ks r))
      refine ⟨_,L.closed _ _ hv ht,?_⟩
      simp [add, choose, choose_add, he, reversePlus]

theorem pivots {D : V n → Prop} (L : Family D) :
    ∃ ks, AllBits D ks := by
  induction n with
  | zero =>
    refine ⟨.empty,?_⟩
    intro w
    cases w
    exact ⟨nil,L.exists_zero,rfl⟩
  | succ k ih =>
    have no : ¬ D (site true true zero) := by
      intro hd
      have hh := L.singular _ hd
      simp [Q] at hh
    have bad := mt (L.dual _).mpr no
    simp only [Classical.not_forall, Bool.not_eq_false] at bad
    obtain ⟨v,hv,hne⟩ := bad
    cases v with
    | site q p r =>
      cases q
      · cases p
        · simp [B] at hne
        · have LH := move L H_ok
          obtain ⟨ks,hks⟩ := ih (reduction LH)
          have ht : image D H (site true false r) := ⟨_,hv,rfl⟩
          have ha := firstPivot LH ht hks
          refine ⟨.cons true ks,?_⟩
          intro w
          obtain ⟨_,⟨x,hx,rfl⟩,hw⟩ := ha w
          refine ⟨x,hx,?_⟩
          cases x
          simpa [choose,H] using hw
      · obtain ⟨ks,hks⟩ := ih (reduction L)
        exact ⟨_,firstPivot L hv hks⟩

/- Two identical carriers on the hidden pair are physically produced. -/
theorem twins (a b : Bool) :
    C (H (site false a (site false b nil))) = site a b (site a b nil) := by
  simp [H,C]

/- An arbitrary supported affine representative at a fixed q cut. -/
theorem anchoredRead {D : V (n+1) → Prop} (a b : Bool) (x y : V n) :
    (∃ q p z w, D (site q p z) ∧ add (site a b x) (site q p z) = site a w y) ↔
    (∃ z, retain D z ∧ add x z = y) := by
  constructor
  · rintro ⟨q,p,z,w,h,e⟩
    simp [add] at e
    obtain ⟨hq,_,hy⟩ := e
    have eq : q = false := by cases a <;> simpa using hq
    subst q
    exact ⟨z,⟨p,h⟩,hy⟩
  · rintro ⟨z,⟨p,h⟩,rfl⟩
    exact ⟨false,p,z,b ^^ p,h,by simp [add]⟩

theorem translate {D : V n → Prop} (L : Family D)
    (u : V n) (hu : D u) (x : V n) :
    D (add x u) ↔ D x := by
  constructor
  · intro h
    simpa using L.closed _ _ h hu
  · exact fun h => L.closed _ _ h hu

/- For any string of pivot changes, the same involution of directions
   exchanges the corresponding address classes. -/
theorem equipaired {D : V n → Prop} (h : Built D) :
    ∃ ks, ∀ change : Bits n, ∃ u : V n,
      ∀ x, (D (add x u) ↔ D x) ∧ add (add x u) u = x ∧
        choose ks (add x u) = plus (choose ks x) change := by
  have L := invariant h
  obtain ⟨ks,hks⟩ := pivots L
  refine ⟨ks,?_⟩
  intro change
  obtain ⟨u,hu,he⟩ := hks change
  exact ⟨u,fun x => ⟨translate L u hu x,add_twice x u,by rw [choose_add,he]⟩⟩

theorem retainedOldInput (a b : Bool) :
    H (C (H (site false a (site false b nil)))) =
      site b a (site a b nil) := by
  rw [twins]; rfl

theorem twinSelectors (a b : Bool) :
    shift H (C (H (site false a (site false b nil)))) =
      site a b (site b a nil) := by
  rw [twins]; rfl

theorem uncopy (a b c : Bool) :
    C (C (site a b (site false c nil))) = site a b (site false c nil) := by
  simp [C]

/- Fixed affine control has a constant XOR b between its two proposed
   answers. A legal direction with odd target parity pairs all runs. -/
theorem oddDirection {D : V (n+1) → Prop} (h : Built D) :
    ∃ q p r, D (site q p r) ∧ (q ^^ p) = true := by
  have L := invariant h
  have no : ¬ D (site true true zero) := by
    intro hd
    have hh := L.singular _ hd
    simp [Q] at hh
  have bad := mt (L.dual _).mpr no
  simp only [Classical.not_forall, Bool.not_eq_false] at bad
  obtain ⟨w,hw,hb⟩ := bad
  cases w with
  | site q p r => exact ⟨q,p,r,hw,by simpa [B,Bool.xor_comm] using hb⟩

theorem fixedAffinePair (q p a b c d : Bool) :
    hits a q + hits (a ^^ b) p +
    (hits c (q ^^ d) + hits (c ^^ b) (p ^^ !d)) ≤ 3 := by
  cases q <;> cases p <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/- A switch reading the very record it next allows to be overwritten. -/
theorem freeFeedback (hidden donor : Bool) :
    (if hidden then C (site true donor (site hidden false nil))
     else site true donor (site hidden false nil)) =
      site true donor (site false false nil) := by
  cases hidden <;> simp [C]

#print axioms oddDirection
#print axioms fixedAffinePair
#print axioms freeFeedback
#print axioms H_ok
#print axioms C_ok
#print axioms exchange_ok
#print axioms composed
#print axioms shifted
#print axioms invariant
#print axioms anchoredRead
#print axioms alternatives
#print axioms oneLine
#print axioms atCommitment
#print axioms fixedFirstBit
#print axioms equipaired
#print axioms twins
#print axioms retainedOldInput
#print axioms twinSelectors
#print axioms uncopy

end Challenge
