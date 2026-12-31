import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace OrderedStarts

/- The digit encoding, contacts and projection are from L2 and L4.
   The field changes only at the two initially prepared source contacts. -/
def bit (i : Nat) := (1 : Nat) <<< (40*i)
def stripe (n s : Nat) := (bit (n*s)-1) / (bit s-1)
def ones := stripe (19*17*19) 1
def origin := 9 + 8*19 + 8*323
def C := bit (origin-4-4*19) * stripe 9 1 * stripe 9 19
def L := C - bit (origin-1)
def R := C - bit (origin+1)
def B := L - bit (origin+1)

def six (u : Nat) :=
  (u <<< 40) + (u >>> 40) + (u <<< (40*19)) + (u >>> (40*19)) +
  (u <<< (40*323)) + (u >>> (40*323))

def contact (p u : Nat) :=
  let q := (((six u + ones) * 349526) >>> 20) &&& (131071*ones)
  (q + 65536*ones - p) &&& (65535*ones)

def digit (u i : Nat) : Int := Int.ofNat ((u >>> (40*i)) &&& 65535) - 32768

def screen (u : Nat) :=
  let x := origin + 2*323
  (digit u (x-1), digit u x, digit u (x+1))

inductive Shot | vacant | W | H | west | east
open Shot

def patch (i : Nat) : Shot → Nat
  | vacant => 0
  | W => 2*bit i
  | H => 29*bit i
  | west => 2*bit (i-1)
  | east => 2*bit (i+1)

def reads (sheet : Nat) (a b : Shot) :=
  let p := 32768*ones + sheet
  let u := p + patch (origin-323) a + patch (origin-3*323) b
  let v := contact p u
  let w := contact u v
  let r := contact v w
  let s := contact w r
  let t := contact r s
  let h := contact s t
  let k := contact t h
  let m := contact h k
  (screen u, screen v, screen w, screen r, screen s, screen t, screen h, screen k, screen m)

abbrev Row := Int × Int × Int
abbrev Trace := Row × Row × Row × Row × Row × Row × Row × Row × Row
def z : Row := (0,0,0)
def m : Row := (0,1,0)
def f : Row := (1,0,1)
def x : Row := (-1,0,0)
def y : Row := (0,0,-1)
def d : Row := (0,2,0)

/-- Five tails and five leads, both in order vacant, W, west, east, H. -/
def group (s : Nat) (a : Shot) :=
  let r := reads s a
  (r vacant, r W, r west, r east, r H)

def panel (s : Nat) :=
  let g := group s
  (g vacant, g W, g west, g east, g H)

/-- Base trace, repeated on all four non-H tails, and the H tail. -/
def tails (a b : Trace) := (a,a,a,a,b)
def quiet : Trace := (z,z,z,z,z,z,z,z,z)
def late : Trace := (z,z,z,z,z,z,z,z,f)
def weak (v e : Row) : Trace := (z,z,z,z,z,v,(0,-1,0),z,e)
def lifted (r s t u : Row) : Trace := (z,z,z,m,f,r,s,t,u)
def masked := lifted z f d z

def silent := tails quiet quiet
def ends := tails quiet late
def side (v : Row) := tails (weak v z) (weak v f)
def closedBase := lifted z f m (-1,0,-1)

theorem closed :
    panel C = (ends,silent,ends,ends,tails closedBase masked) := by rfl

theorem left :
    panel L = (ends,silent,side x,ends,tails (lifted z (0,0,1) m y) masked) := by rfl

theorem right :
    panel R = (ends,silent,ends,side y,tails (lifted z (1,0,0) m x) masked) := by rfl

theorem both :
    panel B = (ends,ends,side x,side y,tails (lifted z f d (-1,0,-1)) masked) := by rfl

theorem bare :
    panel 0 = (silent,silent,silent,silent,tails closedBase (lifted m f m z)) := by rfl

#print axioms closed
#print axioms left
#print axioms right
#print axioms both
#print axioms bare

/-- Through sample 6, hence settled by action 8. -/
def charge (w : Trace) : Row :=
  let (a,b,c,h,i,j,k,_,_) := w
  let sum := fun q : Row → Int =>
    (q a)^2 + (q b)^2 + (q c)^2 + (q h)^2 + (q i)^2 + (q j)^2 + (q k)^2
  (sum (·.1), sum (·.2.1), sum (·.2.2))

theorem settled :
    (charge quiet, charge late, charge (weak x z), charge (weak x f),
      charge (weak y z), charge (weak y f), charge closedBase,
      charge (lifted z (0,0,1) m y), charge (lifted z (1,0,0) m x),
      charge (lifted z f d (-1,0,-1)), charge masked, charge (lifted m f m z)) =
    (z,z,(1,1,0),(1,1,0),(0,1,1),(0,1,1),(2,1,2),
      (1,1,2),(2,1,1),(2,1,2),(2,1,2),(2,2,2)) := by rfl

/-- The analytical bridge in S4 identifies these tests with the existence
    of competing sites somewhere in the ordered menu. -/
def rival (k g : ℝ) : Prop :=
  g ≤ 1 - 2*k ∨ g ≤ 1 - 3*k ∨ g ≤ 2 - 5*k ∨ g ≤ 3 - 8*k ∨
    ((g ≤ 1 - k ∨ g ≤ 2 - 5*k) ∧ g ≤ 3 - 6*k)

theorem exclusion (k g : ℝ) (hg : 0 < g) :
    ¬ rival k g ↔ 3 - 8*k < g ∧ (1 - k < g ∨ 3 - 6*k < g) := by
  unfold rival
  constructor
  · intro h
    refine ⟨lt_of_not_ge (fun e => h (.inr (.inr (.inr (.inl e))))), ?_⟩
    by_cases e : g ≤ 1 - k
    · exact Or.inr (lt_of_not_ge (fun f => h (.inr (.inr (.inr (.inr ⟨.inl e, f⟩))))))
    · exact Or.inl (lt_of_not_ge e)
  · rintro ⟨h, u | u⟩ <;>
      rintro (e | e | e | e | ⟨e | e, d⟩) <;> linarith

/-- Silent shifted first pulse, responding to a second local unit
    at total four, with the whole menu excluding competitors. -/
theorem later (k : ℝ) :
    (∃ g : ℝ, 0 < g ∧ ¬ rival k g ∧ 1 - k < g ∧ g ≤ 2 - 4*k) ↔
    1/4 < k ∧ k < 1/3 := by
  constructor
  · rintro ⟨g,hg,h,early,lateHit⟩
    have lower := ((exclusion k g hg).mp h).1
    constructor <;> linarith
  · rintro ⟨l,r⟩
    have pos : 0 < 2 - 4*k := by linarith
    refine ⟨_,pos,(exclusion _ _ pos).mpr ?_,by linarith,le_rfl⟩
    exact ⟨by linarith, Or.inl (by linarith)⟩

/-- Even redistributing real flank charges cannot rescue two flank
    crossings while retaining both the settled total and a unit centre. -/
theorem centre (k g l c r : ℝ) (hg : 0 < g) (safe : ¬ rival k g)
    (total : l + c + r = 2) (hl : g ≤ l + 1 - 4*k) (hr : g ≤ r + 1 - 4*k) :
    c < 1 := by
  have bound : 3 - 8*k < g :=
    lt_of_not_ge (fun e => safe (.inr (.inr (.inr (.inl e)))))
  linarith only [bound, total, hl, hr, hg]

#print axioms settled
#print axioms exclusion
#print axioms later
#print axioms centre

end OrderedStarts
