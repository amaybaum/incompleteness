/- B2 cores. Core Lean only. -/
theorem sq_pos' (x : Rat) (h : 0 < x) : 0 < x*x := Rat.mul_pos h h

/-- If the visible coherence t is positive, the direction with half-angle tangent t/2 gives
cos + t sin > 1 (denominators 1+s^2 cleared). -/
theorem between_direction (t : Rat) (h : 0 < t) :
    1 + (t/2)*(t/2) < (1 - (t/2)*(t/2)) + t*(2*(t/2)) := by
  have := sq_pos' t h
  grind

structure Pt where
  w : Rat
  a0 : Bool
  a1 : Bool
  b0 : Bool
  b1 : Bool
def sg (b c : Bool) : Rat := if b = c then 1 else -1
def corr (f : Pt → Bool × Bool) : List Pt → Rat
  | [] => 0 | p :: l => p.w * sg (f p).1 (f p).2 + corr f l
def mass : List Pt → Rat | [] => 0 | p :: l => p.w + mass l
def S (l : List Pt) : Rat :=
  corr (fun p => (p.a0,p.b0)) l + corr (fun p => (p.a0,p.b1)) l
  + corr (fun p => (p.a1,p.b0)) l - corr (fun p => (p.a1,p.b1)) l

theorem local_bound (l : List Pt) (h : ∀ p ∈ l, 0 ≤ p.w) : S l ≤ 2 * mass l := by
  induction l with
  | nil => simp only [S, corr, mass]; grind
  | cons p l ih =>
    have hp := h p (by simp)
    have hl := ih (fun q hq => h q (by simp [hq]))
    obtain ⟨w,a0,a1,b0,b1⟩ := p
    simp only [S, corr, mass] at *
    cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> simp [sg] <;> grind

/-- Triangle: a local hidden mixture cannot have E(Z,g+-)=c and E(X,g+-)=+-t s
with (c,s) better than a coin mixture, c + t s > 1. -/
theorem no_local_world (l : List Pt) (h : ∀ p ∈ l, 0 ≤ p.w) (hm : mass l = 1) (c s t : Rat)
    (h0 : corr (fun p => (p.a0,p.b0)) l = c) (h1 : corr (fun p => (p.a0,p.b1)) l = c)
    (h2 : corr (fun p => (p.a1,p.b0)) l = t*s) (h3 : corr (fun p => (p.a1,p.b1)) l = -(t*s)) :
    c + t*s ≤ 1 := by
  have := local_bound l h
  simp only [S] at this
  rw [h0,h1,h2,h3,hm] at this
  grind

def rec4 (x : Bool×Bool×Bool×Bool) : Bool×Bool×Bool×Bool :=
  (x.1, x.2.1 ^^ x.2.2.2, x.2.2.1 ^^ x.1, x.2.2.2)
theorem cell_undo : ∀ a b c d, rec4 (rec4 (a,b,c,d)) = (a,b,c,d) := by decide

#print axioms between_direction
#print axioms no_local_world
#print axioms cell_undo
