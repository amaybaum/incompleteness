/-! L4. Kept and restored constraints (B: T1, T6, T7, T10). -/
universe u
def it {X : Type u} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => it f n (f x)
theorem it_succ {X : Type u} (f : X → X) (n : Nat) (x : X) : it f (n+1) x = f (it f n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [it, ih, it]
theorem it_add {X : Type u} (f : X → X) (m n : Nat) (x : X) : it f (m+n) x = it f n (it f m x) := by
  induction m generalizing x with
  | zero => simp [it]
  | succ m ih => rw [Nat.succ_add]; simp only [it]; exact ih (f x)

/-- a quantity frozen at each place by the law: a violation is never repaired -/
theorem frozen_never_restored {X R : Type u} (f : X → X) (r : X → R) (z : R) (keep : ∀ x, r (f x) = r x)
    (x : X) (bad : r x ≠ z) (n : Nat) : r (it f n x) ≠ z := by
  have : r (it f n x) = r x := by
    induction n with
    | zero => rfl
    | succ n ih => rw [it_succ, keep, ih]
  rw [this]; exact bad

theorem pigeon {X : Type u} : ∀ (n : Nat) (L : List X) (g : Nat → X), L.length = n → (∀ i, g i ∈ L) →
    ∃ i j, i < j ∧ g i = g j := by
  classical
  intro n
  induction n with
  | zero => intro L g h m; have := m 0; rw [List.eq_nil_of_length_eq_zero h] at this; simp at this
  | succ n ih =>
    intro L g h m
    by_cases c : ∃ j, 0 < j ∧ g 0 = g j
    · obtain ⟨j, h1, h2⟩ := c; exact ⟨0, j, h1, h2⟩
    · obtain ⟨i, j, h1, h2⟩ := ih (L.erase (g 0)) (fun i => g (i+1)) (by rw [List.length_erase_of_mem (m 0)]; omega)
        (fun i => (List.mem_erase_of_ne (fun e => c ⟨i+1, by omega, e.symm⟩)).mpr (m (i+1)))
      exact ⟨i+1, j+1, by omega, h2⟩

/-- on a finite kept class where the law is one-to-one, every state recurs -/
theorem kept_recurs {X : Type u} (f : X → X) (C : X → Prop) (L : List X) (fin : ∀ x, C x → x ∈ L)
    (kept : ∀ x, C x → C (f x)) (inj : ∀ x y, C x → C y → f x = f y → x = y) (x : X) (hx : C x) :
    ∃ k, 0 < k ∧ it f k x = x := by
  have inC : ∀ n, C (it f n x) := by
    intro n; induction n with
    | zero => exact hx
    | succ n ih => rw [it_succ]; exact kept _ ih
  obtain ⟨i, j, hij, e⟩ := pigeon L.length L (fun n => it f n x) rfl (fun n => fin _ (inC n))
  have back : ∀ i d, it f i x = it f (i+d) x → it f d x = x := by
    intro i; induction i with
    | zero => intro d h; simpa [it] using h.symm
    | succ i ih =>
      intro d h
      rw [show i+1+d = (i+d)+1 by omega, it_succ, it_succ] at h
      exact ih d (inj _ _ (inC i) (inC (i+d)) h)
  exact ⟨j - i, by omega, back i (j-i) (by rw [show i + (j-i) = j by omega]; exact e)⟩

/-- one-to-one law, finite kept class (the world itself may be infinite): the class is never entered from outside -/
theorem one_to_one_never_enters {X : Type u} (f : X → X) (C : X → Prop) (L : List X) (fin : ∀ x, C x → x ∈ L)
    (kept : ∀ x, C x → C (f x)) (inj : ∀ x y, f x = f y → x = y) (x : X) (out : ¬ C x) (n : Nat) :
    ¬ C (it f n x) := by
  have one : ∀ x, ¬ C x → ¬ C (f x) := by
    intro x ox h
    obtain ⟨k, hk, e⟩ := kept_recurs f C L fin kept (fun a b _ _ => inj a b) (f x) h
    obtain ⟨m, rfl⟩ : ∃ m, k = m+1 := ⟨k-1, by omega⟩
    rw [it_succ] at e
    have e' := inj _ _ e
    have : ∀ m, C (it f m (f x)) := by
      intro m; induction m with
      | zero => exact h
      | succ m ih => rw [it_succ]; exact kept _ ih
    exact ox (e' ▸ this m)
  induction n with
  | zero => exact out
  | succ n ih => rw [it_succ]; exact one _ ih

/-- B T10: v never rises and falls at some later tick when positive; one-to-one on the finite class v = 0.
Then the recurring states are exactly those with v = 0, and every state reaches v = 0 for good. -/
theorem recurring_iff {X : Type u} (f : X → X) (v : X → Nat) (L : List X) (fin : ∀ x, v x = 0 → x ∈ L)
    (mono : ∀ x, v (f x) ≤ v x) (falls : ∀ x, 0 < v x → ∃ t, v (it f t x) < v x)
    (inj : ∀ x y, v x = 0 → v y = 0 → f x = f y → x = y) :
    (∀ x, (∃ k, 0 < k ∧ it f k x = x) ↔ v x = 0) ∧ (∀ x, ∃ t, ∀ s, v (it f (t+s) x) = 0) := by
  have mon : ∀ n y, v (it f n y) ≤ v y := by
    intro n; induction n with
    | zero => intro y; exact Nat.le_refl _
    | succ n ih => intro y; exact Nat.le_trans (ih (f y)) (mono y)
  have reach : ∀ n x, v x ≤ n → ∃ t, ∀ s, v (it f (t+s) x) = 0 := by
    intro n; induction n with
    | zero => intro x h; exact ⟨0, fun s => by have := mon (0+s) x; omega⟩
    | succ n ih =>
      intro x h
      by_cases z : v x = 0
      · exact ⟨0, fun s => by have := mon (0+s) x; omega⟩
      · obtain ⟨t, ht⟩ := falls x (by omega)
        obtain ⟨t', h'⟩ := ih (it f t x) (by omega)
        exact ⟨t+t', fun s => by rw [Nat.add_assoc, it_add]; exact h' s⟩
  refine ⟨fun x => ⟨fun ⟨k, hk, ret⟩ => ?_, fun h => ?_⟩, fun x => reach (v x) x (Nat.le_refl _)⟩
  · have per : ∀ n, it f (n*k) x = x := by
      intro n; induction n with
      | zero => simp [it]
      | succ n ih => rw [Nat.succ_mul, it_add, ih, ret]
    obtain ⟨t, ht⟩ := reach (v x) x (Nat.le_refl _)
    have := ht (t*k - t)
    rwa [show t + (t*k - t) = t*k by have := Nat.le_mul_of_pos_right t hk; omega, per t] at this
  · exact kept_recurs f (fun x => v x = 0) L fin (fun x hx => by have := mono x; omega) inj x h

/-! ### T7a on Z^3, whole-number coefficient m -/
abbrev F := Int → Int → Int → Int
def bx (f : F) : F := fun x y z => f x y z - f (x-1) y z
def by' (f : F) : F := fun x y z => f x y z - f x (y-1) z
def bz (f : F) : F := fun x y z => f x y z - f x y (z-1)
def fx (f : F) : F := fun x y z => f (x+1) y z - f x y z
def fy (f : F) : F := fun x y z => f x (y+1) z - f x y z
def fz (f : F) : F := fun x y z => f x y (z+1) - f x y z
def dv (a b c : F) : F := fun x y z => bx a x y z + by' b x y z + bz c x y z
/-- E1..E3 links, q contents, J the current that moved q, K a divergence-free change (curl of anything).
 New links = old + J + K + m·grad R. Then R' = R + m·(six neighbours − 6R), whatever J, K are. `d` scales m to a fraction m/d. -/
theorem mismatch_diffuses (d m : Int) (E1 E2 E3 N1 N2 N3 J1 J2 J3 K1 K2 K3 q q' R R' : F)
    (hR : ∀ x y z, R x y z = dv E1 E2 E3 x y z - q x y z) (hR' : ∀ x y z, R' x y z = dv N1 N2 N3 x y z - q' x y z)
    (hq : ∀ x y z, q' x y z - q x y z = dv J1 J2 J3 x y z) (hK : ∀ x y z, dv K1 K2 K3 x y z = 0)
    (h1 : ∀ x y z, d * (N1 x y z - E1 x y z - J1 x y z - K1 x y z) = m * fx R x y z)
    (h2 : ∀ x y z, d * (N2 x y z - E2 x y z - J2 x y z - K2 x y z) = m * fy R x y z)
    (h3 : ∀ x y z, d * (N3 x y z - E3 x y z - J3 x y z - K3 x y z) = m * fz R x y z) (x y z : Int) :
    d * (R' x y z - R x y z) = m * (R (x+1) y z + R (x-1) y z + R x (y+1) z + R x (y-1) z + R x y (z+1) + R x y (z-1)
      - 6 * R x y z) := by
  have e : R' x y z - R x y z = ((N1 x y z - E1 x y z - J1 x y z - K1 x y z) - (N1 (x-1) y z - E1 (x-1) y z - J1 (x-1) y z - K1 (x-1) y z))
      + ((N2 x y z - E2 x y z - J2 x y z - K2 x y z) - (N2 x (y-1) z - E2 x (y-1) z - J2 x (y-1) z - K2 x (y-1) z))
      + ((N3 x y z - E3 x y z - J3 x y z - K3 x y z) - (N3 x y (z-1) - E3 x y (z-1) - J3 x y (z-1) - K3 x y (z-1))) := by
    have a := hR x y z; have b := hR' x y z; have c := hq x y z; have g := hK x y z
    simp only [dv, bx, by', bz] at a b c g; omega
  have a1 := h1 x y z; have a1' := h1 (x-1) y z; have a2 := h2 x y z; have a2' := h2 x (y-1) z
  have a3 := h3 x y z; have a3' := h3 x y (z-1)
  rw [e]
  simp only [fx, fy, fz, Int.sub_add_cancel, Int.mul_add, Int.mul_sub, Int.mul_left_comm m 6] at *
  omega

/-! ### T7h: exact restoration by a local merging law with whole numbers, ring of 4 places -/
def Rg (h q : Fin 4 → Int) (i : Fin 4) : Int := h i - h (i-1) - q i
/-- link i falls by one if the mismatch before it is positive or the one after it negative; contents q stay -/
def tick (q h : Fin 4 → Int) (i : Fin 4) : Int := if 0 < Rg h q i ∨ Rg h q (i+1) < 0 then h i - 1 else h i
theorem ring4_restores (q h : Fin 4 → Int) (small : ∀ i, -1 ≤ Rg h q i ∧ Rg h q i ≤ 1) (neutral : q 0 + q 1 + q 2 + q 3 = 0) :
    ∀ i, Rg (tick q (tick q h)) q i = 0 := by
  have s0 := small 0; have s1 := small 1; have s2 := small 2; have s3 := small 3
  have all : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  have e0 : (0:Fin 4) - 1 = 3 := by decide
  have e1 : (1:Fin 4) - 1 = 0 := by decide
  have e2 : (2:Fin 4) - 1 = 1 := by decide
  have e3 : (3:Fin 4) - 1 = 2 := by decide
  have f0 : (0:Fin 4) + 1 = 1 := by decide
  have f1 : (1:Fin 4) + 1 = 2 := by decide
  have f2 : (2:Fin 4) + 1 = 3 := by decide
  have f3 : (3:Fin 4) + 1 = 0 := by decide
  -- the mismatch evolves by itself
  have D : ∀ g i, Rg (tick q g) q i = Rg g q i - (if 0 < Rg g q i ∨ Rg g q (i+1) < 0 then 1 else 0)
      + (if 0 < Rg g q (i-1) ∨ Rg g q (i-1+1) < 0 then 1 else 0) := by
    intro g i
    have : ∀ j, tick q g j = g j - (if 0 < Rg g q j ∨ Rg g q (j+1) < 0 then 1 else 0) := by
      intro j; simp only [tick]; split <;> omega
    show tick q g i - tick q g (i-1) - q i = _
    rw [this, this]; show _ = g i - g (i-1) - q i - _ + _; omega
  have fin3 : ∀ a : Int, -1 ≤ a ∧ a ≤ 1 → ∃ k : Fin 3, a = (k.val : Int) - 1 := fun a h => ⟨⟨(a+1).toNat, by omega⟩, by simp only; omega⟩
  obtain ⟨a, ha⟩ := fin3 _ s0; obtain ⟨b, hb⟩ := fin3 _ s1; obtain ⟨c, hc⟩ := fin3 _ s2; obtain ⟨d, hd⟩ := fin3 _ s3
  have sum : Rg h q 0 + Rg h q 1 + Rg h q 2 + Rg h q 3 = 0 := by simp only [Rg, e0, e1, e2, e3]; omega
  have t0 := D h 0; have t1 := D h 1; have t2 := D h 2; have t3 := D h 3
  simp only [e0, e1, e2, e3, f0, f1, f2, f3, ha, hb, hc, hd] at t0 t1 t2 t3 sum
  clear small s0 s1 s2 s3
  intro i
  rcases all i with h | h | h | h <;> subst h <;> rw [D] <;> simp only [e0, e1, e2, e3, f0, f1, f2, f3, t0, t1, t2, t3] <;>
    (clear t0 t1 t2 t3 ha hb hc hd; revert sum; revert a b c d; decide)
/-- … and it merges: two different states have the same successor -/
theorem ring4_merges : ∃ q h h' : Fin 4 → Int, h ≠ h' ∧ tick q h = tick q h' :=
  ⟨fun _ => 0, fun i => if i = 0 then 1 else 0, fun _ => 0, fun e => absurd (congrFun e 0) (by decide),
    funext (by decide)⟩

/-! ### T1, algebraic core. ip: a pairing, sub: difference of field slices. -/
/-- `inv` is the invariance of V(z) − |z|² to first order, already differentiated. Q is then the same at the next tick z'' = F z' − z. -/
theorem kept_charge {Z : Type u} (sub : Z → Z → Z) (ip : Z → Z → Int) (F X : Z → Z) (b : Z)
    (subl : ∀ p q r, ip (sub p q) r = ip p r - ip q r) (sym : ∀ p q, ip p q = ip q p)
    (anti : ∀ p q, ip p (X q) = - ip (X p) q)
    (inv : ∀ z, ip (F z) (X z) + ip b (F z) - 2 * ip b z = 0) (z z' : Z) :
    let Q := fun p q => ip q (X p) + ip b (sub q p)
    Q z' (sub (F z') z) = Q z z' := by
  intro Q
  have s : ∀ p q, ip b (sub p q) = ip b p - ip b q := fun p q => by rw [sym, subl, sym p, sym q]
  simp only [Q, subl, s]
  have a := anti z' z; have c := sym (X z') z; have i := inv z'
  omega
#print axioms frozen_never_restored
#print axioms one_to_one_never_enters
#print axioms recurring_iff
#print axioms mismatch_diffuses
#print axioms ring4_restores
#print axioms ring4_merges
#print axioms kept_charge

/-- invariant law + merging law (C finding 2 as corrected by E; B T10a,b). mu = any set function with mu(A) = mu(f⁻¹A), mu(∅) = 0.
On a finite set where every violation falls at some later tick, mu gives every violating state weight 0. No entropy is used. -/
theorem invariant_law_constrained {X R : Type} (z : R) (f : X → X) (v : X → Nat) (L : List X) (all : ∀ x, x ∈ L)
    (mono : ∀ x, v (f x) ≤ v x) (falls : ∀ x, 0 < v x → ∃ t, v (it f t x) < v x)
    (mu : (X → Prop) → R) (inv : ∀ A, mu A = mu (fun x => A (f x))) (empty : mu (fun _ => False) = z)
    (y : X) (bad : 0 < v y) : mu (fun x => x = y) = z := by
  have mon : ∀ n y, v (it f n y) ≤ v y := by
    intro n; induction n with
    | zero => intro y; exact Nat.le_refl _
    | succ n ih => intro y; exact Nat.le_trans (ih (f y)) (mono y)
  have reach : ∀ n x, v x ≤ n → ∃ t, v (it f t x) = 0 := by
    intro n; induction n with
    | zero => intro x h; exact ⟨0, by have := mon 0 x; omega⟩
    | succ n ih =>
      intro x h
      by_cases c : v x = 0
      · exact ⟨0, c⟩
      · obtain ⟨t, ht⟩ := falls x (by omega)
        obtain ⟨t', h'⟩ := ih (it f t x) (by omega)
        exact ⟨t+t', by rw [it_add]; exact h'⟩
  have unif : ∀ M : List X, ∃ T, ∀ x ∈ M, v (it f T x) = 0 := by
    intro M; induction M with
    | nil => exact ⟨0, by simp⟩
    | cons a t ih =>
      obtain ⟨T, hT⟩ := ih; obtain ⟨s, hs⟩ := reach (v a) a (Nat.le_refl _)
      refine ⟨s+T, fun x hx => ?_⟩
      rcases List.mem_cons.mp hx with rfl | hx
      · rw [it_add]; have := mon T (it f s x); omega
      · rw [Nat.add_comm, it_add]; have := mon s (it f T x); have := hT x hx; omega
  obtain ⟨T, hT⟩ := unif L
  have pull : ∀ n A, mu A = mu (fun x => A (it f n x)) := by
    intro n; induction n with
    | zero => intro A; rfl
    | succ n ih => intro A; rw [ih A, inv]; rfl
  rw [pull T, ← empty]
  congr 1; funext x; apply propext
  exact ⟨fun e => by have := hT x (all x); rw [e] at this; omega, False.elim⟩
#print axioms invariant_law_constrained
