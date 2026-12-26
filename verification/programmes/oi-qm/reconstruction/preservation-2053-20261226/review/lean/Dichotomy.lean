/- Infinite-copy obstruction from explicit finite tests, including zero branches.
   All quantities homogeneous. No division by the probability of a branch. -/
open Lean.Grind Std
namespace Trit
open OrderedRing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

/-- Archimedean property in a form convenient for both proofs. -/
def Arch (R : Type) [Field R] [LT R] : Prop :=
  ∀ a b : R, 0 < a → ∃ n : Nat, b < (n:R)*a

/-- Centre weight and each off-centre weight, after agreement and averaging;
    both are multiplied by 4 to clear denominators. -/
def step (w : R × R) : R × R :=
  (4*(w.1*w.1 + 2*w.2*w.2), w.2*(2*w.1 + 10*w.2))

def it (w : R × R) : Nat → R × R
 | 0 => w
 | n+1 => step (it w n)

/-- -m is the negative witness. Its overlap with every iterate must be ≥ 0.
    The initial off-centre line test is included explicitly. -/
def Pass (m p g : R) : Prop :=
  0 ≤ g ∧ ∀ n, m * (it (p,g) n).1 ≤ (1+m) * (it (p,g) n).2

theorem growth (p g t u : R) (hg : 0 < g) (ht : 0 < t) (hu : 3*t ≤ u)
    (h : (4+u)*g ≤ p) :
    0 < (step (p,g)).2 ∧ (4+(u+t))*(step (p,g)).2 ≤ (step (p,g)).1 := by
  have hu0 : 0 < u := by grind
  have e := mul_pos hu0 hg
  have hp : 4*g < p := by grind
  have h1 := mul_nonneg (show 0 ≤ p - (4+u)*g by grind) (show 0 ≤ p + 2*g by grind)
  have h2 := mul_nonneg (show 0 ≤ u - 3*t by grind) (show 0 ≤ p-g by grind)
  have h3 := mul_pos ht (show 0 < p - 4*g by grind)
  have h4 := mul_nonneg (show 0 ≤ 2*(u - 3*t)*(p-g)+4*t*(p-4*g) by grind) (le_of_lt hg)
  have h5 := mul_pos hg (show 0 < 2*p + 10*g by grind)
  simp only [step]
  constructor
  · exact h5
  · grind

theorem bound (arch : Arch R) {m p g : R} (hm : 0 < m) (pass : Pass m p g) :
    p ≤ 4*g := by
  apply Classical.byContradiction
  intro hn
  have hp : 4*g < p := Std.not_le.mp hn
  have hg : 0 < g := by
    have h := pass.2 0
    simp only [it] at h
    have h0 := pass.1
    have prod := mul_pos hm (show 0 < p by grind)
    apply Classical.byContradiction
    intro hne
    have gz : g=0 := by grind
    rw [gz, Semiring.mul_zero] at h
    exact Std.not_le.mpr prod h
  let t := (p-4*g)/(3*g)
  have ht : t*(3*g) = p-4*g :=
    Field.div_mul_cancel (by have := mul_pos (show (0:R)<3 by grind) hg; grind)
  have ht0 : 0 < t := by
    apply Classical.byContradiction
    intro h
    have := mul_nonpos_of_nonpos_of_nonneg (Std.not_lt.mp h) (show 0 ≤ 3*g by grind)
    grind
  have loop (n : Nat) : 0 < (it (p,g) n).2 ∧
      (4+((n:R)*t+3*t))*(it (p,g) n).2 ≤ (it (p,g) n).1 := by
    induction n with
    | zero =>
      simp only [it, Semiring.natCast_zero]
      exact ⟨hg, by grind⟩
    | succ n ih =>
      rw [it,Semiring.natCast_succ]
      have hnn : 0 ≤ (n:R) := natCast_nonneg
      have := mul_nonneg hnn (le_of_lt ht0)
      have st := growth (it (p,g) n).1 (it (p,g) n).2 t ((n:R)*t+3*t) ih.1 ht0 (by grind) ih.2
      rw [show ((n:R)+1)*t+3*t = ((n:R)*t+3*t)+t by grind]
      exact st
  obtain ⟨n,hn⟩ := arch (t*m) 1 (mul_pos ht0 hm)
  have h := loop n
  have h1 := mul_le_mul_of_nonneg_left h.2 (le_of_lt hm)
  have h2 := mul_lt_mul_of_pos_right hn h.1
  have h3 := mul_pos (mul_pos ht0 hm) h.1
  have h4 := mul_pos hm h.1
  have h5 := pass.2 n
  grind

/-- Real spectrum, sum 1. The elementary symmetric coefficients characterize positivity. -/
theorem spectral (x y z : R) (tr : x+y+z = 1) :
    (0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z) ↔ (x*x+y*y+z*z ≤ 1 ∧ 0 ≤ x*y*z) := by
  have root (a b c : R) (tr' : a+b+c=1) (sq : a*a+b*b+c*c ≤ 1)
      (prod : 0 ≤ a*b*c) : 0 ≤ a := by
    have e : 0 ≤ a*b+a*c+b*c := by
      have : (a+b+c)*(a+b+c) = 1 := by rw [tr']; grind
      grind
    apply Classical.byContradiction
    intro hn
    have ha := Std.not_le.mp hn
    have h2 := mul_nonpos_of_nonneg_of_nonpos e (le_of_lt ha)
    have h3 := mul_pos_of_neg_of_neg ha ha
    have h4 := mul_neg_of_pos_of_neg h3 ha
    have h5 := congrArg (fun s => a*a*s) tr'
    grind
  constructor
  · rintro ⟨a,b,c⟩
    have hab := mul_nonneg a b
    have hac := mul_nonneg a c
    have hbc := mul_nonneg b c
    have h : (x+y+z)*(x+y+z) = 1 := by rw [tr]; grind
    exact ⟨by grind,mul_nonneg hab c⟩
  · rintro ⟨a,b⟩
    exact ⟨root x y z tr a b,root y x z (by grind) (by grind) (by grind),
      root z y x (by grind) (by grind) (by grind)⟩

/-- D centre S2, T centre S3, respective total weights 1 and S3+6L.
    A single negative witness anywhere in a mixed family forces this spectrum to be PSD. -/
theorem dichotomy (arch : Arch R) (m s2 s3 l gD gT x y z : R)
    (hm : 0 < m) (d : s2 + 8*gD = 1) (t : s3 + 8*gT = s3 + 6*l)
    (passesD : Pass m s2 gD) (passesT : Pass m s3 gT)
    (tr : x+y+z=1) (purity : x*x+y*y+z*z = 3*s2) (det : x*y*z = 3*l-s3) :
    0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z := by
  have hd := bound arch hm passesD
  have ht := bound arch hm passesT
  apply (spectral x y z tr).mpr
  grind
#print axioms growth
#print axioms bound
#print axioms spectral
#print axioms dichotomy
end Trit
