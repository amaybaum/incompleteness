import Actuator

namespace Actuator

/-- The two copies visible at release and an unused blank on that slice. -/
theorem symbols {u v : Field} (x y a b : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    (release x y u v).2 1 1 6 = 4 + a.toNat ∧
    (release x y u v).2 1 1 10 = 4 + b.toNat ∧
    (release x y u v).2 0 1 7 = 3 := by
  have h := (through_zero x y a b hu hv).2
  rw [h 1 1 6 (by decide) (by decide) (by decide),
      h 1 1 10 (by decide) (by decide) (by decide),
      h 0 1 7 (by decide) (by decide) (by decide)]
  cases x <;> cases y <;> cases a <;> cases b <;> decide +kernel

/-- Overwrite the two program sites with another physically occurring word. -/
def transfer (p q : Bool) (f : Field) : Field := fun i j k =>
  if i == 1 && j == 1 && inside k then 4 + payload p q k else f i j k

theorem transfer_same {f g : Field} (p q : Bool) (h : Same 4 f g) :
    Same 4 (transfer p q f) (transfer p q g) := by
  intro i j k ei ej ek
  simp only [transfer, h i j k ei ej ek]

theorem switched (x y a b p q : Bool) :
    read (minusOne a b, transfer p q (zero x y a b)) =
    if a == b then wanted x y p q else wanted x y a b := by
  cases x <;> cases y <;> cases a <;> cases b <;> cases p <;> cases q <;> decide +kernel

/-- Equal old bits allow full switching at these two sites. Mixed old bits
continue to give their old responses for every such two-site replacement. -/
theorem two_sites {u v : Field} (x y a b p q : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive a b)) :
    read ((release x y u v).1, transfer p q (release x y u v).2) =
    if a == b then wanted x y p q else wanted x y a b := by
  obtain ⟨r,s⟩ := through_zero x y a b hu hv
  exact (read_same (p := ((release x y u v).1, transfer p q (release x y u v).2))
    (q := (minusOne a b, transfer p q (zero x y a b))) r (transfer_same p q s)).trans
    (switched x y a b p q)

def setAt (i j k d : Nat) (f : Field) : Field := fun l m n =>
  if i == l && j == m && k == n then d else f l m n

theorem set_same {f g : Field} (i j k d : Nat) (h : Same 4 f g) :
    Same 4 (setAt i j k d f) (setAt i j k d g) := by
  intro l m n e f g
  simp only [setAt, h l m n e f g]

inductive Symbol where
  | minus
  | silent
  | plus

def level : Symbol → Nat
  | .minus => 2
  | .silent => 3
  | .plus => 4

def target (x y : Bool) : Symbol → Bool
  | .minus => y
  | .silent => x
  | .plus => x && y

theorem ternary (x y : Bool) (z : Symbol) :
    read (minusOne false true, setAt 0 1 7 (level z) (zero x y false true)) =
    4 - (target x y z).toNat := by
  cases x <;> cases y <;> cases z <;> decide +kernel

/-- For a fixed incoming 01, choose at only one initially blank site. -/
theorem one_site {u v : Field} (x y : Bool) (z : Symbol)
    (hu : Same 7 u old) (hv : Same 8 v (arrive false true)) :
    read ((release x y u v).1, setAt 0 1 7 (level z) (release x y u v).2) =
    4 - (target x y z).toNat := by
  obtain ⟨r,s⟩ := through_zero x y false true hu hv
  exact (read_same (p := ((release x y u v).1, setAt 0 1 7 (level z) (release x y u v).2))
    (q := (minusOne false true, setAt 0 1 7 (level z) (zero x y false true))) r
    (set_same 0 1 7 (level z) s)).trans (ternary x y z)

theorem reversal (x y : Bool) :
    read (minusOne false false, setAt 1 1 8 4 (zero x y false false)) =
    3 + (xor x y).toNat := by
  cases x <;> cases y <;> decide +kernel

/-- Given 00 at the same two sources, one stronger (+3) change produces exact
disagreement with digit 4 for different inputs. -/
theorem strong_site {u v : Field} (x y : Bool)
    (hu : Same 7 u old) (hv : Same 8 v (arrive false false)) :
    read ((release x y u v).1, setAt 1 1 8 4 (release x y u v).2) =
    3 + (xor x y).toNat := by
  obtain ⟨r,s⟩ := through_zero x y false false hu hv
  exact (read_same (p := ((release x y u v).1, setAt 1 1 8 4 (release x y u v).2))
    (q := (minusOne false false, setAt 1 1 8 4 (zero x y false false))) r
    (set_same 1 1 8 4 s)).trans (reversal x y)
end Actuator
