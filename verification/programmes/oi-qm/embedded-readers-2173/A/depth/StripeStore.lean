import StripeUse
set_option maxHeartbeats 2500000

namespace StripeWake
open Bins

def take (x : Row) : Row := fun w => if 15 ≤ w ∧ w ≤ 18 then x w else 3

/-- Zero corresponds to the physical tick 97. -/
def store (a b : Bool) (n : Nat) : Row := take (path a b (103+n))

def phase (a b : Bool) (n : Nat) : Row := take (view (pack a b (103+n%20)))

theorem sameCore : ∀ a b : Bool, ∀ n : Fin 141, ∀ w : Fin 4,
    view (pack a b (103+n.val)) (15+(w.val:Int)) =
      phase a b n.val (15+(w.val:Int)) := by
  decide +kernel

theorem clipped (a b : Bool) (n : Nat) : store a b n = phase a b n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    funext w
    by_cases h : 15 ≤ w ∧ w ≤ 18
    · by_cases hn : n < 141
      · have hh := sameCore a b ⟨n,hn⟩ ⟨(w-15).toNat,by omega⟩
        dsimp only at hh
        rw [show 15+((w-15).toNat:Int) = w by omega] at hh
        unfold store
        rw [(represents _ _ _ (by omega)).1]
        simp only [take,if_pos h]
        exact hh
      have he : store a b n w = store a b (n-60) w := by
        unfold store take
        rw [if_pos h,if_pos h,show 103+n=103+(n-60)+60 by omega,
            advance a b (103+(n-60)) (by omega)]
        unfold expand
        rw [show offset w = w by simp [offset,show ¬w ≤ -14 by omega,show ¬42 ≤ w by omega]]
      rw [he,ih _ (by omega)]
      unfold phase
      rw [show (n-60)%20 = n%20 by omega]
    simp [store,phase,take,h]

theorem repeats (a b : Bool) (n : Nat) : store a b (n+20) = store a b n := by
  rw [clipped,clipped]
  unfold phase
  rw [show (n+20)%20=n%20 by omega]

theorem localTest : ∀ a b : Bool, ∀ n : Fin 20, ∀ w : Fin 6,
    phase a b (n.val+2) (14+(w.val:Int)) =
      step (phase a b n.val) (phase a b (n.val+1)) blank (14+(w.val:Int)) := by
  decide +kernel

theorem storeLaw (a b : Bool) (n : Nat) :
    store a b (n+2) = step (store a b n) (store a b (n+1)) blank := by
  funext w
  by_cases h : 14 ≤ w ∧ w ≤ 19
  · have hh := localTest a b ⟨n%20,by omega⟩ ⟨(w-14).toNat,by omega⟩
    dsimp only at hh
    rw [show 14+((w-14).toNat:Int) = w by omega] at hh
    unfold phase at hh
    rw [Nat.mod_mod,show (n%20+1)%20=(n+1)%20 by omega,
        show (n%20+2)%20=(n+2)%20 by omega] at hh
    rw [clipped,clipped,clipped]
    exact hh
  unfold store step take
  rw [if_neg (show ¬(15 ≤ w ∧ w ≤ 18) by omega),
    if_neg (show ¬(15 ≤ w ∧ w ≤ 18) by omega),
    if_neg (show ¬(15 ≤ w-1 ∧ w-1 ≤ 18) by omega),
    if_neg (show ¬(15 ≤ w+1 ∧ w+1 ≤ 18) by omega)]
  rfl

def noDrive : Field := fun _ _ _ _ => 0

theorem detachedLaw (a b : Bool) :
    Law (liftField (store a b)) noDrive := by
  intro n i j w
  have h₁ : 0 ≤ store a b (n+2) w ∧ store a b (n+2) w ≤ 6 := by
    have h := (eternal _ (checked a b) (free a b) (103+(n+2))).1 w
    unfold store take
    split
    · exact h
    · omega
  have h₂ := cancel (store a b (n+1) w - 3) i j
  have h₃ := congrFun (storeLaw a b n) w
  unfold step blank cell at h₃
  unfold neighbours liftField noDrive
  have hp : ∀ x, paint x i j = if (i+j)%4 = 0 then if j%2 = 0 then x else -x else 0 :=
    fun _ => rfl
  simp only [hp]
  split <;> first | (split <;> omega) | omega

/-- Erase the surroundings at an arbitrary restart phase. -/
def keep (a b r : Bool) (n : Nat) : Int → Int → Int → Int :=
  fun i j w => if 15 ≤ sign r w ∧ sign r w ≤ 18 then
    apparatus a b r (103+n) i j w else 3

theorem keepLaw (a b r : Bool) : Law (keep a b r) noDrive := by
  have e : keep a b r = mirror r (liftField (store a b)) := by
    funext n i j w
    unfold keep mirror apparatus liftField store take
    split
    · rfl
    simp [paint]
  rw [e]
  exact mirrorLaw r _ _ (detachedLaw a b)

/-- Given the two clipped slices, free evolution always agrees with
the operating store on its body and remains blank everywhere else. -/
theorem erasure (a b r : Bool) (n : Nat) (x : Field)
    (h : Law x noDrive) (h₀ : x 0 = keep a b r n) (h₁ : x 1 = keep a b r (n+1))
    (m : Nat) : x m = keep a b r (n+m) := by
  have h' : Law (fun q => keep a b r (n+q)) noDrive := by
    intro q i j w
    simp only [neighbours,← Nat.add_assoc]
    exact keepLaw a b r (n+q) i j w
  exact (unique _ _ _ h h' h₀ h₁ m).1

end StripeWake
