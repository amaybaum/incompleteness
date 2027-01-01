import Std
import RegimeBound

/-!
The six-neighbour two-slice recurrence, with no intervention after the current slice.
All values are actual digits. Coordinates of a periodic experiment are read on its
periodic lift. The first experiment uses the infinite grid. In the station experiment
the theorem below takes transverse periods 4 or 12.
-/

namespace RegimeGeometry

abbrev Field := Int → Int → Int → Int

def step (p c : Field) : Field := fun i j w =>
  let total := c (i+1) j w + c (i-1) j w + c i (j+1) w + c i (j-1) w +
               c i j (w+1) + c i j (w-1)
  ((total+1)/3 - p i j w) % 8

def second (p c : Field) : Field := step c (step p c)

def fourth (p c : Field) : Field :=
  second (step p c) (second p c)

def Agree (r : Int) (u v : Field) : Prop :=
  ∀ i j w, -r ≤ i → i ≤ r → -r ≤ j → j ≤ r → -r ≤ w → w ≤ r → u i j w = v i j w

theorem shrink {r : Int} {u v : Field} (h : Agree r u v) : Agree (r-1) u v := by
  intro i j w a b c d e f
  apply h <;> omega

theorem step_local {r : Int} {p c p' c' : Field} (hp : Agree r p p')
    (hc : Agree r c c') : Agree (r-1) (step p c) (step p' c') := by
  intro i j w a b d e f g
  have eq : p i j w = p' i j w := by apply hp <;> omega
  have x₁ : c (i+1) j w = c' (i+1) j w := by apply hc <;> omega
  have x₂ : c (i-1) j w = c' (i-1) j w := by apply hc <;> omega
  have y₁ : c i (j+1) w = c' i (j+1) w := by apply hc <;> omega
  have y₂ : c i (j-1) w = c' i (j-1) w := by apply hc <;> omega
  have z₁ : c i j (w+1) = c' i j (w+1) := by apply hc <;> omega
  have z₂ : c i j (w-1) = c' i j (w-1) := by apply hc <;> omega
  simp only [step, eq, x₁, x₂, y₁, y₂, z₁, z₂]

theorem second_local {r : Int} {p c p' c' : Field} (hp : Agree r p p')
    (hc : Agree r c c') : Agree (r-1-1) (second p c) (second p' c') :=
  step_local (shrink hc) (step_local hp hc)

theorem fourth_local {p c p' c' : Field} (hp : Agree 4 p p') (hc : Agree 4 c c') :
    fourth p c 0 0 0 = fourth p' c' 0 0 0 := by
  have aux := second_local (shrink (step_local hp hc)) (second_local hp hc)
  exact aux 0 0 0 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

inductive Query where
  | left
  | right
  | parity
  deriving DecidableEq

def target (x y : Bool) : Query → Bool
  | .left => x
  | .right => y
  | .parity => xor x y

def bit (x : Bool) : Int := if x then 1 else 0

namespace Direct

def axis (s i j w : Int) : Bool :=
  (i,j,w) == (s,0,0) || (i,j,w) == (0,s,0) || (i,j,w) == (0,0,s)

def prior (x : Bool) : Field := fun i j w =>
  if axis 1 i j w then 3-bit x else 3

def load (x y : Bool) : Field := fun i j w =>
  if axis 2 i j w then 3+bit y else
  if axis (-2) i j w then 4-bit x else 3

def control (q : Query) : Field := fun i j w =>
  match q with
  | .left => 0
  | .right => if (i,j,w) = (0,0,0) then 1 else 0
  | .parity =>
    if (i,j,w) = (0,0,0) then 3 else
    if (i,j,w) = (1,-1,0) then 3 else
    if (i,j,w) = (1,0,-1) then 4 else
    if (i,j,w) = (0,1,1) then 1 else
    if (i,j,w) = (0,-1,-1) then -1 else 0

def current (x y : Bool) (q : Query) : Field := fun i j w =>
  (load x y i j w + control q i j w) % 8

theorem direct_table (x y : Bool) (q : Query) :
    second (prior x) (current x y q) 0 0 0 = 3+bit (target x y q) := by
  cases x <;> cases y <;> cases q <;> decide +kernel

theorem direct_local (x y : Bool) (q : Query) (p c : Field)
    (hp : Agree 2 p (prior x)) (hc : Agree 2 c (current x y q)) :
    second p c 0 0 0 = 3+bit (target x y q) := by
  rw [← direct_table]
  exact second_local hp hc 0 0 0 (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)

end Direct
namespace Station

def sign (j : Int) : Int := if j%2 = 0 then 1 else -1

def arm (w : Int) : Bool := w.natAbs == 2 || w.natAbs == 4

/-- The two cuts just before the short stationary request. -/
def prior (L : Int) : Field := fun i j w =>
  if (i+j)%L = 0 ∧ w.natAbs = 3 then 3-2*sign j else 3

def load (L : Int) (x y : Bool) : Field := fun i j w =>
  if (i+j)%L = 0 ∧ arm w then
    3 + sign j * (bit (if w < 0 then x else y)-1)
  else 3

/-- Only the row i=j=0 receives the parity drive. -/
def drive (L : Int) (q : Query) : Field := fun i j w =>
  if (i+j)%L = 0 ∧ arm w then
    match q with
    | .left => if w = -4 ∨ w = 2 then sign j else - sign j
    | .right => if w = -4 ∨ w = 2 then - sign j else sign j
    | .parity => if j%L = 0 then (if w.natAbs = 2 then 2 else -3) else 0
  else 0

def current (L : Int) (x y : Bool) (q : Query) : Field := fun i j w =>
  (load L x y i j w + drive L q i j w) % 8

set_option maxRecDepth 8192 in
theorem station_table (x y : Bool) (q : Query) {L : Int} (hL : L=4 ∨ L=12) :
    fourth (prior L) (current L x y q) 0 0 0 = 4-bit (target x y q) := by
  rcases hL with e|e <;> subst L <;> cases x <;> cases y <;> cases q <;> decide +kernel

theorem station_local (x y : Bool) (q : Query) (p c : Field) {L : Int} (hL : L=4 ∨ L=12)
    (hp : Agree 4 p (prior L)) (hc : Agree 4 c (current L x y q)) :
    fourth p c 0 0 0 = 4-bit (target x y q) := by
  rw [fourth_local hp hc, station_table x y q hL]

end Station

#print axioms step_local
#print axioms Direct.direct_table
#print axioms Direct.direct_local
#print axioms Station.station_table
#print axioms Station.station_local
end RegimeGeometry

/-! Short drive preparation on periods 4 and 12. A row is a signed displacement,
while the actual fields always use digits 0 through 7. -/
namespace RegimeGeometry.Station

abbrev Row := Int → Int

def wave (L : Int) (f : Row) : Field := fun i j w =>
  if (i+j)%L = 0 then 3 + sign j * f w else 3

def addRow (L : Int) (c : Field) (d : Row) : Field := fun i j w =>
  let drive := if (i+j)%L = 0 then sign j * d w else 0
  (c i j w + drive) % 8

def blank : Row := fun _ => 0

def R (z : Int) := (z+1)/3

theorem transverse (L : Int) (g : Row) (i j w : Int) :
    wave L g (i+1) j w + wave L g (i-1) j w + wave L g i (j+1) w + wave L g i (j-1) w = 12 := by
  have e₁ : i+1+j=i+(j+1) := by omega
  have e₂ : i-1+j=i+(j-1) := by omega
  simp only [wave,e₁,e₂,sign]
  repeat' split
  all_goals omega

theorem row_step (L : Int) (f g d result : Row)
    (law : ∀ w, result w = R (g (w+1)+g (w-1)) - f w + d w)
    (range : ∀ w, -3 ≤ result w ∧ result w ≤ 3) :
    addRow L (step (wave L f) (wave L g)) d = wave L result := by
  funext i j w
  have e := law w
  have b := range w
  unfold R at e
  unfold addRow step
  simp only [transverse]
  simp only [wave,sign]
  repeat' split
  all_goals omega

theorem no_add (L : Int) (f g : Field) : addRow L (step f g) blank = step f g := by
  funext i j w
  simp [step,addRow,blank]

def marker : Row := fun w => if arm w then 1 else 0

def data (x y : Bool) : Row := fun w =>
  if w.natAbs = 3 then 1-bit (if w < 0 then x else y) else 0

def loaded (x y : Bool) : Row := fun w =>
  if w.natAbs = 3 then 2-bit (if w < 0 then x else y) else 0

def transit (x y : Bool) : Row := fun w =>
  if arm w then -bit (if w < 0 then x else y) else 0

def rest : Row := fun w => if w.natAbs = 3 then -2 else 0

def prepared (x y : Bool) : Row := fun w =>
  if arm w then bit (if w < 0 then x else y)-1 else 0

def ValidAt (f g d result : Row) (w : Int) : Prop :=
  result w = R (g (w+1)+g (w-1)) - f w + d w ∧
  -3 ≤ result w ∧ result w ≤ 3

def CycleAt (x y : Bool) (w : Int) : Prop :=
  ValidAt blank marker (data x y) (loaded x y) w ∧
  ValidAt marker (loaded x y) blank (transit x y) w ∧
  ValidAt (loaded x y) (transit x y) blank rest w ∧
  ValidAt (transit x y) rest blank (prepared x y) w

theorem cycle (x y : Bool) (w : Int) : CycleAt x y w := by
  by_cases hw : -5 ≤ w ∧ w ≤ 5
  · have cases : w = -5 ∨ w = -4 ∨ w = -3 ∨ w = -2 ∨ w = -1 ∨ w = 0 ∨
      w = 1 ∨ w = 2 ∨ w = 3 ∨ w = 4 ∨ w = 5 := by omega
    unfold CycleAt ValidAt
    rcases cases with h|h|h|h|h|h|h|h|h|h|h <;> subst w <;>
      cases x <;> cases y <;> decide +kernel
  · have erase : ∀ a : Int, w-1 ≤ a → a ≤ w+1 → arm a = false ∧ a.natAbs ≠ 3 := by
      intro a h₁ h₂
      simp only [arm,Bool.or_eq_false_iff,beq_eq_false_iff_ne]
      omega
    obtain ⟨a,b⟩ := erase w (by omega) (by omega)
    obtain ⟨c,d⟩ := erase (w+1) (by omega) (by omega)
    obtain ⟨e,f⟩ := erase (w-1) (by omega) (by omega)
    simp [CycleAt,ValidAt,blank,marker,data,loaded,transit,rest,prepared,a,b,c,d,e,f,R]

theorem step_of_valid (L : Int) (f g d result : Row) (h : ∀ w, ValidAt f g d result w) :
    addRow L (step (wave L f) (wave L g)) d = wave L result :=
  row_step L f g d result (fun w => (h w).1) (fun w => (h w).2)

/-- Given the two slices at −5 and −4 immediately after the markers, drive
the data at −3 and evolve through 0, just before the query. -/
def before (L : Int) (p c : Field) (x y : Bool) : Field × Field :=
  let a := addRow L (step p c) (data x y)
  let b := step c a
  let d := step a b
  (d,step b d)

theorem preparation (L : Int) (x y : Bool) :
    before L (wave L blank) (wave L marker) x y = (prior L,load L x y) := by
  have h₁ := step_of_valid L _ _ _ _ (fun w => (cycle x y w).1)
  have h₂ := step_of_valid L _ _ _ _ (fun w => (cycle x y w).2.1)
  have h₃ := step_of_valid L _ _ _ _ (fun w => (cycle x y w).2.2.1)
  have h₄ := step_of_valid L _ _ _ _ (fun w => (cycle x y w).2.2.2)
  rw [no_add] at h₂ h₃ h₄
  unfold before
  simp only [h₁,h₂,h₃,h₄]
  apply Prod.ext
  · funext i j w
    simp only [wave,rest,prior,sign]
    repeat' split
    all_goals omega
  · funext i j w
    by_cases h : (i+j)%L = 0 <;> by_cases e : arm w = true <;>
      simp [wave,prepared,load,h,e]

#print axioms row_step
#print axioms cycle
#print axioms preparation
end RegimeGeometry.Station

namespace RegimeGeometry.Station

def ask (L : Int) (q : Query) (c : Field) : Field :=
  fun i j w => (c i j w + drive L q i j w) % 8

/-- p and c are the two slices just before the marker addition on −4. -/
def run (L : Int) (p c : Field) (x y : Bool) (q : Query) : Int :=
  let acquired := before L p (addRow L c marker) x y
  fourth acquired.1 (ask L q acquired.2) 0 0 0

def quiet : Field := fun _ _ _ => 3

theorem from_quiet {L : Int} (hL : L=4 ∨ L=12) (x y : Bool) (q : Query) :
    run L quiet quiet x y q = 4-bit (target x y q) := by
  have b : quiet = wave L blank := by
    funext i j w
    simp [wave,quiet,blank]
  have a : addRow L quiet marker = wave L marker := by
    funext i j w
    simp only [addRow,quiet,wave,marker,sign]
    repeat' split
    all_goals decide
  unfold run
  rw [a,b,preparation]
  exact station_table x y q hL

theorem addRow_local (L : Int) {p p' : Field} {r : Int} (h : Agree r p p') (d : Row) :
    Agree r (addRow L p d) (addRow L p' d) := by
  intro i j w a b c e f g
  simp only [addRow,h i j w a b c e f g]

theorem ask_local (L : Int) {p p' : Field} {r : Int} (h : Agree r p p') (q : Query) :
    Agree r (ask L q p) (ask L q p') := by
  intro i j w a b c d e f
  simp only [ask,h i j w a b c d e f]

theorem finite_quiet {L : Int} (hL : L=4 ∨ L=12) (x y : Bool) (q : Query) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    run L p c x y q = 4-bit (target x y q) := by
  have ma := addRow_local L hc marker
  have da := addRow_local L (step_local hp ma) (data x y)
  have tr := step_local (shrink ma) da
  have re := step_local (shrink da) tr
  have at₀ := step_local (shrink tr) re
  rw [← from_quiet hL]
  exact fourth_local (shrink re) (ask_local L at₀ q)

#print axioms from_quiet
#print axioms finite_quiet
end RegimeGeometry.Station

namespace RegimeGeometry.Direct

def centre (x y : Bool) (s : Int) : Field := fun i j w =>
  if (i,j,w) = (0,0,0) then 3+s else load x y i j w

/-- Sweeping every possible raw level at the centre still retrieves
one bit at most, shifted by a known setting-dependent quantity. -/
theorem centre_only (x y : Bool) (s : Int) (hs : -3 ≤ s ∧ s ≤ 4) :
    second (prior x) (centre x y s) 0 0 0 =
      (3 + bit (if s%3=1 then y else x) - s/3) % 8 := by
  have cases : s = -3 ∨ s = -2 ∨ s = -1 ∨ s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 := by omega
  rcases cases with h|h|h|h|h|h|h|h <;> subst s <;> cases x <;> cases y <;> decide +kernel

#print axioms centre_only
end RegimeGeometry.Direct

namespace RegimeGeometry.Station

/-- Either reverse one actual −1 to +1 in the first request, or issue
four signed stripes each with amplitude −1. -/
def tritDrive (L : Int) (individual : Bool) : Field := fun i j w =>
  if individual then
    if i%L=L-1 ∧ j%L=1 ∧ w=2 then 1 else drive L .left i j w
  else
    if (i+j)%L=0 ∧ arm w then - sign j else 0

def tritAsk (L : Int) (individual : Bool) (c : Field) : Field :=
  fun i j w => (c i j w + tritDrive L individual i j w) % 8

set_option maxRecDepth 8192 in
theorem trit_table (x y individual : Bool) {L : Int} (h : L=4 ∨ L=12) :
    fourth (prior L) (tritAsk L individual (load L x y)) 0 0 0 =
      5-bit x-bit y := by
  rcases h with e|e <;> subst L <;> cases x <;> cases y <;> cases individual <;> decide +kernel

theorem trit_parity (x y individual : Bool) {L : Int} (h : L=4 ∨ L=12) :
    (fourth (prior L) (tritAsk L individual (load L x y)) 0 0 0 = 4) ↔
      xor x y = true := by
  rw [trit_table x y individual h]
  cases x <;> cases y <;> decide +kernel

def tritRun (L : Int) (p c : Field) (x y individual : Bool) : Int :=
  let acquired := before L p (addRow L c marker) x y
  fourth acquired.1 (tritAsk L individual acquired.2) 0 0 0

theorem trit_from_quiet {L : Int} (hL : L=4 ∨ L=12) (x y individual : Bool) :
    tritRun L quiet quiet x y individual = 5-bit x-bit y := by
  have b : quiet = wave L blank := by
    funext i j w
    simp [wave,quiet,blank]
  have a : addRow L quiet marker = wave L marker := by
    funext i j w
    simp only [addRow,quiet,wave,marker,sign]
    repeat' split
    all_goals decide
  unfold tritRun
  rw [a,b,preparation]
  exact trit_table x y individual hL

theorem trit_finite {L : Int} (hL : L=4 ∨ L=12) (x y individual : Bool) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    tritRun L p c x y individual = 5-bit x-bit y := by
  have ma := addRow_local L hc marker
  have da := addRow_local L (step_local hp ma) (data x y)
  have tr := step_local (shrink ma) da
  have re := step_local (shrink da) tr
  have at₀ := step_local (shrink tr) re
  rw [← trit_from_quiet hL x y individual]
  apply fourth_local (shrink re)
  intro i j w a b d e f g
  simp only [before,tritAsk,at₀ i j w a b d e f g]

def noisy (common : Bool) (x y : Bool) (f : Bool → Bool → Int) (digit : Int) : Int :=
  let hit := fun a b => if f a b = digit then (1 : Int) else 0
  if common then 17*hit x y + 3*hit (!x) (!y)
  else 14*hit x y + 3*hit x (!y) + 3*hit (!x) y

/-- The same 20-weight error model is used for every assigned request. -/
theorem weighted_parity {L : Int} (hL : L=4 ∨ L=12) (x y common : Bool) (q : Query) (p c : Field)
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    noisy common x y (fun a b => run L p c a b q) (4-bit (target x y q)) =
      (if q=.parity then if common then 20 else 14 else 17) := by
  have eq : (fun a b => run L p c a b q) = (fun a b => 4-bit (target a b q)) := by
    funext a b
    exact finite_quiet hL a b q hp hc
  rw [eq]
  cases x <;> cases y <;> cases common <;> cases q <;> decide +kernel

/-- Full raw record. We count the distinct labels 00,01,11. No
identification of level 5 with either old mandatory output is made. -/
theorem weighted_trit {L : Int} (hL : L=4 ∨ L=12) (common individual : Bool) (p c : Field)
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    let read := fun a b => tritRun L p c a b individual
    noisy common false false read 5 +
    noisy common false true read 4 +
    noisy common true true read 3 = (if common then 54 else 42) := by
  have eq : (fun a b => tritRun L p c a b individual) = (fun a b => 5-bit a-bit b) := by
    funext a b
    exact trit_finite hL a b individual hp hc
  rw [eq]
  cases common <;> decide +kernel

#print axioms trit_table
#print axioms trit_parity
#print axioms trit_finite
#print axioms weighted_parity
#print axioms weighted_trit
end RegimeGeometry.Station

/-! Connect the actual hit counts, including all preparations and both
controls, to trace rules on one two-level system. -/
namespace RegimeGeometry.Certified

open Lean Grind Std RegimeBound RegimeGeometry.Station

def assigned (L : Int) (p c : Field) (common : Bool) (q : Query) : Int :=
  let score := fun x y =>
    noisy common x y (fun a b => run L p c a b q) (4-bit (target x y q))
  score false false + score false true + score true false + score true true

theorem assigned_count {L : Int} (hL : L=4 ∨ L=12) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet)
    (common : Bool) (q : Query) :
    assigned L p c common q =
      (if q=.parity then if common then 80 else 56 else 68) := by
  simp only [assigned,weighted_parity hL _ _ _ _ p c hp hc]
  cases common <;> cases q <;> decide +kernel

attribute [local instance] Lean.Grind.Ring.intCast Lean.Grind.Semiring.natCast
variable {K : Type} [CommRing K] [LE K] [LT K] [IsLinearOrder K]
  [LawfulOrderLT K] [OrderedRing K]

/-- For any proposed matrix realization, at least one of the three correct
probabilities falls more than 1/50 below the assigned value, or more than
3/25 below it in the common-flip experiment. -/
theorem three_native_gap {L : Int} (hL : L=4 ∨ L=12) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) (common : Bool)
    {a b d f g h m : H2 K} (sa : State2 a) (sb : State2 b)
    (sd : State2 d) (sf : State2 f)
    (hg : Binary2 g) (hh : Binary2 h) (hm : Binary2 m)
    (x y z e : K)
    (ex : 4*x = hits g a b d f) (ey : 4*y = hits h a d b f)
    (ez : 4*z = hits m a f b d)
    (sx : Int.cast (assigned L p c common .left) ≤ 80*(x+e))
    (sy : Int.cast (assigned L p c common .right) ≤ 80*(y+e))
    (sz : Int.cast (assigned L p c common .parity) ≤ 80*(z+e)) :
    (if common then 6 else 1) < 50*e := by
  have H := matrix_possible sa sb sd sf hg hh hm ex ey ez
  rw [assigned_count hL hp hc] at sx sy sz
  cases common
  · simp only [reduceCtorEq,if_false,if_true,Bool.false_eq_true] at sx sy sz ⊢
    apply Classical.byContradiction
    intro bad
    exact RegimeBound.parity (by grind) (by grind) (by grind) H
  · simp only [reduceCtorEq,if_false,if_true] at sx sy sz ⊢
    apply Classical.byContradiction
    intro bad
    exact RegimeBound.parity_common (by grind) (by grind) (by grind) H

def tritCount (L : Int) (p c : Field) (common individual x y : Bool) (digit : Int) :=
  noisy common x y (fun a b => tritRun L p c a b individual) digit

/-- One raw trit, three disjoint events and three prepared labels suffice. -/
theorem trit_native_gap {L : Int} (hL : L=4 ∨ L=12) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) (common individual : Bool)
    {a b d f g h : H2 K} (sa : State2 a) (sb : State2 b) (sd : State2 d)
    (hf : Binary2 f) (hg : Binary2 g) (hh : Binary2 h)
    (left : f.left+g.left+h.left ≤ 1) (right : f.right+g.right+h.right ≤ 1)
    (e : K)
    (x : Int.cast (tritCount L p c common individual false false 5) ≤ 20*(trProduct f a+e))
    (y : Int.cast (tritCount L p c common individual false true 4) ≤ 20*(trProduct g b+e))
    (z : Int.cast (tritCount L p c common individual true true 3) ≤ 20*(trProduct h d+e)) :
    (if common then 7 else 1) ≤ 30*e := by
  have B := trit_budget sa sb sd hf hg hh left right
  have N :
      tritCount L p c common individual false false 5 +
      tritCount L p c common individual false true 4 +
      tritCount L p c common individual true true 3 =
      (if common then 54 else 42) := weighted_trit hL common individual p c hp hc
  have C := congrArg (fun t : Int => (Int.cast t : K)) N
  simp only [Lean.Grind.Ring.intCast_add] at C
  cases common <;> simp only [Bool.false_eq_true,if_false,if_true] at C ⊢ <;> grind

#print axioms three_native_gap
#print axioms trit_native_gap
end RegimeGeometry.Certified

namespace RegimeGeometry.Station

/-- On the left query reprogram three contacts on the inner positive arm.
The optional whole-stripe version sets even the farther additions to +2.
Only the three nearest contacts can reach the scored digit. -/
def jointDrive (L : Int) (whole : Bool) : Field := fun i j w =>
  if w=2 ∧ (i+j)%L=0 ∧ (whole ∨ j%L=0 ∨ j%L=1 ∨ j%L=L-1)
  then 2 else drive L .left i j w

def jointAsk (L : Int) (whole : Bool) (c : Field) : Field :=
  fun i j w => (c i j w + jointDrive L whole i j w) % 8

set_option maxRecDepth 8192 in
theorem joint_table (x y whole : Bool) {L : Int} (h : L=4 ∨ L=12) :
    fourth (prior L) (jointAsk L whole (load L x y)) 0 0 0 =
      6-2*bit x-bit y := by
  rcases h with e|e <;> subst L <;> cases x <;> cases y <;> cases whole <;> decide +kernel

def jointRun (L : Int) (p c : Field) (x y whole : Bool) : Int :=
  let acquired := before L p (addRow L c marker) x y
  fourth acquired.1 (jointAsk L whole acquired.2) 0 0 0

theorem joint_from_quiet {L : Int} (hL : L=4 ∨ L=12) (x y whole : Bool) :
    jointRun L quiet quiet x y whole = 6-2*bit x-bit y := by
  have b : quiet = wave L blank := by
    funext i j w
    simp [wave,quiet,blank]
  have a : addRow L quiet marker = wave L marker := by
    funext i j w
    simp only [addRow,quiet,wave,marker,sign]
    repeat' split
    all_goals decide
  unfold jointRun
  rw [a,b,preparation]
  exact joint_table x y whole hL

theorem joint_finite {L : Int} (hL : L=4 ∨ L=12) (x y whole : Bool) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    jointRun L p c x y whole = 6-2*bit x-bit y := by
  have ma := addRow_local L hc marker
  have da := addRow_local L (step_local hp ma) (data x y)
  have tr := step_local (shrink ma) da
  have re := step_local (shrink da) tr
  have at₀ := step_local (shrink tr) re
  rw [← joint_from_quiet hL x y whole]
  apply fourth_local (shrink re)
  intro i j w a b d e f g
  simp only [before,jointAsk,at₀ i j w a b d e f g]

def jointCount (L : Int) (p c : Field) (common whole x y : Bool) :=
  noisy common x y (fun a b => jointRun L p c a b whole) (6-2*bit x-bit y)

theorem weighted_joint {L : Int} (hL : L=4 ∨ L=12) (common whole x y : Bool)
    {p c : Field} (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) :
    jointCount L p c common whole x y = (if common then 17 else 14) := by
  have eq : (fun a b => jointRun L p c a b whole) = (fun a b => 6-2*bit a-bit b) := by
    funext a b
    exact joint_finite hL a b whole hp hc
  unfold jointCount
  rw [eq]
  cases x <;> cases y <;> cases common <;> decide +kernel

#print axioms joint_table
#print axioms joint_finite
#print axioms weighted_joint
end RegimeGeometry.Station

namespace RegimeGeometry.Certified
open Lean Grind Std RegimeBound RegimeGeometry.Station
attribute [local instance] Lean.Grind.Ring.intCast Lean.Grind.Semiring.natCast
variable {K : Type} [CommRing K] [LE K] [LT K] [IsLinearOrder K]
  [LawfulOrderLT K] [OrderedRing K]

/-- Four distinct digits on a single probe. If every hit is approximated
within e the trace budget requires at least the displayed error. -/
theorem joint_native_gap {L : Int} (hL : L=4 ∨ L=12) {p c : Field}
    (hp : Agree 8 p quiet) (hc : Agree 8 c quiet) (common whole : Bool)
    {a b d f g h m n : H2 K} (sa : State2 a) (sb : State2 b) (sd : State2 d) (sf : State2 f)
    (hg : Binary2 g) (hh : Binary2 h) (hm : Binary2 m) (hn : Binary2 n)
    (left : g.left+h.left+m.left+n.left ≤ 1)
    (right : g.right+h.right+m.right+n.right ≤ 1) (e : K)
    (x : Int.cast (jointCount L p c common whole false false) ≤ 20*(trProduct g a+e))
    (y : Int.cast (jointCount L p c common whole false true) ≤ 20*(trProduct h b+e))
    (z : Int.cast (jointCount L p c common whole true false) ≤ 20*(trProduct m d+e))
    (w : Int.cast (jointCount L p c common whole true true) ≤ 20*(trProduct n f+e)) :
    (if common then 7 else 4) ≤ 20*e := by
  have t₁ := hit_trace hg sa
  have t₂ := hit_trace hh sb
  have t₃ := hit_trace hm sd
  have t₄ := hit_trace hn sf
  rw [weighted_joint hL common whole _ _ hp hc] at x y z w
  cases common <;> simp only [Bool.false_eq_true,if_false,if_true] at x y z w ⊢ <;> grind

#print axioms joint_native_gap
end RegimeGeometry.Certified
