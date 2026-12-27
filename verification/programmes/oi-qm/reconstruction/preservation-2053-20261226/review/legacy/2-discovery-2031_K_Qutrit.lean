/- Coordinator, 25 Dec 2026. Algebra behind "q = 3, second branch: every one-cell start is a quantum state" (theorem of the
   final reader). Nine contents W(a,b), a,b mod 3:  a b c / d e f / g h i  (row = a, column = b).
   rho(x,x') = sum_b W((x+x')/2, b) w^(b(x-x')), w = cube root of one. -/
section
variable {R : Type} [Lean.Grind.CommRing R]
def cubes (a b c d e f g h i : R) : R := a*a*a+b*b*b+c*c*c+d*d*d+e*e*e+f*f*f+g*g*g+h*h*h+i*i*i
/-- the twelve lines of the 3 x 3 grid modulo 3 -/
def lines (a b c d e f g h i : R) : R :=
  a*b*c + d*e*f + g*h*i + a*d*g + b*e*h + c*f*i + a*e*i + b*f*g + c*d*h + a*f*h + b*d*i + c*e*g
def det3 (m00 m01 m02 m10 m11 m12 m20 m21 m22 : R) : R :=
  m00*(m11*m22 - m12*m21) - m01*(m10*m22 - m12*m20) + m02*(m10*m21 - m11*m20)
/-- determinant of rho = 3 (sum over lines) - (sum of cubes) -/
theorem det_identity (w a b c d e f g h i : R) (hw : w*w + w + 1 = 0) :
    det3 (a+b+c) (g + h*(w*w) + i*w) (d + e*w + f*(w*w))
         (g + h*w + i*(w*w)) (d+e+f) (a + b*(w*w) + c*w)
         (d + e*(w*w) + f*w) (a + b*w + c*(w*w)) (g+h+i)
      = 3 * lines a b c d e f g h i - cubes a b c d e f g h i := by
  unfold det3 lines cubes; grind
/-- trace of rho squared = 3 (sum of squares) -/
theorem purity_identity (w a b c d e f g h i : R) (hw : w*w + w + 1 = 0) :
    (a+b+c)*(a+b+c) + (d+e+f)*(d+e+f) + (g+h+i)*(g+h+i)
    + 2*((g + h*(w*w) + i*w)*(g + h*w + i*(w*w)) + (d + e*w + f*(w*w))*(d + e*(w*w) + f*w)
       + (a + b*(w*w) + c*w)*(a + b*w + c*(w*w)))
      = 3 * (a*a+b*b+c*c+d*d+e*e+f*f+g*g+h*h+i*i) := by
  grind
end
/-- three copies, all contents adding to zero: chance N = cubes + 6 lines (81 terms) -/
def W9 (a b c d e f g h i : Int) (x y : Fin 3) : Int :=
  match x, y with
  | 0,0 => a | 0,1 => b | 0,2 => c | 1,0 => d | 1,1 => e | 1,2 => f | 2,0 => g | 2,1 => h | 2,2 => i
def s3 (f : Fin 3 → Int) : Int := f 0 + f 1 + f 2
theorem three_copies (a b c d e f g h i : Int) :
    s3 (fun x => s3 fun y => s3 fun x' => s3 fun y' => W9 a b c d e f g h i x y * W9 a b c d e f g h i x' y'
      * W9 a b c d e f g h i (-x-x') (-y-y')) = cubes a b c d e f g h i + 6 * lines a b c d e f g h i := by
  have r : ∀ x y : Fin 3, -x-y = match x, y with
    | 0,0 => 0 | 0,1 => 2 | 0,2 => 1 | 1,0 => 2 | 1,1 => 1 | 1,2 => 0 | 2,0 => 1 | 2,1 => 0 | 2,2 => 2 := by decide
  simp only [s3, r, W9, cubes, lines]; grind
/-- bound 1/3 on the content zero of the cell left over gives determinant >= 0 -/
theorem det_nonneg (C S N : Int) (hN : N = C + 6*S) (b : 3*C ≤ N) : 0 ≤ 3*S - C := by omega
#print axioms det_identity
#print axioms purity_identity
#print axioms three_copies
