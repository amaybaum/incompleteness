import Renewal
import RegimeArchive

/- One time slice of the raw launched field on a fixed request sequence.
   Reading both sites and collecting the scan are additional resources. -/
namespace Junction.Archive
open Lean Grind Std RegimeArchive Renewal

def loadPairs : {n : Nat} → Tape n → List Shot
  | 0, .nil => []
  | _+1, .cons x y tail => ⟨x,y,false⟩ :: loadPairs tail

def scan (z : Field) (t : Int) : (n : Nat) → Tape n
  | 0 => .nil
  | n+1 => .cons (z t 0 0 (16*(n:Int)) == 3)
      (z t 0 0 (6+16*(n:Int)) == 3) (scan z t n)

def deadline (k : Nat) := 48*((k:Int)-1)+4

theorem exact_scan {z : Field} {n : Nat} (x : Tape n)
    (pre : List Shot) (hz : Launch (pre ++ loadPairs x) z) :
    scan z (deadline (pre.length+n)) n = x := by
  induction n generalizing pre with
  | zero => cases x; rfl
  | succ n ih =>
    cases x with
    | cons u v tail =>
      let d : Shot := ⟨u,v,false⟩
      have hz' : Launch (pre ++ d :: loadPairs tail) z := hz
      have a := archive pre d (loadPairs tail) hz' false n
      have b := archive pre d (loadPairs tail) hz' true n
      have c := ih tail (pre++[d]) (by simpa using hz')
      have t : deadline (pre.length+(n+1)) =
          48*(pre.length:Int)+(48*(n:Int)+4) := by unfold deadline; omega
      have t' : (pre++[d]).length+n=pre.length+(n+1) := by simp; omega
      rw [t'] at c
      simp [place,axis,d,target] at a b
      rw [scan,c,t,a,b]
      cases u <;> cases v <;> rfl

def observed {n : Nat} (x : Tape n) (m : Mask n) :=
  scan (field (loadPairs (applyMask m x))) (deadline n) n

theorem reads_mask {n : Nat} (x : Tape n) (m : Mask n) :
    observed x m = applyMask m x := by
  unfold observed
  simpa using exact_scan (applyMask m x) [] (realized _)

theorem distinguish {n : Nat} (x : Tape n) (m : Mask n) :
    difference x (observed x m) = m := by
  rw [reads_mask,recover]

variable {K : Type} [CommRing K] [LE K] [LT K] [IsLinearOrder K]
  [LawfulOrderLT K] [OrderedRing K] [DecidableLE K]

theorem installed_lower {n : Nat} (w : Mask n → K) (u : K) (hu : 2^n*u=1)
    (Q : Tape n → Tape n → K) (cap : Tape n → K)
    (pointwise : ∀ x y, Q x y ≤ cap y)
    (budget : tapes n cap ≤ 2^n) :
    4^n * excess w u ≤ tapes n (fun x => masks n (fun m =>
      if w m ≤ u then 0 else w m - Q x (observed x m))) := by
  simp only [reads_mask]
  exact archive_lower w u hu Q cap pointwise budget

/-- Arbitrary signal dimension, by reindexing each mask separately.
The amplitude sum below requires no iid hypothesis. -/
theorem any_dimension {n : Nat} (w : Mask n → K) (t : K)
    (Q : Tape n → Tape n → K) (cap : Tape n → K)
    (pointwise : ∀ x y, Q x y ≤ cap y)
    (budget : tapes n cap ≤ 4^n*t) :
    4^n * excess w t ≤ tapes n (fun x => masks n (fun m =>
      if w m ≤ t then 0 else w m - Q x (observed x m))) := by
  simp only [reads_mask]
  unfold excess
  rw [← mask_times, swap_sums]
  apply masks_mono
  intro m
  by_cases low : w m ≤ t
  · simp only [low,if_true,tape_count]; grind
  · simp only [low,if_false]
    rw [tape_sub, tape_count]
    have a := tapes_mono n (fun x => Q x (applyMask m x))
      (fun x => cap (applyMask m x)) (fun x => pointwise _ _)
    rw [permute] at a
    grind

#print axioms any_dimension
#print axioms exact_scan
#print axioms reads_mask
#print axioms distinguish
#print axioms installed_lower
end Junction.Archive
