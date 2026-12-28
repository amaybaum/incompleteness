import OIBridge.CellsDim
import OIBridge.CellsLimits

/-! # Laws of a group beside anything, and contacts at chosen places

`Law Z b`: a one-to-one law on the group `b`, together with what it does when `b` is linked to any
further group `s`. A coherent contact is such a law on a pair (`Law.ofContact`, `Law.toContact`).
Such laws can be composed, undone (`inv`), carried to other places (`conj`, `wide`), taken to a limit
(`lim`), and a part that always returns to a given unlinked state can be dropped (`drop`). -/
namespace OIBridge.Cells
namespace World
open Filter Topology
variable {W : World}
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

namespace Labels
variable (Z : W.Labels)

theorem re {s t : Tree} {σ τ : s.L ≃ t.L} (h : ∀ i, σ i = τ i) (x) : Z.rel s t σ x = Z.rel s t τ x := by
  rw [Equiv.ext h]
theorem rr {s t p : Tree} (σ : s.L ≃ t.L) (τ : t.L ≃ p.L) (x) :
    Z.rel t p τ (Z.rel s t σ x) = Z.rel s p (σ.trans τ) x := Z.rel_trans ..
theorem rid {s : Tree} {σ : s.L ≃ s.L} (h : ∀ i, σ i = i) (x) : Z.rel s s σ x = x := by
  rw [Z.re (τ := Equiv.refl _) h, Z.rel_refl]

/-- `s (t p)` seen as `(s t) p` -/
abbrev asc (s t p : Tree) : W.E ((Tree.node s (.node t p)).sys W) ≃ₗ[ℝ] W.E ((Tree.node (.node s t) p).sys W) :=
  Z.rel (.node s (.node t p)) (.node (.node s t) p) (Equiv.sumAssoc _ _ _).symm
/-- `(s t) p` seen as `s (t p)` -/
abbrev csa (s t p : Tree) : W.E ((Tree.node (.node s t) p).sys W) ≃ₗ[ℝ] W.E ((Tree.node s (.node t p)).sys W) :=
  Z.rel (.node (.node s t) p) (.node s (.node t p)) (Equiv.sumAssoc _ _ _)
/-- the last two parts exchanged -/
def midσ (s t p : Tree) : (Tree.node (.node s t) p).L ≃ (Tree.node (.node s p) t).L :=
  (Equiv.sumAssoc _ _ _).trans (((Equiv.refl _).sumCongr (Equiv.sumComm _ _)).trans
    (Equiv.sumAssoc _ _ _).symm)
/-- `(s t) p` seen as `(s p) t` -/
abbrev mid (s t p : Tree) : W.E ((Tree.node (.node s t) p).sys W) ≃ₗ[ℝ] W.E ((Tree.node (.node s p) t).sys W) :=
  Z.rel _ _ (midσ s t p)
/-- the two parts exchanged -/
abbrev com (s t : Tree) : W.E ((Tree.node s t).sys W) ≃ₗ[ℝ] W.E ((Tree.node t s).sys W) :=
  Z.rel (.node s t) (.node t s) (Equiv.sumComm _ _)

theorem mid_mid (s t p : Tree) (z) : Z.mid s p t (Z.mid s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro ((_ | _) | _) <;> rfl) z
theorem asc_csa (s t p : Tree) (z) : Z.asc s t p (Z.csa s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro ((_ | _) | _) <;> rfl) z
theorem csa_asc (s t p : Tree) (z) : Z.csa s t p (Z.asc s t p z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro (_ | (_ | _)) <;> rfl) z
theorem com_com (s t : Tree) (z) : Z.com t s (Z.com s t z) = z := by
  rw [Z.rr]; exact Z.rid (by rintro (_ | _) <;> rfl) z

theorem csa_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.csa s t p (W.prod (W.prod x y) z) = W.prod x (W.prod y z) := Z.rel_assoc s t p x y z
theorem asc_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.asc s t p (W.prod x (W.prod y z)) = W.prod (W.prod x y) z := by
  rw [← Z.csa_prod, Z.asc_csa]
theorem com_prod {s t : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) :
    Z.com s t (W.prod x y) = W.prod y x := Z.rel_comm s t x y

theorem mid_prod {s t p : Tree} (x : W.E (s.sys W)) (y : W.E (t.sys W)) (z : W.E (p.sys W)) :
    Z.mid s t p (W.prod (W.prod x y) z) = W.prod (W.prod x z) y := by
  rw [← Z.asc_prod x z y, ← Z.rel_comm t p y z]
  have h := Z.rel_prod s (.node t p) s (.node p t) (Equiv.refl _) (Equiv.sumComm _ _) x (W.prod y z)
  rw [Z.rel_refl] at h
  rw [← h, ← Z.rel_assoc s t p, Z.rr, Z.rr]
  exact Z.re (by rintro ((_ | _) | _) <;> rfl) _

/-! ### Readings after regrouping -/

theorem joint_eq {s t p : Tree} (e : W.Read (t.sys W)) (r : W.Read (p.sys W))
    (z : W.E ((Tree.node s (.node t p)).sys W)) :
    W.condR (W.joint e r) z = W.condR e (W.condR r (Z.asc s t p z)) := by
  rw [← Z.cond_assoc]; exact congrArg _ (Z.csa_asc s t p z).symm

theorem one_eq {s t p : Tree} (z : W.E ((Tree.node s (.node t p)).sys W)) :
    W.condR (W.one ((Tree.node t p).sys W)) z = W.condR (W.one _) (W.condR (W.one _) (Z.asc s t p z)) := by
  rw [← Z.one_assoc]; exact congrArg _ (Z.csa_asc s t p z).symm

theorem cond_mid {s t p : Tree} (r : W.Read (t.sys W)) (q : W.Read (p.sys W))
    (z : W.E ((Tree.node (.node s t) p).sys W)) :
    W.condR q (W.condR r (Z.mid s t p z)) = W.condR r (W.condR q z) := by
  refine Eq.trans ?_ (W.mid_cond r q z)
  exact congrArg _ (congrArg _ (Z.rel_mid s t p z))

/-- the last part alone -/
theorem marg_mid {s t p : Tree} (z : W.E ((Tree.node (.node s t) p).sys W)) :
    W.condL (W.one ((Tree.node s t).sys W)) z = W.condL (W.one (s.sys W)) (W.condR (W.one _) (Z.mid s t p z)) :=
  (W.mid_marg z).trans (congrArg _ (congrArg _ (Z.rel_mid s t p z).symm))

/-- a separate part stays separate when another part is read -/
theorem cond_mid_prod {s t p : Tree} (r : W.Read (t.sys W)) (x : W.E ((Tree.node s t).sys W)) (y : W.E (p.sys W)) :
    W.condR r (Z.mid s t p (W.prod x y)) = W.prod (W.condR r x) y := by
  rw [← W.mid_prod]; exact congrArg _ (Z.rel_mid s t p _)

include Z in
/-- every one-cell reading acts like a choice of one reading on each cell -/
theorem fam (t : Tree) (r : W.Read (t.sys W)) (hr : W.Local r) :
    ∃ f : t.L → W.Read W.cell, ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)),
      W.condR r z = W.condR (t.fam W f) z := by
  have key : ∀ {S} (r : W.Read S), W.Local r → ∀ t (h : S = t.sys W), ∃ f : t.L → W.Read W.cell,
      ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)), W.condR (h ▸ r : W.Read (t.sys W)) z = W.condR (t.fam W f) z := by
    intro S r hr
    induction hr with
    | one s =>
      intro t h; subst h
      induction t with
      | leaf => exact ⟨fun _ => W.one _, fun _ _ => rfl⟩
      | node a b h1 h2 =>
        obtain ⟨f, hf⟩ := h1; obtain ⟨g, hg⟩ := h2
        exact ⟨Sum.elim f g, fun s z => (Z.one_eq z).trans ((congrArg _ (hg (.node s a) _)).trans
          ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
    | cell r => intro t h; obtain rfl := Z.groups.1 (a₁ := .leaf) (a₂ := t) h; exact ⟨fun _ => r, fun _ _ => rfl⟩
    | @joint s t e r _ _ ih1 ih2 =>
      intro p h
      obtain ⟨a, rfl⟩ := Z.groups.2 s
      obtain ⟨b, rfl⟩ := Z.groups.2 t
      obtain rfl := Z.groups.1 (a₁ := .node a b) (a₂ := p) h
      obtain ⟨f, hf⟩ := ih1 a rfl; obtain ⟨g, hg⟩ := ih2 b rfl
      exact ⟨Sum.elim f g, fun s z => (Z.joint_eq _ _ z).trans ((congrArg _ (hg (.node s a) _)).trans
        ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
  exact key r hr t rfl

theorem cond_rel {s s' t : Tree} (σ : s.L ≃ s'.L) {r : W.Read (t.sys W)} (hr : W.Local r) (z) :
    W.condR r (Z.rel (.node s t) (.node s' t) (Equiv.sumCongr σ (Equiv.refl _)) z) =
      Z.rel s s' σ (W.condR r z) := by
  obtain ⟨f, hf⟩ := Z.fam t r hr
  rw [hf, hf]; exact Z.fam_rel s t s' t σ (Equiv.refl _) f z

end Labels

/-- A state of a group that is linked to nothing whenever the group is in it. -/
structure Rigid (c : Tree) (ζ : W.E (c.sys W)) : Prop where
  mem : ζ ∈ W.Ω _
  split : ∀ (t : Tree) (x : W.E ((Tree.node t c).sys W)), x ∈ W.Ω _ → W.condL (W.one _) x = ζ →
    ∃ σ ∈ W.Ω (t.sys W), x = W.prod σ ζ

theorem Rigid.sharp (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) : Rigid (W := W) .leaf a :=
  ⟨ha.1, fun _ _ hx h => hU.right hx ha h⟩

variable (Z : W.Labels)

include Z in
/-- two separate sharp cells -/
theorem Rigid.pair (X : W.Exact) (hU : W.Unlinked) {y z : W.V} (hy : W.Sharp y) (hz : W.Sharp z) :
    Rigid (W := W) .two (W.prod y z) := by
  refine ⟨W.prod_mem hy.1 hz.1, fun t x hx h => ?_⟩
  obtain ⟨u, rfl⟩ : ∃ u, x = Z.csa t .leaf .leaf u := ⟨Z.asc t .leaf .leaf x, (Z.csa_asc _ _ _ _).symm⟩
  have hu : u ∈ W.Ω _ := (Z.rel_mem _ _ _ _).1 hx
  have key : ∀ e r : W.Read W.cell, W.u _ (W.condR e (W.condR r u)) = W.val e y * W.val r z := fun e r => by
    rw [← Z.cond_assoc t .leaf .leaf e r u, ← W.val_one, ← W.val_joint']
    refine (congrArg (W.val (W.joint e r)) h).trans ?_
    rw [W.val_joint, W.condR_prod, map_smul, smul_eq_mul, mul_comm]
  have uone : ∀ (s : Tree) (z : W.E ((Tree.node s .leaf).sys W)), z ∈ W.Ω _ → W.u _ (W.condR (W.one _) z) = W.u _ z :=
    fun s z hz => by rw [W.Ω_unit (W.condR_one_mem hz), W.Ω_unit hz]
  have uone' : ∀ (s : Tree) (z : W.E ((Tree.node s .leaf).sys W)), W.u _ (W.condR (W.one _) z) = W.u _ z :=
    fun s z => LinearMap.congr_fun (ext_states (f := W.u _ ∘ₗ W.condR (W.one _)) (uone s)) z
  have h1 : W.condL (W.one _) u = z := by
    refine X.yes_only hz _ (W.condL_one_mem hu) ?_
    rw [W.val_joint', W.val_one]
    refine (uone' t _).symm.trans ((key _ _).trans ?_)
    rw [X.yes hz, W.val_one, W.Ω_unit hy.1, one_mul]
  obtain ⟨σ, hσ, rfl⟩ := hU.right hu hz h1
  have h2 : W.condL (W.one _) σ = y := by
    refine X.yes_only hy _ (W.condL_one_mem hσ) ?_
    rw [W.val_joint', W.val_one]
    have := key (X.e y) (W.one _)
    rwa [X.yes hy, W.val_one, W.Ω_unit hz.1, one_mul, W.condR_prod, W.val_one, W.Ω_unit hz.1, one_smul] at this
  obtain ⟨τ, hτ, rfl⟩ := hU.right hσ hy h2
  exact ⟨τ, hτ, Z.rel_assoc t .leaf .leaf τ y z⟩

/-! ## Laws of a group beside anything -/

/-- A one-to-one law on the group `b`, also when `b` is linked to a further group `s`. It acts on `b` only. -/
structure Law (b : Tree) where
  L0 : W.E (b.sys W) ≃ₗ[ℝ] W.E (b.sys W)
  mem0 : ∀ x, L0 x ∈ W.Ω _ ↔ x ∈ W.Ω _
  L : ∀ s : Tree, W.E ((Tree.node b s).sys W) ≃ₗ[ℝ] W.E ((Tree.node b s).sys W)
  mem : ∀ s x, L s x ∈ W.Ω _ ↔ x ∈ W.Ω _
  nat : ∀ s (r : W.Read (s.sys W)), W.Local r → ∀ z, W.condR r (L s z) = L0 (W.condR r z)
  move : ∀ (s t : Tree) (τ : s.L ≃ t.L) z,
    L t (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) z) =
      Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) (L s z)
  part : ∀ (s t : Tree) (r : W.Read (t.sys W)), W.Local r → ∀ z,
    W.condR r (Z.asc b s t (L (.node s t) z)) = L s (W.condR r (Z.asc b s t z))

/-! ### Limits of laws -/
section limit
variable {s : W.Sys} (U : Ultrafilter ℕ)

/-- One-to-one laws that keep the states have a limit of the same kind along every ultrafilter. -/
theorem lim_equiv (f : ℕ → W.E s ≃ₗ[ℝ] W.E s) (h : ∀ k x, f k x ∈ W.Ω s ↔ x ∈ W.Ω s) :
    ∃ g : W.E s ≃ₗ[ℝ] W.E s, (∀ x, g x ∈ W.Ω s ↔ x ∈ W.Ω s) ∧
      (∀ x, Tendsto (fun k => f k x) U (𝓝 (g x))) ∧ ∀ x, Tendsto (fun k => (f k).symm x) U (𝓝 (g.symm x)) :=
  Repeat.exists_equiv U (W.Ω_compact s) (W.Ω_span s) f h

theorem lim_through {s t : W.Sys} (l : W.E s →ₗ[ℝ] W.E t) {v : ℕ → W.E s} {w : W.E s}
    (hv : Tendsto v U (𝓝 w)) : Tendsto (fun k => l (v k)) U (𝓝 (l w)) :=
  (l.continuous_of_finiteDimensional.tendsto w).comp hv
end limit

namespace Law
variable {Z} {b c : Tree}

/-- **Limits of laws are laws.** -/
theorem lim (U : Ultrafilter ℕ) (M : ℕ → Law Z b) : ∃ N : Law Z b,
    (∀ x, Tendsto (fun k => (M k).L0 x) U (𝓝 (N.L0 x))) ∧
    ∀ s x, Tendsto (fun k => (M k).L s x) U (𝓝 (N.L s x)) := by
  obtain ⟨g, hg, l1, -⟩ := lim_equiv U (fun k => (M k).L0) fun k => (M k).mem0
  choose f hf l2 l3 using fun s : Tree => lim_equiv U (fun k => (M k).L s) fun k => (M k).mem s
  refine ⟨⟨g, hg, f, hf, fun s r hr z => ?_, fun s t τ z => ?_, fun s t r hr z => ?_⟩, l1, l2⟩
  · refine tendsto_nhds_unique (lim_through U (W.condR r) (l2 s z)) ?_
    simp only [(M _).nat s r hr]; exact l1 _
  · refine tendsto_nhds_unique (l2 t _) ?_
    simp only [(M _).move s t τ]
    exact lim_through U (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ)).toLinearMap (l2 s z)
  · refine tendsto_nhds_unique (lim_through U (W.condR r ∘ₗ (Z.asc b s t).toLinearMap) (l2 _ z)) ?_
    change Tendsto (fun k => W.condR r (Z.asc b s t ((M k).L (.node s t) z))) _ _
    simp only [(M _).part s t r hr]; exact l2 _ _

/-- nothing happens -/
def one : Law Z b where
  L0 := LinearEquiv.refl ℝ _
  mem0 _ := Iff.rfl
  L _ := LinearEquiv.refl ℝ _
  mem _ _ := Iff.rfl
  nat _ _ _ _ := rfl
  move _ _ _ _ := rfl
  part _ _ _ _ _ := rfl

/-- first `M`, then `N` -/
def comp (N M : Law Z b) : Law Z b where
  L0 := M.L0.trans N.L0
  mem0 x := (N.mem0 _).trans (M.mem0 x)
  L s := (M.L s).trans (N.L s)
  mem s x := (N.mem s _).trans (M.mem s x)
  nat s r hr z := by simp only [LinearEquiv.trans_apply]; rw [N.nat s r hr, M.nat s r hr]
  move s t τ z := by simp only [LinearEquiv.trans_apply]; rw [M.move, N.move]
  part s t r hr z := by simp only [LinearEquiv.trans_apply]; rw [N.part s t r hr, M.part s t r hr]

/-- the law undone -/
def inv (M : Law Z b) : Law Z b where
  L0 := M.L0.symm
  mem0 x := by rw [← M.mem0]; simp
  L s := (M.L s).symm
  mem s x := by rw [← M.mem]; simp
  nat s r hr z := by rw [LinearEquiv.eq_symm_apply, ← M.nat s r hr, LinearEquiv.apply_symm_apply]
  move s t τ z := by rw [LinearEquiv.symm_apply_eq, M.move, LinearEquiv.apply_symm_apply]
  part s t r hr z := by rw [LinearEquiv.eq_symm_apply, ← M.part s t r hr, LinearEquiv.apply_symm_apply]

/-- the law `k` times -/
def pow (M : Law Z b) : ℕ → Law Z b
  | 0 => one
  | k + 1 => M.comp (M.pow k)

/-- the same law, with the cells of the group listed in another way -/
def conj (M : Law Z b) (π : b.L ≃ c.L) : Law Z c where
  L0 := (Z.rel c b π.symm).trans (M.L0.trans (Z.rel b c π))
  mem0 x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem0, Z.rel_mem]
  L s := (Z.rel (.node c s) (.node b s) (Equiv.sumCongr π.symm (Equiv.refl _))).trans
    ((M.L s).trans (Z.rel (.node b s) (.node c s) (Equiv.sumCongr π (Equiv.refl _))))
  mem s x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem, Z.rel_mem]
  nat s r hr z := by
    simp only [LinearEquiv.trans_apply]; rw [Z.cond_rel _ hr, M.nat s r hr, Z.cond_rel _ hr]
  move s t τ z := by
    simp only [LinearEquiv.trans_apply]
    have h := M.move s t τ (Z.rel (.node c s) (.node b s) (Equiv.sumCongr π.symm (Equiv.refl _)) z)
    have h2 := congrArg (Z.rel (.node b t) (.node c t) (Equiv.sumCongr π (Equiv.refl _))) h
    refine Eq.trans ?_ (h2.trans ?_)
    · exact congrArg (fun q => Z.rel (.node b t) (.node c t) (Equiv.sumCongr π (Equiv.refl _)) (M.L t q)) (by
        rw [Z.rr, Z.rr]; exact Z.re (by rintro (_ | _) <;> rfl) _)
    · rw [Z.rr, Z.rr]; exact Z.re (by rintro (_ | _) <;> rfl) _
  part s t r hr z := by
    simp only [LinearEquiv.trans_apply]
    have h := M.part s t r hr (Z.rel (.node c (.node s t)) (.node b (.node s t)) (Equiv.sumCongr π.symm (Equiv.refl _)) z)
    have e : ∀ w, Z.asc c s t (Z.rel (.node b (.node s t)) (.node c (.node s t)) (Equiv.sumCongr π (Equiv.refl _)) w) =
        Z.rel (.node (.node b s) t) (.node (.node c s) t) (Equiv.sumCongr (Equiv.sumCongr π (Equiv.refl _)) (Equiv.refl _))
          (Z.asc b s t w) := fun w => by
      rw [Z.rr, Z.rr]; exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _
    have e' : Z.asc b s t (Z.rel (.node c (.node s t)) (.node b (.node s t)) (Equiv.sumCongr π.symm (Equiv.refl _)) z) =
        Z.rel (.node (.node c s) t) (.node (.node b s) t) (Equiv.sumCongr (Equiv.sumCongr π.symm (Equiv.refl _)) (Equiv.refl _))
          (Z.asc c s t z) := by
      rw [Z.rr, Z.rr]; exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _
    rw [e, Z.cond_rel _ hr, h, e', Z.cond_rel _ hr]

/-- the law on `b` as a law on the larger group `b c` -/
def wide (M : Law Z b) (c : Tree) : Law Z (.node b c) where
  L0 := M.L c
  mem0 := M.mem c
  L s := (Z.csa b c s).trans ((M.L (.node c s)).trans (Z.asc b c s))
  mem s x := by simp only [LinearEquiv.trans_apply]; rw [Z.rel_mem, M.mem, Z.rel_mem]
  nat s r hr z := by
    simp only [LinearEquiv.trans_apply]; rw [M.part c s r hr, Z.asc_csa]
  move s t τ z := by
    simp only [LinearEquiv.trans_apply]
    have h := M.move (.node c s) (.node c t) (Equiv.sumCongr (Equiv.refl _) τ) (Z.csa b c s z)
    have h2 := congrArg (Z.asc b c t) h
    refine Eq.trans ?_ (h2.trans ?_)
    · exact congrArg (fun q => Z.asc b c t (M.L (.node c t) q)) (by
        rw [Z.rr, Z.rr]; exact Z.re (by rintro ((_ | _) | _) <;> rfl) _)
    · rw [Z.rr, Z.rr]; exact Z.re (by rintro (_ | (_ | _)) <;> rfl) _
  part s t r hr z := by
    simp only [LinearEquiv.trans_apply]
    have h1 := M.part (.node c s) t r hr (Z.rel (.node b (.node c (.node s t))) (.node b (.node (.node c s) t))
      (Equiv.sumCongr (Equiv.refl _) (Equiv.sumAssoc _ _ _).symm) (Z.csa b c (.node s t) z))
    rw [M.move (.node c (.node s t)) (.node (.node c s) t) (Equiv.sumAssoc _ _ _).symm] at h1
    have h2 := congrArg (Z.asc b c s) h1
    rw [← Z.cond_rel _ hr] at h2
    refine Eq.trans ?_ (h2.trans ?_)
    · simp only [Z.rr]; congr 1; exact Z.re (by rintro (_ | (_ | (_ | _))) <;> rfl) _
    · rw [← Z.cond_rel _ hr]; simp only [Z.rr]
      congr 3; exact Z.re (by rintro ((_ | _) | (_ | _)) <;> rfl) _

/-- a fresh cell that isn't touched stays separate -/
theorem on_prod (X : W.Exact) (hU : W.Unlinked) (M : Law Z b) (x : W.E (b.sys W)) (y : W.V) :
    M.L .leaf (W.prod x y) = W.prod (M.L0 x) y := by
  have hs : ∀ y, W.Sharp y → (M.L .leaf).toLinearMap ∘ₗ (W.prod (s := b.sys W) (t := W.cell)).flip y =
      (W.prod (s := b.sys W) (t := W.cell)).flip y ∘ₗ M.L0.toLinearMap := fun y hy => ext_states fun x hx => by
    change M.L .leaf (W.prod x y) = W.prod (M.L0 x) y
    have hm := (M.mem .leaf _).2 (W.prod_mem hx hy.1)
    have n := fun r : W.Read W.cell => M.nat .leaf r (.cell r) (W.prod x y)
    have h1 : W.condL (W.one _) (M.L .leaf (W.prod x y)) = y := by
      refine X.yes_only hy _ (W.condL_one_mem hm) ?_
      rw [W.val_joint']
      refine (congrArg _ (n _)).trans ?_
      rw [W.condR_prod, X.yes hy, one_smul, W.val_one, W.Ω_unit ((M.mem0 _).2 hx)]
    obtain ⟨σ, hσ, h2⟩ := hU.right hm hy h1
    have h3 := n (W.one _)
    rw [W.condR_prod, W.val_one, W.Ω_unit hy.1, one_smul] at h3
    rw [← h3, h2, W.condR_prod, W.val_one, W.Ω_unit hy.1, one_smul]
  exact LinearMap.congr_fun (Dim.ext_sharp X (f := (M.L .leaf).toLinearMap ∘ₗ W.prod x) (h := W.prod (M.L0 x))
    fun y hy => LinearMap.congr_fun (hs y hy) x) y

/-! ### Dropping a helper that returns -/

/-- the law with a helper started in `ζ`, helper ignored afterwards -/
noncomputable def dropMap (M : Law Z (.node b c)) (ζ : W.E (c.sys W)) (s : Tree) :
    W.E ((Tree.node b s).sys W) →ₗ[ℝ] W.E ((Tree.node b s).sys W) :=
  W.condR (W.one _) ∘ₗ (Z.mid b c s).toLinearMap ∘ₗ (M.L s).toLinearMap ∘ₗ (Z.mid b s c).toLinearMap ∘ₗ
    (W.prod (s := (Tree.node b s).sys W) (t := c.sys W)).flip ζ
noncomputable def dropMap0 (M : Law Z (.node b c)) (ζ : W.E (c.sys W)) : W.E (b.sys W) →ₗ[ℝ] W.E (b.sys W) :=
  W.condR (W.one _) ∘ₗ M.L0.toLinearMap ∘ₗ (W.prod (s := b.sys W) (t := c.sys W)).flip ζ

theorem dropMap_apply (M : Law Z (.node b c)) (ζ : W.E (c.sys W)) (s : Tree) (z) :
    M.dropMap ζ s z = W.condR (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ)))) := rfl
theorem dropMap0_apply (M : Law Z (.node b c)) (ζ : W.E (c.sys W)) (z) :
    M.dropMap0 ζ z = W.condR (W.one _) (M.L0 (W.prod z ζ)) := rfl

/-- the helper, started in `ζ`, always ends in `ζ1` -/
def Back (M : Law Z (.node b c)) (ζ ζ1 : W.E (c.sys W)) : Prop :=
  ∀ x ∈ W.Ω (b.sys W), W.condL (W.one _) (M.L0 (W.prod x ζ)) = ζ1

section drop
variable {M : Law Z (.node b c)} {ζ ζ1 : W.E (c.sys W)} (h0 : Rigid c ζ) (h1 : Rigid c ζ1) (h : M.Back ζ ζ1)

include h0 h1 h
theorem drop0_eq (z) : M.L0 (W.prod z ζ) = W.prod (M.dropMap0 ζ z) ζ1 := by
  have : M.L0.toLinearMap ∘ₗ (W.prod (s := b.sys W) (t := c.sys W)).flip ζ =
      (W.prod (s := b.sys W) (t := c.sys W)).flip ζ1 ∘ₗ M.dropMap0 ζ := ext_states fun x hx => by
    change M.L0 (W.prod x ζ) = W.prod (M.dropMap0 ζ x) ζ1
    obtain ⟨σ, hσ, e⟩ := h1.split b _ ((M.mem0 _).2 (W.prod_mem hx h0.mem)) (h x hx)
    rw [dropMap0_apply, e]; exact congrArg (fun q => W.prod q ζ1) (margL_prod σ h1.mem).symm
  exact LinearMap.congr_fun this z

theorem drop_eq (s : Tree) (z) :
    Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ))) = W.prod (M.dropMap ζ s z) ζ1 := by
  have : (Z.mid b c s).toLinearMap ∘ₗ (M.L s).toLinearMap ∘ₗ (Z.mid b s c).toLinearMap ∘ₗ
      (W.prod (s := (Tree.node b s).sys W) (t := c.sys W)).flip ζ =
      (W.prod (s := (Tree.node b s).sys W) (t := c.sys W)).flip ζ1 ∘ₗ M.dropMap ζ s := ext_states fun x hx => by
    change Z.mid b c s (M.L s (Z.mid b s c (W.prod x ζ))) = W.prod (M.dropMap ζ s x) ζ1
    have hm : Z.mid b c s (M.L s (Z.mid b s c (W.prod x ζ))) ∈ W.Ω _ :=
      (Z.rel_mem _ _ _ _).2 ((M.mem _ _).2 ((Z.rel_mem _ _ _ _).2 (W.prod_mem hx h0.mem)))
    obtain ⟨σ, hσ, e⟩ := h1.split (.node b s) _ hm (by
      refine (Z.marg_mid _).trans ?_
      rw [Z.mid_mid, M.nat s _ (.one _), Z.cond_mid_prod]
      exact h _ (W.condR_one_mem hx))
    rw [dropMap_apply, e]; exact congrArg (fun q => W.prod q ζ1) (margL_prod σ h1.mem).symm
  exact LinearMap.congr_fun this z

theorem drop_back (s : Tree) (z) : M.inv.dropMap ζ1 s (M.dropMap ζ s z) = z := by
  rw [dropMap_apply, ← drop_eq h0 h1 h, Z.mid_mid]
  change W.condR _ (Z.mid b c s ((M.L s).symm (M.L s _))) = _
  rw [LinearEquiv.symm_apply_apply, Z.mid_mid]; exact margL_prod z h0.mem

theorem drop0_back (z) : M.inv.dropMap0 ζ1 (M.dropMap0 ζ z) = z := by
  rw [dropMap0_apply, ← drop0_eq h0 h1 h]
  change W.condR _ (M.L0.symm (M.L0 _)) = _
  rw [LinearEquiv.symm_apply_apply]; exact margL_prod z h0.mem

omit h1 h in
theorem dropMap_mem (s : Tree) {z} (hz : z ∈ W.Ω _) : M.dropMap ζ s z ∈ W.Ω _ :=
  W.condR_one_mem (s := (Tree.node b s).sys W) (t := c.sys W)
    (x := Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ))))
    ((Z.rel_mem (.node (.node b c) s) (.node (.node b s) c) _ _).2 ((M.mem s _).2
      ((Z.rel_mem (.node (.node b s) c) (.node (.node b c) s) _ _).2 (W.prod_mem hz h0.mem))))
omit h1 h in
theorem dropMap0_mem {z} (hz : z ∈ W.Ω _) : M.dropMap0 ζ z ∈ W.Ω _ :=
  W.condR_one_mem ((M.mem0 _).2 (W.prod_mem hz h0.mem))

variable (h' : M.inv.Back ζ1 ζ)
include h'

/-- **A helper that always returns can be dropped.** -/
noncomputable def drop : Law Z b where
  L0 := LinearEquiv.ofLinearMap (M.dropMap0 ζ) (M.inv.dropMap0 ζ1)
    (LinearMap.ext fun z => drop0_back (M := M.inv) h1 h0 h' z) (LinearMap.ext fun z => drop0_back h0 h1 h z)
  mem0 x := ⟨fun hx => by
    have := dropMap0_mem (M := M.inv) h1 (z := M.dropMap0 ζ x) hx
    rwa [drop0_back h0 h1 h] at this, fun hx => dropMap0_mem h0 hx⟩
  L s := LinearEquiv.ofLinearMap (M.dropMap ζ s) (M.inv.dropMap ζ1 s)
    (LinearMap.ext fun z => drop_back (M := M.inv) h1 h0 h' s z) (LinearMap.ext fun z => drop_back h0 h1 h s z)
  mem s x := ⟨fun hx => by
    have := dropMap_mem (M := M.inv) h1 s (z := M.dropMap ζ s x) hx
    rwa [drop_back h0 h1 h] at this, fun hx => dropMap_mem h0 s hx⟩
  nat s r hr z := by
    change W.condR r (W.condR (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ))))) =
      W.condR (W.one _) (M.L0 (W.prod (W.condR r z) ζ))
    rw [Z.cond_mid, M.nat s r hr, Z.cond_mid_prod]
  move s t τ z := by
    change W.condR (W.one _) (Z.mid b c t (M.L t (Z.mid b t c (W.prod (Z.rel (.node b s) (.node b t) _ z) ζ)))) =
      Z.rel (.node b s) (.node b t) _ (W.condR (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ)))))
    rw [← Z.cond_rel _ (.one _)]
    have e := Z.rel_prod (.node b s) c (.node b t) c (Equiv.sumCongr (Equiv.refl _) τ) (Equiv.refl _) z ζ
    rw [Z.rel_refl] at e
    have e2 : Z.mid b t c (W.prod (Z.rel (.node b s) (.node b t) (Equiv.sumCongr (Equiv.refl _) τ) z) ζ) =
        Z.rel (.node (.node b c) s) (.node (.node b c) t) (Equiv.sumCongr (Equiv.refl _) τ)
          (Z.mid b s c (W.prod z ζ)) := by
      rw [← e, Z.rr, Z.rr]; exact Z.re (by rintro ((_ | _) | _) <;> rfl) _
    rw [e2, M.move, Z.rr, Z.rr]
    exact congrArg _ (Z.re (by rintro ((_ | _) | _) <;> rfl) _)
  part s t r hr z := by
    change W.condR r (Z.asc b s t (W.condR (W.one _) (Z.mid b c (.node s t)
        (M.L (.node s t) (Z.mid b (.node s t) c (W.prod z ζ)))))) =
      W.condR (W.one _) (Z.mid b c s (M.L s (Z.mid b s c (W.prod (W.condR r (Z.asc b s t z)) ζ))))
    have e := Z.rel_prod (.node b (.node s t)) c (.node (.node b s) t) c (Equiv.sumAssoc _ _ _).symm (Equiv.refl _) z ζ
    rw [Z.rel_refl] at e
    have e1 : Z.mid b s c (W.prod (W.condR r (Z.asc b s t z)) ζ) =
        W.condR r (Z.asc (.node b c) s t (Z.mid b (.node s t) c (W.prod z ζ))) := by
      rw [← Z.cond_mid_prod, ← Z.cond_rel _ hr, ← e, Z.rr, Z.rr, Z.rr]
      exact congrArg _ (Z.re (by rintro ((_ | (_ | _)) | _) <;> rfl) _)
    rw [e1, ← M.part s t r hr]
    generalize M.L (.node s t) (Z.mid b (.node s t) c (W.prod z ζ)) = v
    rw [← Z.cond_rel _ hr, ← Z.cond_rel _ (.one _)]
    rw [← Z.cond_mid]
    refine congrArg _ (congrArg _ ?_)
    rw [Z.rr, Z.rr, Z.rr]
    exact Z.re (by rintro ((_ | _) | (_ | _)) <;> rfl) _

theorem drop_L0 (z) : M.L0 (W.prod z ζ) = W.prod ((drop h0 h1 h h').L0 z) ζ1 := drop0_eq h0 h1 h z
theorem drop_L (s : Tree) (z) : Z.mid b c s (M.L s (Z.mid b s c (W.prod z ζ))) =
    W.prod ((drop h0 h1 h h').L s z) ζ1 := drop_eq h0 h1 h s z
end drop

/-! ### Contacts -/

/-- a coherent contact as a law of a pair -/
def ofContact (C : W.Contact) (hC : Coherent Z C) : Law Z .two where
  L0 := C.g
  mem0 := C.g_mem
  L s := C.ext (s.sys W)
  mem s := C.ext_mem _
  nat s := C.natural _
  move := hC.move
  part := hC.part

/-- a law of a pair as a coherent contact -/
theorem toContact (M : Law Z .two) :
    ∃ C : W.Contact, Coherent Z C ∧ C.g = M.L0 ∧ ∀ s : Tree, C.ext (s.sys W) = M.L s := by
  obtain ⟨f, hf⟩ : ∃ f : ∀ R, W.E (W.comp (W.comp W.cell W.cell) R) ≃ₗ[ℝ] W.E (W.comp (W.comp W.cell W.cell) R),
      ∀ t : Tree, f (t.sys W) = M.L t := by
    refine ⟨fun R => (Z.groups.2 R).choose_spec ▸ M.L (Z.groups.2 R).choose, fun t => ?_⟩
    have : ∀ t' (h : t'.sys W = t.sys W),
        (h ▸ M.L t' : W.E (W.comp (W.comp W.cell W.cell) (t.sys W)) ≃ₗ[ℝ] W.E (W.comp (W.comp W.cell W.cell) (t.sys W))) =
          M.L t := by
      intro t' h; obtain rfl := Z.groups.1 h; rfl
    exact this _ _
  refine ⟨{ g := M.L0, g_mem := M.mem0, ext := f, ext_mem := ?_, natural := ?_ }, ⟨?_, ?_⟩, rfl, hf⟩
  · intro R; obtain ⟨t, rfl⟩ := Z.groups.2 R; rw [hf]; exact M.mem t
  · intro R; obtain ⟨t, rfl⟩ := Z.groups.2 R; rw [hf]; exact M.nat t
  · intro _ _ τ z; simp only [hf]; exact M.move _ _ τ z
  · intro _ _ r hr z
    have := M.part _ _ r hr z
    rw [← hf, ← hf] at this; exact this

end Law
end World
end OIBridge.Cells
