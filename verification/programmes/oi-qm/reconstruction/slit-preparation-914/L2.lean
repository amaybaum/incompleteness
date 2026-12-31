import Std

namespace SlitScreen

/- Integer dot products over the fixed eight-step dependency cone only.
One base-2^40 digit per contact, storing the signed value plus 32768. -/
def bit (i : Nat) := (1 : Nat) <<< (40*i)
def stripe (n s : Nat) := (bit (n*s)-1) / (bit s-1)
def ones := stripe (19*17*19) 1
def origin := 9 + 8*19 + 8*323
def surface := bit (origin-4-4*19) * stripe 9 1 * stripe 9 19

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

def record {α : Type} (project : Nat → α) (sheet x a : Nat) :=
  let p := 32768*ones + sheet
  let u := p + a*bit (origin-323-1+x)
  let v := contact p u
  let w := contact u v
  let r := contact v w
  let s := contact w r
  let t := contact r s
  let h := contact s t
  let k := contact t h
  let m := contact h k
  [project u, project v, project w, project r, project s, project t, project h, project k, project m]

def reads := record screen
def hole := record (fun u => digit u (origin-1))

def L := surface - bit (origin-1)
def B := L - bit (origin+1)
def R := surface - bit (origin+1)

-- The scalar rule is #1939 L2, with the same signed reduction.
def center (s : Int) := (s+32768)%65536 - 32768
def g (s : Int) := (s+1)/3

/-- One digit of the calculation, including exact division and signed wrapping.
s is the sum of six offset inputs and p the offset lag. -/
theorem scalar (s p : Int) (hs : 0 ≤ s) (ht : s ≤ 393210)
    (hp : 0 ≤ p) (hq : p ≤ 65535) :
    let w := (s+1)*349526
    let q := w/1048576
    0 ≤ w ∧ w < 2^40 ∧ 0 ≤ q ∧ q < 131072 ∧
    0 ≤ q+65536-p ∧ q+65536-p < 2^40 ∧
    (q+65536-p)%65536 - 32768 = center (g (s-196608) - (p-32768)) := by
  unfold center g
  have h : (s+1)*349526/1048576 = (s-196608+1)/3 + 65536 := by omega
  omega

abbrev Row := Int × Int × Int
def z : Row := (0,0,0)
def silent := [z,z,z,z,z,z,z,z,z]
def west := [z,z,z,z,z,((-1:Int),0,0),(0,(-1:Int),0),z,z]
def east := [z,z,z,z,z,(0,0,(-1:Int)),(0,(-1:Int),0),z,z]
def high (l c r : Int) : List Row :=
  [z,z,z,(0,1,0),(1,0,1),z,(l,0,r),(0,c,0),(-l,0,-r)]

/-- Ordered by vacancy, W, W-, W+, H. The coordinate argument is x+1. -/
def menu (a : Nat) :=
  (reads a 1 0, reads a 1 2, reads a 0 2, reads a 2 2, reads a 1 29)

theorem both : menu B = (silent, silent, west, east, high 1 2 1) := by rfl
theorem left : menu L = (silent, silent, west, silent, high 0 1 1) := by rfl
theorem right : menu R = (silent, silent, silent, east, high 1 1 0) := by rfl
theorem closed : menu surface = (silent, silent, silent, silent, high 1 1 1) := by rfl
theorem bare : menu 0 = (silent, silent, silent, silent, high 1 1 1) := by rfl

#print axioms scalar
#print axioms both
#print axioms left
#print axioms right
#print axioms closed
#print axioms bare

def aperture (a : Nat) :=
  (hole a 1 0, hole a 1 2, hole a 0 2, hole a 2 2, hole a 1 29)

theorem survivor :
    let a : List Int := [0,1,0,-2,-1,0,2,1,0]
    let p : List Int := [0,2,0,-2,-1,0,2,0,0]
    let q : List Int := [0,1,0,-2,-1,1,2,1,0]
    aperture L = (a,[0,1,1,-2,-2,0,0,1,1],p,q,[0,1,7,-2,-4,0,1,1,0]) ∧
    aperture B = (a,[0,1,0,-2,-1,0,1,1,0],p,q,[0,1,6,-2,-3,0,1,1,-1]) := by
  exact ⟨rfl, rfl⟩

#print axioms survivor

def sum (u i : Nat) : Int := Int.ofNat (((six u) >>> (40*i)) &&& 524287) - 196608

def jump (s a lag : Int) := g (s+a) - g s - lag
def carry (s a b c : Int) := ((s+1)%3 + a%3 + b%3 - c%3)/3

/-- Signed, unwrapped increments at L,R,B,C with neighbour changes
a,b,a+b-c,c and lag changes i,j,k,l. Taking c=l=0 tests simple addition. -/
theorem compatible (s t u v a b c i j k l : Int) :
    jump u (a+b-c) k - jump s a i - jump t b j + jump v c l = 0 ↔
      carry u a b c - carry s a 0 0 - carry t b 0 0 + carry v c 0 0 = k-i-j+l := by
  have h (r x y w : Int) :
      g (r+(x+y-w)) - g r = x/3 + y/3 - w/3 + carry r x y w := by
    unfold g carry
    omega
  have h1 := h s a 0 0
  have h2 := h t b 0 0
  have h3 := h u a b c
  have h4 := h v c 0 0
  simp only [Int.add_zero, Int.sub_zero] at h1 h2 h4
  unfold jump
  omega

/-- Incoming sum, new value at the covered centre (t=2)
and its immediate downstream neighbour (t=3). -/
def early (a mag : Nat) :=
  let p := record id a 0 mag
  let i := origin
  (sum (p.getD 1 0) i, digit (p.getD 2 0) i,
   sum (p.getD 2 0) (i+323), digit (p.getD 3 0) (i+323))

theorem first :
    (early surface 0, early surface 2) = ((0,-1,-1,0),(2,0,0,0)) ∧
    (early L 0, early L 2) = ((1,-1,-1,0),(3,0,1,0)) ∧
    (early R 0, early R 2) = ((1,-1,-1,0),(3,0,0,0)) ∧
    (early B 0, early B 2) = ((2,0,0,0),(4,0,1,0)) := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- At t=5 the centre read's incoming sum and parent below it.
At the positive exit the lag, incoming sum and result for t=6.
Finally the sum at the positive read feeding t=7. -/
def late (a mag : Nat) :=
  let p := record id a 0 mag
  let i := origin+323
  (sum (p.getD 5 0) (i+323), digit (p.getD 5 0) i,
   digit (p.getD 4 0) (i+1), sum (p.getD 5 0) (i+1), digit (p.getD 6 0) (i+1),
   sum (p.getD 6 0) (i+324))

theorem meet :
    (late L 0, late L 2) = ((-1,-1,0,0,0,0),(-2,-1,0,0,0,-1)) ∧
    (late R 0, late R 2) = ((-1,-1,-1,-4,0,0),(-1,-1,-1,-1,1,1)) ∧
    (late B 0, late B 2) = ((-1,-1,-1,-4,0,0),(-2,-1,-1,-1,1,0)) := by
  exact ⟨rfl, rfl, rfl⟩

#print axioms compatible
#print axioms first
#print axioms meet
end SlitScreen
