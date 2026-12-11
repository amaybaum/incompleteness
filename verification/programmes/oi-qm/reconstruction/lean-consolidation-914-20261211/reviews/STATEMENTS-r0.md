# LEAN-CONSOLIDATION (#914): intended theorem statements and physical scope, revision 0 (for independent review before proving)

Base: `main` at `8374dd4e38a32505fbacd774bb4f85d780f655c2`. Toolchain: Lean v4.33.0, Mathlib
`db584cd6` (the pins of the existing local builds). Each target is a new file in one new programme
directory; nothing in `OIBridge`, the census or CI is changed. Each file ends with `#print axioms`
for every listed theorem; the expected output lists only `propext`, `Classical.choice`,
`Quot.sound`. No `sorry`, `admit` or `native_decide`.

Signatures below are the intended statements; minor syntactic changes (implicit/explicit
arguments, instance arguments, coercions) may be needed to compile and will be listed in the
result. Any change of mathematical content is a finding and is reported, not made silently.

Labels: **[core]** the target as approved; **[bridge]** a lemma connecting the encoding to the
source's own hypotheses; **[control]** a fail-capable control or countercontrol.

***

## L1. Spatial sampling of one configuration (`SpatialSampling.lean`, imports `ReadinessBudget`)

**Source.** OBS-SAMPLE §3 items 1–2 (#914 comment 7630079255): spatial sampling of one
configuration gives a law, the rule moves it (μ_{F(x)} = F_*μ_x), and its departure is conserved;
windows obey the backward-cone bound. The source states these on ℤ^d with frequencies along
growing boxes. The kernel version is the finite-volume one: sites a finite additive group (a
torus), weighting supplied explicitly.

**Setting.** `ι` a finite additive commutative group (sites), `Q` a finite alphabet,
configurations `ι → Q`. Reused: `marg`, `unif`, `relEnt`, `push`, `evolve`
(`OIBridge.PrepRegressBudget`, `OIBridge.FiniteEntropy`); `IsLaw`, `coneMap`, `cone_budget`,
`cone_budget_leap`, `coneMap_glob`, `relEnt_marg_le` (`ReadinessBudget`); `glob`, `Conf`,
`CouplingGraph`, `ball` (`OIBridge`).

```lean
def tr (g : ι) (x : ι → Q) : ι → Q := fun i => x (i + g)          -- translation, as `updT_translate`
/-- The weighting `w : ι → ℝ` over positions is SUPPLIED; it is a hypothesis, not derived. -/
noncomputable def emp (w : ι → ℝ) (x : ι → Q) : (ι → Q) → ℝ := marg w (fun g => tr g x)
def Equivariant (Φ : (ι → Q) → (ι → Q)) : Prop := ∀ g x, Φ (tr g x) = tr g (Φ x)

theorem isLaw_emp {w} (hw : IsLaw w) (x) : IsLaw (emp w x)                                  -- [core]
theorem emp_step (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (w) (x) :
    emp w (Φ x) = push Φ (emp w x)                                                           -- [core]
theorem emp_evolve (Φ) (hΦ : Equivariant ⇑Φ) (w) (x) (t : ℤ) :
    emp w ((Φ ^ t) x) = evolve Φ t (emp w x)                                                 -- [core]
theorem emp_relEnt_const (Φ) (hΦ : Equivariant ⇑Φ) (w) (x) (t : ℤ) :
    relEnt (emp w ((Φ ^ t) x)) (unif (ι → Q)) = relEnt (emp w x) (unif (ι → Q))           -- [core]
theorem emp_window_cone (Φ : Equiv.Perm (ι → Q)) (hΦ : Equivariant ⇑Φ) (G : CouplingGraph ⇑Φ)
    {w} (hw : IsLaw w) (x) (R : Finset ι) (t : ℕ) :
    relEnt (marg (emp w (Φ^[t] x)) (glob R)) (unif (Conf R Q))
      ≤ relEnt (marg (emp w x) (glob (ball G R t))) (unif (Conf (ball G R t) Q))           -- [core]
theorem emp_unif_shift (x y : ι → Q) (h : ι) :
    emp (unif ι) x (tr h y) = emp (unif ι) x y                                               -- [core]
```

Second-order form (the selected rule's form, ledger (xiii)): for a `Rule ρ` on `ι` whose `ρ.F`
commutes with translations of slices, `leap ρ.F` commutes with translations of pair
configurations, and `emp_window_cone` holds with `cone_budget_leap`'s coupling graph:

```lean
theorem leap_equivariant (F : (ι → V) → (ι → V)) (hF : ∀ g c, F (tr g c) = tr g (F c)) :
    ∀ g x, leap F (tr g x) = tr g (leap F x)                                                 -- [core]
theorem emp_window_cone_leap (ρ : Rule ι V) (hF : ∀ g c, ρ.F (tr g c) = tr g (ρ.F c))
    {w} (hw : IsLaw w) (x : ι → V × V) (R : Finset ι) (t : ℕ) : <cone_budget_leap's inequality
    for marg (emp w ((leap ρ.F)^[t] x)) (glob R)>                                            -- [core]
```

Controls.
- **[control]** `emp_step_fails`: on `ι = ZMod 2`, `Q = ZMod 2`, the bijection flipping site 0 is
  not equivariant, and `emp (unif ι) (Φ 0) ≠ push Φ (emp (unif ι) 0)` (checked by hand:
  left = ½ on `(1,0)` and `(0,1)`; right = point mass at `(1,0)`).
- **[control]** `emp_not_shift_invariant`: a non-uniform `w` on `ZMod 2` gives a law that is not
  translation invariant (shows `emp_unif_shift` uses uniformity).

**What the kernel would certify.** For one configuration, sampled over positions with any fixed
weighting, equivariant dynamics moves the sampled law by pushforward; its departure from uniform is
constant in t; every window's departure at t is at most the departure of the sampled law on the
window's backward cone at 0. Only `emp_unif_shift` uses uniformity of `w`.

**Physical hypotheses not certified.** The weighting `w` is supplied: that an observer samples
positions with `w` (uniform or otherwise) is not derived; uniform `w` is ledger (iv)'s invariance
clause read as a sampling rule (review R2 of the observer-counting addendum), and per-event
weighting is not derived (owner ruling). Finite volume (torus) only; the ℤ^d frequency-limit form
and the entropy-density statement stay paper (deferred: no infinite-lattice formalization). The
item-3 statement (finitely supported seeds sample as vacuum) is not in this target.

***

## L2. RC-REC in the kernel (`RCRec.lean`, imports `PostQMS2`)

**Source.** RC-REC result, sections 2–4 (#914 comment 7621876442), reviewed ACCEPT WITH REQUIRED
CHANGES, Lean declined there. Reused: B1's `updT`, `hB1`, `x0`, `hv`, `siteA`, `siteB`, `siteP`,
`yA`, `yB`, `μB1`, `b1_table`, `b1_ns` (`PostQMS2`); `margA`, `margB`, `IsLaw`, `mix`,
`admixture_sig` (`PostQM`).

```lean
def nbrsP : Finset Site := {(7,0,0), (0,0,0), (8,1,0), (8,8,0), (8,0,1), (8,0,8)}   -- P's six neighbours
def recSites : Finset Site := nbrsP.erase siteA                                    -- the five non-wing ones

/-- One step from the arranged state, at every site (RC-REC §3's hand evaluation). -/
theorem b1_step_one (ω : Fin 2) (i : Site) :
    updT hB1 (x0 (hv ω)) i =
      if i = siteP then ((hv ω).2, 2)
      else if i ∈ nbrsP then (0, hB1 (hv ω).2) else (0, 0)                                   -- [core]
/-- Masking-bit propagation: each of the five non-wing neighbours of P holds ω exactly before the
settings, with the decoder 0 ↦ 0, 2 ↦ 1; A receives the identical value. -/
def dec (c : Q3) : Fin 2 := if c = 0 then 0 else 1
theorem b1_records_omega (ω : Fin 2) (n : Site) (hn : n ∈ nbrsP) :
    (updT hB1 (x0 (hv ω)) n).2 = (if ω = 0 then 0 else 2) ∧
    dec ((updT hB1 (x0 (hv ω)) n).2) = ω                                                     -- [core]
/-- B's b = 1 response: β = 1 exactly when ω = a. -/
theorem b1_beta (ω a : Fin 2) : yB ω a 1 = (0, 1) ↔ ω = a                                   -- [core]
/-- Record-conditioned signal: for any (setting-independent) law ν of ω in a record cell,
B's b = 1 marginal of (0,1) moves with A's setting by 2ν(0) − 1. -/
theorem b1_sig_formula (ν : Fin 2 → ℝ) (hν : PostQM1060.IsLaw ν) :
    PostQM1060.margB ν yB 0 1 (0, 1) - PostQM1060.margB ν yB 1 1 (0, 1) = 2 * ν 0 - 1       -- [core]
/-- Per-cell exposure: conditioning μB1 on the t = 1 current value c at (8,1,0) gives, in each
nonempty cell, a point mass on ω = dec c, signal ±1, and B's readout at b = 1 determines a. -/
noncomputable def cellLaw (c : Q3) : Fin 2 → ℝ :=
  fun ω => if (updT hB1 (x0 (hv ω)) (8,1,0)).2 = c then 1 else 0   -- μB1 conditioned (both cells weight 1/2)
theorem b1_cell_exposure (c : Q3) (hc : c = 0 ∨ c = 2) :
    PostQM1060.IsLaw (cellLaw c) ∧
    PostQM1060.margB (cellLaw c) yB 0 1 (0, 1) - PostQM1060.margB (cellLaw c) yB 1 1 (0, 1)
      = (if c = 0 then 1 else -1) ∧
    ∀ ω, cellLaw c ω ≠ 0 → ∀ a a', yB ω a 1 = yB ω a' 1 → a = a'                          -- [core]
```
(`cellLaw` is written as the normalized conditional of `μB1`; with both cells of weight ½ it is the
indicator. The file will state it as `μB1 ω * ind / (∑ μB1 * ind)` and prove the simplification.)

Controls.
- **[control]** `b1_wing_record_blind`: siteB's pair at t = 1 is `(0,0)` for both ω, so its
  record cell is the whole law and the signal is 0 (`b1_ns`): the exposure is not automatic for
  every site.
- **[control]** `b1_A_local`: `∀ ω a y, (yA ω a 0 = y ↔ yA ω a 1 = y)`, so A's readout carries
  no b-signal in any cell.

**What the kernel would certify.** The one-step state of B1's arrangement at every site; that five
non-wing sites and A hold ω exactly at t = 1; the response β = 1 ⇔ ω = a; the signal formula for
every cell law; ±1 signals and a-determination in both cells of the (8,1,0) record.

**Physical hypotheses not certified.** That a cell of a pre-setting record at a non-wing site is a
legitimate conditioning event for no-signalling (H-REC-R, or the owner's complete-record
criterion); that cell weights do not depend on the settings ((xiv)); the arrangement itself (B1's
fixed zeros, kicks, herald). Arrangement-relative: nothing about B1's class, other arrangements or
physical Bell claims (O-K2 stands). The B1 investigation is concluded; this verifies, it does not
extend.

***

## L3. Parity-based window obstruction (`ParitySeed.lean`, imports `GraphParity`)

**Source.** ASSESS-REC r3 §3 parity lemma (#914 comment 7628750296), hand-checked in review, not
independently verified. Reused: `BornGraph.step`, `adj_colour` (`GraphParity`).

**Setting.** `G` a finite simple graph with a proper 2-colouring `κ : V → ZMod 2`; the update
`step G x i = ((x i).2, (A *ᵥ cur) i − (x i).1)` over a commutative ring `R` (the selected rule
when `G` is the torus graph and `R = ZMod q`).

```lean
/-- Layer 0 (previous) vanishes off class a, layer 1 (current) off class a + 1. -/
def Sep (κ : V → ZMod 2) (a : ZMod 2) (x : V → R × R) : Prop :=
  ∀ j, (κ j ≠ a → (x j).1 = 0) ∧ (κ j ≠ a + 1 → (x j).2 = 0)
theorem sep_step (hκ : ∀ u v, G.Adj u v → κ u ≠ κ v) {a x} (h : Sep κ a x) :
    Sep κ (a + 1) (step G x)                                                                 -- [core]
theorem sep_iterate (hκ) {a x} (h : Sep κ a x) (t : ℕ) : Sep κ (a + t) ((step G)^[t] x)    -- [core]
theorem parity_zero_entry (hκ) {a x} (h : Sep κ a x) (t : ℕ) (j : V) :
    ((step G)^[t] x j).1 = 0 ∨ ((step G)^[t] x j).2 = 0                                       -- [core]
noncomputable def tv {α} [Fintype α] (p r : α → ℝ) : ℝ := (∑ a, |p a - r a|) / 2
theorem tv_ge_of_zero_entry [Fintype R] [DecidableEq R] (p : R × R → ℝ)
    (hp : (∀ z, 0 ≤ p z) ∧ ∑ z, p z = 1) (h0 : ∀ a b, a ≠ 0 → b ≠ 0 → p (a, b) = 0) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R) ^ 2
      ≤ tv p (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹)                                         -- [core]
/-- Any empirical two-layer site window over any finite family of (site, time) samples, with
any weighting, is at TV distance ≥ (q − 1)²/q² from uniform. -/
theorem parity_window_tv [Fintype R] [DecidableEq R] (hκ) {a x} (h : Sep κ a x)
    {Ω} [Fintype Ω] (w : Ω → ℝ) (hw : (∀ o, 0 ≤ w o) ∧ ∑ o, w o = 1) (s : Ω → V × ℕ) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R) ^ 2
      ≤ tv (fun z => ∑ o, if (step G)^[(s o).2] x (s o).1 = z then w o else 0)
           (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹)                                           -- [core]
```
- **[core, instance]** `parity_torus3`: the even 3-torus (sides `n_i + 2` even, `n_i ≥ 2`, built
  with the file's `boxColour`/`cycColour`) satisfies the colouring hypothesis, and its adjacency
  operator is the sum over the six axis neighbours. (Side 2 is excluded: there the two axis
  neighbours coincide and the graph adjacency is not the rule's S.) If the identification of the
  graph adjacency with S is not already available, the instance states only the colouring, and
  the identification is reported as a gap.

Controls.
- **[control]** `sep_fails_same_class`: a seed with both layers on the same class (single site,
  `x j = (1,1)`) violates `Sep` and its t = 0 window has a pair with both entries nonzero.
- **[control]** `tv_bound_attained`: at q = 2 the law uniform on the three pairs with a zero entry
  has TV exactly 1/4 (bound tight).

**What the kernel would certify.** On every properly 2-coloured finite graph, a seed whose two
layers sit on opposite colour classes keeps, at every time and every site, one entry of the pair
zero; every empirical law of the two-layer site window, under any weighting over any sites and
times, is at TV ≥ (q − 1)²/q² from uniform on R². Exact, every q.

**Physical hypotheses not certified.** Site-resolution two-layer windows only; nothing about the
excited sector, coarser observation maps, odd-L tori or ℤ^d (infinite lattice deferred); the
seed class (parity-separated) is a hypothesis.

***

## L4. Theorem G, the additive complementarity bound (`TheoremG.lean`, imports `Copy1`)

**Source.** #914 comment 7600653718, Part A, A1–A3: advisory analysis, one review ("revise"),
corrections applied, not re-reviewed. Step 3 is an instance of `OICopy1.pairing_of_mem_sup`
(kernel, reused); `OICopy1.span_pairing_zero` reused; Mathlib's `mem_span_of_iInf_ker_le_ker` for
step 2. Formalizing it verifies the existing result; no new model search, no extension of scope.

### Encoding (for review: is it faithful to (H1)–(H4)?)

- `K` a finite field (source: prime field `F_q`; every finite field is allowed, which contains the
  source's case), `q = Fintype.card K`. `V` a finite `K`-vector space (the phase space `V_S ⊕ V_E`).
- **The bracket on functionals.** `β : Module.Dual K V →ₗ[K] Module.Dual K V →ₗ[K] K`, the
  symplectic form ω transported to functionals ("commute" in the source means β-orthogonal).
  `[bridge] H1-bridge`: for a nondegenerate alternating `ω` on `V` with
  `β f g := ω (ω♯⁻¹ f) (ω♯⁻¹ g)` (`LinearMap.BilinForm.toDual`), every `L` with
  `ω (L u) (L v) = ω u v` satisfies `β (f ∘ₗ L) (g ∘ₗ L) = β f g`. This is how (H1) enters.
- `Z X : Module.Dual K V` with `hZX : β Z X ≠ 0` (conjugate pair).
- **(H2) commuting sharp set.** `D : Finset (Module.Dual K V)`, `hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0`,
  values `c : Module.Dual K V → K`; prior = uniform on
  `N := univ.filter (fun v => ∀ d ∈ D, d v = c d)`, assumed nonempty.
- **(H3) + direct sum.** `hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0`: the
  members of D act on V_E and Z, X on V_S, and ω = ω_S + ω_E. `[bridge] prior_uniform`: under
  hZX, hDZX, the pair `(Z, X)` is equidistributed on `N` (each value in K² taken by |N|/q² points),
  which is (H3)'s uniformity; independence from the V_E part is the product form of `N`.
  `[bridge] H3-bridge (optional)`: on `V = (K × K) × E` with `ω = ω_S + ω_E`, functionals of the two
  factors are β-orthogonal, which gives hDZX.
- **Adaptive protocols (H1, H4, branch clause).** Read at the initial phase point:
  ```lean
  inductive Proto (K V) [...]
    | leaf (L : V →ₗ[K] V) (b : V) (rec : List (Module.Dual K V))
        -- branch map x ↦ L x + b to the deadline; record = values r (L x + b), r ∈ rec
    | node (m : ℕ) (L : V →ₗ[K] V) (b : V) (f : Fin m → Module.Dual K V)
        (next : (Fin m → K) → Proto K V)
        -- map to the decision time; the decision reads f i (L x + b); next branch from the values
  def run : Proto K V → V → List K          -- decision values along the path, then record values
  def leaves : Proto K V → Set (Submodule K (Module.Dual K V))   -- W_β = span (rec ∘ L) of each leaf
  def Reciprocal (β) : Proto K V → Prop      -- (H1)+(H4): every leaf has β (f∘L) (g∘L) = β f g
                                             --   and its rec pairwise β-orthogonal
  def BranchClause (D) : Proto K V → Prop    -- at every node, every f i ∘ L lies in W ⊔ span D
                                             --   for every W ∈ leaves of that node
  ```
  The observation is `run P x` (all decisions and the record). A decoder is any `g : List K → K`;
  a decoder of a coarser record (a function of `run P x`) is a special case.
- **Success probabilities.** `PZ P g := card (N.filter (fun x => g (run P x) = Z x)) / card N`,
  likewise `PX`. `gain p := (q * p - 1) / (q - 1)`.
  `cellZ P x := Z is constant on {y ∈ N | run P y = run P x}`;
  `pZ P := card (N.filter (cellZ P)) / card N`, likewise `pX`.

### Statements

```lean
/-- Step 1–2: the cell of x is N cut by the record functionals of x's branch. -/
theorem cell_eq (hRec : Reciprocal β P) (hBC : BranchClause D P) {x} (hx : x ∈ N) :
    ∃ W ∈ leaves P, ∀ y ∈ N, (run P y = run P x ↔ ∀ w ∈ W, w y = w x)                     -- [core]
/-- Step 2: a functional is constant on a nonempty cell iff it lies in W ⊔ span D. -/
theorem const_iff_mem (...) : (∀ y ∈ cell x, l y = l x) ↔ l ∈ W ⊔ span K D                 -- [core]
/-- Step 3: Z and X are not both fixed in any cell. -/
theorem not_both_const (hZX) (hDD) (hDZX) (hRec) (hBC) {x} (hx : x ∈ N) :
    ¬ (cellZ P x ∧ cellX P x)                                                                 -- [core]
/-- Posterior form: in every cell, the law of (Z, X) is uniform on its image, which has q or q²
points (a line ζZ + ξX = const, or the plane). -/
theorem posterior_form (...) {x} (hx : x ∈ N) :
    let C := N.filter (fun y => run P y = run P x)
    let I := C.image (fun y => (Z y, X y))
    (I.card = q ∨ I.card = q ^ 2) ∧ ∀ z ∈ I, (C.filter (fun y => (Z y, X y) = z)).card * I.card = C.card
                                                                                              -- [core]
/-- Step 4: optimal success probabilities and gains. -/
theorem PZ_le (...) (g) : PZ P g ≤ pZ P + (1 - pZ P) / q                                    -- [core]
theorem PZ_attained (...) : ∃ g, PZ P g = pZ P + (1 - pZ P) / q                             -- [core]
theorem pZ_add_pX_le (...) : pZ P + pX P ≤ 1                                                 -- [core]
/-- Theorem G: for every pair of decoders, gain(PZ) + gain(PX) ≤ 1; the optimal gains are pZ, pX. -/
theorem theorem_G (hq : 1 < q) (...) (g g' : List K → K) :
    gain (PZ P g) + gain (PX P g') ≤ 1                                                       -- [core]
/-- Step 5: mixtures of (H2) laws and randomized protocols. Each component k has its own D_k, c_k,
P_k meeting the hypotheses; the decoder may or may not be told k. -/
theorem theorem_G_mixture {ι} [Fintype ι] (λ : ι → ℝ) (hλ : IsLaw λ) (comp : ι → Component ...)
    (g g' : ι × List K → K) :  -- told k; the untold case is g (k, o) = g₀ o
    gain (∑ k, λ k * PZ_k k (g (k, ·))) + gain (∑ k, λ k * PX_k k (g' (k, ·))) ≤ 1         -- [core]
```

Controls (each drops one hypothesis and must reach gains (1, 1); over `ZMod 2`, `V = K²`,
`β` the standard dual form):
- **[control]** `branch_clause_needed`: a node reading Z (violating the clause; Z is neither
  recorded nor ready), each leaf recording X. All other hypotheses hold; PZ = PX = 1.
  (The encoding-level form of the source's `adaptive.py` part 1 witness.)
- **[control]** `commuting_record_needed`: one leaf recording `[Z, X]` (not β-orthogonal);
  PZ = PX = 1.
- **[control]** `bound_attained`: one leaf recording `[Z]`: PZ = 1, PX = 1/2, gains (1, 0).

**What the kernel would certify.** Under the encoding: for every adaptive protocol satisfying the
reciprocity and branch-clause conditions, with prior uniform on a commuting sharp set that commutes
with the conjugate pair, every cell's posterior of (Z, X) is uniform on a line or the plane, the
optimal gains equal the probabilities of Z-fixed and X-fixed cells, and gain_Z + gain_X ≤ 1, also
for mixtures and randomized protocols.

**Physical hypotheses not certified.** (H2) is COPY-1's H-ISO-glob, not adopted (violated by the
SM paper's fixed-rest preparations); (H1) additive reciprocal dynamics; (H4) that the complete
record is commuting functionals at the deadline; the branch clause; (H3). The theorem concerns the
additive class only; it says nothing about non-additive rules, non-coset ready laws or partial
violations (A4, A8). The remarks (triangle of gain pairs; attainability of every corner) and
Proposition B, A4–A8 and Part B are not formalized.

### Points the encoding changes or must be checked (for the reviewer)

1. **Affine maps, not bijections.** Bijectivity of the branch maps is not used; only the
   symplectic linear part (through β-preservation) and the affine form. The theorem with this
   hypothesis covers the source's.
2. **Decision maps need no symplectic condition**; only the branch clause on pulled-back decision
   functionals. The source imposes (H1) on branch maps to the deadline only; check this reading.
3. **The observation includes the decisions** (`run` lists decision values and record values).
   The source conditions on "branch and record"; a decoder of the record alone is a special case,
   so the bound transfers; the posterior form is per (branch, record) cell, as in the source.
4. **(H3)** enters as `hDZX` plus the abstract `N`; `prior_uniform` shows the encoding implies the
   uniformity of (Z, X), and `H3-bridge` the derivation of `hDZX` from a direct sum. If the
   `H3-bridge` is not completed, hDZX is reported as the encoding of "D acts on V_E, ω = ω_S + ω_E"
   by paper argument.
5. **Finite field instead of prime field**: a generalization, reported.
6. **Gains.** The gain formula assumes R uniform under the prior (true by `prior_uniform`). The
   bound is proved for every pair of decoders, which contains the optimal pair.
