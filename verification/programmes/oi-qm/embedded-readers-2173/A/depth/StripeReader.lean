import StripeRun
set_option maxHeartbeats 1500000

namespace StripeWake
namespace Bins

theorem sent (a b : Bool) (n : Nat) :
    tight (sends a b n) ∧
    ∀ k, k < 256 → (lane (sends a b n) k : Int) = cmd a b n ((k:Int)-128) % 8 := by
  by_cases h : n < 5
  · have H := driveOK a b ⟨n,h⟩
    exact ⟨H.1,fun k hk => H.2 ⟨k,hk⟩⟩
  have h₀ : n ≠ 0 := by omega
  have h₁ : n ≠ 1 := by omega
  have h₄ : n ≠ 4 := by omega
  simp [cmd,sends,h₀,h₁,h₄,tight,lane]

theorem pairTight (a b : Bool) (n : Nat) :
    tight (pack a b n) ∧ tight (pack a b (n+1)) := by
  induction n with
  | zero => exact ⟨initOK.1,initOK.2.1⟩
  | succ n ih => exact ⟨ih.2,tightOfMask _⟩

theorem allPrev (a b : Bool) (n m : Nat) (hm : m < n)
    (h : (run a b n).2.2 = true) :
    small (pack a b m) = true ∧ watch a b (pack a b m) m = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    change ((run a b n).2.2 && small (pack a b n) && watch a b (pack a b n) n) = true at h
    simp only [Bool.and_eq_true] at h
    by_cases l : m = n
    · subst m
      exact ⟨h.1.2,h.2⟩
    exact ih (by omega) h.1.1

theorem validAt (a b : Bool) (n : Nat) (h : n < 244) :
    valid (view (pack a b n)) ∧ view (pack a b n) (-128) = 3 ∧
    view (pack a b n) 127 = 3 :=
  guardOK _ (pairTight _ _ _).1 (allPrev _ _ _ _ h (verified a b)).1

theorem initial (a b : Bool) :
    path a b 0 = view (pack a b 0) ∧ path a b 1 = view (pack a b 1) := by
  change start = view firstRow ∧ (fun _ => (3:Int)) = view secondRow
  constructor
  · funext w
    unfold view
    split
    · rename_i hw
      have h := (initOK.2.2 ⟨(w+128).toNat,by omega⟩).1
      dsimp only at h
      rw [h, show (((w+128).toNat:Int)-128) = w by omega]
    · simp [start, show w ≠ 16 by omega, show w ≠ 20 by omega]
  · funext w
    unfold view
    split
    · rw [(initOK.2.2 ⟨(w+128).toNat,by omega⟩).2]
      rfl
    · rfl

theorem nextPack (a b : Bool) (n : Nat) (hn : n < 244) :
    view (pack a b (n+2)) =
      step (view (pack a b n)) (view (pack a b (n+1))) (cmd a b n) := by
  funext w
  let x := pack a b n
  let y := pack a b (n+1)
  let d := sends a b n
  have ⟨tx,ty⟩ := pairTight a b n
  change view (tick x y d) w = cell (view x w) (cmd a b n w)
    (view y (w-1)) (view y (w+1))
  by_cases hw : -128 ≤ w ∧ w < 128
  · let k := (w+128).toNat
    have hk : k < 256 := by dsimp [k]; omega
    have h := tickLane x y d k tx ty (sent a b n).1 hk
    have hd : (lane d k : Int) = cmd a b n w % 8 := by
      rw [(sent a b n).2 k hk,show (k:Int)-128 = w by dsimp [k]; omega]
    have hm := (shiftLane y ty k hk).2
    rw [show (k:Int)-128 = w by dsimp [k]; omega] at hm
    have ht := (limits x tx).1 k hk
    unfold cell
    rw [show view (tick x y d) w = (lane (tick x y d) k:Int) by simp [view,hw,k],
      show view x w = (lane x k:Int) by simp [view,hw,k],h]
    omega
  have hw0 : cmd a b n w = 0 := by
    simp [cmd, show w ≠ -4 by omega, show w ≠ -3 by omega, show w ≠ -2 by omega,
      show w ≠ 2 by omega, show w ≠ 3 by omega, show w ≠ 4 by omega]
  have out (p : Nat) : view p w = 3 := by simp [view,hw]
  rw [out,out,hw0]
  -- Only n ≤ 243 is needed. For n = 243 the newer row is 244.
  have edge : view y (-128) = 3 ∧ view y 127 = 3 := by
    by_cases hl : n+1 < 244
    · exact (validAt a b _ hl).2
    have h : ∀ u v : Bool, view (pack u v 244) (-128) = 3 ∧
        view (pack u v 244) 127 = 3 := by decide +kernel
    unfold y
    rw [show n+1=244 by omega]
    exact h _ _
  have outY (p : Int) (hp : p ≤ -128 ∨ 127 ≤ p) : view y p = 3 := by
    by_cases l : p = -128
    · exact l.symm ▸ edge.1
    by_cases r : p = 127
    · exact r.symm ▸ edge.2
    simp [view,show ¬(-128 ≤ p ∧ p < 128) by omega]
  rw [outY (w-1) (by omega),outY (w+1) (by omega)]
  rfl

theorem represents (a b : Bool) (n : Nat) (hn : n ≤ 244) :
    path a b n = view (pack a b n) ∧
    path a b (n+1) = view (pack a b (n+1)) := by
  induction n with
  | zero => exact initial a b
  | succ n ih =>
    have ⟨x,y⟩ := ih (by omega)
    refine ⟨y, ?_⟩
    rw [recurrence,x,y,nextPack _ _ _ (by omega)]

theorem edgeMatch (a b : Bool) (n : Nat) (hn : n < 2) :
    path a b (244+n) = expand (path a b (184+n)) := by
  have hr : path a b (244+n) = view (pack a b (244+n)) := by
    have hm := represents a b 244 (by decide)
    rcases show n = 0 ∨ n = 1 by omega with h|h <;> subst n
    · exact hm.1
    · exact hm.2
  rw [hr,(represents a b (184+n) (by omega)).1]
  funext z
  by_cases h : -148 ≤ z ∧ z < 148
  · have c := cross a b ⟨n,hn⟩ ⟨(z+148).toNat,by omega⟩
    dsimp only at c
    rw [show (((z+148).toNat:Int)-148) = z by omega] at c
    exact c
  have h₀ : ¬(-128 ≤ z ∧ z < 128) := by omega
  have h₁ : ¬(-128 ≤ offset z ∧ offset z < 128) := by
    unfold offset
    split <;> first | omega | split <;> omega
  simp [expand,view,h₀,h₁]

theorem controls (a b : Bool) (n : Nat) (h : n < 244) :
    watch a b (pack a b n) n = true := (allPrev _ _ _ _ h (verified a b)).2

theorem checked (a b : Bool) : Check (path a b) := by
  refine ⟨?_,?_,edgeMatch a b 0 (by decide),edgeMatch a b 1 (by decide)⟩
  · intro n hn
    rw [(represents _ _ _ (by omega)).1]
    exact (validAt a b n hn).1
  intro n hk hn
  have h := controls a b n hn
  simp only [watch,Bool.and_eq_true,if_pos hk,beq_iff_eq] at h
  have hs := h.1.1.2
  rw [(represents _ _ _ (by omega)).1]
  unfold seam
  unfold atPos at hs
  exact ⟨congrArg Nat.cast hs.1.1.1,congrArg Nat.cast hs.1.1.2,
    congrArg Nat.cast hs.1.2,congrArg Nat.cast hs.2⟩

end Bins
end StripeWake
