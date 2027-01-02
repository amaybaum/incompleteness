import StripeBins
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

namespace StripeWake
namespace Bins

def firstRow : Nat := 3*unit + put 144 1 - put 148 2
def secondRow : Nat := 3*unit

def sends (a b : Bool) (n : Nat) :=
  if n == 0 then put 124 1 + put 126 1 + put 130 1 + put 132 1
  else if n == 1 then put 125 (1-a.toNat) + put 131 (1-b.toNat)
  else if n == 4 then put 124 1 + put 126 7 + put 130 1 + put 132 7
  else 0

def atPos (x : Nat) (w : Int) := lane x (w+128).toNat

def gateCode (a b : Bool) : Nat :=
  if a then (if b then 4 else 2) else (if b then 3 else 5)

def watch (a b : Bool) (x n : Nat) : Bool :=
  (if n == 10 then atPos x 0 == 4-a.toNat && atPos x 6 == 4-b.toNat else true) &&
  (if n == 28 then atPos x 6 == 4-a.toNat else true) &&
  (if n ≥ 184 then
     atPos x (-14) == atPos x 6 && atPos x (-13) == atPos x 7 &&
     atPos x 41 == atPos x 21 && atPos x 42 == atPos x 22 else true) &&
  (if (n ≥ 103 && n%20 == 3) then atPos x 17 == 4 else true) &&
  (if (n ≥ 104 && n%20 == 4) then
     atPos x 16 == gateCode a b && atPos x 18 == 4 else true)

def run (a b : Bool) : Nat → Nat × Nat × Bool
| 0 => (firstRow,secondRow,true)
| n+1 =>
  let old := run a b n
  let y := tick old.1 old.2.1 (sends a b n)
  (old.2.1, y, old.2.2 && small old.1 && watch a b old.1 n)

def pack (a b : Bool) (n : Nat) := (run a b n).1

theorem verified : ∀ a b : Bool, (run a b 244).2.2 = true := by
  decide +kernel

theorem cross : ∀ a b : Bool, ∀ n : Fin 2, ∀ j : Fin 296,
    view (pack a b (244+n.val)) ((j.val:Int)-148) =
      expand (view (pack a b (184+n.val))) ((j.val:Int)-148) := by
  decide +kernel

theorem initOK : tight firstRow ∧ tight secondRow ∧
    ∀ k : Fin 256, (lane firstRow k.val : Int) = start ((k.val:Int)-128) ∧
         lane secondRow k.val = 3 := by
  unfold tight
  decide +kernel

theorem driveOK : ∀ a b : Bool, ∀ n : Fin 5,
    tight (sends a b n.val) ∧
    ∀ k : Fin 256, (lane (sends a b n.val) k.val : Int) =
       cmd a b n.val ((k.val:Int)-128) % 8 := by
  unfold tight
  decide +kernel

end Bins
end StripeWake
