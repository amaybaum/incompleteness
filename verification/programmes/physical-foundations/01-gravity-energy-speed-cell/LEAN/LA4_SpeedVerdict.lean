/-
LA4_SpeedVerdict. Unequal couplings and one speed: what follows and what doesn't (A4: T1 end formula, T2, T6, T7).
Model: n forces with couplings a_i; species s has charge factors C_i(s); its speed shift is k * sum_i a_i C_i(s) (one number
k per field type). This formula is an INPUT here (A4's class, order g^2); it is not derived in Lean.
 no_kin          k = 0: all species agree for all couplings and charges
 protected_iff   k /= 0: two species agree for ALL couplings iff all charge factors agree
 ordered         k /= 0, D = C(s)-C(s') >= 0 with one > 0: NO positive couplings make them agree, equal or not
 obstruction     several species: if one real combination of the difference vectors is >= 0 with one entry > 0, no positive
                 couplings equalise all of them (necessity half of T6(c))
 compatible      unequal couplings with equal shifts, k /= 0, different charge factors: exists (tuned)
 equal_not_enough equal couplings with unequal shifts: exists.  With `compatible`: neither implies the other
 four_way        a quadratic form with one coefficient per axis, unchanged under permutations of 1,2,3 and the exchange
                 0 <-> 1, has four equal coefficients: the part that shifts the speed vanishes
 cubic_only      nearest failure: space permutations alone leave a speed shift
 tuned_unique    own bare number b per species, b + f b = v with slope of f below 1: at most one b reaches the target v
 slope_one       nearest failure: slope 1 allows every b
Does NOT say: that OI's fields obey the formula, that k /= 0 for them, or what the couplings are.
-/
open Lean.Grind
set_option linter.unusedSectionVars false
namespace LA4
section A
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
def S : (n : Nat) → (Fin n → R) → R
  | 0, _ => 0
  | n+1, f => f 0 + S n (fun i => f i.succ)
def dot {n : Nat} (w D : Fin n → R) : R := S n fun i => w i * D i
def shift {n : Nat} (k : R) (a C : Fin n → R) : R := k * dot a C
theorem S_nonneg : ∀ {n : Nat} (f : Fin n → R), (∀ i, 0 ≤ f i) → 0 ≤ S n f
  | 0, _, _ => by simp only [S]; exact Std.le_refl 0
  | n+1, f, h => by have := S_nonneg (fun i => f i.succ) fun i => h i.succ; have := h 0; simp only [S]; grind
theorem S_pos : ∀ {n : Nat} (f : Fin n → R), (∀ i, 0 ≤ f i) → (∃ j, 0 < f j) → 0 < S n f
  | 0, _, _, ⟨j, _⟩ => j.elim0
  | n+1, f, h, ⟨j, hj⟩ => by
    simp only [S]
    refine Fin.cases (motive := fun j => 0 < f j → 0 < f 0 + S n fun i => f i.succ) ?_ (fun i => ?_) j hj
    · intro h0; have := S_nonneg (fun i => f i.succ) fun i => h i.succ; grind
    · intro hi; have := S_pos (fun i => f i.succ) (fun i => h i.succ) ⟨i, hi⟩; have := h 0; grind
theorem S_lin : ∀ {n : Nat} (s t : R) (f g : Fin n → R), S n (fun i => s * f i + t * g i) = s * S n f + t * S n g
  | 0, _, _, _, _ => by simp only [S]; grind
  | n+1, s, t, f, g => by simp only [S]; rw [S_lin s t (fun i => f i.succ) fun i => g i.succ]; grind
/-- request 1: any number of forces -/
theorem dot_pos {n : Nat} (w D : Fin n → R) (hw : ∀ i, 0 < w i) (hD : ∀ i, 0 ≤ D i) (hj : ∃ j, 0 < D j) : 0 < dot w D :=
  S_pos _ (fun i => OrderedRing.mul_nonneg (Std.le_of_lt (hw i)) (hD i))
    (hj.elim fun j h => ⟨j, OrderedRing.mul_pos (hw j) h⟩)
theorem dot_sub {n : Nat} (a C C' : Fin n → R) : dot a (fun i => C i - C' i) = dot a C - dot a C' := by
  have := S_lin 1 (-1) (fun i => a i * C i) (fun i => a i * C' i)
  simp only [dot]
  rw [show (fun i => a i * (C i - C' i)) = fun i => 1 * (a i * C i) + (-1) * (a i * C' i) by funext i; grind, this]; grind
theorem no_kin {n : Nat} (a C C' : Fin n → R) : shift 0 a C = shift 0 a C' := by simp only [shift]; grind
theorem S_delta : ∀ {n : Nat} (D : Fin n → R) (i : Fin n), S n (fun j => (if j = i then 1 else 0) * D j) = D i
  | n+1, D, i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · have h : ∀ k : Fin n, ¬ k.succ = 0 := fun k => Fin.succ_ne_zero k
      have z := S_lin 0 0 (fun k : Fin n => D k.succ) fun k => D k.succ
      simp only [S, h, ite_true, ite_false]
      rw [show (fun k : Fin n => (0:R) * D k.succ) = fun k => 0 * D k.succ + 0 * D k.succ by funext k; grind, z]; grind
    · have z : ¬ (0 : Fin (n+1)) = j.succ := fun h => Fin.succ_ne_zero j h.symm
      have := S_delta (fun k => D k.succ) j
      simp only [S, z, ite_false, Fin.succ_inj, this]; grind
theorem protected_iff {n : Nat} (k : R) (hk : k ≠ 0) (C C' : Fin n → R) :
    (∀ a, shift k a C = shift k a C') ↔ ∀ i, C i = C' i := by
  constructor
  · intro h i
    have := h fun j => if j = i then 1 else 0
    simp only [shift, dot, S_delta] at this
    grind
  · intro h a; rw [show C = C' from funext h]
theorem ordered {n : Nat} (k : R) (hk : k ≠ 0) (a C C' : Fin n → R) (ha : ∀ i, 0 < a i)
    (h : ∀ i, C' i ≤ C i) (hj : ∃ j, C' j < C j) : shift k a C ≠ shift k a C' := by
  have := dot_pos a (fun i => C i - C' i) ha (fun i => by have := h i; grind) (hj.elim fun j h => ⟨j, by grind⟩)
  rw [dot_sub] at this
  simp only [shift]; intro e
  have z : k * (dot a C - dot a C') = 0 := by grind
  rcases Field.of_mul_eq_zero z with z | z
  · exact hk z
  · grind
/-- request 2: D j is the difference vector of the j-th pair, t the combination; m pairs, n forces -/
theorem obstruction {m n : Nat} (w : Fin n → R) (hw : ∀ i, 0 < w i) (D : Fin m → Fin n → R) (t : Fin m → R)
    (h : ∀ i, 0 ≤ S m fun j => t j * D j i) (hp : ∃ i, 0 < S m fun j => t j * D j i) :
    ¬ ∀ j, dot w (D j) = 0 := by
  intro z
  have pos := dot_pos w (fun i => S m fun j => t j * D j i) hw h hp
  have ex : ∀ (m : Nat) (D : Fin m → Fin n → R) (t : Fin m → R),
      dot w (fun i => S m fun j => t j * D j i) = S m fun j => t j * dot w (D j) := by
    intro m; induction m with
    | zero =>
      intro D t
      have := S_lin 0 0 (fun i : Fin n => w i) fun i => w i
      simp only [dot, S]
      rw [show (fun i : Fin n => w i * 0) = fun i => 0 * w i + 0 * w i by funext i; grind, this]; grind
    | succ m ih =>
      intro D t
      have e := ih (fun j => D j.succ) fun j => t j.succ
      have l := S_lin (t 0) 1 (fun i => w i * D 0 i) fun i => w i * S m fun j => t j.succ * D j.succ i
      simp only [dot] at e ⊢
      simp only [S]
      rw [show (fun i => w i * (t 0 * D 0 i + S m fun j => t j.succ * D j.succ i))
        = fun i => t 0 * (w i * D 0 i) + 1 * (w i * S m fun j => t j.succ * D j.succ i) by funext i; grind, l, e]; grind
  have s0 : (fun j => t j * dot w (D j)) = fun j => 0 * t j + 0 * t j := by funext j; rw [z j]; grind
  rw [ex, s0, S_lin] at pos
  grind
/-- request 3 -/
theorem tuned_unique (f : R → R) (L v b b' : R) (hL : L < 1)
    (hf : ∀ x y, y ≤ x → -(L * (x - y)) ≤ f x - f y) (h : b + f b = v) (h' : b' + f b' = v) : b = b' := by
  have key : ∀ x y, y < x → x + f x = v → y + f y = v → False := by
    intro x y hxy hx hy
    have a := hf x y (Std.le_of_lt hxy)
    have p : 0 < (1 - L) * (x - y) := OrderedRing.mul_pos (by grind) (by grind)
    grind
  rcases Std.lt_trichotomy b b' with c | c | c
  · exact (key b' b c h' h).elim
  · exact c
  · exact (key b b' c h h').elim
theorem slope_one : ∃ f : R → R, (∀ x y, y ≤ x → -(1 * (x - y)) ≤ f x - f y) ∧ ∀ b, b + f b = 0 :=
  ⟨fun x => -x, fun x y _ => by grind, fun b => by grind⟩
/-- request 4: quadratic form with one coefficient per axis; axis 0 is (rescaled) time -/
def form (a : Fin 4 → R) (p : Fin 4 → R) : R := S 4 fun i => a i * (p i * p i)
def ex (i j : Fin 4) (p : Fin 4 → R) : Fin 4 → R := fun k => if k = i then p j else if k = j then p i else p k
theorem four_way (a : Fin 4 → R) (h01 : ∀ p, form a (ex 0 1 p) = form a p) (h12 : ∀ p, form a (ex 1 2 p) = form a p)
    (h23 : ∀ p, form a (ex 2 3 p) = form a p) : a 0 = a 1 ∧ a 1 = a 2 ∧ a 2 = a 3 := by
  have e0 := h01 fun k => if k = 0 then 1 else 0
  have e1 := h12 fun k => if k = 1 then 1 else 0
  have e2 := h23 fun k => if k = 2 then 1 else 0
  simp [form, S, ex] at e0 e1 e2
  refine ⟨?_, ?_, ?_⟩ <;> grind
end A
/-- space permutations alone: form with coefficients (2,1,1,1) -/
theorem cubic_only : ∃ a : Fin 4 → Rat, (∀ p, form a (ex 1 2 p) = form a p) ∧ (∀ p, form a (ex 2 3 p) = form a p) ∧ a 0 ≠ a 1 := by
  refine ⟨fun i => if i = 0 then 2 else 1, fun p => ?_, fun p => ?_, by decide⟩ <;> simp [form, S, ex] <;> grind
/-- charge factors (C3, C2, Y^2) -/
def Q : Fin 3 → Rat := fun i => if i = 0 then 4/3 else if i = 1 then 3/4 else 1/36
def U : Fin 3 → Rat := fun i => if i = 0 then 4/3 else if i = 1 then 0 else 4/9
def L : Fin 3 → Rat := fun i => if i = 0 then 0 else if i = 1 then 3/4 else 1/4
/-- three different positive couplings (3 : 10 : 18), three species with different charge factors, one common shift -/
theorem compatible (k : Rat) : ∃ a : Fin 3 → Rat, (∀ i, 0 < a i) ∧ a 0 ≠ a 1 ∧ a 1 ≠ a 2 ∧ a 0 ≠ a 2 ∧
    shift k a Q = shift k a U ∧ shift k a U = shift k a L ∧ Q ≠ U ∧ U ≠ L := by
  refine ⟨fun i => if i = 0 then 3 else if i = 1 then 10 else 18, by decide, by decide, by decide, by decide, ?_, ?_, ?_, ?_⟩
  · have : dot (fun i : Fin 3 => if i = 0 then (3:Rat) else if i = 1 then 10 else 18) Q = dot (fun i : Fin 3 => if i = 0 then (3:Rat) else if i = 1 then 10 else 18) U := by decide +kernel
    simp only [shift, this]
  · have : dot (fun i : Fin 3 => if i = 0 then (3:Rat) else if i = 1 then 10 else 18) U = dot (fun i : Fin 3 => if i = 0 then (3:Rat) else if i = 1 then 10 else 18) L := by decide +kernel
    simp only [shift, this]
  · intro h; have := congrFun h 1; revert this; decide +kernel
  · intro h; have := congrFun h 0; revert this; decide +kernel
theorem equal_not_enough : shift 1 (fun _ => 1) Q ≠ shift 1 (fun _ => 1) U := by decide +kernel
end LA4
#print axioms LA4.no_kin
#print axioms LA4.dot_pos
#print axioms LA4.protected_iff
#print axioms LA4.ordered
#print axioms LA4.obstruction
#print axioms LA4.compatible
#print axioms LA4.equal_not_enough
#print axioms LA4.four_way
#print axioms LA4.cubic_only
#print axioms LA4.tuned_unique
#print axioms LA4.slope_one
