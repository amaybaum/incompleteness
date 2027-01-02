import Combined
import Write

/-!
Join the physical readout theorem to the statistical boundary count.
Sampled addresses are fixed relative to the installed direction. The
function X is the complete report path at times 118,138,158,... .
-/
namespace Entry
open StripeWake StripeWake.Bins Write Unified

def freshFor (h : Nat) (x : Path) : Prop :=
  x 0 ≠ x 2 ∧ ∀ i, 2 ≤ i → i ≤ 1+h → x i = x 2

def sample (x : Field) (r : Bool) : Path :=
  fun i => (x (124+20*i) 0 0 (sign r 16)).toNat

theorem change : ∀ a b : Bool,
    (6 - view (pack (!a) (!b) 64) 16).toNat ≠ (word a b).toNat := by
  decide +kernel

theorem before (k : K) (a b r : Bool) (n : Nat) (hn : 71 ≤ n) :
    witness k a b r n 0 0 (sign r 16) = (6 - path (!a) (!b) (n-60) 16) := by
  have h : ¬ n < 71 := by omega
  cases r <;> simp [witness,mirror,liftField,sign,Unified.trace,h,archive,paint] <;> omega

theorem acquired (k : K) (a b r : Bool) (x : Field)
    (h : Law x (mirror r (setting k a b)))
    (start0 : x 0 = witness k a b r 0) (start1 : x 1 = witness k a b r 1) (d : Nat) :
    freshFor d (sample x r) := by
  have result := (delivered k a b r x h start0 start1).2.2.2.2.2
  have good (i : Nat) : sample x r (i+2) = (word a b).toNat := by
    rw [sample, show 124+20*(i+2)=163+20*i+1 by omega,(result i).1]
  have g : sample x r 2 = (word a b).toNat := good 0
  constructor
  · rw [g]
    have e : x 124 = witness k a b r 124 :=
      (unique _ _ _ h (mirrorLaw _ _ _ (lift k a b)) start0 start1 124).1
    have p : x 124 0 0 (sign r 16) = (6 - path (!a) (!b) 64 16) := by
      rw [e]
      exact before k a b r 124 (by decide)
    have pm : sample x r 0 = (6 - view (pack (!a) (!b) 64) 16).toNat := by
      calc
        _ = (6 - path (!a) (!b) 64 16).toNat := congrArg Int.toNat p
        _ = _ := congrArg (fun f => (6-f 16).toNat) (represents (!a) (!b) 64 (by decide)).1
    exact fun he => change a b (pm.symm.trans he)
  intro i hi _
  rw [g,show i=i-2+2 by omega,good]

theorem entry (x : Path) (h : Nat) (e : freshFor h x) :
    Starts x h 0 ∨ Starts x h 1 := by
  by_cases q : x 1 = x 2
  · left
    refine ⟨fun p => e.1 (p.trans q),?_⟩
    intro j lo hi
    by_cases v : j = 1
    · rw [v]
    · exact (e.2 _ (by omega) (by omega)).trans q.symm
  exact Or.inr ⟨q,fun j lo hi => e.2 j lo hi⟩

open Classical in
noncomputable def hit (h : Nat) (x : Path) := if freshFor h x then 1 else 0

theorem sub (h : Nat) (xs : List Path) :
    (xs.map (hit h)).sum ≤ (xs.map (vote h 0)).sum + (xs.map (vote h 1)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have l : hit h x ≤ vote h 0 x + vote h 1 x := by
      by_cases e : freshFor h x
      · rcases entry x h e with g|g
        · simp [hit,e,vote,g]
        · simp [hit,e,vote,g]
      · simp [hit,e]
    simp only [List.map_cons,List.sum_cons]
    omega

theorem rarity (xs : List Path) (h n : Nat) (span : 2 ≤ h)
    (stationary : ∀ i < h, (xs.map (vote h i)).sum = n) :
    h * (xs.map (hit h)).sum ≤ 2*xs.length := by
  have b := sub h xs
  rw [stationary 0 (by omega),stationary 1 (by omega)] at b
  have x := Nat.mul_le_mul_left h b
  rw [Nat.mul_add] at x
  have := window xs h n stationary
  omega

end Entry
