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

section MM6General

open OIBridge.SecondOrderCircuit (leap)

variable {ι Q : Type} [Fintype ι] [DecidableEq ι] [AddCommGroup Q]

/-- The update as an element of the endomorphism monoid. -/
def leapEnd (F : (ι → Q) →+ (ι → Q)) : AddMonoid.End (ι → Q × Q) := leapHom F

omit [Fintype ι] [DecidableEq ι] in
theorem iter_eq_hom (F : (ι → Q) →+ (ι → Q)) (t : ℕ) :
    (leap ⇑F)^[t] = ⇑(leapEnd F ^ t) := by
  rw [AddMonoid.End.coe_pow]; rfl

/-- The region projection of a finite set of sites. -/
def regionOf (R : Finset ι) : (ι → Q × Q) → (R → Q × Q) := fun x j => x j

/-- **MM6, support characterization.** For any additive second-order update `leap F` on a finite
site set, with every state free, a region `R` holds the initial pair of site `i` at time `t` iff
every single-site impulse outside `R` leaves site `i`'s pair at `0` after `t` steps. -/
theorem region_holds_iff (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (i : ι) (t : ℕ) :
    HoldsRecord (leap ⇑F) (regionOf R) Set.univ t (fun x => x i) ↔
      ∀ m ∉ R, ∀ v : Q × Q, (leap ⇑F)^[t] (Pi.single m v) i = 0 := by
  rw [holdsRecord_iff_pairs]
  have h0 : (leap ⇑F)^[t] (0 : ι → Q × Q) = 0 := by rw [iter_eq_hom, map_zero]
  constructor
  · intro h m hm u
    set x : ι → Q × Q := fun k => ((leap ⇑F)^[t] (Pi.single m u) k).swap
    have hx : (leap ⇑F)^[t] x = fun k => Prod.swap ((Pi.single m u : ι → Q × Q) k) :=
      ObsFound.iterate_leap_swap (⇑F) t (Pi.single m u)
    have := h x trivial 0 trivial (by
      funext j
      simp only [regionOf, hx, h0, Pi.zero_apply]
      rw [Pi.single_eq_of_ne (fun hj => hm (by rw [← hj]; exact j.2))]; rfl)
    have hs : ((leap ⇑F)^[t] (Pi.single m u) i).swap = 0 := this
    rw [← Prod.swap_swap ((leap ⇑F)^[t] (Pi.single m u) i), hs]; rfl
  · intro h x _ y _ hxy
    set z := x - y
    have hz : (fun k => ((leap ⇑F)^[t] (fun m => ((leap ⇑F)^[t] z m).swap) k).swap) = z := by
      rw [ObsFound.iterate_leap_swap]; funext k; exact Prod.swap_swap _
    have he : ∀ m ∈ R, (leap ⇑F)^[t] z m = 0 := by
      intro m hm
      have := congrFun hxy ⟨m, hm⟩
      simp only [regionOf] at this
      rw [show z = x - y from rfl, iter_eq_hom, map_sub, Pi.sub_apply, ← iter_eq_hom, this,
        sub_self]
    set e : ι → Q × Q := fun m => ((leap ⇑F)^[t] z m).swap
    have hdec : e = ∑ m, Pi.single m (e m) := (Finset.univ_sum_single e).symm
    have hzero : (leap ⇑F)^[t] e i = 0 := by
      rw [hdec, iter_eq_hom, map_sum, Finset.sum_apply]
      refine Finset.sum_eq_zero fun m _ => ?_
      rw [← iter_eq_hom]
      by_cases hm : m ∈ R
      · have : e m = 0 := by simp only [e, he m hm]; rfl
        rw [this, Pi.single_zero, h0]; rfl
      · exact h m hm (e m)
    have : z i = 0 := by
      rw [← hz]; simp only; rw [hzero]; rfl
    have := congrArg (· + y i) this
    simpa [z] using this

/-- The support of the propagator to site `i` at time `t`. -/
def supp [Fintype Q] [DecidableEq Q] (F : (ι → Q) →+ (ι → Q)) (t : ℕ) (i : ι) : Finset ι :=
  Finset.univ.filter fun m => ∃ v : Q × Q, (leap ⇑F)^[t] (Pi.single m v) i ≠ 0

/-- **MM6, least region (sharp classification).** A region holds the initial pair of `i` at `t`
iff it contains the support; so the support is the unique least region, and the least region size
is its cardinality. -/
theorem least_region [Fintype Q] [DecidableEq Q] (F : (ι → Q) →+ (ι → Q)) (t : ℕ) (i : ι) :
    (∀ R : Finset ι, HoldsRecord (leap ⇑F) (regionOf R) Set.univ t (fun x => x i) ↔
      supp F t i ⊆ R) ∧
      HoldsRecord (leap ⇑F) (regionOf (supp F t i)) Set.univ t (fun x => x i) ∧
      ∀ R : Finset ι, HoldsRecord (leap ⇑F) (regionOf R) Set.univ t (fun x => x i) →
        (supp F t i).card ≤ R.card := by
  have key : ∀ R : Finset ι, HoldsRecord (leap ⇑F) (regionOf R) Set.univ t (fun x => x i) ↔
      supp F t i ⊆ R := by
    intro R
    rw [region_holds_iff]
    constructor
    · intro h m hm
      by_contra hR
      obtain ⟨v, hv⟩ := (Finset.mem_filter.1 hm).2
      exact hv (h m hR v)
    · intro h m hm v
      by_contra hv
      exact hm (h (Finset.mem_filter.2 ⟨Finset.mem_univ _, v, hv⟩))
  exact ⟨key, (key _).2 subset_rfl, fun R hR => Finset.card_le_card ((key R).1 hR)⟩

end MM6General


section MM6Ring

open OIBridge.SecondOrderCircuit (leap curOf prevOf)
open Polynomial (aeval)
open Polynomial.Chebyshev (S)

variable {L q : ℕ} [NeZero L]

/-- The number of `k < N` with `N - 1 - 2k ≡ d (mod L)`: the entry of `U_{N-1}(s + s⁻¹)` at
displacement `d`. -/
def cnt (L N : ℕ) (d : ZMod L) : ℕ :=
  ((Finset.range N).filter fun k : ℕ => ((((N : ℤ) - 1 - 2 * (k : ℤ)) : ℤ) : ZMod L) = d).card

omit [NeZero L] in
theorem entry_cnt (N : ℕ) (m j : Fin 1 → ZMod L) (a : ZMod q) :
    aeval (ringG L q) (S ℤ ((N : ℤ) - 1)) (Pi.single m a) j = (cnt L N (m 0 - j 0) : ZMod q) * a := by
  rcases N with _ | n
  · simp [cnt, Polynomial.Chebyshev.S_neg_one]
  · have e : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
    rw [e, ring_cheb_entry]
    have hc : ∀ k : ℕ, ((j + fun _ => (((n : ℤ) - 2 * (k : ℤ) : ℤ) : ZMod L)) = m) ↔
        ((((n + 1 : ℕ) : ℤ) - 1 - 2 * (k : ℤ) : ℤ) : ZMod L) = m 0 - j 0 := by
      intro k
      rw [e]
      constructor
      · intro h
        have := congrFun h 0
        simp only [Pi.add_apply] at this
        rw [← this]; ring
      · intro h
        funext z
        fin_cases z
        simp only [Pi.add_apply, Fin.zero_eta, Fin.isValue]
        rw [h]; ring
    simp_rw [hc]
    rw [cnt, Finset.sum_ite, Finset.sum_const, Finset.sum_const_zero, add_zero, nsmul_eq_mul]

theorem ring_coe (L q : ℕ) : ⇑(waveHom 1 L q 1) = ⇑(ringG L q) := waveHom_one_eq L q

omit [NeZero L] in
/-- The block of the propagator from site `m` to site `j` after `t ≥ 1` steps vanishes iff the
three entries `U_t`, `U_{t-1}`, `U_{t-2}` at the displacement vanish. -/
theorem block_zero_iff (t : ℕ) (ht : 1 ≤ t) (m j : Fin 1 → ZMod L) :
    (∀ v : ZMod q × ZMod q, (ringφ L q)^[t] (Pi.single m v) j = 0) ↔
      ((cnt L (t + 1) (m 0 - j 0) : ZMod q) = 0 ∧ (cnt L t (m 0 - j 0) : ZMod q) = 0 ∧
        (cnt L (t - 1) (m 0 - j 0) : ZMod q) = 0) := by
  have key : ∀ v : ZMod q × ZMod q, (ringφ L q)^[t] (Pi.single m v) j =
      ((cnt L t (m 0 - j 0) : ZMod q) * v.2 - (cnt L (t - 1) (m 0 - j 0) : ZMod q) * v.1,
        (cnt L (t + 1) (m 0 - j 0) : ZMod q) * v.2 - (cnt L t (m 0 - j 0) : ZMod q) * v.1) := by
    intro v
    simp only [ringφ]
    rw [ring_coe, leap_cheb, curOf_single, prevOf_single]
    have e1 : ((t : ℕ) : ℤ) - 2 = (((t - 1 : ℕ) : ℕ) : ℤ) - 1 := by push_cast [Nat.cast_sub ht]; ring
    have e2 : ((t : ℕ) : ℤ) = (((t + 1 : ℕ) : ℕ) : ℤ) - 1 := by push_cast; ring
    rw [e1]; simp only [entry_cnt]; rw [e2]; simp only [entry_cnt]
  simp only [key]
  constructor
  · intro h
    have h1 := h (0, 1)
    have h2 := h (1, 0)
    simp only [mul_one, mul_zero, sub_zero, zero_sub, Prod.mk_eq_zero, neg_eq_zero] at h1 h2
    exact ⟨h1.2, h1.1, h2.1⟩
  · rintro ⟨h1, h2, h3⟩ v
    rw [h1, h2, h3]; simp

omit [NeZero L] in
theorem mem_cnt (N : ℕ) (z : ℤ) (k : ℕ) :
    k ∈ (Finset.range N).filter (fun k : ℕ => ((((N : ℤ) - 1 - 2 * (k : ℤ)) : ℤ) : ZMod L) = (z : ZMod L)) ↔
      k < N ∧ (L : ℤ) ∣ z - ((N : ℤ) - 1 - 2 * (k : ℤ)) := by
  rw [Finset.mem_filter, Finset.mem_range, ZMod.intCast_eq_intCast_iff_dvd_sub]

omit [NeZero L] in
/-- No wrap-around: for `N ≤ L/2` and `|z| ≤ N - 1` of the parity of `N - 1`, exactly one `k`
contributes. -/
theorem cnt_eq_one (H N : ℕ) (hLH : L = H + H) (hNH : N ≤ H) (z : ℤ)
    (hz : |z| ≤ (N : ℤ) - 1) (hpar : Even ((N : ℤ) - 1 - z)) : cnt L N (z : ZMod L) = 1 := by
  obtain ⟨y, hy⟩ := hpar
  rw [abs_le] at hz
  have hy0 : 0 ≤ y := by omega
  rw [cnt, Finset.card_eq_one]
  refine ⟨y.toNat, Finset.ext fun k => ?_⟩
  rw [mem_cnt, Finset.mem_singleton]
  constructor
  · rintro ⟨hk, hd⟩
    have hX : z - ((N : ℤ) - 1 - 2 * (k : ℤ)) = 0 := by
      refine Int.eq_zero_of_abs_lt_dvd hd ?_
      rw [abs_lt]; constructor <;> push_cast [hLH] <;> omega
    omega
  · rintro rfl
    refine ⟨by omega, ⟨0, by rw [Int.toNat_of_nonneg hy0]; omega⟩⟩

omit [NeZero L] in
theorem cnt_ne_zero (N : ℕ) (d : ZMod L) (h : cnt L N d ≠ 0) :
    ∃ k : ℕ, k < N ∧ d = ((((N : ℤ) - 1 - 2 * (k : ℤ)) : ℤ) : ZMod L) := by
  obtain ⟨k, hk⟩ := Finset.card_ne_zero.1 h
  rw [Finset.mem_filter, Finset.mem_range] at hk
  exact ⟨k, hk.1, hk.2.symm⟩

/-- The light-cone set `{z mod L : |z| ≤ τ}`. -/
noncomputable def cone (L τ : ℕ) : Finset (ZMod L) := (Finset.Icc (-(τ : ℤ)) τ).image fun z : ℤ => (z : ZMod L)

/-- A nonzero block at `τ` from displacement `d`. -/
def blockNZ (L q t : ℕ) (d : ZMod L) : Prop :=
  (cnt L (t + 1) d : ZMod q) ≠ 0 ∨ (cnt L t d : ZMod q) ≠ 0 ∨ (cnt L (t - 1) d : ZMod q) ≠ 0

omit [NeZero L] in
/-- **Regime 1.** For `1 ≤ τ < L/2` the nonzero blocks are exactly the light cone. -/
theorem blockNZ_cone (H τ : ℕ) (hLH : L = H + H) (hq1 : 1 < q) (hτ1 : 1 ≤ τ) (hτH : τ + 1 ≤ H)
    (d : ZMod L) : blockNZ L q τ d ↔ d ∈ cone L τ := by
  have : Fact (1 < q) := ⟨hq1⟩
  constructor
  · intro h
    have hex : ∃ N, N ≤ τ + 1 ∧ cnt L N d ≠ 0 := by
      rcases h with h | h | h
      · exact ⟨τ + 1, le_rfl, fun h' => h (by rw [h']; simp)⟩
      · exact ⟨τ, by omega, fun h' => h (by rw [h']; simp)⟩
      · exact ⟨τ - 1, by omega, fun h' => h (by rw [h']; simp)⟩
    obtain ⟨N, hN, hc⟩ := hex
    obtain ⟨k, hk, rfl⟩ := cnt_ne_zero N d hc
    exact Finset.mem_image.2 ⟨_, Finset.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩
  · intro h
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 h
    rw [Finset.mem_Icc] at hz
    by_cases hp : Even ((τ : ℤ) - z)
    · left
      rw [cnt_eq_one H (τ + 1) hLH hτH z (by rw [abs_le]; push_cast; omega)
        (by push_cast; simpa using hp)]
      simp
    · right; left
      have hp' : Even (((τ : ℕ) : ℤ) - 1 - z) := by
        rw [Int.not_even_iff_odd] at hp
        obtain ⟨r, hr⟩ := hp
        exact ⟨r, by omega⟩
      have hz' : |z| ≤ (τ : ℤ) - 1 := by
        rw [abs_le]
        rw [Int.not_even_iff_odd] at hp
        obtain ⟨r, hr⟩ := hp
        constructor <;> omega
      rw [cnt_eq_one H τ hLH (by omega) z hz' hp']
      simp

omit [NeZero L] in
theorem card_cone (τ : ℕ) (hτ : 2 * τ < L) : (cone L τ).card = 2 * τ + 1 := by
  rw [cone, Finset.card_image_of_injOn, Int.card_Icc]
  · omega
  · intro a ha b hb hab
    simp only [Finset.coe_Icc, Set.mem_Icc] at ha hb
    have hd := (ZMod.intCast_eq_intCast_iff_dvd_sub a b L).1 hab
    have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
    omega

/-- **Middle regime, one entry.** For `L/2 ≤ N` and `N + L/2 ≤ qL/2`, and `d` of the parity of
`N - 1`, the entry count lies in `[1, q - 1]`, so it is nonzero mod `q`. -/
theorem cnt_mid (H N : ℕ) (hLH : L = H + H) (hHN : H ≤ N) (hNq : N + H ≤ q * H) (d : ZMod L)
    (hpar : Even ((N : ℤ) - 1 - (d.val : ℤ))) : (cnt L N d : ZMod q) ≠ 0 := by
  have hH : 0 < H := by have := NeZero.ne L; omega
  have hd : d = (((d.val : ℤ)) : ZMod L) := by simp
  set z : ℤ := (d.val : ℤ)
  obtain ⟨y, hy⟩ := hpar
  have hlow : 1 ≤ cnt L N d := by
    rw [hd, cnt, Nat.one_le_iff_ne_zero, Finset.card_ne_zero]
    have h0 : 0 ≤ y % (H : ℤ) := Int.emod_nonneg _ (by omega)
    have h1 : y % (H : ℤ) < H := Int.emod_lt_of_pos _ (by omega)
    refine ⟨(y % (H : ℤ)).toNat, (mem_cnt N z _).2 ⟨by omega, ⟨-(y / (H : ℤ)), ?_⟩⟩⟩
    rw [Int.toNat_of_nonneg h0, Int.emod_def]
    push_cast [hLH]
    linarith
  have hup : cnt L N d ≤ (N - 1) / H + 1 := by
    rw [cnt, ← Finset.card_range ((N - 1) / H + 1)]
    refine Finset.card_le_card_of_injOn (fun k => k / H) (fun k hk => ?_) (fun k hk k' hk' hkk => ?_)
    · rw [Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at hk
      rw [Finset.mem_coe, Finset.mem_range, Nat.lt_succ_iff]
      exact Nat.div_le_div_right (by omega)
    · rw [Finset.mem_coe, hd, mem_cnt] at hk hk'
      have hdiv : (L : ℤ) ∣ 2 * ((k : ℤ) - k') := by
        have := dvd_sub hk.2 hk'.2
        rw [show z - ((N : ℤ) - 1 - 2 * (k : ℤ)) - (z - ((N : ℤ) - 1 - 2 * (k' : ℤ))) =
          2 * ((k : ℤ) - k') by ring] at this
        exact this
      have hdivH : (H : ℤ) ∣ (k : ℤ) - k' := by
        rw [hLH, Nat.cast_add, ← two_mul] at hdiv
        exact (mul_dvd_mul_iff_left (by norm_num : (2 : ℤ) ≠ 0)).1 hdiv
      have hk1 := Nat.div_add_mod k H
      have hk2 := Nat.div_add_mod k' H
      have hr1 := Nat.mod_lt k hH
      have hr2 := Nat.mod_lt k' hH
      simp only at hkk
      have habs : |(k : ℤ) - k'| < H := by
        rw [abs_lt]
        have e1 : (k : ℤ) = H * (k / H : ℕ) + (k % H : ℕ) := by exact_mod_cast hk1.symm
        have e2 : (k' : ℤ) = H * (k' / H : ℕ) + (k' % H : ℕ) := by exact_mod_cast hk2.symm
        rw [hkk] at e1
        have r1 : ((k % H : ℕ) : ℤ) < H := by exact_mod_cast hr1
        have r2 : ((k' % H : ℕ) : ℤ) < H := by exact_mod_cast hr2
        have r3 : (0 : ℤ) ≤ ((k % H : ℕ) : ℤ) := by positivity
        have r4 : (0 : ℤ) ≤ ((k' % H : ℕ) : ℤ) := by positivity
        constructor <;> linarith
      have := Int.eq_zero_of_abs_lt_dvd hdivH habs
      omega
  have hqH : (N - 1) / H + 1 < q := by
    have : (N - 1) / H < q - 1 := by
      rw [Nat.div_lt_iff_lt_mul hH, Nat.sub_one_mul]
      omega
    omega
  intro h0
  rw [ZMod.natCast_eq_zero_iff] at h0
  have := Nat.le_of_dvd (by omega) h0
  omega

instance (L q t : ℕ) : DecidablePred (blockNZ L q t) := fun d => by
  unfold blockNZ; infer_instance

omit [NeZero L] in
theorem card_translate (A B : Finset (Fin 1 → ZMod L)) (c : Fin 1 → ZMod L)
    (h : ∀ m, m ∈ A ↔ m - c ∈ B) : A.card = B.card :=
  Finset.card_nbij' (fun m => m - c) (fun m => m + c) (fun m hm => (h m).1 hm)
    (fun m hm => (h _).2 (by simpa using hm)) (fun m _ => by simp) (fun m _ => by simp)

theorem card_filter_disp (P : ZMod L → Prop) [DecidablePred P] (c : ZMod L) :
    (Finset.univ.filter fun m : Fin 1 → ZMod L => P (m 0 - c)).card =
      (Finset.univ.filter P).card :=
  Finset.card_nbij' (fun m => m 0 - c) (fun d => fun _ => d + c)
    (fun m hm => by simpa using hm) (fun d hd => by simpa using hd)
    (fun m _ => by funext z; fin_cases z; simp) (fun d _ => by simp)

/-- The support of the ring propagator after `t ≥ 1` steps is the set of sites whose displacement
gives a nonzero block. -/
theorem supp_char [NeZero q] (t : ℕ) (ht : 1 ≤ t) (j : Fin 1 → ZMod L) :
    supp (waveHom 1 L q 1) t j = Finset.univ.filter fun m => blockNZ L q t (m 0 - j 0) := by
  ext m
  simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and]
  have := block_zero_iff (q := q) t ht m j
  simp only [ringφ] at this
  unfold blockNZ
  constructor
  · rintro ⟨v, hv⟩
    by_contra hc
    push Not at hc
    exact hv (this.2 hc v)
  · intro h
    by_contra hc
    push Not at hc
    have := this.1 hc
    tauto

theorem card_univ_sites : (Finset.univ : Finset (Fin 1 → ZMod L)).card = L := by
  simp [Finset.card_univ, ZMod.card]

/-- The half-turn read backwards: `τ` steps forward equal `τ'` steps backward followed by the
half-ring translation, when `τ + τ' = qL/2`. -/
theorem half_turn_back (hL : Even L) (hq : Odd q) (τ τ' : ℕ) (h : τ + τ' = q * L / 2)
    (z : (Fin 1 → ZMod L) → ZMod q × ZMod q) (j : Fin 1 → ZMod L) :
    (ringφ L q)^[τ] z j = ((ringφ L q)^[τ'] (fun k => (z k).swap) (j + half L)).swap := by
  set y : (Fin 1 → ZMod L) → ZMod q × ZMod q :=
    fun k => ((ringφ L q)^[τ'] (fun k => (z k).swap) k).swap
  have hy : (ringφ L q)^[τ'] y = z := by
    have := ObsFound.iterate_leap_swap (⇑(waveHom 1 L q 1)) τ' (fun k => (z k).swap)
    rw [this]; funext k; exact Prod.swap_swap _
  have := ring_half_turn L q hL hq y j
  rw [← h, Function.iterate_add_apply] at this
  change (ringφ L q)^[τ] ((ringφ L q)^[τ'] y) j = _ at this
  rw [hy] at this
  rw [this]; rfl

omit [NeZero L] in
theorem swap_single (m : Fin 1 → ZMod L) (v : ZMod q × ZMod q) :
    (fun k => ((Pi.single m v : (Fin 1 → ZMod L) → ZMod q × ZMod q) k).swap) = Pi.single m v.swap := by
  funext k; by_cases hk : k = m
  · subst hk; simp
  · simp [Pi.single_eq_of_ne hk]

theorem supp_back [NeZero q] (hL : Even L) (hq : Odd q) (τ τ' : ℕ) (h : τ + τ' = q * L / 2)
    (j : Fin 1 → ZMod L) : supp (waveHom 1 L q 1) τ j = supp (waveHom 1 L q 1) τ' (j + half L) := by
  ext m
  simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and]
  have key : ∀ v : ZMod q × ZMod q, (ringφ L q)^[τ] (Pi.single m v) j =
      ((ringφ L q)^[τ'] (Pi.single m v.swap) (j + half L)).swap := by
    intro v; rw [half_turn_back hL hq τ τ' h, swap_single]
  simp only [ringφ] at key
  constructor
  · rintro ⟨v, hv⟩
    refine ⟨v.swap, fun h0 => hv ?_⟩
    rw [key, h0]; rfl
  · rintro ⟨v, hv⟩
    refine ⟨v.swap, fun h0 => hv ?_⟩
    rw [key, Prod.swap_swap] at h0
    rw [← Prod.swap_swap ((leap ⇑(waveHom 1 L q 1))^[τ'] (Pi.single m v) (j + half L)), h0]; rfl

/-- The shift by `a` half-turns. -/
def shiftBy (L a : ℕ) : Fin 1 → ZMod L := fun _ => ((a * (L / 2) : ℕ) : ZMod L)

theorem iter_half_turns (hL : Even L) (hq : Odd q) (a : ℕ)
    (z : (Fin 1 → ZMod L) → ZMod q × ZMod q) :
    (ringφ L q)^[q * L / 2 * a] z = fun i => z (i + shiftBy L a) := by
  induction a generalizing z with
  | zero =>
    have h0 : shiftBy L 0 = 0 := by funext k; simp [shiftBy]
    funext i; rw [h0, add_zero]; rfl
  | succ a ih =>
    rw [Nat.mul_succ, Function.iterate_add_apply, ih]
    funext i
    rw [ring_half_turn L q hL hq z]
    congr 1
    funext k
    simp only [shiftBy, Pi.add_apply]
    push_cast; ring

theorem supp_period [NeZero q] (hL : Even L) (hq : Odd q) (t : ℕ) (j : Fin 1 → ZMod L) :
    (supp (waveHom 1 L q 1) t j).card =
      (supp (waveHom 1 L q 1) (t % (q * L / 2)) j).card := by
  set P := q * L / 2
  refine card_translate _ _ (shiftBy L (t / P)) fun m => ?_
  simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and]
  have e : t = t % P + P * (t / P) := (Nat.mod_add_div t P).symm
  have key : ∀ v : ZMod q × ZMod q, (ringφ L q)^[t] (Pi.single m v) j =
      (ringφ L q)^[t % P] (Pi.single (m - shiftBy L (t / P)) v) j := by
    intro v
    have hs : (fun i => (Pi.single m v : (Fin 1 → ZMod L) → ZMod q × ZMod q) (i + shiftBy L (t / P))) =
        Pi.single (m - shiftBy L (t / P)) v := by
      funext i
      by_cases hi : i = m - shiftBy L (t / P)
      · subst hi; simp
      · rw [Pi.single_eq_of_ne hi, Pi.single_eq_of_ne (fun h => hi (by rw [← h]; simp))]
    conv_lhs => rw [e, Function.iterate_add_apply, iter_half_turns hL hq, hs]
  simp only [ringφ] at key
  simp only [key]

theorem supp_zero [NeZero q] (hq1 : 1 < q) (j : Fin 1 → ZMod L) :
    supp (waveHom 1 L q 1) 0 j = {j} := by
  have : Fact (1 < q) := ⟨hq1⟩
  ext m
  simp only [supp, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
  simp only [Function.iterate_zero, id_eq]
  constructor
  · rintro ⟨v, hv⟩
    by_contra hm
    exact hv (by rw [Pi.single_eq_of_ne (Ne.symm hm)])
  · rintro rfl
    exact ⟨(1, 0), by simp⟩

/-- **MM6 (ring holder size).** On `leap (waveHom 1 L q 1)` with `L` even, `q` odd and `q > 1`,
every state free, the least region holding a site's initial pair at time `t` has size
`min(2τ + 1, 2(qL/2 - τ) + 1, L)` with `τ = t mod qL/2`; it is the support of the propagator
(`least_region`): the light-cone interval of radius `τ` about the site, all sites, or the interval
of radius `qL/2 - τ` about the antipodal site. -/
theorem MM6_ring [NeZero q] (hL : Even L) (hq : Odd q) (hq1 : 1 < q) (t : ℕ)
    (j : Fin 1 → ZMod L) :
    (supp (waveHom 1 L q 1) t j).card =
      min (min (2 * (t % (q * L / 2)) + 1) (2 * (q * L / 2 - t % (q * L / 2)) + 1)) L := by
  obtain ⟨H, hLH⟩ := id hL
  have hH : 0 < H := by have := NeZero.ne L; omega
  have hP : q * L / 2 = q * H := by
    rw [hLH, show q * (H + H) = 2 * (q * H) by ring, Nat.mul_div_cancel_left _ two_pos]
  have hq3 : 3 ≤ q := by obtain ⟨r, hr⟩ := hq; omega
  have hP3 : 3 * H ≤ q * H := Nat.mul_le_mul_right H hq3
  rw [supp_period hL hq, hP]
  have hτP : t % (q * H) < q * H := Nat.mod_lt _ (by omega)
  set τ := t % (q * H)
  rcases Nat.eq_zero_or_pos τ with h0 | h0
  · rw [h0, supp_zero hq1, Finset.card_singleton]; omega
  by_cases h1 : τ + 1 ≤ H
  · rw [supp_char τ h0, card_filter_disp,
      show (Finset.univ.filter (blockNZ L q τ)) = cone L τ from
        Finset.ext fun d => by rw [Finset.mem_filter]; simp [blockNZ_cone H τ hLH hq1 h0 h1 d],
      card_cone τ (by omega)]
    omega
  by_cases h2 : τ + H ≤ q * H
  · have hall : supp (waveHom 1 L q 1) τ j = Finset.univ := by
      rw [supp_char τ h0]
      refine Finset.filter_true_of_mem fun m _ => ?_
      set d := m 0 - j 0
      by_cases hp : Even ((τ : ℤ) - (d.val : ℤ))
      · by_cases h3 : τ + 1 + H ≤ q * H
        · exact Or.inl (cnt_mid H (τ + 1) hLH (by omega) h3 d (by push_cast; simpa using hp))
        · right; right
          refine cnt_mid H (τ - 1) hLH (by omega) (by omega) d ?_
          obtain ⟨r, hr⟩ := hp
          exact ⟨r - 1, by push_cast [Nat.cast_sub (by omega : 1 ≤ τ)]; omega⟩
      · right; left
        refine cnt_mid H τ hLH (by omega) h2 d ?_
        rw [Int.not_even_iff_odd] at hp
        obtain ⟨r, hr⟩ := hp
        exact ⟨r, by omega⟩
    rw [hall, card_univ_sites]
    omega
  · set τ' := q * H - τ
    rw [supp_back hL hq τ τ' (by rw [hP]; omega), supp_char τ' (by omega), card_filter_disp,
      show (Finset.univ.filter (blockNZ L q τ')) = cone L τ' from
        Finset.ext fun d => by
          rw [Finset.mem_filter]; simp [blockNZ_cone H τ' hLH hq1 (by omega) (by omega) d],
      card_cone τ' (by omega)]
    omega

/-- **MM6 with `least_region`.** The least size of a region holding site `j`'s initial pair at `t`
is `min(2τ + 1, 2(qL/2 - τ) + 1, L)`, `τ = t mod qL/2`: some region of that size holds it, and
every region holding it is at least that large. -/
theorem MM6_least [NeZero q] (hL : Even L) (hq : Odd q) (hq1 : 1 < q) (t : ℕ)
    (j : Fin 1 → ZMod L) :
    (∃ R : Finset (Fin 1 → ZMod L),
        R.card = min (min (2 * (t % (q * L / 2)) + 1) (2 * (q * L / 2 - t % (q * L / 2)) + 1)) L ∧
          HoldsRecord (ringφ L q) (regionOf R) Set.univ t (fun x => x j)) ∧
      ∀ R : Finset (Fin 1 → ZMod L), HoldsRecord (ringφ L q) (regionOf R) Set.univ t (fun x => x j) →
        min (min (2 * (t % (q * L / 2)) + 1) (2 * (q * L / 2 - t % (q * L / 2)) + 1)) L ≤ R.card := by
  obtain ⟨-, hs, hmin⟩ := least_region (waveHom 1 L q 1) t j
  rw [MM6_ring hL hq hq1 t j] at hmin
  exact ⟨⟨_, MM6_ring hL hq hq1 t j, hs⟩, hmin⟩

/-- **MM6, no bounded moving holder.** Between `L/2` and `qL/2 - L/2` steps (mod `qL/2`) only the
whole ring holds a site's initial pair. -/
theorem MM6_whole_ring [NeZero q] (hL : Even L) (hq : Odd q) (hq1 : 1 < q) (t : ℕ)
    (h1 : L / 2 ≤ t % (q * L / 2)) (h2 : t % (q * L / 2) + L / 2 ≤ q * L / 2)
    (j : Fin 1 → ZMod L) (R : Finset (Fin 1 → ZMod L))
    (hR : HoldsRecord (ringφ L q) (regionOf R) Set.univ t (fun x => x j)) :
    R = Finset.univ := by
  have hle := (MM6_least hL hq hq1 t j).2 R hR
  have hcard : R.card ≤ L := by
    have := Finset.card_le_univ R
    simpa [ZMod.card] using this
  obtain ⟨H, hLH⟩ := id hL
  have : R.card = (Finset.univ : Finset (Fin 1 → ZMod L)).card := by
    rw [card_univ_sites]; omega
  exact Finset.eq_univ_of_card R (by rw [this, Finset.card_univ])

/-- **MM6 at `L = 4`, `q = 3`**, as an instance of `MM6_ring`. -/
theorem MM6_L4_q3 (t : ℕ) :
    (supp (waveHom 1 4 3 1) t (fun _ => 0)).card =
      min (min (2 * (t % 6) + 1) (2 * (6 - t % 6) + 1)) 4 :=
  MM6_ring (by decide) (by decide) (by norm_num) t _

end MM6Ring

end MeasMove

#print axioms MeasMove.MM1_joint
#print axioms MeasMove.MM1_const
#print axioms MeasMove.commute_symm
#print axioms MeasMove.orbit_relabel
#print axioms MeasMove.MM2_relabel
#print axioms MeasMove.relabel_self_not_M1
#print axioms MeasMove.MM3_orbit
#print axioms MeasMove.hop_access
#print axioms MeasMove.D2_of_hop
#print axioms MeasMove.MM5_D2_D0
#print axioms MeasMove.cell_bw
#print axioms MeasMove.cell_bwInv
#print axioms MeasMove.cell_iter
#print axioms MeasMove.cell_iter_zero
#print axioms MeasMove.cell_invIter
#print axioms MeasMove.cell_det
#print axioms MeasMove.bw_D0
#print axioms MeasMove.bw_orbit
#print axioms MeasMove.bw_D1
#print axioms MeasMove.bw_D2
#print axioms MeasMove.MM1_joint_not_M1
#print axioms MeasMove.MM2_bw_not_M1
#print axioms MeasMove.dl0_iter
#print axioms MeasMove.dlT_iter_fst
#print axioms MeasMove.dlT_iter_snd
#print axioms MeasMove.dl0_D0
#print axioms MeasMove.dlT_D0
#print axioms MeasMove.dl0_symm_iter
#print axioms MeasMove.dl0_D1
#print axioms MeasMove.tap_not_dl0
#print axioms MeasMove.control_dl0
#print axioms MeasMove.cell_three_sub
#print axioms MeasMove.three_sub_eq_zero
#print axioms MeasMove.dlT_tap_holds
#print axioms MeasMove.dlT_tap_completion
#print axioms MeasMove.control_dlT
#print axioms MeasMove.isoLatch_iter
#print axioms MeasMove.control_iso_latch
#print axioms MeasMove.control_wire_latch_D2
#print axioms MeasMove.control_plate_D2
#print axioms MeasMove.control_clock_add_D2
#print axioms MeasMove.control_precorrelated_T2
#print axioms MeasMove.copyPair_iter_r
#print axioms MeasMove.control_screening
#print axioms MeasMove.M2T_relabelInvariant
#print axioms MeasMove.MM7_no_go
#print axioms MeasMove.D2_congr
#print axioms MeasMove.D2_not_relabelInvariant
#print axioms MeasMove.M1_not_relabelInvariant
#print axioms MeasMove.iter_eq_hom
#print axioms MeasMove.region_holds_iff
#print axioms MeasMove.least_region
#print axioms MeasMove.entry_cnt
#print axioms MeasMove.ring_coe
#print axioms MeasMove.block_zero_iff
#print axioms MeasMove.mem_cnt
#print axioms MeasMove.cnt_eq_one
#print axioms MeasMove.cnt_ne_zero
#print axioms MeasMove.blockNZ_cone
#print axioms MeasMove.card_cone
#print axioms MeasMove.cnt_mid
#print axioms MeasMove.card_translate
#print axioms MeasMove.card_filter_disp
#print axioms MeasMove.supp_char
#print axioms MeasMove.card_univ_sites
#print axioms MeasMove.half_turn_back
#print axioms MeasMove.swap_single
#print axioms MeasMove.supp_back
#print axioms MeasMove.iter_half_turns
#print axioms MeasMove.supp_period
#print axioms MeasMove.supp_zero
#print axioms MeasMove.MM6_ring
#print axioms MeasMove.MM6_least
#print axioms MeasMove.MM6_whole_ring
#print axioms MeasMove.MM6_L4_q3
