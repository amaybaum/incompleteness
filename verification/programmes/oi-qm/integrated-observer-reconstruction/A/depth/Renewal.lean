import Std


/-!
# Same-sector station with outward transport

Times are integers local to the first late request. Stripes and signed rows
are displacements about 3. Every input command is additive.
-/
namespace Renewal

def R (a : Int) : Int := (a+1) / 3

def f (n : Int) : Int :=
  if n = 0 then 1 else if n = 2 then -2 else if n = 4 then 2 else if n = 6 then -1 else 0

theorem f_zero (n : Int) (h : n < 0 ∨ 6 < n) : f n = 0 := by
  unfold f
  repeat rw [if_neg (by omega)]

theorem f_identity (n : Int) :
    f (n-1) + f (n+1) = -R (f (n-3) + f (n+3)) := by
  by_cases h : n < -3 ∨ n > 9
  · rw [f_zero _ (by omega), f_zero _ (by omega), f_zero _ (by omega), f_zero _ (by omega)]
    rfl
  obtain ⟨k,hk⟩ : ∃ k : Fin 13, n = (k.val:Int) - 3 :=
    ⟨⟨(n+3).toNat,by omega⟩,by simp only; omega⟩
  have H : ∀ j : Fin 13,
      f ((j.val:Int)-3-1) + f ((j.val:Int)-3+1) =
      -R (f ((j.val:Int)-3-3) + f ((j.val:Int)-3+3)) := by decide
  rw [hk]
  exact H k

def lag (d : Bool) : Int := if d then 5 else 3

def shape (d : Bool) (t z : Int) : Int :=
  let k := f (3*z - t + lag d - 2)
  if (t % 2 = 0) = (d = true) then k else -k

theorem shape_step (d : Bool) (t z : Int) :
    shape d (t+1) z =
      R (shape d t (z-1) + shape d t (z+1)) - shape d (t-1) z := by
  let n := 3*z - t + lag d - 2
  have H := f_identity n
  unfold shape
  rw [show 3*z - (t+1) + lag d - 2 = n-1 by unfold n; omega,
      show 3*(z-1) - t + lag d - 2 = n-3 by unfold n; omega,
      show 3*(z+1) - t + lag d - 2 = n+3 by unfold n; omega,
      show 3*z - (t-1) + lag d - 2 = n+1 by unfold n; omega]
  unfold R at *
  cases d <;> by_cases g : t % 2 = 0 <;>
    simp [g,show (t+1) % 2 = 0 ↔ t%2 ≠ 0 by omega,
      show (t-1) % 2 = 0 ↔ t%2 ≠ 0 by omega] <;> omega

theorem shape_bound (d : Bool) (t z : Int) :
    -2 ≤ shape d t z ∧ shape d t z ≤ 2 := by
  unfold shape f
  simp only
  split <;> split <;> try omega
  all_goals repeat' first | (split) | omega

theorem shape_support {d : Bool} {t z : Int} (h : shape d t z ≠ 0) :
    t-3 ≤ 3*z ∧ 3*z ≤ t+5 := by
  have hg : 3 ≤ lag d ∧ lag d ≤ 5 := by cases d <;> decide
  by_cases hh : (3*z - t + lag d - 2) < 0 ∨ 6 < 3*z - t + lag d - 2
  · simp [shape,f_zero _ hh] at h
  omega

def axis (q : Bool) (w : Int) : Int := if q then -w else w

def wave (q d : Bool) (a t w : Int) : Int := shape d t (axis q (w-a))

theorem wave_step (q d : Bool) (a t w : Int) :
    wave q d a (t+1) w =
      R (wave q d a t (w-1) + wave q d a t (w+1)) - wave q d a (t-1) w := by
  cases q
  · simp only [wave, axis, Bool.false_eq_true, if_false]
    rw [show w-1-a = w-a-1 by omega,show w+1-a = w-a+1 by omega]
    exact shape_step d t (w-a)
  · simp only [wave, axis, if_true]
    rw [show -(w-1-a) = -(w-a)+1 by omega,show -(w+1-a) = -(w-a)-1 by omega,
      Int.add_comm (shape d t (-(w-a)+1))]
    exact shape_step d t (-(w-a))
end Renewal


namespace Renewal

structure Shot where
  x : Bool
  y : Bool
  q : Bool

def bit (d : Bool) : Int := if d then 1 else 0

def arm (w a : Int) : Bool := (w == a-1) || (w == a+1)

def marker (w : Int) : Int := if arm w (-3) || arm w 3 then 1 else 0

def request (q : Bool) (w : Int) : Int :=
  let u := axis q w
  if u = -4 ∨ u = 2 then 1 else if u = -2 ∨ u = 4 then -1 else 0

def supply (d : Shot) (t w : Int) : Int :=
  if t = -4 then marker w
  else if t = -3 then
    if w = -3 then 1 - bit d.x else if w = 3 then 1 - bit d.y else 0
  else if t = 0 then request d.q w
  else 0

def pair (d : Shot) (t w : Int) : Int :=
  wave d.q d.x (-3) t w + wave d.q d.y 3 t w

def shot (d : Shot) (t w : Int) : Int :=
  if t < -4 then 0
  else if t = -4 then marker w
  else if t = -3 then
    if w = -3 then 2 - bit d.x else if w = 3 then 2 - bit d.y else 0
  else if t = -2 then
    if arm w (-3) then -bit d.x else if arm w 3 then -bit d.y else 0
  else pair d t w

theorem supply_out (d : Shot) (t w : Int)
    (h : t < -4 ∨ 0 < t ∨ w < -4 ∨ 4 < w) : supply d t w = 0 := by
  unfold supply marker request arm axis
  cases d.q <;> simp <;> split <;> try omega
  all_goals repeat' first | split | omega

theorem free (d : Shot) (t w : Int) (h : -1 ≤ t) : shot d t w = pair d t w := by
  unfold shot
  repeat rw [if_neg (by omega)]

theorem separated (d : Shot) (t u v : Int) (h : u-2 ≤ v ∧ v ≤ u+2)
    (g : wave d.q d.x (-3) t u ≠ 0) : wave d.q d.y 3 t v = 0 := by
  by_cases z : wave d.q d.y 3 t v = 0
  · exact z
  have hx := shape_support g
  have hy := shape_support z
  unfold axis at hx hy
  cases gq : d.q <;> simp only [gq,Bool.false_eq_true,if_true,if_false] at hx hy <;> omega

theorem pair_step (d : Shot) (t w : Int) :
    pair d (t+1) w =
      R (pair d t (w-1) + pair d t (w+1)) - pair d (t-1) w := by
  unfold pair
  rw [wave_step, wave_step]
  by_cases hl : wave d.q d.x (-3) t (w-1) = 0
  · by_cases hr : wave d.q d.x (-3) t (w+1) = 0
    · rw [hl,hr]
      unfold R
      omega
    rw [separated d t _ (w-1) (by omega) hr,separated d t _ (w+1) (by omega) hr]
    unfold R
    omega
  rw [separated d t _ (w-1) (by omega) hl,separated d t _ (w+1) (by omega) hl]
  unfold R
  omega

theorem early_out (d : Shot) (t w : Int) (ht : t ≤ 1)
    (hw : w < -5 ∨ 5 < w) : shot d t w = 0 := by
  by_cases h : -1 ≤ t
  · rw [free _ _ _ h]
    have Z (b : Bool) (a : Int) (ha : a = -3 ∨ a = 3) :
        wave d.q b a t w = 0 := by
      by_cases e : wave d.q b a t w = 0
      · exact e
      have hx := shape_support e
      unfold axis at hx
      cases gq : d.q <;> simp only [gq,Bool.false_eq_true,if_true,if_false] at hx <;> omega
    unfold pair
    rw [Z d.x (-3) (by omega), Z d.y 3 (by omega)]
    rfl
  unfold shot marker arm
  simp
  repeat' first | split | omega

def Local (d : Shot) (t w : Int) : Prop :=
  shot d (t+1) w =
    R (shot d t (w-1) + shot d t (w+1)) - shot d (t-1) w + supply d (t+1) w

instance (d : Shot) (t w : Int) : Decidable (Local d t w) := by unfold Local; infer_instance

set_option maxHeartbeats 2000000 in
theorem finite_launch : ∀ x y q : Bool, ∀ j : Fin 6, ∀ i : Fin 13,
    Local ⟨x,y,q⟩ ((j.val:Int)-5) ((i.val:Int)-6) := by decide +kernel

theorem shot_step (d : Shot) (t w : Int) : Local d t w := by
  by_cases h : t ≥ 1
  · unfold Local
    rw [free d (t+1) w (by omega),free d t (w-1) (by omega),free d t (w+1) (by omega),
      free d (t-1) w (by omega),supply_out _ _ _ (by omega),pair_step]
    omega
  by_cases early : t < -5
  · unfold Local
    rw [supply_out _ _ _ (by omega)]
    unfold shot
    repeat rw [if_pos (by omega)]
    rfl
  by_cases far : w < -6 ∨ w > 6
  · unfold Local
    rw [early_out d (t+1) w (by omega) (by omega),early_out d t (w-1) (by omega) (by omega),
        early_out d t (w+1) (by omega) (by omega),early_out d (t-1) w (by omega) (by omega),
        supply_out _ _ _ (by omega)]
    rfl
  obtain ⟨x,y,q⟩ := d
  have l := finite_launch x y q ⟨(t+5).toNat,by omega⟩ ⟨(w+6).toNat,by omega⟩
  simp only at l
  rwa [show ((t+5).toNat:Int)-5=t by omega,show ((w+6).toNat:Int)-6=w by omega] at l

end Renewal


namespace Renewal

def Band (t w : Int) : Prop :=
  t ≥ -4 ∧ 3*w ≤ t+16 ∧ -3*w ≤ t+16 ∧ (t-16 ≤ 3*w ∨ t-16 ≤ -3*w)

theorem wave_band {q d : Bool} {a t w : Int} (ht : -1 ≤ t) (ha : a = -3 ∨ a = 3)
    (g : wave q d a t w ≠ 0) : Band t w := by
  have h := shape_support g
  unfold Band
  unfold axis at h
  split at h <;> omega

theorem shot_band {d : Shot} {t w : Int} (g : shot d t w ≠ 0) : Band t w := by
  by_cases ht : -1 ≤ t
  · rw [free _ _ _ ht] at g
    unfold pair at g
    by_cases hl : wave d.q d.x (-3) t w = 0
    · have hr : wave d.q d.y 3 t w ≠ 0 := by omega
      exact wave_band ht (by omega) hr
    exact wave_band ht (by omega) hl
  unfold Band
  unfold shot marker arm at g
  simp at g
  repeat' first | split at g | omega

theorem shot_bound (d : Shot) (t w : Int) :
    -2 ≤ shot d t w ∧ shot d t w ≤ 2 := by
  by_cases h : -1 ≤ t
  · rw [free _ _ _ h]
    unfold pair
    by_cases hl : wave d.q d.x (-3) t w = 0
    · rw [hl,Int.zero_add]
      exact shape_bound _ _ _
    rw [separated _ _ _ w (by omega) hl, Int.add_zero]
    exact shape_bound _ _ _
  have bound (b : Bool) : 0 ≤ bit b ∧ bit b ≤ 1 := by cases b <;> decide
  have hx := bound d.x
  have hy := bound d.y
  unfold shot marker
  repeat' first | split | omega

/-- Earlier shots occur at the head of the list. -/
def row : List Shot → Int → Int → Int
  | [], _, _ => 0
  | d::ds, t, w => shot d t w + row ds (t-48) w

def drive : List Shot → Int → Int → Int
  | [], _, _ => 0
  | d::ds, t, w => supply d t w + drive ds (t-48) w

theorem row_upper {ds : List Shot} {t w : Int} (h : row ds t w ≠ 0) :
    t ≥ -4 ∧ 3*w ≤ t+16 ∧ -3*w ≤ t+16 := by
  induction ds generalizing t with
  | nil => simp [row] at h
  | cons d ds ih =>
    rw [row] at h
    by_cases z : shot d t w = 0
    · have g := ih (t:=t-48) (by omega)
      omega
    have g := shot_band z
    unfold Band at g
    omega

theorem row_before (ds : List Shot) (t w : Int) (h : t < -4) : row ds t w = 0 := by
  by_cases z : row ds t w = 0
  · exact z
  have := row_upper z
  omega

theorem apart {d : Shot} {t w : Int} (h : shot d t w ≠ 0)
    (ds : List Shot) (u : Int) (hh : w-2 ≤ u ∧ u ≤ w+2) : row ds (t-48) u = 0 := by
  by_cases z : row ds (t-48) u = 0
  · exact z
  have := row_upper z
  have g := shot_band h
  unfold Band at g
  omega

theorem row_bound (ds : List Shot) (t w : Int) :
    -2 ≤ row ds t w ∧ row ds t w ≤ 2 := by
  induction ds generalizing t with
  | nil => simp [row]
  | cons d ds ih =>
    rw [row]
    by_cases z : shot d t w = 0
    · rw [z,Int.zero_add]
      exact ih _
    rw [apart z ds w (by omega),Int.add_zero]
    exact shot_bound _ _ _

theorem split_round (d : Shot) (ds : List Shot) (t w : Int) :
    R (row (d::ds) t (w-1) + row (d::ds) t (w+1)) =
    R (shot d t (w-1) + shot d t (w+1)) +
    R (row ds (t-48) (w-1) + row ds (t-48) (w+1)) := by
  rw [row,row]
  by_cases l : shot d t (w-1) = 0
  · by_cases r : shot d t (w+1) = 0
    · rw [l,r]
      unfold R
      omega
    rw [apart r ds (w-1) (by omega),apart r ds (w+1) (by omega)]
    unfold R
    omega
  rw [apart l ds (w-1) (by omega),apart l ds (w+1) (by omega)]
  unfold R
  omega

theorem row_step (ds : List Shot) (t w : Int) :
    row ds (t+1) w =
      R (row ds t (w-1) + row ds t (w+1)) - row ds (t-1) w + drive ds (t+1) w := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    rw [split_round, row, row, drive, show t+1-48 = t-48+1 by omega,
        show t-1-48 = t-48-1 by omega, ih (t-48)]
    have h := shot_step d t w
    unfold Local at h
    omega
end Renewal


namespace Renewal

theorem shape_shift (d : Bool) (t z : Int) (h : Nat) :
    shape d (48*(h:Int)+t) (z+16*(h:Int)) = shape d t z := by
  unfold shape
  rw [show 3*(z+16*(h:Int))-(48*(h:Int)+t)+lag d-2 = 3*z-t+lag d-2 by omega,
      show (48*(h:Int)+t) % 2 = t%2 by omega]

theorem wave_shift (q d : Bool) (a t w : Int) (h : Nat) :
    wave q d a (48*(h:Int)+t) (w+axis q (16*(h:Int))) = wave q d a t w := by
  unfold wave
  rw [show axis q (w+axis q (16*(h:Int))-a) = axis q (w-a)+16*(h:Int) by
        unfold axis; split <;> omega]
  exact shape_shift d t _ h

/-- The chosen response for k=false. The other record for k=true. -/
def target (d : Shot) (k : Bool) : Bool := if d.q == k then d.x else d.y

def place (q k : Bool) (h : Nat) : Int :=
  axis q (if k then 6 else 0) + axis q (16*(h:Int))

theorem pair_read (d : Shot) (k : Bool) (h : Nat) :
    pair d (48*(h:Int)+4) (place d.q k h) = 1 - bit (target d k) := by
  unfold pair place
  rw [wave_shift, wave_shift]
  obtain ⟨x,y,q⟩ := d
  cases x <;> cases y <;> cases q <;> cases k <;> decide

theorem prefix_out (pre rest : List Shot) (t w : Int)
    (lo : -3*w ≤ t+31) (hi : 3*w ≤ t+31) :
    row (pre++rest) (48*(pre.length:Int)+t) w = row rest t w := by
  induction pre with
  | nil => simp
  | cons d pre ih =>
    let T : Int := 48*((d::pre).length:Int)+t
    have h : T-48 = 48*(pre.length:Int)+t := by
      simp only [T, List.length_cons]
      omega
    have z : shot d T w = 0 := by
      by_cases g : shot d T w = 0
      · exact g
      have b := shot_band g
      unfold Band at b
      omega
    rw [List.cons_append,row,z,Int.zero_add,h,ih]

theorem drive_before (ds : List Shot) (t w : Int) (h : t < -4) : drive ds t w = 0 := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    rw [drive, supply_out _ _ _ (by omega), ih _ (by omega)]
    rfl

theorem drive_one (pre : List Shot) (d : Shot) (tail : List Shot) (t w : Int)
    (lo : -4 ≤ t) (hi : t ≤ 43) :
    drive (pre++d::tail) (48*(pre.length:Int)+t) w = supply d t w := by
  induction pre with
  | nil =>
    simp [drive]
    rw [drive_before _ _ _ (by omega), Int.add_zero]
  | cons e pre ih =>
    rw [List.cons_append,drive,supply_out _ _ _ (by simp only [List.length_cons]; omega),
      Int.zero_add,show 48*((e::pre).length:Int)+t-48 = 48*(pre.length:Int)+t by
        simp only [List.length_cons]; omega, ih]

theorem idle (pre rest : List Shot) (t w : Int) (ht : t = -6 ∨ t = -5)
    (hw : -7 ≤ w ∧ w ≤ 7) :
    row (pre++rest) (48*(pre.length:Int)+t) w = 0 := by
  rw [prefix_out _ _ _ _ (by omega) (by omega), row_before _ _ _ (by omega)]

theorem signals (pre : List Shot) (d : Shot) (tail : List Shot) (k : Bool) (h : Nat) :
    row (pre++d::tail) (48*(pre.length:Int)+(48*(h:Int)+4)) (place d.q k h) =
      1 - bit (target d k) := by
  have W : 48*(h:Int) ≤ 3*place d.q k h ∧ 3*place d.q k h ≤ 48*(h:Int)+18 ∨
      48*(h:Int) ≤ -3*place d.q k h ∧ -3*place d.q k h ≤ 48*(h:Int)+18 := by
    unfold place axis
    repeat' first | split | omega
  rw [prefix_out _ _ _ _ (by omega) (by omega), row, free _ _ _ (by omega), pair_read]
  have z : row tail (48*(h:Int)+4-48) (place d.q k h) = 0 := by
    by_cases g : row tail (48*(h:Int)+4-48) (place d.q k h) = 0
    · exact g
    have := row_upper g
    omega
  rw [z,Int.add_zero]
end Renewal


namespace Renewal

def sign (i j : Int) : Int :=
  if (i+j)%4 = 0 then if j%2 = 0 then 1 else -1 else 0

theorem sign_value (i j : Int) : sign i j = 0 ∨ sign i j = 1 ∨ sign i j = -1 := by
  unfold sign
  split <;> omega

theorem periodic (i j : Int) : sign (i+4) j = sign i j ∧ sign i (j+4) = sign i j := by
  unfold sign
  rw [show (i+4+j)%4=(i+j)%4 by omega,
      show (i+(j+4))%4=(i+j)%4 by omega,show (j+4)%2=j%2 by omega]
  exact ⟨rfl,rfl⟩

theorem mirror (i j : Int) :
    sign (i+1) j = -sign i (j+1) ∧ sign (i-1) j = -sign i (j-1) := by
  unfold sign
  rw [show i+1+j = i+(j+1) by omega,show i-1+j = i+(j-1) by omega]
  constructor <;> repeat' first | split | omega

abbrev Field := Int → Int → Int → Int → Int

def field (ds : List Shot) : Field :=
  fun t i j w => 3 + sign i j * row ds t w

def control (ds : List Shot) : Field :=
  fun t i j w => sign i j * drive ds t w

def neighbours (z : Field) (t i j w : Int) : Int :=
  z t (i+1) j w + z t (i-1) j w + z t i (j+1) w + z t i (j-1) w +
  z t i j (w-1) + z t i j (w+1)

theorem transverse (ds : List Shot) (t i j w : Int) :
    neighbours (field ds) t i j w =
    18 + sign i j * (row ds t (w-1) + row ds t (w+1)) := by
  unfold neighbours field
  rw [(mirror i j).1,(mirror i j).2,Int.neg_mul,Int.neg_mul,Int.mul_add]
  omega

/-- Initial slices at −6 and −5. Drives enter after an update on the named tick. -/
structure Launch (ds : List Shot) (z : Field) : Prop where
  first : ∀ i j w, z (-6) i j w = 3
  second : ∀ i j w, z (-5) i j w = 3
  step : ∀ t, -5 ≤ t → ∀ i j w, z (t+1) i j w =
    (R (neighbours z t i j w) - z (t-1) i j w + control ds (t+1) i j w) % 8

theorem field_bound (ds : List Shot) (t i j w : Int) :
    1 ≤ field ds t i j w ∧ field ds t i j w ≤ 5 := by
  have := row_bound ds t w
  unfold field
  rcases sign_value i j with h|h|h <;> rw [h] <;> omega

theorem realized (ds : List Shot) : Launch ds (field ds) := by
  constructor
  · intro i j w
    unfold field
    rw [row_before _ _ _ (by omega),Int.mul_zero]
    rfl
  · intro i j w
    unfold field
    rw [row_before _ _ _ (by omega),Int.mul_zero]
    rfl
  · intro t _ i j w
    rw [transverse]
    have h := row_step ds t w
    have b := row_bound ds (t+1) w
    unfold field control
    unfold R at *
    rcases sign_value i j with sg|sg|sg <;> rw [sg] <;> omega

theorem unique {ds : List Shot} {z : Field} (hz : Launch ds z) (t : Int) (ht : -6 ≤ t)
    (i j w : Int) : z t i j w = field ds t i j w := by
  have hf := realized ds
  have agree (n : Nat) : (∀ i j w, z ((n:Int)-6) i j w = field ds ((n:Int)-6) i j w) ∧
      (∀ i j w, z ((n:Int)-5) i j w = field ds ((n:Int)-5) i j w) := by
    induction n with
    | zero =>
      constructor
      · exact fun i j w => (hz.first i j w).trans (hf.first i j w).symm
      · exact fun i j w => (hz.second i j w).trans (hf.second i j w).symm
    | succ n ih =>
      rw [show ((n.succ:Int)-6)=(n:Int)-5 by omega,
          show ((n.succ:Int)-5)=(n:Int)-5+1 by omega]
      refine ⟨ih.2,?_⟩
      intro a b c
      rw [hz.step _ (by omega),hf.step _ (by omega),show (n:Int)-5-1=(n:Int)-6 by omega]
      simp only [neighbours,ih.1,ih.2]
  have g := (agree (t+6).toNat).1 i j w
  rwa [show ((t+6).toNat:Int)-6=t by omega] at g

/-- At the final read of any finite prefix, both digits of every earlier pair
are present simultaneously at explicit fixed coordinates given its command. -/
theorem archive {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Launch (pre++d::tail) z) (k : Bool) (h : Nat) :
    z (48*(pre.length:Int)+(48*(h:Int)+4)) 0 0 (place d.q k h) = 4 - bit (target d k) := by
  rw [unique hz _ (by omega)]
  unfold field
  rw [signals,show sign 0 0 = 1 by rfl]
  omega

theorem select {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Launch (pre++d::tail) z) :
    z (48*(pre.length:Int)+4) 0 0 0 = 4 - bit (if d.q then d.y else d.x) := by
  have g := archive pre d tail hz false 0
  have hp : place d.q false 0 = 0 := by unfold place axis; cases d.q <;> decide
  have t : target d false = (if d.q then d.y else d.x) := by
    unfold target
    cases d.q <;> rfl
  rw [hp,t] at g
  exact g

theorem cleared {z : Field} (pre rest : List Shot) (hz : Launch (pre++rest) z)
    (t i j w : Int) (ht : t = -6 ∨ t = -5) (hw : -7 ≤ w ∧ w ≤ 7) :
    z (48*(pre.length:Int)+t) i j w = 3 := by
  rw [unique hz _ (by omega)]
  unfold field
  rw [idle _ _ _ _ ht hw, Int.mul_zero]
  rfl
end Renewal


namespace Renewal

/-- This additional setting only uses two of the existing contacts. -/
def extra (w : Int) : Int := if w = -4 ∨ w = 4 then 1 else 0

def changed (ds : List Shot) (x y : Bool) : Field := fun t i j w =>
  if t = 48*(ds.length:Int) then sign i j * extra w
  else control (ds++[⟨x,y,false⟩]) t i j w

def Follows (cmd z : Field) : Prop :=
  (∀ i j w, z (-6) i j w = 3) ∧ (∀ i j w, z (-5) i j w = 3) ∧
  ∀ t, -5 ≤ t → ∀ i j w, z (t+1) i j w =
    (R (neighbours z t i j w) - z (t-1) i j w + cmd (t+1) i j w) % 8

theorem same_past (pre : List Shot) (x y : Bool) {z : Field}
    (hz : Follows (changed pre x y) z)
    (t : Int) (ht : -6 ≤ t ∧ t < 48*(pre.length:Int)) (i j w : Int) :
    z t i j w = field (pre++[⟨x,y,false⟩]) t i j w := by
  let ds := pre++[Shot.mk x y false]
  let T : Int := 48*(pre.length:Int)
  have hf := realized ds
  have agree (n : Nat) (hn : (n:Int)-5 < T) :
      (∀ i j w, z ((n:Int)-6) i j w = field ds ((n:Int)-6) i j w) ∧
      (∀ i j w, z ((n:Int)-5) i j w = field ds ((n:Int)-5) i j w) := by
    induction n with
    | zero =>
      constructor
      · exact fun i j w => (hz.1 i j w).trans (hf.first i j w).symm
      · exact fun i j w => (hz.2.1 i j w).trans (hf.second i j w).symm
    | succ n ih =>
      have g := ih (by omega)
      rw [show ((n.succ:Int)-6)=(n:Int)-5 by omega,
          show ((n.succ:Int)-5)=(n:Int)-5+1 by omega]
      refine ⟨g.2,?_⟩
      intro a b c
      rw [hz.2.2 _ (by omega),hf.step _ (by omega),show (n:Int)-5-1=(n:Int)-6 by omega]
      unfold changed
      rw [if_neg (by change (n:Int)-5+1 ≠ T; omega)]
      simp only [neighbours,g.1,g.2]
      rfl
  by_cases early : t = -6
  · rw [early]
    exact (hz.1 i j w).trans (hf.first i j w).symm
  have g := (agree (t+5).toNat (by unfold T; omega)).2 i j w
  rwa [show ((t+5).toNat:Int)-5=t by omega] at g

/-- A small table restricted to the future dependencies of the central reply. -/
def gate (x y : Bool) (t w : Int) : Int :=
  let d := bit (if w < 0 then x else y)
  if t = -1 then if w = -3 ∨ w = 3 then -2 else 0
  else if t = 0 then
    if w = -4 ∨ w = 4 then d else if w = -2 ∨ w = 2 then d-1 else 0
  else if t = 1 then if w = -3 ∨ w = 3 then 2 else 0
  else if t = 2 then if w = -2 ∨ w = 2 then 2-d else 0
  else if t = 3 then if w = -1 ∨ w = 1 then 1-d else 0
  else 1-bit (x || y)

theorem gate_bound (x y : Bool) (t w : Int) :
    -2 ≤ gate x y t w ∧ gate x y t w ≤ 2 := by
  have lim (d : Bool) : 0 ≤ bit d ∧ bit d ≤ 1 := by cases d <;> decide
  have hx := lim x
  have hz := lim y
  have hy := lim (x || y)
  unfold gate
  simp only
  repeat' first | split | omega

theorem gate_start (x y : Bool) (w : Int) (h : -4 ≤ w ∧ w ≤ 4) :
    shot ⟨x,y,false⟩ (-1) w = gate x y (-1) w ∧
    shot ⟨x,y,false⟩ 0 w - request false w + extra w = gate x y 0 w := by
  have test : ∀ a b : Bool, ∀ p : Fin 9,
      shot ⟨a,b,false⟩ (-1) ((p.val:Int)-4) = gate a b (-1) ((p.val:Int)-4) ∧
      shot ⟨a,b,false⟩ 0 ((p.val:Int)-4) - request false ((p.val:Int)-4) + extra ((p.val:Int)-4) =
      gate a b 0 ((p.val:Int)-4) := by decide +kernel
  have g := test x y ⟨(w+4).toNat,by omega⟩
  simp only at g
  rwa [show ((w+4).toNat:Int)-4=w by omega] at g

theorem gate_step (x y : Bool) (t w : Int) (ht : 0 ≤ t ∧ t ≤ 3)
    (hw : t-3 ≤ w ∧ w ≤ 3-t) :
    gate x y (t+1) w =
      R (gate x y t (w-1)+gate x y t (w+1))-gate x y (t-1) w := by
  have test : ∀ a b : Bool, ∀ n : Fin 4, ∀ p : Fin 7,
      let k := (n.val:Int)
      let i := (p.val:Int)-3
      k-3 ≤ i ∧ i ≤ 3-k →
      gate a b (k+1) i = R (gate a b k (i-1)+gate a b k (i+1))-gate a b (k-1) i := by
    decide +kernel
  have g := test x y ⟨t.toNat,by omega⟩ ⟨(w+3).toNat,by omega⟩
  simp only at g
  rw [show (t.toNat:Int)=t by omega,show ((w+3).toNat:Int)-3=w by omega] at g
  exact g hw
end Renewal


namespace Renewal

abbrev Slice := Int → Int → Int → Int

def iterate (cmd : Field) : Nat → Slice
  | 0 | 1 => fun _ _ _ => 3
  | n+2 => fun i j w =>
    let old := iterate cmd n
    let cur := iterate cmd (n+1)
    (R (cur (i+1) j w + cur (i-1) j w + cur i (j+1) w + cur i (j-1) w +
        cur i j (w-1) + cur i j (w+1)) - old i j w + cmd ((n:Int)-4) i j w) % 8

theorem possible (cmd : Field) : ∃ z, Follows cmd z := by
  refine ⟨fun t => iterate cmd (t+6).toNat, ?_, ?_, ?_⟩
  · intro i j w
    rfl
  · intro i j w
    rfl
  · intro t ht i j w
    unfold neighbours
    dsimp only
    rw [show (t+1+6).toNat=(t-1+6).toNat+2 by omega, iterate,
        show (t-1+6).toNat+1=(t+6).toNat by omega,
        show ((t-1+6).toNat:Int)-4=t+1 by omega]

theorem at_command (pre : List Shot) (x y : Bool) {z : Field}
    (hz : Follows (changed pre x y) z)
    (i j w : Int) (hw : -4 ≤ w ∧ w ≤ 4) :
    let T := 48*(pre.length:Int)
    (z (T-1) i j w = 3 + sign i j * gate x y (-1) w) ∧
    (z T i j w = 3 + sign i j * gate x y 0 w) := by
  let T := 48*(pre.length:Int)
  let d : Shot := ⟨x,y,false⟩
  let ds := pre++[d]
  let q := field ds
  have ht : 0 ≤ T := by unfold T; omega
  have hp (u : Int) (hh : u = -1 ∨ u = 0) : row ds (T+u) w = shot d u w := by
    unfold ds T
    rw [prefix_out _ _ _ _ (by omega) (by omega), row, row, Int.add_zero]
  have H1 : row ds (T-1) w = gate x y (-1) w := by
    rw [show T-1=T+(-1) by omega,hp _ (by omega)]
    exact (gate_start x y w hw).1
  have H0 : row ds T w - request false w + extra w = gate x y 0 w := by
    rw [show T=T+0 by omega,hp _ (by omega)]
    exact (gate_start x y w hw).2
  have before (a b c : Int) : z (T-1) a b c = q (T-1) a b c :=
    same_past pre x y hz _ (by change -6 ≤ T-1 ∧ T-1<T; omega) a b c
  constructor
  · change z (T-1) i j w = _
    rw [before]
    unfold q field
    rw [H1]
  · have old : z (T-1-1) i j w = q (T-1-1) i j w :=
      same_past pre x y hz _ (by change -6 ≤ T-1-1 ∧ T-1-1<T; omega) i j w
    have adj : neighbours z (T-1) i j w = neighbours q (T-1) i j w := by
      simp only [neighbours,before]
    have Hz := hz.2.2 (T-1) (by omega) i j w
    have Hq := (realized ds).step (T-1) (by omega) i j w
    rw [adj,old,show T-1+1=T by omega] at Hz
    rw [show T-1+1=T by omega] at Hq
    have cmd : drive ds T w = request false w := by
      have h := drive_one pre d [] 0 w (by omega) (by omega)
      rw [Int.add_zero] at h
      exact h
    unfold control at Hq
    rw [cmd] at Hq
    unfold changed at Hz
    rw [if_pos (show T=48*(pre.length:Int) from rfl)] at Hz
    have W := gate_bound x y 0 w
    unfold q at Hz
    unfold field at Hz Hq
    change z T i j w = _
    rcases sign_value i j with h|h|h <;> rw [h] at Hz Hq ⊢ <;> omega

def SliceOK (x y : Bool) (z : Field) (T k : Int) : Prop :=
  ∀ i j w, k-4 ≤ w ∧ w ≤ 4-k → z (T+k) i j w = 3 + sign i j * gate x y k w

theorem cone_step (pre : List Shot) (x y : Bool) {z : Field}
    (hz : Follows (changed pre x y) z)
    (t : Int) (ht : 0 ≤ t ∧ t ≤ 3) :
    let T := 48*(pre.length:Int)
    (∀ i j w, t-3 ≤ w ∧ w ≤ 3-t → z (T+(t-1)) i j w = 3+sign i j * gate x y (t-1) w) →
    SliceOK x y z T t → SliceOK x y z T (t+1) := by
  intro T HO HC i j w h
  have gt : 0 ≤ T := by unfold T; omega
  have G : control (pre++[⟨x,y,false⟩]) (T+(t+1)) i j w = 0 := by
    unfold control T
    rw [drive_one _ _ _ _ _ (by omega) (by omega),supply_out _ _ _ (by omega), Int.mul_zero]
  have kh := hz.2.2 (T+t) (by omega) i j w
  rw [show T+t+1=T+(t+1) by omega,show T+t-1=T+(t-1) by omega,
      HO _ _ _ (by omega)] at kh
  unfold changed at kh
  rw [if_neg (by change T+(t+1) ≠ T; omega), G] at kh
  have n : neighbours z (T+t) i j w =
      18 + sign i j * (gate x y t (w-1)+gate x y t (w+1)) := by
    unfold neighbours
    rw [HC (i+1) j _ (by omega), HC (i-1) j _ (by omega), HC i (j+1) _ (by omega),
        HC i (j-1) _ (by omega), HC _ _ (w-1) (by omega), HC _ _ (w+1) (by omega),
        (mirror i j).1,(mirror i j).2,Int.neg_mul,Int.neg_mul,Int.mul_add]
    omega
  rw [n] at kh
  have gg := gate_step x y t w ht (by omega)
  have b := gate_bound x y (t+1) w
  unfold R at kh gg
  rcases sign_value i j with g|g|g <;> rw [g] at kh ⊢ <;> omega

theorem terminal_or (pre : List Shot) (x y : Bool) {z : Field}
    (hz : Follows (changed pre x y) z) :
    z (48*(pre.length:Int)+4) 0 0 0 = 4 - bit (x || y) := by
  let T := 48*(pre.length:Int)
  have h0 : SliceOK x y z T 0 :=
    fun i j w hw => (at_command pre x y hz i j w hw).2
  have h1 : SliceOK x y z T 1 := cone_step pre x y hz 0 (by omega)
    (fun i j w hw => (at_command pre x y hz i j w (by omega)).1) h0
  have h2 : SliceOK x y z T 2 := cone_step pre x y hz 1 (by omega)
    (fun i j w hw => h0 i j w (by omega)) h1
  have h3 : SliceOK x y z T 3 := cone_step pre x y hz 2 (by omega)
    (fun i j w hw => h1 i j w (by omega)) h2
  have h4 : SliceOK x y z T 4 := cone_step pre x y hz 3 (by omega)
    (fun i j w hw => h2 i j w (by omega)) h3
  change z (T+4) 0 0 0 = _
  rw [h4 0 0 0 (by omega), show sign 0 0 = 1 from rfl,
       show gate x y 4 0 = 1-bit (x || y) from rfl]
  omega
end Renewal


namespace Renewal.Train

/-- Same additive instruction at the first turn and three sites left at the second. -/
def flip (z : Int) : Int := if z = -1 then -2 else if z = 1 then 2 else 0

def port (q : Bool) (t z : Int) : Int :=
  if q then 0 else if t = 0 then flip z else if t = 9 then flip (z+3) else 0

def track (q d : Bool) (t z : Int) : Int :=
  if q ∨ t < 0 then shape d t z
  else if t < 9 then shape d t (-z)
  else shape d (t-18) z

theorem localized {q d : Bool} {t z : Int} (g : track q d t z ≠ 0) :
    -21 ≤ 3*z-t ∧ 3*z-t ≤ 5 := by
  unfold track at g
  split at g
  · have := shape_support g
    omega
  split at g <;> have := shape_support g <;> omega

theorem track_bound (q d : Bool) (t z : Int) : -2 ≤ track q d t z ∧ track q d t z ≤ 2 := by
  unfold track
  split
  · exact shape_bound _ _ _
  split <;> exact shape_bound _ _ _

theorem near_track {q d e : Bool} {t u v : Int}
    (h : track q d t u ≠ 0) (g : track q e t v ≠ 0) : u-2 ≤ v ∧ v ≤ u+2 := by
  unfold track at h g
  by_cases b : q ∨ t < 0
  · rw [if_pos b] at h g
    have hu := shape_support h
    have hv := shape_support g
    omega
  rw [if_neg b] at h g
  by_cases p : t < 9
  · rw [if_pos p] at h g
    have hu := shape_support h
    have hv := shape_support g
    omega
  rw [if_neg p] at h g
  have hu := shape_support h
  have hv := shape_support g
  omega

theorem backwards (d : Bool) (t z : Int) :
    shape d (t+1) (-z) =
      R (shape d t (-(z-1))+shape d t (-(z+1)))-shape d (t-1) (-z) := by
  rw [show -(z-1)= -z+1 by omega,show -(z+1)= -z-1 by omega,Int.add_comm (shape d t (-z+1))]
  exact shape_step d t (-z)

theorem junction (d : Bool) (z : Int) :
    shape d (-1) z = shape d (-1) (-z) ∧
    shape d 0 (-z) = shape d 0 z + flip z ∧
    shape d 8 (-z) = shape d (-10) z ∧
    shape d (-9) z = shape d 9 (-z) + flip (z+3) := by
  by_cases far : z < -5 ∨ 2 < z
  · have Z (u k : Int) (hg : 3*u < k-3 ∨ k+5 < 3*u) : shape d k u = 0 := by
      by_cases a : shape d k u = 0
      · exact a
      have := shape_support a
      omega
    rw [Z z (-1) (by omega), Z (-z) (-1) (by omega),
        Z (-z) 0 (by omega), Z z 0 (by omega), Z (-z) 8 (by omega),
        Z z (-10) (by omega), Z z (-9) (by omega), Z (-z) 9 (by omega)]
    unfold flip
    repeat rw [if_neg (by omega)]
    exact ⟨rfl,rfl,rfl,rfl⟩
  have test : ∀ b : Bool, ∀ p : Fin 8, let w := (p.val:Int)-5
      shape b (-1) w = shape b (-1) (-w) ∧
      shape b 0 (-w) = shape b 0 w + flip w ∧
      shape b 8 (-w) = shape b (-10) w ∧
      shape b (-9) w = shape b 9 (-w) + flip (w+3) := by decide +kernel
  have h := test d ⟨(z+5).toNat,by omega⟩
  simp only at h
  rwa [show ((z+5).toNat:Int)-5=z by omega] at h

theorem initial (d : Bool) (t z : Int) (h : t < 0) :
    track false d t z = shape d t z := by simp [track,h]

theorem between (d : Bool) (t z : Int) (h : -1 ≤ t ∧ t < 9) :
    track false d t z = shape d t (-z) := by
  by_cases e : t < 0
  · rw [initial _ _ _ e,show t= -1 by omega,(junction d z).1]
  simp [track,e,h.2]

theorem delayed (d : Bool) (t z : Int) (h : 8 ≤ t) :
    track false d t z = shape d (t-18) z := by
  by_cases e : t = 8
  · rw [e,between _ _ _ (by omega),(junction d z).2.2.1]
    rfl
  simp [track,show ¬t<0 by omega,show ¬t<9 by omega]

theorem track_step (q d : Bool) (t z : Int) :
    track q d (t+1) z =
    R (track q d t (z-1)+track q d t (z+1)) - track q d (t-1) z + port q (t+1) z := by
  cases q
  · by_cases b : t = -1
    · subst t
      rw [between _ _ _ (by omega),initial _ _ _ (by omega),initial _ _ _ (by omega),
          initial _ _ _ (by omega), ← shape_step]
      exact (junction d z).2.1
    by_cases f : t = 8
    · subst t
      rw [delayed _ _ _ (by omega),between _ _ _ (by omega),between _ _ _ (by omega),
          between _ _ _ (by omega),← backwards]
      exact (junction d z).2.2.2
    rw [show port false (t+1) z = 0 by simp [port,show t+1 ≠ 0 by omega,
        show t+1 ≠ 9 by omega],Int.add_zero]
    by_cases a : t < -1
    · rw [initial _ _ _ (by omega),initial _ _ _ (by omega),initial _ _ _ (by omega),
        initial _ _ _ (by omega),shape_step]
    by_cases c : t < 8
    · rw [between _ _ _ (by omega),between _ _ _ (by omega),between _ _ _ (by omega),
        between _ _ _ (by omega),backwards]
    rw [delayed _ _ _ (by omega),delayed _ _ _ (by omega),delayed _ _ _ (by omega),
        delayed _ _ _ (by omega),show t+1-18=t-18+1 by omega,show t-1-18=t-18-1 by omega,
        shape_step]
  simp only [track,port,true_or,if_true,Int.add_zero]
  exact shape_step d t z
end Renewal.Train


namespace Renewal.Train

def duo (d : Shot) (t w : Int) : Int :=
  track d.q d.x t (w+3) + track d.q d.y t (w+9)

def lever (q : Bool) (t w : Int) : Int := port q t (w+3)+port q t (w+9)

theorem separate_pair (d : Shot) (t u v : Int) (h : u-2 ≤ v ∧ v ≤ u+2)
    (g : track d.q d.x t (u+3) ≠ 0) : track d.q d.y t (v+9) = 0 := by
  by_cases z : track d.q d.y t (v+9) = 0
  · exact z
  have := near_track g z
  omega

theorem duo_bound (d : Shot) (t w : Int) :
    -2 ≤ duo d t w ∧ duo d t w ≤ 2 := by
  unfold duo
  by_cases z : track d.q d.x t (w+3) = 0
  · rw [z,Int.zero_add]
    exact track_bound _ _ _ _
  rw [separate_pair _ _ _ w (by omega) z,Int.add_zero]
  exact track_bound _ _ _ _

theorem duo_support {d : Shot} {t w : Int} (g : duo d t w ≠ 0) :
    -48 ≤ 3*w-t ∧ 3*w-t ≤ -4 := by
  unfold duo at g
  by_cases z : track d.q d.x t (w+3) = 0
  · have h : track d.q d.y t (w+9) ≠ 0 := by omega
    have := localized h
    omega
  have := localized z
  omega

theorem duo_step (d : Shot) (t w : Int) :
    duo d (t+1) w =
      R (duo d t (w-1)+duo d t (w+1))-duo d (t-1) w + lever d.q (t+1) w := by
  have h :
      R (duo d t (w-1)+duo d t (w+1)) =
      R (track d.q d.x t (w+3-1)+track d.q d.x t (w+3+1))+
      R (track d.q d.y t (w+9-1)+track d.q d.y t (w+9+1)) := by
    rw [show w+3-1=w-1+3 by omega,show w+3+1=w+1+3 by omega,
        show w+9-1=w-1+9 by omega,show w+9+1=w+1+9 by omega]
    unfold duo R
    by_cases l : track d.q d.x t (w-1+3) = 0
    · by_cases r : track d.q d.x t (w+1+3) = 0
      · rw [l,r]
        omega
      rw [separate_pair _ _ _ (w-1) (by omega) r,separate_pair _ _ _ (w+1) (by omega) r]
      omega
    rw [separate_pair _ _ _ (w-1) (by omega) l,separate_pair _ _ _ (w+1) (by omega) l]
    omega
  rw [h]
  unfold duo lever
  rw [track_step,track_step]
  omega

def belt : List Shot → Int → Int → Int
  | [], _, _ => 0
  | d::ds,t,w => duo d t w + belt ds (t-72) w

def commands : List Bool → Int → Int → Int
  | [], _, _ => 0
  | q::qs,t,w => lever q t w + commands qs (t-72) w

def payload : List (Bool × Bool) → Int → Int → Int
  | [], _, _ => 0
  | (x,y)::ds,t,w => shape x t (w+3)+shape y t (w+9) + payload ds (t-72) w

def data (d : Shot) : Bool × Bool := (d.x,d.y)

theorem load (ds : List Shot) (t w : Int) (ht : t < 0) :
    belt ds t w = payload (ds.map data) t w := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    rw [belt,List.map_cons,ih _ (by omega)]
    simp [duo,track,ht,payload,data]

theorem belt_upper {ds : List Shot} {t w : Int} (h : belt ds t w ≠ 0) :
    3*w-t ≤ -4 := by
  induction ds generalizing t with
  | nil => simp [belt] at h
  | cons d ds ih =>
    rw [belt] at h
    by_cases z : duo d t w = 0
    · have g := ih (t:=t-72) (by omega)
      omega
    exact (duo_support z).2

theorem separate_belt {d : Shot} {t w : Int} (h : duo d t w ≠ 0)
    (ds : List Shot) (u : Int) (hh : w-2 ≤ u ∧ u ≤ w+2) : belt ds (t-72) u = 0 := by
  by_cases z : belt ds (t-72) u = 0
  · exact z
  have := belt_upper z
  have g := duo_support h
  omega

theorem belt_bound (ds : List Shot) (t w : Int) :
    -2 ≤ belt ds t w ∧ belt ds t w ≤ 2 := by
  induction ds generalizing t with
  | nil => simp [belt]
  | cons d ds ih =>
    rw [belt]
    by_cases z : duo d t w = 0
    · rw [z,Int.zero_add]
      exact ih _
    rw [separate_belt z ds w (by omega),Int.add_zero]
    exact duo_bound _ _ _

theorem independent (d : Shot) (ds : List Shot) (t w : Int) :
    R (belt (d::ds) t (w-1) + belt (d::ds) t (w+1)) =
    R (duo d t (w-1) + duo d t (w+1)) +
    R (belt ds (t-72) (w-1) + belt ds (t-72) (w+1)) := by
  rw [belt,belt]
  by_cases l : duo d t (w-1) = 0
  · by_cases r : duo d t (w+1) = 0
    · rw [l,r]
      unfold R
      omega
    rw [separate_belt r ds (w-1) (by omega),separate_belt r ds (w+1) (by omega)]
    unfold R
    omega
  rw [separate_belt l ds (w-1) (by omega),separate_belt l ds (w+1) (by omega)]
  unfold R
  omega

theorem belt_step (ds : List Shot) (t w : Int) :
    belt ds (t+1) w =
      R (belt ds t (w-1) + belt ds t (w+1)) - belt ds (t-1) w +
      commands (ds.map Shot.q) (t+1) w := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    rw [independent,belt,belt,List.map_cons,commands,show t+1-72 = t-72+1 by omega,
        show t-1-72 = t-72-1 by omega,ih (t-72),duo_step]
    omega
end Renewal.Train


namespace Renewal.Train

theorem shifted (q d : Bool) (t z : Int) (h : Nat) (ht : t ≥ 9) :
    track q d (72*(h:Int)+t) (24*(h:Int)+z) = track q d t z := by
  have sh (u : Int) : shape d (72*(h:Int)+u) (24*(h:Int)+z) = shape d u z := by
    unfold shape
    rw [show 3*(24*(h:Int)+z)-(72*(h:Int)+u)+lag d-2 = 3*z-u+lag d-2 by omega,
      show (72*(h:Int)+u)%2=u%2 by omega]
  cases q
  · rw [delayed _ _ _ (by omega),delayed _ _ _ (by omega),
        show 72*(h:Int)+t-18=72*(h:Int)+(t-18) by omega,sh]
  simp only [track,true_or,if_true]
  exact sh t

theorem isolate (pre : List Shot) (d : Shot) (tail : List Shot)
    (t w : Int) (slot : -48 ≤ 3*w-t ∧ 3*w-t ≤ -4) :
    belt (pre++d::tail) (72*(pre.length:Int)+t) w = duo d t w := by
  induction pre with
  | nil =>
    have z : belt tail (t-72) w = 0 := by
      by_cases g : belt tail (t-72) w = 0
      · exact g
      have := belt_upper g
      omega
    simp [belt,z]
  | cons a pre ih =>
    let T : Int := 72*((a::pre).length:Int)+t
    have h : T-72 = 72*(pre.length:Int)+t := by simp only [T,List.length_cons]; omega
    have z : duo a T w = 0 := by
      by_cases g : duo a T w = 0
      · exact g
      have := duo_support g
      omega
    rw [List.cons_append,belt,z,Int.zero_add,h,ih]

def side (q k : Bool) : Int := if k then if q then 6 else -6 else 0

theorem sampled (pre : List Shot) (d : Shot) (tail : List Shot)
    (h : Nat) (t w : Int) (ht : t ≥ 9) (slot : -48 ≤ 3*w-t ∧ 3*w-t ≤ -4) :
    belt (pre++d::tail) (72*(pre.length:Int)+(72*(h:Int)+t)) (24*(h:Int)+w) = duo d t w := by
  rw [isolate _ _ _ _ _ (by omega)]
  unfold duo
  rw [Int.add_assoc,Int.add_assoc (24*(h:Int)) w 9,
      shifted _ _ _ _ _ ht,shifted _ _ _ _ _ ht]

theorem both (pre : List Shot) (d : Shot) (tail : List Shot) (k : Bool) (h : Nat) :
    belt (pre++d::tail) (72*(pre.length:Int)+(72*(h:Int)+22)) (24*(h:Int)+side d.q k) =
      1 - bit (target d k) := by
  rw [sampled _ _ _ _ _ _ (by omega) (by unfold side; repeat' first | split | omega)]
  obtain ⟨x,y,q⟩ := d
  cases x <;> cases y <;> cases q <;> cases k <;> decide

theorem setting (pre : List Shot) (d : Shot) (tail : List Shot) (h : Nat) :
    belt (pre++d::tail) (72*(pre.length:Int)+(72*(h:Int)+26)) (24*(h:Int)+6) =
      2 * bit d.q := by
  rw [sampled _ _ _ _ _ _ (by omega) (by omega)]
  obtain ⟨x,y,q⟩ := d
  cases x <;> cases y <;> cases q <;> decide

def lifted (ds : List Shot) : Field :=
  fun t i j w => 3 + sign i j * belt ds t w

structure Operates (ds : List Shot) (z : Field) : Prop where
  first : ∀ i j w, z (-2) i j w = 3 + sign i j * payload (ds.map data) (-2) w
  second : ∀ i j w, z (-1) i j w = 3 + sign i j * payload (ds.map data) (-1) w
  step : ∀ t i j w, z (t+1) i j w =
    (R (neighbours z t i j w) - z (t-1) i j w + sign i j * commands (ds.map Shot.q) (t+1) w) % 8

theorem operates (ds : List Shot) : Operates ds (lifted ds) := by
  constructor
  · intro i j w
    unfold lifted
    rw [load _ _ _ (by omega)]
  · intro i j w
    unfold lifted
    rw [load _ _ _ (by omega)]
  · intro t i j w
    have n : neighbours (lifted ds) t i j w =
          18 + sign i j * (belt ds t (w-1)+belt ds t (w+1)) := by
      unfold neighbours lifted
      rw [(mirror i j).1,(mirror i j).2,Int.neg_mul,Int.neg_mul,Int.mul_add]
      omega
    rw [n]
    have h := belt_step ds t w
    have b := belt_bound ds (t+1) w
    unfold lifted
    unfold R at *
    rcases sign_value i j with sg|sg|sg <;> rw [sg] <;> omega

theorem determined {ds : List Shot} {z : Field} (hz : Operates ds z) (t : Int) (ht : -2 ≤ t)
    (i j w : Int) : z t i j w = lifted ds t i j w := by
  have hf := operates ds
  have agree (n : Nat) : (∀ i j w, z ((n:Int)-2) i j w = lifted ds ((n:Int)-2) i j w) ∧
      (∀ i j w, z ((n:Int)-1) i j w = lifted ds ((n:Int)-1) i j w) := by
    induction n with
    | zero =>
      constructor
      · exact fun i j w => (hz.first i j w).trans (hf.first i j w).symm
      · exact fun i j w => (hz.second i j w).trans (hf.second i j w).symm
    | succ n ih =>
      rw [show ((n.succ:Int)-2)=(n:Int)-1 by omega,
          show ((n.succ:Int)-1)=(n:Int)-1+1 by omega]
      refine ⟨ih.2,?_⟩
      intro a b c
      rw [hz.step _,hf.step _,show (n:Int)-1-1=(n:Int)-2 by omega]
      simp only [neighbours,ih.1,ih.2]
  have g := (agree (t+2).toNat).1 i j w
  rwa [show ((t+2).toNat:Int)-2=t by omega] at g

theorem retained {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Operates (pre++d::tail) z) (k : Bool) (h : Nat) :
    z (72*(pre.length:Int)+(72*(h:Int)+22)) 0 0 (24*(h:Int)+side d.q k) =
      4 - bit (target d k) ∧
    z (72*(pre.length:Int)+(72*(h:Int)+26)) 0 0 (24*(h:Int)+6) = 3 + 2*bit d.q := by
  rw [determined hz _ (by omega),determined hz _ (by omega)]
  unfold lifted
  rw [both,setting,show sign 0 0 = 1 by rfl]
  omega

theorem stationary {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Operates (pre++d::tail) z) :
    z (72*(pre.length:Int)+22) 0 0 0 = 4 - bit (if d.q then d.y else d.x) := by
  have g := (retained pre d tail hz false 0).1
  have t : target d false = (if d.q then d.y else d.x) := by
    unfold target
    cases d.q <;> rfl
  rw [t] at g
  exact g
end Renewal.Train


namespace Renewal.Train

theorem at_center {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Operates (pre++d::tail) z) (t : Int) (ht : 4 ≤ t ∧ t ≤ 48) :
    z (72*(pre.length:Int)+t) 0 0 0 = 3 + duo d t 0 := by
  rw [determined hz _ (by omega)]
  unfold lifted
  rw [isolate _ _ _ _ _ (by omega),show sign 0 0 = 1 by rfl,Int.one_mul]

/-- Sample the very same cell at fixed times, with no new actuator.
The middle and either the first or the last digit give the two data.
The value at tick 8 identifies which ordering to use. -/
theorem timeline {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Operates (pre++d::tail) z) :
    let c : Int → Int := fun t => z (72*(pre.length:Int)+t) 0 0 0
    c 4 = (if d.q then 4-bit d.x else 3) ∧
    c 8 = 3+2*bit d.q ∧
    c 22 = 4-bit (if d.q then d.y else d.x) ∧
    c 40 = (if d.q then 3 else 4-bit d.y) ∧
    c 44 = 5-2*bit d.q := by
  dsimp only
  rw [at_center pre d tail hz 4 (by omega),at_center pre d tail hz 8 (by omega),
      at_center pre d tail hz 22 (by omega),at_center pre d tail hz 40 (by omega),
      at_center pre d tail hz 44 (by omega)]
  obtain ⟨x,y,q⟩ := d
  cases x <;> cases y <;> cases q <;> decide

def decode (record : Int → Int) : Shot :=
  if record 8 = 5 then ⟨record 4 == 3,record 22 == 3,true⟩
  else ⟨record 22 == 3,record 40 == 3,false⟩

theorem decode_trace {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Operates (pre++d::tail) z) :
    decode (fun t => z (72*(pre.length:Int)+t) 0 0 0) = d := by
  obtain ⟨h4,h8,h22,h40,_⟩ := timeline pre d tail hz
  simp only [decode,h4,h8,h22,h40]
  obtain ⟨x,y,q⟩ := d
  cases x <;> cases y <;> cases q <;> rfl

theorem before_command (ds : List Bool) (t w : Int) (h : t < 0) :
    commands ds t w = 0 := by
  induction ds generalizing t with
  | nil => rfl
  | cons q ds ih =>
    simp [commands,lever,port,show t ≠ 0 by omega, show t ≠ 9 by omega, ih (t-72) (by omega)]

theorem current_command (pre tail : List Bool) (q : Bool) (t w : Int) (ht : 0 ≤ t ∧ t < 72) :
    commands (pre++q::tail) (72*(pre.length:Int)+t) w = lever q t w := by
  induction pre with
  | nil =>
    simp [commands,before_command tail (t-72) w (by omega)]
  | cons a pre ih =>
    let T := 72*((a::pre).length:Int)+t
    have h : T-72 = 72*(pre.length:Int)+t := by simp only [T,List.length_cons]; omega
    have h1 : T ≠ 0 := by omega
    have h2 : T ≠ 9 := by omega
    have z : lever a T w = 0 := by simp [lever,port,h1,h2]
    rw [List.cons_append,commands,z,Int.zero_add,h,ih]
end Renewal.Train


namespace Renewal.Train

def center (lane : Bool) : Int := if lane then -12 else -6

def offset (right : Bool) : Int := if right then 1 else -1

def detect (right : Bool) (now old : Int) : Bool :=
  decide (now=2) && (if right then decide (0 < old) else decide (old ≤ 0))

def event (r : Int → Int → Int) (lane right : Bool) (t : Int) : Bool :=
  detect right (r t (center lane)) (r (t-1) (center lane + offset right))

def due : List Bool → Int → Bool
  | [], _ => false
  | q::qs,t => (!q && t == 8) || due qs (t-72)

theorem range_c (lane : Bool) : -12 ≤ center lane ∧ center lane ≤ -6 := by
  cases lane <;> decide

theorem range_o (right : Bool) : -1 ≤ offset right ∧ offset right ≤ 1 := by
  cases right <;> decide

set_option maxHeartbeats 9000000 in
theorem finite_events : ∀ x y q lane right : Bool, ∀ k : Fin 45,
    let t := (k.val:Int) + 3*center lane + 4
    event (duo ⟨x,y,q⟩) lane right t = (!q && t == 8) := by decide +kernel

theorem sensed (d : Shot) (lane right : Bool) (t : Int) :
    event (duo d) lane right t = (!d.q && t == 8) := by
  have hc := range_c lane
  by_cases g : -48 ≤ 3*center lane-t ∧ 3*center lane-t ≤ -4
  · obtain ⟨x,y,q⟩ := d
    have f := finite_events x y q lane right ⟨(t-3*center lane-4).toNat,by omega⟩
    simp only at f
    rwa [show ((t-3*center lane-4).toNat:Int)+3*center lane+4 = t by omega] at f
  have z : duo d t (center lane) = 0 := by
    by_cases a : duo d t (center lane) = 0
    · exact a
    exact False.elim (g (duo_support a))
  simp [event,detect,z,show t ≠ 8 by omega]

theorem before_due (ds : List Bool) (t : Int) (h : t < 8) : due ds t = false := by
  induction ds generalizing t with
  | nil => rfl
  | cons q ds ih => simp [due,show t ≠ 8 by omega,ih (t-72) (by omega)]

theorem local_trigger (ds : List Shot) (lane right : Bool) (t : Int) :
    event (belt ds) lane right t = due (ds.map Shot.q) t := by
  have hc := range_c lane
  have ho := range_o right
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    rw [List.map_cons,due]
    by_cases h : t ≤ 35
    · rw [before_due _ _ (by omega),Bool.or_false, ← sensed d lane right t]
      have quiet (u w : Int) (hu : u ≤ 35) (hw : -13 ≤ w) : belt ds (u-72) w = 0 := by
        by_cases z : belt ds (u-72) w = 0
        · exact z
        have := belt_upper z
        omega
      unfold event
      rw [belt,belt,quiet _ _ h (by omega),quiet _ _ (by omega) (by omega),
        Int.add_zero,Int.add_zero]
    have gone (u w : Int) (hu : u ≥ 35) (hw : w ≤ -5) : duo d u w = 0 := by
      by_cases z : duo d u w = 0
      · exact z
      have := duo_support z
      omega
    rw [← ih (t-72)]
    have nt : (t == 8) = false := by simp [show t ≠ 8 by omega]
    rw [nt,Bool.and_false,Bool.false_or]
    unfold event
    rw [belt,belt,gone _ _ (by omega) (by omega),gone _ _ (by omega) (by omega),
        Int.zero_add,Int.zero_add,show t-1-72=t-72-1 by omega]
end Renewal.Train


namespace Renewal.Train

def firstOnly : List Bool → Int → Int → Int
  | [], _, _ => 0
  | q::qs,t,w => (if t=0 then lever q t w else 0) + firstOnly qs (t-72) w

def replay (fire : Bool) (w : Int) : Int :=
  if fire then flip (w+6)+flip (w+12) else 0

theorem command_split (qs : List Bool) (t w : Int) :
    commands qs t w = firstOnly qs t w + replay (due qs (t-1)) w := by
  induction qs generalizing t with
  | nil => rfl
  | cons q qs ih =>
    rw [commands,firstOnly,ih,due,show t-72-1=t-1-72 by omega]
    by_cases g : t=9
    · subst t
      rw [before_due _ _ (by omega)]
      cases q
      · have z : lever false 9 w = flip (w+6)+flip (w+12) := by
          simp [lever,port,show w+3+3=w+6 by omega,show w+9+3=w+12 by omega]
        rw [z]
        change flip (w+6)+flip (w+12)+(firstOnly qs (9-72) w + 0) =
          0 + firstOnly qs (9-72) w + (flip (w+6)+flip (w+12))
        omega
      change 0 + (firstOnly qs (9-72) w + 0) = 0+firstOnly qs (9-72) w+0
      omega
    have h : (t-1 == 8) = false := by simp [show t-1 ≠ 8 by omega]
    rw [h,Bool.and_false,Bool.false_or]
    by_cases j : t=0
    · rw [if_pos j,Int.add_assoc]
    have z : lever q t w = 0 := by simp [lever,port,g,j]
    rw [if_neg j,z,Int.add_assoc]

def tap (z : Field) (t i j : Int) (lane right : Bool) : Bool :=
  detect right
    (sign i j * (z t i j (center lane) - 3))
    (sign i j * (z (t-1) i j (center lane + offset right) - 3))

def tap_drive (z : Field) (t i j w : Int) : Int :=
  if w = -7 then (if tap z t i j false false then -2 else 0)
  else if w = -5 then (if tap z t i j false true then 2 else 0)
  else if w = -13 then (if tap z t i j true false then -2 else 0)
  else if w = -11 then (if tap z t i j true true then 2 else 0)
  else 0

theorem senses (ds : List Shot) (t i j : Int) (lane right : Bool)
    (h : sign i j ≠ 0) : tap (lifted ds) t i j lane right = due (ds.map Shot.q) t := by
  rw [← local_trigger ds lane right]
  unfold tap event lifted
  have g (v : Int) : sign i j * (3 + sign i j * v - 3) = v := by
    rcases sign_value i j with s|s|s
    · exact False.elim (h s)
    all_goals rw [s]; omega
  rw [g,g]

theorem fires (ds : List Shot) (t i j w : Int) :
    sign i j * tap_drive (lifted ds) t i j w =
      sign i j * replay (due (ds.map Shot.q) t) w := by
  by_cases z : sign i j = 0
  · rw [z,Int.zero_mul,Int.zero_mul]
  unfold tap_drive
  rw [senses _ _ _ _ _ _ z,senses _ _ _ _ _ _ z,
      senses _ _ _ _ _ _ z,senses _ _ _ _ _ _ z]
  congr 1
  unfold replay flip
  cases due (ds.map Shot.q) t <;> simp only [Bool.false_eq_true,if_true,if_false] <;>
    repeat' first | split | omega

/-- The same raw trajectory with only first-turn drives and a supplied local
conditional actuator. This is a controlled update, not the free rule. -/
theorem feedback (ds : List Shot) (t i j w : Int) :
    let z := lifted ds
    z (t+1) i j w =
    (R (neighbours z t i j w) - z (t-1) i j w +
      sign i j * firstOnly (ds.map Shot.q) (t+1) w + sign i j * tap_drive z t i j w) % 8 := by
  dsimp only
  rw [(operates ds).step t,command_split,show t+1-1=t by omega,fires,Int.mul_add,Int.add_assoc]

/-- On unrestricted old values the left contact alone is lossy. -/
theorem collision (r : Int) :
    (r - (3+0) + (if detect false 2 0 then -2 else 0)) % 8 =
    (r - (3+2) + (if detect false 2 2 then -2 else 0)) % 8 := by
  rw [if_pos (show detect false 2 0=true by decide),
    if_neg (show detect false 2 2 ≠ true by decide)]
  omega
end Renewal.Train


namespace Renewal.Twin

/-- Parallel planes with transverse period 16 and eight edges of separation. -/
def stripe (c i j : Int) : Int :=
  if (i+j-c)%16 = 0 then if j%2 = 0 then 1 else -1 else 0

theorem cancel (c i j : Int) :
    stripe c (i+1) j = -stripe c i (j+1) ∧ stripe c (i-1) j = -stripe c i (j-1) := by
  unfold stripe
  rw [show i+1+j = i+(j+1) by omega,show i-1+j = i+(j-1) by omega]
  constructor <;> repeat' first | split | omega

theorem separation (i j m n : Int) (u : stripe 0 i j ≠ 0) (v : stripe 8 m n ≠ 0) :
    (i-m) + (j-n) ≥ 8 ∨ (m-i) + (n-j) ≥ 8 := by
  unfold stripe at *
  split at u <;> split at v <;> omega

theorem options (i j : Int) :
    (stripe 0 i j = 0 ∧ stripe 8 i j = 0) ∨
    (stripe 0 i j = 1 ∧ stripe 8 i j = 0) ∨
    (stripe 0 i j = -1 ∧ stripe 8 i j = 0) ∨
    (stripe 0 i j = 0 ∧ stripe 8 i j = 1) ∨
    (stripe 0 i j = 0 ∧ stripe 8 i j = -1) := by
  unfold stripe
  repeat' first | split | omega

def complete (a b : List Shot) : Field :=
  fun t i j w => 3 + stripe 0 i j * row a t w + stripe 8 i j * row b t w

def inject (a b : List Shot) : Field :=
  fun t i j w => stripe 0 i j * drive a t w + stripe 8 i j * drive b t w

theorem exists_field (a b : List Shot) : Follows (inject a b) (complete a b) := by
  refine ⟨?_,?_,?_⟩
  · intro i j w
    unfold complete
    rw [row_before a _ _ (by omega), row_before b _ _ (by omega),Int.mul_zero,Int.mul_zero]
    rfl
  · intro i j w
    unfold complete
    rw [row_before a _ _ (by omega), row_before b _ _ (by omega),Int.mul_zero,Int.mul_zero]
    rfl
  intro t _ i j w
  have n : neighbours (complete a b) t i j w = 18 +
      stripe 0 i j * (row a t (w-1)+row a t (w+1)) +
      stripe 8 i j * (row b t (w-1)+row b t (w+1)) := by
    unfold neighbours complete
    rw [(cancel 0 i j).1,(cancel 0 i j).2,(cancel 8 i j).1,(cancel 8 i j).2,
        Int.neg_mul,Int.neg_mul,Int.neg_mul,Int.neg_mul,Int.mul_add,Int.mul_add]
    omega
  rw [n]
  have ha := row_step a t w
  have hb := row_step b t w
  have ga := row_bound a (t+1) w
  have gb := row_bound b (t+1) w
  unfold complete inject
  unfold R at *
  rcases options i j with ⟨u,v⟩|⟨u,v⟩|⟨u,v⟩|⟨u,v⟩|⟨u,v⟩ <;> rw [u,v] <;> omega

theorem joint (p q a b : List Shot) (d e : Shot) (ht : p.length=q.length) :
    let z := complete (p++d::a) (q++e::b)
    let T := 48*(p.length:Int)+4
    z T 0 0 0 = 4-bit (target d false) ∧
    z T 8 0 0 = 4-bit (target e false) ∧
    z T 0 0 (place d.q true 0) = 4-bit (target d true) ∧
    z T 8 0 (place e.q true 0) = 4-bit (target e true) := by
  have get (s : List Shot) (f : Shot) (r : List Shot) (k : Bool) :
      row (s++f::r) (48*(s.length:Int)+4) (place f.q k 0) = 1-bit (target f k) :=
    signals s f r k 0
  have h0 := get p d a false
  have h1 := get q e b false
  have h2 := get p d a true
  have h3 := get q e b true
  have z (j : Bool) : place j false 0 = 0 := by cases j <;> decide
  rw [z] at h0 h1
  rw [← ht] at h1 h3
  dsimp only [complete]
  rw [show stripe 0 0 0 = 1 by rfl,show stripe 8 0 0 = 0 by rfl,
      show stripe 0 8 0 = 0 by rfl,show stripe 8 8 0 = 1 by rfl]
  omega

end Renewal.Twin


namespace Renewal

theorem answer_and_question {z : Field} (pre : List Shot) (d : Shot) (tail : List Shot)
    (hz : Launch (pre++d::tail) z) (k : Bool) (h : Nat) :
    z (48*(pre.length:Int)+(48*(h:Int)+4)) 0 0 (place d.q k h) = 4 - bit (target d k) ∧
    z (48*(pre.length:Int)+(48*(h:Int)+8)) 0 0 (16*(h:Int)+6) = 5 - 2*bit d.q := by
  refine ⟨archive pre d tail hz k h,?_⟩
  rw [unique hz _ (by omega)]
  unfold field
  rw [prefix_out _ _ _ _ (by omega) (by omega),row]
  have zt : row tail (48*(h:Int)+8-48) (16*(h:Int)+6) = 0 := by
    by_cases e : row tail (48*(h:Int)+8-48) (16*(h:Int)+6) = 0
    · exact e
    have := row_upper e
    omega
  rw [zt,Int.add_zero,free _ _ _ (by omega), show sign 0 0 = 1 by rfl,Int.one_mul]
  have r (b : Bool) (a : Int) (ha : a = -3 ∨ a=3) :
      wave true b a (48*(h:Int)+8) (16*(h:Int)+6) = 0 := by
    by_cases e : wave true b a (48*(h:Int)+8) (16*(h:Int)+6) = 0
    · exact e
    have := shape_support e
    simp only [axis,if_true] at this
    omega
  obtain ⟨x,y,q⟩ := d
  cases q
  · unfold pair
    change 3 + (wave false x (-3) (48*(h:Int)+8) (16*(h:Int)+6) +
      wave false y 3 (48*(h:Int)+8) (16*(h:Int)+6)) = 5 - 2*bit false
    rw [show 16*(h:Int)+6=6+axis false (16*(h:Int)) by simp [axis,Int.add_comm],
        wave_shift,wave_shift]
    cases x <;> cases y <;> decide
  · unfold pair
    simp only
    rw [r x _ (by omega),r y _ (by omega)]
    rfl

namespace Masks

/-- Integer weights divided by 20, no failure outcomes on this launch. -/
def score (correct : Bool → Bool → Bool) : Nat :=
  (if correct false false then 14 else 0) + (if correct false true then 3 else 0) +
    (if correct true false then 3 else 0)

def count (test : Bool → Bool → Bool) (wanted : Bool → Bool → Bool) : Nat :=
  let trial := fun u v =>
    score (fun g h => test (u ^^ g) (v ^^ h) == wanted u v)
  trial false false + trial false true + trial true false + trial true true

theorem scores :
    count (fun a _ => a) (fun a _ => a) = 68 ∧
    count (fun _ b => b) (fun _ b => b) = 68 ∧
    count (fun a b => a || b) (fun a b => a ^^ b) = 48 ∧
    count (fun a b => a ^^ b) (fun a b => a ^^ b) = 56 ∧
    2 * (2 * 68 - 80)^2 + (2 * 48 - 80)^2 > 80^2 ∧
    2 * 111^2 + 31^2 > 160^2 := by decide +kernel

end Masks
end Renewal


namespace Renewal.Train

def phase (lane : Bool) (t : Int) := t + (if lane then (18:Int) else 0)

def reader (lane : Bool) : Int := if lane then -9 else -3

def tooth (q : Bool) (t : Int) : Prop := t = -1 ∨ t = 17 ∨ (t = 35 ∧ q = false)

instance (q : Bool) (t : Int) : Decidable (tooth q t) := by unfold tooth; infer_instance

def marks : List Bool → Int → Prop
  | [], _ => False
  | q::qs, t => tooth q t ∨ marks qs (t-72)

def epoch : List Bool → Int → Prop
  | [], _ => False
  | _::qs,t => t = -1 ∨ epoch qs (t-72)

theorem ticks_before (qs : List Bool) (t : Int) (h : marks qs t) : -1 ≤ t := by
  induction qs generalizing t with
  | nil => exact False.elim h
  | cons q qs ih =>
    rcases h with h|h
    · unfold tooth at h
      omega
    have := ih _ h
    omega

set_option maxHeartbeats 4000000 in
theorem ticks_finite : ∀ x y q lane : Bool, ∀ k : Fin 45,
    let t := (k.val:Int)+3*reader lane+4
    duo ⟨x,y,q⟩ t (reader lane) = -2 ↔ tooth q (phase lane t) := by decide +kernel

theorem ticks_one (d : Shot) (lane : Bool) (t : Int) :
    duo d t (reader lane) = -2 ↔ tooth d.q (phase lane t) := by
  by_cases g : -48 ≤ 3*reader lane-t ∧ 3*reader lane-t ≤ -4
  · obtain ⟨x,y,q⟩ := d
    have f := ticks_finite x y q lane ⟨(t-3*reader lane-4).toNat,by omega⟩
    simp only at f
    rwa [show ((t-3*reader lane-4).toNat:Int)+3*reader lane+4=t by omega] at f
  have z : duo d t (reader lane) = 0 := by
    by_cases a : duo d t (reader lane) = 0
    · exact a
    exact False.elim (g (duo_support a))
  rw [z]
  unfold tooth phase
  unfold reader at g
  split at g <;> split <;> first | omega | contradiction

theorem ticks (ds : List Shot) (lane : Bool) (t : Int) :
    belt ds t (reader lane) = -2 ↔ marks (ds.map Shot.q) (phase lane t) := by
  induction ds generalizing t with
  | nil => simp [belt,marks]
  | cons d ds ih =>
    rw [belt,List.map_cons,marks,← ticks_one,show phase lane t-72=phase lane (t-72) by
      unfold phase; omega,← ih]
    by_cases z : duo d t (reader lane) = 0
    · omega
    have h := separate_belt z ds (reader lane) (by omega)
    omega

/-- The older marking on the second lane checks the separation of the two incoming packets. -/
def ready (r : Int → Int → Int) (lane : Bool) (t : Int) : Prop :=
  r t (reader lane) = -2 ∧
  if lane then r (t-18) (reader lane) = -2 ∧ r (t-36) (reader lane) ≠ -2
  else r (t-18) (reader lane) ≠ -2

theorem clear_early (qs : List Bool) (t : Int) (h : t < -1) : ¬ marks qs t :=
  fun g => (Int.not_le.mpr h) (ticks_before qs t g)

theorem clock0 (qs : List Bool) (t : Int) :
    (marks qs t ∧ ¬marks qs (t-18)) ↔ epoch qs t := by
  induction qs generalizing t with
  | nil => simp [marks,epoch]
  | cons q qs ih =>
    rw [marks,marks,epoch,← ih,show t-18-72=t-72-18 by omega]
    unfold tooth
    by_cases h : t ≤ 53
    · simp only [clear_early qs (t-72) (by omega),clear_early qs (t-72-18) (by omega)]
      simp
      constructor <;> intro k <;> omega
    have n : t ≠ -1 := by omega
    have g : t-18 ≠ 35 := by omega
    simp [n,g,show t≠17 by omega,show t≠35 by omega,show t-18 ≠ -1 by omega,
      show t-18≠17 by omega]

theorem clock1 (qs : List Bool) (t : Int) :
    (marks qs (t+18) ∧ marks qs t ∧ ¬marks qs (t-18)) ↔ epoch qs t := by
  induction qs generalizing t with
  | nil => simp [marks,epoch]
  | cons q qs ih =>
    rw [marks,marks,marks,epoch,← ih,show t-18-72=t-72-18 by omega,
        show t+18-72=t-72+18 by omega]
    unfold tooth
    by_cases h : t ≤ 53
    · simp only [clear_early qs (t-72) (by omega),clear_early qs (t-72-18) (by omega)]
      simp
      constructor <;> intro k <;> omega
    simp [show t ≠ -1 by omega,show t-18≠35 by omega,show t≠17 by omega,
      show t≠35 by omega,show t-18 ≠ -1 by omega,show t-18≠17 by omega,
      show t+18 ≠ -1 by omega,show t+18 ≠ 17 by omega,show t+18 ≠ 35 by omega]

theorem synchronized (ds : List Shot) (lane : Bool) (t : Int) :
    ready (belt ds) lane t ↔ epoch (ds.map Shot.q) t := by
  cases lane
  · simp [ready,Ne,ticks,phase,clock0]
  simp [ready,Ne,ticks,phase,show t-36+18=t-18 by omega, clock1]

end Renewal.Train
