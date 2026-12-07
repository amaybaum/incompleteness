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

end RetRing
