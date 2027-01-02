import StripeReader
namespace StripeWake
open Bins

theorem physical (a b : Bool) :
    Law (liftField (path a b)) (drive a b) :=
  fieldRule a b (fun n => (eternal _ (checked a b) (free a b) n).1)

theorem advance (a b : Bool) (n : Nat) (hn : 184 ≤ n) :
    path a b (n+60) = expand (path a b n) :=
  ((eternal _ (checked a b) (free a b) n).2 hn).2

theorem visits (a b : Bool) :
    path a b 10 0 = 4-(a.toNat:Int) ∧ path a b 10 6 = 4-(b.toNat:Int) ∧
    path a b 28 6 = 4-(a.toNat:Int) := by
  have x := controls a b 10 (by decide)
  have y := controls a b 28 (by decide)
  simp [watch,atPos] at x y
  rw [(represents _ _ 10 (by decide)).1,(represents _ _ 28 (by decide)).1]
  simp [view]
  have ha : a.toNat ≤ 1 := by cases a <;> decide
  have hb : b.toNat ≤ 1 := by cases b <;> decide
  omega

def code (a b : Bool) := (gateCode a b : Int)

theorem control245 (a b : Bool) (n : Nat) (h : n < 245) :
    watch a b (pack a b n) n = true := by
  have hv : ∀ u v : Bool, (run u v 245).2.2 = true := by decide +kernel
  exact (allPrev _ _ _ _ h (hv a b)).2

theorem memory (a b : Bool) (k : Nat) :
    path a b (103+20*k) 17 = 4 ∧
    path a b (104+20*k) 16 = code a b ∧ path a b (104+20*k) 18 = 4 := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k < 8
    · have o := control245 a b (103+20*k) (by omega)
      have m := control245 a b (104+20*k) (by omega)
      have h₁ : (103+20*k ≥ 103 ∧ (103+20*k)%20 = 3) := by omega
      have h₂ : (104+20*k ≥ 104 ∧ (104+20*k)%20 = 4) := by omega
      simp [watch,atPos,h₁.1,h₁.2] at o
      simp [watch,atPos,h₂.1,h₂.2] at m
      rw [(represents _ _ (103+20*k) (by omega)).1,
          (represents _ _ (104+20*k) (by omega)).1]
      simp [view,code]
      omega
    have prev := ih (k-3) (by omega)
    rw [show 103+20*k=103+20*(k-3)+60 by omega,
        show 104+20*k=104+20*(k-3)+60 by omega,
        advance a b (103+20*(k-3)) (by omega),advance a b (104+20*(k-3)) (by omega)]
    exact prev

def sign (reverse : Bool) (w : Int) := if reverse then -w else w
def mirror (reverse : Bool) (x : Field) : Field :=
  fun n i j w => x n i j (sign reverse w)

theorem mirrorLaw (r : Bool) (x d : Field) (h : Law x d) :
    Law (mirror r x) (mirror r d) := by
  cases r
  · exact h
  intro n i j w
  have e := h n i j (-w)
  simp only [neighbours,mirror,sign,if_true] at e ⊢
  rw [show -(w-1) = -w+1 by omega,show -(w+1) = -w-1 by omega,
      show ∀ p q k : Int, p+q+k=p+k+q by intros;omega]
  omega

theorem unique (x y d : Field) (hx : Law x d) (hy : Law y d)
    (h₀ : x 0 = y 0) (h₁ : x 1 = y 1) (n : Nat) :
    x n = y n ∧ x (n+1) = y (n+1) := by
  induction n with
  | zero => exact ⟨h₀,h₁⟩
  | succ n ih =>
    refine ⟨ih.2,?_⟩
    funext i j w
    rw [hx,hy,ih.1]
    unfold neighbours
    rw [ih.2]

def apparatus (a b reverse : Bool) := mirror reverse (liftField (path a b))

def output (u v : Bool) : Int := if u = v then 3 else 2

def contact (x : Field) (n : Nat) (r : Bool) (m : Int) : Int :=
  ((1 + (neighbours x (n+1) 0 0 (sign r 17) - x (n+1) 0 0 (sign r 16) + m))/3
    - x n 0 0 (sign r 17)) % 8

theorem decode : ∀ a b u v : Bool,
    (code a b = code u v ↔ (a = u ∧ b = v)) ∧
    ((17 + code a b)/3 - 4) % 8 = output a b := by
  unfold output code gateCode
  decide +kernel

theorem atGate (a b r : Bool) (k : Nat) :
    let n := 103+20*k
    let x := apparatus a b r
    x (n+1) 0 0 (sign r 16) = code a b ∧
    x n 0 0 (sign r 17) = 4 ∧
    neighbours x (n+1) 0 0 (sign r 17) = 16 + code a b := by
  have ⟨h,g,j⟩ := memory a b k
  cases r <;>
    simp [apparatus,mirror,liftField,sign,neighbours,paint,h,g,j,
      show ∀ k : Nat, 103 + 20*k + 1 = 104 + 20*k by intro;omega] <;>
    omega

/-- At every designated tick the record is an injective function of the
loads. Exchanging it for any other valid code selects that pair's parity
with every other operand in the original physical context. -/
theorem jointUse (a b r : Bool) (x : Field) (h : Law x (mirror r (drive a b)))
    (x₀ : x 0 = apparatus a b r 0) (x₁ : x 1 = apparatus a b r 1) (k : Nat) :
    let n := 103+20*k
    x (n+1) 0 0 (sign r 16) = code a b ∧
    x (n+2) 0 0 (sign r 17) = output a b ∧
    ∀ u v, contact x n r (code u v) = output u v := by
  have he : x = apparatus a b r := by
    funext m
    exact (unique _ _ _ h (mirrorLaw r _ _ (physical a b)) x₀ x₁ m).1
  subst x
  let n := 103 + 20*k
  have ⟨m,o,total⟩ := atGate a b r k
  refine ⟨m,?_,?_⟩
  · have blankCmd : mirror r (drive a b) n 0 0 (sign r 17) = 0 := by
      have h₀ : n ≠ 0 := by dsimp [n];omega
      have h₁ : n ≠ 1 := by dsimp [n];omega
      have h₄ : n ≠ 4 := by dsimp [n];omega
      simp [mirror,drive,paint,cmd,h₀,h₁,h₄]
    rw [h,o,total,blankCmd,Int.add_zero]
    rw [show 1+(16+code a b) = 17+code a b by omega]
    exact (decode a b a b).2
  intro u v
  unfold contact
  rw [m,o,total]
  rw [show 1+(16+code a b-code a b+code u v) = 17+code u v by omega]
  exact (decode u v a b).2

end StripeWake
