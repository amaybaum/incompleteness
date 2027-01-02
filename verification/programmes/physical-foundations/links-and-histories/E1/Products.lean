/-! Silence for all PRODUCT amounts of a pair isn't enough: S = 4 stays possible. Whole numbers, core Lean.
Amounts (p,q,r,t) for the ways 00, 01, 10, 11, all of equal energy. In context (x,y) the first side's act is
al x y * Y and the second side's be x y * Y, with one and the same act Y and al*be = -1 only for x = y = true. -/
namespace E1P
structure Am where (p q r t : Int) deriving DecidableEq
def Y (s : Am) : Am := ⟨s.t, -s.r, -s.q, s.p⟩
def sc (c : Int) (s : Am) : Am := ⟨c*s.p, c*s.q, c*s.r, c*s.t⟩
def dot (s u : Am) : Int := s.p*u.p + s.q*u.q + s.r*u.r + s.t*u.t
def al (x _ : Bool) : Int := if x then -1 else 1
def be (x y : Bool) : Int := if x && !y then -1 else 1
/-- twice is nothing; no run lost; the two acts of a context are exchangeable -/
theorem acts (c d : Int) (hc : c*c = 1) (s : Am) : sc c (Y (sc c (Y s))) = s ∧ dot (sc c (Y s)) (sc c (Y s)) = dot s s ∧
    sc c (Y (sc d (Y s))) = sc d (Y (sc c (Y s))) := by
  cases s; simp only [sc, Y, dot, Am.mk.injEq]
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- own averages are 0 in every context from every product amount, so nobody sees the other's choice … -/
theorem product_silent (a b c d k : Int) : dot ⟨a*c, a*d, b*c, b*d⟩ (sc k (Y ⟨a*c, a*d, b*c, b*d⟩)) = 0 := by
  simp only [dot, sc, Y]; grind
/-- … S = 4 from any amount … -/
theorem four (s : Am) : dot (sc (al false false) (Y s)) (sc (be false false) (Y s)) + dot (sc (al false true) (Y s)) (sc (be false true) (Y s))
    + dot (sc (al true false) (Y s)) (sc (be true false) (Y s)) - dot (sc (al true true) (Y s)) (sc (be true true) (Y s)) = 4 * dot s s := by
  cases s; simp only [dot, sc, Y, al, be]; simp; grind
/-- … but the linked amount (1,0,0,1) tells the second side the first side's choice. -/
theorem linked_signals : dot ⟨1,0,0,1⟩ (sc (be false false) (Y ⟨1,0,0,1⟩)) = 2 ∧ dot ⟨1,0,0,1⟩ (sc (be true false) (Y ⟨1,0,0,1⟩)) = -2 := by decide
end E1P
#print axioms E1P.acts
#print axioms E1P.product_silent
#print axioms E1P.four
#print axioms E1P.linked_signals
