import Renewal
import RegimeGeometry

/- The final query can be made on a station already used. Pass the
actual two slices to the standalone terminal controller, including
all earlier outward records. Subsequent clearance is not promised. -/
namespace Junction.After
open RegimeGeometry RegimeGeometry.Station

def cut (pre : List Renewal.Shot) (z : Renewal.Field) (t : Int) : Field :=
  z (48*(pre.length:Int)+t)

theorem before_load {pre : List Renewal.Shot} {z : Renewal.Field}
    (hz : Renewal.Launch pre z) (t : Int) (ht : t = -5 ∨ t = -4) :
    Agree 8 (cut pre z t) quiet := by
  intro i j w _ _ _ _ lo hi
  have a := Renewal.prefix_out pre [] t w (by omega) (by omega)
  rw [List.append_nil] at a
  unfold cut
  rw [Renewal.unique hz _ (by omega)]
  simp [Renewal.field,a,Renewal.row,quiet]

theorem after_any_history {pre : List Renewal.Shot} {z : Renewal.Field}
    (hz : Renewal.Launch pre z) (x y alt : Bool) :
    let p := cut pre z (-5)
    let c := cut pre z (-4)
    (∀ q, run 4 p c x y q = 4-bit (target x y q)) ∧
    tritRun 4 p c x y alt = 5-bit x-bit y ∧
    jointRun 4 p c x y alt = 6-2*bit x-bit y := by
  have p := before_load hz (-5) (by decide)
  have c := before_load hz (-4) (by decide)
  exact ⟨fun q => finite_quiet (Or.inl rfl) x y q p c,
    trit_finite (Or.inl rfl) x y alt p c, joint_finite (Or.inl rfl) x y alt p c⟩

open Lean Grind Std RegimeBound
attribute [local instance] Lean.Grind.Ring.intCast Lean.Grind.Semiring.natCast
variable {K : Type} [CommRing K] [LE K] [LT K] [IsLinearOrder K]
  [LawfulOrderLT K] [OrderedRing K]

def hitsAt (pre : List Renewal.Shot) (z : Renewal.Field) (common whole x y : Bool) :=
  jointCount 4 (cut pre z (-5)) (cut pre z (-4)) common whole x y

theorem last_gap {pre : List Renewal.Shot} {z : Renewal.Field}
    (hz : Renewal.Launch pre z) (common whole : Bool)
    {a b d f g h m n : H2 K} (sa : State2 a) (sb : State2 b) (sd : State2 d) (sf : State2 f)
    (hg : Binary2 g) (hh : Binary2 h) (hm : Binary2 m) (hn : Binary2 n)
    (left : g.left+h.left+m.left+n.left ≤ 1)
    (right : g.right+h.right+m.right+n.right ≤ 1) (e : K)
    (l0 : Int.cast (hitsAt pre z common whole false false) ≤ 20*(trProduct g a+e))
    (l1 : Int.cast (hitsAt pre z common whole false true) ≤ 20*(trProduct h b+e))
    (l2 : Int.cast (hitsAt pre z common whole true false) ≤ 20*(trProduct m d+e))
    (l3 : Int.cast (hitsAt pre z common whole true true) ≤ 20*(trProduct n f+e)) :
    (if common then 7 else 4) ≤ 20*e :=
  Certified.joint_native_gap (Or.inl rfl) (before_load hz _ (Or.inl rfl))
    (before_load hz _ (Or.inr rfl)) common whole sa sb sd sf hg hh hm hn left right e l0 l1 l2 l3

#print axioms before_load
#print axioms after_any_history
#print axioms last_gap
end Junction.After
