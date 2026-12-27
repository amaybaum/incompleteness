import BinaryScores

/- The input order is the constant, the two labels, then their product.
   The output order is the constant, the two literal answers, then their
   product. Each entry is the expectation of the corresponding product. -/
open Lean.Grind Std Exclusion FiniteRun BinaryChannel BinaryScores
open AddCommGroup AddCommMonoid OrderedRing
namespace CharacterMatrix
variable {X R : Type} [CommRing R]

inductive Mode where
  | unit | first | second | parity
  deriving DecidableEq

def character (u v : X → R) : Mode → (X → R)
  | .unit => fun _ => 1
  | .first => u
  | .second => v
  | .parity => both u v

def matrix (m : Run X R) (u v x y : X → R) (i j : Mode) : R :=
  corr m (character u v i) (character x y j)

def minor (M : Mode → Mode → R) (i j k : Mode) : R :=
  M i .first * (M j .second * M k .parity - M j .parity * M k .second)
  - M i .second * (M j .first * M k .parity - M j .parity * M k .first)
  + M i .parity * (M j .first * M k .second - M j .second * M k .first)

def det (M : Mode → Mode → R) : R :=
  M .unit .unit * minor M .first .second .parity
  - M .first .unit * minor M .unit .second .parity
  + M .second .unit * minor M .unit .first .parity
  - M .parity .unit * minor M .unit .first .second

theorem right_one (m : Run X R) (f : X → R) :
    corr m f (fun _ => 1) = m.eval f := by simp only [corr, Semiring.mul_one]

theorem factor (m : Run X R) (u v x y : X → R)
    (norm : mass m = 1) (hu : m.eval u = 0) (hv : m.eval v = 0)
    (uv : corr m u v = 0)
    (hx : corr m (both u v) x = 0) (hy : corr m (both u v) y = 0) :
    det (matrix m u v x y) =
      corr m (both u v) (both x y) * (corr m u x * corr m v y - corr m u y * corr m v x) := by
  change m.eval (both u v) = 0 at uv
  unfold mass at norm
  simp only [det, minor, matrix, character, right_one, norm, hu, hv, uv, hx, hy]
  grind

abbrev Sample := Cell × Cell
def sign (b : Bit) : R := if b = 0 then 1 else -1

def u (z : Sample) : R := sign z.1.1
def v (z : Sample) : R := sign z.1.2
def x (z : Sample) : R := sign z.2.1
def y (z : Sample) : R := sign z.2.2

theorem sign_cases (b : Bit) : (sign b : R) = 1 ∨ (sign b : R) = -1 := by
  rcases bits b with rfl|rfl
  · exact .inl rfl
  · exact .inr rfl

def trial (q : R) (P : Cell → Cell → R) : Run Sample R :=
  bind (table grid (fun _ => q)) fun labels =>
    push (table grid (P labels)) (Prod.mk labels)

/-- Both sums have mass two for a normalised conditional table.
    Leaving the common factor unscaled preserves the marginal test. -/
def evenSum (P : Cell → Cell → R) (z : Cell) : R := P (0,0) z + P (1,1) z
def oddSum (P : Cell → Cell → R) (z : Cell) : R := P (0,1) z + P (1,0) z

theorem label_law (q : R) (P : Cell → Cell → R)
    (norm : ∀ i, tot grid.pts (P i) = 1) (f : Cell → R) :
    (trial q P).eval (fun z => f z.1) = q * tot grid.pts f := by
  change tot grid.pts (fun i => q * tot grid.pts (fun z => P i z * f i)) = _
  rw [← scale]
  apply congrArg (tot grid.pts)
  funext i
  have e : (fun z => P i z * f i) = fun z => f i * P i z :=
    funext fun _ => CommSemiring.mul_comm ..
  rw [e, scale, norm, Semiring.mul_one]

theorem centred (q : R) (hq : q+q+q+q = 1) (P : Cell → Cell → R)
    (norm : ∀ i, tot grid.pts (P i) = 1) :
    mass (trial q P) = 1 ∧ (trial q P).eval u = 0 ∧
    (trial q P).eval v = 0 ∧ corr (trial q P) u v = 0 := by
  have h0 := label_law q P norm (fun _ => 1)
  have ha := label_law q P norm (fun i => sign i.1)
  have hb := label_law q P norm (fun i => sign i.2)
  have hc := label_law q P norm (fun i => sign i.1 * sign i.2)
  unfold mass corr u v
  rw [h0, ha, hb, hc]
  simp only [grid,tot,show (sign 0 : R) = 1 from rfl,show (sign 1 : R) = -1 from rfl]
  grind

theorem parity_moment (q : R) (P : Cell → Cell → R) (g : Cell → R) :
    corr (trial q P) (both u v) (fun z => g z.2) =
    q * (ip grid (evenSum P) g - ip grid (oddSum P) g) := by
  change tot grid.pts (fun i => q * tot grid.pts (fun z =>
    P i z * ((sign i.1 * sign i.2) * g z))) = _
  simp only [grid,tot,ip,evenSum,oddSum,show (sign 0 : R) = 1 from rfl,
    show (sign 1 : R) = -1 from rfl]
  grind

theorem hidden (q : R) (P : Cell → Cell → R)
    (h : matched (evenSum P) (oddSum P)) :
    corr (trial q P) (both u v) x = 0 ∧ corr (trial q P) (both u v) y = 0 := by
  have aux (g : Cell → R) (e : balanced g) :
      corr (trial q P) (both u v) (fun z => g z.2) = 0 := by
    unfold balanced at e
    rw [parity_moment, gap_factor _ _ _ h, e, sub_self, Semiring.mul_zero, Semiring.mul_zero]
  exact ⟨aux (fun z => sign z.1) rfl,
    aux (fun z => sign z.2) (add_comm _ _)⟩

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem trial_positive (q : R) (hq : q+q+q+q = 1) (P : Cell → Cell → R)
    (h : stochastic grid P) : positive (trial q P) := by
  have pos : 0 ≤ q := by grind
  exact positive_bind _ _ (positive_table _ _ (fun _ => pos)) fun i =>
    positive_push _ _ (positive_table _ _ (h i).1)

/-- Above the ordinary line the character determinant is strictly positive,
    with a quantitative lower bound. Only the two marginal equalities
    between parity mixtures are imposed on the answers. -/
theorem determinant_bound (q : R) (hq : q+q+q+q = 1) (P : Cell → Cell → R)
    (p : stochastic grid P) (h : matched (evenSum P) (oddSum P))
    (above : 1 < corr (trial q P) u x + corr (trial q P) v y) :
    let m := trial q P
    let d := corr m u x + corr m v y - 1
    0 < d^2 ∧ d^2 ≤ det (matrix m u v x y) := by
  obtain ⟨hn,hu,hv,uv⟩ := centred q hq P (fun i => (p i).2)
  obtain ⟨hx,hy⟩ := hidden q P h
  obtain ⟨c,r,s⟩ := bounds _ (trial_positive q hq P p) hn u v x y
    (fun _ => sign_cases _) (fun _ => sign_cases _) (fun _ => sign_cases _)
    (fun _ => sign_cases _) uv
  dsimp only
  rw [factor _ _ _ _ _ hn hu hv uv hx hy]
  exact BinaryScores.lower _ _ _ _ _ c r s above

end CharacterMatrix
