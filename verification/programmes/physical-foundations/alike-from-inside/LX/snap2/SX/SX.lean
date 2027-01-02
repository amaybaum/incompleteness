/- Opponent's own file.  Core Lean.  `true` = minus. -/

/-! 1. The core with one-way certainties only. T s a b c: possible answers, s_i = true: X asked. -/
abbrev Tab := Bool → Bool → Bool → Bool → Bool → Bool → Prop
/-- settled answers, whatever stands behind them -/
def Settled (p : Tab) : Prop := ∃ (C : Type) (x1 z1 x2 z2 x3 z3 : C → Bool), ∀ s1 s2 s3 a b c,
  p s1 s2 s3 a b c ↔ ∃ w, a = cond s1 (x1 w) (z1 w) ∧ b = cond s2 (x2 w) (z2 w) ∧ c = cond s3 (x3 w) (z3 w)
/-- Three one-way certainties and settled answers: X3 = − makes Z2 sure, and then X1 tells X2. Only the half
    "both Z minus ⇒ X1 minus" of a readable recoil is used. -/
theorem core {p : Tab} (o : Settled p)
    (c3 : ∀ a b, p false false true a b true → a = true ∧ b = true)
    (c2 : ∀ a c, p false true false a true c → a = true ∧ c = true)
    (c1 : ∀ a, p true false false a true true → a = true) :
    ¬ p true true true false true true := by
  obtain ⟨C, x1, z1, x2, z2, x3, z3, h⟩ := o
  intro q
  obtain ⟨w, e1, e2, e3⟩ := (h _ _ _ _ _ _).1 q
  simp only [cond] at e1 e2 e3
  have k3 := c3 _ _ ((h _ _ _ _ _ _).2 ⟨w, rfl, rfl, e3⟩)
  have k2 := c2 _ _ ((h _ _ _ _ _ _).2 ⟨w, rfl, e2, rfl⟩)
  have k1 := c1 _ ((h _ _ _ _ _ _).2 ⟨w, rfl, k3.2.symm, k2.2.symm⟩)
  simp [cond] at k1; rw [k1] at e1; cases e1

/-! 2. Undoable is weaker than readable. Body 1 has a further digit h of its own, which X and Z don't show. -/
structure Con where (z1 x1 h z2 x2 z3 x3 : Bool)
def sw (c : Con) : Con := { c with x1 := c.x1 ^^ (c.z2 && c.z3) ^^ c.h, x2 := c.x2 ^^ (c.z1 && c.z3), x3 := c.x3 ^^ (c.z1 && c.z2) }
/-- done twice it is as if nothing had happened: one-to-one, and undone by itself -/
theorem sw_undoes (c : Con) : sw (sw c) = c := by
  obtain ⟨z1, x1, h, z2, x2, z3, x3⟩ := c
  cases z1 <;> cases x1 <;> cases h <;> cases z2 <;> cases x2 <;> cases z3 <;> cases x3 <;> rfl
def ask (s x z : Bool) : Bool := cond s x z
/-- start: three blanks, h open -/
def after (s1 s2 s3 a b c : Bool) : Prop := ∃ z1 h z2 z3, let w := sw ⟨z1, false, h, z2, false, z3, false⟩
  a = ask s1 w.x1 w.z1 ∧ b = ask s2 w.x2 w.z2 ∧ c = ask s3 w.x3 w.z3
instance {P : Bool → Prop} [DecidablePred P] : Decidable (∃ b, P b) :=
  decidable_of_iff (P false ∨ P true) ⟨fun h => h.elim (⟨_, ·⟩) (⟨_, ·⟩), fun ⟨b, h⟩ => by cases b <;> simp [h]⟩
instance : ∀ s1 s2 s3 a b c, Decidable (after s1 s2 s3 a b c) := fun _ _ _ _ _ _ => inferInstanceAs (Decidable (∃ _, _))
/-- Z1 decides, both ways; and if the record on two bodies can occur and Z of the third is sure, both X answers are possible -/
theorem undoable_protected :
    (∀ a b c, after false true false a b c → b = (a && c)) ∧ (∀ a b c, after false false true a b c → c = (a && b)) ∧
    (∀ s t b c z, after false s t z b c → ¬ after false s t (!z) b c → after true s t false b c ∧ after true s t true b c) ∧
    (∀ s t a c z, after s false t a z c → ¬ after s false t a (!z) c → after s true t a false c ∧ after s true t a true c) ∧
    (∀ s t a b z, after s t false a b z → ¬ after s t false a b (!z) → after s t true a b false ∧ after s t true a b true) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-! 3. Any number of bodies, any fact as decider. X of body i is − exactly if flipping Z_i changes f. -/
section
variable {I : Type} [DecidableEq I]
def put (z : I → Bool) (i : I) (b : Bool) : I → Bool := fun l => if l = i then b else z l
def recoil (f : (I → Bool) → Bool) (i : I) (z : I → Bool) : Bool := f (put z i false) ^^ f (put z i true)
def three (z : I → Bool) (i j k : I) (a b c : Bool) : I → Bool := put (put (put z i a) j b) k c
def mk (g0 g1 g2 g3 g4 g5 g6 g7 : Bool) (a b c : Bool) : Bool :=
  cond a (cond b (cond c g7 g6) (cond c g5 g4)) (cond b (cond c g3 g2) (cond c g1 g0))
theorem mk_eq (g : Bool → Bool → Bool → Bool) : mk (g false false false) (g false false true) (g false true false) (g false true true)
    (g true false false) (g true false true) (g true true false) (g true true true) = g := by
  funext a b c; cases a <;> cases b <;> cases c <;> rfl
def allB (f : Bool → Bool) : Bool := f false && f true
theorem allB_spec {f : Bool → Bool} (h : allB f = true) (b : Bool) : f b = true := by
  simp only [allB, Bool.and_eq_true] at h; cases b; exact h.1; exact h.2
def Good (g : Bool → Bool → Bool → Bool) : Prop := ∃ a b c, ∀ a' b' c',
      (g false b' c' ^^ g true b' c') = (g false b c ^^ g true b c) →
      (g a' b' false ^^ g a' b' true) = (g a b false ^^ g a b true) →
      b' = b ∧ (g a' false c' ^^ g a' true c') = (g a false c ^^ g a true c)
def wA (g : Bool → Bool → Bool → Bool) : Bool := !((g false true false ^^ g false true true) ^^ (g false false false ^^ g false false true))
def wB (g : Bool → Bool → Bool → Bool) : Bool := !((g true false false ^^ g true false true) ^^ (g false false false ^^ g false false true))
/-- the run: a and b are where the recoil of k takes its rare value; c is free -/
def chk (g : Bool → Bool → Bool → Bool) (a' b' c' : Bool) : Bool :=
  !((g false b' c' ^^ g true b' c') == (g false (wB g) false ^^ g true (wB g) false)) || !((g a' b' false ^^ g a' b' true) == (g (wA g) (wB g) false ^^ g (wA g) (wB g) true)) ||
    (b' == wB g && (g a' false c' ^^ g a' true c') == (g (wA g) false false ^^ g (wA g) true false))
theorem all_chk : (allB fun g0 => allB fun g1 => allB fun g2 => allB fun g3 => allB fun g4 => allB fun g5 => allB fun g6 => allB fun g7 =>
    allB fun a => allB fun b => allB fun c => !(g0 ^^ g1 ^^ g2 ^^ g3 ^^ g4 ^^ g5 ^^ g6 ^^ g7) || chk (mk g0 g1 g2 g3 g4 g5 g6 g7) a b c) = true := by
  decide +kernel
theorem key (g0 g1 g2 g3 g4 g5 g6 g7 : Bool) (h : (g0 ^^ g1 ^^ g2 ^^ g3 ^^ g4 ^^ g5 ^^ g6 ^^ g7) = true) :
    Good (mk g0 g1 g2 g3 g4 g5 g6 g7) := by
  refine ⟨wA (mk g0 g1 g2 g3 g4 g5 g6 g7), wB (mk g0 g1 g2 g3 g4 g5 g6 g7), false, fun a' b' c' e1 e3 => ?_⟩
  have q := allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec (allB_spec
    all_chk g0) g1) g2) g3) g4) g5) g6) g7) a') b') c'
  rw [h] at q
  simp only [chk, Bool.not_true, Bool.false_or, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true', beq_eq_false_iff_ne] at q
  rcases q with (q | q) | q
  · exact absurd e1 q
  · exact absurd e3 q
  · exact q
theorem eight (g : Bool → Bool → Bool → Bool)
    (h : (g false false false ^^ g false false true ^^ g false true false ^^ g false true true ^^
          g true false false ^^ g true false true ^^ g true true false ^^ g true true true) = true) : Good g := by
  have := key _ _ _ _ _ _ _ _ h
  rwa [mk_eq] at this
/-- If body i switches the contact of j and k for some state of the rest, there is a run in which the record "X of i, X of k,
    Z of all the rest" makes both Z and X of body j sure. -/
theorem exposed_any (f : (I → Bool) → Bool) {i j k : I} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) (z0 : I → Bool)
    (g : Bool → Bool → Bool → Bool) (hg : g = fun a b c => f (three z0 i j k a b c))
    (h :
      (g false false false ^^ g false false true ^^ g false true false ^^ g false true true ^^
       g true false false ^^ g true false true ^^ g true true false ^^ g true true true) = true) :
    ∃ z, ∀ z', (∀ l, l ≠ i → l ≠ j → l ≠ k → z' l = z l) → recoil f i z' = recoil f i z → recoil f k z' = recoil f k z →
      z' j = z j ∧ recoil f j z' = recoil f j z := by
  obtain ⟨a, b, c, H⟩ := eight g h
  subst hg
  have R : ∀ z' : I → Bool, (∀ l, l ≠ i → l ≠ j → l ≠ k → z' l = z0 l) → ∀ d,
      put z' i d = three z0 i j k d (z' j) (z' k) ∧ put z' j d = three z0 i j k (z' i) d (z' k) ∧ put z' k d = three z0 i j k (z' i) (z' j) d := by
    intro z' hz d
    refine ⟨?_, ?_, ?_⟩ <;> funext l
    all_goals
      by_cases h1 : l = i
      · subst h1; simp [three, put, ij, ik]
      · by_cases h2 : l = j
        · subst h2; simp [three, put, h1, jk]
        · by_cases h3 : l = k
          · subst h3; simp [three, put, h1, h2]
          · simp [three, put, h1, h2, h3, hz l h1 h2 h3]
  refine ⟨three z0 i j k a b c, fun z' hz e1 e3 => ?_⟩
  have hz' : ∀ l, l ≠ i → l ≠ j → l ≠ k → z' l = z0 l := by
    intro l h1 h2 h3; rw [hz l h1 h2 h3]; simp [three, put, h1, h2, h3]
  have r := R z' hz'
  have s := R (three z0 i j k a b c) (by intro l h1 h2 h3; simp [three, put, h1, h2, h3])
  have v1 : three z0 i j k a b c i = a := by simp [three, put, ij, ik]
  have v2 : three z0 i j k a b c j = b := by simp [three, put, jk]
  have v3 : three z0 i j k a b c k = c := by simp [three, put]
  rw [v1, v2, v3] at s
  unfold recoil at e1 e3 ⊢
  rw [(r false).1, (r true).1, (s false).1, (s true).1] at e1
  rw [(r false).2.2, (r true).2.2, (s false).2.2, (s true).2.2] at e3
  rw [(r false).2.1, (r true).2.1, (s false).2.1, (s true).2.1, v2]
  exact H _ _ _ e1 e3
end

/-! 4. The sign from body 1.  q t a zz xx: body 1 asked X (t) or Z, answer a; on 2 and 3 the comparisons ZZ and XX in the same run. -/
/-- No even sign beside a readable recoil.  `plain zz xx`: what a pair can show after a plain contact. No own contents, sum rule, chances. -/
theorem not_even {q : Bool → Bool → Bool → Bool → Prop} {plain : Bool → Bool → Prop}
    (silent : ∀ t a zz xx t', q t a zz xx → ∃ a', q t' a' zz xx)
    (recoil : ∀ a xx, q true a true xx → a = false)             -- Z2 and Z3 differ: X1 is +
    (idle : ∀ zz xx, q false false zz xx → xx = false)          -- Z1 = +: still two blanks, XX = +
    (acts : ∀ zz xx, plain zz xx → q false true zz xx)          -- Z1 = −: a plain contact, for comparisons as well
    (prot : ∀ zz xx, (∃ a, q true a zz xx) → (∃ x, ∀ a, q true a zz xx → a = x) → ¬ ∃ z, ∀ a, q false a zz xx → a = z) :
    ¬ plain true true := by
  intro h
  have h1 := acts _ _ h
  refine prot true true (silent _ _ _ _ true h1) ⟨false, fun a ha => recoil a _ ha⟩ ⟨true, fun a ha => ?_⟩
  cases a
  · exact absurd (idle _ _ ha) (by decide)
  · rfl
/-- with a constant product k = XX·ZZ (false = +) the sign is odd -/
theorem odd {plain : Bool → Bool → Prop} (n : ¬ plain true true) (k : Bool) (const : ∀ zz xx, plain zz xx → (zz ^^ xx) = k)
    (differ : ∃ xx, plain true xx) : k = true := by
  obtain ⟨xx, h⟩ := differ
  cases xx
  · simpa using (const _ _ h).symm
  · exact absurd h n
#print axioms core
#print axioms sw_undoes
#print axioms undoable_protected
#print axioms exposed_any
#print axioms not_even
#print axioms odd
