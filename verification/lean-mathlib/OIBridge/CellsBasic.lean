import Mathlib

/-!
# Cells, pairs and records: the frame and the six principles

A finite-dimensional system is described in the usual homogeneous form: a real vector space `E s`,
a normalised convex body of states `Ω s` that spans it, and a unit functional `u s` that is `1` on
all states. "Affine in the state" then reads "linear on `E s`".
-/

namespace OIBridge.Cells

/-- The frame. `comp s t` is the system made of `s` and `t`; `condR r` and `condL r` give the
unnormalised state of the other part when the reading `r` gives its result. -/
structure World where
  Sys : Type
  cell : Sys
  comp : Sys → Sys → Sys
  E : Sys → Type
  [normed : ∀ s, NormedAddCommGroup (E s)]
  [space : ∀ s, NormedSpace ℝ (E s)]
  [finite : ∀ s, FiniteDimensional ℝ (E s)]
  /-- total probability -/
  u : ∀ s, E s →ₗ[ℝ] ℝ
  /-- normalised states -/
  Ω : ∀ s, Set (E s)
  Ω_unit : ∀ {s x}, x ∈ Ω s → u s x = 1
  Ω_nonempty : ∀ s, (Ω s).Nonempty
  Ω_convex : ∀ s, Convex ℝ (Ω s)
  Ω_compact : ∀ s, IsCompact (Ω s)
  Ω_span : ∀ s, Submodule.span ℝ (Ω s) = ⊤
  /-- independent preparation -/
  prod : ∀ {s t}, E s →ₗ[ℝ] E t →ₗ[ℝ] E (comp s t)
  prod_mem : ∀ {s t x y}, x ∈ Ω s → y ∈ Ω t → prod x y ∈ Ω (comp s t)
  /-- readings, each with one chosen result; `val` is the probability of that result -/
  Read : Sys → Type
  val : ∀ {s}, Read s → E s →ₗ[ℝ] ℝ
  val_nonneg : ∀ {s} (r : Read s) {x}, x ∈ Ω s → 0 ≤ val r x
  /-- the trivial reading: ignore the system -/
  one : ∀ s, Read s
  val_one : ∀ s, val (one s) = u s
  /-- the opposite result of the same reading -/
  compl : ∀ {s}, Read s → Read s
  val_compl : ∀ {s} (r : Read s), val (compl r) = u s - val r
  condR : ∀ {s t}, Read t → E (comp s t) →ₗ[ℝ] E s
  condL : ∀ {s t}, Read s → E (comp s t) →ₗ[ℝ] E t
  condR_mem : ∀ {s t} (r : Read t) {x}, x ∈ Ω (comp s t) → ∃ p : ℝ, 0 ≤ p ∧ ∃ y ∈ Ω s, condR r x = p • y
  condL_mem : ∀ {s t} (r : Read s) {x}, x ∈ Ω (comp s t) → ∃ p : ℝ, 0 ≤ p ∧ ∃ y ∈ Ω t, condL r x = p • y
  condR_one_mem : ∀ {s t x}, x ∈ Ω (comp s t) → condR (one t) x ∈ Ω s
  condL_one_mem : ∀ {s t x}, x ∈ Ω (comp s t) → condL (one s) x ∈ Ω t
  /-- reading one part does not change the statistics of the other -/
  condR_compl : ∀ {s t} (r : Read t) (x : E (comp s t)), condR (compl r) x = condR (one t) x - condR r x
  condL_compl : ∀ {s t} (r : Read s) (x : E (comp s t)), condL (compl r) x = condL (one s) x - condL r x
  condR_prod : ∀ {s t} (r : Read t) (x : E s) (y : E t), condR r (prod x y) = val r y • x
  condL_prod : ∀ {s t} (r : Read s) (x : E s) (y : E t), condL r (prod x y) = val r x • y
  /-- both parts read: the order of description does not matter -/
  joint : ∀ {s t}, Read s → Read t → Read (comp s t)
  val_joint : ∀ {s t} (e : Read s) (r : Read t) (x : E (comp s t)), val (joint e r) x = val e (condR r x)
  val_joint' : ∀ {s t} (e : Read s) (r : Read t) (x : E (comp s t)), val r (condL e x) = val e (condR r x)
  /-- regrouping: `(s t) p` seen as `(s p) t` -/
  mid : ∀ {s t p}, E (comp (comp s t) p) ≃ₗ[ℝ] E (comp (comp s p) t)
  mid_mem : ∀ {s t p} (z : E (comp (comp s t) p)), mid z ∈ Ω (comp (comp s p) t) ↔ z ∈ Ω (comp (comp s t) p)
  mid_cond : ∀ {s t p} (r : Read t) (q : Read p) (z : E (comp (comp s t) p)),
    condR q (condR r (mid z)) = condR r (condR q z)
  mid_prod : ∀ {s t p} (r : Read t) (x : E (comp s t)) (y : E p),
    condR r (mid (prod x y)) = prod (condR r x) y
  mid_marg : ∀ {s t p} (z : E (comp (comp s t) p)),
    condL (one (comp s t)) z = condL (one s) (condR (one t) (mid z))

attribute [instance] World.normed World.space World.finite

namespace World
variable (W : World)

/-- the state space of one cell -/
abbrev V := W.E W.cell
/-- the body of one cell -/
abbrev K : Set W.V := W.Ω W.cell
/-- the space of a pair of like cells -/
abbrev P := W.E (W.comp W.cell W.cell)

/-- a sharp state: a state in the boundary of the body of a cell -/
def Sharp (a : W.V) : Prop := a ∈ W.K ∧ a ∈ intrinsicFrontier ℝ W.K

/-- readings made of one-cell readings -/
inductive Local : ∀ {s}, W.Read s → Prop
  | one (s) : Local (W.one s)
  | cell (r : W.Read W.cell) : Local r
  | joint {s t} (e : W.Read s) (r : W.Read t) : Local e → Local r → Local (W.joint e r)

/-- A contact of a cell (first) with a like partner (second) that can be undone, also when the pair
is linked to any further system `R`. The field `natural` is principle 5 for contacts: given any
result of one-cell readings on `R`, the contact acts on the state of the pair as it acts on a pair
by itself. -/
structure Contact where
  g : W.P ≃ₗ[ℝ] W.P
  g_mem : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _
  ext : ∀ R, W.E (W.comp (W.comp W.cell W.cell) R) ≃ₗ[ℝ] W.E (W.comp (W.comp W.cell W.cell) R)
  ext_mem : ∀ R x, ext R x ∈ W.Ω _ ↔ x ∈ W.Ω _
  natural : ∀ R (r : W.Read R), W.Local r → ∀ z, W.condR r (ext R z) = g (W.condR r z)

/-- Principle 1, exact questions. -/
structure Exact where
  not_segment : ∀ p q, W.K ≠ segment ℝ p q
  c : W.V
  /-- the question that belongs to a sharp state -/
  e : W.V → W.Read W.cell
  yes : ∀ {a}, W.Sharp a → W.val (e a) a = 1
  yes_only : ∀ {a}, W.Sharp a → ∀ x ∈ W.K, W.val (e a) x = 1 → x = a
  /-- the opposite state `2c - a` is sharp and the only one with a certain "no" -/
  opp_sharp : ∀ {a}, W.Sharp a → W.Sharp ((2 : ℝ) • c - a)
  no : ∀ {a}, W.Sharp a → W.val (e a) ((2 : ℝ) • c - a) = 0
  no_only : ∀ {a}, W.Sharp a → ∀ x ∈ W.K, W.val (e a) x = 0 → x = (2 : ℝ) • c - a

variable {W}

/-- Principle 2, a record of the question of `a`. -/
structure Record (X : W.Exact) (a : W.V) extends W.Contact where
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (g x)) = W.val (X.e a) (W.condR (W.one _) x)
  /-- the start state of the partner that records, and the reading afterwards -/
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (g (W.prod ((2 : ℝ) • X.c - a) r))) = 0
  /-- the start state of the partner that makes no record -/
  w : W.V
  w_sharp : W.Sharp w
  none : W.condL (W.one _) (g (W.prod a w)) = W.condL (W.one _) (g (W.prod ((2 : ℝ) • X.c - a) w))

/-- Principle 3, a sharp cell is linked to nothing (the cell may stand first or last). -/
structure Unlinked (W : World) : Prop where
  left : ∀ {R} {x : W.E (W.comp W.cell R)} {a}, x ∈ W.Ω _ → W.Sharp a →
    W.condR (W.one R) x = a → ∃ y ∈ W.Ω R, x = W.prod a y
  right : ∀ {R} {x : W.E (W.comp R W.cell)} {a}, x ∈ W.Ω _ → W.Sharp a →
    W.condL (W.one R) x = a → ∃ y ∈ W.Ω R, x = W.prod y a

namespace Record
variable {X : W.Exact} {a : W.V} (G : Record X a)

/-- the partner after the contact, started in the state without a record -/
def z : W.V := W.condL (W.one _) (G.g (W.prod a G.w))

/-- contact with a partner in `y`, partner discarded; free cell -/
noncomputable def fwd (y : W.V) : W.V →ₗ[ℝ] W.V :=
  W.condR (W.one _) ∘ₗ G.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y

/-- the contact run backwards with a partner in `y`, partner discarded; free cell -/
noncomputable def bwd (y : W.V) : W.V →ₗ[ℝ] W.V :=
  W.condR (W.one _) ∘ₗ G.g.symm.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y

/-- the half turn as a procedure: backwards with a partner in `z`, then forwards with a fresh
partner in the state opposite to `w` -/
noncomputable def turn : Module.End ℝ W.V := G.fwd ((2 : ℝ) • X.c - G.w) ∘ₗ G.bwd G.z

/-- the same for a cell that is linked to `R` -/
noncomputable def fwdR (R : W.Sys) (y : W.V) : Module.End ℝ (W.E (W.comp W.cell R)) :=
  W.condR (W.one _) ∘ₗ W.mid.symm.toLinearMap ∘ₗ (G.ext R).toLinearMap ∘ₗ W.mid.toLinearMap ∘ₗ
    (W.prod (s := W.comp W.cell R) (t := W.cell)).flip y

noncomputable def bwdR (R : W.Sys) (y : W.V) : Module.End ℝ (W.E (W.comp W.cell R)) :=
  W.condR (W.one _) ∘ₗ W.mid.symm.toLinearMap ∘ₗ (G.ext R).symm.toLinearMap ∘ₗ W.mid.toLinearMap ∘ₗ
    (W.prod (s := W.comp W.cell R) (t := W.cell)).flip y

noncomputable def turnR (R : W.Sys) : Module.End ℝ (W.E (W.comp W.cell R)) :=
  G.fwdR R ((2 : ℝ) • X.c - G.w) ∘ₗ G.bwdR R G.z

end Record

/-- The six principles. Principle 5 is part of `Contact`. -/
structure Principles (W : World) where
  /-- 1 -/
  X : W.Exact
  /-- 2 (and 5) -/
  G : ∀ {a}, W.Sharp a → Record X a
  /-- 3 -/
  unlinked : W.Unlinked
  /-- 4: a sequence of half turns that does nothing to a free cell does nothing to a linked one -/
  covert : ∀ L : List {a // W.Sharp a}, (L.map fun a => (G a.2).turn).prod = 1 →
    ∀ R, (L.map fun a => (G a.2).turnR R).prod = 1
  /-- 6: some half turn is one procedure done twice -/
  halving : ∃ (a : W.V) (h : W.Sharp a) (L : Module.End ℝ W.V),
    (∀ x ∈ W.K, L x ∈ W.K) ∧ L * L = (G h).turn

/-- `n + 1` cells in a row -/
def chain (W : World) : ℕ → W.Sys
  | 0 => W.cell
  | n + 1 => W.comp W.cell (chain W n)

end World
end OIBridge.Cells
