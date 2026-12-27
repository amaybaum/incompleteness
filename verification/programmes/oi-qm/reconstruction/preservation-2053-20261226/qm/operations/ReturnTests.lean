import Std

/-!
The tests only need the zeros of squared amplitudes. Charges add without
cancellation, as in the nonnegative reals. The connection to a complex
instrument, the normalization of the tests, and rank are written arguments.
-/
namespace RestoredBit

structure Charge (V W : Type) [Zero V] [Add V] [Sub V] [Mul V]
    [Zero W] [Add W] where
  wt : V → W
  exactZero : ∀ v, wt v = 0 ↔ v = 0
  noCancellation : ∀ a b : W, a + b = 0 ↔ a = 0 ∧ b = 0
  addZero : ∀ a : V, a + 0 = a
  zeroAdd : ∀ a : V, 0 + a = a
  subZero : ∀ a b : V, a - b = 0 ↔ a = b

variable {V W I : Type} [Zero V] [Add V] [Sub V] [Mul V] [Zero W] [Add W]

abbrev Coeff (I V : Type) := I → I → V

def total {X Y : Type} [Zero Y] [Add Y] (g : X → Y) (xs : List X) : Y :=
  xs.foldr (fun x s => g x + s) 0

theorem total_zero (c : Charge V W) {X : Type} (g : X → W) (xs : List X) :
    total g xs = 0 ↔ ∀ x ∈ xs, g x = 0 := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    change g x + total g xs = 0 ↔ _
    rw [c.noCancellation, ih]
    simp

def loss (c : Charge V W) (ks : List (Coeff I V)) (test : Coeff I V → V) : W :=
  total (fun K => c.wt (test K)) ks

theorem zero_loss (c : Charge V W) (ks : List (Coeff I V)) (test : Coeff I V → V) :
    loss c ks test = 0 ↔ ∀ K ∈ ks, test K = 0 := by
  unfold loss
  rw [total_zero c]
  simp only [c.exactZero]

theorem total_all_zero (c : Charge V W) (f : I → V) (xs : List I)
    (h : ∀ j ∈ xs, f j = 0) : total f xs = 0 := by
  induction xs with
  | nil => rfl
  | cons j xs ih =>
    change f j + total f xs = 0
    rw [h j (by simp), c.zeroAdd]
    exact ih fun k hk => h k (by simp [hk])

theorem total_single (c : Charge V W) (f : I → V) (i : I)
    (h : ∀ j, j ≠ i → f j = 0) (xs : List I) (nd : xs.Nodup) (hi : i ∈ xs) :
    total f xs = f i := by
  induction xs with
  | nil => simp at hi
  | cons j xs ih =>
    obtain ⟨out, nd'⟩ := List.nodup_cons.mp nd
    change f j + total f xs = f i
    by_cases e : j = i
    · subst j
      rw [total_all_zero c _ _ (fun k hk => h k (by intro e; subst k; contradiction)), c.addZero]
    · rw [h j e, c.zeroAdd]
      exact ih nd' ((List.mem_cons.mp hi).resolve_left (Ne.symm e))

def basisPass (c : Charge V W) (ks : List (Coeff I V)) : Prop :=
  ∀ i j, j ≠ i → loss c ks (fun K => K i j) = 0

/- A ray has been rescaled so its pivot at p is one. For each i the
unnormalized test vector is e_i - r_i e_p with real r_i. The pivot
equation is zero identically for r_p = 1. -/
def sumPass (c : Charge V W) (xs : List I) (ks : List (Coeff I V))
    (p : I) (r : I → V) : Prop :=
  ∀ i, loss c ks (fun K => total (K i) xs - r i * total (K p) xs) = 0

theorem basis_off (c : Charge V W) {ks : List (Coeff I V)} (h : basisPass c ks)
    {K : Coeff I V} (hk : K ∈ ks) {i j : I} (ne : j ≠ i) : K i j = 0 :=
  (zero_loss c ks _).mp (h i j ne) K hk

theorem forced_diagonal (c : Charge V W) {xs : List I} (nd : xs.Nodup)
    (all : ∀ i, i ∈ xs) {ks : List (Coeff I V)} {p : I} {r : I → V}
    (b : basisPass c ks) (s : sumPass c xs ks p r)
    {K : Coeff I V} (hk : K ∈ ks) (i : I) : K i i = r i * K p p := by
  have diag (j : I) : total (K j) xs = K j j :=
    total_single c (K j) j (fun _ ne => basis_off c b hk ne) xs nd (all j)
  have h := (zero_loss c ks _).mp (s i) K hk
  change total (K i) xs - r i * total (K p) xs = 0 at h
  rw [c.subZero, diag, diag] at h
  exact h

def inputMass (c : Charge V W) (xs : List I) (ks : List (Coeff I V)) (j : I) : W :=
  total (fun i => loss c ks (fun K => K i j)) xs

theorem vanishing_column (c : Charge V W) {xs : List I} {ks : List (Coeff I V)}
    {j : I} (b : basisPass c ks) (h : ∀ K ∈ ks, K j j = 0) :
    inputMass c xs ks j = 0 := by
  apply (total_zero c _ xs).mpr
  intro i _
  by_cases e : j = i
  · subst i
    exact (zero_loss c ks _).mpr h
  · exact b i j e

def four : List (Fin 4) := [0, 1, 2, 3]

theorem four_all : ∀ i : Fin 4, i ∈ four := by decide

def ray3 [One V] (i : Fin 4) : V := if i = 3 then 0 else 1

def ray1 [One V] (i : Fin 4) : V := if i = 3 then 1 else 0

def diag3 (a : V) (i j : Fin 4) : V := if j = i ∧ i ≠ 3 then a else 0

theorem four_forces_block [One V] (c : Charge V W)
    (oneMul : ∀ a : V, 1 * a = a) (zeroMul : ∀ a : V, 0 * a = 0)
    (ks ls : List (Coeff (Fin 4) V)) (bk : basisPass c ks) (bl : basisPass c ls)
    (sk : sumPass c four ks 0 ray3) (sl : sumPass c four ls 3 ray1)
    (live : inputMass c four ks 0 + inputMass c four ls 0 ≠ 0) :
    ∃ a : V, a ≠ 0 ∧ diag3 a ∈ ks := by
  have nd : four.Nodup := by decide
  have l0 : inputMass c four ls 0 = 0 := by
    apply vanishing_column c bl
    intro K hk
    rw [forced_diagonal c nd four_all bl sl hk 0]
    simp [ray1, zeroMul]
  have witness : ∃ K ∈ ks, K 0 0 ≠ 0 := by
    apply Classical.byContradiction
    intro h
    have z : ∀ K ∈ ks, K 0 0 = 0 := by
      intro K hk
      apply Classical.byContradiction
      intro e
      exact h ⟨K, hk, e⟩
    exact live ((c.noCancellation _ _).mpr ⟨vanishing_column c bk z, l0⟩)
  obtain ⟨K, hk, ne⟩ := witness
  refine ⟨K 0 0, ne, ?_⟩
  have shape : K = diag3 (K 0 0) := by
    funext i j
    by_cases e : j = i
    · subst j
      rw [forced_diagonal c nd four_all bk sk hk i]
      by_cases u : i = 3 <;> simp [diag3, ray3, u, oneMul, zeroMul]
    · simp [basis_off c bk hk e, diag3, e]
  rw [← shape]
  exact hk

def squareCharge : Charge Int Nat where
  wt x := x.natAbs * x.natAbs
  exactZero := by intro x; rw [Nat.mul_eq_zero]; omega
  noCancellation := by intro a b; omega
  addZero := Int.add_zero
  zeroAdd := Int.zero_add
  subZero := by intro a b; omega

def pin (k i j : Fin 4) : Int := if i = k ∧ j = k then 1 else 0

theorem block_passes :
    basisPass squareCharge [diag3 1] ∧ basisPass squareCharge [pin 3] ∧
    sumPass squareCharge four [diag3 1] 0 ray3 ∧ sumPass squareCharge four [pin 3] 3 ray1 ∧
    (∀ j, inputMass squareCharge four [diag3 1] j + inputMass squareCharge four [pin 3] j = 1) ∧
    inputMass squareCharge four [diag3 1] 0 = 1 ∧ inputMass squareCharge four [pin 3] 3 = 1 := by
  unfold basisPass sumPass
  decide

theorem dephasing_fails_sum :
    basisPass squareCharge [pin 0, pin 1, pin 2] ∧
    (∀ j, inputMass squareCharge four [pin 0, pin 1, pin 2] j =
      inputMass squareCharge four [diag3 1] j) ∧
    ¬ sumPass squareCharge four [pin 0, pin 1, pin 2] 0 ray3 := by
  unfold basisPass sumPass
  decide

end RestoredBit
