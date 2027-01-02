import Std

/-!
Positive stripe digits represented directly. At n = 0,1 the physical
times are -6,-5. The drive indexed n contributes at n+2. The transverse
copies are defined on the integer lattice and are four-periodic.
-/
namespace StripeWake

abbrev Row := Int → Int
abbrev Trace := Nat → Row
abbrev Field := Nat → Int → Int → Int → Int

def cell (x y u v : Int) : Int := ((13 + u + v) / 3 - x + y) % 8

def step (x z y : Row) : Row := fun w => cell (x w) (y w) (z (w-1)) (z (w+1))

def blank : Row := fun _ => 0

def start : Row := fun w =>
  if w = 16 then 4 else if w = 20 then 1 else 3

def cmd (a b : Bool) (n : Nat) (w : Int) : Int :=
  if n = 0 then
    if w = -4 ∨ w = -2 ∨ w = 2 ∨ w = 4 then 1 else 0
  else if n = 1 then
    if w = -3 then 1-(a.toNat : Int) else if w = 3 then 1-(b.toNat : Int) else 0
  else if n = 4 then
    if w = -4 ∨ w = 2 then 1 else if w = -2 ∨ w = 4 then -1 else 0
  else 0

def history (a b : Bool) : Nat → Row × Row
| 0 => (start, fun _ => 3)
| n+1 =>
  let p := history a b n
  (p.2, step p.1 p.2 (cmd a b n))

def path (a b : Bool) (n : Nat) : Row := (history a b n).1

theorem recurrence (a b : Bool) (n : Nat) :
    path a b (n+2) = step (path a b n) (path a b (n+1)) (cmd a b n) := by
  rfl

theorem free (a b : Bool) (n : Nat) (h : n ≥ 5) :
    path a b (n+2) = step (path a b n) (path a b (n+1)) blank := by
  rw [recurrence]
  have he : cmd a b n = blank := by
    funext w
    simp [cmd,blank,show n ≠ 0 by omega,show n ≠ 1 by omega,show n ≠ 4 by omega]
  rw [he]

def offset (z : Int) : Int := if z ≤ -14 then z+20 else if 42 ≤ z then z-20 else z
def expand (x : Row) : Row := fun z => x (offset z)

def seam (x : Row) : Prop :=
  x (-14) = x 6 ∧ x (-13) = x 7 ∧ x 41 = x 21 ∧ x 42 = x 22

def valid (x : Row) : Prop := ∀ z, 0 ≤ x z ∧ x z ≤ 6

theorem repeatSeam (x : Row) (h : seam x) : seam (expand x) := by
  unfold seam expand offset
  exact ⟨rfl,h.2.1,h.2.2.1,rfl⟩

theorem nextAxis (x : Row) (hx : seam x) (z : Int) :
    expand x (z+1) = x (offset z+1) := by
  rcases hx with ⟨_,l,_,r⟩
  by_cases h : z = -14
  · subst z
    exact l
  by_cases g : z = 41
  · subst z
    exact r.symm
  unfold expand
  congr 1
  unfold offset
  repeat' first | omega | split

theorem prevAxis (x : Row) (hx : seam x) (z : Int) :
    expand x (z-1) = x (offset z-1) := by
  rcases hx with ⟨l,_,r,_⟩
  by_cases h : z = -13
  · subst z
    exact l.symm
  by_cases g : z = 42
  · subst z
    exact r
  unfold expand
  congr 1
  unfold offset
  repeat' first | omega | split

theorem commute (p q : Row) (h : seam q) :
    step (expand p) (expand q) blank = expand (step p q blank) := by
  funext z
  simp only [step,nextAxis _ h,prevAxis _ h]
  rfl

structure Check (f : Trace) : Prop where
  safe : ∀ n, n < 244 → valid (f n)
  seamOK : ∀ n, 184 ≤ n → n < 244 → seam (f n)
  first : f 244 = expand (f 184)
  second : f 245 = expand (f 185)

/-- Advance a checked finite prefix to arbitrary time on both open ends. -/
theorem eternal (f : Trace) (h : Check f)
    (hf : ∀ n, n ≥ 5 → f (n+2) = step (f n) (f (n+1)) blank) (n : Nat) :
    valid (f n) ∧ (184 ≤ n → seam (f n) ∧ f (n+60) = expand (f n)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have sv : valid (f n) ∧ (184 ≤ n → seam (f n)) := by
      by_cases l : n < 244
      · exact ⟨h.safe n l, fun k => h.seamOK n k l⟩
      obtain ⟨s,r⟩ := ih (n-60) (by omega)
      have e := (r (by omega)).2
      rw [Nat.sub_add_cancel (by omega)] at e
      rw [e]
      exact ⟨fun z => s (offset z), fun _ => repeatSeam _ (r (by omega)).1⟩
    refine ⟨sv.1, fun k => ⟨sv.2 k, ?_⟩⟩
    by_cases u : n = 184
    · subst n
      exact h.first
    by_cases v : n = 185
    · subst n
      exact h.second
    obtain ⟨m,he,hm⟩ : ∃ m, n = m+2 ∧ 184 ≤ m := ⟨n-2,by omega,by omega⟩
    subst n
    have a := ((ih m (by omega)).2 hm).2
    have ⟨s,b⟩ := (ih (m+1) (by omega)).2 (by omega)
    rw [show m+2+60=m+60+2 by omega,hf (m+60) (by omega),
        show m+60+1=m+1+60 by omega,a,b,commute _ _ s,hf m (by omega)]

def paint (x i j : Int) :=
  if (i+j)%4 = 0 then if j%2 = 0 then x else -x else 0

def liftField (f : Trace) : Field :=
  fun n i j w => 3 + paint (f n w - 3) i j

def drive (a b : Bool) : Field := fun n i j w => paint (cmd a b n w) i j

def neighbours (z : Field) (n : Nat) (i j w : Int) :=
  z n i (j-1) w + z n i (j+1) w + z n (i-1) j w + z n (i+1) j w +
  z n i j (w-1) + z n i j (w+1)

def Law (z d : Field) : Prop :=
  ∀ n i j w, z (n+2) i j w = ((1 + neighbours z (n+1) i j w)/3 -
    z n i j w + d n i j w) % 8

theorem cancel (x i j : Int) :
    paint x i (j-1) + paint x i (j+1) + paint x (i-1) j + paint x (i+1) j = 0 := by
  unfold paint
  rw [show i+(j-1)=i-1+j by omega, show i+(j+1)=i+1+j by omega]
  by_cases h : j%2 = 0
  · simp [h,show (j-1)%2 ≠ 0 by omega,show (j+1)%2 ≠ 0 by omega]
    split <;> split <;> omega
  · simp [h,show (j-1)%2 = 0 by omega,show (j+1)%2 = 0 by omega]
    split <;> split <;> omega

theorem fieldRule (a b : Bool) (h : ∀ n, valid (path a b n)) :
    Law (liftField (path a b)) (drive a b) := by
  intro n i j w
  have h₁ := h (n+2) w
  have h₂ := cancel (path a b (n+1) w - 3) i j
  have h₃ : path a b (n+2) w =
      ((13 + path a b (n+1) (w-1) + path a b (n+1) (w+1)) / 3 -
        path a b n w + cmd a b n w) % 8 := by rfl
  unfold neighbours liftField drive
  have hp : ∀ x, paint x i j = if (i+j)%4 = 0 then if j%2 = 0 then x else -x else 0 :=
    fun _ => rfl
  simp only [hp]
  split <;> first | (split <;> omega) | omega
end StripeWake
