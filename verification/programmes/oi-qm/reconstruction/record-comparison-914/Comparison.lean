import TimedRead

/-!
# The timing example in the conditional transfer theorem

The two-mode coefficients are those of the balanced held outlets.
A late phase scan uses the same timestamp weights as the direct read.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem timed_axial (r : Stamp) :
    (timed (1/2:K)).plus r - (timed (1/2:K)).minus r =
      (timed (1/2:K)).mass r * orient (1/4) (signRead r) :=
  balanced_direct _ _ _ _

theorem timed_failure :
    ¬((∀ r, (timed (1/2:K)).plus r = (timed 1).mass r / 2) ∧
      (∀ r, (timed (1/2:K)).minus r = (timed 0).mass r / 2)) := by
  rintro ⟨hp,hn⟩
  have eq := exact_transfer stamps _ _ _ hp hn
  obtain ⟨d,_,k⟩ := calibrated_pair (K := K)
  grind

theorem timed_test {x y : K} (h : Held (1/4) x y) :
    let b := timed (1/2:K)
    let ok := (stamped_normal (K := K)).2.2
    let D := separation stamps (timed 1) (timed 0)
    let safe := positive (D - 2*allowance stamps (timed 1) (timed 0) b)
    let sq := Direct.visSq ok (fun _ => x) (fun _ => y)
    safe*safe + sq ≤ 1 ∧ 1 < D*D + sq ∧ b.advantage stamps * b.advantage stamps + sq = 1 := by
  obtain ⟨hp,hq,hb⟩ := stamped_normal (K := K)
  have ball (r : Stamp) : orient (1/4:K) (signRead r)*orient (1/4) (signRead r) + x*x+y*y ≤ 1 := by
    have e : orient (1/4:K) (signRead r)*orient (1/4) (signRead r) = (1/4)*(1/4) := by
      cases signRead r <;> simp only [orient,Bool.false_eq_true,↓reduceIte] <;> grind
    rw [e,h.circle]
    grind
  have bound := robust_disk (z := fun r => orient (1/4:K) (signRead r))
    (x := fun _ => x) (y := fun _ => y) hp hq hb timed_axial ball
  obtain ⟨_,v,e⟩ := timed_visibility h
  exact ⟨bound,by rw [v]; grind,e⟩

theorem timed_scan {x y v : K} (held : Held (1/4) x y)
    (pv : 0 ≤ v) (sq : v*v=15/16) :
    let read := (timed (1/2:K)).scan stamps (fun _ => x) (fun _ => y)
    (∀ c s, c*c+s*s=1 → (1-v)/2 ≤ read c s ∧ read c s ≤ (1+v)/2) ∧
    (∃ c s, c*c+s*s=1 ∧ read c s = (1+v)/2 ∧ read (-c) (-s) = (1-v)/2) :=
  Direct.fringe (stamped_normal (K := K)).2.2 pv (sq.trans (timed_visibility held).1.symm)

end
end Records.Race

#print axioms Records.Race.timed_axial
#print axioms Records.Race.timed_failure
#print axioms Records.Race.timed_test
#print axioms Records.Race.timed_scan
