import StripeStore
set_option maxHeartbeats 1000000

/-!
Given advance orientation, only a positional two-symbol load at
physical -3 is driven. The two initial slices include the passive
receiver. No steering delivery at physical zero is needed.
-/
namespace StripeWake
namespace Preset
open Bins

def pulse (x : Bool) (c w : Int) : Int :=
  if x then (if w = c-2 then -1 else 0) else (if w = c then 1 else 0)

def load (a b : Bool) (n : Nat) (w : Int) : Int :=
  if n = 1 then pulse a (-3) w + pulse b 3 w else 0

def extra (a b : Bool) (n : Nat) (w : Int) : Int :=
  if n = 0 then (if w = -4 ∨ w = 2 then -2 else 0)
  else if n = 1 then (if w = -5 ∨ w = 1 then 1 else 0)
  else if n = 2 then cmd a b 4 w
  else if n = 3 then (if w = -5 then -(a.toNat:Int)
    else if w = 1 then -(b.toNat:Int) else 0)
  else if n = 4 then -cmd a b 4 w
  else 0

def prepared (a b : Bool) (n : Nat) (w : Int) := path a b n w + extra a b n w
def packed (a b : Bool) (n : Nat) (w : Int) :=
  view (pack a b n) w + extra a b n w

theorem far (a b : Bool) (n : Nat) (w : Int) (h : w < -5 ∨ 5 < w) :
    extra a b n w = 0 ∧ load a b n w = 0 ∧ cmd a b n w = 0 := by
  simp [extra,cmd,load,pulse,show w ≠ -5 by omega,show w ≠ -4 by omega,
    show w ≠ -3 by omega,show w ≠ -2 by omega,show w ≠ 1 by omega,
    show w ≠ 2 by omega,show w ≠ 3 by omega,show w ≠ 4 by omega]

theorem later (a b : Bool) (n : Nat) (h : n ≥ 5) :
    prepared a b n = path a b n := by
  funext w
  simp [prepared,extra,show n ≠ 0 by omega,show n ≠ 1 by omega,show n ≠ 2 by omega,
    show n ≠ 3 by omega,show n ≠ 4 by omega]

theorem smallCheck : ∀ a b : Bool, ∀ n : Fin 5, ∀ k : Fin 13,
    let w := (k.val:Int) - 6
    0 ≤ packed a b n.val w ∧ packed a b n.val w ≤ 6 ∧
    packed a b (n.val+2) w =
      step (packed a b n.val) (packed a b (n.val+1)) (load a b n.val) w := by
  decide +kernel

theorem near (a b : Bool) (n : Nat) (w : Int) (hn : n < 5) (hw : -6 ≤ w ∧ w ≤ 6) :
    (0 ≤ prepared a b n w ∧ prepared a b n w ≤ 6) ∧
    prepared a b (n+2) w = step (prepared a b n) (prepared a b (n+1)) (load a b n) w := by
  have he : ∀ m, m ≤ 6 → prepared a b m = packed a b m := by
    intro m hm
    funext z
    unfold prepared packed
    rw [(represents _ _ _ (by omega)).1]
  rw [he n (by omega),he (n+1) (by omega),he (n+2) (by omega)]
  have h := smallCheck a b ⟨n,hn⟩ ⟨(w+6).toNat,by omega⟩
  dsimp only at h
  rw [show (((w+6).toNat:Int)-6) = w by omega] at h
  exact ⟨⟨h.1,h.2.1⟩,h.2.2⟩

theorem bounded (a b : Bool) (n : Nat) : valid (prepared a b n) := by
  intro w
  have h := (eternal _ (checked a b) (free a b) n).1 w
  by_cases hn : n < 5
  · by_cases hw : -6 ≤ w ∧ w ≤ 6
    · exact (near a b n w hn hw).1
    unfold prepared
    rw [(far a b n w (by omega)).1,Int.add_zero]
    exact h
  rw [later _ _ _ (by omega)]
  exact h

theorem assemble (a b : Bool) (n : Nat) :
    prepared a b (n+2) = step (prepared a b n) (prepared a b (n+1)) (load a b n) := by
  by_cases hn : n < 5
  · funext w
    by_cases hw : -6 ≤ w ∧ w ≤ 6
    · exact (near a b n w hn hw).2
    have u := far a b n w (by omega)
    have eq := congrFun (recurrence a b n) w
    unfold step at eq
    unfold step prepared
    rw [(far a b (n+2) w (by omega)).1,u.1,u.2.1,
        (far a b (n+1) (w-1) (by omega)).1,(far a b (n+1) (w+1) (by omega)).1]
    rw [u.2.2] at eq
    simp only [Int.add_zero]
    exact eq
  have hl : load a b n = blank := by
    funext z
    simp [load,blank,show n ≠ 1 by omega]
  rw [later _ _ (n+2) (by omega),later _ _ n (by omega),later _ _ (n+1) (by omega),
      hl, free _ _ _ (by omega)]

def input (a b : Bool) : Field := fun n i j w => paint (load a b n w) i j

theorem passive (a b : Bool) : Law (liftField (prepared a b)) (input a b) := by
  intro n i j w
  have h₁ := bounded a b (n+2) w
  have h₂ := cancel (prepared a b (n+1) w - 3) i j
  have h₃ := congrFun (assemble a b n) w
  unfold step cell at h₃
  unfold neighbours liftField input
  have hp : ∀ x, paint x i j = if (i+j)%4 = 0 then if j%2 = 0 then x else -x else 0 :=
    fun _ => rfl
  simp only [hp]
  split <;> first | (split <;> omega) | omega

def setup (a b r : Bool) := mirror r (liftField (prepared a b))

theorem independent (a b u v r : Bool) :
    setup a b r 0 = setup u v r 0 ∧ setup a b r 1 = setup u v r 1 := by
  constructor <;> rfl

theorem afterLoad (a b r : Bool) (x : Field) (h : Law x (mirror r (input a b)))
    (x₀ : x 0 = setup a b r 0) (x₁ : x 1 = setup a b r 1)
    (n : Nat) (hn : n ≥ 5) : x n = apparatus a b r n := by
  rw [(unique _ _ _ h (mirrorLaw r _ _ (passive a b)) x₀ x₁ n).1]
  funext i j w
  simp only [mirror,apparatus,liftField,later a b n hn]

end Preset
end StripeWake
