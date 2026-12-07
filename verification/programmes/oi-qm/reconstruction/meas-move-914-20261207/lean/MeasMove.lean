import MeasRec

/-!
# MEAS-MOVE: records preserved while they move between components

Definitions D0 (retention along a holder trajectory), D1 (orbit of a declared translation) and
D2 (access by a reader from a family fixed with the system), on top of `HoldsRecord` from
`ObsFoundRecord` and (M1), (M2), (M3) from `MeasRec`; the reduction of a moving record to a joint
holder (MM1) and to same-holder retention for a relabelled dynamics (MM2); the collapse of D0 and
D1 for bijective dynamics (MM3); access with unrestricted and with designated readers (MM4, MM5);
the least region holding a site's initial pair on the native ring (MM6); the relabelling
invariance no-go (MM7); and the controls of the plan.
-/

namespace MeasMove

open ObsFound MeasRec

section Defs

variable {S V W T C Q : Type*}

/-- **D0.** Retention along a holder trajectory `o : ℕ → S → V` over `[s, s + w]`. -/
def M2T (φ : S → S) (o : ℕ → S → V) (P : Set S) (s w : ℕ) (f : S → Q) : Prop :=
  ∀ t, s ≤ t → t ≤ s + w → HoldsRecord φ (o t) P t f

/-- The orbit of the holder `os` under a permutation `τ`, anchored at time `s`:
`o t = os ∘ τ⁻¹^[t - s]`. -/
def orbitHolder (τ : Equiv.Perm S) (os : S → V) (s : ℕ) : ℕ → S → V :=
  fun t => os ∘ (⇑τ.symm)^[t - s]

/-- **D1.** D0 along the orbit of a translation `τ` drawn from a group `G` declared with the
system, commuting with `φ`, with every holder of the orbit in the declared class `Reg` of region
projections. -/
def D1 (φ : S → S) (G : Set (Equiv.Perm S)) (Reg : Set (S → V)) (os : S → V) (P : Set S)
    (s w : ℕ) (f : S → Q) : Prop :=
  ∃ τ ∈ G, Function.Commute ⇑τ φ ∧ (∀ t, orbitHolder τ os s t ∈ Reg) ∧
    M2T φ (orbitHolder τ os s) P s w f

/-- **(A3) screening.** The reader's state at `a + k` is a function of the reader's state and the
holder's state at `a`, on the preparation. -/
def Screened (φ : S → S) (ρ : S → W) (o : S → V) (P : Set S) (a k : ℕ) : Prop :=
  ∃ g : W × V → W, ∀ x ∈ P, ρ (φ^[a + k] x) = g (ρ (φ^[a] x), o (φ^[a] x))

/-- An access event at `a` with delay `k`: (A1) the reader holds `f` at `a + k`; (A2) it does not
at `a`; (A3) screening. -/
def AccessEvent (φ : S → S) (ρ : S → W) (o : ℕ → S → V) (P : Set S) (f : S → Q) (a k : ℕ) :
    Prop :=
  1 ≤ k ∧ HoldsRecord φ ρ P (a + k) f ∧ ¬ HoldsRecord φ ρ P a f ∧ Screened φ ρ (o a) P a k

/-- **D2.** D0 along the declared trajectory and an access event at a time of the window by a
reader from the family `𝔇`. -/
def D2 (φ : S → S) (𝔇 : Set (S → W)) (o : ℕ → S → V) (P : Set S) (s w : ℕ) (f : S → Q) : Prop :=
  M2T φ o P s w f ∧ ∃ ρ ∈ 𝔇, ∃ a k, s ≤ a ∧ a ≤ s + w ∧ AccessEvent φ ρ o P f a k

/-- `MeasT_0`: (M1) for the holder at `s`, D0, (M3). -/
def MeasT0 (φ : S → S) (o : ℕ → S → V) (P : Set S) (πT : S → T) (πC : S → C) (s w : ℕ)
    (f : S → Q) : Prop :=
  M1 φ (o s) P πT πC s f ∧ M2T φ o P s w f ∧ M3 P f

/-- `MeasT_1`: (M1), D1, (M3). -/
def MeasT1 (φ : S → S) (G : Set (Equiv.Perm S)) (Reg : Set (S → V)) (os : S → V) (P : Set S)
    (πT : S → T) (πC : S → C) (s w : ℕ) (f : S → Q) : Prop :=
  M1 φ os P πT πC s f ∧ D1 φ G Reg os P s w f ∧ M3 P f

/-- `MeasT_2`: (M1) for the holder at `s`, D2, (M3). -/
def MeasT2 (φ : S → S) (𝔇 : Set (S → W)) (o : ℕ → S → V) (P : Set S) (πT : S → T) (πC : S → C)
    (s w : ℕ) (f : S → Q) : Prop :=
  M1 φ (o s) P πT πC s f ∧ D2 φ 𝔇 o P s w f ∧ M3 P f

end Defs

section MM1

variable {S V Q T C : Type*}

/-- **MM1 (→).** A record held along a trajectory over `[s, s + w]` is held by the joint holder
`y ↦ (i ↦ o (s + i) y)` over the window, with the same `M2` of `MeasRec`. -/
theorem MM1_joint (φ : S → S) (o : ℕ → S → V) (P : Set S) (s w : ℕ) (f : S → Q)
    (h : M2T φ o P s w f) : M2 φ (fun y (i : Fin (w + 1)) => o (s + i) y) P s w f := by
  intro t h1 h2
  obtain ⟨d, hd⟩ := h t h1 h2
  refine ⟨fun v => d (v ⟨t - s, by omega⟩), fun x hx => ?_⟩
  have e : s + (t - s) = t := by omega
  simp only [e]
  exact hd x hx

/-- **MM1 (←, constant trajectory).** A fixed holder retaining `f` in the sense of `M2` retains
it in the sense of D0 along the constant trajectory; the two are the same proposition. -/
theorem MM1_const (φ : S → S) (o₀ : S → V) (P : Set S) (s w : ℕ) (f : S → Q) :
    M2 φ o₀ P s w f ↔ M2T φ (fun _ => o₀) P s w f :=
  Iff.rfl

end MM1

section MM2

variable {S V Q T C : Type*}

theorem commute_symm (φ : S → S) (τ : Equiv.Perm S) (hc : Function.Commute ⇑τ φ) :
    Function.Commute ⇑τ.symm φ := by
  intro x
  apply τ.injective
  rw [Equiv.apply_symm_apply, hc (τ.symm x), Equiv.apply_symm_apply]

/-- The orbit holder at a time of the window, read on the original dynamics, is the relabelled
fixed holder read on the relabelled dynamics. -/
theorem orbit_relabel (φ : S → S) (τ : Equiv.Perm S) (hc : Function.Commute ⇑τ φ) (os : S → V)
    (s t : ℕ) (hst : s ≤ t) (x : S) :
    orbitHolder τ os s t (φ^[t] x) = (os ∘ (⇑τ)^[s]) ((⇑τ.symm ∘ φ)^[t] x) := by
  have hc' := commute_symm φ τ hc
  simp only [orbitHolder, Function.comp_apply]
  rw [hc'.comp_iterate t, Function.comp_apply]
  congr 1
  obtain ⟨n, rfl⟩ : ∃ n, t = s + n := ⟨t - s, by omega⟩
  rw [show s + n - s = n by omega, Function.iterate_add_apply (⇑τ.symm) s n]
  exact ((Function.leftInverse_iff_comp.2 (funext τ.apply_symm_apply)).iterate s _).symm

/-- **MM2 (relabelling).** For a permutation `τ` commuting with `φ`, retention along the orbit
`o t = os ∘ τ⁻¹^[t - s]` is same-holder retention of `os ∘ τ^[s]` for the dynamics `τ⁻¹ ∘ φ`. -/
theorem MM2_relabel (φ : S → S) (τ : Equiv.Perm S) (hc : Function.Commute ⇑τ φ) (os : S → V)
    (P : Set S) (s w : ℕ) (f : S → Q) :
    M2T φ (orbitHolder τ os s) P s w f ↔ M2 (⇑τ.symm ∘ φ) (os ∘ (⇑τ)^[s]) P s w f := by
  constructor
  · intro h t h1 h2
    obtain ⟨d, hd⟩ := h t h1 h2
    exact ⟨d, fun x hx => by rw [← orbit_relabel φ τ hc os s t h1 x]; exact hd x hx⟩
  · intro h t h1 h2
    obtain ⟨d, hd⟩ := h t h1 h2
    exact ⟨d, fun x hx => by rw [orbit_relabel φ τ hc os s t h1 x]; exact hd x hx⟩

/-- **MM2, (M1) is not preserved.** With `τ = φ` a permutation, the relabelled holder at time `0`
already holds every record the original holder holds at `s`, so (M1) fails for the relabelled
system. -/
theorem relabel_self_not_M1 (φ : Equiv.Perm S) (os : S → V) (P : Set S) (πT : S → T)
    (πC : S → C) (s : ℕ) (f : S → Q) (h : HoldsRecord (⇑φ) os P s f) :
    ¬ M1 (⇑φ.symm ∘ ⇑φ) (os ∘ (⇑φ)^[s]) P πT πC s f := by
  rintro ⟨-, h0, -, -⟩
  obtain ⟨d, hd⟩ := h
  exact h0 ⟨d, fun x hx => by simpa using hd x hx⟩

end MM2

section MM3

variable {S V Q : Type*}

/-- **MM3.** For a bijective dynamics, every record held at `s` is retained, in the sense of D0,
for every window along the orbit `o t = os ∘ φ⁻¹^[t - s]` of the dynamics itself. -/
theorem MM3_orbit (φ : Equiv.Perm S) (os : S → V) (P : Set S) (s : ℕ) (f : S → Q)
    (h : HoldsRecord (⇑φ) os P s f) (w : ℕ) : M2T (⇑φ) (orbitHolder φ os s) P s w f := by
  intro t h1 _
  obtain ⟨d, hd⟩ := h
  refine ⟨d, fun x hx => ?_⟩
  obtain ⟨n, rfl⟩ : ∃ n, t = s + n := ⟨t - s, by omega⟩
  simp only [orbitHolder, Function.comp_apply, show s + n - s = n by omega]
  rw [add_comm, Function.iterate_add_apply,
    (Function.leftInverse_iff_comp.2 (funext φ.symm_apply_apply)).iterate n]
  exact hd x hx

end MM3

section MM4

variable {S V Q : Type*}

/-- **MM4 (general).** A successor hop of the trajectory is an access event by the next holder
when it is fresh and screened: the next holder holds `f` at `a + 1`, did not at `a`, and its state
at `a + 1` is a function of its own and the current holder's state at `a`. -/
theorem hop_access (φ : S → S) (o : ℕ → S → V) (P : Set S) (f : S → Q) (a : ℕ)
    (h1 : HoldsRecord φ (o (a + 1)) P (a + 1) f) (h2 : ¬ HoldsRecord φ (o (a + 1)) P a f)
    (h3 : Screened φ (o (a + 1)) (o a) P a 1) : AccessEvent φ (o (a + 1)) o P f a 1 :=
  ⟨le_rfl, h1, h2, h3⟩

/-- **MM4 (general), D2 from a hop.** With the next holder in the reader family, a fresh screened
hop at a time of the window turns D0 into D2. -/
theorem D2_of_hop (φ : S → S) (𝔇 : Set (S → V)) (o : ℕ → S → V) (P : Set S) (s w : ℕ)
    (f : S → Q) (h0 : M2T φ o P s w f) (a : ℕ) (ha1 : s ≤ a) (ha2 : a ≤ s + w)
    (hρ : o (a + 1) ∈ 𝔇) (h1 : HoldsRecord φ (o (a + 1)) P (a + 1) f)
    (h2 : ¬ HoldsRecord φ (o (a + 1)) P a f) (h3 : Screened φ (o (a + 1)) (o a) P a 1) :
    D2 φ 𝔇 o P s w f :=
  ⟨h0, o (a + 1), hρ, a, 1, ha1, ha2, hop_access φ o P f a h1 h2 h3⟩

/-- **MM5 (→).** D2 implies D0, for every reader family. -/
theorem MM5_D2_D0 {W : Type*} (φ : S → S) (𝔇 : Set (S → W)) (o : ℕ → S → V) (P : Set S)
    (s w : ℕ) (f : S → Q) (h : D2 φ 𝔇 o P s w f) : M2T φ o P s w f :=
  h.1

end MM4

section BareWire

open Fin.NatCast

/-- The inverse of the bare wire. -/
def bareWireInv (x : Bool × Bool × Bool × Bool) : Bool × Bool × Bool × Bool :=
  (x.2.1, x.2.2.1, x.2.2.2, x.1)

/-- The bare wire as a permutation; it is the unit translation of the four-cell ring. -/
def bwPerm : Equiv.Perm (Bool × Bool × Bool × Bool) where
  toFun := bareWire
  invFun := bareWireInv
  left_inv x := by obtain ⟨a, b, c, d⟩ := x; rfl
  right_inv x := by obtain ⟨a, b, c, d⟩ := x; rfl

theorem cell_bw (j : Fin 4) (y : Bool × Bool × Bool × Bool) :
    cell (j + 1) (bareWire y) = cell j y := by
  fin_cases j <;> rfl

theorem cell_bwInv (j : Fin 4) (y : Bool × Bool × Bool × Bool) :
    cell j (bareWireInv y) = cell (j + 1) y := by
  fin_cases j <;> rfl

theorem cell_iter (j : Fin 4) (t : ℕ) (x : Bool × Bool × Bool × Bool) :
    cell (j + (t : Fin 4)) (bareWire^[t] x) = cell j x := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Function.iterate_succ_apply', Nat.cast_succ, ← add_assoc, cell_bw, ih]

theorem cell_iter_zero (t : ℕ) (x : Bool × Bool × Bool × Bool) :
    cell (t : Fin 4) (bareWire^[t] x) = x.1 := by
  have := cell_iter 0 t x
  rw [zero_add] at this
  exact this

theorem cell_invIter (j : Fin 4) (n : ℕ) :
    cell j ∘ (⇑bwPerm.symm)^[n] = cell (j + (n : Fin 4)) := by
  induction n generalizing j with
  | zero => simp
  | succ n ih =>
    funext y
    rw [Function.comp_apply, Function.iterate_succ_apply]
    have : cell j (bareWireInv y) = cell (j + 1) y := cell_bwInv j y
    rw [← Function.comp_apply (f := cell j), ih, Nat.cast_succ]
    show cell (j + ↑n) ((⇑bwPerm.symm) y) = _
    change cell (j + ↑n) (bareWireInv y) = _
    rw [cell_bwInv, add_assoc]

/-- The moving holder of the bare wire: cell `t mod 4` at time `t`. -/
def bwHolder : ℕ → (Bool × Bool × Bool × Bool) → Bool := fun t => cell (t : Fin 4)

theorem cell_det (j : Fin 4) :
    (∃ d : Bool → Bool, ∀ x : Bool × Bool × Bool × Bool, d (cell j x) = x.1) ↔ j = 0 := by
  constructor
  · rintro ⟨d, hd⟩
    by_contra hj
    have h1 := hd (true, false, false, false)
    have h2 := hd (false, false, false, false)
    fin_cases j
    · exact hj rfl
    all_goals simp only [cell] at h1 h2; rw [h1] at h2; exact Bool.noConfusion h2
  · rintro rfl; exact ⟨id, fun _ => rfl⟩

/-- **MM3 on the bare wire.** The moving cell `t mod 4` retains the input bit, in the sense of D0,
for every `s` and `w`, while no fixed cell holds it at two consecutive times
(`control_bare_wire`). -/
theorem bw_D0 (s w : ℕ) : M2T bareWire bwHolder Set.univ s w (fun x => x.1) :=
  fun t _ _ => ⟨id, fun x _ => cell_iter_zero t x⟩

/-- The declared translation group of the four-cell ring and its region (cell) projections. -/
def bwG : Set (Equiv.Perm (Bool × Bool × Bool × Bool)) := Set.range fun k : ℕ => bwPerm ^ k

def bwReg : Set ((Bool × Bool × Bool × Bool) → Bool) := Set.range cell

theorem bw_orbit (s t : ℕ) (hst : s ≤ t) : orbitHolder bwPerm (cell (s : Fin 4)) s t = bwHolder t := by
  simp only [orbitHolder, bwHolder, cell_invIter]
  congr 1
  rw [← Nat.cast_add, show s + (t - s) = t by omega]

/-- **MM3 on the bare wire, D1.** The orbit of the unit translation from cell `s mod 4` meets D1
for every `s` and `w`. -/
theorem bw_D1 (s w : ℕ) :
    D1 bareWire bwG bwReg (cell (s : Fin 4)) Set.univ s w (fun x => x.1) := by
  refine ⟨bwPerm, ⟨1, pow_one _⟩, Function.Commute.refl _, fun t => ⟨_, (cell_invIter _ _).symm⟩, ?_⟩
  exact MM3_orbit bwPerm (cell (s : Fin 4)) Set.univ s (fun x => x.1)
    ⟨id, fun x _ => cell_iter_zero s x⟩ w

/-- **MM4 on the bare wire (control).** With the reader family all cells, D2 holds along the
moving cell for every `s` and `w`: the next cell, which at time `s` is disjoint from the holder,
gains the bit at `s + 1` from the holder alone. -/
theorem bw_D2 (s w : ℕ) :
    D2 bareWire bwReg bwHolder Set.univ s w (fun x => x.1) ∧
      ((s + 1 : ℕ) : Fin 4) ≠ (s : Fin 4) := by
  refine ⟨⟨bw_D0 s w, bwHolder (s + 1), ⟨_, rfl⟩, s, 1, le_rfl, by omega, le_rfl,
    ⟨id, fun x _ => cell_iter_zero (s + 1) x⟩, ?_, ⟨fun p => p.2, fun x _ => ?_⟩⟩, ?_⟩
  · rintro ⟨d, hd⟩
    have h := cell_iter 1 s
    simp only [bwHolder, Nat.cast_succ, add_comm _ (1 : Fin 4)] at hd
    have : ∃ d : Bool → Bool, ∀ x : Bool × Bool × Bool × Bool, d (cell 1 x) = x.1 :=
      ⟨d, fun x => by rw [← h x]; exact hd x trivial⟩
    exact absurd ((cell_det 1).1 this) (by decide)
  · simp only [bwHolder]
    rw [cell_iter_zero, cell_iter_zero]
  · rw [Nat.cast_succ]; simp

end BareWire

section Witnesses

open Fin.NatCast

/-- **MM1, the joint holder can fail (M1).** On the bare wire, the joint holder of the moving cell
over `[1, 4]` contains cell `0` at time `0`, so it fails (M1) at `s = 1`, while the holder at `1`
meets (M1) there. -/
theorem MM1_joint_not_M1 :
    ¬ M1 bareWire (fun y (i : Fin (3 + 1)) => bwHolder (1 + i) y) Set.univ (fun x => x.1)
        (fun x => x.2) 1 (fun x => x.1) ∧
      M1 bareWire (bwHolder 1) Set.univ (fun x => x.1) (fun x => x.2) 1 (fun x => x.1) := by
  refine ⟨fun ⟨_, h0, _, _⟩ => h0 ⟨fun v => v 3, fun x _ => rfl⟩, ?_⟩
  exact control_bare_wire.2.1

/-- **MM2 on the bare wire.** With `τ = φ` the bare wire, the relabelled holder fails (M1) at
`s = 1`, while the original holder meets it. -/
theorem MM2_bw_not_M1 :
    M1 bareWire (cell 1) Set.univ (fun x => x.1) (fun x => x.2) 1 (fun x => x.1) ∧
      ¬ M1 (⇑bwPerm.symm ∘ ⇑bwPerm) (cell 1 ∘ (⇑bwPerm)^[1]) Set.univ (fun x => x.1)
        (fun x => x.2) 1 (fun x => x.1) :=
  ⟨control_bare_wire.2.1, relabel_self_not_M1 bwPerm (cell 1) Set.univ _ _ 1 _
    control_bare_wire.2.1.2.2.2⟩

end Witnesses

section DelayLine

open Fin.NatCast

abbrev B4 := Bool × Bool × Bool × Bool

/-- The delay-line carrier with a decoupled tap: the wire circulates, the tap is left alone. -/
def dl0Perm : Equiv.Perm (B4 × Bool) where
  toFun y := (bareWire y.1, y.2)
  invFun y := (bareWireInv y.1, y.2)
  left_inv y := by obtain ⟨⟨a, b, c, d⟩, e⟩ := y; rfl
  right_inv y := by obtain ⟨⟨a, b, c, d⟩, e⟩ := y; rfl

def dl0 : B4 × Bool → B4 × Bool := ⇑dl0Perm

/-- The delay line: the tap copies cell `3` at every step. -/
def dlT (y : B4 × Bool) : B4 × Bool := (bareWire y.1, cell 3 y.1)

/-- The moving holder (cell `t mod 4` of the wire), the tap reader and the input bit. -/
def dlHolder : ℕ → B4 × Bool → Bool := fun t y => cell (t : Fin 4) y.1
def tap : B4 × Bool → Bool := Prod.snd
def dlIn : B4 × Bool → Bool := fun y => y.1.1

theorem dl0_iter (t : ℕ) (y : B4 × Bool) : dl0^[t] y = (bareWire^[t] y.1, y.2) := by
  induction t generalizing y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

theorem dlT_iter_fst (t : ℕ) (y : B4 × Bool) : (dlT^[t] y).1 = bareWire^[t] y.1 := by
  induction t generalizing y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]; rfl

theorem dlT_iter_snd (t : ℕ) (y : B4 × Bool) : (dlT^[t + 1] y).2 = cell 3 (bareWire^[t] y.1) := by
  rw [Function.iterate_succ_apply', ← dlT_iter_fst]; rfl

theorem dl0_D0 (s w : ℕ) : M2T dl0 dlHolder Set.univ s w dlIn :=
  fun t _ _ => ⟨id, fun y _ => by simp only [dlHolder, dl0_iter, id]; exact cell_iter_zero t y.1⟩

theorem dlT_D0 (s w : ℕ) : M2T dlT dlHolder Set.univ s w dlIn :=
  fun t _ _ => ⟨id, fun y _ => by simp only [dlHolder, dlT_iter_fst, id]; exact cell_iter_zero t y.1⟩

def dlG : Set (Equiv.Perm (B4 × Bool)) := Set.range fun k : ℕ => dl0Perm ^ k

def dlReg : Set (B4 × Bool → Bool) := Set.range fun j : Fin 4 => fun y => cell j y.1

theorem dl0_symm_iter (n : ℕ) (y : B4 × Bool) :
    ((⇑dl0Perm.symm)^[n] y).1 = (⇑bwPerm.symm)^[n] y.1 := by
  induction n generalizing y with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]; rfl

/-- Control, decoupled tap: D1 holds for every `s` and `w` along the orbit of the declared
translation. -/
theorem dl0_D1 (s w : ℕ) : D1 dl0 dlG dlReg (dlHolder s) Set.univ s w dlIn := by
  refine ⟨dl0Perm, ⟨1, pow_one _⟩, Function.Commute.refl _, fun t => ⟨(s : Fin 4) + ((t - s : ℕ) : Fin 4), ?_⟩, ?_⟩
  · funext y
    simp only [orbitHolder, Function.comp_apply, dlHolder, dl0_symm_iter]
    rw [← Function.comp_apply (f := cell (s : Fin 4)), cell_invIter]
  · exact MM3_orbit dl0Perm (dlHolder s) Set.univ s dlIn
      ⟨id, fun y _ => by
        change cell (s : Fin 4) (dl0^[s] y).1 = y.1.1
        rw [dl0_iter]; exact cell_iter_zero s y.1⟩ w

theorem tap_not_dl0 (t : ℕ) : ¬ HoldsRecord dl0 tap Set.univ t dlIn := by
  rintro ⟨d, hd⟩
  have h1 := hd ((true, false, false, false), false) trivial
  have h2 := hd ((false, false, false, false), false) trivial
  simp only [tap, dl0_iter, dlIn] at h1 h2
  rw [h1] at h2
  exact Bool.noConfusion h2

/-- **Control (MM5), decoupled tap.** D0 and D1 pass for every `s` and `w`; D2 with the tap as
designated reader fails for every `s` and `w`. -/
theorem control_dl0 (s w : ℕ) :
    M2T dl0 dlHolder Set.univ s w dlIn ∧ D1 dl0 dlG dlReg (dlHolder s) Set.univ s w dlIn ∧
      ¬ D2 dl0 ({tap} : Set (B4 × Bool → Bool)) dlHolder Set.univ s w dlIn := by
  refine ⟨dl0_D0 s w, dl0_D1 s w, ?_⟩
  rintro ⟨-, ρ, hρ, a, k, -, -, -, hA1, -⟩
  rw [Set.mem_singleton_iff] at hρ
  subst hρ
  exact tap_not_dl0 _ hA1

theorem cell_three_sub (n : ℕ) (x : B4) : cell 3 (bareWire^[n] x) = cell (3 - (n : Fin 4)) x := by
  have := cell_iter (3 - (n : Fin 4)) n x
  rwa [sub_add_cancel] at this

theorem three_sub_eq_zero (n : ℕ) : (3 : Fin 4) - (n : Fin 4) = 0 ↔ (n + 1) % 4 = 0 := by
  rw [sub_eq_zero, eq_comm, Fin.ext_iff, Fin.val_natCast]
  show n % 4 = 3 ↔ _
  omega

/-- The tap of the delay line holds the input bit exactly at the times `t ≡ 0 (mod 4)`,
`t ≥ 4`. -/
theorem dlT_tap_holds (t : ℕ) : HoldsRecord dlT tap Set.univ t dlIn ↔ (t % 4 = 0 ∧ 4 ≤ t) := by
  rcases t with _ | n
  · simp only [Nat.zero_mod, true_and]
    refine ⟨fun h => ?_, fun h => by omega⟩
    exfalso
    obtain ⟨d, hd⟩ := h
    have h1 := hd ((true, false, false, false), false) trivial
    have h2 := hd ((false, false, false, false), false) trivial
    simp only [Function.iterate_zero, id, tap, dlIn] at h1 h2
    rw [h1] at h2
    exact Bool.noConfusion h2
  · have key : HoldsRecord dlT tap Set.univ (n + 1) dlIn ↔
        ∃ d : Bool → Bool, ∀ x : B4, d (cell (3 - (n : Fin 4)) x) = x.1 := by
      constructor
      · rintro ⟨d, hd⟩
        refine ⟨d, fun x => ?_⟩
        have := hd (x, false) trivial
        simp only [tap, dlT_iter_snd, cell_three_sub, dlIn] at this
        exact this
      · rintro ⟨d, hd⟩
        refine ⟨d, fun y _ => ?_⟩
        simp only [tap, dlT_iter_snd, cell_three_sub, dlIn]
        exact hd y.1
    rw [key, cell_det, three_sub_eq_zero]
    omega

/-- **Control, delay line with the tap as designated reader (writer reading W1: the completion
times `a + k` of the tap's access events are the tap-phase times).** An access event by the tap
along the moving holder completes at `t` exactly when `t ≡ 0 (mod 4)` and `t ≥ 4`. -/
theorem dlT_tap_completion (t : ℕ) :
    (∃ a k, a + k = t ∧ AccessEvent dlT tap dlHolder Set.univ dlIn a k) ↔
      (t % 4 = 0 ∧ 4 ≤ t) := by
  constructor
  · rintro ⟨a, k, rfl, -, hA1, -⟩
    exact (dlT_tap_holds _).1 hA1
  · intro ht
    refine ⟨t - 1, 1, by omega, le_rfl, ?_, ?_, ⟨fun p => p.2, fun y _ => ?_⟩⟩
    · rw [show t - 1 + 1 = t by omega]; exact (dlT_tap_holds t).2 ht
    · rw [dlT_tap_holds]; omega
    · obtain ⟨m, rfl⟩ : ∃ m, t = m + 1 := ⟨t - 1, by omega⟩
      simp only [show m + 1 - 1 = m by omega, tap,
        dlT_iter_snd, dlHolder, dlT_iter_fst]
      congr 1
      rw [Fin.ext_iff, Fin.val_natCast]
      show 3 = m % 4
      omega

/-- **Control, delay line, `MeasT_2` at `s = 1`, `w ∈ {0, 1}`.** The tap's access event at
`a = 1` with `k = 3` lies in both windows. -/
theorem control_dlT (w : ℕ) (hw : w ≤ 1) :
    MeasT2 dlT ({tap} : Set (B4 × Bool → Bool)) dlHolder Set.univ dlIn
      (fun y => (y.1.2, y.2)) 1 w dlIn := by
  refine ⟨⟨⟨id, fun _ _ => rfl⟩, ?_, ?_, ?_⟩, ⟨dlT_D0 1 w, tap, rfl, 1, 3, le_rfl, by omega,
    by norm_num, (dlT_tap_holds 4).2 (by norm_num), fun h => by
      rw [dlT_tap_holds] at h; omega, ⟨fun p => p.2, fun y _ => ?_⟩⟩,
    ((true, false, false, false), false), trivial, ((false, false, false, false), false), trivial,
    by decide⟩
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · revert y; decide

end DelayLine

section MoreControls

/-! ### Isolated latch: the latch keeps its bit; the other cell toggles. State `(latch, c)`. -/

def isoLatch (x : Bool × Bool) : Bool × Bool := (x.1, !x.2)

/-- The regions disjoint from the latch, as masked readers: the empty region and `{c}`. -/
def isoReaders : Set (Bool × Bool → Bool × Bool) :=
  {ρ | ∃ m : Bool, ρ = fun x => (false, m && x.2)}

theorem isoLatch_iter (t : ℕ) (b c : Bool) : isoLatch^[t] (b, c) = (b, (fun z => !z)^[t] c) := by
  induction t generalizing c with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

/-- **Control (MM4), isolated latch.** D0 holds for every `s` and `w`; D2 with every region
disjoint from the latch as reader fails for every `s` and `w`. -/
theorem control_iso_latch (s w : ℕ) :
    M2T isoLatch (fun _ => Prod.fst) Set.univ s w Prod.fst ∧
      ¬ D2 isoLatch isoReaders (fun _ => Prod.fst) Set.univ s w Prod.fst := by
  refine ⟨fun t _ _ => ⟨id, fun x _ => ?_⟩, ?_⟩
  · obtain ⟨b, c⟩ := x; rw [isoLatch_iter]; rfl
  · rintro ⟨-, ρ, ⟨m, rfl⟩, a, k, -, -, -, ⟨d, hd⟩, -⟩
    have h1 := hd (true, false) trivial
    have h2 := hd (false, false) trivial
    rw [isoLatch_iter] at h1 h2
    rw [h1] at h2
    exact Bool.noConfusion h2

/-! ### Wire plus latch: the holder is the record's trajectory through the wire, then the
latch. -/

/-- Wire cell `0` at time `0`, wire cell `1` at time `1`, the latch from time `2` on. -/
def wlHolder : ℕ → (Fin 3 × (Bool × Bool × Bool) × Bool) → Bool
  | 0 => fun x => x.2.1.1
  | 1 => fun x => x.2.1.2.1
  | _ + 2 => fun x => x.2.2

def latchR : (Fin 3 × (Bool × Bool × Bool) × Bool) → Bool := fun x => x.2.2

/-- **Control, wire plus latch, `MeasT_2` at `s = 1`, `w ∈ {0, 1}`, with the latch as designated
reader.** The access event is at the latch time `a = 1` (`k = 1`) and is screened; the latch
already holds the record at `2`, `3`, `4`, so no access event starts there. -/
theorem control_wire_latch_D2 (w : ℕ) (hw : w ≤ 1) :
    MeasT2 wireLatch ({latchR} : Set _) wlHolder wireLatchP (fun x => x.2.1.1)
        (fun x => (x.1, x.2.1.2, x.2.2)) 1 w (fun x => x.2.1.1) ∧
      AccessEvent wireLatch latchR wlHolder wireLatchP (fun x => x.2.1.1) 1 1 ∧
      ∀ a, 2 ≤ a → a ≤ 4 → HoldsRecord wireLatch latchR wireLatchP a (fun x => x.2.1.1) := by
  have hl : ∀ a, 2 ≤ a → a ≤ 4 → HoldsRecord wireLatch latchR wireLatchP a (fun x => x.2.1.1) :=
    fun a h1 h2 => control_wire_latch.1.2.1 a h1 (by omega)
  have acc : AccessEvent wireLatch latchR wlHolder wireLatchP (fun x => x.2.1.1) 1 1 := by
    refine ⟨le_rfl, hl 2 le_rfl (by norm_num), ?_, ⟨fun p => p.2, ?_⟩⟩
    · simp only [holdsRecord_iff_pairs]; decide
    · decide
  refine ⟨⟨⟨⟨id, fun _ _ => rfl⟩, ?_, ?_, ?_⟩, ⟨fun t h1 h2 => ?_, latchR, rfl, 1, 1, le_rfl,
    by omega, acc⟩, control_wire_latch.1.2.2⟩, acc, hl⟩
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · rcases (show t = 1 ∨ t = 2 by omega) with rfl | rfl
    · simp only [holdsRecord_iff_pairs]; decide
    · exact hl 2 le_rfl (by norm_num)

/-! ### Plate and clock-triggered `freeAdd`: the holder trajectory is the target cell, the
designated reader the holder cell. -/

/-- **Control, plate.** D2 holds at `s = 0`, `w = 0`: the access event is at the trigger time
`a = 0` (`k = 1`). -/
theorem control_plate_D2 :
    D2 plate ({fun x => x.2.1} : Set (Fin 4 × Bool × Bool → Bool)) (fun _ x => x.2.2) plateP 0 0
      (fun x => x.2.2) := by
  refine ⟨fun t h1 h2 => ?_, fun x => x.2.1, rfl, 0, 1, le_rfl, le_rfl, le_rfl, ?_, ?_,
    ⟨fun p => p.2, ?_⟩⟩
  · rw [show t = 0 by omega]; exact ⟨id, fun _ _ => rfl⟩
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · decide

/-- **Control, clock-triggered `freeAdd`.** D2 holds at `s = 0`, `w = 0`, with the access event at
the trigger time `a = 0` (`k = 1`). -/
theorem control_clock_add_D2 :
    D2 clockAdd ({fun x => x.2.1} : Set (Fin 3 × ZMod 2 × ZMod 2 × ZMod 2 → ZMod 2))
      (fun _ x => x.2.2.1) clockAddP 0 0 (fun x => x.2.2.1) := by
  refine ⟨fun t h1 h2 => ?_, fun x => x.2.1, rfl, 0, 1, le_rfl, le_rfl, le_rfl, ?_, ?_,
    ⟨fun p => p.2, ?_⟩⟩
  · rw [show t = 0 by omega]; exact ⟨id, fun _ _ => rfl⟩
  · simp only [holdsRecord_iff_pairs]; decide
  · simp only [holdsRecord_iff_pairs]; decide
  · decide

/-- **Control, pre-correlated environment.** (M1) fails for every holder trajectory and every
`s`, so `MeasT_2` fails for every reader family. -/
theorem control_precorrelated_T2 {W : Type*} (𝔇 : Set (Bool × Bool × Bool → W))
    (o : ℕ → Bool × Bool × Bool → Bool) (s w : ℕ) :
    ¬ MeasT2 preCorr 𝔇 o preCorrP (fun x => x.2.1) (fun x => (x.1, x.2.2)) s w
      (fun x => x.2.1) :=
  fun ⟨⟨_, _, hc, _⟩, _⟩ => hc ⟨Prod.snd, fun _ hx => hx.2⟩

/-! ### Screening: target `(b, c)` with `c` free; the holder copies `b`; one reader copies
`(b, c)`, another copies the holder. State `(b, c, h, r, r')`. -/

abbrev CPS := Bool × Bool × Bool × (Bool × Bool) × Bool

def copyPair (x : CPS) : CPS := (x.1, x.2.1, x.1, (x.1, x.2.1), x.2.2.1)

abbrev copyPairP : Set CPS := {x | x.2.2.1 = false ∧ x.2.2.2.1 = (false, false) ∧ x.2.2.2.2 = false}

/-- The target `b` at time `0`, the holder `h` afterwards. -/
def cpHolder : ℕ → CPS → Bool := fun t => if t = 0 then fun x => x.1 else fun x => x.2.2.1

def rPair : CPS → Bool × Bool := fun x => x.2.2.2.1
def rOne : CPS → Bool := fun x => x.2.2.2.2

theorem copyPair_iter_r (k : ℕ) (x : CPS) : rPair (copyPair^[k + 1] x) = (x.1, x.2.1) := by
  have hbc : ∀ n, (copyPair^[n] x).1 = x.1 ∧ (copyPair^[n] x).2.1 = x.2.1 := by
    intro n
    induction n with
    | zero => exact ⟨rfl, rfl⟩
    | succ n ih => rw [Function.iterate_succ_apply']; exact ih
  rw [Function.iterate_succ_apply']
  show ((copyPair^[k] x).1, (copyPair^[k] x).2.1) = _
  rw [(hbc k).1, (hbc k).2]

/-- **Control, screening (A3).** Along the trajectory `b`, then `h`, with `f = b` over `[0, 1]`:
the reader copying `(b, c)` meets (A1) and (A2) at `a = 0` for every `k ≥ 1` and fails (A3)
there, and already holds `f` at `a = 1`, so D2 fails with it; the reader copying the holder passes
(access at `a = 1`, `k = 1`). -/
theorem control_screening :
    (∀ k, 1 ≤ k → HoldsRecord copyPair rPair copyPairP (0 + k) (fun x => x.1) ∧
        ¬ HoldsRecord copyPair rPair copyPairP 0 (fun x => x.1) ∧
        ¬ Screened copyPair rPair (cpHolder 0) copyPairP 0 k) ∧
      HoldsRecord copyPair rPair copyPairP 1 (fun x => x.1) ∧
      ¬ D2 copyPair ({rPair} : Set (CPS → Bool × Bool)) cpHolder copyPairP 0 1 (fun x => x.1) ∧
      D2 copyPair ({rOne} : Set (CPS → Bool)) cpHolder copyPairP 0 1 (fun x => x.1) := by
  have hA1 : ∀ k, 1 ≤ k → HoldsRecord copyPair rPair copyPairP (0 + k) (fun x => x.1) := by
    intro k hk
    obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    exact ⟨Prod.fst, fun x _ => by rw [zero_add, copyPair_iter_r]⟩
  have hA2 : ¬ HoldsRecord copyPair rPair copyPairP 0 (fun x => x.1) := by
    simp only [holdsRecord_iff_pairs]; decide
  have hA3 : ∀ k, 1 ≤ k → ¬ Screened copyPair rPair (cpHolder 0) copyPairP 0 k := by
    intro k hk ⟨g, hg⟩
    obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    have h1 := hg (true, false, false, (false, false), false) ⟨rfl, rfl, rfl⟩
    have h2 := hg (true, true, false, (false, false), false) ⟨rfl, rfl, rfl⟩
    rw [zero_add, copyPair_iter_r] at h1 h2
    simp only [Function.iterate_zero, id, cpHolder, if_pos, rPair] at h1 h2
    rw [← h1] at h2
    exact Bool.noConfusion (congrArg Prod.snd h2)
  have h1 : HoldsRecord copyPair rPair copyPairP 1 (fun x => x.1) := hA1 1 le_rfl
  refine ⟨fun k hk => ⟨hA1 k hk, hA2, hA3 k hk⟩, h1, ?_, ?_⟩
  · rintro ⟨-, ρ, hρ, a, k, ha1, ha2, hk, -, hfr, hscr⟩
    rw [Set.mem_singleton_iff] at hρ
    subst hρ
    rcases (show a = 0 ∨ a = 1 by omega) with rfl | rfl
    · exact hA3 k hk hscr
    · exact hfr h1
  · refine ⟨fun t h1 h2 => ?_, rOne, rfl, 1, 1, by norm_num, le_rfl, le_rfl, ?_, ?_,
      ⟨fun p => p.2, ?_⟩⟩
    · rcases (show t = 0 ∨ t = 1 by omega) with rfl | rfl
      · exact ⟨id, fun _ _ => rfl⟩
      · exact ⟨id, fun _ _ => rfl⟩
    · exact ⟨id, fun _ _ => rfl⟩
    · rintro ⟨d, hd⟩
      have e1 := hd (true, false, false, (false, false), false) ⟨rfl, rfl, rfl⟩
      have e2 := hd (false, false, false, (false, false), false) ⟨rfl, rfl, rfl⟩
      simp only [Function.iterate_one, copyPair, rOne] at e1 e2
      rw [e1] at e2
      exact Bool.noConfusion e2
    · intro x _; rfl

end MoreControls

section MM7

open Fin.NatCast

variable {S V Q : Type*}

/-- MM7's class: criteria invariant under the relabelling `(φ, o) ↦ (τ⁻¹ ∘ φ, os ∘ τ^[s])` of
an orbit trajectory, for every permutation `τ` commuting with `φ`. -/
def RelabelInvariant (Cr : (S → S) → (ℕ → S → V) → Set S → ℕ → ℕ → (S → Q) → Prop) : Prop :=
  ∀ (φ : S → S) (τ : Equiv.Perm S), Function.Commute ⇑τ φ → ∀ (os : S → V) (P : Set S)
    (s w : ℕ) (f : S → Q),
    (Cr φ (orbitHolder τ os s) P s w f ↔ Cr (⇑τ.symm ∘ φ) (fun _ => os ∘ (⇑τ)^[s]) P s w f)

/-- D0 lies in MM7's class (MM2). -/
theorem M2T_relabelInvariant : RelabelInvariant (S := S) (V := V) (Q := Q) M2T :=
  fun φ τ hc os P s w f => (MM2_relabel φ τ hc os P s w f).trans (MM1_const _ _ P s w f)

/-- **MM7 (invariance no-go).** Every criterion in MM7's class that holds for the fixed cell `0`
under the identity dynamics holds for the bare wire's moving cell (the orbit of the unit
translation from cell `s mod 4`, which is cell `t mod 4` at every `t ≥ s`, `bw_orbit`). -/
theorem MM7_no_go (Cr : (B4 → B4) → (ℕ → B4 → Bool) → Set B4 → ℕ → ℕ → (B4 → Bool) → Prop)
    (hC : RelabelInvariant Cr) (P : Set B4) (s w : ℕ) (f : B4 → Bool)
    (h : Cr id (fun _ => cell 0) P s w f) :
    Cr bareWire (orbitHolder bwPerm (cell (s : Fin 4)) s) P s w f := by
  have e1 : (⇑bwPerm.symm ∘ bareWire) = id := funext fun x => bwPerm.symm_apply_apply x
  have e2 : (fun _ : ℕ => cell (s : Fin 4) ∘ (⇑bwPerm)^[s]) = fun _ => cell 0 := by
    funext _ x
    exact (cell_iter_zero s x).trans rfl
  have := hC bareWire bwPerm (Function.Commute.refl _) (cell (s : Fin 4)) P s w f
  rw [e1, e2] at this
  exact this.2 h

/-- D2 reads the trajectory only from time `s` on. -/
theorem D2_congr {W : Type*} (φ : S → S) (𝔇 : Set (S → W)) (o o' : ℕ → S → V) (P : Set S)
    (s w : ℕ) (f : S → Q) (h : ∀ t, s ≤ t → o t = o' t) : D2 φ 𝔇 o P s w f ↔ D2 φ 𝔇 o' P s w f := by
  constructor
  · rintro ⟨h0, ρ, hρ, a, k, ha1, ha2, hk, hA1, hA2, hA3⟩
    refine ⟨fun t h1 h2 => h t h1 ▸ h0 t h1 h2, ρ, hρ, a, k, ha1, ha2, hk, hA1, hA2, ?_⟩
    rwa [← h a ha1]
  · rintro ⟨h0, ρ, hρ, a, k, ha1, ha2, hk, hA1, hA2, hA3⟩
    refine ⟨fun t h1 h2 => (h t h1).symm ▸ h0 t h1 h2, ρ, hρ, a, k, ha1, ha2, hk, hA1, hA2, ?_⟩
    rwa [h a ha1]

/-- **MM7, a lab-frame reader family lies outside the class.** With all cells as readers, D2
holds for the bare wire's moving cell and fails for the relabelled fixed cell under the identity
dynamics, for every `s` and `w`. -/
theorem D2_not_relabelInvariant (s w : ℕ) :
    D2 bareWire bwReg (orbitHolder bwPerm (cell (s : Fin 4)) s) Set.univ s w (fun x => x.1) ∧
      ¬ D2 (⇑bwPerm.symm ∘ bareWire) bwReg (fun _ => cell (s : Fin 4) ∘ (⇑bwPerm)^[s])
        Set.univ s w (fun x => x.1) := by
  have e1 : (⇑bwPerm.symm ∘ bareWire) = id := funext fun x => bwPerm.symm_apply_apply x
  have e2 : (fun _ : ℕ => cell (s : Fin 4) ∘ (⇑bwPerm)^[s]) = fun _ => cell 0 := by
    funext _ x
    exact (cell_iter_zero s x).trans rfl
  refine ⟨(D2_congr _ _ _ _ _ s w _ fun t ht => bw_orbit s t ht).2 (bw_D2 s w).1, ?_⟩
  rw [e1, e2]
  rintro ⟨-, ρ, ⟨j, rfl⟩, a, k, -, -, -, ⟨d, hd⟩, hA2, -⟩
  simp only [Function.iterate_id, id] at hd
  have hj := (cell_det j).1 ⟨d, fun x => hd x trivial⟩
  subst hj
  exact hA2 ⟨id, fun x _ => by simp [cell]⟩

/-- **MM7, (M1) lies outside the class.** On the bare wire at `s = 1`, (M1) for the holder at `s`
holds for the moving cell and fails for the relabelled fixed holder. -/
theorem M1_not_relabelInvariant :
    M1 bareWire (orbitHolder bwPerm (cell 1) 1 1) Set.univ (fun x => x.1) (fun x => x.2) 1
        (fun x => x.1) ∧
      ¬ M1 (⇑bwPerm.symm ∘ bareWire) (cell 1 ∘ (⇑bwPerm)^[1]) Set.univ (fun x => x.1)
        (fun x => x.2) 1 (fun x => x.1) :=
  MM2_bw_not_M1

end MM7

end MeasMove
