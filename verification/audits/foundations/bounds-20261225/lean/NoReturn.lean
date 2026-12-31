/-
NoReturn (formaliser L1; Lean 4.33.0, core only, no Mathlib)

PLAIN STATEMENT. Rule x(t+1) = α·(sum of x(t) over the 2d axis neighbours) − x(t−1) on the infinite lattice Z^d,
every d, values in a finite commutative ring K, α a unit; the two initial slices uniform and independent.
V is finite and V = Z^d ∩ conv V. X_t is the pair of slices t−1, t on V.
 (i)   Given X_1,…,X_t, the law of X_{t+1} depends only on X_t (`no_return_markov`; explicit kernel `kern`).
 (ii)  The same holds when after each step any function of the whole record of V is added to both slices inside V
       (`no_return_kernel`), and for every reading of the next content (`no_return_reading`).
 (iii) If V meets ℓ layers along an axis, X_s and X_t are independent for |t−s| ≥ 2ℓ (`..._two_ell`),
       already for |t−s| ≥ ℓ+1, and ≥ ℓ for even ℓ (`no_return_independent`).
 (iv)  The law exists: `unif_law`; its values are the product weights: `law_of_cells`.
 `no_return_Zq` states (i) and the 2ℓ form of (iii) for Z/q and this law, with no law left as a hypothesis.

INFINITE LATTICE. A configuration is any function on Z^d; there is no box, torus, cut-off or support condition.
The changes built in `sideways` have infinite support in general and solve the rule at every place of Z^d.
"Finite" enters in three places, each proved here: V is a finite list; every event used reads finitely many cells
(`Loc`, `LocC.st`, `ctl_loc`); K is finite. No rank, dimension count, duality or character is used.

CORRESPONDENCE. `Site d` = Z^d; `nb` = A; `st α c k` = (x_k, x_{k+1}), so its content on V is X_{k+1};
`Agree V a b` = equal content of V; `LatConv` = V = Z^d ∩ conv V, with a point of conv V written as an average of a
finite list of points of V (equivalent to `LatSep`, separation by integer functionals: `conv_iff_sep`);
`Λ` = a list containing the layers that V meets, |Λ| = ℓ; `UniformLaw P` = finitely additive translation-invariant
probability on cylinder events; `ctl` = the rule with responses `G` to the record; `now` = present content of V.
Conditional laws are written without division: P(H ∧ next)·P(present) = P(H)·P(present ∧ next).

DOES NOT SAY: that a partial reader's own past is worthless to that reader; anything on an infinite past, on
tori, on rounded or nonlinear rules, on other initial laws, on regions that are not lattice-convex, or on physics.
On paper only: for lattice points, averages of finite lists of V give the same set as the real convex hull.
-/
open Lean.Grind
open Classical
namespace MemObs
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! ## 1. Definitions -/

/-- a place of the infinite lattice Z^d -/
abbrev Site (d : Nat) := Fin d → Int
/-- a pair of successive slices on the whole infinite lattice (no support condition) -/
abbrev Cfg (K : Type) (d : Nat) := (Site d → K) × (Site d → K)

variable {K : Type} [CommRing K] {d : Nat}

def sumF : (n : Nat) → (Fin n → K) → K
  | 0, _ => 0
  | n+1, f => f 0 + sumF n (fun i => f i.succ)
def sumZ : (n : Nat) → (Fin n → Int) → Int
  | 0, _ => 0
  | n+1, f => f 0 + sumZ n (fun i => f i.succ)

/-- the place p + s·e_i -/
def up (p : Site d) (i : Fin d) (s : Int) : Site d := fun j => if j = i then p j + s else p j
/-- `A f p`: the sum of f over the 2d axis neighbours of p -/
def nb (f : Site d → K) (p : Site d) : K := sumF d (fun i => f (up p i 1) + f (up p i (-1)))
def dot (u x : Site d) : Int := sumZ d (fun j => u j * x j)
def add (c δ : Cfg K d) : Cfg K d := (fun p => c.1 p + δ.1 p, fun p => c.2 p + δ.2 p)
/-- one step of the rule on pairs: (x(t−1), x(t)) ↦ (x(t), α·A x(t) − x(t−1)) -/
def step (α : K) (c : Cfg K d) : Cfg K d := (c.2, fun p => α * nb c.2 p - c.1 p)
/-- `st α c k` = the pair (x_k, x_{k+1}) started from c = (x_0, x_1) -/
def st (α : K) (c : Cfg K d) : Nat → Cfg K d
  | 0 => c
  | k+1 => step α (st α c k)
/-- the slice x_s -/
def xs (α : K) (c : Cfg K d) (s : Nat) : Site d → K := (st α c s).1
/-- all 2d neighbours of p lie in V -/
def Interior (V : List (Site d)) (p : Site d) : Prop := ∀ i s, (s = 1 ∨ s = -1) → up p i s ∈ V
/-- every lattice point outside V is strictly separated from V by an integer functional -/
def LatSep (V : List (Site d)) : Prop := ∀ x, x ∉ V → ∃ u : Site d, ∀ v ∈ V, dot u v < dot u x

/-! ## 2. Sums -/

theorem sumF_single : ∀ (n : Nat) (a b : Fin n → K) (i : Fin n), (∀ j, j ≠ i → a j = b j) →
    sumF n a = sumF n b + (a i - b i)
  | 0, _, _, i, _ => i.elim0
  | n+1, a, b, i, h => by
    cases i using Fin.cases with
    | zero =>
      have : (fun i : Fin n => a i.succ) = (fun i => b i.succ) := funext fun j => h _ (Fin.succ_ne_zero j)
      simp only [sumF, this]; grind
    | succ i =>
      have h0 := h 0 (Ne.symm (Fin.succ_ne_zero i))
      have := sumF_single n (fun i => a i.succ) (fun i => b i.succ) i
        (fun j hj => h _ (fun e => hj (Fin.succ_inj.mp e)))
      simp only [sumF, this, h0]; grind

theorem sumZ_single : ∀ (n : Nat) (a b : Fin n → Int) (i : Fin n), (∀ j, j ≠ i → a j = b j) →
    sumZ n a = sumZ n b + (a i - b i)
  | 0, _, _, i, _ => i.elim0
  | n+1, a, b, i, h => by
    cases i using Fin.cases with
    | zero =>
      have : (fun i : Fin n => a i.succ) = (fun i => b i.succ) := funext fun j => h _ (Fin.succ_ne_zero j)
      simp only [sumZ, this]; omega
    | succ i =>
      have h0 := h 0 (Ne.symm (Fin.succ_ne_zero i))
      have := sumZ_single n (fun i => a i.succ) (fun i => b i.succ) i
        (fun j hj => h _ (fun e => hj (Fin.succ_inj.mp e)))
      simp only [sumZ, this, h0]; omega

theorem sumF_add : ∀ (n : Nat) (a b : Fin n → K), sumF n (fun i => a i + b i) = sumF n a + sumF n b
  | 0, _, _ => by simp only [sumF]; grind
  | n+1, a, b => by
    simp only [sumF, sumF_add n (fun i => a i.succ) (fun i => b i.succ)]; grind

theorem sumF_zero : ∀ (n : Nat), sumF n (fun _ => (0 : K)) = 0
  | 0 => rfl
  | n+1 => by simp only [sumF, sumF_zero n]; grind

theorem sumZ_lin (A B : Int) : ∀ (n : Nat) (a b : Fin n → Int),
    sumZ n (fun i => A * a i + B * b i) = A * sumZ n a + B * sumZ n b
  | 0, _, _ => by simp [sumZ]
  | n+1, a, b => by
    simp only [sumZ, sumZ_lin A B n (fun i => a i.succ) (fun i => b i.succ)]; grind

theorem nb_add (f g : Site d → K) (p : Site d) : nb (fun q => f q + g q) p = nb f p + nb g p := by
  unfold nb; rw [← sumF_add]; congr 1; funext i; grind

theorem nb_zero (p : Site d) : nb (fun _ => (0 : K)) p = 0 := by
  have h : (fun _ : Fin d => (0:K) + 0) = fun _ => 0 := by funext i; grind
  unfold nb; rw [h, sumF_zero]

theorem nb_congr {f g : Site d → K} {p : Site d}
    (h : ∀ i s, (s = 1 ∨ s = -1) → f (up p i s) = g (up p i s)) : nb f p = nb g p := by
  unfold nb; congr 1; funext i; rw [h i 1 (Or.inl rfl), h i (-1) (Or.inr rfl)]

theorem nb_except {f g : Site d → K} {p : Site d} {i0 : Fin d} {sg : Int} (hs : sg = 1 ∨ sg = -1)
    (h : ∀ i s, (s = 1 ∨ s = -1) → (i ≠ i0 ∨ s ≠ sg) → f (up p i s) = g (up p i s)) :
    nb f p = nb g p + (f (up p i0 sg) - g (up p i0 sg)) := by
  unfold nb
  rw [sumF_single d _ (fun i => g (up p i 1) + g (up p i (-1))) i0
    (fun j hj => by rw [h j 1 (Or.inl rfl) (Or.inl hj), h j (-1) (Or.inr rfl) (Or.inl hj)])]
  rcases hs with rfl | rfl
  · rw [h i0 (-1) (Or.inr rfl) (Or.inr (by omega))]; grind
  · rw [h i0 1 (Or.inl rfl) (Or.inr (by omega))]; grind

theorem up_up (y : Site d) (i : Fin d) (s : Int) : up (up y i s) i (-s) = y := by
  funext j; unfold up; split <;> omega
theorem up_up' (y : Site d) (i : Fin d) (s : Int) : up (up y i (-s)) i s = y := by
  funext j; unfold up; split <;> omega

theorem dot_up (u y : Site d) (i : Fin d) (s : Int) : dot u (up y i s) = dot u y + u i * s := by
  unfold dot
  rw [sumZ_single d _ (fun j => u j * y j) i (fun j hj => by simp [up, hj])]
  simp only [up, if_true, Int.mul_add]; omega

/-! ## 3. Sideways solution of the rule -/

/-- layer by layer in the height w, starting from F on {w < c}; at times 0 and > N the values are those of F -/
noncomputable def ext (β : K) (F : Nat → Site d → K) (w : Site d → Int) (c : Int) (i0 : Fin d)
    (sg : Int) (N : Nat) : Nat → Nat → Site d → K
  | 0 => fun s x => if w x < c then F s x else 0
  | k+1 => fun s x => if w x < c + k then ext β F w c i0 sg N k s x
      else if w x = c + k then
        (if s = 0 ∨ N < s then F s x else
          β * (ext β F w c i0 sg N k (s+1) (up x i0 (-sg)) + ext β F w c i0 sg N k (s-1) (up x i0 (-sg)))
            - nb (ext β F w c i0 sg N k s) (up x i0 (-sg)))
      else 0

/-- (i0, sg) is the unique steepest direction for the height w -/
def Steep (w : Site d → Int) (i0 : Fin d) (sg : Int) : Prop :=
  (sg = 1 ∨ sg = -1) ∧ (∀ y, w y < w (up y i0 sg)) ∧
  ∀ y i s, (s = 1 ∨ s = -1) → (i ≠ i0 ∨ s ≠ sg) → w (up y i s) < w (up y i0 sg)

theorem sideways (α β : K) (hu : α * β = 1) (F : Nat → Site d → K) (w : Site d → Int) (c : Int)
    (i0 : Fin d) (sg : Int) (N : Nat) (hw : Steep w i0 sg) :
    ∃ D : Nat → Site d → K, (∀ s x, w x < c → D s x = F s x) ∧
      (∀ s x, (s = 0 ∨ N < s) → D s x = F s x) ∧
      (∀ s y, s < N → c ≤ w (up y i0 sg) → D (s+2) y = α * nb (D (s+1)) y - D s y) := by
  obtain ⟨hs, hw1, hw2⟩ := hw
  let e := ext β F w c i0 sg N
  have ez : ∀ (k : Nat) s x, c + (k:Int) ≤ w x → e k s x = 0 := by
    intro k s x h
    cases k with
    | zero => show (if w x < c then F s x else 0) = 0; rw [if_neg (by omega)]
    | succ k =>
      show (if w x < c + k then e k s x else if w x = c + k then _ else 0) = 0
      rw [if_neg (by omega), if_neg (by omega)]
  have em : ∀ (k : Nat) s x, w x < c + (k:Int) → e (k+1) s x = e k s x := by
    intro k s x h
    show (if w x < c + k then e k s x else if w x = c + k then _ else 0) = _
    rw [if_pos h]
  have em' : ∀ (j k : Nat) s x, w x < c + (k:Int) → e (k+j) s x = e k s x := by
    intro j; induction j with
    | zero => intros; rfl
    | succ j ih => intro k s x h; rw [← Nat.add_assoc, em (k+j) s x (by omega), ih k s x h]
  let D : Nat → Site d → K := fun s x => e ((w x - c).toNat + 1) s x
  have ed : ∀ (k : Nat) s x, w x < c + (k:Int) → e k s x = D s x := by
    intro k s x h
    show _ = e ((w x - c).toNat + 1) s x
    rcases Nat.le_total k ((w x - c).toNat + 1) with h1 | h1
    · have := em' ((w x - c).toNat + 1 - k) k s x h
      rw [Nat.add_sub_cancel' h1] at this; exact this.symm
    · have := em' (k - ((w x - c).toNat + 1)) ((w x - c).toNat + 1) s x (by omega)
      rw [Nat.add_sub_cancel' h1] at this; exact this
  have p1 : ∀ s x, w x < c → D s x = F s x := by
    intro s x h
    rw [← ed 0 s x (by omega)]
    show (if w x < c then F s x else 0) = _
    rw [if_pos h]
  refine ⟨D, p1, ?_, ?_⟩
  · intro s x h
    by_cases h1 : w x < c
    · exact p1 s x h1
    · show (if w x < c + ((w x - c).toNat : Nat) then _ else if w x = c + ((w x - c).toNat : Nat) then
        (if s = 0 ∨ N < s then F s x else _) else 0) = _
      rw [if_neg (by omega), if_pos (by omega), if_pos h]
  · intro s y h hy
    obtain ⟨k, hk⟩ : ∃ k : Nat, w (up y i0 sg) = c + k := ⟨(w (up y i0 sg) - c).toNat, by omega⟩
    have h1 := hw1 y
    have hD : D (s+1) (up y i0 sg) = β * (D (s+2) y + D s y) - nb (e k (s+1)) y := by
      rw [← ed (k+1) (s+1) _ (by omega), ← ed k (s+2) y (by omega), ← ed k s y (by omega)]
      show (if w (up y i0 sg) < c + k then _ else if w (up y i0 sg) = c + k then
        (if s+1 = 0 ∨ N < s+1 then _ else β * (e k (s+1+1) (up (up y i0 sg) i0 (-sg)) +
          e k (s+1-1) (up (up y i0 sg) i0 (-sg))) - nb (e k (s+1)) (up (up y i0 sg) i0 (-sg))) else 0) = _
      rw [if_neg (by omega), if_pos hk, if_neg (by omega), up_up]; rfl
    have hn := nb_except (f := D (s+1)) (g := e k (s+1)) (p := y) hs
      (fun i t ht hi => (ed k (s+1) (up y i t) (by have := hw2 y i t ht hi; omega)).symm)
    rw [ez k (s+1) _ (by omega)] at hn
    grind

theorem xs_rule (α : K) (c : Cfg K d) (s : Nat) (y : Site d) :
    xs α c (s+2) y = α * nb (xs α c (s+1)) y - xs α c s y := rfl
theorem st_snd (α : K) (c : Cfg K d) (s : Nat) : (st α c s).2 = xs α c (s+1) := rfl

theorem field_traj (α : K) (D : Nat → Site d → K) (n : Nat)
    (h : ∀ s y, s + 2 ≤ n → D (s+2) y = α * nb (D (s+1)) y - D s y) :
    ∀ s, (s ≤ n → xs α (D 0, D 1) s = D s) ∧ (s + 1 ≤ n → xs α (D 0, D 1) (s+1) = D (s+1)) := by
  intro s; induction s with
  | zero => exact ⟨fun _ => rfl, fun _ => rfl⟩
  | succ s ih =>
    refine ⟨ih.2, fun hs => ?_⟩
    funext y
    rw [xs_rule, ih.1 (by omega), ih.2 (by omega), h s y (by omega)]

/-! ## 4. The boundary shift -/

theorem big {A : Type} (f : A → Int) : ∀ L : List A, ∃ M : Int, 0 < M ∧ ∀ x ∈ L, -M < f x ∧ f x < M
  | [] => ⟨1, by omega, by simp⟩
  | a :: L => by
    obtain ⟨M, h0, h⟩ := big f L
    refine ⟨M + (f a).natAbs + 1, by omega, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · omega
    · have := h x hx; omega

theorem argmax : ∀ (n : Nat) (f : Fin n → Nat) (_ : Fin n), ∃ i0, ∀ j, f j ≤ f i0
  | 0, _, i => i.elim0
  | 1, f, i => ⟨i, fun j => by rw [Subsingleton.elim j i]; exact Nat.le_refl _⟩
  | n+2, f, _ => by
    obtain ⟨i, hi⟩ := argmax (n+1) (fun j => f j.succ) 0
    by_cases h : f 0 ≤ f i.succ
    · exact ⟨i.succ, fun j => by cases j using Fin.cases with | zero => exact h | succ j => exact hi j⟩
    · refine ⟨0, fun j => ?_⟩
      cases j using Fin.cases with
      | zero => exact Nat.le_refl _
      | succ j => have := hi j; omega

theorem perturb (V : List (Site d)) (i : Fin d) (r u : Site d) (h : ∀ v ∈ V, dot u v < dot u r) :
    ∃ (u' : Site d) (i0 : Fin d) (sg : Int), Steep (dot u') i0 sg ∧ ∀ v ∈ V, dot u' v < dot u' r := by
  obtain ⟨i0, hm⟩ := argmax d (fun j => (u j).natAbs) i
  obtain ⟨sg, hs, hsu⟩ : ∃ sg : Int, (sg = 1 ∨ sg = -1) ∧ sg * u i0 = (u i0).natAbs := by
    by_cases h0 : 0 ≤ u i0
    · exact ⟨1, Or.inl rfl, by omega⟩
    · exact ⟨-1, Or.inr rfl, by omega⟩
  obtain ⟨M, hM0, hM⟩ := big (fun v : Site d => sg * (v i0 - r i0)) V
  let u' : Site d := fun j => M * u j + (if j = i0 then sg else 0)
  have hd : ∀ x, dot u' x = M * dot u x + sg * x i0 := by
    intro x
    show sumZ d (fun j => (M * u j + (if j = i0 then sg else 0)) * x j) = _
    rw [sumZ_single d _ (fun j => M * (u j * x j) + 0 * 0) i0
      (fun j hj => by simp [hj, Int.mul_assoc]), sumZ_lin M 0 d (fun j => u j * x j) (fun _ => 0)]
    simp only [dot, if_true, Int.add_mul, Int.mul_assoc]; omega
  have key : ∀ j, (u j).natAbs * M ≤ (u i0).natAbs * M := fun j =>
    Int.mul_le_mul_of_nonneg_right (by have := hm j; omega) (by omega)
  have hpos : u' i0 * sg = (u i0).natAbs * M + 1 := by
    show (M * u i0 + (if i0 = i0 then sg else 0)) * sg = _
    rw [if_pos rfl, ← hsu]; rcases hs with rfl | rfl <;> grind
  have hoth : ∀ j s, j ≠ i0 → (s = 1 ∨ s = -1) → u' j * s ≤ (u j).natAbs * M := by
    intro j s hj h1
    show (M * u j + (if j = i0 then sg else 0)) * s ≤ _
    rw [if_neg hj, Int.add_zero, Int.mul_comm M, Int.mul_right_comm]
    exact Int.mul_le_mul_of_nonneg_right (by rcases h1 with rfl | rfl <;> omega) (by omega)
  have hnn : (0:Int) ≤ (u i0).natAbs * M := Int.mul_nonneg (by omega) (by omega)
  refine ⟨u', i0, sg, ⟨hs, ?_, ?_⟩, ?_⟩
  · intro y; rw [dot_up]; omega
  · intro y j s h1 h2
    rw [dot_up, dot_up]
    by_cases hj : j = i0
    · subst hj
      have : s = -sg := by rcases h2 with h2 | h2; exact absurd rfl h2; omega
      rw [this, Int.mul_neg]; omega
    · have := hoth j s hj h1; have := key j; omega
  · intro v hv
    rw [hd, hd]
    have h1 := h v hv
    have h2 := (hM v hv).2
    have h3 : M * 1 ≤ M * (dot u r - dot u v) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    simp only [Int.mul_sub] at h2 h3
    omega

/-- **Boundary shift.** p ∈ V has a neighbour outside V. Some change of the two initial slices leaves
every slice before time n unchanged on V and changes slice n on V by exactly a at p. -/
theorem boundary_shift (α β : K) (hu : α * β = 1) (V : List (Site d)) (hV : LatSep V)
    (p : Site d) (hp : p ∈ V) (hb : ¬ Interior V p) (a : K) (n : Nat) :
    ∃ δ : Cfg K d, (∀ s, s < n → ∀ v ∈ V, xs α δ s v = 0) ∧
      ∀ v ∈ V, xs α δ n v = if v = p then a else 0 := by
  have : ∃ i s, (s = 1 ∨ s = -1) ∧ up p i s ∉ V := by
    apply Classical.byContradiction; intro h; apply hb; intro i s hs
    apply Classical.byContradiction; intro h1; exact h ⟨i, s, hs, h1⟩
  obtain ⟨i, s1, hs1, hr⟩ := this
  obtain ⟨u0, hu0⟩ := hV _ hr
  obtain ⟨u, i0, sg, hst, hsep⟩ := perturb V i _ u0 hu0
  let F : Nat → Site d → K := fun s x => if s = n ∧ x = p then a else 0
  have hF0 : ∀ s, s ≠ n → F s = fun _ => 0 := by
    intro s h; funext x; show (if s = n ∧ x = p then a else 0) = 0; rw [if_neg (fun e => h e.1)]
  obtain ⟨D, h1, _, h3⟩ := sideways α β hu F (dot u) (dot u (up p i s1)) i0 sg (n-1) hst
  have hle : ∀ y j t, (t = 1 ∨ t = -1) → dot u (up y j t) ≤ dot u (up y i0 sg) := by
    intro y j t ht
    by_cases h : j ≠ i0 ∨ t ≠ sg
    · exact Int.le_of_lt (hst.2.2 y j t ht h)
    · have h1 : j = i0 := Classical.byContradiction fun e => h (Or.inl e)
      have h2 : t = sg := Classical.byContradiction fun e => h (Or.inr e)
      rw [h1, h2]; exact Int.le_refl _
  have hrule : ∀ s y, s + 2 ≤ n → D (s+2) y = α * nb (D (s+1)) y - D s y := by
    intro s y hs
    by_cases hy : dot u (up p i s1) ≤ dot u (up y i0 sg)
    · exact h3 s y (by omega) hy
    · have hyp : y ≠ p := by intro e; subst e; exact hy (hle _ _ _ hs1)
      have hlt : dot u y < dot u (up p i s1) := by have := hst.2.1 y; omega
      have hn : nb (D (s+1)) y = nb (fun _ => (0:K)) y := by
        apply nb_congr; intro j t ht
        rw [h1 _ _ (by have := hle y j t ht; omega), hF0 (s+1) (by omega)]
      rw [hn, nb_zero, h1 _ _ hlt, h1 _ _ hlt, hF0 s (by omega)]
      show (if s+2 = n ∧ y = p then a else 0) = _
      rw [if_neg (fun e => hyp e.2)]; grind
  have ht := field_traj α D n hrule
  refine ⟨(D 0, D 1), ?_, ?_⟩
  · intro s hs v hv
    rw [(ht s).1 (by omega), h1 _ _ (hsep v hv), hF0 s (by omega)]
  · intro v hv
    rw [(ht n).1 (by omega), h1 _ _ (hsep v hv)]
    show (if n = n ∧ v = p then a else 0) = _
    simp

/-! ## 5. Linearity, realisable histories -/

theorem add_assoc' (a b c : Cfg K d) : add (add a b) c = add a (add b c) := by
  unfold add; congr 1 <;> (funext p; grind)
theorem add_comm' (a b : Cfg K d) : add a b = add b a := by
  unfold add; congr 1 <;> (funext p; grind)

theorem step_add (α : K) (c δ : Cfg K d) : step α (add c δ) = add (step α c) (step α δ) := by
  unfold step add
  congr 1; funext p
  show α * nb (fun q => c.2 q + δ.2 q) p - _ = _
  rw [nb_add]; grind
theorem st_add (α : K) (c δ : Cfg K d) : ∀ k, st α (add c δ) k = add (st α c k) (st α δ k)
  | 0 => rfl
  | k+1 => by show step α (st α (add c δ) k) = _; rw [st_add α c δ k, step_add]; rfl
theorem xs_add (α : K) (c δ : Cfg K d) (s : Nat) (v : Site d) :
    xs α (add c δ) s v = xs α c s v + xs α δ s v := by unfold xs; rw [st_add]; rfl
theorem st_st (α : K) (c : Cfg K d) (j : Nat) : ∀ m, st α (st α c j) m = st α c (j+m)
  | 0 => rfl
  | m+1 => by show step α (st α (st α c j) m) = _; rw [st_st α c j m]; rfl
theorem st_surj (α : K) : ∀ (k : Nat) (f : Cfg K d), ∃ c, st α c k = f
  | 0, f => ⟨f, rfl⟩
  | k+1, f => by
    obtain ⟨c, hc⟩ := st_surj α k (fun p => α * nb f.1 p - f.2 p, f.1)
    refine ⟨c, ?_⟩
    show step α (st α c k) = f
    rw [hc]; unfold step
    congr 1; funext p; grind

/-! ## 6. Finitely additive uniform laws on the infinite lattice -/

/-- `f` reads finitely many cells of the initial configuration (for `f : Cfg → Prop`: a cylinder event) -/
def Loc {γ : Type} (f : Cfg K d → γ) : Prop :=
  ∃ L : List (Site d), ∀ c c' : Cfg K d, (∀ v ∈ L, c.1 v = c'.1 v ∧ c.2 v = c'.2 v) → f c = f c'

/-- a finitely additive translation-invariant probability on the cylinder events of the infinite lattice;
nothing is required on other events -/
structure UniformLaw (P : (Cfg K d → Prop) → Rat) : Prop where
  one : P (fun _ => True) = 1
  nonneg : ∀ A, Loc A → 0 ≤ P A
  add : ∀ A B, Loc A → Loc B → (∀ c, ¬ (A c ∧ B c)) → P (fun c => A c ∨ B c) = P A + P B
  inv : ∀ A δ, Loc A → P (fun c => A (MemObs.add c δ)) = P A

section Loc
variable {γ γ' γ'' : Type}
theorem Loc.const (a : γ) : Loc (fun _ : Cfg K d => a) := ⟨[], fun _ _ _ => rfl⟩
theorem Loc.map2 {f : Cfg K d → γ} {g : Cfg K d → γ'} (F : γ → γ' → γ'') (hf : Loc f) (hg : Loc g) :
    Loc (fun c => F (f c) (g c)) := by
  obtain ⟨L, hL⟩ := hf; obtain ⟨M, hM⟩ := hg
  refine ⟨L ++ M, fun c c' h => ?_⟩
  show F (f c) (g c) = F (f c') (g c')
  rw [hL c c' (fun v hv => h v (List.mem_append_left _ hv)),
    hM c c' (fun v hv => h v (List.mem_append_right _ hv))]
theorem Loc.map {f : Cfg K d → γ} (F : γ → γ') (hf : Loc f) : Loc (fun c => F (f c)) :=
  Loc.map2 (fun a _ => F a) hf hf
theorem Loc.fam {ι : Type} (f : ι → Cfg K d → γ) (hf : ∀ i, Loc (f i)) : ∀ l : List ι,
    ∃ L : List (Site d), ∀ c c' : Cfg K d, (∀ v ∈ L, c.1 v = c'.1 v ∧ c.2 v = c'.2 v) →
      ∀ i ∈ l, f i c = f i c'
  | [] => ⟨[], fun _ _ _ i hi => absurd hi (List.not_mem_nil)⟩
  | i :: l => by
    obtain ⟨L, hL⟩ := hf i; obtain ⟨M, hM⟩ := Loc.fam f hf l
    refine ⟨L ++ M, fun c c' h j hj => ?_⟩
    rcases List.mem_cons.mp hj with rfl | hj
    · exact hL c c' (fun v hv => h v (List.mem_append_left _ hv))
    · exact hM c c' (fun v hv => h v (List.mem_append_right _ hv)) j hj
theorem Loc.forall {ι : Type} (f : ι → Cfg K d → γ) (hf : ∀ i, Loc (f i)) (l : List ι) (R : ι → γ → Prop) :
    Loc (fun c => ∀ i ∈ l, R i (f i c)) := by
  obtain ⟨L, hL⟩ := Loc.fam f hf l
  refine ⟨L, fun c c' h => propext ⟨fun H i hi => ?_, fun H i hi => ?_⟩⟩
  · rw [← hL c c' h i hi]; exact H i hi
  · rw [hL c c' h i hi]; exact H i hi
theorem Loc.sum : ∀ (n : Nat) (f : Cfg K d → Fin n → K), (∀ i, Loc (fun c => f c i)) →
    Loc (fun c => sumF n (f c))
  | 0, _, _ => ⟨[], fun _ _ _ => rfl⟩
  | n+1, f, h => Loc.map2 (fun a b => a + b) (h 0) (Loc.sum n (fun c i => f c i.succ) (fun i => h i.succ))
theorem Loc.nb {f : Cfg K d → Site d → K} (h : ∀ v, Loc (fun c => f c v)) (p : Site d) :
    Loc (fun c => MemObs.nb (f c) p) :=
  Loc.sum d (fun c i => f c (up p i 1) + f c (up p i (-1))) (fun _ => Loc.map2 (fun a b => a + b) (h _) (h _))
/-- a configuration-valued function all of whose cells are local -/
def LocC (f : Cfg K d → Cfg K d) : Prop := ∀ v, Loc (fun c => (f c).1 v) ∧ Loc (fun c => (f c).2 v)
theorem LocC.step {f : Cfg K d → Cfg K d} (α : K) (h : LocC f) : LocC (fun c => step α (f c)) :=
  fun v => ⟨(h v).2, Loc.map2 (fun a b => α * a - b) (Loc.nb (fun v => (h v).2) v) (h v).1⟩
theorem LocC.st (α : K) : ∀ k, LocC (fun c : Cfg K d => st α c k)
  | 0 => fun v => ⟨⟨[v], fun _ _ h => (h v (List.mem_singleton.mpr rfl)).1⟩,
      ⟨[v], fun _ _ h => (h v (List.mem_singleton.mpr rfl)).2⟩⟩
  | k+1 => LocC.step α (LocC.st α k)
theorem LocC.pair {f : Cfg K d → Cfg K d} (h : LocC f) (v : Site d) : Loc (fun c => ((f c).1 v, (f c).2 v)) :=
  Loc.map2 Prod.mk (h v).1 (h v).2
/-- a cylinder event pulled back along a map with local cells is a cylinder event -/
theorem Loc.pull {A : Cfg K d → γ} {f : Cfg K d → Cfg K d} (hA : Loc A) (h : LocC f) :
    Loc (fun c => A (f c)) := by
  obtain ⟨L, hL⟩ := hA
  obtain ⟨M, hM⟩ := Loc.fam (fun v c => ((f c).1 v, (f c).2 v)) (fun v => h.pair v) L
  exact ⟨M, fun c c' H => hL _ _ (fun v hv => ⟨congrArg Prod.fst (hM c c' H v hv), congrArg Prod.snd (hM c c' H v hv)⟩)⟩
end Loc

theorem P_congr (P : (Cfg K d → Prop) → Rat) {A B : Cfg K d → Prop} (h : ∀ c, A c ↔ B c) : P A = P B :=
  congrArg P (funext fun c => propext (h c))

theorem UniformLaw.empty {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) {A : Cfg K d → Prop}
    (h : ∀ c, ¬ A c) : P A = 0 := by
  have h1 := hP.add (fun _ => False) (fun _ => False) (Loc.const _) (Loc.const _) (fun _ h => h.1)
  rw [P_congr P (A := A) (B := fun _ => False) (fun c => ⟨fun a => h c a, False.elim⟩)]
  rw [P_congr P (A := fun _ => False ∨ False) (B := fun _ => False) (fun c => by simp)] at h1
  grind

theorem UniformLaw.push {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) (α : K) (k : Nat) :
    UniformLaw (fun A => P (fun c => A (st α c k))) where
  one := hP.one
  nonneg A hA := hP.nonneg _ (hA.pull (LocC.st α k))
  add A B hA hB h := hP.add _ _ (hA.pull (LocC.st α k)) (hB.pull (LocC.st α k)) (fun c => h _)
  inv A δ hA := by
    obtain ⟨δ', hδ⟩ := st_surj α k δ
    have := hP.inv _ δ' (hA.pull (LocC.st α k))
    rw [← this]; apply P_congr; intro c
    show A (MemObs.add (st α c k) δ) ↔ A (st α (MemObs.add c δ') k)
    rw [st_add, hδ]

theorem split_value {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) {E : Cfg K d → Prop} (hE : Loc E)
    {f : Cfg K d → K} (hf : Loc f) (q : Rat) (h : ∀ a, P (fun c => E c ∧ f c = a) = q) :
    ∀ l : List K, l.Nodup → P (fun c => E c ∧ f c ∈ l) = (l.length : Rat) * q
  | [], _ => by
    rw [hP.empty (fun c h => absurd h.2 (List.not_mem_nil))]; simp
  | a :: l, hn => by
    have hn' := List.nodup_cons.mp hn
    have ih := split_value hP hE hf q h l hn'.2
    have := hP.add (fun c => E c ∧ f c = a) (fun c => E c ∧ f c ∈ l)
      (Loc.map2 (fun e x => e ∧ x = a) hE hf) (Loc.map2 (fun e x => e ∧ x ∈ l) hE hf)
      (fun c hc => hn'.1 (hc.1.2 ▸ hc.2.2))
    rw [h a, ih] at this
    rw [P_congr P (B := fun c => (E c ∧ f c = a) ∨ (E c ∧ f c ∈ l))
      (fun c => by rw [List.mem_cons]; exact and_or_left), this]
    simp only [List.length_cons, Rat.natCast_add]; grind

/-- coordinates that can be shifted one at a time without leaving E are uniform and independent given E -/
theorem uniform_coords {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {ι : Type} (φ : ι → Cfg K d → K) (hφ : ∀ i, Loc (φ i)) (y : ι → K) :
    ∀ (l : List ι) (E : Cfg K d → Prop), l.Nodup → Loc E →
      (∀ i ∈ l, ∀ a, ∃ δ, (∀ c, E (add c δ) ↔ E c) ∧
        ∀ j ∈ l, ∀ c, φ j (add c δ) = φ j c + if j = i then a else 0) →
      P (fun c => E c ∧ ∀ j ∈ l, φ j c = y j) = (1 / (els.length : Rat)) ^ l.length * P E
  | [], E, _, _, _ => by
    rw [P_congr P (B := E) (fun c => by simp)]; simp
  | i :: l, E, hn, hE, H => by
    have hn' := List.nodup_cons.mp hn
    have hE' : Loc (fun c => E c ∧ φ i c = y i) := Loc.map2 (fun e x => e ∧ x = y i) hE (hφ i)
    have ih := uniform_coords hP els hnd hall φ hφ y l (fun c => E c ∧ φ i c = y i) hn'.2 hE' (by
      intro j hj a
      obtain ⟨δ, h1, h2⟩ := H j (List.mem_cons_of_mem _ hj) a
      refine ⟨δ, fun c => ?_, fun j' hj' => h2 j' (List.mem_cons_of_mem _ hj')⟩
      have hij : i ≠ j := by intro e; subst e; exact hn'.1 hj
      show (E (add c δ) ∧ φ i (add c δ) = y i) ↔ _
      rw [h1 c, h2 i List.mem_cons_self c, if_neg hij, show φ i c + 0 = φ i c by grind])
    have hs := split_value hP hE (hφ i) (P (fun c => E c ∧ φ i c = y i)) (by
      intro a
      obtain ⟨δ, h1, h2⟩ := H i List.mem_cons_self (a - y i)
      rw [← hP.inv (fun c => E c ∧ φ i c = a) δ (Loc.map2 (fun e x => e ∧ x = a) hE (hφ i))]
      apply P_congr; intro c
      rw [h1 c, h2 i List.mem_cons_self c, if_pos rfl]
      exact and_congr_right fun _ => ⟨fun h => by grind, fun h => by grind⟩) els hnd
    rw [P_congr P (B := E) (fun c => ⟨fun h => h.1, fun h => ⟨h, hall _⟩⟩)] at hs
    rw [P_congr P (B := fun c => (E c ∧ φ i c = y i) ∧ ∀ j ∈ l, φ j c = y j)
      (fun c => by rw [List.forall_mem_cons, and_assoc]), ih, hs]
    have h0 : (els.length : Rat) ≠ 0 := by
      have : els ≠ [] := by intro e; have := hall 0; rw [e] at this; exact absurd this (List.not_mem_nil)
      have : els.length ≠ 0 := by simpa using this
      exact_mod_cast this
    rw [List.length_cons, Rat.pow_succ]; grind

/-! ## 7. The Markov statement, with responses inside V -/

/-- content of V: the configuration set to 0 outside V -/
noncomputable def mask (V : List (Site d)) (c : Cfg K d) : Cfg K d :=
  (fun v => if v ∈ V then c.1 v else 0, fun v => if v ∈ V then c.2 v else 0)
/-- equal content of V -/
def Agree (V : List (Site d)) (a b : Cfg K d) : Prop := ∀ v ∈ V, a.1 v = b.1 v ∧ a.2 v = b.2 v

/-- The rule with responses. After each step a term `G record`, any function of the whole record of contents of V
so far, is added to the pair of slices inside V. Returned: the current pair of slices before the response,
and the record of contents of V before the responses, newest first. -/
noncomputable def ctl (α : K) (V : List (Site d)) (G : List (Cfg K d) → Cfg K d) (c : Cfg K d) :
    Nat → Cfg K d × List (Cfg K d)
  | 0 => (c, [mask V c])
  | k+1 =>
    let S := step α (add (ctl α V G c k).1 (mask V (G (ctl α V G c k).2)))
    (S, mask V S :: (ctl α V G c k).2)

/-- the present content of V after the response, read off the record -/
noncomputable def now (V : List (Site d)) (G : List (Cfg K d) → Cfg K d) (R : List (Cfg K d)) : Cfg K d :=
  add (R.headD (fun _ => 0, fun _ => 0)) (mask V (G R))

/-- the places of V with a neighbour outside V -/
noncomputable def bd (V : List (Site d)) : List (Site d) := V.filter (fun p => decide (¬ Interior V p))

/-- the transition kernel: from the content `x` of V to the content `y` of V one step later -/
noncomputable def kern (α : K) (V : List (Site d)) (q : Nat) (x y : Cfg K d) : Rat :=
  if (∀ v ∈ V, y.1 v = x.2 v) ∧ (∀ v ∈ V, Interior V v → y.2 v = α * nb x.2 v - x.1 v)
  then (1 / (q : Rat)) ^ (bd V).length else 0

theorem mask_eq {V : List (Site d)} {a b : Cfg K d} : mask V a = mask V b ↔ Agree V a b := by
  constructor
  · intro h v hv
    have h1 := congrFun (congrArg Prod.fst h) v
    have h2 := congrFun (congrArg Prod.snd h) v
    simp only [mask, if_pos hv] at h1 h2; exact ⟨h1, h2⟩
  · intro h; unfold mask
    congr 1 <;> (funext v; by_cases hv : v ∈ V)
    · rw [if_pos hv, if_pos hv, (h v hv).1]
    · rw [if_neg hv, if_neg hv]
    · rw [if_pos hv, if_pos hv, (h v hv).2]
    · rw [if_neg hv, if_neg hv]

/-- the kernel reads only the content of V -/
theorem kern_congr (α : K) (V : List (Site d)) (q : Nat) {x x' y : Cfg K d} (h : Agree V x x') :
    kern α V q x y = kern α V q x' y := by
  unfold kern
  have h1 : ((∀ v ∈ V, y.1 v = x.2 v) ∧ (∀ v ∈ V, Interior V v → y.2 v = α * nb x.2 v - x.1 v)) ↔
      ((∀ v ∈ V, y.1 v = x'.2 v) ∧ (∀ v ∈ V, Interior V v → y.2 v = α * nb x'.2 v - x'.1 v)) := by
    refine and_congr (forall_congr' fun v => forall_congr' fun hv => by rw [(h v hv).2])
      (forall_congr' fun v => forall_congr' fun hv => forall_congr' fun hi => ?_)
    rw [(h v hv).1, nb_congr (fun i s hs => (h _ (hi i s hs)).2)]
  simp only [h1]

theorem ctl_head (α : K) (V : List (Site d)) (G) (c : Cfg K d) (k : Nat) :
    ((ctl α V G c k).2).headD (fun _ => 0, fun _ => 0) = mask V (ctl α V G c k).1 := by cases k <;> rfl

theorem ctl_loc (α : K) (V : List (Site d)) (G : List (Cfg K d) → Cfg K d) :
    ∀ k, LocC (fun c => (ctl α V G c k).1) ∧ Loc (fun c => (ctl α V G c k).2) := by
  have hm : ∀ f : Cfg K d → Cfg K d, LocC f → Loc (fun c => mask V (f c)) := by
    intro f hf
    obtain ⟨L, hL⟩ := Loc.fam (fun v c => ((f c).1 v, (f c).2 v)) (fun v => hf.pair v) V
    exact ⟨L, fun c c' h => mask_eq.mpr fun v hv =>
      ⟨congrArg Prod.fst (hL c c' h v hv), congrArg Prod.snd (hL c c' h v hv)⟩⟩
  intro k; induction k with
  | zero => exact ⟨LocC.st α 0, (hm _ (LocC.st α 0)).map (fun x => [x])⟩
  | succ k ih =>
    have h1 : LocC (fun c => (ctl α V G c (k+1)).1) := LocC.step α (fun v =>
      ⟨Loc.map2 (fun a R => a + (mask V (G R)).1 v) (ih.1 v).1 ih.2,
       Loc.map2 (fun a R => a + (mask V (G R)).2 v) (ih.1 v).2 ih.2⟩)
    exact ⟨h1, Loc.map2 (fun x R => x :: R) (hm _ h1) ih.2⟩

/-- a change of the initial slices that is invisible on V up to slice k+1 keeps the record, responses included -/
theorem ctl_shift (α : K) (V : List (Site d)) (G) (c δ : Cfg K d) (k : Nat)
    (h : ∀ s, s < k + 2 → ∀ v ∈ V, xs α δ s v = 0) :
    ∀ j, j ≤ k → (ctl α V G (add c δ) j).2 = (ctl α V G c j).2 ∧
      (ctl α V G (add c δ) j).1 = add (ctl α V G c j).1 (st α δ j) := by
  have hm : ∀ (S : Cfg K d) j, j ≤ k → mask V (add S (st α δ j)) = mask V S := by
    intro S j hj; apply mask_eq.mpr; intro v hv
    have h1 := h j (by omega) v hv
    have h2 := h (j+1) (by omega) v hv
    rw [← st_snd] at h2
    unfold xs at h1
    simp only [add]; rw [h1, h2]; constructor <;> grind
  intro j; induction j with
  | zero =>
    intro hj; refine ⟨?_, rfl⟩
    show [mask V (add c δ)] = [mask V c]
    rw [show add c δ = add c (st α δ 0) from rfl, hm c 0 hj]
  | succ j ih =>
    intro hj
    obtain ⟨h1, h2⟩ := ih (by omega)
    have h3 : (ctl α V G (add c δ) (j+1)).1 = add (ctl α V G c (j+1)).1 (st α δ (j+1)) := by
      show step α (add (ctl α V G (add c δ) j).1 (mask V (G (ctl α V G (add c δ) j).2))) = _
      rw [h1, h2, add_assoc', add_comm' (st α δ j), ← add_assoc', step_add]; rfl
    refine ⟨?_, h3⟩
    show mask V (ctl α V G (add c δ) (j+1)).1 :: (ctl α V G (add c δ) j).2 = _
    rw [h3, hm _ _ hj, h1]; rfl
theorem ctl_shift_next (α : K) (V : List (Site d)) (G) (c δ : Cfg K d) (k : Nat)
    (h : ∀ s, s < k + 2 → ∀ v ∈ V, xs α δ s v = 0) :
    (ctl α V G (add c δ) (k+1)).1 = add (ctl α V G c (k+1)).1 (st α δ (k+1)) := by
  obtain ⟨h1, h2⟩ := ctl_shift α V G c δ k h k (Nat.le_refl _)
  show step α (add (ctl α V G (add c δ) k).1 (mask V (G (ctl α V G (add c δ) k).2))) = _
  rw [h1, h2, add_assoc', add_comm' (st α δ k), ← add_assoc', step_add]; rfl

/-- **Theorem 1 (kernel form, with responses).** -/
theorem record_kernel_sep (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatSep V) (G : List (Cfg K d) → Cfg K d)
    (k : Nat) (R : List (Cfg K d)) (y : Cfg K d) :
    P (fun c => (ctl α V G c k).2 = R ∧ Agree V (ctl α V G c (k+1)).1 y)
      = kern α V els.length (now V G R) y * P (fun c => (ctl α V G c k).2 = R) := by
  have hE : Loc (fun c => (ctl α V G c k).2 = R) := (ctl_loc α V G k).2.map (fun x => x = R)
  -- what the record fixes about the next content
  have hfix : ∀ c, (ctl α V G c k).2 = R →
      (∀ v ∈ V, (ctl α V G c (k+1)).1.1 v = (now V G R).2 v) ∧
      (∀ v ∈ V, Interior V v → (ctl α V G c (k+1)).1.2 v = α * nb (now V G R).2 v - (now V G R).1 v) := by
    intro c hc
    have ha : Agree V (add (ctl α V G c k).1 (mask V (G (ctl α V G c k).2))) (now V G R) := by
      intro v hv
      have := ctl_head α V G c k
      unfold now; rw [← hc, this]
      simp only [add, mask, if_pos hv, and_self]
    refine ⟨fun v hv => (ha v hv).2, fun v hv hi => ?_⟩
    show α * nb _ v - _ = _
    rw [nb_congr (fun i s hs => (ha _ (hi i s hs)).2), (ha v hv).1]
  unfold kern
  by_cases hc : (∀ v ∈ V, y.1 v = (now V G R).2 v) ∧
      (∀ v ∈ V, Interior V v → y.2 v = α * nb (now V G R).2 v - (now V G R).1 v)
  · rw [if_pos hc]
    have := uniform_coords hP els hnd hall (fun v c => (ctl α V G c (k+1)).1.2 v)
      (fun v => ((ctl_loc α V G (k+1)).1 v).2) (fun v => y.2 v) (bd V) _ (hVn.filter _) hE (by
        intro p hp a
        have hp' := List.mem_filter.mp hp
        obtain ⟨δ, h1, h2⟩ := boundary_shift α β hu V hV p hp'.1 (of_decide_eq_true hp'.2) a (k+2)
        refine ⟨δ, fun c => by rw [(ctl_shift α V G c δ k h1 k (Nat.le_refl _)).1], fun j hj c => ?_⟩
        show (ctl α V G (add c δ) (k+1)).1.2 j = _
        rw [ctl_shift_next α V G c δ k h1, ← h2 j (List.mem_filter.mp hj).1]; rfl)
    rw [← this]; apply P_congr; intro c
    refine and_congr_right fun hR => ⟨fun h j hj => (h j (List.mem_filter.mp hj).1).2, fun h v hv => ?_⟩
    obtain ⟨f1, f2⟩ := hfix c hR
    refine ⟨by rw [f1 v hv, hc.1 v hv], ?_⟩
    by_cases hi : Interior V v
    · rw [f2 v hv hi, hc.2 v hv hi]
    · exact h v (List.mem_filter.mpr ⟨hv, decide_eq_true hi⟩)
  · rw [if_neg hc, Rat.zero_mul]
    apply hP.empty; intro c ⟨hR, h⟩
    obtain ⟨f1, f2⟩ := hfix c hR
    exact hc ⟨fun v hv => by rw [← (h v hv).1, f1 v hv], fun v hv hi => by rw [← (h v hv).2, f2 v hv hi]⟩

/-! no responses: G = 0 -/
noncomputable def recOf (V : List (Site d)) (h : Nat → Cfg K d) : Nat → List (Cfg K d)
  | 0 => [mask V (h 0)]
  | k+1 => mask V (h (k+1)) :: recOf V h k

theorem add_mask_zero (V : List (Site d)) (S : Cfg K d) :
    add S (mask V (fun _ => 0, fun _ => 0)) = S := by
  unfold add mask
  have h : ∀ v : Site d, (if v ∈ V then (0:K) else 0) = 0 := fun v => by split <;> rfl
  simp only [h]
  show (_, _) = (S.1, S.2)
  congr 1 <;> (funext p; grind)

theorem ctl_free (α : K) (V : List (Site d)) (c : Cfg K d) (h : Nat → Cfg K d) : ∀ k,
    (ctl α V (fun _ => (fun _ => 0, fun _ => 0)) c k).1 = st α c k ∧
    ((ctl α V (fun _ => (fun _ => 0, fun _ => 0)) c k).2 = recOf V h k ↔ ∀ j, j ≤ k → Agree V (st α c j) (h j))
  | 0 => by
    refine ⟨rfl, ?_⟩
    show [mask V c] = [mask V (h 0)] ↔ _
    rw [List.cons.injEq, mask_eq]
    exact ⟨fun H j hj => by rw [Nat.le_zero.mp hj]; exact H.1, fun H => ⟨H 0 (Nat.le_refl _), rfl⟩⟩
  | k+1 => by
    obtain ⟨h1, h2⟩ := ctl_free α V c h k
    have h3 : (ctl α V (fun _ => (fun _ => 0, fun _ => 0)) c (k+1)).1 = st α c (k+1) := by
      show step α (add _ (mask V (fun _ => 0, fun _ => 0))) = _
      rw [add_mask_zero, h1]; rfl
    refine ⟨h3, ?_⟩
    show mask V (ctl α V (fun _ => (fun _ => 0, fun _ => 0)) c (k+1)).1 :: _ = mask V (h (k+1)) :: recOf V h k ↔ _
    rw [List.cons.injEq, mask_eq, h2, h3]
    refine ⟨fun H j hj => ?_, fun H => ⟨H _ (Nat.le_refl _), fun j hj => H j (by omega)⟩⟩
    rcases Nat.lt_or_ge j (k+1) with hj' | hj'
    · exact H.2 j (by omega)
    · rw [show j = k+1 by omega]; exact H.1

/-- **Theorem 2 (kernel form, undisturbed rule).** -/
theorem history_kernel_sep (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatSep V)
    (k : Nat) (h : Nat → Cfg K d) (y : Cfg K d) :
    P (fun c => (∀ j, j ≤ k → Agree V (st α c j) (h j)) ∧ Agree V (st α c (k+1)) y)
      = kern α V els.length (h k) y * P (fun c => ∀ j, j ≤ k → Agree V (st α c j) (h j)) := by
  have := record_kernel_sep α β hu els hnd hall hP V hVn hV (fun _ => (fun _ => 0, fun _ => 0)) k (recOf V h k) y
  rw [P_congr P (fun c => (ctl_free α V c h k).2),
    P_congr P (fun c => and_congr (ctl_free α V c h k).2 (by rw [(ctl_free α V c h (k+1)).1]))] at this
  rw [this]; congr 1
  apply kern_congr
  unfold now; rw [add_mask_zero]
  intro v hv
  cases k <;> simp [recOf, mask, hv]

/-- **Theorem 3 (Markov property, no division).** -/
theorem markov_sep (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatSep V)
    (k : Nat) (h : Nat → Cfg K d) (y : Cfg K d) :
    P (fun c => (∀ j, j ≤ k → Agree V (st α c j) (h j)) ∧ Agree V (st α c (k+1)) y)
        * P (fun c => Agree V (st α c k) (h k))
      = P (fun c => ∀ j, j ≤ k → Agree V (st α c j) (h j))
        * P (fun c => Agree V (st α c k) (h k) ∧ Agree V (st α c (k+1)) y) := by
  have h1 := history_kernel_sep α β hu els hnd hall hP V hVn hV k h y
  have h2 := history_kernel_sep α β hu els hnd hall (hP.push α k) V hVn hV 0 (fun _ => h k) y
  have e : ∀ c, (∀ j, j ≤ 0 → Agree V (st α (st α c k) j) (h k)) ↔ Agree V (st α c k) (h k) := fun c =>
    ⟨fun H => H 0 (Nat.le_refl _), fun H j hj => by rw [Nat.le_zero.mp hj]; exact H⟩
  rw [P_congr P e, P_congr P (fun c => and_congr (e c) (Iff.refl _))] at h2
  have h3 : P (fun c => Agree V (st α c k) (h k) ∧ Agree V (st α c (k+1)) y)
      = kern α V els.length (h k) y * P (fun c => Agree V (st α c k) (h k)) := h2
  rw [h1, h3]; grind

/-! ## 8. Independence at large time distance -/

theorem fix_boundary (α β : K) (hu : α * β = 1) (V : List (Site d)) (hV : LatSep V) (e : Site d → K) (n : Nat) :
    ∀ l : List (Site d), (∀ p ∈ l, p ∈ V ∧ ¬ Interior V p) → ∃ δ : Cfg K d,
      (∀ s, s < n → ∀ v ∈ V, xs α δ s v = 0) ∧ ∀ v ∈ V, xs α δ n v = if v ∈ l then e v else 0
  | [], _ => by
    have h0 : ∀ s, (st α ((fun _ => 0, fun _ => 0) : Cfg K d) s) = (fun _ => 0, fun _ => 0) := by
      intro s; induction s with
      | zero => rfl
      | succ s ih =>
        show step α (st α _ s) = _
        rw [ih]; unfold step
        congr 1; funext p; rw [nb_zero]; grind
    refine ⟨(fun _ => 0, fun _ => 0), fun s _ v _ => ?_, fun v _ => ?_⟩
    · unfold xs; rw [h0]
    · unfold xs; rw [h0, if_neg (List.not_mem_nil)]
  | p :: l, h => by
    obtain ⟨δ, h1, h2⟩ := fix_boundary α β hu V hV e n l (fun q hq => h q (List.mem_cons_of_mem _ hq))
    by_cases hp : p ∈ l
    · refine ⟨δ, h1, fun v hv => ?_⟩
      rw [h2 v hv]
      have : (v ∈ p :: l) ↔ v ∈ l := by
        rw [List.mem_cons]; exact ⟨fun h => h.elim (fun e => e ▸ hp) id, Or.inr⟩
      simp only [this]
    · obtain ⟨hpV, hb⟩ := h p List.mem_cons_self
      obtain ⟨δ', h1', h2'⟩ := boundary_shift α β hu V hV p hpV hb (e p) n
      refine ⟨add δ δ', fun s hs v hv => ?_, fun v hv => ?_⟩
      · rw [xs_add, h1 s hs v hv, h1' s hs v hv]; grind
      · rw [xs_add, h2 v hv, h2' v hv]
        by_cases hvp : v = p
        · subst hvp; rw [if_neg hp, if_pos rfl, if_pos List.mem_cons_self]; grind
        · have : (v ∈ p :: l) ↔ v ∈ l := by
            rw [List.mem_cons]; exact ⟨fun h => h.elim (fun e => absurd e hvp) id, Or.inr⟩
          simp only [this, if_neg hvp]; grind

/-- every history on V that obeys the rule at the places with all neighbours in V occurs -/
theorem realise (α β : K) (hu : α * β = 1) (V : List (Site d)) (hV : LatSep V) (r : Nat → Site d → K) :
    ∀ N, (∀ s, s + 2 ≤ N + 1 → ∀ p ∈ V, Interior V p → r (s+2) p = α * nb (r (s+1)) p - r s p) →
      ∃ c : Cfg K d, ∀ s, s ≤ N + 1 → ∀ v ∈ V, xs α c s v = r s v
  | 0, _ => ⟨(r 0, r 1), fun s hs v _ => by
      have : s = 0 ∨ s = 1 := by omega
      rcases this with rfl | rfl <;> rfl⟩
  | N+1, h => by
    obtain ⟨c, hc⟩ := realise α β hu V hV r N (fun s hs => h s (by omega))
    obtain ⟨δ, h1, h2⟩ := fix_boundary α β hu V hV (fun v => r (N+2) v - xs α c (N+2) v) (N+2) (bd V)
      (fun p hp => ⟨(List.mem_filter.mp hp).1, of_decide_eq_true (List.mem_filter.mp hp).2⟩)
    refine ⟨add c δ, fun s hs v hv => ?_⟩
    rw [xs_add]
    rcases Nat.lt_or_ge s (N+2) with h3 | h3
    · rw [h1 s h3 v hv, hc s (by omega) v hv]; grind
    · have : s = N+2 := by omega
      subst this
      rw [h2 v hv]
      by_cases hi : Interior V v
      · have : v ∉ bd V := fun hm => absurd hi (of_decide_eq_true (List.mem_filter.mp hm).2)
        rw [if_neg this, xs_rule, hc N (by omega) v hv,
          nb_congr (fun i s hs => hc (N+1) (by omega) _ (hi i s hs)), h N (by omega) v hv hi]; grind
      · have hb : v ∈ bd V := List.mem_filter.mpr ⟨hv, decide_eq_true hi⟩
        rw [if_pos hb]; grind

theorem steep_axis (i0 : Fin d) (sg : Int) (hs : sg = 1 ∨ sg = -1) : Steep (fun x : Site d => sg * x i0) i0 sg := by
  refine ⟨hs, fun y => ?_, fun y i s h1 h2 => ?_⟩
  · simp only [up, if_true]; rcases hs with rfl | rfl <;> omega
  · simp only [up, if_true]
    by_cases hi : i0 = i
    · rw [if_pos hi]
      have : s = -sg := by rcases h2 with h2 | h2; exact absurd hi.symm h2; omega
      rw [this]; rcases hs with rfl | rfl <;> omega
    · rw [if_neg hi]; rcases hs with rfl | rfl <;> omega

/-- if two solutions agree at y before and after and at all neighbours but the steepest, they agree there -/
theorem solve_out (α β : K) (hu : α * β = 1) {D0 D1 D2 E0 E1 E2 : Site d → K} {y : Site d} {i0 : Fin d} {sg : Int}
    (hs : sg = 1 ∨ sg = -1) (hD : D2 y = α * nb D1 y - D0 y) (hE : E2 y = α * nb E1 y - E0 y)
    (h2 : D2 y = E2 y) (h0 : D0 y = E0 y)
    (h1 : ∀ i s, (s = 1 ∨ s = -1) → (i ≠ i0 ∨ s ≠ sg) → D1 (up y i s) = E1 (up y i s)) :
    D1 (up y i0 sg) = E1 (up y i0 sg) := by
  have := nb_except hs h1
  grind

/-- sideways solution from {w < c}, zero early and equal to E late; the front moves one time step per layer -/
theorem side (α β : K) (hu : α * β = 1) (E : Nat → Site d → K)
    (hE : ∀ s y, E (s+2) y = α * nb (E (s+1)) y - E s y) (i0 : Fin d) (sg : Int) (hs : sg = 1 ∨ sg = -1)
    (c : Int) (h m : Nat) :
    ∃ D : Nat → Site d → K, (∀ s x, sg * x i0 < c → D s x = if s ≤ h then 0 else E s x) ∧
      (∀ s y, s < m → c ≤ sg * y i0 + 1 → D (s+2) y = α * nb (D (s+1)) y - D s y) ∧
      ∀ (k : Nat), k < h → ∀ x, sg * x i0 < c + k → ∀ s, s ≤ m + 1 →
        (s + k ≤ h → D s x = 0) ∧ (h + k < s → D s x = E s x) := by
  have hst := steep_axis i0 sg hs
  obtain ⟨D, h1, h2, h3⟩ := sideways α β hu (fun s x => if s ≤ h then 0 else E s x) (fun x => sg * x i0) c i0 sg m hst
  have hup : ∀ y : Site d, sg * (up y i0 sg) i0 = sg * y i0 + 1 := by
    intro y; simp only [up, if_true]; rcases hs with rfl | rfl <;> omega
  refine ⟨D, h1, fun s y hs' hy => h3 s y hs' (by show c ≤ sg * (up y i0 sg) i0; rw [hup]; exact hy), ?_⟩
  intro k; induction k with
  | zero =>
    intro _ x hx s _
    rw [h1 s x (by omega)]
    exact ⟨fun h => if_pos (by omega), fun h => if_neg (by omega)⟩
  | succ k ih =>
    intro hk x hx s hsm
    have ih := ih (by omega)
    by_cases hx' : sg * x i0 < c + k
    · have := ih x hx' s hsm
      exact ⟨fun h => this.1 (by omega), fun h => this.2 (by omega)⟩
    · by_cases hb : s = 0 ∨ m < s
      · rw [h2 s x hb]
        exact ⟨fun h => if_pos (by omega), fun h => if_neg (by omega)⟩
      · obtain ⟨s, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
        obtain ⟨y, rfl⟩ : ∃ y, x = up y i0 sg := ⟨up x i0 (-sg), (up_up' x i0 sg).symm⟩
        have hxy := hup y
        have hr := h3 s y (by omega) (by show c ≤ sg * (up y i0 sg) i0; omega)
        have hy := ih y (by omega)
        have hn : ∀ i t, (t = 1 ∨ t = -1) → (i ≠ i0 ∨ t ≠ sg) → sg * (up y i t) i0 < c + k := by
          intro i t ht hi
          have : sg * (up y i t) i0 < sg * (up y i0 sg) i0 := hst.2.2 y i t ht hi
          omega
        constructor
        · intro hsk
          have := solve_out α β hu (E0 := fun _ => 0) (E1 := fun _ => 0) (E2 := fun _ => 0) (i0 := i0) hs hr
            (by show (0:K) = α * nb (fun _ => 0) y - 0; rw [nb_zero]; grind)
            ((hy (s+2) (by omega)).1 (by omega)) ((hy s (by omega)).1 (by omega))
            (fun i t ht hi => (ih _ (hn i t ht hi) (s+1) (by omega)).1 (by omega))
          exact this
        · intro hsk
          exact solve_out α β hu (i0 := i0) hs hr (hE s y)
            ((hy (s+2) (by omega)).2 (by omega)) ((hy s (by omega)).2 (by omega))
            (fun i t ht hi => (ih _ (hn i t ht hi) (s+1) (by omega)).2 (by omega))

theorem pigeon : ∀ (n : Nat) (Λ : List Int) (z : Int), (∀ t, z - n < t → t ≤ z → t ∈ Λ) → n ≤ Λ.length
  | 0, _, _, _ => Nat.zero_le _
  | n+1, Λ, z, h => by
    have hz := h z (by omega) (by omega)
    have := pigeon n (Λ.erase z) (z-1) (fun t h1 h2 =>
      (List.mem_erase_of_ne (by omega)).mpr (h t (by omega) (by omega)))
    rw [List.length_erase_of_mem hz] at this
    have := List.length_pos_of_mem hz
    omega

/-- a is the first layer of the run of consecutive layers of Λ that contains z -/
def RunStart (Λ : List Int) (a z : Int) : Prop := a ≤ z ∧ (∀ t, a ≤ t → t ≤ z → t ∈ Λ) ∧ a - 1 ∉ Λ

theorem run_exists (Λ : List Int) (z : Int) (hz : z ∈ Λ) : ∃ a, RunStart Λ a z := by
  have : ∀ n : Nat, (∃ a, RunStart Λ a z) ∨ ∀ t, z - n - 1 < t → t ≤ z → t ∈ Λ := by
    intro n; induction n with
    | zero => exact Or.inr fun t h1 h2 => by rw [show t = z by omega]; exact hz
    | succ n ih =>
      rcases ih with h | h
      · exact Or.inl h
      · by_cases hn : z - n - 1 ∈ Λ
        · refine Or.inr fun t h1 h2 => ?_
          by_cases ht : t = z - n - 1
          · rw [ht]; exact hn
          · exact h t (by omega) h2
        · exact Or.inl ⟨z - n, by omega, fun t h1 h2 => h t (by omega) h2, hn⟩
  rcases this Λ.length with h | h
  · exact h
  · have := pigeon (Λ.length + 1) Λ z (fun t h1 h2 => h t (by omega) h2); omega

theorem run_unique {Λ : List Int} {a b z : Int} (ha : RunStart Λ a z) (hb : RunStart Λ b z) : a = b := by
  rcases Int.lt_trichotomy a b with h | h | h
  · exact absurd (ha.2.1 (b-1) (by omega) (by have := hb.1; omega)) hb.2.2
  · exact h
  · exact absurd (hb.2.1 (a-1) (by omega) (by have := ha.1; omega)) ha.2.2

noncomputable def lo (Λ : List Int) (z : Int) : Int := if h : ∃ a, RunStart Λ a z then Classical.choose h else z
theorem lo_spec {Λ : List Int} {z : Int} (hz : z ∈ Λ) : RunStart Λ (lo Λ z) z := by
  have h := run_exists Λ z hz
  unfold lo; rw [dif_pos h]; exact Classical.choose_spec h
theorem lo_succ {Λ : List Int} {z : Int} (hz : z ∈ Λ) (hz' : z + 1 ∈ Λ) : lo Λ (z+1) = lo Λ z := by
  have h := lo_spec hz
  refine run_unique (lo_spec hz') ⟨by have := h.1; omega, fun t h1 h2 => ?_, h.2.2⟩
  by_cases ht : t = z + 1
  · rw [ht]; exact hz'
  · exact h.2.1 t h1 (by omega)
theorem lo_len {Λ : List Int} {z : Int} (hz : z ∈ Λ) : z + 1 - lo Λ z ≤ Λ.length := by
  have h := lo_spec hz
  have := pigeon (z + 1 - lo Λ z).toNat Λ z (fun t h1 h2 => h.2.1 t (by have := h.1; omega) h2)
  have := h.1
  omega

/-- Any content f of V at pair m can be reached by a change of the initial slices that is invisible on V at pair 0. -/
theorem target (α β : K) (hu : α * β = 1) (V : List (Site d)) (hV : LatSep V) (i0 : Fin d) (Λ : List Int)
    (hΛ : ∀ v ∈ V, v i0 ∈ Λ) (h m : Nat) (hl : Λ.length ≤ 2 * h) (hm : 2 * h ≤ m) (f : Cfg K d) :
    ∃ δ : Cfg K d, (∀ v ∈ V, xs α δ 0 v = 0 ∧ xs α δ 1 v = 0) ∧
      ∀ v ∈ V, xs α δ m v = f.1 v ∧ xs α δ (m+1) v = f.2 v := by
  obtain ⟨c, hc⟩ := st_surj α m f
  have hE : ∀ s y, xs α c (s+2) y = α * nb (xs α c (s+1)) y - xs α c s y := fun s y => rfl
  have hR := fun C : Int => side α β hu (xs α c) hE i0 1 (Or.inl rfl) (C+2) h m
  have hL := fun C : Int => side α β hu (xs α c) hE i0 (-1) (Or.inr rfl) (1-C) h m
  let DR := fun C => Classical.choose (hR C)
  let DL := fun C => Classical.choose (hL C)
  have sR := fun C => Classical.choose_spec (hR C)
  have sL := fun C => Classical.choose_spec (hL C)
  let C : Site d → Int := fun v => lo Λ (v i0) + h - 1
  let r : Nat → Site d → K := fun s v => if C v ≤ v i0 then DR (C v) s v else DL (C v) s v
  have hrule : ∀ s, s + 2 ≤ m + 1 → ∀ p ∈ V, Interior V p → r (s+2) p = α * nb (r (s+1)) p - r s p := by
    intro s hs p hp hi
    have hC : ∀ i t, (t = 1 ∨ t = -1) → C (up p i t) = C p ∧ p i0 - 1 ≤ (up p i t) i0 ∧ (up p i t) i0 ≤ p i0 + 1 := by
      intro i t ht
      have hq := hΛ _ (hi i t ht)
      have hp' := hΛ _ hp
      show lo Λ ((up p i t) i0) + h - 1 = lo Λ (p i0) + h - 1 ∧ _
      by_cases hj : i0 = i
      · have e : (up p i t) i0 = p i0 + t := by simp [up, hj]
        rw [e] at hq ⊢
        rcases ht with rfl | rfl
        · rw [lo_succ hp' hq]; omega
        · have := lo_succ (z := p i0 + -1) hq (by rw [show p i0 + -1 + 1 = p i0 by omega]; exact hp')
          rw [show p i0 + -1 + 1 = p i0 by omega] at this
          rw [this]; omega
      · have e : (up p i t) i0 = p i0 := by simp [up, hj]
        rw [e]; omega
    by_cases hz : C p + 1 ≤ p i0
    · have h1 : ∀ s, r s p = DR (C p) s p := fun s => if_pos (by omega)
      have h2 : nb (r (s+1)) p = nb (DR (C p) (s+1)) p := by
        apply nb_congr; intro i t ht
        obtain ⟨e, e1, e2⟩ := hC i t ht
        show (if C (up p i t) ≤ (up p i t) i0 then DR (C (up p i t)) (s+1) (up p i t) else _) = _
        rw [e, if_pos (by omega)]
      rw [h1, h1, h2]; exact (sR (C p)).2.1 s p (by omega) (by omega)
    · have h0 : ∀ s x, x i0 ≤ C p + 1 → (if C p ≤ x i0 then DR (C p) s x else DL (C p) s x) = DL (C p) s x := by
        intro s x hx
        by_cases hx' : C p ≤ x i0
        · rw [if_pos hx']
          exact ((sR (C p)).1 s x (by omega)).trans ((sL (C p)).1 s x (by omega)).symm
        · rw [if_neg hx']
      have h1 : ∀ s, r s p = DL (C p) s p := fun s => h0 s p (by omega)
      have h2 : nb (r (s+1)) p = nb (DL (C p) (s+1)) p := by
        apply nb_congr; intro i t ht
        obtain ⟨e, e1, e2⟩ := hC i t ht
        show (if C (up p i t) ≤ (up p i t) i0 then DR (C (up p i t)) (s+1) (up p i t) else
          DL (C (up p i t)) (s+1) (up p i t)) = _
        rw [e]; exact h0 _ _ (by omega)
      rw [h1, h1, h2]; exact (sL (C p)).2.1 s p (by omega) (by omega)
  obtain ⟨δ, hδ⟩ := realise α β hu V hV r m hrule
  have hr : ∀ v ∈ V, ∀ s, s ≤ m + 1 → (s ≤ 1 → r s v = 0) ∧ (m ≤ s → r s v = xs α c s v) := by
    intro v hv s hs
    have hz := hΛ v hv
    have h1 := lo_len hz
    have h2 := (lo_spec hz).1
    have hh : 0 < h := by have := List.length_pos_of_mem hz; omega
    show (s ≤ 1 → (if C v ≤ v i0 then DR (C v) s v else DL (C v) s v) = 0) ∧
      (m ≤ s → (if C v ≤ v i0 then DR (C v) s v else DL (C v) s v) = _)
    have hCv : C v = lo Λ (v i0) + h - 1 := rfl
    by_cases hz' : C v ≤ v i0
    · rw [if_pos hz']
      have := (sR (C v)).2.2 (h-1) (by omega) v (by omega) s hs
      exact ⟨fun h => this.1 (by omega), fun h => this.2 (by omega)⟩
    · rw [if_neg hz']
      have := (sL (C v)).2.2 (h-1) (by omega) v (by omega) s hs
      exact ⟨fun h => this.1 (by omega), fun h => this.2 (by omega)⟩
  refine ⟨δ, fun v hv => ⟨?_, ?_⟩, fun v hv => ⟨?_, ?_⟩⟩
  · rw [hδ 0 (by omega) v hv]; exact (hr v hv 0 (by omega)).1 (by omega)
  · rw [hδ 1 (by omega) v hv]; exact (hr v hv 1 (by omega)).1 (by omega)
  · rw [hδ m (by omega) v hv, (hr v hv m (by omega)).2 (by omega)]
    show (st α c m).1 v = _; rw [hc]
  · rw [hδ (m+1) (by omega) v hv, (hr v hv (m+1) (by omega)).2 (by omega), ← st_snd, hc]

/-- **Theorem 4 (independence at large time distance).** -/
theorem independent_sep (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatSep V) (i0 : Fin d) (Λ : List Int)
    (hΛ : ∀ v ∈ V, v i0 ∈ Λ) (h j m : Nat) (hl : Λ.length ≤ 2 * h) (hm : 2 * h ≤ m) (a b : Cfg K d) :
    P (fun c => Agree V (st α c j) a ∧ Agree V (st α c (j+m)) b)
      = P (fun c => Agree V (st α c j) a) * P (fun c => Agree V (st α c (j+m)) b) := by
  have key : ∀ {Q : (Cfg K d → Prop) → Rat}, UniformLaw Q → ∀ E : Cfg K d → Prop, Loc E →
      (∀ δ : Cfg K d, (∀ v ∈ V, xs α δ 0 v = 0 ∧ xs α δ 1 v = 0) → ∀ c, E (add c δ) ↔ E c) →
      Q (fun c => E c ∧ Agree V (st α c m) b)
        = (1 / (els.length : Rat)) ^ V.length * ((1 / (els.length : Rat)) ^ V.length * Q E) := by
    intro Q hQ E hE hinv
    have hE1 : Loc (fun c => E c ∧ ∀ v ∈ V, (st α c m).1 v = b.1 v) := Loc.map2 And hE
      (Loc.forall (fun v c => (st α c m).1 v) (fun v => (LocC.st α m v).1) V (fun v x => x = b.1 v))
    have s1 := uniform_coords hQ els hnd hall (fun v c => (st α c m).1 v) (fun v => (LocC.st α m v).1)
      (fun v => b.1 v) V E hVn hE (by
        intro p hp x
        obtain ⟨δ, h1, h2⟩ := target α β hu V hV i0 Λ hΛ h m hl hm
          (fun v => if v = p then x else 0, fun _ => 0)
        refine ⟨δ, hinv δ h1, fun v hv c => ?_⟩
        show xs α (add c δ) m v = xs α c m v + _
        rw [xs_add, (h2 v hv).1])
    have s2 := uniform_coords hQ els hnd hall (fun v c => (st α c m).2 v) (fun v => (LocC.st α m v).2)
      (fun v => b.2 v) V _ hVn hE1 (by
        intro p hp x
        obtain ⟨δ, h1, h2⟩ := target α β hu V hV i0 Λ hΛ h m hl hm
          (fun _ => 0, fun v => if v = p then x else 0)
        refine ⟨δ, fun c => and_congr (hinv δ h1 c) (forall_congr' fun v => forall_congr' fun hv => ?_),
          fun v hv c => ?_⟩
        · show xs α (add c δ) m v = _ ↔ xs α c m v = _
          rw [xs_add, (h2 v hv).1]
          show xs α c m v + 0 = _ ↔ _
          rw [show xs α c m v + 0 = xs α c m v by grind]
        · show xs α (add c δ) (m+1) v = xs α c (m+1) v + _
          rw [xs_add, (h2 v hv).2])
    rw [← s1, ← s2]; apply P_congr; intro c
    exact ⟨fun H => ⟨⟨H.1, fun v hv => (H.2 v hv).1⟩, fun v hv => (H.2 v hv).2⟩,
      fun H => ⟨H.1.1, fun v hv => ⟨H.1.2 v hv, H.2 v hv⟩⟩⟩
  have hQ := hP.push α j
  have k1 := key hQ (fun c => Agree V c a)
    (Loc.forall (fun v (c : Cfg K d) => (c.1 v, c.2 v)) (fun v => (LocC.st α 0).pair v) V
      (fun v x => x.1 = a.1 v ∧ x.2 = a.2 v))
    (fun δ hδ c => forall_congr' fun v => forall_congr' fun hv => by
      have h1 : δ.1 v = 0 := (hδ v hv).1
      have h2 : δ.2 v = 0 := (hδ v hv).2
      show (c.1 v + δ.1 v = _ ∧ c.2 v + δ.2 v = _) ↔ _
      rw [h1, h2, show c.1 v + 0 = c.1 v by grind, show c.2 v + 0 = c.2 v by grind])
  have k2 := key hQ (fun _ => True) (Loc.const _) (fun _ _ _ => Iff.rfl)
  simp only [st_st] at k1 k2
  rw [hP.one] at k2
  have k3 : P (fun c => Agree V (st α c (j+m)) b) = P (fun c => True ∧ Agree V (st α c (j+m)) b) :=
    P_congr P (fun c => ⟨fun h => ⟨trivial, h⟩, fun h => h.2⟩)
  rw [k1, k3, k2]
  generalize (1 / (els.length : Rat)) ^ V.length = x
  generalize P (fun c => Agree V (st α c j) a) = z
  clear k1 k2 k3 key hQ hP
  grind

/-! ## 9. Convexity: from conv V to separating functionals -/

/-- x is the average of a finite list of points of V, repetitions allowed. For a lattice point x and a finite V
this is membership in the real convex hull conv V (rational weights suffice; common denominator). -/
def InHull (V : List (Site d)) (x : Site d) : Prop :=
  ∃ w : List (Site d), w ≠ [] ∧ (∀ v ∈ w, v ∈ V) ∧ ∀ j, (w.length : Int) * x j = (w.map (fun v => v j)).sum
/-- V = Z^d ∩ conv V -/
def LatConv (V : List (Site d)) : Prop := ∀ x, InHull V x → x ∈ V

/-- sums of nonempty finite lists of elements of L -/
inductive Cone {d : Nat} (L : List (Site d)) : Site d → Prop
  | mem {v} : v ∈ L → Cone L v
  | add {x y} : Cone L x → Cone L y → Cone L (fun j => x j + y j)

theorem Cone.smul {d : Nat} {L : List (Site d)} {x : Site d} (h : Cone L x) : ∀ n : Nat, Cone L (fun j => ((n:Int)+1) * x j)
  | 0 => by
    have : (fun j => ((0:Nat):Int) * x j + x j) = x := by funext j; simp
    have e : (fun j => (((0:Nat):Int)+1) * x j) = x := by funext j; simp
    rw [e]; exact h
  | n+1 => by
    have : (fun j => (((n+1:Nat):Int)+1) * x j) = fun j => ((n:Int)+1) * x j + x j := by
      funext j; push_cast; grind
    rw [this]; exact Cone.add (Cone.smul h n) h
theorem Cone.smul' {d : Nat} {L : List (Site d)} {x : Site d} (h : Cone L x) (t : Int) (ht : 0 < t) :
    Cone L (fun j => t * x j) := by
  have := h.smul (t-1).toNat
  rwa [show (((t-1).toNat : Int) + 1) = t by omega] at this

theorem best {A : Type} (t w : A → Int) : ∀ L : List A, (∃ a ∈ L, 0 < t a) →
    ∃ m ∈ L, 0 < t m ∧ ∀ a ∈ L, 0 < t a → w m * t a ≤ t m * w a
  | [], h => by obtain ⟨a, ha, _⟩ := h; exact absurd ha (List.not_mem_nil)
  | a :: L, h => by
    by_cases hL : ∃ b ∈ L, 0 < t b
    · obtain ⟨m, hm, hm0, hb⟩ := best t w L hL
      by_cases hc : 0 < t a ∧ t m * w a < w m * t a
      · refine ⟨a, List.mem_cons_self, hc.1, fun b hb' hb0 => ?_⟩
        rcases List.mem_cons.mp hb' with rfl | hb'
        · rw [Int.mul_comm]; exact Int.le_refl _
        · have h1 := Int.mul_le_mul_of_nonneg_right (hb b hb' hb0) (Int.le_of_lt hc.1)
          have h2 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hc.2) (Int.le_of_lt hb0)
          apply Int.le_of_mul_le_mul_left _ hm0
          have e1 : t m * (w a * t b) = t m * w a * t b := by grind
          have e2 : w m * t a * t b = w m * t b * t a := by grind
          have e3 : t m * (t a * w b) = t m * w b * t a := by grind
          omega
      · refine ⟨m, List.mem_cons_of_mem _ hm, hm0, fun b hb' hb0 => ?_⟩
        rcases List.mem_cons.mp hb' with rfl | hb'
        · apply Int.not_lt.mp; intro h; exact hc ⟨hb0, h⟩
        · exact hb b hb' hb0
    · have h0 : ∀ b ∈ a :: L, 0 < t b → b = a := by
        intro b hb hb0
        rcases List.mem_cons.mp hb with rfl | hb
        · rfl
        · exact absurd ⟨b, hb, hb0⟩ hL
      obtain ⟨b, hb, hb0⟩ := h
      have := h0 b hb hb0; subst this
      refine ⟨b, hb, hb0, fun c hc hc0 => ?_⟩
      rw [h0 c hc hc0, Int.mul_comm]; exact Int.le_refl _

theorem line {A : Type} (t w : A → Int) (L : List A) (hz : ∀ a ∈ L, t a = 0 → 0 < w a)
    (hp : ∀ a ∈ L, ∀ b ∈ L, 0 < t a → t b < 0 → 0 < t a * w b - t b * w a) :
    ∃ l N : Int, 0 < N ∧ ∀ a ∈ L, 0 < l * t a + N * w a := by
  by_cases hpos : ∃ a ∈ L, 0 < t a
  · obtain ⟨m, hm, hm0, hb⟩ := best t w L hpos
    obtain ⟨M, hM0, hM⟩ := big t L
    refine ⟨M * (-w m) + 1, M * t m, Int.mul_pos hM0 hm0, fun x hx => ?_⟩
    have e : (M * (-w m) + 1) * t x + M * t m * w x = M * (t m * w x - w m * t x) + t x := by grind
    rw [e]
    have hMx := hM x hx
    rcases Int.lt_trichotomy (t x) 0 with h | h | h
    · have h1 := hp m hm x hx hm0 h
      have h2 : M * 1 ≤ M * (t m * w x - w m * t x) :=
        Int.mul_le_mul_of_nonneg_left (by rw [Int.mul_comm (w m)]; omega) (by omega)
      omega
    · have h1 := Int.mul_pos hm0 (hz x hx h)
      have h2 := Int.mul_pos hM0 h1
      rw [h, Int.mul_zero, Int.sub_zero]; omega
    · have h1 := hb x hx h
      have h2 : 0 ≤ M * (t m * w x - w m * t x) := Int.mul_nonneg (by omega) (by omega)
      omega
  · obtain ⟨M, hM0, hM⟩ := big w L
    refine ⟨-M, 1, by omega, fun x hx => ?_⟩
    have hMx := hM x hx
    have h1 : ¬ 0 < t x := fun h => hpos ⟨x, hx, h⟩
    by_cases h : t x = 0
    · have := hz x hx h; rw [h]; omega
    · have h2 : M * 1 ≤ M * (- t x) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      rw [Int.mul_neg] at h2; rw [Int.neg_mul]; omega

def consZ {d : Nat} (t : Int) (y : Site d) : Site (d+1) := fun j => Fin.cases (motive := fun _ => Int) t y j

/-- Gordan's alternative for finite lists of integer vectors, by elimination of one coordinate -/
theorem gordan : ∀ (d : Nat) (L : List (Site d)), Cone L (fun _ => 0) ∨ ∃ u : Site d, ∀ v ∈ L, 0 < dot u v
  | 0, L => by
    cases L with
    | nil => exact Or.inr ⟨fun _ => 0, fun v hv => absurd hv (List.not_mem_nil)⟩
    | cons v L =>
      refine Or.inl ?_
      have : (fun _ => 0) = v := by funext j; exact j.elim0
      rw [this]; exact Cone.mem List.mem_cons_self
  | d+1, L => by
    let L1 : List (Site d) := (L.filter (fun a => decide (a 0 = 0))).map (fun a j => a j.succ)
    let L2 : List (Site d) := L.flatMap (fun a => (L.filter (fun b => decide (0 < a 0 ∧ b 0 < 0))).map
      (fun b j => a 0 * b j.succ + (-b 0) * a j.succ))
    rcases gordan d (L1 ++ L2) with h | ⟨u, hu⟩
    · left
      have key : ∀ y, Cone (L1 ++ L2) y → Cone L (consZ 0 y) := by
        intro y hy
        induction hy with
        | @mem v hv =>
          rcases List.mem_append.mp hv with hv | hv
          · obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hv
            have ha' := List.mem_filter.mp ha
            have h0 : a 0 = 0 := of_decide_eq_true ha'.2
            have : consZ 0 (fun j => a j.succ) = a := by
              funext j; cases j using Fin.cases with
              | zero => exact h0.symm
              | succ j => rfl
            rw [this]; exact Cone.mem ha'.1
          · obtain ⟨a, ha, hv⟩ := List.mem_flatMap.mp hv
            obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
            have hb' := List.mem_filter.mp hb
            obtain ⟨h1, h2⟩ := _root_.of_decide_eq_true hb'.2
            have : consZ 0 (fun j => a 0 * b j.succ + (-b 0) * a j.succ)
                = fun j => a 0 * b j + (-b 0) * a j := by
              funext j; cases j using Fin.cases with
              | zero => show (0:Int) = _; grind
              | succ j => rfl
            rw [this]
            exact Cone.add ((Cone.mem hb'.1).smul' _ h1) ((Cone.mem ha).smul' _ (by omega))
        | @add x y _ _ ihx ihy =>
          have : consZ 0 (fun j => x j + y j) = fun j => consZ 0 x j + consZ 0 y j := by
            funext j; cases j using Fin.cases with
            | zero => rfl
            | succ j => rfl
          rw [this]; exact Cone.add ihx ihy
      have := key _ h
      have e : consZ (d := d) 0 (fun _ => 0) = fun _ => 0 := by
        funext j; cases j using Fin.cases with
        | zero => rfl
        | succ j => rfl
      rwa [e] at this
    · right
      obtain ⟨l, N, hN, hl⟩ := line (fun a : Site (d+1) => a 0) (fun a => dot u (fun j => a j.succ)) L
        (fun a ha h0 => hu _ (List.mem_append_left _ (List.mem_map.mpr
          ⟨a, List.mem_filter.mpr ⟨ha, decide_eq_true h0⟩, rfl⟩)))
        (fun a ha b hb h1 h2 => by
          have := hu _ (List.mem_append_right L1 (List.mem_flatMap.mpr ⟨a, ha, List.mem_map.mpr
            ⟨b, List.mem_filter.mpr ⟨hb, decide_eq_true ⟨h1, h2⟩⟩, rfl⟩⟩))
          have e : dot u (fun j => a 0 * b j.succ + (-b 0) * a j.succ)
              = a 0 * dot u (fun j => b j.succ) + (-b 0) * dot u (fun j => a j.succ) := by
            unfold dot; rw [← sumZ_lin]; congr 1; funext j; grind
          rw [e, Int.neg_mul] at this; omega)
      refine ⟨consZ l (fun j => N * u j), fun v hv => ?_⟩
      have := hl v hv
      have e : dot (consZ l (fun j => N * u j)) v = l * v 0 + N * dot u (fun j => v j.succ) := by
        show l * v 0 + sumZ d (fun j => N * u j * v j.succ) = _
        have := sumZ_lin N 0 d (fun j => u j * v j.succ) (fun _ => 0)
        rw [show (fun j => N * u j * v j.succ) = fun j => N * (u j * v j.succ) + 0 * 0 by funext j; grind, this, Int.zero_mul, Int.add_zero]; rfl
      rw [e]; exact this

theorem conv_sep {V : List (Site d)} (hV : LatConv V) : LatSep V := by
  intro x hx
  rcases gordan d (V.map (fun v j => x j - v j)) with h | ⟨u, hu⟩
  · exfalso; apply hx; apply hV
    have key : ∀ y, Cone (V.map (fun v j => x j - v j)) y → ∃ w : List (Site d), w ≠ [] ∧ (∀ v ∈ w, v ∈ V) ∧
        ∀ j, y j = (w.length : Int) * x j - (w.map (fun v => v j)).sum := by
      intro y hy
      induction hy with
      | @mem y hy =>
        obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hy
        exact ⟨[v], by simp, by simpa using hv, fun j => by simp⟩
      | @add y z _ _ ihy ihz =>
        obtain ⟨w, h1, h2, h3⟩ := ihy
        obtain ⟨w', h1', h2', h3'⟩ := ihz
        refine ⟨w ++ w', by simp [h1], fun v hv => (List.mem_append.mp hv).elim (h2 v) (h2' v), fun j => ?_⟩
        show y j + z j = _
        rw [h3, h3', List.length_append, List.map_append, List.sum_append, Int.natCast_add, Int.add_mul]; omega
    obtain ⟨w, h1, h2, h3⟩ := key _ h
    exact ⟨w, h1, h2, fun j => by have := h3 j; omega⟩
  · refine ⟨u, fun v hv => ?_⟩
    have := hu _ (List.mem_map.mpr ⟨v, hv, rfl⟩)
    have e : dot u (fun j => x j - v j) = 1 * dot u x + (-1) * dot u v := by
      unfold dot; rw [← sumZ_lin]; congr 1; funext j; grind
    omega

theorem dot_sum (u : Site d) : ∀ w : List (Site d), (w.map (dot u)).sum = dot u (fun j => (w.map (fun v => v j)).sum)
  | [] => by
    have := sumZ_lin 0 0 d (fun _ => 0) (fun _ => 0)
    simp only [Int.zero_mul, Int.add_zero] at this
    simp [dot, this]
  | v :: w => by
    rw [List.map_cons, List.sum_cons, dot_sum u w]
    have := sumZ_lin 1 1 d (fun j => u j * v j) (fun j => u j * (w.map (fun v => v j)).sum)
    simp only [Int.one_mul] at this
    unfold dot; rw [← this]; congr 1; funext j
    exact (Int.mul_add _ _ _).symm

/-- the two descriptions of lattice-convexity agree -/
theorem conv_iff_sep {V : List (Site d)} : LatConv V ↔ LatSep V := by
  refine ⟨conv_sep, fun hV x ⟨w, h1, h2, h3⟩ => Classical.byContradiction fun hx => ?_⟩
  obtain ⟨u, hu⟩ := hV x hx
  have h4 : (w.map (dot u)).sum = (w.length : Int) * dot u x := by
    rw [dot_sum, ← funext h3]
    have := sumZ_lin (w.length : Int) 0 d (fun j => u j * x j) (fun _ => 0)
    unfold dot; rw [show (fun j => u j * ((w.length : Int) * x j))
      = fun j => (w.length : Int) * (u j * x j) + 0 * 0 by funext j; grind, this]; simp
  have key : ∀ w : List (Site d), (∀ v ∈ w, dot u v < dot u x) →
      (w.map (dot u)).sum + w.length ≤ (w.length : Int) * dot u x := by
    intro w; induction w with
    | nil => intro _; simp
    | cons v w ih =>
      intro h
      have := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
      have := h v List.mem_cons_self
      rw [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add, Int.add_mul]; omega
  have := key w (fun v hv => hu v (h2 v hv))
  have := List.length_pos_iff.mpr h1
  omega

/-! ## 10. A uniform law exists on the cylinder events of the infinite lattice -/
section Exists
variable {X : Type}

def sumL : List K → (K → Rat) → Rat
  | [], _ => 0
  | a :: l, g => g a + sumL l g
theorem sumL_add (l : List K) (g h : K → Rat) : sumL l (fun a => g a + h a) = sumL l g + sumL l h := by
  induction l with
  | nil => show (0:Rat) = 0 + 0; grind
  | cons a l ih => show g a + h a + sumL l _ = (g a + sumL l g) + (h a + sumL l h); rw [ih]; grind
theorem sumL_mul (l : List K) (q : Rat) (g : K → Rat) : sumL l (fun a => q * g a) = q * sumL l g := by
  induction l with
  | nil => show (0:Rat) = q * 0; grind
  | cons a l ih => show q * g a + sumL l _ = q * (g a + sumL l g); rw [ih]; grind
theorem sumL_const (l : List K) (q : Rat) : sumL l (fun _ => q) = (l.length : Rat) * q := by
  induction l with
  | nil => show (0:Rat) = ((0:Nat) : Rat) * q; grind
  | cons a l ih => show q + sumL l _ = _; rw [ih, List.length_cons, Rat.natCast_add]; grind
theorem sumL_nonneg (l : List K) (g : K → Rat) (h : ∀ a, 0 ≤ g a) : 0 ≤ sumL l g := by
  induction l with
  | nil => exact Rat.le_refl
  | cons a l ih => show 0 ≤ g a + sumL l g; have := h a; grind
theorem sumL_comm (l m : List K) (g : K → K → Rat) :
    sumL l (fun a => sumL m (fun b => g a b)) = sumL m (fun b => sumL l (fun a => g a b)) := by
  induction l with
  | nil => show (0:Rat) = sumL m (fun _ => 0); rw [sumL_const]; grind
  | cons a l ih =>
    show sumL m (g a) + sumL l _ = sumL m (fun b => g a b + sumL l (fun a => g a b))
    rw [ih, sumL_add]
theorem sumL_perm {l m : List K} (h : l.Perm m) (g : K → Rat) : sumL l g = sumL m g := by
  induction h with
  | nil => rfl
  | cons x _ ih => show g x + _ = g x + _; rw [ih]
  | swap x y l => show g y + (g x + sumL l g) = g x + (g y + sumL l g); grind
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
theorem sumL_map (l : List K) (f : K → K) (g : K → Rat) : sumL (l.map f) g = sumL l (fun a => g (f a)) := by
  induction l with
  | nil => rfl
  | cons a l ih => show g (f a) + sumL (l.map f) g = _; rw [ih]; rfl
theorem sumL_shift (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els) (t : K) (g : K → Rat) :
    sumL els (fun a => g (a + t)) = sumL els g := by
  rw [← sumL_map els (fun a => a + t) g]
  apply sumL_perm
  refine (List.perm_ext_iff_of_nodup ?_ hnd).mpr (fun a => ⟨fun _ => hall a, fun _ => ?_⟩)
  · exact List.pairwise_map.mpr (hnd.imp (fun h e => h (by grind)))
  · exact List.mem_map.mpr ⟨a - t, hall _, by grind⟩

noncomputable def upd (ω : X → K) (x : X) (a : K) : X → K := fun z => if z = x then a else ω z
/-- average over the value of the cell x -/
noncomputable def avg (els : List K) (x : X) (f : (X → K) → Rat) (ω : X → K) : Rat :=
  1 / (els.length : Rat) * sumL els (fun a => f (upd ω x a))
noncomputable def avgL (els : List K) : List X → ((X → K) → Rat) → (X → K) → Rat
  | [], f => f
  | x :: l, f => avg els x (avgL els l f)
/-- f reads only cells in S -/
def Dep (S : X → Prop) (f : (X → K) → Rat) : Prop := ∀ ω ω', (∀ x, S x → ω x = ω' x) → f ω = f ω'

theorem avg_dep (els : List K) (x : X) {S : X → Prop} {f : (X → K) → Rat} (h : Dep S f) :
    Dep (fun z => S z ∧ z ≠ x) (avg els x f) := by
  intro ω ω' hω; unfold avg; congr 2; funext a; apply h; intro z hz
  unfold upd; by_cases hx : z = x
  · rw [if_pos hx, if_pos hx]
  · rw [if_neg hx, if_neg hx]; exact hω z ⟨hz, hx⟩
theorem avgL_dep (els : List K) : ∀ (l : List X) {S : X → Prop} {f : (X → K) → Rat}, Dep S f →
    Dep (fun z => S z ∧ z ∉ l) (avgL els l f)
  | [], _, _, h => fun ω ω' hω => h ω ω' (fun x hx => hω x ⟨hx, List.not_mem_nil⟩)
  | x :: l, _, _, h => fun ω ω' hω => avg_dep els x (avgL_dep els l h) ω ω' (fun z hz =>
      hω z ⟨hz.1.1, fun hm => (List.mem_cons.mp hm).elim hz.2 hz.1.2⟩)
theorem avgL_const (els : List K) (l : List X) {f : (X → K) → Rat} (h : Dep (fun z => z ∈ l) f) :
    Dep (fun _ => False) (avgL els l f) := fun ω ω' _ =>
  avgL_dep els l h ω ω' (fun _ hz => absurd hz.1 hz.2)
theorem avg_id (els : List K) (h0 : (els.length : Rat) ≠ 0) (x : X) {f : (X → K) → Rat}
    (h : Dep (fun _ => False) f) : avg els x f = f := by
  funext ω; unfold avg
  have : (fun a => f (upd ω x a)) = fun _ => f ω := by funext a; exact h _ _ (fun _ h => h.elim)
  rw [this, sumL_const]; grind
theorem avgL_id (els : List K) (h0 : (els.length : Rat) ≠ 0) : ∀ (l : List X) {f : (X → K) → Rat},
    Dep (fun _ => False) f → avgL els l f = f
  | [], _, _ => rfl
  | x :: l, f, h => by show avg els x (avgL els l f) = f; rw [avgL_id els h0 l h, avg_id els h0 x h]
theorem avg_comm (els : List K) (x y : X) (f : (X → K) → Rat) :
    avg els x (avg els y f) = avg els y (avg els x f) := by
  by_cases hxy : x = y
  · rw [hxy]
  · funext ω; unfold avg
    rw [sumL_mul, sumL_mul, sumL_comm]
    have : ∀ a b, upd (upd ω x a) y b = upd (upd ω y b) x a := by
      intro a b; funext z; unfold upd
      by_cases h1 : z = y
      · have : z ≠ x := by rw [h1]; exact Ne.symm hxy
        rw [if_pos h1, if_neg this, if_pos h1]
      · rw [if_neg h1, if_neg h1]
    simp only [this]
theorem avgL_avg (els : List K) (x : X) (f : (X → K) → Rat) : ∀ l : List X,
    avgL els l (avg els x f) = avg els x (avgL els l f)
  | [] => rfl
  | y :: l => by show avg els y (avgL els l _) = _; rw [avgL_avg els x f l, avg_comm]; rfl
theorem avgL_comm (els : List K) (f : (X → K) → Rat) (m : List X) : ∀ l : List X,
    avgL els l (avgL els m f) = avgL els m (avgL els l f)
  | [] => rfl
  | y :: l => by
    show avg els y (avgL els l (avgL els m f)) = avgL els m (avg els y (avgL els l f))
    rw [avgL_comm els f m l, avgL_avg]
/-- the average does not depend on the finite list of cells used -/
theorem avgL_indep (els : List K) (h0 : (els.length : Rat) ≠ 0) {f : (X → K) → Rat} {l m : List X}
    (hl : Dep (fun z => z ∈ l) f) (hm : Dep (fun z => z ∈ m) f) : avgL els l f = avgL els m f := by
  rw [← avgL_id els h0 m (avgL_const els l hl), avgL_comm, avgL_id els h0 l (avgL_const els m hm)]
theorem avgL_add (els : List K) (f g : (X → K) → Rat) : ∀ l : List X,
    avgL els l (fun ω => f ω + g ω) = fun ω => avgL els l f ω + avgL els l g ω
  | [] => rfl
  | x :: l => by
    show avg els x (avgL els l _) = _
    rw [avgL_add els f g l]; funext ω
    show 1 / _ * sumL els (fun a => _ + _) = 1 / _ * _ + 1 / _ * _
    rw [sumL_add]; grind
theorem avgL_nonneg (els : List K) (hp : 0 ≤ 1 / (els.length : Rat)) {f : (X → K) → Rat} (h : ∀ ω, 0 ≤ f ω) :
    ∀ (l : List X) ω, 0 ≤ avgL els l f ω
  | [], ω => h ω
  | x :: l, ω => Rat.mul_nonneg hp (sumL_nonneg _ _ (fun a => avgL_nonneg els hp h l _))
theorem avgL_shift (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els) (δ : X → K) (f : (X → K) → Rat) :
    ∀ (l : List X) ω, avgL els l (fun ω => f (fun x => ω x + δ x)) ω = avgL els l f (fun x => ω x + δ x)
  | [], _ => rfl
  | x :: l, ω => by
    show 1 / _ * sumL els (fun a => avgL els l _ (upd ω x a)) = 1 / _ * sumL els (fun a => avgL els l f (upd _ x a))
    congr 1
    rw [← sumL_shift els hnd hall (δ x) (fun a => avgL els l f (upd (fun x => ω x + δ x) x a))]
    congr 1; funext a
    rw [avgL_shift els hnd hall δ f l]; congr 1; funext z
    unfold upd; by_cases hz : z = x
    · rw [if_pos hz, if_pos hz, hz]
    · rw [if_neg hz, if_neg hz]
end Exists

/-- read a configuration off a labelling of the cells (slice, place) -/
def ofΩ (ω : Bool × Site d → K) : Cfg K d := (fun v => ω (true, v), fun v => ω (false, v))
noncomputable def ind (A : Cfg K d → Prop) (ω : Bool × Site d → K) : Rat := if A (ofΩ ω) then 1 else 0
/-- the uniform product law: the average of the indicator over the finitely many cells the event reads -/
noncomputable def unif (els : List K) (A : Cfg K d → Prop) : Rat :=
  if h : ∃ l : List (Bool × Site d), Dep (fun z => z ∈ l) (ind A)
  then avgL els (Classical.choose h) (ind A) (fun _ => 0) else 0

/-- **Theorem 0 (existence).** For every finite value ring the uniform product law on the cylinder events of the
infinite lattice Z^d satisfies `UniformLaw`. -/
theorem unif_law (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els) :
    UniformLaw (unif els : (Cfg K d → Prop) → Rat) := by
  have hlen : 0 < els.length := List.length_pos_of_mem (hall 0)
  have h0 : (els.length : Rat) ≠ 0 := by
    have : els.length ≠ 0 := by omega
    exact_mod_cast this
  have hp : 0 ≤ 1 / (els.length : Rat) := by
    have : (0:Rat) < els.length := by exact_mod_cast hlen
    rw [Rat.div_def, Rat.one_mul]; exact Rat.le_of_lt (Rat.inv_pos.mpr this)
  have hdep : ∀ A : Cfg K d → Prop, Loc A → ∃ l : List (Bool × Site d), Dep (fun z => z ∈ l) (ind A) := by
    intro A ⟨L, hL⟩
    refine ⟨L.flatMap (fun v => [(true, v), (false, v)]), fun ω ω' h => ?_⟩
    have := hL (ofΩ ω) (ofΩ ω') (fun v hv =>
      ⟨h (true, v) (List.mem_flatMap.mpr ⟨v, hv, by simp⟩), h (false, v) (List.mem_flatMap.mpr ⟨v, hv, by simp⟩)⟩)
    unfold ind; rw [this]
  have hval : ∀ (A : Cfg K d → Prop) l, Dep (fun z => z ∈ l) (ind A) → unif els A = avgL els l (ind A) (fun _ => 0) := by
    intro A l hl
    have h : ∃ l : List (Bool × Site d), Dep (fun z => z ∈ l) (ind A) := ⟨l, hl⟩
    unfold unif; rw [dif_pos h, avgL_indep els h0 (Classical.choose_spec h) hl]
  have hmono : ∀ {S T : Bool × Site d → Prop} {f : (Bool × Site d → K) → Rat}, (∀ z, S z → T z) → Dep S f → Dep T f :=
    fun hST h ω ω' hω => h ω ω' (fun z hz => hω z (hST z hz))
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hval (fun _ => True) [] (fun _ _ _ => by unfold ind; rw [if_pos trivial])]
    show ind _ _ = 1; unfold ind; rw [if_pos trivial]
  · intro A hA
    obtain ⟨l, hl⟩ := hdep A hA
    rw [hval A l hl]
    exact avgL_nonneg els hp (fun ω => by unfold ind; split <;> decide) l _
  · intro A B hA hB hAB
    obtain ⟨l, hl⟩ := hdep A hA
    obtain ⟨m, hm⟩ := hdep B hB
    have hl' := hmono (T := fun z => z ∈ l ++ m) (fun z hz => List.mem_append_left _ hz) hl
    have hm' := hmono (T := fun z => z ∈ l ++ m) (fun z hz => List.mem_append_right _ hz) hm
    have e : ind (fun c => A c ∨ B c) = fun ω => ind A ω + ind B ω := by
      funext ω; unfold ind
      by_cases h1 : A (ofΩ ω)
      · have h2 : ¬ B (ofΩ ω) := fun h => hAB _ ⟨h1, h⟩
        rw [if_pos (Or.inl h1), if_pos h1, if_neg h2]; grind
      · by_cases h2 : B (ofΩ ω)
        · rw [if_pos (Or.inr h2), if_neg h1, if_pos h2]; grind
        · rw [if_neg (fun h => h.elim h1 h2), if_neg h1, if_neg h2]; grind
    have hd : Dep (fun z => z ∈ l ++ m) (ind (fun c => A c ∨ B c)) := by
      rw [e]; intro ω ω' h; show _ + _ = _ + _; rw [hl' ω ω' h, hm' ω ω' h]
    rw [hval _ _ hd, hval _ _ hl', hval _ _ hm', e, avgL_add]
  · intro A δ hA
    obtain ⟨l, hl⟩ := hdep A hA
    let δ' : Bool × Site d → K := fun z => if z.1 = true then δ.1 z.2 else δ.2 z.2
    have hof : ∀ ω, ofΩ (fun z => ω z + δ' z) = add (ofΩ ω) δ := by
      intro ω; unfold ofΩ add
      simp only [δ', if_true]
      congr 1
    have e : ind (fun c => A (add c δ)) = fun ω => ind A (fun z => ω z + δ' z) := by
      funext ω; unfold ind; rw [hof]
    have hd : Dep (fun z => z ∈ l) (ind (fun c => A (add c δ))) := by
      rw [e]; intro ω ω' h; exact hl _ _ (fun z hz => by rw [h z hz])
    rw [hval _ _ hd, hval _ _ hl, e, avgL_shift els hnd hall]
    exact avgL_const els l hl _ _ (fun _ h => h.elim)

/-- Every `UniformLaw` gives every pattern on finitely many cells of both slices its product weight: under P all
values of the two initial slices are uniform and independent. So the law is unique on such patterns. -/
theorem law_of_cells (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els)
    {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) (L : List (Site d)) (hL : L.Nodup) (a : Cfg K d) :
    P (fun c => Agree L c a) = (1 / (els.length : Rat)) ^ L.length * (1 / (els.length : Rat)) ^ L.length := by
  have l1 : ∀ v, Loc (fun c : Cfg K d => c.1 v) := fun v => (LocC.st (0:K) 0 v).1
  have l2 : ∀ v, Loc (fun c : Cfg K d => c.2 v) := fun v => (LocC.st (0:K) 0 v).2
  have s1 := uniform_coords hP els hnd hall (fun v c => c.1 v) l1 (fun v => a.1 v) L (fun _ => True) hL
    (Loc.const _) (fun p _ x => ⟨(fun v => if v = p then x else 0, fun _ => 0), fun _ => Iff.rfl, fun _ _ _ => rfl⟩)
  have s2 := uniform_coords hP els hnd hall (fun v c => c.2 v) l2 (fun v => a.2 v) L
    (fun c => True ∧ ∀ v ∈ L, c.1 v = a.1 v) hL
    (Loc.map2 And (Loc.const _) (Loc.forall (fun v c => c.1 v) l1 L (fun v x => x = a.1 v)))
    (fun p _ x => ⟨(fun _ => 0, fun v => if v = p then x else 0), fun c => by
      have : ∀ v, c.1 v + 0 = c.1 v := fun v => by grind
      simp only [add, this], fun _ _ _ => rfl⟩)
  rw [s1, hP.one, Rat.mul_one] at s2
  rw [← s2]; apply P_congr; intro c
  exact ⟨fun H => ⟨⟨trivial, fun v hv => (H v hv).1⟩, fun v hv => (H v hv).2⟩,
    fun H v hv => ⟨H.1.2 v hv, H.2 v hv⟩⟩

/-! ## 11. Readings of the content of V -/

theorem split_sum {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) {E : Cfg K d → Prop} (hE : Loc E)
    {f : Cfg K d → K} (hf : Loc f) : ∀ l : List K, l.Nodup →
    P (fun c => E c ∧ f c ∈ l) = sumL l (fun a => P (fun c => E c ∧ f c = a))
  | [], _ => hP.empty (fun c h => absurd h.2 (List.not_mem_nil))
  | a :: l, hn => by
    have hn' := List.nodup_cons.mp hn
    have := hP.add (fun c => E c ∧ f c = a) (fun c => E c ∧ f c ∈ l)
      (Loc.map2 (fun e x => e ∧ x = a) hE hf) (Loc.map2 (fun e x => e ∧ x ∈ l) hE hf)
      (fun c hc => hn'.1 (hc.1.2 ▸ hc.2.2))
    rw [split_sum hP hE hf l hn'.2] at this
    rw [P_congr P (B := fun c => (E c ∧ f c = a) ∨ (E c ∧ f c ∈ l))
      (fun c => by rw [List.mem_cons]; exact and_or_left), this]; rfl

/-- if the full next content has the same conditional law given H1 as given H2, so has every reading of it -/
theorem reading {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {H1 H2 : Cfg K d → Prop} (h1 : Loc H1) (h2 : Loc H2)
    {N1 N2 : Cfg K d → Cfg K d} (n1 : LocC N1) (n2 : LocC N2) (V : List (Site d)) (Q : Cfg K d → Prop)
    (hQ : ∀ a b, Agree V a b → (Q a ↔ Q b))
    (hy : ∀ y, P (fun c => H1 c ∧ Agree V (N1 c) y) * P H2 = P H1 * P (fun c => H2 c ∧ Agree V (N2 c) y)) :
    ∀ (l S : List (Site d)) (y : Cfg K d), (∀ v ∈ V, v ∈ S ∨ v ∈ l) → (∀ v ∈ S, v ∈ V) → (∀ v ∈ l, v ∈ V) →
      P (fun c => (H1 c ∧ Agree S (N1 c) y) ∧ Q (N1 c)) * P H2
        = P H1 * P (fun c => (H2 c ∧ Agree S (N2 c) y) ∧ Q (N2 c))
  | [], S, y, hV, hS, _ => by
    have ha : ∀ n, Agree S n y ↔ Agree V n y := fun n =>
      ⟨fun H v hv => H v ((hV v hv).elim id (fun h => absurd h (List.not_mem_nil))), fun H v hv => H v (hS v hv)⟩
    by_cases hq : Q y
    · have e : ∀ (H : Cfg K d → Prop) (N : Cfg K d → Cfg K d) c,
          ((H c ∧ Agree S (N c) y) ∧ Q (N c)) ↔ (H c ∧ Agree V (N c) y) := fun H N c =>
        ⟨fun h => ⟨h.1.1, (ha _).mp h.1.2⟩, fun h => ⟨⟨h.1, (ha _).mpr h.2⟩, (hQ _ _ h.2).mpr hq⟩⟩
      rw [P_congr P (e H1 N1), P_congr P (e H2 N2)]; exact hy y
    · have e : ∀ (H : Cfg K d → Prop) (N : Cfg K d → Cfg K d) c,
          ¬ ((H c ∧ Agree S (N c) y) ∧ Q (N c)) := fun H N c h => hq ((hQ _ _ ((ha _).mp h.1.2)).mp h.2)
      rw [hP.empty (e H1 N1), hP.empty (e H2 N2)]; grind
  | v :: l, S, y, hV, hS, hl => by
    have hl' : ∀ w ∈ l, w ∈ V := fun w hw => hl w (List.mem_cons_of_mem _ hw)
    by_cases hvS : v ∈ S
    · refine reading hP els hnd hall h1 h2 n1 n2 V Q hQ hy l S y (fun w hw => ?_) hS hl'
      rcases hV w hw with h | h
      · exact Or.inl h
      · rcases List.mem_cons.mp h with rfl | h
        · exact Or.inl hvS
        · exact Or.inr h
    · let y' : K → K → Cfg K d := fun a b => (fun z => if z = v then a else y.1 z, fun z => if z = v then b else y.2 z)
      have ih := fun a b => reading hP els hnd hall h1 h2 n1 n2 V Q hQ hy l (v :: S) (y' a b) (fun w hw => by
          rcases hV w hw with h | h
          · exact Or.inl (List.mem_cons_of_mem _ h)
          · rcases List.mem_cons.mp h with rfl | h
            · exact Or.inl List.mem_cons_self
            · exact Or.inr h)
        (fun w hw => (List.mem_cons.mp hw).elim (fun e => e ▸ hl v List.mem_cons_self) (hS w)) hl'
      have key : ∀ {H : Cfg K d → Prop} {N : Cfg K d → Cfg K d}, Loc H → LocC N →
          P (fun c => (H c ∧ Agree S (N c) y) ∧ Q (N c)) = sumL els (fun a => sumL els (fun b =>
            P (fun c => (H c ∧ Agree (v :: S) (N c) (y' a b)) ∧ Q (N c)))) := by
        intro H N hH hN
        have hE : Loc (fun c => (H c ∧ Agree S (N c) y) ∧ Q (N c)) :=
          Loc.map2 And (Loc.map2 And hH (Loc.forall (fun v c => ((N c).1 v, (N c).2 v)) (fun v => hN.pair v) S
            (fun v x => x.1 = y.1 v ∧ x.2 = y.2 v)))
            (Loc.pull (A := Q) ⟨V, fun a b h => propext (hQ a b h)⟩ hN)
        have s1 := split_sum hP hE (hN v).1 els hnd
        rw [P_congr P (B := fun c => (H c ∧ Agree S (N c) y) ∧ Q (N c))
          (fun c => ⟨fun h => h.1, fun h => ⟨h, hall _⟩⟩)] at s1
        rw [s1]; congr 1; funext a
        have s2 := split_sum hP (E := fun c => ((H c ∧ Agree S (N c) y) ∧ Q (N c)) ∧ (N c).1 v = a)
          (Loc.map2 (fun e x => e ∧ x = a) hE (hN v).1) (hN v).2 els hnd
        rw [P_congr P (B := fun c => ((H c ∧ Agree S (N c) y) ∧ Q (N c)) ∧ (N c).1 v = a)
          (fun c => ⟨fun h => h.1, fun h => ⟨h, hall _⟩⟩)] at s2
        rw [s2]; congr 1; funext b
        apply P_congr; intro c
        have hA : Agree (v :: S) (N c) (y' a b) ↔ (Agree S (N c) y ∧ (N c).1 v = a ∧ (N c).2 v = b) := by
          constructor
          · intro h
            refine ⟨fun w hw => ?_, ?_⟩
            · have hne : w ≠ v := fun e => hvS (e ▸ hw)
              have := h w (List.mem_cons_of_mem _ hw)
              simpa only [y', if_neg hne] using this
            · have := h v List.mem_cons_self
              simpa only [y', if_true] using this
          · rintro ⟨h, e1, e2⟩ w hw
            rcases List.mem_cons.mp hw with rfl | hw
            · simp only [y', if_true]; exact ⟨e1, e2⟩
            · have hne : w ≠ v := fun e => hvS (e ▸ hw)
              simp only [y', if_neg hne]; exact h w hw
        rw [hA]
        exact ⟨fun ⟨⟨⟨⟨x1, x2⟩, x3⟩, x4⟩, x5⟩ => ⟨⟨x1, x2, x4, x5⟩, x3⟩,
          fun ⟨⟨x1, x2, x4, x5⟩, x3⟩ => ⟨⟨⟨⟨x1, x2⟩, x3⟩, x4⟩, x5⟩⟩
      rw [key h1 n1, key h2 n2, Rat.mul_comm, ← sumL_mul, ← sumL_mul]
      congr 1; funext a
      rw [← sumL_mul, ← sumL_mul]
      congr 1; funext b
      rw [Rat.mul_comm]; exact ih a b

/-! ## 12. The theorem, with V = Z^d ∩ conv V -/

/-- **No return into a convex region: the law of the next content is a function of the present content**,
for every deterministic response inside V to the record. The history R is the full record of contents of V. -/
theorem no_return_kernel (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els)
    {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) (G : List (Cfg K d) → Cfg K d)
    (k : Nat) (R : List (Cfg K d)) (y : Cfg K d) :
    P (fun c => (ctl α V G c k).2 = R ∧ Agree V (ctl α V G c (k+1)).1 y)
      = kern α V els.length (now V G R) y * P (fun c => (ctl α V G c k).2 = R) :=
  record_kernel_sep α β hu els hnd hall hP V hVn (conv_sep hV) G k R y

/-- **No return into a convex region (Markov property), undisturbed rule.** `st α c j` on V is X_{j+1} -/
theorem no_return_markov (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els)
    {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) (k : Nat) (h : Nat → Cfg K d) (y : Cfg K d) :
    P (fun c => (∀ j, j ≤ k → Agree V (st α c j) (h j)) ∧ Agree V (st α c (k+1)) y)
        * P (fun c => Agree V (st α c k) (h k))
      = P (fun c => ∀ j, j ≤ k → Agree V (st α c j) (h j))
        * P (fun c => Agree V (st α c k) (h k) ∧ Agree V (st α c (k+1)) y) :=
  markov_sep α β hu els hnd hall hP V hVn (conv_sep hV) k h y

/-- **Independence.** V meets only layers of the list Λ along axis i0, |Λ| ≤ 2h: X_s and X_{s+m} are independent
for m ≥ 2h. With |Λ| = ℓ this covers every m ≥ 2ℓ, and already every m ≥ ℓ+1 (m ≥ ℓ for even ℓ). -/
theorem no_return_independent (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els)
    {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) (i0 : Fin d) (Λ : List Int) (hΛ : ∀ v ∈ V, v i0 ∈ Λ)
    (h j m : Nat) (hl : Λ.length ≤ 2 * h) (hm : 2 * h ≤ m) (a b : Cfg K d) :
    P (fun c => Agree V (st α c j) a ∧ Agree V (st α c (j+m)) b)
      = P (fun c => Agree V (st α c j) a) * P (fun c => Agree V (st α c (j+m)) b) :=
  independent_sep α β hu els hnd hall hP V hVn (conv_sep hV) i0 Λ hΛ h j m hl hm a b

/-- the manuscript's wording: distance at least 2ℓ -/
theorem no_return_independent_two_ell (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup)
    (hall : ∀ a : K, a ∈ els) {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) (i0 : Fin d) (Λ : List Int) (hΛ : ∀ v ∈ V, v i0 ∈ Λ)
    (j m : Nat) (hm : 2 * Λ.length ≤ m) (a b : Cfg K d) :
    P (fun c => Agree V (st α c j) a ∧ Agree V (st α c (j+m)) b)
      = P (fun c => Agree V (st α c j) a) * P (fun c => Agree V (st α c (j+m)) b) :=
  no_return_independent α β hu els hnd hall hP V hVn hV i0 Λ hΛ Λ.length j m (by omega) hm a b

/-- **Every reading of the next content, for two records with the same present content.** The two records may have
different lengths, and different responses G, G' may have been made. -/
theorem no_return_reading (α β : K) (hu : α * β = 1) (els : List K) (hnd : els.Nodup) (hall : ∀ a : K, a ∈ els)
    {P : (Cfg K d → Prop) → Rat} (hP : UniformLaw P)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) (G G' : List (Cfg K d) → Cfg K d)
    (k k' : Nat) (R R' : List (Cfg K d)) (hR : Agree V (now V G R) (now V G' R'))
    (Q : Cfg K d → Prop) (hQ : ∀ a b, Agree V a b → (Q a ↔ Q b)) :
    P (fun c => (ctl α V G c k).2 = R ∧ Q (ctl α V G c (k+1)).1) * P (fun c => (ctl α V G' c k').2 = R')
      = P (fun c => (ctl α V G c k).2 = R)
        * P (fun c => (ctl α V G' c k').2 = R' ∧ Q (ctl α V G' c (k'+1)).1) := by
  have := reading hP els hnd hall (H1 := fun c => (ctl α V G c k).2 = R) (H2 := fun c => (ctl α V G' c k').2 = R')
    ((ctl_loc α V G k).2.map (fun x => x = R)) ((ctl_loc α V G' k').2.map (fun x => x = R'))
    (ctl_loc α V G (k+1)).1 (ctl_loc α V G' (k'+1)).1 V Q hQ (fun y => by
      rw [no_return_kernel α β hu els hnd hall hP V hVn hV G k R y,
        no_return_kernel α β hu els hnd hall hP V hVn hV G' k' R' y, kern_congr α V els.length hR]
      grind) V [] (fun _ => 0, fun _ => 0) (fun v hv => Or.inr hv) (fun v hv => absurd hv (List.not_mem_nil)) (fun v hv => hv)
  have e : ∀ (H : Cfg K d → Prop) (N : Cfg K d → Cfg K d) c,
      ((H c ∧ Agree [] (N c) (fun _ => 0, fun _ => 0)) ∧ Q (N c)) ↔ (H c ∧ Q (N c)) := fun H N c =>
    ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, fun v hv => absurd hv (List.not_mem_nil)⟩, h.2⟩⟩
  rw [P_congr P (e _ _), P_congr P (e _ _)] at this
  exact this

/-- **The manuscript's setting, with no law left as a hypothesis.** Values in Z/q (`Fin q` with arithmetic mod q),
α a unit, every dimension d, V finite with V = Z^d ∩ conv V, P the uniform product law on cylinder events.
Pairs: `st α c k` on V is X_{k+1}. (i) Markov property; (ii) independence at distance ≥ 2ℓ. -/
theorem no_return_Zq (q : Nat) [NeZero q] (d : Nat) (α β : Fin q) (hu : α * β = 1)
    (V : List (Site d)) (hVn : V.Nodup) (hV : LatConv V) :
    (∀ (k : Nat) (h : Nat → Cfg (Fin q) d) (y : Cfg (Fin q) d),
      unif (List.finRange q) (fun c => (∀ j, j ≤ k → Agree V (st α c j) (h j)) ∧ Agree V (st α c (k+1)) y)
          * unif (List.finRange q) (fun c => Agree V (st α c k) (h k))
        = unif (List.finRange q) (fun c => ∀ j, j ≤ k → Agree V (st α c j) (h j))
          * unif (List.finRange q) (fun c => Agree V (st α c k) (h k) ∧ Agree V (st α c (k+1)) y)) ∧
    (∀ (i0 : Fin d) (Λ : List Int), (∀ v ∈ V, v i0 ∈ Λ) → ∀ (j m : Nat), 2 * Λ.length ≤ m →
      ∀ a b : Cfg (Fin q) d,
      unif (List.finRange q) (fun c => Agree V (st α c j) a ∧ Agree V (st α c (j+m)) b)
        = unif (List.finRange q) (fun c => Agree V (st α c j) a)
          * unif (List.finRange q) (fun c => Agree V (st α c (j+m)) b)) := by
  have hnd : (List.finRange q).Nodup := List.nodup_finRange q
  have hall : ∀ a : Fin q, a ∈ List.finRange q := List.mem_finRange
  have hP := unif_law (d := d) (List.finRange q) hnd hall
  exact ⟨fun k h y => no_return_markov α β hu _ hnd hall hP V hVn hV k h y,
    fun i0 Λ hΛ j m hm a b => no_return_independent_two_ell α β hu _ hnd hall hP V hVn hV i0 Λ hΛ j m hm a b⟩

end MemObs
#print axioms MemObs.boundary_shift
#print axioms MemObs.unif_law
#print axioms MemObs.law_of_cells
#print axioms MemObs.conv_sep
#print axioms MemObs.kern_congr
#print axioms MemObs.no_return_kernel
#print axioms MemObs.no_return_markov
#print axioms MemObs.no_return_independent
#print axioms MemObs.no_return_independent_two_ell
#print axioms MemObs.no_return_reading
#print axioms MemObs.conv_iff_sep
#print axioms MemObs.no_return_Zq
