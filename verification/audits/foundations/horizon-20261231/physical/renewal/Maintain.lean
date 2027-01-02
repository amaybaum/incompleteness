import Std
namespace PhysicalMaintenance

-- On the radius-three cone, (x,y,z) is encoded by 400+x+9y+81z.
abbrev Field := Nat → Nat

def old : Nat :=
  674612790500706418146229234104310756777514217123220554676031994063268099840716422621360913661946189923957214050703856631808

def now (b : Bool) : Nat := if b then
  36499524940977561749137132112347763688166036695805326583235053355692447975654569028359251559243498971258411241902204129248347993193197058980778304064611068998536518293282316597177513976707153920
else
  7766844154364176021204935339689165604883008312632016880623196997851170835469654498006522095636408368778189261225624155447890110050694029867158301128513772007209537737064448

def start (bits fault : Nat) : Field := fun i =>
  ((bits >>> i) % 2 + if fault = i then 1 else 0) % 2

def step (a b : Field) (i : Nat) : Nat :=
  let s := b (i+1) + b (i-1) + b (i+9) + b (i-9) + b (i+81) + b (i-81)
  ((s+1)/3 + a i) % 2

def one (b : Bool) (f : Nat) := step (start old f) (start (now b) f)
def two (b : Bool) (f : Nat) := step (start (now b) f) (one b f)
def three (b : Bool) (f : Nat) := step (one b f) (two b f)

def faults : List Nat :=
  [0, 398, 390, 318, 480, 408, 382, 310, 472, 238, 400, 562, 328, 490, 418,
   392, 320, 482, 410, 402, 397, 389, 317, 479, 407, 381, 309, 471, 237,
   399, 561, 327, 489, 417, 373, 301, 463, 229, 391, 553, 157, 319, 481,
   643, 247, 409, 571, 337, 499, 427, 383, 311, 473, 239, 401, 563, 329,
   491, 419, 393, 321, 483, 411, 403]

def ok (b : Bool) (f : Nat) : Bool :=
  two b f 481 == b.toNat && three b f 400 == b.toNat

set_option maxHeartbeats 5000000 in
theorem works (b : Bool) : faults.all (ok b) = true := by
  cases b <;> decide +kernel

theorem maintained (b : Bool) (f : Nat) (h : f ∈ faults) :
    two b f 481 = b.toNat ∧ three b f 400 = b.toNat := by
  have w := List.all_eq_true.mp (works b) f h
  simpa [ok] using w

theorem sameContext (b : Bool) :
    (one b 0 400, two b 0 399, two b 0 391, two b 0 319,
     two b 0 409, two b 0 401) = (1,1,0,1,1,1) := by
  cases b <;> decide +kernel

theorem mediated (b v : Bool) :
    step (one b 0) (fun i => if i=481 then v.toNat else two b 0 i) 400 = v.toNat := by
  cases b <;> cases v <;> decide +kernel

theorem lastFault (a b : Field) (p : Nat) :
    step (fun i => if i=p then (a i+1)%2 else a i) b p ≠ step a b p := by
  simp only [step, ite_true]
  omega

end PhysicalMaintenance
#print axioms PhysicalMaintenance.maintained
#print axioms PhysicalMaintenance.sameContext
#print axioms PhysicalMaintenance.mediated
#print axioms PhysicalMaintenance.lastFault
