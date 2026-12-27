import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# One comparison as a control for a later operation

The two mark values act through identity and an involution on the complete local
port. A complete state includes the local carrier and any auxiliary storage.
The remote mark itself remains outside this port. Except in the explicit
discard experiment all constructed gates are permutations. No assumption
about the OI update is made.
-/

namespace ComparisonAccess

open Equiv

set_option autoImplicit false

variable {X S Y W H A : Type*}

/-- Apply a permutation of the work state conditional on an available value. -/
def controlled (f : S → Perm W) : Perm (S × W) where
  toFun p := (p.1, f p.1 p.2)
  invFun p := (p.1, (f p.1).symm p.2)
  left_inv p := by simp
  right_inv p := by simp

def select (D : Perm Y) (m : Bool) : Perm Y := if m then D else Equiv.refl Y

/-- One mark contact between a common preparation and a common continuation. -/
def run (p : X → S) (n q : S → S) (m : Bool) (x : X) : S :=
  q (if m then n (p x) else p x)

section Obstruction

variable {p : X → S} {n q : S → S} {D : Perm Y} {v : S → Y} {y : X → Y}

/-- A single overlap forces an overlap in the opposite direction. -/
theorem reverse_overlap (hn : Function.Involutive n) (hq : Function.Injective q)
    {x z : X} (h : run p n q true x = run p n q false z) :
    run p n q true z = run p n q false x := by
  have h₁ : n (p x) = p z := hq h
  change q (n (p z)) = q (p x)
  rw [← h₁, hn]

/-- A task point off the one- and two-cycles forces a disjoint complete output.
The initial map need not be onto or injective. The visible projection can lose information. -/
theorem overlap_forces_square (hn : Function.Involutive n) (hq : Function.Injective q)
    (ok : ∀ m x, v (run p n q m x) = select D m (y x)) {x z : X}
    (h : run p n q true x = run p n q false z) : D (D (y x)) = y x := by
  have e₁ := congrArg v h
  have e₂ := congrArg v (reverse_overlap hn hq h)
  rw [ok, ok] at e₁ e₂
  change D (y x) = y z at e₁
  change D (y z) = y x at e₂
  rw [e₁, e₂]

/-- Unrestricted reversible control from the entire still accessible port.
A downstream work register can start in any state and the port is preserved. -/
theorem downstream_gate (hn : Function.Involutive n) (hq : Function.Injective q)
    (ok : ∀ m x, v (run p n q m x) = select D m (y x))
    (moved : ∀ x, D (D (y x)) ≠ y x) (f : Bool → Perm W) :
    ∃ g : Perm (S × W), ∀ m x w, g (run p n q m x, w) = (run p n q m x, f m w) := by
  classical
  let read : S → Bool := fun s => decide (∃ x, run p n q true x = s)
  have hr : ∀ m x, read (run p n q m x) = m := by
    intro m x
    cases m
    · have h : ¬ ∃ z, run p n q true z = run p n q false x := by
        rintro ⟨z, he⟩
        exact moved z (overlap_forces_square hn hq ok he)
      simp [read, h]
    · have h : ∃ z, run p n q true z = run p n q true x := ⟨x, rfl⟩
      simp [read, h]
  refine ⟨controlled (fun s => f (read s)), ?_⟩
  intro m x w
  change (_, f (read (run p n q m x)) w) = _
  rw [hr]

end Obstruction

/-- The local carrier initially contains the answer. The fixed remote coupling
flips it for a true mark, so its unmodified output codes disagreement. -/
def flip (s : Bool × W) : Bool × W := (!s.1, s.2)

theorem flip_twice : Function.Involutive (flip (W := W)) := by
  rintro ⟨a, w⟩
  cases a <;> rfl

def gate (D : Perm Y) : Perm (Bool × Y) := controlled (select D)

/-- Clean use produces the requested comparison and effect and restores the
given helper state. Local gates may rewrite the carrier. -/
def clean (D : Perm Y) (h : H) : Prop :=
  ∃ P Q : Perm (Bool × Y × H), ∀ (m a : Bool) (y : Y),
    run P flip Q m (a, y, h) = (a ^^ m, select D m y, h)

/-- Exact clean criterion even with arbitrary reversible contact at the local port. -/
theorem clean_iff (D : Perm Y) (h : H) : clean D h ↔ Function.Involutive D := by
  constructor
  · rintro ⟨P, Q, ok⟩ y
    have he : run P flip Q true (false, y, h) = run P flip Q false (true, D y, h) := by
      rw [ok, ok]
      rfl
    have he' := reverse_overlap flip_twice Q.injective he
    rw [ok, ok] at he'
    exact congrArg (fun s : Bool × Y × H => s.2.1) he'
  · intro hd
    let G := gate (D.prodCongr (Equiv.refl H))
    refine ⟨G, G, ?_⟩
    intro m a y
    cases m <;> cases a <;> first | rfl | exact congrArg (fun z => (true, z, h)) (hd y)

/-- Even an unscored finite carrier does not help if it has full input support.
The helper must be returned. Its initial state is arbitrary and fixed across runs. -/
theorem unscored_carrier [Finite A] [Nonempty A]
    (D : Perm Y) (h : H) (P Q : Perm (A × Y × H))
    (n : A × Y × H → A × Y × H) (hn : Function.Involutive n)
    (ok : ∀ (m : Bool) (a : A) (y : Y), (run P n Q m (a, y, h)).2 = (select D m y, h)) :
    Function.Involutive D := by
  intro y
  let a := Classical.arbitrary A
  let out := fun b => (run P n Q false (b, D y, h)).1
  have inj : Function.Injective out := by
    intro b c e
    have e' : run P n Q false (b, D y, h) = run P n Q false (c, D y, h) :=
      Prod.ext e (by rw [ok, ok])
    exact congrArg Prod.fst (P.injective (Q.injective e'))
  obtain ⟨b, hb⟩ := Finite.surjective_of_injective inj (run P n Q true (a, y, h)).1
  have he : run P n Q true (a, y, h) = run P n Q false (b, D y, h) :=
    Prod.ext hb.symm (by rw [ok, ok]; rfl)
  have e := congrArg Prod.snd (reverse_overlap hn Q.injective he)
  rw [ok, ok] at e
  exact congrArg Prod.fst e

theorem effect_iff (D : Perm Y) (h : H) :
    (∃ P Q : Perm (Bool × Y × H), ∀ (m a : Bool) (y : Y),
      (run P flip Q m (a, y, h)).2 = (select D m y, h)) ↔ Function.Involutive D := by
  constructor
  · rintro ⟨P, Q, ok⟩
    exact unscored_carrier D h P Q flip flip_twice ok
  · intro hd
    obtain ⟨P, Q, ok⟩ := (clean_iff D h).mpr hd
    exact ⟨P, Q, fun m a y => congrArg Prod.snd (ok m a y)⟩

/-- One repeated contact reconstitutes the answer and suffices for every
permutation conjugate to its inverse. The constructors leave no helper state. -/
theorem return_of_reversor (D J : Perm Y) (hj : ∀ y, D (J y) = J (D.symm y)) :
    ∃ P Q R : Perm (Bool × Y), ∀ (m a : Bool) (y : Y),
      run (run P flip Q m) flip R m (a, y) = (a, select D m y) := by
  refine ⟨gate J, gate D, gate (J.symm.trans D), ?_⟩
  intro m a y
  cases m <;> cases a
  · rfl
  · change (true, D (J.symm (D (J y)))) = (true, y)
    rw [hj, J.symm_apply_apply, D.apply_symm_apply]
  · rfl
  · change (true, D (J.symm (J y))) = (true, D y)
    rw [J.symm_apply_apply]

/-- Finite unrestricted local permutations always provide a reversor. -/
theorem return_finite [Fintype Y] [DecidableEq Y] (D : Perm Y) :
    ∃ P Q R : Perm (Bool × Y), ∀ (m a : Bool) (y : Y),
      run (run P flip Q m) flip R m (a, y) = (a, select D m y) := by
  have hc : IsConj D⁻¹ D := Perm.isConj_iff_cycleType_eq.mpr (Perm.cycleType_inv D)
  obtain ⟨J, hj⟩ := isConj_iff.mp hc
  apply return_of_reversor D J
  intro y
  have e := congrArg (fun u : Perm Y => u (J y)) hj
  simpa using e.symm

/-- Two contacts suffice for the work with every helper restored. A third
contact additionally matches the original disagreement wire. -/
theorem return_endpoints [Fintype Y] [DecidableEq Y] [Fintype H] [DecidableEq H]
    (D : Perm Y) :
    ∃ P Q R : Perm (Bool × Y × H), ∀ (m a : Bool) (y : Y) (h : H),
      run (run P flip Q m) flip R m (a, y, h) = (a, select D m y, h) ∧
      run (run (run P flip Q m) flip R m) flip id m (a, y, h) = (a ^^ m, select D m y, h) := by
  obtain ⟨P, Q, R, hr⟩ := return_finite (D.prodCongr (Equiv.refl H))
  refine ⟨P, Q, R, ?_⟩
  intro m a y h
  have e : run (run P flip Q m) flip R m (a, y, h) = (a, select D m y, h) := by
    rw [hr]
    cases m <;> rfl
  refine ⟨e, ?_⟩
  rw [run, e]
  cases m <;> cases a <;> rfl

section Residue

variable [DecidableEq Y]

/-- On one- and two-cycles act directly on the work. Else toggle a tag. -/
def mix (D : Perm Y) (b : Bool) (s : Y × Bool) : Y × Bool :=
  if D (D s.1) = s.1 then (select D b s.1, s.2) else (s.1, s.2 ^^ b)

theorem mix_back (D : Perm Y) (b : Bool) : Function.LeftInverse (mix D.symm b) (mix D b) := by
  rintro ⟨y, t⟩
  by_cases hs : D (D y) = y
  · have h₁ : D.symm y = D y := D.injective (by rw [D.apply_symm_apply, hs])
    cases b <;> simp [mix, select, hs, h₁]
  · have h₁ : D.symm (D.symm y) ≠ y := by
      intro e
      have k := congrArg (fun z => D (D z)) e
      exact hs (by simpa using k.symm)
    cases b <;> cases t <;> simp [mix, hs, h₁]

def mixPerm (D : Perm Y) (b : Bool) : Perm (Y × Bool) where
  toFun := mix D b
  invFun := mix D.symm b
  left_inv := mix_back D b
  right_inv := mix_back D.symm b

def useTag (D : Perm Y) : Perm (Y × Bool) where
  toFun s := (select D s.2 s.1, s.2)
  invFun s := ((select D s.2).symm s.1, s.2)
  left_inv p := by simp
  right_inv p := by simp

def residue (D : Perm Y) (m : Bool) (y : Y) : Bool :=
  if D (D y) = y then false else m

/-- One initially blank bit retains the mark exactly on the longer cycles.
Else the final bit is blank and either mark can give the same complete port. -/
theorem sharp_tag (D : Perm Y) :
    ∃ P Q : Perm (Bool × Y × Bool), ∀ (m a : Bool) (y : Y),
      run P flip Q m (a, y, false) = (a ^^ m, select D m y, residue D m y) := by
  refine ⟨controlled (mixPerm D), controlled (fun c => (mixPerm D c).trans (useTag D)), ?_⟩
  intro m a y
  by_cases hs : D (D y) = y <;> cases m <;> cases a <;>
    simp [run, flip, controlled, mixPerm, mix, select, useTag, residue, hs]

/-- An unrecorded discard lets every operation pass the clean output test.
This continuation need not be injective after discarding the tag. -/
theorem discard (D : Perm Y) :
    ∃ (P : Perm (Bool × Y × Bool)) (q : Bool × Y × Bool → Bool × Y × Bool),
      ∀ (m a : Bool) (y : Y), run P flip q m (a, y, false) = (a ^^ m, select D m y, false) := by
  obtain ⟨P, Q, h⟩ := sharp_tag D
  let erase := fun s : Bool × Y × Bool => (s.1, s.2.1, false)
  refine ⟨P, erase ∘ Q, ?_⟩
  intro m a y
  exact congrArg erase (h m a y)

end Residue

/-- The final stock consists of the answer carrier, work and one helper bit. -/
abbrev Port (Y : Type*) := Bool × Y × Bool

/-- Encode a trial with the mark in the last position. -/
def code (D : Perm Y) : Perm (Port Y) where
  toFun s := (s.1 ^^ s.2.2, select D s.2.2 s.2.1, s.2.2)
  invFun s := (s.1 ^^ s.2.2, (select D s.2.2).symm s.2.1, s.2.2)
  left_inv := by rintro ⟨a, y, m⟩; cases a <;> cases m <;> simp
  right_inv := by rintro ⟨a, y, m⟩; cases a <;> cases m <;> simp

/-- With one initialized helper bit and no points on short cycles, every
successful protocol can be recoded in the same stock. The transform on
later local permutations is a bijection. Its action preserves each run. -/
theorem recode [Finite Y] (D : Perm Y) (P Q : Perm (Port Y))
    (moved : ∀ y, D (D y) ≠ y)
    (ok : ∀ (m a : Bool) y, (run P flip Q m (a, y, false)).2.1 = select D m y) :
    ∃ e : Perm (Port Y),
      (∀ (m a : Bool) y, run P flip (Q.trans e) m (a, y, false) =
        (a ^^ m, select D m y, m)) ∧
      (∀ (f : Perm (Port Y)) s, e.permCongr f (e s) = e (f s)) := by
  let p : Bool × Y → Port Y := fun s => P (s.1, s.2, false)
  let v : Port Y → Y := fun s => s.2.1
  have hv : ∀ m x, v (run p flip Q m x) = select D m x.2 := fun m x => ok m x.1 x.2
  have sep : ∀ a b y z,
      run P flip Q true (a, y, false) ≠ run P flip Q false (b, z, false) := by
    intro a b y z h
    exact moved y (overlap_forces_square (x := (a, y)) (z := (b, z))
      (y := Prod.snd) flip_twice Q.injective hv h)
  let finish : Port Y → Port Y := fun s => run P flip Q s.2.2 (s.1, s.2.1, false)
  have inj : Function.Injective finish := by
    rintro ⟨a, y, m⟩ ⟨b, z, k⟩ h
    cases m <;> cases k
    · exact P.injective (Q.injective h)
    · exact (sep b a z y h.symm).elim
    · exact (sep a b y z h).elim
    · have h₁ : flip (P (a, y, false)) = flip (P (b, z, false)) := Q.injective h
      have h₂ := P.injective (flip_twice.injective h₁)
      exact congrArg (fun s : Port Y => (s.1, s.2.1, true)) h₂
  let B : Perm (Port Y) := Equiv.ofBijective finish ⟨inj, Finite.surjective_of_injective inj⟩
  let e := B.symm.trans (code D)
  refine ⟨e, ?_, ?_⟩
  · intro m a y
    change code D (B.symm (B (a, y, m))) = _
    rw [B.symm_apply_apply]
    rfl
  · intro f s
    rw [Equiv.permCongr_apply, e.symm_apply_apply]

def rotation : Perm (Fin 3) where
  toFun i := i + 1
  invFun i := i - 1
  left_inv := by decide
  right_inv := by decide

theorem rotation_moves : ∀ y, rotation (rotation y) ≠ y := by decide

#print axioms reverse_overlap
#print axioms overlap_forces_square
#print axioms downstream_gate
#print axioms flip_twice
#print axioms clean_iff
#print axioms unscored_carrier
#print axioms effect_iff
#print axioms return_of_reversor
#print axioms return_finite
#print axioms return_endpoints
#print axioms mix_back
#print axioms sharp_tag
#print axioms discard
#print axioms recode
#print axioms rotation_moves

end ComparisonAccess
