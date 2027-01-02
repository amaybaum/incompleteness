/-! LX, the auditor's probes (core Lean): what quoted theorems use, and two stronger forms. -/
/-- `chain_opposite` doesn't need "yes or no": whole-number answers whose product is 1 fail too. Real answers: ProbeM.lean. -/
theorem chain_without_two {G : Type} [Add G] (o : G) (f : G → Int) (q m : G) (h0 : o + o + o = o) (hm : q + q + m = o) (hm' : m + (q + q) = o)
    (rev : ∀ a, f (a + (q + q)) = - f a) (sure : ∀ a b c, a + b + c = o → f a * f b * f c = 1) : False := by
  have h1 := sure o o o h0
  have h2 := sure q q m hm
  have h3 := rev m
  rw [hm'] at h3
  have sq : ∀ x : Int, 0 ≤ x * x := fun x => by
    rcases Int.le_total 0 x with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have p : 0 < f o := by
    apply Classical.byContradiction; intro n
    have := Int.mul_nonpos_of_nonneg_of_nonpos (sq (f o)) (by omega : f o ≤ 0); omega
  have := Int.mul_nonpos_of_nonneg_of_nonpos (sq (f q)) (by omega : f m ≤ 0)
  omega
/-- Two different shares l1/n, l2/n: enough that the two LOST shares together are at most 1. Replaces `half_is_enough` for the joint law. -/
theorem two_lost_shares (Q d1 d2 l1 l2 n : Int) (a : -Q ≤ d1) (b : d1 ≤ Q) (c : -Q ≤ d2) (d : d2 ≤ Q) (h1 : l1 ≤ n) (h2 : l2 ≤ n) (h : n ≤ l1 + l2) :
    -(n*Q) ≤ (n-l1)*d1 + (n-l2)*d2 ∧ (n-l1)*d1 + (n-l2)*d2 ≤ n*Q := by
  have hQ : 0 ≤ Q := by omega
  have u1 := Int.mul_le_mul_of_nonneg_left b (show 0 ≤ n - l1 by omega)
  have u2 := Int.mul_le_mul_of_nonneg_left d (show 0 ≤ n - l2 by omega)
  have v1 := Int.mul_le_mul_of_nonneg_left a (show 0 ≤ n - l1 by omega)
  have v2 := Int.mul_le_mul_of_nonneg_left c (show 0 ≤ n - l2 by omega)
  have w := Int.mul_le_mul_of_nonneg_right (show (n-l1)+(n-l2) ≤ n by omega) hQ
  rw [Int.add_mul] at w
  rw [Int.mul_neg] at v1 v2
  omega
/-- shares 1/2 (two partners) and 1/3 (one partner): the miss can exceed a quarter turn -/
theorem half_not_enough : ¬ ((6-3)*1 + (6-2)*1 ≤ (6:Int)*1) := by decide
/-- `half_kick` needs kicks that depend on a body's OWN contents only. Here the change depends on both contents, is one-to-one,
keeps the product for every pair, and twice the change does alter the single answer. -/
def lab (a : Fin 3) : Bool := a == 2
def T (x : Fin 3 × Fin 3) : Fin 3 × Fin 3 := if x.1 = x.2 then (x.1 + 1, x.2 + 1) else x
theorem own_contents_needed : (∀ a b c d, T (a, b) = T (c, d) → (a, b) = (c, d)) ∧ (∀ a b, (lab (T (a, b)).1 ^^ lab (T (a, b)).2) = (lab a ^^ lab b)) ∧
    lab (T (T (0, 0))).1 ≠ lab 0 := by decide
/-- `own_kind` beyond two values: p in {0,1,2,3}, even over {0,2}. Reading by matter of the same make doesn't show; p is neither known nor even. -/
def mu (k : Fin 4) : Nat := if k.val % 2 = 0 then 1 else 0
theorem third_case : ∀ y : Fin 4, mu 0 * mu y + mu 1 * mu (y - 1) + mu 2 * mu (y - 2) + mu 3 * mu (y - 3) = 2 * mu y := by decide
/-- `must_change` needs the reading of XZ to be right: if it shows a wrong XZ (r), nothing has to change. -/
theorem right_reading_needed : ∃ x1 y1 z1 x2 y2 z2 r b c : Int, (x1*x2)*(y1*y2)*(z1*z2) = -1 ∧ r*b*c = 1 ∧ r ≠ x1*z2 ∧ b = y1*y2 ∧ c = z1*x2 :=
  ⟨1, 1, 1, 1, 1, -1, 1, 1, 1, by decide, by decide, by decide, by decide, by decide⟩
#print axioms chain_without_two
#print axioms two_lost_shares
#print axioms half_not_enough
#print axioms own_contents_needed
#print axioms third_case
#print axioms right_reading_needed
