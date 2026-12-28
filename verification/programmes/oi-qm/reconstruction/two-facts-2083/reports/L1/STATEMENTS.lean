import OIBridge.CellsWords   -- Free, beside, rev, Fixes
/-! L1: statements that CellsHelper will provide (sorry = not yet written).

(A) NEEDED, not in the paper: a word on three cells has to give a law `ext R` for EVERY system `R`, but
`Labels` regroups trees only, and `Local r` on `t.sys W` can be taken apart only if `t` is determined by it. So:
  structure Free (W : World) : Prop where
    only : W.OnlyCells                       -- every system is a group of cells
    inj  : Function.Injective (Tree.sys W)   -- a group is described in one way only
No loss: for ANY world W with `Labels`, the world `W.trees` (Sys := Tree, all else copied) is Free, and Exact,
Unlinked, Labels, contacts, Coherent, Rec, StrongLink, ThreeEven, CountAlike pass from W to W.trees. Added if time allows.

(B) Your form (1) WITHOUT a recording condition is not proved by anybody: the return of the helper for a LINKED
pair uses "φ + φ' = 2 D_a", i.e. that some start `r` records (A' r = opp r). For B without a reversed direction
(e.g. B a turn of small angle) I know no proof. So a contact with law B exists only when some direction is
reversed. Remedy: the limit is taken on the THREE-cell law, inside CellsHelper (`word_limit`): give me k_j and
B^(k_j) -> J along an ultrafilter, J n = -n, n ≠ 0; you get the contact with J directly. -/
namespace OIBridge.Cells.World
variable {W : World} (Z : W.Labels) {X : W.Exact}

/- in CellsWords:
/-- the opposite, as a linear map: `opp y` on states -/
def Exact.rev (X : W.Exact) : W.V →ₗ[ℝ] W.V      -- rev y = (2 * u y) • c - y
/-- `x` as cell 1 beside cell 2 and `s` (regrouping of `prod x z`) -/
def Labels.beside (s : Tree) (x : W.V) : W.E ((Tree.node .leaf s).sys W) →ₗ[ℝ] W.E ((Tree.node .two s).sys W)
def Contact.Keeps (C : W.Contact) (X : W.Exact) (a : W.V) : Prop := ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e a) (W.condR (W.one _) (C.g x)) = W.val (X.e a) (W.condR (W.one _) x)
-/

/-- (1) contact with a record, from a one-to-one `T` that keeps `K` and reverses a direction. -/
theorem Contact.toRecord {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b) (G : W.Contact) (hk : G.Keeps X a)
    (T : W.V →ₗ[ℝ] W.V) (h1 : ∀ y, G.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T y)) (hTb : T b = b)
    {n : W.V} (hn : W.u _ n = 0) (h0 : n ≠ 0) (hTn : T n = -n) :
    ∃ H : Record X a, H.toContact = G ∧ H.w = b := sorry

/-- (2) the word of five contacts; `b = a`, `g = C` allowed. `R` = what `C` does to (cell 2, one more cell)
when cell 1 is in `a'`. The last clause contains powers (constant sequence) and limits. -/
theorem word (F : Free W) (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a)
    (h1 : ∀ (s : Tree) z, C.ext (s.sys W) (Z.beside s a z) = Z.beside s a z)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : W.Contact) (hgc : Coherent Z g) (g1 : ∀ y, g.g (W.prod b y) = W.prod b y)
    (g2 : ∀ y, g.g (W.prod (X.opp b) y) = W.prod (X.opp b) (X.rev y)) :
    ∃ (R : W.P ≃ₗ[ℝ] W.P) (B : W.V ≃ₗ[ℝ] W.V),
      (∀ z, C.ext W.cell (Z.beside .leaf (X.opp a) z) = Z.beside .leaf (X.opp a) (R z)) ∧
      (∀ z, R z ∈ W.Ω _ ↔ z ∈ W.Ω _) ∧
      (∀ x y, R (W.prod x y) = W.prod (X.rev x) y) ∧
      (∀ (r : W.Read W.cell) z, W.condR r (R z) = X.rev (W.condR r z)) ∧
      (∀ x, B x ∈ W.K ↔ x ∈ W.K) ∧ B b = b ∧
      (∀ x y, g.g (R.symm (g.g.symm (W.prod (X.rev x) (X.rev y)))) = W.prod (B x) y) ∧
      ∀ (U : Ultrafilter ℕ) (k : ℕ → ℕ) (J : W.V →ₗ[ℝ] W.V),
        (∀ x, Filter.Tendsto (fun j => (B ^ k j) x) U (nhds (J x))) →
        ∀ n, W.u _ n = 0 → n ≠ 0 → J n = -n →
        ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
          ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (J y) := sorry

/-- (4) correction -/
theorem corrected (F : Free W) (hU : W.Unlinked) {a : W.V} (ha : W.Sharp a) (C : Rec Z X a) :
    ∃ G : W.Contact, Coherent Z G ∧ G.Keeps X a ∧
      (∀ (s : Tree) z, G.ext (s.sys W) (Z.beside s a z) = Z.beside s a z) ∧
      ∃ T T' : W.V ≃ₗ[ℝ] W.V, (∀ y, C.g (W.prod a y) = W.prod a (T y)) ∧
        (∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T' y)) ∧
        ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (T.symm (T' y)) := sorry

/-- (3) T1: a universal contact for `a` and a blank recorder for `b` give `a` a blank recorder. -/
theorem blank_transfer (F : Free W) (hU : W.Unlinked) {a b : W.V} (ha : W.Sharp a) (hb : W.Sharp b)
    (C : W.Contact) (hCc : Coherent Z C) (hk : C.Keeps X a) (h1 : ∀ y, C.g (W.prod a y) = W.prod a y)
    (h2 : ∀ y, C.g (W.prod (X.opp a) y) = W.prod (X.opp a) (X.rev y))
    (g : Record X b) (hg : Coherent Z g.toContact) :
    ∃ G : Record X a, Coherent Z G.toContact ∧ G.w = b ∧ (∀ y, G.g (W.prod a y) = W.prod a y) ∧
      ∀ y, G.g (W.prod (X.opp a) y) = W.prod (X.opp a) (g.turn y) := sorry
end OIBridge.Cells.World
