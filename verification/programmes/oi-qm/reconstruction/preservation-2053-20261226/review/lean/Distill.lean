/- A direct X_N / Y_M success estimate over any Archimedean ordered field.
   All entries below are unnormalised. The output mass is the exact batch
   success probability when each input has unit mass. -/
open Lean.Grind Std
namespace Distill
open OrderedRing
attribute [local instance] Semiring.natCast
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def Arch (R : Type) [Field R] [LT R] : Prop :=
  ∀ a b : R, 0 < a → ∃ n : Nat, b < (n:R)*a

omit [LawfulOrderLT R] in
theorem positive {x : R} (h : 0 < x) (n : Nat) : 0 < x^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact mul_pos ih h

theorem nonneg {x : R} (h : 0 ≤ x) (n : Nat) : 0 ≤ x^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact mul_nonneg ih h

theorem mono {x y : R} (hy : 0 ≤ y) (h : y ≤ x) (n : Nat) : y^n ≤ x^n := by
  induction n with
  | zero => rw [Semiring.pow_zero,Semiring.pow_zero]; exact le_refl _
  | succ n ih =>
    rw [Semiring.pow_succ, Semiring.pow_succ]
    exact le_trans (mul_le_mul_of_nonneg_right ih hy)
      (mul_le_mul_of_nonneg_left h (nonneg (le_trans hy h) n))

/-- Both directions of the finite power difference estimate. -/
theorem powers {x y : R} (hy : 0 ≤ y) (h : y ≤ x) (n : Nat) :
    (n:R)*(x-y)*y^n ≤ x*(x^n-y^n) ∧ x*(x^n-y^n) ≤ (n:R)*(x-y)*x^n := by
  have hx := le_trans hy h
  have hd : 0 ≤ x-y := OrderedAdd.sub_nonneg_iff.mpr h
  induction n with
  | zero => simp only [Semiring.natCast_zero,Semiring.pow_zero]; grind
  | succ n ih =>
    have lo := mul_le_mul_of_nonneg_right ih.1 hy
    have hi := mul_le_mul_of_nonneg_right ih.2 hx
    have lo2 := mul_le_mul_of_nonneg_left (mono hy h n) (mul_nonneg hd hx)
    have aux := mul_le_mul_of_nonneg_right h (mul_nonneg hd (nonneg hy n))
    rw [Semiring.natCast_succ, Semiring.pow_succ, Semiring.pow_succ]
    grind

theorem cancel {a b x : R} (h : a*x ≤ b*x) (hx : 0 < x) : a ≤ b := by
  apply Classical.byContradiction
  intro hn
  exact Std.not_le.mpr (mul_lt_mul_of_pos_right (Std.not_le.mp hn) hx) h

/-- A finite sufficient N, including the case A=0. -/
theorem chooseN (arch : Arch R) {a b : R} (ha : 0 ≤ a) (hb : a < b) (L : R) (hL : 0 < L) :
    ∃ n : Nat, 0 < n ∧ L*a^n ≤ b^n := by
  have h := lt_of_le_of_lt ha hb
  obtain ⟨n,hn⟩ := arch (b-a) (L*b) (OrderedAdd.sub_pos_iff.mpr hb)
  have hn0 : 0 < n := by
    cases n with
    | zero =>
      rw [Semiring.natCast_zero,Semiring.zero_mul] at hn
      have := mul_pos hL h
      grind
    | succ => omega
  have p := (powers ha (le_of_lt hb) n).1
  have q := mul_le_mul_of_nonneg_right (le_of_lt hn) (nonneg ha n)
  have r := mul_nonneg (le_of_lt h) (nonneg ha n)
  exact ⟨n,hn0,cancel (x:=b) (by grind) h⟩

theorem cross (arch : Arch R) {d b : R} (hd : 0 < d) (hb : 0 < b) :
    ∃ m : Nat, 0 < m ∧ b ≤ (m:R)*d ∧ (m:R)*d ≤ b+d := by
  obtain ⟨n,hn⟩ := arch d b hd
  suffices ∀ i : Nat, b ≤ (i:R)*d →
      ∃ m : Nat, 0 < m ∧ b ≤ (m:R)*d ∧ (m:R)*d ≤ b+d from this n (le_of_lt hn)
  intro i
  induction i with
  | zero => rw [Semiring.natCast_zero,Semiring.zero_mul]; grind
  | succ i ih =>
    intro h
    by_cases prev : b ≤ (i:R)*d
    · exact ih prev
    · exact ⟨i+1,by omega,h,by rw [Semiring.natCast_succ]; grind⟩

/-- C is row-zero mass at y=0 after X; D its mass at either other y.
    E is the total contaminating mass from all other rows. -/
theorem chooseM (arch : Arch R) {C D E K : R} (hc : 0 < C) (hd : 0 ≤ D) (he : 0 ≤ E)
    (hk : 3 ≤ K) (hde : 0 < C-D-E) (small : K*(K+1)*E ≤ C-D-E) :
    ∃ m : Nat, 0 < m ∧ K*C ≤ (m:R)*(C-D-E) ∧ K*(m:R)*E ≤ C := by
  obtain ⟨m,hm,lo,hi⟩ := cross arch hde (mul_pos (show 0 < K by grind) hc)
  have hmn : 0 ≤ (m:R) := natCast_nonneg
  have aux := mul_le_mul_of_nonneg_left small hmn
  exact ⟨m,hm,lo,cancel (x:=K+1) (by grind) (by grind)⟩

theorem estimate {C D E K total good : R} {m : Nat}
    (hc : 0 < C) (hd : 0 ≤ D) (he : 0 ≤ E) (hk : 3 ≤ K)
    (hde : 0 < C-D-E) (lo : K*C ≤ (m:R)*(C-D-E)) (hi : K*(m:R)*E ≤ C)
    (lower : C^m ≤ good) (upper : total ≤ (C+E)^m + 2*(D+E)^m) :
    K*(total-good) ≤ 3*total := by
  have hp := positive hc m
  have hp' := positive (show 0 < C+E by grind) m
  have ht := nonneg (show 0 ≤ D+E by grind) m
  have p1 := (powers (le_of_lt hc) (show C ≤ C+E by grind) m).2
  have p2 := (powers (show 0 ≤ D+E by grind) (show D+E ≤ C by grind) m).1
  have ha := mul_le_mul_of_nonneg_right hi (le_of_lt hp')
  have hb := mul_le_mul_of_nonneg_right lo ht
  have hx := mul_le_mul_of_nonneg_left p1 (show 0 ≤ K by grind)
  have hy := mul_le_mul_of_nonneg_right (show C ≤ C+E by grind) (le_of_lt hp')
  have hA : K*((C+E)^m-C^m) ≤ (C+E)^m := cancel (x:=C+E) (by grind) (by grind)
  have Hnn := mul_nonneg (le_of_lt hc) ht
  have hB : K*(D+E)^m ≤ C^m := cancel (x:=C) (by grind) hc
  have hC := mono (le_of_lt hc) (show C ≤ C+E by grind) m
  have hD := mul_le_mul_of_nonneg_left upper (show 0 ≤ K-3 by grind)
  have hE := mul_le_mul_of_nonneg_left lower (show 0 ≤ K by grind)
  grind

structure Row (R : Type) where
  a : R
  b : R
  c : R
def mass (x : Row R) := x.a+x.b+x.c
def ok (x : Row R) := 0 ≤ x.a ∧ 0 ≤ x.b ∧ 0 ≤ x.c
def join (x y : Row R) : Row R :=
  ⟨x.a*y.a+x.b*y.c+x.c*y.b, x.a*y.b+x.b*y.a+x.c*y.c, x.a*y.c+x.b*y.b+x.c*y.a⟩
def repeatRow (x : Row R) : Nat → Row R
  | 0 => ⟨1,0,0⟩
  | n+1 => join (repeatRow x n) x

omit [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [LE R] [LT R] in
theorem mass_pow (x : Row R) (n : Nat) : mass (repeatRow x n) = (mass x)^n := by
  induction n with
  | zero => simp only [repeatRow,mass,Semiring.pow_zero]; grind
  | succ n ih =>
    rw [repeatRow,Semiring.pow_succ,← ih]
    simp only [join,mass]; grind

theorem join_ok {x y : Row R} (hx : ok x) (hy : ok y) :
    ok (join x y) ∧ x.a*y.a ≤ (join x y).a := by
  obtain ⟨ha,hb,hc⟩ := hx
  obtain ⟨ia,ib,ic⟩ := hy
  have aa := mul_nonneg ha ia
  have ab := mul_nonneg ha ib
  have ac := mul_nonneg ha ic
  have ba := mul_nonneg hb ia
  have bb := mul_nonneg hb ib
  have bc := mul_nonneg hb ic
  have ca := mul_nonneg hc ia
  have cb := mul_nonneg hc ib
  have cc := mul_nonneg hc ic
  simp only [join,ok]; grind

theorem row_ok {x : Row R} (hx : ok x) (n : Nat) :
    ok (repeatRow x n) ∧ x.a^n ≤ (repeatRow x n).a := by
  induction n with
  | zero => simp only [repeatRow,Semiring.pow_zero,ok]; grind
  | succ n ih =>
    have h := join_ok ih.1 hx
    rw [repeatRow,Semiring.pow_succ]
    exact ⟨h.1, le_trans (mul_le_mul_of_nonneg_right ih.2 hx.1) h.2⟩

omit [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [LE R] [LT R] in
theorem symmetry (p b : R) (n : Nat) :
    let x := repeatRow (⟨p,b,b⟩ : Row R) n
    x.b = x.c ∧ x.a - x.b = (p-b)^n := by
  induction n with
  | zero => simp only [repeatRow,Semiring.pow_zero]; grind
  | succ n ih =>
    simp only at ih
    rw [Semiring.pow_succ,← ih.2]
    simp only [repeatRow,join]
    rw [ih.1]
    grind

/-- Input by rows, output by columns after x agreement followed by y agreement. -/
abbrev Grid (R : Type) := Row (Row R)
def agree (w : Grid R) (n : Nat) : Grid R :=
  let r := repeatRow w.a n
  let s := repeatRow w.b n
  let t := repeatRow w.c n
  ⟨⟨r.a,s.a,t.a⟩,⟨r.b,s.b,t.b⟩,⟨r.c,s.c,t.c⟩⟩
def total (w : Grid R) := mass w.a + mass w.b + mass w.c
def valid (w : Grid R) := ok w.a ∧ ok w.b ∧ ok w.c

theorem walls {w : Grid R} (h : valid w) (m : Nat) :
    (w.a.a)^m ≤ (agree w m).a.a ∧ (agree w m).a.a ≤ total (agree w m) ∧
    total (agree w m) = (mass w.a)^m + (mass w.b)^m + (mass w.c)^m := by
  obtain ⟨a,b,c⟩ := h
  obtain ⟨ua,ha⟩ := row_ok a m
  have ub := (row_ok b m).1
  have uc := (row_ok c m).1
  have e := mass_pow w.a m
  have f := mass_pow w.b m
  have g := mass_pow w.c m
  refine ⟨ha,?_,?_⟩
  · simp only [total,agree,mass,ok] at *
    grind
  · simp only [total,agree,mass] at *
    grind

theorem columns {p b A : R} {s t : Row R}
    (ha : ok (⟨p,b,b⟩ : Row R)) (hs : ok s) (ht : ok t) (es : mass s=A) (et : mass t=A)
    (n m : Nat) :
    let w := agree ⟨⟨p,b,b⟩,s,t⟩ n
    let r := repeatRow (⟨p,b,b⟩ : Row R) n
    let E := 2*A^n
    r.a^m ≤ (agree w m).a.a ∧ (agree w m).a.a ≤ total (agree w m) ∧
      total (agree w m) ≤ (r.a+E)^m + 2*(r.b+E)^m := by
  let w := agree ⟨⟨p,b,b⟩,s,t⟩ n
  have ea := (row_ok ha n).1
  have eb := (row_ok hs n).1
  have ec := (row_ok ht n).1
  have ew : valid w := by simp only [w,valid,agree,ok] at *; grind
  obtain ⟨lo,hi,eq⟩ := walls ew m
  refine ⟨lo,hi,?_⟩
  have h1 := mass_pow s n
  have h2 := mass_pow t n
  rw [es] at h1
  rw [et] at h2
  have h3 := (symmetry p b n).1
  let r := repeatRow (⟨p,b,b⟩ : Row R) n
  have m0 : 0 ≤ mass w.a ∧ mass w.a ≤ r.a+2*A^n := by
    simp only [w,agree,r,ok,mass] at *; grind
  have m1 : 0 ≤ mass w.b ∧ mass w.b ≤ r.b+2*A^n := by
    simp only [w,agree,r,ok,mass] at *; grind
  have m2 : 0 ≤ mass w.c ∧ mass w.c ≤ r.b+2*A^n := by
    simp only [w,agree,r,ok,mass] at *; grind
  have u0 := mono m0.1 m0.2 m
  have u1 := mono m1.1 m1.2 m
  have u2 := mono m2.1 m2.2 m
  change total (agree w m) ≤ (r.a+2*A^n)^m + 2*(r.b+2*A^n)^m
  grind

/-- For every K ≥ 3, choose finite widths n,m. The accepted mass is positive
and the conditional error is ≤ 3/K. No division by A or nonzero noise is needed. -/
theorem distill (arch : Arch R) {p b A K : R} {s t : Row R}
    (ha : ok (⟨p,b,b⟩ : Row R)) (hs : ok s) (ht : ok t) (es : mass s=A) (et : mass t=A)
    (h : A < p-b) (hk : 3 ≤ K) :
    ∃ n m : Nat, 0 < n ∧ 0 < m ∧
      let out := agree (agree ⟨⟨p,b,b⟩,s,t⟩ n) m
      0 < total out ∧ K*(total out-out.a.a) ≤ 3*total out := by
  have hA : 0 ≤ A := by simp only [ok, mass] at hs es; grind
  have hB := lt_of_le_of_lt hA h
  have hK := mul_pos (show 0 < K by grind) (show 0 < K+1 by grind)
  obtain ⟨n,hn,small⟩ := chooseN arch hA h (2*(K*(K+1)+1)) (by grind)
  let r := repeatRow (⟨p,b,b⟩ : Row R) n
  have hc : 0 < r.a := lt_of_lt_of_le (positive (show 0 < p by
      have : 0 ≤ b := ha.2.1
      grind) n) (row_ok ha n).2
  have hd : 0 ≤ r.b := (row_ok ha n).1.2.1
  have sym : r.a-r.b=(p-b)^n := (symmetry p b n).2
  have he := nonneg hA n
  have tiny : K*(K+1)*(2*A^n) ≤ r.a-r.b-2*A^n := by grind
  have gap : 0 < r.a-r.b-2*A^n := by
    by_cases hz : A^n = 0
    · have := positive hB n; rw [hz, sym]; grind
    · have := mul_pos hK (show 0 < 2*A^n by grind)
      exact lt_of_lt_of_le this tiny
  obtain ⟨m,hm,lo,hi⟩ := chooseM arch hc hd (show 0 ≤ 2*A^n by grind) hk gap tiny
  obtain ⟨low,mid,high⟩ := columns ha hs ht es et n m
  exact ⟨n,m,hn,hm,lt_of_lt_of_le (positive hc m) (le_trans low mid),
    estimate hc hd (by grind) hk gap lo hi low high⟩

/-- The two entry tests find a seed under the spectral identities.
    d and t are masses of a wrong row for the pair and triple seeds.
    Equality cases are deliberately retained on the quantum side. -/
theorem seed {s2 s3 L pD bD d pT bT t : R}
    (pair : pD=s2) (md : pD+2*bD+2*d=1)
    (triple : pT=s3) (mt : pT+2*bT+2*t=s3+6*L)
    (notQ : ¬(3*s2 ≤ 1 ∧ s3 ≤ 3*L)) :
    d < pD-bD ∨ t < pT-bT := by grind

/-- Full-support tables have full-support outputs for both repetition operations. -/
def full (x : Row R) := 0 < x.a ∧ 0 < x.b ∧ 0 < x.c
theorem support {x : Row R} (h : full x) (n : Nat) (hn : 0 < n) :
    full (repeatRow x n) := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp only [repeatRow, join, full] at *; grind
    | succ n =>
      have y := ih (by omega)
      obtain ⟨a,b,c⟩ := y
      obtain ⟨d,e,f⟩ := h
      have ad := mul_pos a d
      have ae := mul_pos a e
      have af := mul_pos a f
      have bd := mul_pos b d
      have be := mul_pos b e
      have bf := mul_pos b f
      have cd := mul_pos c d
      have ce := mul_pos c e
      have cf := mul_pos c f
      rw [repeatRow]
      simp only [full,join]
      grind

#print axioms powers
#print axioms chooseN
#print axioms chooseM
#print axioms estimate
#print axioms columns
#print axioms distill
#print axioms seed
#print axioms support
end Distill
