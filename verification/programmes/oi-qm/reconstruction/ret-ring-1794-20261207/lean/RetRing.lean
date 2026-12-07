import RetCost

/-!
# RET-RING (#1794, #1147): the kernel cost of retention on the ring and the line

Kernel statements of `PLAN.md` (parent directory), section 4. The holder is both slots of one
site, the target both slots of another; the medium is everything else, the holder's own initial
state included. The cost of retention over a window `W` is `c*(W) = log (|Z| / α_W)` (RET-COST,
RC1); for an additive holder with injective target blocks `α_W = |K_W|` (`RetCost.lin_alphaW`).

The update is `cur' = a cur(k + e) + b cur(k − e) + c cur(k) − prev`, on sites forming an
additive group with a unit step `e` (`gstep`); the selected rule is `a = b = 1`, `c = 0`. Read as
statements about OI's substratum, the line and ring instances of the selected rule are
conditional on ledger items (viii), (x) and (xiii). No premise is adopted or changed here.
-/

namespace RetRing

open RetCost

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! ### The second-order step with general coefficients -/

section Step

variable {ι Q : Type*} [AddCommGroup ι] [CommRing Q] (e : ι)

/-- One step of `cur' = a cur(k + e) + b cur(k − e) + c cur(k) − prev`, slots `(prev, cur)`. -/
def gstep (a b c : Q) (x : ι → Q × Q) : ι → Q × Q :=
  fun k => ((x k).2, a * (x (k + e)).2 + b * (x (k - e)).2 + c * (x k).2 - (x k).1)

variable {e}

theorem gstep_add (a b c : Q) (x y : ι → Q × Q) :
    gstep e a b c (x + y) = gstep e a b c x + gstep e a b c y := by
  funext k
  simp only [gstep, Pi.add_apply, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk]
  congr 1; ring

theorem gstep_zero (a b c : Q) : gstep e a b c (0 : ι → Q × Q) = 0 := by
  funext k; simp [gstep]

theorem gstep_smul (a b c v : Q) (x : ι → Q × Q) :
    gstep e a b c (v • x) = v • gstep e a b c x := by
  funext k
  simp only [gstep, Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.smul_mk]
  congr 1; ring

theorem giter_add (a b c : Q) (t : ℕ) (x y : ι → Q × Q) :
    (gstep e a b c)^[t] (x + y) = (gstep e a b c)^[t] x + (gstep e a b c)^[t] y := by
  induction t generalizing x y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply, Function.iterate_succ_apply,
      Function.iterate_succ_apply, gstep_add, ih]

theorem giter_zero (a b c : Q) (t : ℕ) : (gstep e a b c)^[t] (0 : ι → Q × Q) = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, gstep_zero]

theorem giter_smul (a b c v : Q) (t : ℕ) (x : ι → Q × Q) :
    (gstep e a b c)^[t] (v • x) = v • (gstep e a b c)^[t] x := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', ih, gstep_smul, Function.iterate_succ_apply']

theorem giter_neg (a b c : Q) (t : ℕ) (x : ι → Q × Q) :
    (gstep e a b c)^[t] (-x) = -(gstep e a b c)^[t] x := by
  have := giter_add (e := e) a b c t x (-x)
  rw [add_neg_cancel, giter_zero] at this
  exact (neg_eq_of_add_eq_zero_right this.symm).symm

theorem giter_sub (a b c : Q) (t : ℕ) (x y : ι → Q × Q) :
    (gstep e a b c)^[t] (x - y) = (gstep e a b c)^[t] x - (gstep e a b c)^[t] y := by
  rw [sub_eq_add_neg, giter_add, giter_neg, ← sub_eq_add_neg]

/-- The previous slot after `t + 1` steps is the current slot after `t`. -/
theorem giter_prev (a b c : Q) (t : ℕ) (x : ι → Q × Q) (k : ι) :
    ((gstep e a b c)^[t + 1] x k).1 = ((gstep e a b c)^[t] x k).2 := by
  rw [Function.iterate_succ_apply']; rfl

/-- The current slot after `t + 1` steps. -/
theorem giter_cur (a b c : Q) (t : ℕ) (x : ι → Q × Q) (k : ι) :
    ((gstep e a b c)^[t + 1] x k).2 = a * ((gstep e a b c)^[t] x (k + e)).2 +
      b * ((gstep e a b c)^[t] x (k - e)).2 + c * ((gstep e a b c)^[t] x k).2 -
        ((gstep e a b c)^[t] x k).1 := by
  rw [Function.iterate_succ_apply']; rfl

variable [DecidableEq ι]

/-- A single current-slot value `v` at site `p`. -/
def spike (p : ι) (v : Q) : ι → Q × Q := fun j => if j = p then (0, v) else 0

/-- A single previous-slot value `v` at site `p`. -/
def pspike (p : ι) (v : Q) : ι → Q × Q := fun j => if j = p then (v, 0) else 0

/-- A previous-slot value becomes, one step later, the negated current-slot value. -/
theorem gstep_pspike (a b c : Q) (p : ι) (v : Q) :
    gstep e a b c (pspike p v) = spike p (-v) := by
  funext j
  by_cases hj : j = p
  · subst hj; simp only [gstep, pspike, spike, if_true]
    split_ifs <;> simp
  · simp only [gstep, pspike, spike, hj, if_false]
    split_ifs <;> simp

theorem spike_smul (p : ι) (v : Q) : spike p v = v • spike p (1 : Q) := by
  funext j; by_cases hj : j = p <;> simp [spike, hj]

/-- The target configuration of the pair `(prev, cur) = w` at site `p`. -/
theorem pair_eq (p : ι) (w : Q × Q) :
    (fun j => if j = p then w else 0) = pspike p w.1 + spike p w.2 := by
  funext j; by_cases hj : j = p <;> simp [spike, pspike, hj]

end Step

/-! ### The line: light cone, front coefficients, front ideal -/

section LineCone

variable {Q : Type*} [CommRing Q]

/-- Right cone: a configuration vanishing below site `m` is still zero at `k` after `t` steps
when `k + t < m`. -/
theorem cone_right (a b c : Q) (m : ℤ) (y : ℤ → Q × Q) (hy : ∀ j, j < m → y j = 0) :
    ∀ t : ℕ, ∀ k : ℤ, k + t < m → (gstep (1 : ℤ) a b c)^[t] y k = 0 := by
  intro t
  induction t with
  | zero => intro k hk; simpa using hy k (by simpa using hk)
  | succ t ih =>
    intro k hk
    rw [Function.iterate_succ_apply']
    have h0 := ih k (by push_cast at hk; omega)
    have h1 := ih (k + 1) (by push_cast at hk; omega)
    have h2 := ih (k - 1) (by push_cast at hk; omega)
    simp [gstep, h0, h1, h2]

/-- Left cone, the mirror statement. -/
theorem cone_left (a b c : Q) (m : ℤ) (y : ℤ → Q × Q) (hy : ∀ j, m < j → y j = 0) :
    ∀ t : ℕ, ∀ k : ℤ, m < k - t → (gstep (1 : ℤ) a b c)^[t] y k = 0 := by
  intro t
  induction t with
  | zero => intro k hk; simpa using hy k (by simpa using hk)
  | succ t ih =>
    intro k hk
    rw [Function.iterate_succ_apply']
    have h0 := ih k (by push_cast at hk; omega)
    have h1 := ih (k + 1) (by push_cast at hk; omega)
    have h2 := ih (k - 1) (by push_cast at hk; omega)
    simp [gstep, h0, h1, h2]

theorem spike_below (m : ℤ) (v : Q) : ∀ j, j < m → spike m v j = 0 := fun j hj => by
  simp [spike, show j ≠ m by omega]

theorem spike_above (m : ℤ) (v : Q) : ∀ j, m < j → spike m v j = 0 := fun j hj => by
  simp [spike, show j ≠ m by omega]

/-- Right front: a current-slot spike at `m` reaches `m − t` at time `t` with coefficient
`a ^ t`. -/
theorem edge_right (a b c : Q) (m : ℤ) (v : Q) (t : ℕ) :
    ((gstep (1 : ℤ) a b c)^[t] (spike m v) (m - t)).2 = a ^ t * v := by
  induction t with
  | zero => simp [spike]
  | succ t ih =>
    rw [giter_cur]
    have e1 : (m - ((t + 1 : ℕ) : ℤ)) + 1 = m - t := by push_cast; ring
    have h2 := cone_right a b c m (spike m v) (spike_below m v) t (m - ((t + 1 : ℕ) : ℤ) - 1)
      (by push_cast; omega)
    have h0 := cone_right a b c m (spike m v) (spike_below m v) t (m - ((t + 1 : ℕ) : ℤ))
      (by push_cast; omega)
    rw [e1, ih, h2, h0]
    simp [pow_succ]; ring

/-- Left front, the mirror statement, with coefficient `b ^ t`. -/
theorem edge_left (a b c : Q) (m : ℤ) (v : Q) (t : ℕ) :
    ((gstep (1 : ℤ) a b c)^[t] (spike m v) (m + t)).2 = b ^ t * v := by
  induction t with
  | zero => simp [spike]
  | succ t ih =>
    rw [giter_cur]
    have e1 : (m + ((t + 1 : ℕ) : ℤ)) - 1 = m + t := by push_cast; ring
    have h2 := cone_left a b c m (spike m v) (spike_above m v) t (m + ((t + 1 : ℕ) : ℤ) + 1)
      (by push_cast; omega)
    have h0 := cone_left a b c m (spike m v) (spike_above m v) t (m + ((t + 1 : ℕ) : ℤ))
      (by push_cast; omega)
    rw [e1, ih, h2, h0]
    simp [pow_succ]; ring

theorem pedge_right (a b c : Q) (m : ℤ) (v : Q) (t : ℕ) :
    ((gstep (1 : ℤ) a b c)^[t + 1] (pspike m v) (m - t)).2 = -(a ^ t * v) := by
  rw [Function.iterate_succ_apply, gstep_pspike, edge_right]; ring

theorem pedge_left (a b c : Q) (m : ℤ) (v : Q) (t : ℕ) :
    ((gstep (1 : ℤ) a b c)^[t + 1] (pspike m v) (m + t)).2 = -(b ^ t * v) := by
  rw [Function.iterate_succ_apply, gstep_pspike, edge_left]; ring

/-- Front ideal, right: if every site below `m` holds values in an ideal containing `a`, so does
every later configuration. -/
theorem ideal_right (a b c : Q) (I : Ideal Q) (ha : a ∈ I) (m : ℤ) :
    ∀ t : ℕ, ∀ y : ℤ → Q × Q, (∀ j, j < m → (y j).1 ∈ I ∧ (y j).2 ∈ I) →
      ∀ j, j < m → ((gstep (1 : ℤ) a b c)^[t] y j).1 ∈ I ∧ ((gstep (1 : ℤ) a b c)^[t] y j).2 ∈ I := by
  intro t
  induction t with
  | zero => intro y hy j hj; exact hy j hj
  | succ t ih =>
    intro y hy j hj
    rw [giter_prev, giter_cur]
    have h0 := ih y hy j hj
    have h2 := ih y hy (j - 1) (by omega)
    refine ⟨h0.2, I.sub_mem (I.add_mem (I.add_mem (I.mul_mem_right _ ha) (I.mul_mem_left _ h2.2))
      (I.mul_mem_left _ h0.2)) h0.1⟩

/-- Front ideal, left. -/
theorem ideal_left (a b c : Q) (I : Ideal Q) (hb : b ∈ I) (m : ℤ) :
    ∀ t : ℕ, ∀ y : ℤ → Q × Q, (∀ j, m < j → (y j).1 ∈ I ∧ (y j).2 ∈ I) →
      ∀ j, m < j → ((gstep (1 : ℤ) a b c)^[t] y j).1 ∈ I ∧ ((gstep (1 : ℤ) a b c)^[t] y j).2 ∈ I := by
  intro t
  induction t with
  | zero => intro y hy j hj; exact hy j hj
  | succ t ih =>
    intro y hy j hj
    rw [giter_prev, giter_cur]
    have h0 := ih y hy j hj
    have h1 := ih y hy (j + 1) (by omega)
    refine ⟨h0.2, I.sub_mem (I.add_mem (I.add_mem (I.mul_mem_left _ h1.2) (I.mul_mem_right _ hb))
      (I.mul_mem_left _ h0.2)) h0.1⟩

end LineCone

/-! ### RL1: the line, general rule, on any finite medium containing the cone -/

section LineCost

variable {Q : Type*} [CommRing Q]

/-- The configuration with target pair `w` at `p` and medium `z` on the sites `B` (zero
elsewhere). -/
def embed (B : Finset ℤ) (p : ℤ) (w : Q × Q) (z : B → Q × Q) : ℤ → Q × Q :=
  fun j => if j = p then w else if h : j ∈ B then z ⟨j, h⟩ else 0

/-- `embed` as an additive map of `(target, medium)`. -/
def embedHom (B : Finset ℤ) (p : ℤ) : (Q × Q) × (B → Q × Q) →+ (ℤ → Q × Q) where
  toFun wz := embed B p wz.1 wz.2
  map_zero' := by funext j; simp [embed]
  map_add' x y := by
    funext j
    simp only [embed, Prod.fst_add, Prod.snd_add, Pi.add_apply]
    split_ifs <;> simp

/-- The holder's reading (both slots of site `k`) after `t` steps. -/
def readHom (a b c : Q) (k : ℤ) (t : ℕ) : (ℤ → Q × Q) →+ Q × Q where
  toFun x := (gstep (1 : ℤ) a b c)^[t] x k
  map_zero' := by rw [giter_zero]; rfl
  map_add' x y := by rw [giter_add]; rfl

/-- The target block `A_t`. -/
def Atgt (a b c : Q) (B : Finset ℤ) (p k : ℤ) (t : ℕ) : Q × Q →+ Q × Q :=
  (readHom a b c k t).comp ((embedHom B p).comp (AddMonoidHom.inl _ _))

/-- The medium block `B_t`. -/
def Bmed (a b c : Q) (B : Finset ℤ) (p k : ℤ) (t : ℕ) : (B → Q × Q) →+ Q × Q :=
  (readHom a b c k t).comp ((embedHom B p).comp (AddMonoidHom.inr _ _))

theorem linG_eq (a b c : Q) (B : Finset ℤ) (p k : ℤ) (t : ℕ) (w : Q × Q) (z : B → Q × Q) :
    linG (Atgt a b c B p k) (Bmed a b c B p k) t (w, z) =
      (gstep (1 : ℤ) a b c)^[t] (embed B p w z) k := by
  show readHom a b c k t (embedHom B p (w, 0)) + readHom a b c k t (embedHom B p (0, z)) = _
  rw [← map_add, ← map_add]; simp; rfl

theorem embed_tgt (B : Finset ℤ) (p : ℤ) (hp : p ∉ B) (w : Q × Q) :
    embed B p w (0 : B → Q × Q) = pspike p w.1 + spike p w.2 := by
  rw [← pair_eq]; funext j; simp only [embed]; split_ifs <;> rfl

/-- A current-slot value at a medium site. -/
def boxC (B : Finset ℤ) (j : ℤ) (v : Q) : B → Q × Q := fun i => if (i : ℤ) = j then (0, v) else 0

/-- A previous-slot value at a medium site. -/
def boxP (B : Finset ℤ) (j : ℤ) (v : Q) : B → Q × Q := fun i => if (i : ℤ) = j then (v, 0) else 0

theorem embed_boxC (B : Finset ℤ) (p j : ℤ) (hj : j ∈ B) (hjp : j ≠ p) (v : Q) :
    embed B p 0 (boxC B j v) = spike j v := by
  funext i
  simp only [embed, boxC, spike]
  by_cases hi : i = j
  · subst hi; simp [hjp, hj]
  · split_ifs <;> simp_all

theorem embed_boxP (B : Finset ℤ) (p j : ℤ) (hj : j ∈ B) (hjp : j ≠ p) (v : Q) :
    embed B p 0 (boxP B j v) = pspike j v := by
  funext i
  simp only [embed, boxP, pspike]
  by_cases hi : i = j
  · subst hi; simp [hjp, hj]
  · split_ifs <;> simp_all

/-- Feasibility forces the target-side front coefficient to be a unit: `a` for a target to the
right of the holder, `b` for one to the left. -/
theorem unit_of_feasible [Finite Q] (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0)
    (hp : k + d ∉ B) (t : ℕ) (hA : Function.Injective (Atgt a b c B (k + d) k t)) :
    IsUnit (if 0 < d then a else b) := by
  have hs : Function.Surjective (Atgt a b c B (k + d) k t) := Finite.surjective_of_injective hA
  obtain ⟨w, hw⟩ := hs (1, 1)
  have hw' : (gstep (1 : ℤ) a b c)^[t] (embed B (k + d) w 0) k = (1, 1) := hw
  have hz : ∀ j, j ≠ k + d → embed B (k + d) w (0 : B → Q × Q) j = 0 := by
    intro j hj; simp only [embed, hj, if_false]; split_ifs <;> rfl
  split_ifs with hpos
  · have := ideal_right a b c (Ideal.span {a}) (Ideal.subset_span rfl) (k + d) t (embed B (k + d) w 0)
      (fun j hj => by rw [hz j (by omega)]; exact ⟨Submodule.zero_mem _, Submodule.zero_mem _⟩)
      k (by omega)
    rw [hw'] at this
    exact isUnit_of_dvd_one (Ideal.mem_span_singleton.1 this.2)
  · have := ideal_left a b c (Ideal.span {b}) (Ideal.subset_span rfl) (k + d) t (embed B (k + d) w 0)
      (fun j hj => by rw [hz j (by omega)]; exact ⟨Submodule.zero_mem _, Submodule.zero_mem _⟩)
      k (by omega)
    rw [hw'] at this
    exact isUnit_of_dvd_one (Ideal.mem_span_singleton.1 this.2)

/-- **RL1, feasibility forces late windows.** For any rule, `A_t` is not injective for
`t ≤ |d|`: the target's previous slot is unseen. -/
theorem line_feasible_ge [Nontrivial Q] (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0)
    (hp : k + d ∉ B) (t : ℕ) (hA : Function.Injective (Atgt a b c B (k + d) k t)) :
    |d| + 1 ≤ t := by
  by_contra hlt
  have h0 : Atgt a b c B (k + d) k t (1, 0) = 0 := by
    show (gstep (1 : ℤ) a b c)^[t] (embed B (k + d) (1, 0) 0) k = 0
    rw [embed_tgt B _ hp]
    have hs : spike (k + d) ((1, (0 : Q)).2) = 0 := by funext j; simp [spike]
    rw [hs, add_zero]
    rcases t with _ | t
    · simp [pspike, show k ≠ k + d by omega]
    · rw [Function.iterate_succ_apply, gstep_pspike]
      rcases lt_or_gt_of_ne hd with hneg | hpos
      · exact cone_left a b c (k + d) _ (spike_above _ _) t k (by
          rw [abs_of_neg hneg] at hlt; push_cast at hlt; omega)
      · exact cone_right a b c (k + d) _ (spike_below _ _) t k (by
          rw [abs_of_pos hpos] at hlt; push_cast at hlt; omega)
  have := hA (h0.trans (map_zero _).symm)
  simp at this

/-- The target side: `σ = sign d`, front coefficient `κ` (`a` to the right, `b` to the left). -/
theorem edge_side (a b c : Q) (k d : ℤ) (hd : d ≠ 0) (s : ℕ) (v : Q) :
    ((gstep (1 : ℤ) a b c)^[s] (spike (k + d.sign * s) v) k).2 = (if 0 < d then a else b) ^ s * v := by
  rcases lt_or_gt_of_ne hd with hn | hp
  · rw [Int.sign_eq_neg_one_of_neg hn, if_neg (by omega)]
    have := edge_left a b c (k + -1 * s) v s
    rwa [show k + -1 * (s : ℤ) + s = k by ring] at this
  · rw [Int.sign_eq_one_of_pos hp, if_pos hp]
    have := edge_right a b c (k + 1 * s) v s
    rwa [show k + 1 * (s : ℤ) - s = k by ring] at this

theorem pedge_side (a b c : Q) (k d : ℤ) (hd : d ≠ 0) (s : ℕ) (v : Q) :
    ((gstep (1 : ℤ) a b c)^[s + 1] (pspike (k + d.sign * s) v) k).2 =
      -((if 0 < d then a else b) ^ s * v) := by
  rw [Function.iterate_succ_apply, gstep_pspike, edge_side a b c k d hd]; ring

theorem cone_side (a b c : Q) (k d : ℤ) (hd : d ≠ 0) (s t : ℕ) (hts : t < s) (v : Q) :
    (gstep (1 : ℤ) a b c)^[t] (spike (k + d.sign * s) v) k = 0 := by
  rcases lt_or_gt_of_ne hd with hn | hp
  · rw [Int.sign_eq_neg_one_of_neg hn]
    exact cone_left a b c _ _ (spike_above _ _) t k (by omega)
  · rw [Int.sign_eq_one_of_pos hp]
    exact cone_right a b c _ _ (spike_below _ _) t k (by omega)

/-- The current-slot rows of the holder at the times `m − 1, …, M` (`|W| + 1` rows). -/
def rho (a b c : Q) (B : Finset ℤ) (p k : ℤ) (m M : ℕ) : (B → Q × Q) →+ (Fin (M + 2 - m) → Q) :=
  AddMonoidHom.pi fun i => (AddMonoidHom.snd Q Q).comp (Bmed a b c B p k (m - 1 + i))

theorem Bmed_apply (a b c : Q) (B : Finset ℤ) (p k : ℤ) (t : ℕ) (z : B → Q × Q) :
    Bmed a b c B p k t z = (gstep (1 : ℤ) a b c)^[t] (embed B p 0 z) k := rfl

theorem KW_eq_rho (a b c : Q) (B : Finset ℤ) (p k : ℤ) (m M : ℕ) (hm : 1 ≤ m) (hmM : m ≤ M) :
    KW (Bmed a b c B p k) (Set.Icc m M) = (rho a b c B p k m M).ker := by
  ext z
  rw [mem_KW, AddMonoidHom.mem_ker]
  constructor
  · intro h
    funext i
    show ((gstep (1 : ℤ) a b c)^[m - 1 + i] (embed B p 0 z) k).2 = 0
    rcases Nat.eq_zero_or_pos (i : ℕ) with hi | hi
    · have := congrArg Prod.fst (h m ⟨le_rfl, hmM⟩)
      rw [Bmed_apply, show m = (m - 1) + 1 by omega, giter_prev] at this
      rw [hi, add_zero]; simpa using this
    · have := congrArg Prod.snd (h (m - 1 + i) ⟨by omega, by have := i.2; omega⟩)
      simpa [Bmed_apply] using this
  · intro h t ht
    have hr : ∀ i : Fin (M + 2 - m), ((gstep (1 : ℤ) a b c)^[m - 1 + i] (embed B p 0 z) k).2 = 0 :=
      fun i => by have := congrFun h i; simpa [rho, Bmed_apply] using this
    obtain ⟨t', rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by have := ht.1; omega⟩
    rw [Bmed_apply]
    refine Prod.ext ?_ ?_
    · rw [giter_prev]
      have := hr ⟨t' - (m - 1), by have := ht.1; have := ht.2; omega⟩
      simpa [show m - 1 + (t' - (m - 1)) = t' by have := ht.1; omega] using this
    · have := hr ⟨t' + 1 - (m - 1), by have := ht.1; have := ht.2; omega⟩
      simpa [show m - 1 + (t' + 1 - (m - 1)) = t' + 1 by have := ht.1; omega] using this

/-- The rows are jointly surjective once the target-side front coefficient is a unit and every
site within distance `M` of the holder, the target excepted, is a medium site. -/
theorem rho_surj (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0) (m M : ℕ) (hdm : |d| + 1 ≤ m)
    (hmM : m ≤ M) (hu : IsUnit (if 0 < d then a else b))
    (hB : ∀ j, k - M ≤ j → j ≤ k + M → j ≠ k + d → j ∈ B) :
    Function.Surjective (rho a b c B (k + d) k m M) := by
  classical
  obtain ⟨u, hu⟩ := hu
  set κ := if 0 < d then a else b
  set σ := d.sign
  have hσ : σ = 1 ∨ σ = -1 := by
    rcases lt_or_gt_of_ne hd with hn | hp
    · right; exact Int.sign_eq_neg_one_of_neg hn
    · left; exact Int.sign_eq_one_of_pos hp
  have hdσ : d = σ * |d| := (Int.sign_mul_abs d).symm
  have hsite : ∀ s : ℕ, (s : ℤ) ≠ |d| → (s : ℤ) ≤ M → k + σ * s ∈ B ∧ k + σ * s ≠ k + d := by
    intro s hs hsM
    refine ⟨hB _ ?_ ?_ ?_, ?_⟩ <;> rcases hσ with h | h <;> rw [h] at hdσ ⊢ <;> omega
  have had : 0 < |d| := abs_pos.mpr hd
  set n := M + 2 - m with hn
  let f : ℕ → (B → Q × Q) →+ Q := fun i => (AddMonoidHom.snd Q Q).comp (Bmed a b c B (k + d) k (m - 1 + i))
  let ε : ℕ → Q → (B → Q × Q) := fun i v =>
    if ((m - 1 + i : ℕ) : ℤ) = |d| then boxP B (k + σ * ((m - 1 + i - 1 : ℕ) : ℤ)) (-((↑u⁻¹ : Q) ^ (m - 1 + i - 1) * v))
    else boxC B (k + σ * ((m - 1 + i : ℕ) : ℤ)) ((↑u⁻¹ : Q) ^ (m - 1 + i) * v)
  have hκ : κ * (↑u⁻¹ : Q) = 1 := by rw [← hu]; exact u.mul_inv
  have hpow : ∀ s : ℕ, κ ^ s * (↑u⁻¹ : Q) ^ s = 1 := fun s => by rw [← mul_pow, hκ, one_pow]
  have key := tri_surj (Q := Q) (M := B → Q × Q) n f ε (fun i hi v => ?_) (fun i hi j hj v => ?_)
  · intro cc
    obtain ⟨z, hz⟩ := key (fun i => if hi : i < n then cc ⟨i, hi⟩ else 0)
    refine ⟨z, funext fun i => ?_⟩
    have := hz i i.2
    rw [dif_pos i.2] at this
    simpa [rho, f] using this
  · show ((gstep (1 : ℤ) a b c)^[m - 1 + i] (embed B (k + d) 0 (ε i v)) k).2 = v
    simp only [ε]
    split_ifs with h
    · have hs1 : (((m - 1 + i - 1 : ℕ) : ℤ)) ≠ |d| := by omega
      rw [embed_boxP B _ _ (hsite _ hs1 (by omega)).1 (hsite _ hs1 (by omega)).2]
      have := pedge_side a b c k d hd (m - 1 + i - 1) (-((↑u⁻¹ : Q) ^ (m - 1 + i - 1) * v))
      rw [show m - 1 + i - 1 + 1 = m - 1 + i by omega] at this
      rw [this]
      show -(κ ^ (m - 1 + i - 1) * -((↑u⁻¹ : Q) ^ (m - 1 + i - 1) * v)) = v
      rw [mul_neg, neg_neg, ← mul_assoc, hpow, one_mul]
    · rw [embed_boxC B _ _ (hsite _ h (by omega)).1 (hsite _ h (by omega)).2, edge_side a b c k d hd]
      show κ ^ (m - 1 + i) * ((↑u⁻¹ : Q) ^ (m - 1 + i) * v) = v
      rw [← mul_assoc, hpow, one_mul]
  · show ((gstep (1 : ℤ) a b c)^[m - 1 + j] (embed B (k + d) 0 (ε i v)) k).2 = 0
    have hne : ((m - 1 + i : ℕ) : ℤ) ≠ |d| := by omega
    simp only [ε, if_neg hne]
    rw [embed_boxC B _ _ (hsite _ hne (by omega)).1 (hsite _ hne (by omega)).2,
      cone_side a b c k d hd _ _ (by omega)]
    rfl

/-- Cost from the index: with injective target blocks, `log (|Z| / α_W) = log [Z : K_W]`. -/
theorem cost_eq_log_index {ι T Z R : Type*} [AddCommGroup T] [AddCommGroup Z] [AddCommGroup R]
    [Fintype T] [Fintype R] [Fintype Z] [DecidableEq Z] (hcard : Fintype.card R = Fintype.card T)
    (A : ι → T →+ R) (B : ι → Z →+ R) (W : Set ι) (hA : ∀ t ∈ W, Function.Injective (A t)) :
    Real.log (Fintype.card Z / alphaW (linG A B) W) = Real.log (KW B W).index := by
  rw [lin_alphaW hcard A B W hA]
  have h := AddSubgroup.card_mul_index (KW B W)
  have hpos : 0 < Nat.card (KW B W) := Nat.card_pos
  rw [← Nat.card_eq_fintype_card, ← h]
  push_cast
  rw [mul_div_cancel_left₀ _ (by exact_mod_cast hpos.ne')]

theorem log_index_rho_le [Fintype Q] (a b c : Q) (B : Finset ℤ) (p k : ℤ) (m M : ℕ) :
    Real.log ((rho a b c B p k m M).ker.index : ℝ) ≤ (M + 2 - m : ℕ) * Real.log (Fintype.card Q) := by
  rw [AddSubgroup.index_ker, ← Real.log_pow]
  have h1 : Nat.card (rho a b c B p k m M).range ≤ Fintype.card Q ^ (M + 2 - m) := by
    calc Nat.card (rho a b c B p k m M).range ≤ Nat.card (Fin (M + 2 - m) → Q) :=
          Nat.card_le_card_of_injective _ Subtype.val_injective
      _ = _ := by rw [Nat.card_fun, Nat.card_fin, Nat.card_eq_fintype_card]
  have h0 : 0 < Nat.card (rho a b c B p k m M).range := Nat.card_pos
  apply Real.log_le_log (by exact_mod_cast h0)
  exact_mod_cast h1

/-- **RL1, upper bound.** For any rule over a finite commutative ring, any target distance
`d ≠ 0` and any window `[m, M]` on which every `A_t` is injective:
`c*(W) ≤ (|W| + 1) log |Q|` (no condition on the medium sites). -/
theorem line_cost_le [Fintype Q] [DecidableEq Q] (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0)
    (hp : k + d ∉ B) (m M : ℕ) (hmM : m ≤ M)
    (hA : ∀ t ∈ Set.Icc m M, Function.Injective (Atgt a b c B (k + d) k t)) :
    Real.log (Fintype.card (B → Q × Q) / alphaW (linG (Atgt a b c B (k + d) k) (Bmed a b c B (k + d) k))
      (Set.Icc m M)) ≤ (M + 2 - m : ℕ) * Real.log (Fintype.card Q) := by
  rw [cost_eq_log_index rfl _ _ _ hA]
  rcases subsingleton_or_nontrivial Q with hQ | hQ
  · have : (KW (Bmed a b c B (k + d) k) (Set.Icc m M)).index = 1 := by
      rw [AddSubgroup.index_eq_one]; exact Subsingleton.elim _ _
    rw [this, Nat.cast_one, Real.log_one]
    have : Fintype.card Q = 1 := Fintype.card_eq_one_iff.2 ⟨0, fun x => Subsingleton.elim _ _⟩
    rw [this, Nat.cast_one, Real.log_one, mul_zero]
  · have hm := line_feasible_ge a b c B k d hd hp m (hA m ⟨le_rfl, hmM⟩)
    rw [KW_eq_rho a b c B (k + d) k m M (by have := abs_nonneg d; omega) hmM]
    exact log_index_rho_le a b c B (k + d) k m M

/-- **RL1, lower bound.** For any rule over a finite commutative ring, `d ≠ 0`, every window
`[m, M]` on which every `A_t` is injective and every finite medium containing the cone
(every site within distance `M` of the holder, the target excepted):
`c*(W) ≥ (|W| + 1) log |Q|`. -/
theorem line_cost_ge [Fintype Q] [DecidableEq Q] (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0)
    (hp : k + d ∉ B) (m M : ℕ) (hmM : m ≤ M)
    (hB : ∀ j, k - M ≤ j → j ≤ k + M → j ≠ k + d → j ∈ B)
    (hA : ∀ t ∈ Set.Icc m M, Function.Injective (Atgt a b c B (k + d) k t)) :
    (M + 2 - m : ℕ) * Real.log (Fintype.card Q) ≤
      Real.log (Fintype.card (B → Q × Q) / alphaW (linG (Atgt a b c B (k + d) k) (Bmed a b c B (k + d) k))
        (Set.Icc m M)) := by
  rw [cost_eq_log_index rfl _ _ _ hA]
  rcases subsingleton_or_nontrivial Q with hQ | hQ
  · have : Fintype.card Q = 1 := Fintype.card_eq_one_iff.2 ⟨0, fun x => Subsingleton.elim _ _⟩
    rw [this, Nat.cast_one, Real.log_one, mul_zero]
    exact Real.log_nonneg (by exact_mod_cast Nat.one_le_iff_ne_zero.2 (AddSubgroup.index_ne_zero_of_finite))
  · have hm := line_feasible_ge a b c B k d hd hp m (hA m ⟨le_rfl, hmM⟩)
    rw [KW_eq_rho a b c B (k + d) k m M (by have := abs_nonneg d; omega) hmM,
      index_ker_of_surj _ (rho_surj a b c B k d hd m M hm hmM
        (unit_of_feasible a b c B k d hd hp m (hA m ⟨le_rfl, hmM⟩)) hB),
      Nat.card_eq_fintype_card, Nat.cast_pow, Real.log_pow]

end LineCost

/-! ### RL2: feasibility on the line for the selected rule -/

section LineSelected

variable {Q : Type*} [CommRing Q]

/-- The selected rule's spike on the line: after `t` steps the current slot at `j` is `v` iff
`|j − p| ≤ t` and `t − (j − p)` is even, and `0` otherwise. -/
theorem sel_spike (p : ℤ) (v : Q) (t : ℕ) : ∀ j : ℤ,
    ((gstep (1 : ℤ) (1 : Q) 1 0)^[t] (spike p v) j).2 =
      if p - t ≤ j ∧ j ≤ p + t ∧ ((t : ℤ) - (j - p)) % 2 = 0 then v else 0 := by
  induction t using Nat.strong_induction_on with
  | _ t ih =>
    intro j
    rcases t with _ | _ | t
    · simp only [Function.iterate_zero, id_eq, spike]
      by_cases hj : j = p
      · subst hj; simp
      · rw [if_neg hj, if_neg (by push_cast; omega)]; rfl
    · rw [giter_cur]
      simp only [Function.iterate_zero, id_eq, spike]
      by_cases h1 : j + 1 = p <;> by_cases h2 : j - 1 = p <;> by_cases h3 : j = p <;>
        simp only [h1, h2, h3, if_true, if_false] <;> first | (exfalso; omega) | skip
      all_goals (split_ifs with h <;> first | (exfalso; push_cast at h; omega) | simp)
    · rw [giter_cur, giter_prev, ih (t + 1) (by omega), ih (t + 1) (by omega), ih t (by omega),
        ih (t + 1) (by omega)]
      simp only [one_mul, zero_mul, add_zero]
      split_ifs <;> first | (exfalso; push_cast at *; omega) | abel

/-- The selected rule's target block, read through the explicit spike. -/
theorem sel_Atgt (B : Finset ℤ) (k d : ℤ) (hp : k + d ∉ B) (s : ℕ) (w : Q × Q) :
    Atgt (1 : Q) 1 0 B (k + d) k (s + 2) w =
      ((if -((s : ℤ) + 1) ≤ d ∧ d ≤ s + 1 ∧ ((s : ℤ) + 1 + d) % 2 = 0 then w.2 else 0) +
        (if -(s : ℤ) ≤ d ∧ d ≤ s ∧ ((s : ℤ) + d) % 2 = 0 then -w.1 else 0),
       (if -((s : ℤ) + 2) ≤ d ∧ d ≤ s + 2 ∧ ((s : ℤ) + 2 + d) % 2 = 0 then w.2 else 0) +
        (if -((s : ℤ) + 1) ≤ d ∧ d ≤ s + 1 ∧ ((s : ℤ) + 1 + d) % 2 = 0 then -w.1 else 0)) := by
  show (gstep (1 : ℤ) (1 : Q) 1 0)^[s + 2] (embed B (k + d) w 0) k = _
  rw [embed_tgt B _ hp, giter_add]
  refine Prod.ext ?_ ?_
  · rw [Pi.add_apply, Prod.fst_add, giter_prev, giter_prev, Function.iterate_succ_apply, gstep_pspike, sel_spike,
      sel_spike]
    simp only [Nat.cast_add, Nat.cast_one, add_comm (if _ then w.2 else 0)]
    congr 1 <;> congr 1 <;> apply propext <;> omega
  · rw [Pi.add_apply, Prod.snd_add, Function.iterate_succ_apply, gstep_pspike, sel_spike, sel_spike]
    simp only [Nat.cast_add, Nat.cast_ofNat, Nat.cast_one, add_comm (if _ then w.2 else 0)]
    congr 1 <;> congr 1 <;> apply propext <;> omega

/-- **RL2, ⇐.** Selected rule, any commutative ring: for `t ≥ |d| + 1` the target block is
bijective (it is `(x₀, x₁) ↦ (x₁, −x₀)` or `(−x₀, x₁)`, determinant `±1`). -/
theorem line_feasible_of_ge (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0) (hp : k + d ∉ B) (t : ℕ)
    (ht : |d| + 1 ≤ t) : Function.Bijective (Atgt (1 : Q) 1 0 B (k + d) k t) := by
  have had : 0 < |d| := abs_pos.mpr hd
  obtain ⟨s, rfl⟩ : ∃ s, t = s + 2 := ⟨t - 2, by omega⟩
  have hab : -(s : ℤ) - 1 ≤ d ∧ d ≤ s + 1 := by
    rcases abs_cases d with ⟨h1, _⟩ | ⟨h1, _⟩ <;> push_cast at ht <;> omega
  rcases Int.emod_two_eq_zero_or_one ((s : ℤ) + 1 + d) with h | h
  · have hf : ∀ w : Q × Q, Atgt (1 : Q) 1 0 B (k + d) k (s + 2) w = (w.2, -w.1) := by
      intro w; rw [sel_Atgt B k d hp s w]
      rw [if_pos ⟨by omega, by omega, h⟩, if_neg (by omega), if_neg (by omega),
        if_pos ⟨by omega, by omega, h⟩]; simp
    refine ⟨fun w w' hw => ?_, fun y => ⟨(-y.2, y.1), ?_⟩⟩
    · rw [hf, hf] at hw
      simp only [Prod.mk.injEq, neg_inj] at hw
      exact Prod.ext hw.2 hw.1
    · rw [hf]; simp
  · have hs : -(s : ℤ) ≤ d ∧ d ≤ s := by
      rcases abs_cases d with ⟨h1, _⟩ | ⟨h1, _⟩ <;> push_cast at ht <;> omega
    have hf : ∀ w : Q × Q, Atgt (1 : Q) 1 0 B (k + d) k (s + 2) w = (-w.1, w.2) := by
      intro w; rw [sel_Atgt B k d hp s w]
      rw [if_neg (by omega), if_pos ⟨hs.1, hs.2, by omega⟩, if_pos ⟨by omega, by omega, by omega⟩,
        if_neg (by omega)]; simp
    refine ⟨fun w w' hw => ?_, fun y => ⟨(-y.1, y.2), ?_⟩⟩
    · rw [hf, hf] at hw
      simp only [Prod.mk.injEq, neg_inj] at hw
      exact Prod.ext hw.1 hw.2
    · rw [hf]; simp

/-- **RL2, ⇒.** For any rule (in particular the selected one) over a nontrivial commutative ring,
an injective target block forces `t ≥ |d| + 1`. -/
theorem line_ge_of_feasible [Nontrivial Q] (a b c : Q) (B : Finset ℤ) (k d : ℤ) (hd : d ≠ 0)
    (hp : k + d ∉ B) (t : ℕ) (hA : Function.Injective (Atgt a b c B (k + d) k t)) : |d| + 1 ≤ t :=
  line_feasible_ge a b c B k d hd hp t hA

/-- Control K-LINE, rule: the selected rule is RET-COST's line update. -/
theorem sel_eq_lineStep {Q : Type*} [CommRing Q] :
    gstep (1 : ℤ) (1 : Q) 1 0 = RetCost.lineStep := by
  funext x k
  simp [gstep, RetCost.lineStep]

/-- Control K-LINE, value: at the selected rule, for a target to the right, the index RL1
computes equals the index of RET-COST's `line_pair_exact` for the same window. -/
theorem control_K_LINE [Fintype Q] [DecidableEq Q] [Nontrivial Q] (B : Finset ℤ) (k d : ℤ)
    (hd : 0 < d) (hp : k + d ∉ B) (m M : ℕ) (hmM : m ≤ M) (hdm : |d| + 1 ≤ m)
    (hB : ∀ j, k - M ≤ j → j ≤ k + M → j ≠ k + d → j ∈ B) :
    (KW (Bmed (1 : Q) 1 0 B (k + d) k) (Set.Icc m M)).index =
      (RetCost.Kpair (Q := Q) {k + d} k (m - 1) (M - m)).index := by
  have hdm' := hdm
  rw [abs_of_pos hd] at hdm'
  rw [RetCost.line_pair_exact {k + d} k (m - 1) (M - m) (by simp; omega)
      (fun i h1 h2 => by simp; omega),
    KW_eq_rho _ _ _ B (k + d) k m M (by omega) hmM,
    index_ker_of_surj _ (rho_surj 1 1 0 B k d hd.ne' m M hdm hmM (by simp) hB)]
  congr 1; omega

end LineSelected

/-! ### RL3: one-coordinate holder and target -/

section OneSlot

variable {ι Q : Type*} [AddCommGroup ι] [CommRing Q] [DecidableEq ι] (e : ι) (π : ι →+ ZMod 2)

/-- Parity support: current-slot values sit on sites of parity `ε`, previous-slot values on
parity `ε + 1`. -/
def ParAt (ε : ZMod 2) (x : ι → Q × Q) : Prop :=
  ∀ j, ((x j).2 ≠ 0 → π j = ε) ∧ ((x j).1 ≠ 0 → π j = ε + 1)

theorem par_step (hπ : π e = 1) (a b : Q) (ε : ZMod 2) (x : ι → Q × Q) (hx : ParAt π ε x) :
    ParAt π (ε + 1) (gstep e a b 0 x) := by
  intro j
  have z2 : ∀ z w : ZMod 2, z ≠ w + 1 → z = w := by decide
  have z3 : ∀ z : ZMod 2, z + 1 + 1 = z := by decide
  have z5 : ∀ z : ZMod 2, z + 1 ≠ z := by decide
  have z6 : ∀ z : ZMod 2, z - 1 ≠ z := by decide
  refine ⟨fun h => ?_, fun h => ?_⟩
  · by_contra hne
    have hj := z2 _ _ hne
    have h1 : (x (j + e)).2 = 0 := by
      by_contra h1; have := (hx (j + e)).1 h1; rw [map_add, hπ, hj] at this; exact z5 _ this
    have h2 : (x (j - e)).2 = 0 := by
      by_contra h2; have := (hx (j - e)).1 h2; rw [map_sub, hπ, hj] at this; exact z6 _ this
    have h3 : (x j).1 = 0 := by
      by_contra h3; exact hne ((hx j).2 h3)
    apply h
    simp [gstep, h1, h2, h3]
  · simp only [gstep] at h
    rw [(hx j).1 h, z3]

theorem par_iter (hπ : π e = 1) (a b : Q) (ε : ZMod 2) (x : ι → Q × Q) (hx : ParAt π ε x) (t : ℕ) :
    ParAt π (ε + t) ((gstep e a b 0)^[t] x) := by
  induction t with
  | zero => simpa using hx
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    have := par_step e π hπ a b _ _ ih
    simpa [add_assoc] using this

theorem par_spike (p : ι) (v : Q) : ParAt π (π p) (spike p v) := by
  intro j
  by_cases hj : j = p
  · subst hj; simp [spike]
  · simp [spike, hj]

theorem par_pspike (p : ι) (v : Q) : ParAt π (π p + 1) (pspike p v) := by
  intro j
  have z : ∀ z : ZMod 2, z = z + 1 + 1 := by decide
  by_cases hj : j = p
  · subst hj; simp only [pspike, if_true]
    exact ⟨fun h => absurd rfl h, fun _ => z _⟩
  · simp [pspike, hj]

/-- One coordinate of a pair: the current slot (`true`) or the previous slot (`false`). -/
def slot (s : Bool) (u : Q × Q) : Q := if s then u.2 else u.1

/-- A one-coordinate target value. -/
def cspike (p : ι) (s : Bool) (v : Q) : ι → Q × Q := if s then spike p v else pspike p v

/-- The one-coordinate target block: holder coordinate `sh` of site `k` after `t` steps, as a
function of the target coordinate `st` of site `p`. -/
def Aone (a b : Q) (p k : ι) (st sh : Bool) (t : ℕ) : Q →+ Q where
  toFun v := slot sh ((gstep e a b 0)^[t] (cspike p st v) k)
  map_zero' := by
    have : cspike p st (0 : Q) = 0 := by
      funext j; cases st <;> by_cases hj : j = p <;> simp [cspike, spike, pspike, hj]
    rw [this, giter_zero]; cases sh <;> rfl
  map_add' v w := by
    have : cspike p st (v + w) = cspike p st v + cspike p st w := by
      funext j; cases st <;> by_cases hj : j = p <;> simp [cspike, spike, pspike, hj]
    rw [this, giter_add]; cases sh <;> rfl

/-- **RL3, alternation.** For a rule with `c = 0` on sites with a parity (`π e = 1`), the
one-coordinate target block vanishes at one of any two consecutive times. -/
theorem one_slot_alt (hπ : π e = 1) (a b : Q) (p k : ι) (st sh : Bool) (t : ℕ) :
    Aone e a b p k st sh t = 0 ∨ Aone e a b p k st sh (t + 1) = 0 := by
  have z5 : ∀ z : ZMod 2, z + 1 ≠ z := by decide
  set ε : ZMod 2 := if st then π p else π p + 1
  have hpar : ∀ v : Q, ∀ n : ℕ, ParAt π (ε + n) ((gstep e a b 0)^[n] (cspike p st v)) := by
    intro v n
    apply par_iter e π hπ
    cases st
    · exact par_pspike π p v
    · exact par_spike π p v
  -- the holder coordinate at time `n` can be nonzero only if `π k = ε + n (+ 1)`
  have key : ∀ n : ℕ, (∃ v, Aone e a b p k st sh n v ≠ 0) →
      π k = ε + n + (if sh then 0 else 1) := by
    rintro n ⟨v, hv⟩
    have := hpar v n k
    cases sh
    · simpa using this.2 hv
    · simpa using this.1 hv
  by_contra h
  push Not at h
  obtain ⟨h1, h2⟩ := h
  have e1 := key t (by by_contra hc; push Not at hc; exact h1 (AddMonoidHom.ext hc))
  have e2 := key (t + 1) (by by_contra hc; push Not at hc; exact h2 (AddMonoidHom.ext hc))
  rw [e1] at e2
  push_cast at e2
  apply z5 (ε + t + (if sh then 0 else 1))
  calc _ = ε + ((t : ZMod 2) + 1) + (if sh then 0 else 1) := by ring
    _ = _ := e2.symm

/-- **RL3.** With one-coordinate holder and target and `c = 0` (on the line, or on a ring of
even length), every window containing two consecutive times is infeasible: `α_W = 0`, so
`c*(W) = ∞`, for every finite medium and medium block. -/
theorem one_slot_infeasible [Nontrivial Q] (hπ : π e = 1) (a b : Q) (p k : ι) (st sh : Bool)
    {Z : Type*} [AddCommGroup Z] [Fintype Z] [DecidableEq Z] (Bm : ℕ → Z →+ Q) (W : Set ℕ)
    (t : ℕ) (ht : t ∈ W) (ht1 : t + 1 ∈ W) :
    alphaW (linG (Aone e a b p k st sh) Bm) W = 0 := by
  have hz : ∀ f : Q →+ Q, f = 0 → ¬ Function.Injective f := by
    rintro f rfl hf
    exact one_ne_zero (hf ((AddMonoidHom.zero_apply (1 : Q)).trans (AddMonoidHom.zero_apply 0).symm))
  rcases one_slot_alt e π hπ a b p k st sh t with h | h
  · exact lin_alphaW_zero _ Bm W t ht (hz _ h)
  · exact lin_alphaW_zero _ Bm W (t + 1) ht1 (hz _ h)

/-- RL3 on the line. -/
theorem one_slot_line [Nontrivial Q] (a b : Q) (p k : ℤ) (st sh : Bool) {Z : Type*} [AddCommGroup Z]
    [Fintype Z] [DecidableEq Z] (Bm : ℕ → Z →+ Q) (W : Set ℕ) (t : ℕ) (ht : t ∈ W) (ht1 : t + 1 ∈ W) :
    alphaW (linG (Aone (1 : ℤ) a b p k st sh) Bm) W = 0 :=
  one_slot_infeasible (1 : ℤ) (Int.castAddHom (ZMod 2)) (by simp) a b p k st sh Bm W t ht ht1

/-- RL3 on a ring of even length. -/
theorem one_slot_ring [Nontrivial Q] (L : ℕ) (hL : 2 ∣ L) (a b : Q) (p k : ZMod L) (st sh : Bool)
    {Z : Type*} [AddCommGroup Z] [Fintype Z] [DecidableEq Z] (Bm : ℕ → Z →+ Q) (W : Set ℕ) (t : ℕ)
    (ht : t ∈ W) (ht1 : t + 1 ∈ W) :
    alphaW (linG (Aone (1 : ZMod L) a b p k st sh) Bm) W = 0 :=
  one_slot_infeasible (1 : ZMod L) (ZMod.castHom hL (ZMod 2)).toAddMonoidHom
    (map_one (ZMod.castHom hL (ZMod 2))) a b p k st sh
    Bm W t ht ht1

end OneSlot

/-! ### RR3: a symmetry caps the cost by the number of medium orbits -/

section SymCap

variable {κ Q R Γ : Type*} [Fintype κ] [DecidableEq κ] [AddCommGroup Q] [Fintype Q] [AddCommGroup R]
  [Group Γ] [MulAction Γ κ]

/-- The carrier `κ → Q` split as target coordinates `τ` and medium coordinates. -/
def joinHom (τ : Finset κ) : ((τ → Q) × ({j // j ∉ τ} → Q)) →+ (κ → Q) where
  toFun w := fun j => if h : j ∈ τ then w.1 ⟨j, h⟩ else w.2 ⟨j, h⟩
  map_zero' := by funext j; split_ifs <;> rfl
  map_add' x y := by funext j; simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]; split_ifs <;> rfl

/-- The target block of the holder reading `o ∘ φ^t`. -/
def symA (τ : Finset κ) (φ : AddMonoid.End (κ → Q)) (o : (κ → Q) →+ R) (t : ℕ) : (τ → Q) →+ R :=
  (o.comp (φ ^ t)).comp ((joinHom τ).comp (AddMonoidHom.inl _ _))

/-- The medium block of the holder reading `o ∘ φ^t`. -/
def symB (τ : Finset κ) (φ : AddMonoid.End (κ → Q)) (o : (κ → Q) →+ R) (t : ℕ) :
    ({j // j ∉ τ} → Q) →+ R :=
  (o.comp (φ ^ t)).comp ((joinHom τ).comp (AddMonoidHom.inr _ _))

open Classical in
/-- The orbits of `Γ` that meet the medium. -/
noncomputable def medOrbits (Γ : Type*) [Group Γ] [MulAction Γ κ] (τ : Finset κ) :
    Finset (MulAction.orbitRel.Quotient Γ κ) :=
  (Finset.univ.filter (· ∉ τ)).image (fun j => Quotient.mk'' j)

/-- **RR3.** For any additive update `φ` commuting with an action of a group `Γ` on the
coordinates and any additive holder reading `o` invariant under it (a holder whose coordinates
`Γ` fixes), every feasible window (`α_W > 0`) costs at most the number of `Γ`-orbits meeting the
medium times `log |Q|`. No condition on `Q`; slack allowed. -/
theorem sym_cap (τ : Finset κ) [DecidableEq ({j // j ∉ τ} → Q)]
    (φ : AddMonoid.End (κ → Q)) (hφ : ∀ γ : Γ, ∀ x : κ → Q, φ (fun j => x (γ • j)) = fun j => φ x (γ • j))
    (o : (κ → Q) →+ R) (ho : ∀ γ : Γ, ∀ x : κ → Q, o (fun j => x (γ • j)) = o x) (W : Set ℕ)
    (hpos : 0 < alphaW (linG (symA τ φ o) (symB τ φ o)) W) :
    Real.log (Fintype.card ({j // j ∉ τ} → Q) / alphaW (linG (symA τ φ o) (symB τ φ o)) W) ≤
      (medOrbits Γ τ).card * Real.log (Fintype.card Q) := by
  classical
  set Ω := medOrbits Γ τ
  -- iterates commute with the action
  have hφt : ∀ t : ℕ, ∀ γ : Γ, ∀ x : κ → Q,
      (φ ^ t) (fun j => x (γ • j)) = fun j => (φ ^ t) x (γ • j) := by
    intro t; induction t with
    | zero => intro γ x; rfl
    | succ t ih =>
      intro γ x; rw [pow_succ']
      show φ ((φ ^ t) _) = fun j => φ ((φ ^ t) x) (γ • j)
      rw [ih, hφ]
  -- the reading of one coordinate at time `t`
  let Sr : ℕ → κ → Q →+ R := fun t r => (o.comp (φ ^ t)).comp (AddMonoidHom.single (fun _ => Q) r)
  -- a reading does not distinguish coordinates in one orbit
  have horb : ∀ t : ℕ, ∀ j : κ, ∀ v : Q,
      Sr t j v = Sr t (Quotient.out (Quotient.mk'' j : MulAction.orbitRel.Quotient Γ κ)) v := by
    intro t j v
    set r := Quotient.out (Quotient.mk'' j : MulAction.orbitRel.Quotient Γ κ)
    have hr : r ∈ MulAction.orbit Γ j :=
      (MulAction.orbitRel_apply).1 (Quotient.exact' (Quotient.out_eq' _))
    obtain ⟨γ, hγ⟩ := hr
    have hs : (fun i => Pi.single (M := fun _ => Q) r v (γ • i)) = Pi.single j v := by
      funext i
      by_cases hi : i = j
      · subst hi; simp [hγ]
      · have : γ • i ≠ r := by rw [← hγ]; exact fun h => hi (smul_left_cancel γ h)
        simp [hi, this]
    show o ((φ ^ t) (Pi.single j v)) = o ((φ ^ t) (Pi.single r v))
    rw [← hs, hφt, ho]
  -- the orbit of a medium coordinate
  let gq : {j // j ∉ τ} → Ω := fun j =>
    ⟨Quotient.mk'' (j : κ), Finset.mem_image.2 ⟨j, by simp [j.2], rfl⟩⟩
  -- the orbit sums of the medium
  let πm : ({j // j ∉ τ} → Q) →+ (Ω → Q) :=
    { toFun := fun z ω => ∑ j ∈ Finset.univ.filter (fun j => gq j = ω), z j
      map_zero' := by funext ω; simp
      map_add' := by intro x y; funext ω; simp [Finset.sum_add_distrib] }
  -- readings depend on the medium only through the orbit sums
  have hdep : ∀ t : ℕ, ∀ z : {j // j ∉ τ} → Q,
      symB τ φ o t z = ∑ ω : Ω, Sr t (Quotient.out (ω : MulAction.orbitRel.Quotient Γ κ)) (πm z ω) := by
    intro t z
    have hz : (joinHom τ) (0, z) = ∑ j : {j // j ∉ τ}, Pi.single (j : κ) (z j) := by
      funext i
      simp only [joinHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk, Finset.sum_apply]
      split_ifs with hi
      · symm; apply Finset.sum_eq_zero; intro j _
        rw [Pi.single_apply, if_neg]; rintro rfl; exact j.2 hi
      · rw [Finset.sum_eq_single ⟨i, hi⟩]
        · exact (Pi.single_eq_same (M := fun _ => Q) i _).symm
        · intro j _ hj; rw [Pi.single_apply, if_neg]; intro h; exact hj (Subtype.ext h.symm)
        · intro h; exact absurd (Finset.mem_univ _) h
    have h1 : symB τ φ o t z = ∑ j : {j // j ∉ τ}, Sr t (j : κ) (z j) := by
      show o ((φ ^ t) ((joinHom τ) (0, z))) = _
      rw [hz, map_sum, map_sum]; rfl
    rw [h1, Finset.sum_congr rfl (fun (j : {j // j ∉ τ}) _ => horb t (j : κ) (z j))]
    rw [← Finset.sum_fiberwise_of_maps_to (s := Finset.univ) (t := (Finset.univ : Finset Ω)) (g := gq)
      (fun _ _ => Finset.mem_univ _)]
    refine Finset.sum_congr rfl fun ω _ => ?_
    show _ = Sr t _ (∑ j ∈ Finset.univ.filter (fun j => gq j = ω), z j)
    rw [map_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    obtain rfl := (Finset.mem_filter.1 hj).2
    rfl
  have hdep' : ∀ t : ℕ, ∀ z z' : {j // j ∉ τ} → Q, πm z = πm z' → symB τ φ o t z = symB τ φ o t z' := by
    intro t z z' h; rw [hdep, hdep, h]
  -- a coset of the kernel of the orbit sums is compatible
  obtain ⟨z₀, hz₀⟩ := (alphaW_pos_iff _ W).1 hpos
  set S : Finset ({j // j ∉ τ} → Q) := Finset.univ.filter fun z => πm z = πm z₀
  have hS : Compat (linG (symA τ φ o) (symB τ φ o)) W (S : Set _) := by
    intro t ht a b z hz z' hz' he
    simp only [S, Finset.coe_filter, Finset.mem_univ, true_and] at hz hz'
    apply hz₀ t ht
    have e1 := hdep' t z z₀ hz
    have e2 := hdep' t z' z₀ hz'
    calc symA τ φ o t a + symB τ φ o t z₀ = symA τ φ o t a + symB τ φ o t z := by rw [e1]
      _ = symA τ φ o t b + symB τ φ o t z' := he
      _ = symA τ φ o t b + symB τ φ o t z₀ := by rw [e2]
  have hcard : S.card = Nat.card πm.ker := by
    rw [← Nat.card_eq_finsetCard]
    refine Nat.card_congr
      { toFun := fun y => ⟨y.1 - z₀, by
          have := (Finset.mem_filter.1 y.2).2
          rw [AddMonoidHom.mem_ker, map_sub, this, sub_self]⟩
        invFun := fun k => ⟨k.1 + z₀, Finset.mem_filter.2 ⟨Finset.mem_univ _, by
          rw [map_add, AddMonoidHom.mem_ker.1 k.2, zero_add]⟩⟩
        left_inv := fun y => by ext; simp
        right_inv := fun k => by ext; simp }
  have hle : Nat.card πm.ker ≤ alphaW (linG (symA τ φ o) (symB τ φ o)) W :=
    hcard ▸ card_le_alphaW _ W S hS
  have hrange : Nat.card πm.range ≤ Fintype.card Q ^ Ω.card := by
    calc Nat.card πm.range ≤ Nat.card (Ω → Q) := Nat.card_le_card_of_injective _ Subtype.val_injective
      _ = _ := by rw [Nat.card_fun, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
          Fintype.card_coe]
  have hZ : Nat.card πm.ker * Nat.card πm.range = Fintype.card ({j // j ∉ τ} → Q) := by
    rw [← AddSubgroup.index_ker, AddSubgroup.card_mul_index, Nat.card_eq_fintype_card]
  have hk : (0 : ℝ) < Nat.card πm.ker := by exact_mod_cast Nat.card_pos
  have hA : (0 : ℝ) < alphaW (linG (symA τ φ o) (symB τ φ o)) W := by exact_mod_cast hpos
  rw [← Real.log_pow]
  apply Real.log_le_log (div_pos (by exact_mod_cast Fintype.card_pos) hA)
  rw [div_le_iff₀ hA, ← hZ]
  push_cast
  calc (Nat.card πm.ker : ℝ) * Nat.card πm.range ≤
        (alphaW (linG (symA τ φ o) (symB τ φ o)) W : ℝ) * Fintype.card Q ^ Ω.card := by
        apply mul_le_mul (by exact_mod_cast hle) (by exact_mod_cast hrange) (by positivity) (by positivity)
    _ = _ := by ring

end SymCap

/-! ### Walk counts of the selected rule -/

section Counts

variable {ι Q : Type*} [AddCommGroup ι] [DecidableEq ι] [CommRing Q] (e p : ι)

/-- The indicator of `j = p + z e`. -/
def ind (j : ι) (z : ℤ) : Q := if j = p + z • e then 1 else 0

/-- `cnt n j = Σ_{k ≤ n} [j = p + (n − 2k) e]`: the current slot at `j` after `n` steps of the
selected rule from a unit current-slot value at `p`. -/
def cnt (n : ℕ) (j : ι) : Q := ∑ k ∈ Finset.range (n + 1), ind (Q := Q) e p j ((n : ℤ) - 2 * k)

theorem ind_add (j : ι) (z : ℤ) : ind (Q := Q) e p (j + e) z = ind e p j (z - 1) := by
  have key : p + (z - 1) • e = (p + z • e) - e := by rw [sub_smul, one_smul]; abel
  unfold ind
  by_cases hj : j + e = p + z • e
  · rw [if_pos hj, if_pos]; rw [key, ← hj]; abel
  · rw [if_neg hj, if_neg]; intro h'; apply hj; rw [h', key]; abel

theorem ind_sub (j : ι) (z : ℤ) : ind (Q := Q) e p (j - e) z = ind e p j (z + 1) := by
  have key : p + (z + 1) • e = (p + z • e) + e := by rw [add_smul, one_smul]; abel
  unfold ind
  by_cases hj : j - e = p + z • e
  · rw [if_pos hj, if_pos]; rw [key, ← hj]; abel
  · rw [if_neg hj, if_neg]; intro h'; apply hj; rw [h', key]; abel

/-- Two-step peeling: `cnt (n + 2) = cnt n + [end + (n + 2)] + [end − (n + 2)]`. -/
theorem cnt_two (n : ℕ) (j : ι) :
    cnt (Q := Q) e p (n + 2) j = cnt e p n j + ind e p j ((n + 2 : ℕ) : ℤ) + ind e p j (-((n + 2 : ℕ) : ℤ)) := by
  simp only [cnt]
  rw [Finset.sum_range_succ, Finset.sum_range_succ']
  have h1 : ∀ k : ℕ, ((n + 2 : ℕ) : ℤ) - 2 * ((k + 1 : ℕ) : ℤ) = (n : ℤ) - 2 * k := by
    intro k; push_cast; ring
  have h3 : (n : ℤ) - 2 * ((n + 1 : ℕ) : ℤ) = -((n + 2 : ℕ) : ℤ) := by push_cast; ring
  simp only [h1, Nat.cast_zero, mul_zero, sub_zero]
  rw [h3]

theorem cnt_rec (n : ℕ) (j : ι) :
    cnt (Q := Q) e p (n + 2) j = cnt e p (n + 1) (j + e) + cnt e p (n + 1) (j - e) - cnt e p n j := by
  have a : cnt (Q := Q) e p (n + 1) (j + e) = cnt e p n j + ind e p j (-((n + 2 : ℕ) : ℤ)) := by
    simp only [cnt, ind_add]
    rw [Finset.sum_range_succ (n := n + 1)]
    congr 1
    · refine Finset.sum_congr rfl fun k _ => ?_
      congr 1; push_cast; ring
    · congr 1; push_cast; ring
  have b : cnt (Q := Q) e p (n + 1) (j - e) + ind e p j (-((n + 2 : ℕ) : ℤ)) = cnt e p (n + 2) j := by
    simp only [cnt, ind_sub]
    rw [Finset.sum_range_succ (n := n + 2)]
    congr 1
    · refine Finset.sum_congr rfl fun k _ => ?_
      congr 1; push_cast; ring
    · congr 1; push_cast; ring
  rw [a, ← b]; ring

theorem cnt_one (j : ι) : cnt (Q := Q) e p 1 j = cnt e p 0 (j + e) + cnt e p 0 (j - e) := by
  simp only [cnt, ind_add, ind_sub, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num
  ring

theorem spike_cnt (v : Q) (j : ι) : spike p v j = (0, v * cnt (Q := Q) e p 0 j) := by
  simp only [spike, cnt, ind, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, Nat.cast_zero,
    mul_zero, sub_zero, zero_smul, add_zero]
  by_cases hj : j = p <;> simp [hj] <;> rfl

/-- The selected rule from a unit current-slot value at `p`: walk counts. -/
theorem spike_evol (v : Q) (t : ℕ) : ∀ j : ι,
    (gstep e (1 : Q) 1 0)^[t + 1] (spike p v) j = (v * cnt e p t j, v * cnt e p (t + 1) j) := by
  induction t with
  | zero =>
    intro j
    rw [Function.iterate_one]
    simp only [gstep, spike_cnt e p v, cnt_one e p]
    ext <;> simp; ring
  | succ t ih =>
    intro j
    rw [Function.iterate_succ_apply']
    simp only [gstep, ih, cnt_rec e p t j]
    ext <;> simp; ring

end Counts

/-! ### RR2: feasibility on the ring -/

section RingFeas

variable {Q : Type*} [CommRing Q]

/-- The ring of `2h` sites, holder at `0`, antipodal target at `h`; the target block `A_t`. -/
def RAt (h : ℕ) (t : ℕ) : Q × Q →+ Q × Q where
  toFun w := (gstep (1 : ZMod (2 * h)) (1 : Q) 1 0)^[t]
    (fun j => if j = ((h : ℕ) : ZMod (2 * h)) then w else 0) 0
  map_zero' := by
    have : (fun j : ZMod (2 * h) => if j = ((h : ℕ) : ZMod (2 * h)) then (0 : Q × Q) else 0) = 0 := by
      funext j; split_ifs <;> rfl
    rw [this, giter_zero]; rfl
  map_add' x y := by
    have : (fun j : ZMod (2 * h) => if j = ((h : ℕ) : ZMod (2 * h)) then x + y else 0) =
        (fun j => if j = ((h : ℕ) : ZMod (2 * h)) then x else 0) +
          (fun j => if j = ((h : ℕ) : ZMod (2 * h)) then y else 0) := by
      funext j; simp only [Pi.add_apply]; split_ifs <;> simp
    rw [this, giter_add]; rfl

/-- `u_n`: the holder's current-slot coefficient of the target's current slot after `n` steps. -/
def ucnt (h : ℕ) (n : ℕ) : Q := cnt (Q := Q) (1 : ZMod (2 * h)) ((h : ℕ) : ZMod (2 * h)) n 0

theorem RAt_two (h : ℕ) (t : ℕ) (w : Q × Q) :
    RAt h (t + 2) w = (ucnt h (t + 1) * w.2 - ucnt h t * w.1, ucnt h (t + 2) * w.2 - ucnt h (t + 1) * w.1) := by
  show (gstep (1 : ZMod (2 * h)) (1 : Q) 1 0)^[t + 1 + 1] _ 0 = _
  rw [pair_eq, giter_add, Pi.add_apply, Function.iterate_succ_apply (n := t + 1) (x := pspike _ _), gstep_pspike,
    spike_evol, spike_evol]
  simp only [ucnt, Prod.mk_add_mk]
  ext <;> simp <;> ring

theorem zmod_cond (h : ℕ) (z : ℤ) :
    ((0 : ZMod (2 * h)) = ((h : ℕ) : ZMod (2 * h)) + z • (1 : ZMod (2 * h))) ↔ (2 * (h : ℤ)) ∣ (h + z) := by
  rw [zsmul_one, eq_comm, ← Int.cast_natCast, ← Int.cast_add, ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast; rfl

theorem ucnt_zero (h : ℕ) (hh : 0 < h) : ucnt (Q := Q) h 0 = 0 := by
  simp only [ucnt, cnt, ind, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  rw [if_neg]
  rw [zmod_cond]; intro hd
  have := Int.le_of_dvd (by omega) hd
  omega

/-- The closed form of the walk count: `m_n = ⌊(n + h)/2h⌋` when `n ≡ h (mod 2)`, else `0`. -/
def mN (h n : ℕ) : ℕ := if n % 2 = h % 2 then (n + h) / (2 * h) else 0

theorem divstep (x D : ℕ) (hD : 0 < D) (hDe : 2 ∣ D) (hx : 2 ∣ x) :
    (x + 2) / D = x / D + if D ∣ x + 2 then 1 else 0 := by
  have h1 := Nat.div_add_mod x D
  have h2 := Nat.mod_lt x hD
  have h3 : (x % D) % 2 = x % 2 := Nat.mod_mod_of_dvd x hDe
  obtain ⟨a, ha⟩ := hDe
  obtain ⟨b, hb⟩ := hx
  have hx2 : x + 2 = (x % D + 2) + D * (x / D) := by omega
  by_cases hr : x % D + 2 = D
  · have hd : D ∣ x + 2 := ⟨x / D + 1, by rw [mul_add, mul_one]; omega⟩
    rw [if_pos hd, hx2, Nat.add_mul_div_left _ _ hD, hr, Nat.div_self hD]; ring
  · have hlt : x % D + 2 < D := by omega
    have hd : ¬ D ∣ x + 2 := by
      intro hd; rw [hx2] at hd
      have := Nat.le_of_dvd (by omega) ((Nat.dvd_add_left (dvd_mul_right D _)).1 hd)
      omega
    rw [if_neg hd, hx2, Nat.add_mul_div_left _ _ hD, Nat.div_eq_of_lt hlt]; simp

theorem ind0 (h : ℕ) (z : ℤ) :
    ind (Q := Q) (1 : ZMod (2 * h)) ((h : ℕ) : ZMod (2 * h)) 0 z = if 2 * (h : ℤ) ∣ h + z then 1 else 0 := by
  unfold ind
  by_cases hc : 2 * (h : ℤ) ∣ h + z
  · rw [if_pos ((zmod_cond h z).2 hc), if_pos hc]
  · rw [if_neg (fun h' => hc ((zmod_cond h z).1 h')), if_neg hc]

theorem cond_neg (h : ℕ) (z : ℤ) : 2 * (h : ℤ) ∣ h + -z ↔ 2 * (h : ℤ) ∣ h + z := by
  rw [show (h : ℤ) + z = 2 * h - (h + -z) by ring, dvd_sub_right (dvd_refl _)]

theorem cond_nat (h n : ℕ) : 2 * (h : ℤ) ∣ h + ((n : ℕ) : ℤ) ↔ 2 * h ∣ n + h := by
  rw [show (h : ℤ) + n = ((n + h : ℕ) : ℤ) by push_cast; ring,
    show 2 * (h : ℤ) = ((2 * h : ℕ) : ℤ) by push_cast; ring]
  exact Int.natCast_dvd_natCast

theorem ucnt_two (h n : ℕ) :
    ucnt (Q := Q) h (n + 2) = ucnt h n + 2 * (if 2 * h ∣ n + 2 + h then 1 else 0) := by
  simp only [ucnt]
  rw [cnt_two, ind0, ind0]
  simp only [cond_neg, cond_nat]
  split_ifs <;> ring

theorem ucnt_one (h : ℕ) : ucnt (Q := Q) h 1 = 2 * (if 2 * h ∣ 1 + h then 1 else 0) := by
  have e : ucnt (Q := Q) h 1 = ind (Q := Q) (1 : ZMod (2 * h)) ((h : ℕ) : ZMod (2 * h)) 0 ((1 : ℕ) : ℤ) +
      ind (Q := Q) (1 : ZMod (2 * h)) ((h : ℕ) : ZMod (2 * h)) 0 (-((1 : ℕ) : ℤ)) := by
    simp only [ucnt, cnt, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
    norm_num
  rw [e, ind0, ind0]
  simp only [cond_neg, cond_nat]
  split_ifs <;> ring

theorem mN_zero (h : ℕ) (hh : 0 < h) : mN h 0 = 0 := by
  unfold mN; split_ifs
  · exact Nat.div_eq_of_lt (by omega)
  · rfl

theorem mN_one (h : ℕ) (hh : 0 < h) : mN h 1 = if 2 * h ∣ 1 + h then 1 else 0 := by
  unfold mN
  rcases Nat.lt_or_ge h 2 with h1 | h2
  · have : h = 1 := by omega
    subst this; decide
  · have hnd : ¬ 2 * h ∣ 1 + h := fun hd => by have := Nat.le_of_dvd (by omega) hd; omega
    rw [if_neg hnd]
    split_ifs
    · exact Nat.div_eq_of_lt (by omega)
    · rfl

theorem mN_two (h : ℕ) (hh : 0 < h) (n : ℕ) :
    mN h (n + 2) = mN h n + if 2 * h ∣ n + 2 + h then 1 else 0 := by
  unfold mN
  by_cases hp : n % 2 = h % 2
  · rw [if_pos (by omega), if_pos hp, show n + 2 + h = (n + h) + 2 by ring,
      divstep _ _ (by omega) (dvd_mul_right 2 h) (by omega)]
  · rw [if_neg (by omega), if_neg hp, if_neg]
    intro hd; have := dvd_trans (dvd_mul_right 2 h) hd; omega

/-- **RR2, the counts are even:** `u_n = 2 m_n`, `m_n = ⌊(n + h)/2h⌋` when `n ≡ h (mod 2)`, else
`0`, over any commutative ring. -/
theorem counts_even (h : ℕ) (hh : 0 < h) (n : ℕ) : ucnt (Q := Q) h n = ((2 * mN h n : ℕ) : Q) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => rw [ucnt_zero h hh, mN_zero h hh]; simp
    | 1, _ => rw [ucnt_one, mN_one h hh]; split_ifs <;> simp
    | n + 2, ih => rw [ucnt_two, ih n (by omega), mN_two h hh]; push_cast; split_ifs <;> ring

theorem ucnt_par (h : ℕ) (hh : 0 < h) (n : ℕ) (hn : n % 2 ≠ h % 2) : ucnt (Q := Q) h n = 0 := by
  rw [counts_even h hh, mN, if_neg hn]; simp

/-- **RR2, general ring, both directions.** For `t + 2 ≥ 2`, `A_{t+2}` is invertible iff
`u_{t+1}` is a unit when `t + 1 ≡ h (mod 2)`, and iff `u_t` and `u_{t+2}` are units otherwise. -/
theorem feas_iff (h : ℕ) (hh : 0 < h) (t : ℕ) :
    Function.Bijective (RAt (Q := Q) h (t + 2)) ↔
      if (t + 1) % 2 = h % 2 then IsUnit (ucnt (Q := Q) h (t + 1))
      else IsUnit (ucnt (Q := Q) h t) ∧ IsUnit (ucnt (Q := Q) h (t + 2)) := by
  split_ifs with hp
  · have h0 : ucnt (Q := Q) h t = 0 := ucnt_par h hh t (by omega)
    have h2 : ucnt (Q := Q) h (t + 2) = 0 := ucnt_par h hh (t + 2) (by omega)
    constructor
    · intro hb
      obtain ⟨w, hw⟩ := hb.2 (1, 0)
      rw [RAt_two, h0, h2, Prod.mk.injEq] at hw
      exact IsUnit.of_mul_eq_one w.2 (by simpa using hw.1)
    · rintro ⟨u, hu⟩
      refine Function.bijective_iff_has_inverse.2 ⟨fun y => (-(↑u⁻¹ * y.2), ↑u⁻¹ * y.1), ?_, ?_⟩
      · intro w; rw [RAt_two, h0, h2, ← hu]; ext <;> simp
      · intro y; rw [RAt_two, h0, h2, ← hu]; ext <;> simp
  · have h1 : ucnt (Q := Q) h (t + 1) = 0 := ucnt_par h hh (t + 1) hp
    constructor
    · intro hb
      obtain ⟨w, hw⟩ := hb.2 (1, 1)
      rw [RAt_two, h1, Prod.mk.injEq] at hw
      exact ⟨IsUnit.of_mul_eq_one (-w.1) (by simpa using hw.1),
        IsUnit.of_mul_eq_one w.2 (by simpa using hw.2)⟩
    · rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
      refine Function.bijective_iff_has_inverse.2 ⟨fun y => (-(↑a⁻¹ * y.1), ↑b⁻¹ * y.2), ?_, ?_⟩
      · intro w; rw [RAt_two, h1, ← ha, ← hb]; ext <;> simp
      · intro y; rw [RAt_two, h1, ← ha, ← hb]; ext <;> simp

/-- **RR2 (⇐).** -/
theorem feasible_of_units (h : ℕ) (hh : 0 < h) (t : ℕ)
    (hu : if (t + 1) % 2 = h % 2 then IsUnit (ucnt (Q := Q) h (t + 1))
      else IsUnit (ucnt (Q := Q) h t) ∧ IsUnit (ucnt (Q := Q) h (t + 2))) :
    Function.Bijective (RAt (Q := Q) h (t + 2)) := (feas_iff h hh t).2 hu

/-- **RR2 (⇒).** -/
theorem units_of_feasible (h : ℕ) (hh : 0 < h) (t : ℕ) (hb : Function.Bijective (RAt (Q := Q) h (t + 2))) :
    if (t + 1) % 2 = h % 2 then IsUnit (ucnt (Q := Q) h (t + 1))
      else IsUnit (ucnt (Q := Q) h t) ∧ IsUnit (ucnt (Q := Q) h (t + 2)) := (feas_iff h hh t).1 hb

/-- Times `0` and `1` are infeasible over a nontrivial ring. -/
theorem ring_small (h : ℕ) (hh : 0 < h) [Nontrivial Q] (t : ℕ) (ht : t < 2) :
    ¬ Function.Bijective (RAt (Q := Q) h t) := by
  have hne : (0 : ZMod (2 * h)) ≠ ((h : ℕ) : ZMod (2 * h)) := by
    intro h0; rw [eq_comm, ZMod.natCast_eq_zero_iff] at h0
    have := Nat.le_of_dvd hh h0; omega
  intro hb
  have hz : RAt (Q := Q) h t (1, 0) = 0 := by
    interval_cases t
    · simp [RAt, hne]
    · simp only [RAt, AddMonoidHom.coe_mk, ZeroHom.coe_mk, Function.iterate_one, gstep, if_neg hne]
      ext <;> simp <;> split_ifs <;> simp
  have := hb.1 (hz.trans (map_zero _).symm)
  simp at this

end RingFeas

/-! ### RR2 over `ZMod q` -/

section RingPrime

theorem q_dvd_div (h q n : ℕ) (hh : 0 < h) (hq : 0 < q) :
    q ∣ (n + h) / (2 * h) ↔ n % (2 * h * q) < h ∨ 2 * h * q - h ≤ n % (2 * h * q) := by
  have hN : 0 < 2 * h * q := by positivity
  have e1 := Nat.div_add_mod n (2 * h * q)
  have e2 := Nat.mod_lt n hN
  have e3 : 2 * h * q * (n / (2 * h * q)) = 2 * h * (q * (n / (2 * h * q))) := by ring
  have e4 : 2 * h * q = 2 * (h * q) := by ring
  have hx : n + h = (n % (2 * h * q) + h) + 2 * h * (q * (n / (2 * h * q))) := by omega
  rw [hx, Nat.add_mul_div_left _ _ (by omega), Nat.dvd_add_left (Dvd.intro _ rfl)]
  have hy0 : (n % (2 * h * q) + h) / (2 * h) = 0 ↔ n % (2 * h * q) < h := by
    rw [Nat.div_eq_zero_iff]; omega
  have hyq : q ≤ (n % (2 * h * q) + h) / (2 * h) ↔ 2 * h * q - h ≤ n % (2 * h * q) := by
    rw [Nat.le_div_iff_mul_le (by omega), show q * (2 * h) = 2 * (h * q) by ring]; omega
  have hyle : (n % (2 * h * q) + h) / (2 * h) ≤ q := by
    have := (Nat.div_lt_iff_lt_mul (k := 2 * h) (x := n % (2 * h * q) + h) (y := q + 1) (by omega)).2
      (by rw [show (q + 1) * (2 * h) = 2 * (h * q) + 2 * h by ring]; omega)
    omega
  constructor
  · intro hd
    by_cases hy : (n % (2 * h * q) + h) / (2 * h) = 0
    · exact Or.inl (hy0.1 hy)
    · exact Or.inr (hyq.1 (Nat.le_of_dvd (Nat.pos_of_ne_zero hy) hd))
  · rintro (hr | hr)
    · rw [hy0.2 hr]; exact dvd_zero q
    · rw [le_antisymm hyle (hyq.2 hr)]

theorem mod_pred (T N : ℕ) (hN : 0 < N) (hT : 1 ≤ T) :
    (T - 1) % N = if T % N = 0 then N - 1 else T % N - 1 := by
  have h1 := Nat.div_add_mod T N
  have h2 := Nat.mod_lt T hN
  split_ifs with hr
  · rcases Nat.eq_zero_or_pos (T / N) with h0 | h0
    · rw [h0, mul_zero] at h1; omega
    · obtain ⟨s, hs⟩ : ∃ s, T / N = s + 1 := ⟨T / N - 1, by omega⟩
      rw [hs, Nat.mul_succ] at h1
      rw [show T - 1 = (N - 1) + N * s by omega, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  · rw [show T - 1 = (T % N - 1) + N * (T / N) by omega, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega)]

theorem unit_two_mul_iff (q : ℕ) [hq : Fact q.Prime] (hq2 : q ≠ 2) (m : ℕ) :
    IsUnit (((2 * m : ℕ) : ZMod q)) ↔ ¬ q ∣ m := by
  rw [ZMod.isUnit_iff_coprime, Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hq.out,
    Nat.Prime.dvd_mul hq.out]
  have : ¬ q ∣ 2 := fun hd => hq2 ((Nat.prime_dvd_prime_iff_eq hq.out Nat.prime_two).1 hd)
  tauto

theorem ucnt_unit_prime (q : ℕ) [Fact q.Prime] (hq2 : q ≠ 2) (h : ℕ) (hh : 0 < h) (n : ℕ) :
    IsUnit (ucnt (Q := ZMod q) h n) ↔ n % 2 = h % 2 ∧ ¬ q ∣ (n + h) / (2 * h) := by
  rw [counts_even h hh, unit_two_mul_iff q hq2, mN]
  split_ifs with hp
  · simp [hp]
  · simp [hp]

/-- **RR2, odd prime `q`.** On the ring of `L = 2h` sites over `ZMod q`, `A_T` is invertible iff
`T mod qL ∈ [L/2 + 1, qL − L/2 − 1]`. -/
theorem run_iff (q : ℕ) [hq : Fact q.Prime] (hq2 : q ≠ 2) (h : ℕ) (hh : 0 < h) (T : ℕ) :
    Function.Bijective (RAt (Q := ZMod q) h T) ↔
      h + 1 ≤ T % (2 * h * q) ∧ T % (2 * h * q) ≤ 2 * h * q - h - 1 := by
  have hq3 : 3 ≤ q := by have := hq.out.two_le; omega
  haveI : Fact (1 < q) := ⟨by omega⟩
  have hNpos : 0 < 2 * h * q := by positivity
  have hdvd : 2 ∣ 2 * h * q := ⟨h * q, by ring⟩
  have hN2 : (2 * h * q) % 2 = 0 := Nat.mod_eq_zero_of_dvd hdvd
  have hN6 : 6 ≤ 2 * h * q := by nlinarith
  have hr2 : ∀ x, (x % (2 * h * q)) % 2 = x % 2 := fun x => Nat.mod_mod_of_dvd x hdvd
  have hlt := Nat.mod_lt T hNpos
  rcases Nat.lt_or_ge T 2 with hT | hT
  · rw [Nat.mod_eq_of_lt (show T < 2 * h * q by omega)]
    constructor
    · intro hb; exact absurd hb (ring_small h hh T hT)
    · intro hc; omega
  obtain ⟨t, rfl⟩ : ∃ t, T = t + 2 := ⟨T - 2, by omega⟩
  have hp1 := mod_pred (t + 2) _ hNpos (by omega)
  have hp2 := mod_pred (t + 1) _ hNpos (by omega)
  rw [show t + 2 - 1 = t + 1 by omega] at hp1
  rw [show t + 1 - 1 = t by omega] at hp2
  have hd0 := q_dvd_div h q t hh (by omega)
  have hd1 := q_dvd_div h q (t + 1) hh (by omega)
  have hd2 := q_dvd_div h q (t + 2) hh (by omega)
  have r0 := hr2 t
  have r1 := hr2 (t + 1)
  have r2 := hr2 (t + 2)
  have m0 := Nat.mod_lt t hNpos
  have m1 := Nat.mod_lt (t + 1) hNpos
  rw [feas_iff h hh t]
  split_ifs with hp
  · rw [ucnt_unit_prime q hq2 h hh, hd1]
    split_ifs at hp1 <;> constructor <;> intro hc <;> omega
  · rw [ucnt_unit_prime q hq2 h hh, ucnt_unit_prime q hq2 h hh, hd0, hd2]
    split_ifs at hp1 hp2 <;> constructor <;> intro hc <;> omega

/-- **RR2 prime (⇐).** -/
theorem run_of_mem (q : ℕ) [Fact q.Prime] (hq2 : q ≠ 2) (h : ℕ) (hh : 0 < h) (T : ℕ)
    (hT : T % (2 * h * q) ∈ Set.Icc (h + 1) (2 * h * q - h - 1)) :
    Function.Bijective (RAt (Q := ZMod q) h T) := (run_iff q hq2 h hh T).2 hT

/-- **RR2 prime (⇒).** -/
theorem mem_of_run (q : ℕ) [Fact q.Prime] (hq2 : q ≠ 2) (h : ℕ) (hh : 0 < h) (T : ℕ)
    (hb : Function.Bijective (RAt (Q := ZMod q) h T)) :
    T % (2 * h * q) ∈ Set.Icc (h + 1) (2 * h * q - h - 1) := (run_iff q hq2 h hh T).1 hb

/-- **RR2, interval for prime `q`.** Within one period `[0, qL)` the feasible times form one
interval. -/
theorem run_interval_of_prime (q : ℕ) [Fact q.Prime] (hq2 : q ≠ 2) (h : ℕ) (hh : 0 < h) :
    ∃ a b : ℕ, ∀ T < 2 * h * q, Function.Bijective (RAt (Q := ZMod q) h T) ↔ a ≤ T ∧ T ≤ b :=
  ⟨h + 1, 2 * h * q - h - 1, fun T hT => by rw [run_iff q hq2 h hh T, Nat.mod_eq_of_lt hT]⟩

theorem ucnt_unit_coprime (q : ℕ) (h : ℕ) (hh : 0 < h) (n : ℕ) :
    IsUnit (ucnt (Q := ZMod q) h n) ↔ Nat.Coprime (2 * mN h n) q := by
  rw [counts_even h hh, ZMod.isUnit_iff_coprime]

/-- **RR2, gap for composite `q`.** For every odd composite `q`, the feasible times in one period
are not an interval: `T₁ < T₂ < T₃ < qL` with `T₁`, `T₃` feasible and `T₂` not (`T₁ = L/2 + 1`,
`T₂ = pL − L/2 + 1` for the least prime factor `p`, `T₃ = qL − L/2 − 1`). -/
theorem run_gap_of_composite (q : ℕ) (hq1 : 1 < q) (hodd : q % 2 = 1) (hnp : ¬ q.Prime) (h : ℕ)
    (hh : 0 < h) :
    ∃ T₁ T₂ T₃ : ℕ, T₁ < T₂ ∧ T₂ < T₃ ∧ T₃ < 2 * h * q ∧
      Function.Bijective (RAt (Q := ZMod q) h T₁) ∧ ¬ Function.Bijective (RAt (Q := ZMod q) h T₂) ∧
      Function.Bijective (RAt (Q := ZMod q) h T₃) := by
  set p := q.minFac
  have hpp : p.Prime := Nat.minFac_prime (by omega)
  have hpq : p ∣ q := Nat.minFac_dvd q
  have hplt : p < q := (Nat.not_prime_iff_minFac_lt (by omega)).1 hnp
  have hp2 := hpp.two_le
  have hpodd : p % 2 = 1 := by
    by_contra hc
    have : 2 ∣ q := dvd_trans (Nat.dvd_of_mod_eq_zero (by omega)) hpq
    omega
  have hq3 : p + 2 ≤ q := by omega
  have hA : 2 * h ≤ h * p := by nlinarith
  have hB : h * p + 2 * h ≤ h * q := by nlinarith
  have hC : 3 * h ≤ h * q := by nlinarith
  have hN : 2 * h * q = 2 * (h * q) := by ring
  have c2 : Nat.Coprime 2 q := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 (by omega)
  refine ⟨(h - 1) + 2, (2 * (h * p) - h - 1) + 2, (2 * (h * q) - h - 3) + 2, by omega, by omega,
    by omega, ?_, ?_, ?_⟩
  · rw [feas_iff h hh, if_pos (by omega), ucnt_unit_coprime q h hh]
    have : mN h (h - 1 + 1) = 1 := by
      unfold mN
      rw [if_pos (by omega), show h - 1 + 1 + h = 2 * h * 1 by omega, Nat.mul_div_cancel_left _ (by omega)]
    rw [this, mul_one]; exact c2
  · rw [feas_iff h hh, if_pos (by omega), ucnt_unit_coprime q h hh]
    have : mN h (2 * (h * p) - h - 1 + 1) = p := by
      unfold mN
      rw [if_pos (by omega), show 2 * (h * p) - h - 1 + 1 + h = 2 * h * p by rw [mul_assoc]; omega,
        Nat.mul_div_cancel_left _ (by omega)]
    rw [this]
    intro hc
    have := Nat.eq_one_of_dvd_coprimes hc (dvd_mul_left p 2) hpq
    omega
  · rw [feas_iff h hh, if_pos (by omega), ucnt_unit_coprime q h hh]
    have hq1' : (q - 1) * (2 * h) + 2 * h = 2 * (h * q) := by
      obtain ⟨r, rfl⟩ : ∃ r, q = r + 1 := ⟨q - 1, by omega⟩
      simp only [Nat.add_sub_cancel]; ring
    have : mN h (2 * (h * q) - h - 3 + 1) = q - 1 := by
      unfold mN
      rw [if_pos (by omega)]
      apply Nat.div_eq_of_lt_le
      · omega
      · rw [Nat.sub_add_cancel (by omega), show q * (2 * h) = 2 * (h * q) by ring]; omega
    rw [this]
    have cq : Nat.Coprime (q - 1) q := by
      have := (Nat.coprime_add_self_right (m := q - 1) (n := 1)).2 (Nat.coprime_one_right _)
      rwa [show 1 + (q - 1) = q by omega] at this
    exact Nat.Coprime.mul c2 cq

end RingPrime

end RetRing
