/- Protected bodies and a switch whose recoil can be read.  Core Lean 4.37.1, no Mathlib.
   `p s1 s2 s3 a1 a2 a3`: when body i is asked X (si = true) or Z (si = false), the answers a1 a2 a3 can occur.
   An answer `true` means "minus".  Only possibilities are used, no chances. -/
abbrev Table := Bool → Bool → Bool → Bool → Bool → Bool → Prop

/-- Z of body 1 decides whether 2 and 3 have the plain pair contact (after it X of one is minus exactly if Z of the other is).
    Read on the two bodies acted on. -/
def Decides (p : Table) : Prop :=
  (∀ b a c, p false true false b a c → a = (b && c)) ∧ (∀ b c a, p false false true b c a → a = (b && c))
/-- the kick on the decider can be read from its X alone: X of body 1 is minus exactly if the contact's two Z are minus -/
def ReadableRecoil (p : Table) : Prop := ∀ a b c, p true false false a b c → a = (b && c)
/-- the run in which Z1 and Z2 are minus can occur -/
def Fires (p : Table) : Prop := ∃ c, p false false false true true c
/-- what two bodies can show doesn't depend on the question put to the third -/
def Silent (p : Table) : Prop :=
  (∀ s1 s2 s3 a1 a2 a3 t, p s1 s2 s3 a1 a2 a3 → ∃ b, p t s2 s3 b a2 a3) ∧
  (∀ s1 s2 s3 a1 a2 a3 t, p s1 s2 s3 a1 a2 a3 → ∃ b, p s1 s2 t a1 a2 b)
/-- a record made on the other two bodies never makes both Z and X of a body sure (bodies 1 and 2) -/
def Protected (p : Table) : Prop :=
  (∀ s2 s3 a2 a3, (∃ a, p false s2 s3 a a2 a3) → (∃ z, ∀ a, p false s2 s3 a a2 a3 → a = z) → ¬ ∃ x, ∀ a, p true s2 s3 a a2 a3 → a = x) ∧
  (∀ s1 s3 a1 a3, (∃ a, p s1 false s3 a1 a a3) → (∃ z, ∀ a, p s1 false s3 a1 a a3 → a = z) → ¬ ∃ x, ∀ a, p s1 true s3 a1 a a3 → a = x)
def pick (s x z : Bool) : Bool := if s then x else z
/-- each body carries its answers to X and to Z: every possible case comes from a list `L` of settled answers, and whatever is
    in the list can occur.  Devices with their own chance digits are covered: put the digits into the list. -/
def OwnContents (p : Table) : Prop := ∃ L : Bool → Bool → Bool → Bool → Bool → Bool → Prop,
  (∀ x1 z1 x2 z2 x3 z3, L x1 z1 x2 z2 x3 z3 → ∀ s1 s2 s3, p s1 s2 s3 (pick s1 x1 z1) (pick s2 x2 z2) (pick s3 x3 z3)) ∧
  (∀ s1 s2 s3 a1 a2 a3, p s1 s2 s3 a1 a2 a3 → ∃ x1 z1 x2 z2 x3 z3, L x1 z1 x2 z2 x3 z3 ∧
    pick s1 x1 z1 = a1 ∧ pick s2 x2 z2 = a2 ∧ pick s3 x3 z3 = a3)

theorem not_sure {q : Bool → Prop} (h : ¬ ∃ x, ∀ a, q a → a = x) (x : Bool) : q (!x) := by
  by_cases g : q (!x)
  · exact g
  · refine absurd ⟨x, fun a ha => ?_⟩ h
    cases a <;> cases x <;> first | rfl | exact absurd ha g

/-- Protection and a deciding body force the case X = (+,−,−).  (The recoil rule isn't used here.) -/
theorem forced_case {p : Table} (d : Decides p) (f : Fires p) (s : Silent p) (h : Protected p) :
    p true true true false true true := by
  obtain ⟨c, hc⟩ := f
  obtain ⟨b, hb⟩ := s.2 _ _ _ _ _ _ true hc
  have e : b = true := d.2 _ _ _ hb
  subst e
  have z1 : ∀ a, p false false true a true true → a = true := by
    intro a ha; have := d.2 _ _ _ ha; revert this; cases a <;> decide
  have h1 : p true false true false true true := not_sure (h.1 _ _ _ _ ⟨_, hb⟩ ⟨true, z1⟩) true
  have z2 : ∀ a, p true false true false a true → a = true := by
    intro a ha; obtain ⟨b', hb'⟩ := s.1 _ _ _ _ _ _ false ha
    have := d.2 _ _ _ hb'; revert this; cases a <;> cases b' <;> decide
  exact not_sure (h.2 _ _ _ _ ⟨_, h1⟩ ⟨true, z2⟩) false

theorem own_silent {p : Table} (o : OwnContents p) : Silent p := by
  obtain ⟨L, h1, h2⟩ := o
  constructor <;> intro s1 s2 s3 a1 a2 a3 t h <;> obtain ⟨x1, z1, x2, z2, x3, z3, hl, rfl, rfl, rfl⟩ := h2 _ _ _ _ _ _ h
  · exact ⟨_, h1 _ _ _ _ _ _ hl t s2 s3⟩
  · exact ⟨_, h1 _ _ _ _ _ _ hl s1 s2 t⟩

/-- with settled answers X follows from Z -/
theorem own_even {p : Table} (d : Decides p) (l : ReadableRecoil p) {L : Bool → Bool → Bool → Bool → Bool → Bool → Prop}
    (h1 : ∀ x1 z1 x2 z2 x3 z3, L x1 z1 x2 z2 x3 z3 → ∀ s1 s2 s3, p s1 s2 s3 (pick s1 x1 z1) (pick s2 x2 z2) (pick s3 x3 z3))
    {x1 z1 x2 z2 x3 z3 : Bool} (hl : L x1 z1 x2 z2 x3 z3) : x1 = (z2 && z3) ∧ x2 = (z1 && z3) ∧ x3 = (z1 && z2) :=
  ⟨l _ _ _ (h1 _ _ _ _ _ _ hl true false false), d.1 _ _ _ (h1 _ _ _ _ _ _ hl false true false), d.2 _ _ _ (h1 _ _ _ _ _ _ hl false false true)⟩

/-- **Main theorem.** Own contents, protection and a switch with readable recoil exclude one another. -/
theorem one_must_go {p : Table} (d : Decides p) (l : ReadableRecoil p) (f : Fires p) (h : Protected p) : ¬ OwnContents p := by
  intro o
  have c := forced_case d f (own_silent o) h
  obtain ⟨L, h1, h2⟩ := o
  obtain ⟨x1, z1, x2, z2, x3, z3, hl, e1, e2, e3⟩ := h2 _ _ _ _ _ _ c
  obtain ⟨r1, r2, r3⟩ := own_even d l h1 hl
  simp only [pick] at e1 e2 e3
  revert r1 r2 r3 e1 e2 e3; revert x1 z1 x2 z2 x3 z3; intro x1 z1 x2 z2 x3 z3 _
  cases x1 <;> cases z1 <;> cases x2 <;> cases z2 <;> cases x3 <;> cases z3 <;> decide
/-- The same with the plan: whenever X3 is minus, Z1 and Z2 are minus and X1 tells X2. -/
theorem how_exposed {p : Table} (d : Decides p) (l : ReadableRecoil p) {L : Bool → Bool → Bool → Bool → Bool → Bool → Prop}
    (h1 : ∀ x1 z1 x2 z2 x3 z3, L x1 z1 x2 z2 x3 z3 → ∀ s1 s2 s3, p s1 s2 s3 (pick s1 x1 z1) (pick s2 x2 z2) (pick s3 x3 z3))
    {x1 z1 x2 z2 x3 z3 : Bool} (hl : L x1 z1 x2 z2 x3 z3) (m : x3 = true) : z1 = true ∧ z2 = true ∧ x1 = x2 := by
  obtain ⟨r1, r2, r3⟩ := own_even d l h1 hl
  subst r1; subst r2; subst r3; revert m; cases z1 <;> cases z2 <;> simp

instance {P : Bool → Prop} [DecidablePred P] : Decidable (∃ b, P b) :=
  decidable_of_iff (P false ∨ P true) ⟨fun h => h.elim (⟨_, ·⟩) (⟨_, ·⟩), fun ⟨b, h⟩ => by cases b <;> simp [h]⟩
section
set_option synthInstance.maxSize 2000
set_option synthInstance.maxHeartbeats 200000
variable (p : Table) [∀ a b c d e f, Decidable (p a b c d e f)]
instance : Decidable (Decides p) := by unfold Decides; infer_instance
instance : Decidable (ReadableRecoil p) := by unfold ReadableRecoil; infer_instance
instance : Decidable (Fires p) := by unfold Fires; infer_instance
instance : Decidable (Silent p) := by unfold Silent; infer_instance
instance : Decidable (Protected p) := by unfold Protected; infer_instance
end
/- Models: no premise can be dropped, and without own contents the rest can hold. -/
def sgn (b : Bool) : Int := if b then -1 else 1
def sum2 (f : Bool → Int) : Int := f false + f true
/-- amplitude (times a positive number) of the switch on three blanks turned to X -/
def amp (s1 s2 s3 a1 a2 a3 : Bool) : Int :=
  sum2 fun z1 => sum2 fun z2 => sum2 fun z3 =>
    if (!s1 && z1 != a1) || (!s2 && z2 != a2) || (!s3 && z3 != a3) then 0
    else sgn (z1 && z2 && z3) * sgn (s1 && a1 && z1) * sgn (s2 && a2 && z2) * sgn (s3 && a3 && z3)
def quantum : Table := fun s1 s2 s3 a1 a2 a3 => amp s1 s2 s3 a1 a2 a3 ≠ 0
instance : ∀ s1 s2 s3 a1 a2 a3, Decidable (quantum s1 s2 s3 a1 a2 a3) := fun _ _ _ _ _ _ => inferInstanceAs (Decidable (_ ≠ _))
theorem quantum_has_all : Decides quantum ∧ ReadableRecoil quantum ∧ Fires quantum ∧ Silent quantum ∧ Protected quantum := by
  decide +kernel
/-- settled bits; `r1 r2` = true: the recoil of body 1 (decider), of body 2, can't be read (an unknown digit is added) -/
def bits (r1 r2 : Bool) : Table := fun s1 s2 s3 a1 a2 a3 => ∃ z1 z2 z3 n m : Bool,
  a1 = pick s1 ((z2 && z3) ^^ (r1 && n)) z1 ∧ a2 = pick s2 ((z1 && z3) ^^ (r2 && m)) z2 ∧ a3 = pick s3 (z1 && z2) z3
instance : ∀ r1 r2 s1 s2 s3 a1 a2 a3, Decidable (bits r1 r2 s1 s2 s3 a1 a2 a3) := fun _ _ _ _ _ _ _ _ => inferInstanceAs (Decidable (∃ _, _))
theorem bits_own (r1 r2 : Bool) : OwnContents (bits r1 r2) := by
  refine ⟨fun x1 z1 x2 z2 x3 z3 => ∃ n m, x1 = ((z2 && z3) ^^ (r1 && n)) ∧ x2 = ((z1 && z3) ^^ (r2 && m)) ∧ x3 = (z1 && z2), ?_, ?_⟩
  · rintro x1 z1 x2 z2 x3 z3 ⟨n, m, rfl, rfl, rfl⟩ s1 s2 s3; exact ⟨z1, z2, z3, n, m, rfl, rfl, rfl⟩
  · rintro s1 s2 s3 a1 a2 a3 ⟨z1, z2, z3, n, m, rfl, rfl, rfl⟩; exact ⟨_, z1, _, z2, _, z3, ⟨n, m, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩
/-- every recoil readable: all but protection -/
theorem bits_readable : Decides (bits false false) ∧ ReadableRecoil (bits false false) ∧ Fires (bits false false) ∧ ¬ Protected (bits false false) := by
  decide +kernel
/-- the decider's recoil unreadable: all but `ReadableRecoil` -/
theorem bits_unreadable : Decides (bits true false) ∧ ¬ ReadableRecoil (bits true false) ∧ Fires (bits true false) ∧ Protected (bits true false) := by
  decide +kernel
/-- the recoil of body 2 unreadable: all but `Decides` -/
theorem bits_unreadable2 : ¬ Decides (bits false true) ∧ ReadableRecoil (bits false true) ∧ Fires (bits false true) ∧ Protected (bits false true) := by
  decide +kernel

/-- **With errors.** One run with settled answers: (x1,z1,x2,z2,x3,z3). -/
structure Run where (x1 z1 x2 z2 x3 z3 : Bool)
def bad1 (r : Run) : Bool := r.x1 != (r.z2 && r.z3)
def bad2 (r : Run) : Bool := r.x2 != (r.z1 && r.z3)
def bad3 (r : Run) : Bool := r.x3 != (r.z1 && r.z2)
/-- X3 is minus, but "Z2 is minus and X2 = X1" is wrong -/
def miss (r : Run) : Bool := r.x3 && !(r.z2 && r.x1 == r.x2)
/-- in any list of runs the wrong namings are at most the failures of the three rules together -/
theorem with_errors (l : List Run) : l.countP miss ≤ l.countP bad1 + l.countP bad2 + l.countP bad3 := by
  induction l with
  | nil => simp
  | cons r l ih =>
    have h : miss r = true → bad1 r = true ∨ bad2 r = true ∨ bad3 r = true := by
      obtain ⟨x1, z1, x2, z2, x3, z3⟩ := r
      cases x1 <;> cases z1 <;> cases x2 <;> cases z2 <;> cases x3 <;> cases z3 <;> decide
    simp only [List.countP_cons]
    repeat' split
    all_goals first | omega | (rename_i m _ _ _; rcases h m with q | q | q <;> contradiction)
/-- three plain contacts in a ring: with t = −s for each pair (t: XZ·ZX·YY, s: XX·YY·ZZ) and YY12·YY13·YY23 = + the triangle is odd -/
theorem triangle (s12 s13 s23 t12 t13 t23 : Int) (h1 : t12 = -s12) (h2 : t13 = -s13) (h3 : t23 = -s23) (ring : t12 * t13 * t23 = 1) :
    s12 * s13 * s23 = -1 := by subst h1 h2 h3; simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg] at ring; omega

#print axioms forced_case
#print axioms one_must_go
#print axioms how_exposed
#print axioms quantum_has_all
#print axioms bits_own
#print axioms bits_readable
#print axioms bits_unreadable
#print axioms bits_unreadable2
#print axioms with_errors
#print axioms triangle
