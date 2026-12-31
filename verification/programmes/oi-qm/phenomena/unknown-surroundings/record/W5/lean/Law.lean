import Step
/-! The closed field solves the line rule; the counting law. -/
namespace Count
open Classical
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
variable (F G : Int → Int)

/-- w is the line number of an up signal: it stands at height t - w while it is free -/
def Up (w : Int) : Prop := ∃ n, F n = F (n-1)+1 ∧ w = 2*n+2*F n-1
def Dn (w : Int) : Prop := ∃ n, G n = G (n-1)+1 ∧ w = 2*n+2*G n-2
/-- the field: slice 0 is the source cell and the signals; later slices are the cells of light true -/
noncomputable def light (t : Nat) (z : Int) : Bool :=
  if t = 0 then decide (z = 0 ∨ Up F (-z) ∨ Dn G z) else decide (Cell F G t z true)

variable {F G}

theorem step (cF : Cnt F) (cG : Cnt G) {t z : Int} (ht : 2 ≤ t) {w : Bool} (c : Cell F G t z w) :
    ∃ v l r p q : Bool, Cell F G t z v ∧ Cell F G t (z-1) l ∧ Cell F G t (z+1) r ∧ Cell F G (t-1) z p ∧ Cell F G (t+1) z q ∧ q = rule p l v r := by
  cases c with
  | mid h n d i j s _ a _ => exact step_mid cF cG ht a
  | low m r _ a _ => exact step_low cF cG ht a
  | high m r _ a _ => exact step_high cF cG ht a

theorem row2 (cF : Cnt F) (cG : Cnt G) : ∀ z, ∃ v, Cell F G 2 z v := by
  have base : ∃ v, Cell F G 2 0 v := ⟨true, mk0T (h := 0) (n := 0) (d := 2) (i := 0) (j := 0) 0 0 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)⟩
  have pos : ∀ k : Nat, ∃ v, Cell F G 2 (k:Int) v := by
    intro k
    induction k with
    | zero => exact base
    | succ k ih =>
      obtain ⟨v, c⟩ := ih
      obtain ⟨_, _, r, _, _, _, _, e, _⟩ := step cF cG (by omega) c
      exact ⟨r, by simpa using e⟩
  have neg : ∀ k : Nat, ∃ v, Cell F G 2 (-(k:Int)) v := by
    intro k
    induction k with
    | zero => exact base
    | succ k ih =>
      obtain ⟨v, c⟩ := ih
      obtain ⟨_, l, _, _, _, _, e, _, _⟩ := step cF cG (by omega) c
      exact ⟨l, by rw [show -(((k+1 : Nat)):Int) = -(k:Int) - 1 by omega]; exact e⟩
  intro z
  rcases Int.le_total 0 z with h | h
  · have := pos z.toNat; rwa [show ((z.toNat : Nat) : Int) = z by omega] at this
  · have := neg (-z).toNat; rwa [show -(((-z).toNat : Nat) : Int) = z by omega] at this

theorem rows (cF : Cnt F) (cG : Cnt G) (k : Nat) : ∀ z, ∃ v, Cell F G ((k:Int)+2) z v := by
  induction k with
  | zero => simpa using row2 cF cG
  | succ k ih =>
    intro z
    obtain ⟨v, c⟩ := ih z
    obtain ⟨_, _, _, _, q, _, _, _, _, e, _⟩ := step cF cG (by omega) c
    exact ⟨q, by rw [show (((k+1 : Nat)):Int)+2 = (k:Int)+2+1 by omega]; exact e⟩

theorem light_of (cF : Cnt F) (cG : Cnt G) {t : Nat} (ht : 1 ≤ t) {z : Int} {v : Bool} (c : Cell F G t z v) : light F G t z = v := by
  unfold light
  rw [ite_eq_right (by omega)]
  cases v with
  | true => exact decide_eq_true c
  | false => exact decide_eq_false fun e => Bool.noConfusion (Cell.unique cF cG (by omega) e c)

theorem law_late (cF : Cnt F) (cG : Cnt G) (k : Nat) (z : Int) :
    light F G (k+3) z = rule (light F G (k+1) z) (light F G (k+2) (z-1)) (light F G (k+2) z) (light F G (k+2) (z+1)) := by
  obtain ⟨v, c⟩ := rows cF cG k z
  obtain ⟨v, l, r, p, q, cv, cl, cr, cp, cq, e⟩ := step cF cG (by omega) c
  rw [light_of cF cG (t := k+3) (by omega) (v := q) (by rw [show ((k+3 : Nat):Int) = (k:Int)+2+1 by omega]; exact cq),
    light_of cF cG (t := k+1) (by omega) (v := p) (by rw [show ((k+1 : Nat):Int) = (k:Int)+2-1 by omega]; exact cp),
    light_of cF cG (t := k+2) (by omega) (v := l) cl, light_of cF cG (t := k+2) (by omega) (v := v) cv, light_of cF cG (t := k+2) (by omega) (v := r) cr]
  exact e

/-! ### the first two slices -/
theorem up_ge (cF : Cnt F) {w : Int} (h : Up F w) : 5 ≤ w := by
  obtain ⟨n, a, b⟩ := h; have := cF.small n; have := cF.small (n-1); omega
theorem dn_ge (cG : Cnt G) {w : Int} (h : Dn G w) : 4 ≤ w := by
  obtain ⟨n, a, b⟩ := h; have := cG.small n; have := cG.small (n-1); omega
theorem up_far (cF : Cnt F) {w w' : Int} (h : Up F w) (h' : Up F w') : w = w' ∨ w + 4 ≤ w' ∨ w' + 4 ≤ w := by
  obtain ⟨n, a, b⟩ := h; obtain ⟨m, c, d⟩ := h'
  have x := cF.cmp n (m-1); have y := cF.cmp m (n-1); have w := cF.cmp n m; omega
theorem dn_far (cG : Cnt G) {w w' : Int} (h : Dn G w) (h' : Dn G w') : w = w' ∨ w + 4 ≤ w' ∨ w' + 4 ≤ w := by
  obtain ⟨n, a, b⟩ := h; obtain ⟨m, c, d⟩ := h'
  have x := cG.cmp n (m-1); have y := cG.cmp m (n-1); have w := cG.cmp n m; omega
theorem up_cell (cF : Cnt F) {t z : Int} (ht : t = 1 ∨ t = 2) (h : Up F (t-z)) : Cell F G t z true := by
  obtain ⟨n, a, b⟩ := h
  have x := cF.small n; have y := cF.small (n-1); have w := cF.st n
  exact mkSLT (m := n) (r := 0) (by unfold Low; omega) (by unfold LowLit; omega)
theorem dn_cell (cG : Cnt G) {t z : Int} (ht : t = 1 ∨ t = 2 ∧ z ≠ 2) (h : Dn G (t+z)) : Cell F G t z true := by
  obtain ⟨n, a, b⟩ := h
  have x := cG.small n; have y := cG.small (n-1); have w := cG.st n
  exact mkSHT (m := n) (r := 0) (by unfold High; omega) (by unfold HighLit; omega)
theorem mid_early (cF : Cnt F) (cG : Cnt G) {t z h n d i j s : Int} (ht : t = 1 ∨ t = 2) (c : Mid F G t z h n d i j s)
    (l : MidLit F G h n d i j s) : z = 0 ∨ t = 1 ∧ z = 1 ∨ t = 2 ∧ (z = -1 ∨ z = 2) := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9⟩ := c
  have x := cF.small (n-j); have y := cG.small (n+h-i)
  have x1 := cF.small (n-j-1); have y1 := cG.small (n+h-i+1)
  rw [← a4] at x; rw [← a5] at y
  clear a4 a5
  have i0 : i = 0 := by rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases x with x | x <;> rcases y with y | y <;> omega
  have j0 : j = 0 := by rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases y with y | y <;> omega
  subst i0; subst j0
  have s0 : s = 0 := by rcases a1 with ⟨a0, a1⟩ | ⟨a0, a1⟩ <;> rcases a9 with a9 | ⟨a9, a9 | a9⟩ <;> omega
  subst s0
  unfold MidLit at l
  have l : h = 0 ∨ h < 0 ∧ d = 1 ∨ 0 < h ∧ d = 2 := by omega
  omega
theorem slice1 (cF : Cnt F) (cG : Cnt G) (z : Int) : Cell F G 1 z true ↔ z = 0 ∨ z = 1 ∨ Up F (1-z) ∨ Dn G (1+z) := by
  constructor
  · intro c
    cases c with
    | mid h n d i j s _ a l => have := mid_early cF cG (.inl rfl) a (l.mp rfl); omega
    | low m r _ a l => obtain ⟨l1, l2, l3⟩ := l.mp rfl; exact .inr (.inr (.inl ⟨m, l2, by unfold Low at a; omega⟩))
    | high m r _ a l => obtain ⟨l1, l2⟩ := l.mp rfl; exact .inr (.inr (.inr ⟨m, l2, by unfold High at a; omega⟩))
  · rintro (rfl | rfl | h | h)
    · exact mk0T (h := 0) (n := 0) (d := 1) (i := 0) (j := 0) 0 0 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
    · exact mk0T (h := 1) (n := -1) (d := 2) (i := 0) (j := 0) (-1) 0 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
    · exact up_cell cF (.inl rfl) h
    · exact dn_cell cG (.inl rfl) h
theorem slice2 (cF : Cnt F) (cG : Cnt G) (z : Int) : Cell F G 2 z true ↔ z = 0 ∨ z = -1 ∨ z = 2 ∨ Up F (2-z) ∨ Dn G (2+z) := by
  constructor
  · intro c
    cases c with
    | mid h n d i j s _ a l => have := mid_early cF cG (.inr rfl) a (l.mp rfl); omega
    | low m r _ a l => obtain ⟨l1, l2, l3⟩ := l.mp rfl; exact .inr (.inr (.inr (.inl ⟨m, l2, by unfold Low at a; omega⟩)))
    | high m r _ a l => obtain ⟨l1, l2⟩ := l.mp rfl; exact .inr (.inr (.inr (.inr ⟨m, l2, by unfold High at a; omega⟩)))
  · rintro (rfl | rfl | rfl | h | h)
    · exact mk0T (h := 0) (n := 0) (d := 2) (i := 0) (j := 0) 0 0 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
    · exact mk0T (h := -1) (n := 1) (d := 1) (i := 0) (j := 0) 1 0 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
    · exact mk0T (h := 2) (n := -1) (d := 2) (i := 0) (j := 0) (-1) 1 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
    · exact up_cell cF (.inr rfl) h
    · by_cases e : z = 2
      · subst e
        exact mk0T (h := 2) (n := -1) (d := 2) (i := 0) (j := 0) (-1) 1 (cF.lo _ (by omega)) (cG.lo _ (by omega)) (by omega)
      · exact dn_cell cG (.inr ⟨rfl, e⟩) h
theorem slice0_eq (z : Int) : light F G 0 z = decide (z = 0 ∨ Up F (-z) ∨ Dn G z) := by unfold light; rw [ite_eq_left rfl]
/-- slice 1: the two cells of the source, every up signal one cell higher, every down signal one cell lower -/
theorem slice1_eq (cF : Cnt F) (cG : Cnt G) (z : Int) : light F G 1 z = decide (z = 0 ∨ z = 1 ∨ Up F (1-z) ∨ Dn G (1+z)) := by
  unfold light; rw [ite_eq_right (by omega)]; exact decide_eq_decide.mpr (slice1 cF cG z)

theorem dT {p : Prop} (h : p) : decide p = true := decide_eq_true h
theorem dF {p : Prop} (h : ¬ p) : decide p = false := decide_eq_false h
theorem law_zero (cF : Cnt F) (cG : Cnt G) (z : Int) :
    light F G 2 z = rule (light F G 0 z) (light F G 1 (z-1)) (light F G 1 z) (light F G 1 (z+1)) := by
  have e2 : light F G 2 z = decide (z = 0 ∨ z = -1 ∨ z = 2 ∨ Up F (2-z) ∨ Dn G (2+z)) := by
    unfold light; rw [ite_eq_right (by omega)]; exact decide_eq_decide.mpr (slice2 cF cG z)
  rw [e2, slice0_eq, slice1_eq cF cG, slice1_eq cF cG, slice1_eq cF cG]
  rw [show (1:Int)-(z-1) = 2-z by omega, show (1:Int)+(z-1) = z by omega, show (1:Int)-(z+1) = -z by omega, show (1:Int)+(z+1) = 2+z by omega]
  have g1 := fun h => up_ge cF (w := 2-z) h
  have g2 := fun h => up_ge cF (w := 1-z) h
  have g3 := fun h => up_ge cF (w := -z) h
  have k1 := fun h => dn_ge cG (w := 2+z) h
  have k2 := fun h => dn_ge cG (w := 1+z) h
  have k3 := fun h => dn_ge cG (w := z) h
  have f1 := fun h h' => up_far cF (w := 2-z) (w' := 1-z) h h'
  have f2 := fun h h' => up_far cF (w := 2-z) (w' := -z) h h'
  have f3 := fun h h' => up_far cF (w := 1-z) (w' := -z) h h'
  have m1 := fun h h' => dn_far cG (w := 2+z) (w' := 1+z) h h'
  have m2 := fun h h' => dn_far cG (w := 2+z) (w' := z) h h'
  have m3 := fun h h' => dn_far cG (w := 1+z) (w' := z) h h'
  by_cases a1 : Up F (2-z) <;> by_cases a2 : Up F (1-z) <;> by_cases a3 : Up F (-z) <;>
  by_cases b1 : Dn G (2+z) <;> by_cases b2 : Dn G (1+z) <;> by_cases b3 : Dn G z <;>
  simp only [a1, a2, a3, b1, b2, b3, true_implies, false_implies, forall_const] at g1 g2 g3 k1 k2 k3 f1 f2 f3 m1 m2 m3 <;>
  first
  | (exfalso; omega)
  | (simp only [a1, a2, a3, b1, b2, b3, or_true, or_false, true_or]
     by_cases z0 : z = 0
     · first | (exfalso; omega) | (subst z0; decide)
     by_cases z1 : z = -1
     · first | (exfalso; omega) | (subst z1; decide)
     by_cases z2 : z = 2
     · first | (exfalso; omega) | (subst z2; decide)
     by_cases z3 : z = 1
     · first | (exfalso; omega) | (subst z3; decide)
     have z4 : ¬ z - 1 = 0 := by omega
     have z5 : ¬ z - 1 = 1 := by omega
     have z6 : ¬ z + 1 = 0 := by omega
     have z7 : ¬ z + 1 = 1 := by omega
     simp [z0, z1, z2, z3, z4, z5, z6, z7, rule])

/-- **The closed field solves the line rule at every cell and tick, for every pair of endless words.** -/
theorem line_law (cF : Cnt F) (cG : Cnt G) (t : Nat) (z : Int) :
    light F G (t+2) z = xor (light F G t z) (decide ((light F G (t+1) (z-1)).toNat + (light F G (t+1) (z+1)).toNat > (light F G (t+1) z).toNat)) := by
  cases t with
  | zero => exact law_zero cF cG z
  | succ k => exact law_late cF cG k z

/-! ### Counting -/
/-- **Counting law for endless words.**  At tick t = 3n+d the source stands at height j - i, where i = F (n-j) ups and j = G (n-i) downs
have arrived so far; its cell is lit. -/
theorem height (cF : Cnt F) (cG : Cnt G) (t : Nat) (ht : 1 ≤ t) (n d i j : Int) (e : (t:Int) = 3*n+d) (d0 : 0 ≤ d) (d2 : d ≤ 2)
    (hi : i = F (n-j)) (hj : j = G (n-i)) (alive : 1 ≤ n-i ∨ 1 ≤ d ∧ 0 ≤ n-i) : light F G t (j-i) = true := by
  refine light_of cF cG ht (mk0T (h := 0) (n := n) (d := d) (i := i) (j := j) (n-j) (n-i) hi.symm hj.symm ?_)
  omega
theorem none_cnt : Cnt (fun _ => 0) := ⟨fun _ _ => rfl, fun _ => by omega⟩
/-- the source without any signal -/
noncomputable def lone : Nat → Int → Bool := light (fun _ => 0) (fun _ => 0)
/-- its closed form -/
theorem lone_eq (t : Nat) (h : Int) (ht : 1 ≤ t) (r : 1 - t ≤ h ∧ h ≤ t) :
    lone t h = decide (h = 0 ∨ h < 0 ∧ ((t:Int) + h) % 3 = 1 ∨ 0 < h ∧ ((t:Int) - h) % 3 = 0) := by
  by_cases l : h = 0 ∨ h < 0 ∧ ((t:Int) + h) % 3 = 1 ∨ 0 < h ∧ ((t:Int) - h) % 3 = 0
  · rw [decide_eq_true l]
    refine light_of none_cnt none_cnt ht ?_
    by_cases s : h ≤ 0
    · exact mk0T (h := h) (n := (t-2*h)/3) (d := (t-2*h)%3) (i := 0) (j := 0) ((t-2*h)/3) ((t-2*h)/3+h) rfl rfl (by omega)
    · exact mk0T (h := h) (n := (t-h-1)/3) (d := (t-h-1)%3) (i := 0) (j := 0) ((t-h-1)/3) ((t-h-1)/3+h) rfl rfl (by omega)
  · rw [decide_eq_false l]
    refine light_of none_cnt none_cnt ht ?_
    by_cases s : h ≤ 0
    · exact mk0N (h := h) (n := (t-2*h)/3) (d := (t-2*h)%3) (i := 0) (j := 0) ((t-2*h)/3) ((t-2*h)/3+h) rfl rfl (by omega)
    · exact mk0N (h := h) (n := (t-h-1)/3) (d := (t-h-1)%3) (i := 0) (j := 0) ((t-h-1)/3) ((t-h-1)/3+h) rfl rfl (by omega)
/-- **After the words.**  If N ups and M downs come in slots up to K and none later, then from tick 3(K+N+M)+5r+3 on the field within r cells
of height M - N is exactly the field of the lone source moved by M - N: the count sits in the position and in the phase of the trains. -/
theorem after (cF : Cnt F) (cG : Cnt G) (N M K : Int) (hK : 0 ≤ K) (fN : ∀ n, K ≤ n → F n = N) (gM : ∀ n, K ≤ n → G n = M)
    (r : Int) (hr : 0 ≤ r) (t : Nat) (ht : 3*(K+N+M)+5*r+3 ≤ t) (h : Int) (h1 : -r ≤ h) (h2 : h ≤ r) :
    light F G t (h + (M-N)) = lone t h := by
  have n0 : 0 ≤ N := by have := cF.small K; have := fN K (by omega); omega
  have m0 : 0 ≤ M := by have := cG.small K; have := gM K (by omega); omega
  have t1 : 1 ≤ t := by omega
  rw [lone_eq t h t1 (by omega)]
  by_cases l : h = 0 ∨ h < 0 ∧ ((t:Int) + h) % 3 = 1 ∨ 0 < h ∧ ((t:Int) - h) % 3 = 0
  · rw [decide_eq_true l]
    refine light_of cF cG t1 ?_
    by_cases s : h ≤ 0
    · exact mk0T (h := h) (n := (t-2*h)/3) (d := (t-2*h)%3) (i := N) (j := M) ((t-2*h)/3-M) ((t-2*h)/3+h-N) (fN _ (by omega)) (gM _ (by omega)) (by omega)
    · exact mk0T (h := h) (n := (t-h-1)/3) (d := (t-h-1)%3) (i := N) (j := M) ((t-h-1)/3-M) ((t-h-1)/3+h-N) (fN _ (by omega)) (gM _ (by omega)) (by omega)
  · rw [decide_eq_false l]
    refine light_of cF cG t1 ?_
    by_cases s : h ≤ 0
    · exact mk0N (h := h) (n := (t-2*h)/3) (d := (t-2*h)%3) (i := N) (j := M) ((t-2*h)/3-M) ((t-2*h)/3+h-N) (fN _ (by omega)) (gM _ (by omega)) (by omega)
    · exact mk0N (h := h) (n := (t-h-1)/3) (d := (t-h-1)%3) (i := N) (j := M) ((t-h-1)/3-M) ((t-h-1)/3+h-N) (fN _ (by omega)) (gM _ (by omega)) (by omega)
end Count
#print axioms Count.line_law
#print axioms Count.after
