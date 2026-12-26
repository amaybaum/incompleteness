import JointLaw

/- Positive-quadrant polarity with fixed common units and Euclidean
   pairing. The feasible relation may omit preparation-reader pairs. -/
namespace Polar
open Lean.Grind BinaryRows JointLaw

structure Point (R : Type) where
  x : R
  y : R

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def Positive (p : Point R) : Prop := 0 ≤ p.x ∧ 0 ≤ p.y
def Square (p : Point R) : Prop := Positive p ∧ p.x ≤ 1 ∧ p.y ≤ 1
def dot (p m : Point R) : R := p.x*m.x+p.y*m.y
def Disk (p : Point R) : Prop := Positive p ∧ dot p p ≤ 1
def dual (M : Point R → Prop) (p : Point R) : Prop := Positive p ∧ ∀ m, M m → dot p m ≤ 1
def distSq (p m : Point R) : R := (p.x-m.x)^2 + (p.y-m.y)^2

/-- Each feasible pair comes with its own hidden joint trial. Neither a
    single underlying mechanism nor universality across sources follows. -/
def Calibrated (q : R) (F : Point R → Point R → Prop) : Prop :=
  ∀ p m, F p m → ∃ k : Bool → Bool → Law R,
    ObservedHidden k ∧ (table q k).A.left = p.x*m.x ∧ (table q k).B.right = p.y*m.y

def Sound (F : Point R → Point R → Prop) : Prop := ∀ p m, F p m → dot p m ≤ 1

theorem sound_of_trials {q : R} (hq : 4*q = 1) {F : Point R → Point R → Prop}
    (h : Calibrated q F) : Sound F := by
  intro p m f
  obtain ⟨k,ho,hx,hy⟩ := h p m f
  have e := calibrated q hq k ho hx hy
  unfold dot
  grind

/-- A certificate in the downward convex hull. Both endpoint trials
    must exist on this preparation. The mixture need not be executable. -/
def Covered (F : Point R → Point R → Prop) (p z : Point R) : Prop :=
  ∃ m n t, F p m ∧ F p n ∧ 0 ≤ t ∧ t ≤ 1 ∧
    z.x ≤ t*m.x+(1-t)*n.x ∧ z.y ≤ t*m.y+(1-t)*n.y

theorem cover_bound {F : Point R → Point R → Prop} (h : Sound F)
    {p z : Point R} (hp : Positive p) (hc : Covered F p z) : dot p z ≤ 1 := by
  obtain ⟨m,n,t,hm,hn,ht,ht',hx,hy⟩ := hc
  have m₁ := h p m hm
  have n₁ := h p n hn
  have e := OrderedRing.mul_nonneg ht (show 0 ≤ 1-dot p m by grind)
  have f := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1-dot p n by grind)
  have x := OrderedRing.mul_nonneg hp.1 (show 0 ≤ t*m.x+(1-t)*n.x-z.x by grind)
  have y := OrderedRing.mul_nonneg hp.2 (show 0 ≤ t*m.y+(1-t)*n.y-z.y by grind)
  unfold dot at e f ⊢
  grind

omit [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem full_coverage {F : Point R → Point R → Prop} {P M : Point R → Prop} (h : Sound F)
    (hp : ∀ p, P p → Positive p) (hf : ∀ p m, P p → M m → F p m) :
    ∀ p, P p → dual M p :=
  fun p a => ⟨hp p a, fun m b => h p m (hf p m a b)⟩

theorem partial_coverage {F : Point R → Point R → Prop} {P M : Point R → Prop}
    (h : Sound F) (hp : ∀ p, P p → Positive p)
    (hc : ∀ p m, P p → M m → Covered F p m) : ∀ p, P p → dual M p :=
  fun p a => ⟨hp p a, fun m b => cover_bound h (hp p a) (hc p m a b)⟩

theorem diagonal_coverage {F : Point R → Point R → Prop} {P : Point R → Prop}
    (h : Sound F) (hp : ∀ p, P p → Positive p) (hc : ∀ p, P p → Covered F p p) :
    ∀ p, P p → Disk p :=
  fun p a => ⟨hp p a,cover_bound h (hp p a) (hc p a)⟩

theorem disk_dot {p m : Point R} (hp : Disk p) (hm : Disk m) : dot p m ≤ 1 := by
  have h := OrderedRing.sq_nonneg (a := p.x-m.x)
  have j := OrderedRing.sq_nonneg (a := p.y-m.y)
  unfold Disk dot at *
  grind

theorem disk_in_square {p : Point R} (hp : Disk p) : Square p := by
  refine ⟨hp.1,?_⟩
  have x := OrderedRing.sq_nonneg (a := p.x)
  have y := OrderedRing.sq_nonneg (a := p.y)
  have x' := OrderedRing.sq_nonneg (a := p.x-1)
  have y' := OrderedRing.sq_nonneg (a := p.y-1)
  unfold Disk dot at hp
  grind


theorem exact_self_polar {P M : Point R → Prop} (r : P = M) (c : P = dual M) : P = Disk := by
  subst M
  have b : ∀ p, P p → Disk p := by
    intro p hp
    have d : dual P p := c ▸ hp
    exact ⟨d.1,d.2 p hp⟩
  funext p
  apply propext
  refine ⟨b p, ?_⟩
  intro h
  rw [c]
  exact ⟨h.1, fun m hm => disk_dot h (b m hm)⟩

theorem one_sided {F : Point R → Point R → Prop} {P M : Point R → Prop}
    (h : Sound F) (hp : ∀ p, P p → Positive p) (hc : ∀ p, P p → Covered F p p)
    (incl : ∀ m, M m → P m) (complete : ∀ p, dual M p → P p) : P = Disk := by
  have b := diagonal_coverage h hp hc
  funext p
  apply propext
  exact ⟨b p, fun l => complete p ⟨l.1,fun m hm => disk_dot l (b m (incl m hm))⟩⟩

theorem reciprocal_trial {q : R} (hq : 4*q = 1) {p : Point R} (k : Bool → Bool → Law R)
    (h : ObservedHidden k) (hx : (table q k).A.left = p.x*p.x)
    (hy : (table q k).B.right = p.y*p.y) :
    dot p p + 4 * doubleError q k = 1 ∧ (dot p p = 1 ↔ doubleError q k = 0) := by
  have e := calibrated q hq k h hx hy
  unfold dot
  grind

theorem near_contact {p m : Point R} {e δ : R} (hp : Disk p) (hm : Disk m)
    (h : 1 ≤ dot p m + 4*e + δ) :
    distSq p m + (1-dot p p) + (1-dot m m) ≤ 8*e + 2*δ ∧ distSq p m ≤ 8*e + 2*δ := by
  unfold Disk dot distSq at *
  grind

theorem contact {p m : Point R} (hp : Disk p) (hm : Disk m)
    (h : dot p m = 1) : p = m ∧ dot p p = 1 := by
  have c := near_contact (e := 0) (δ := 0) hp hm (by grind)
  have x := OrderedRing.sq_nonneg (a := p.x-m.x)
  have y := OrderedRing.sq_nonneg (a := p.y-m.y)
  unfold distSq at c
  have eq (a b : R) (he : (a-b)^2 ≤ 0) : a = b := by
    by_cases h₁ : 0 < a-b
    · have g := OrderedRing.mul_pos h₁ h₁
      grind
    by_cases h₂ : 0 < b-a
    · have g := OrderedRing.mul_pos h₂ h₂
      grind
    grind
  have ex := eq p.x m.x (by grind)
  have ey := eq p.y m.y (by grind)
  cases p
  cases m
  grind


/-- Over an ordered field the point 2p/(1+p·p) separates an exterior
    point from the disk. This needs no square roots or limiting argument. -/
theorem disk_dual {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F]
    [Std.IsLinearOrder F] [OrderedRing F] : dual (Disk (R := F)) = Disk := by
  funext p
  apply propext
  constructor
  · intro h
    by_cases a : dot p p ≤ 1
    · exact ⟨h.1,a⟩
    let r := dot p p
    have e : 1 < r := by unfold r; grind
    let t := 2*(1+r)⁻¹
    have he : t*(1+r) = 2 := by
      have z := Field.inv_mul_cancel (show 1+r ≠ 0 by grind)
      unfold t
      grind
    have ht : 0 < t := by
      by_cases g : 0 < t
      · exact g
      have j := OrderedRing.mul_nonneg (show 0 ≤ -t by grind) (show 0 ≤ 1+r by grind)
      grind
    let m : Point F := ⟨t*p.x,t*p.y⟩
    have eq₁ : dot m m = t*t*r := by unfold m r dot; grind
    have eq₂ : dot p m = t*r := by unfold m r dot; grind
    have u : t*(t*(1+r)) = t*2 := by rw [he]
    have d : Disk m := by
      have z := OrderedRing.sq_nonneg (a := 1-t)
      have ht' : 0 ≤ t := by grind
      exact ⟨⟨OrderedRing.mul_nonneg ht' h.1.1, OrderedRing.mul_nonneg ht' h.1.2⟩,by grind⟩
    have sep := OrderedRing.mul_pos ht (show 0 < r-1 by grind)
    have impossible := h.2 m d
    grind
  · exact fun h => ⟨h.1,fun _ t => disk_dot h t⟩

end Polar
