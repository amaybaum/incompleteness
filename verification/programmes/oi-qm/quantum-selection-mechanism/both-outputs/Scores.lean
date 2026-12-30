import Std

/- Finite score-rigidity argument. One term per pair of signs.
   dx,dy are the two derivatives at the common pole. zx,zy are
   the predicted standardized scores W. -/
namespace ContactScore

theorem sq (a : Rat) : 0 ≤ a*a := by
  by_cases ha : 0 ≤ a
  · exact Rat.mul_nonneg ha ha
  · have h : 0 ≤ -a := by grind
    have t := Rat.mul_nonneg h h
    grind only

structure Cell where
  p : Rat
  f : Rat
  dx : Rat
  dy : Rat
  zx : Rat
  zy : Rat
  pos : 0 < p
  bound : dx*dx+dy*dy ≤ p*f

def residual (c : Cell) : Rat :=
  c.f - 2*(c.dx*c.zx + c.dy*c.zy) + c.p*(c.zx*c.zx+c.zy*c.zy)

theorem squares (c : Cell) :
    c.p * residual c =
    (c.p*c.f-c.dx*c.dx-c.dy*c.dy) +
    (c.dx-c.p*c.zx)*(c.dx-c.p*c.zx) +
    (c.dy-c.p*c.zy)*(c.dy-c.p*c.zy) := by
  unfold residual
  grind only

theorem nonneg (c : Cell) : 0 ≤ residual c := by
  have eq := squares c
  have h := c.bound
  have hp := c.pos
  have xx := sq (c.dx-c.p*c.zx)
  have yy := sq (c.dy-c.p*c.zy)
  apply Classical.byContradiction
  intro neg
  have hn : residual c < 0 := by grind
  have lt := Rat.mul_lt_mul_of_pos_left hn hp
  grind only

theorem vanish (u : Rat) (zero : u*u = 0) : u = 0 := by
  by_cases h : u=0
  · exact h
  by_cases hp : 0 < u
  · have lt := Rat.mul_lt_mul_of_pos_left hp hp
    grind only
  · have hn : 0 < -u := by grind
    have lt := Rat.mul_lt_mul_of_pos_left hn hn
    grind only

theorem rigidCell (c : Cell) (zero : residual c = 0) :
    c.dx = c.p*c.zx ∧ c.dy = c.p*c.zy ∧
    c.f = c.p*(c.zx*c.zx+c.zy*c.zy) := by
  have eq := squares c
  rw [zero] at eq
  have h := c.bound
  have xx := sq (c.dx-c.p*c.zx)
  have yy := sq (c.dy-c.p*c.zy)
  have x := vanish (c.dx-c.p*c.zx) (by grind only)
  have y := vanish (c.dy-c.p*c.zy) (by grind only)
  have ix : c.dx = c.p*c.zx := by grind only
  have iy : c.dy = c.p*c.zy := by grind only
  unfold residual at zero
  rw [ix,iy] at zero
  exact ⟨ix,iy,by grind only⟩

def total (g : Cell → Rat) : List Cell → Rat
| [] => 0
| h::t => g h + total g t

theorem expand (L : List Cell) :
    total residual L = total Cell.f L -
      2*total (fun c => c.dx*c.zx+c.dy*c.zy) L +
      total (fun c => c.p*(c.zx*c.zx+c.zy*c.zy)) L := by
  induction L with
  | nil => simp [total] <;> grind
  | cons h t ih =>
    simp only [total,ih]
    unfold residual at *
    grind only

theorem sumNonneg (L : List Cell) : 0 ≤ total residual L := by
  induction L with
  | nil => simp [total]
  | cons h t ih =>
    have p := nonneg h
    simp only [total]
    grind only

theorem allZero (L : List Cell) (h : total residual L = 0) :
    ∀ c ∈ L, residual c = 0 := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have p := nonneg a
    have q := sumNonneg t
    simp only [total] at h
    have s := ih (by grind only)
    intro c hc
    cases List.mem_cons.mp hc with
    | inl ha => subst c; grind only
    | inr ht => exact s c ht

theorem identified (L : List Cell)
    (mass : total Cell.f L = 1)
    (derivative : total (fun c => c.dx*c.zx+c.dy*c.zy) L = 1)
    (orthogonal : total (fun c => c.p*(c.zx*c.zx+c.zy*c.zy)) L = 1) :
    ∀ c ∈ L, c.dx = c.p*c.zx ∧ c.dy = c.p*c.zy ∧
      c.f = c.p*(c.zx*c.zx+c.zy*c.zy) := by
  have h := expand L
  rw [mass,derivative,orthogonal] at h
  intro c hc
  exact rigidCell c (allZero L (by grind only) c hc)

#print axioms sq
#print axioms squares
#print axioms nonneg
#print axioms vanish
#print axioms rigidCell
#print axioms expand
#print axioms sumNonneg
#print axioms allZero
#print axioms identified
end ContactScore
