import Shuffle
/-! Two copies side by side: capacity and half-step forbid what one copy alone would allow. -/
namespace Q
open HD
variable {V : World Two om2}
/-- **Uncertainty from copies.**  With capacity 4 and a half-step, no preparation of two carriers has X AND Z certain on both.
So if a one-carrier preparation with both answers certain could be made twice, side by side, the conditions would fail. -/
theorem no_double_knowledge [Nonempty V.P] (cap : Cap V 4) {act sX sZ} (h : Exchange V Prod.mk act sX sZ) (half : (sX ^^ sZ) = true)
    (s : V.P) {a b c d} (h1 : Sure V s (1,0) a) (h2 : Sure V s (2,0) b) (h3 : Sure V s (0,1) c) (h4 : Sure V s (0,2) d) : False := by
  obtain ⟨K, L, odd⟩ := capacity_and_half_step cap h half
  have xx := third_sure L.l0 (by decide) (by decide) h1 h3
  have zz := third_sure L.l1 (by decide) (by decide) h2 h4
  have xz := third_sure L.l2 (by decide) (by decide) h1 h4
  have zx := third_sure L.l3 (by decide) (by decide) h2 h3
  have y := third_sure L.l4 (by decide) (by decide) xx zz
  have y' := third_sure L.l5 (by decide) (by decide) zx xz
  have e := y.uniq y'
  revert odd e
  generalize K 0 = k0; generalize K 1 = k1; generalize K 2 = k2; generalize K 3 = k3; generalize K 4 = k4; generalize K 5 = k5
  clear xx zz xz zx y y' h1 h2 h3 h4 L h half cap
  revert a b c d k0 k1 k2 k3 k4 k5; decide
/-- one direction of a pair: what the near side's joint question r reads when the far side has settled x₂ and x₂' -/
theorem box_half {Qu : Type} {om : Qu → Qu → Bool} {W : World Qu om} {p p' q q' P Q' r : Qu} {k k' k''}
    (f : Fixed W p q P k) (f' : Fixed W p' q' Q' k') (g : Fixed W P Q' r k'') (c1 : om P p = false) (c2 : om P q = false)
    (c3 : om Q' p' = false) (c4 : om Q' q' = false) (c5 : om r P = false) (c6 : om r Q' = false) {s a a' b b'}
    (h1 : Sure W s p a) (h2 : Sure W s q b) (h3 : Sure W s p' a') (h4 : Sure W s q' b') :
    Sure W s r ((a ^^ b ^^ k) ^^ (a' ^^ b' ^^ k') ^^ k'') :=
  third_sure g c5 c6 (third_sure f c1 c2 h1 h2) (third_sure f' c3 c4 h3 h4)
/-- **Two boxes.**  Pair A = carriers 1,2; pair B = carriers 3,4.  If the four comparisons of A are certain (values a b c d for XX, ZX, XZ, ZZ)
and two of B (values e f for XX and ZX), then the near side's joint question YY on carriers 1 and 3 is certain in two ways.
Hence a+b+c+d = the sum of the six line constants involved (0 in the quantum rule and in the sign-free rule): pair A is ordinary. -/
theorem two_boxes {Qu : Type} {om : Qu → Qu → Bool} {W : World Qu om} {xx zx xz zz xx' zx' P1 P2 P3 P4 r : Qu} {k1 k2 k3 k4 k5 k6}
    (f1 : Fixed W xx xx' P1 k1) (f2 : Fixed W zx zx' P2 k2) (g : Fixed W P1 P2 r k5)
    (f3 : Fixed W xz xx' P3 k3) (f4 : Fixed W zz zx' P4 k4) (g' : Fixed W P3 P4 r k6)
    (o : om P1 xx = false ∧ om P1 xx' = false ∧ om P2 zx = false ∧ om P2 zx' = false ∧ om r P1 = false ∧ om r P2 = false ∧
         om P3 xz = false ∧ om P3 xx' = false ∧ om P4 zz = false ∧ om P4 zx' = false ∧ om r P3 = false ∧ om r P4 = false)
    {s a b c d e f} (h1 : Sure W s xx a) (h2 : Sure W s zx b) (h3 : Sure W s xz c) (h4 : Sure W s zz d) (h5 : Sure W s xx' e) (h6 : Sure W s zx' f) :
    (a ^^ b ^^ c ^^ d) = (k1 ^^ k2 ^^ k3 ^^ k4 ^^ k5 ^^ k6) := by
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12⟩ := o
  have A := box_half f1 f2 g o1 o2 o3 o4 o5 o6 h1 h5 h2 h6
  have B := box_half f3 f4 g' o7 o8 o9 o10 o11 o12 h3 h5 h4 h6
  have E := A.uniq B
  clear A B h1 h2 h3 h4 h5 h6 f1 f2 f3 f4 g g' o1 o2 o3 o4 o5 o6 o7 o8 o9 o10 o11 o12
  revert a b c d e f k1 k2 k3 k4 k5 k6; decide
#print axioms no_double_knowledge
#print axioms two_boxes
end Q
