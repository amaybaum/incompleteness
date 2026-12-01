# OI-GAUGE-UNIFICATION (#1694), step S3: diffeomorphism redundancy

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Result note of plan step S3
  (`GAUGE-PLAN.md`, revision 2, at `e708e850`, as amended by the owner's decision on principle `P`,
  #1694 comment 7309633108), executed on `GAUGE-S1.md` (reviewed; nits applied) and `GAUGE-S2.md`.
  Nothing here changes a manuscript statement or a status, adopts a premise, or is a premise of an
  established claim (AGENTS.md §A.46 item 7).
- **Authorization.** #1694 comment 7309074522 (`amaybaum`, 2026-12-01T11:02:06Z): "Approve the
  independently reviewed and revised plan for execution. Preserve all three outcome classes …" and
  "Proceed with the approved #1694 … plans". Scope: S3 only. No computation, manuscript change,
  framework premise, commit, push or GitHub write.
- **Goal link (§A.47).** Serves #1694 (objective 3). S3 decides which discrete relabellings are
  redundancies of S1's data, coordinate-labelled and relational, and whether any class meets the
  local-gauge criterion and moves sites. It does not decide S4–S5.
- **Boundaries.** #873: no field equations, source coupling, curvature step or Mannheim comparison.
  #1049: site- and time-dependent transformations are classified against S1's data only (R, Y, L, C);
  their admissibility as OI gauge transformations stays with #1049 (§8). Posit (xvi) is not weakened
  or reinterpreted here; the question it raises goes to the owner (§4).
- **Pin and notation.** As in `GAUGE-S1.md` §0. S1's data, morphisms, Lemma 7.1 (naturality),
  Definition 7.2 (`D_I^rel`) and Examples E1–E7 are cited as "S1 §n". Results produced here are A or
  D. Every R verdict at `D_I^rel` carries its K8 record (§5).

## 1. Outcomes

| Question | Outcome | Layer |
| --- | --- | --- |
| Q3a | Classification complete for both data (§3 table). At the coordinate datum the R classes are the hidden-supported relabellings (and, at `D^pop` per window, the GR injections); every relabelling that moves or relabels visible sites is L. At `D_I^rel` those L classes become R, each by construction, and K8 records them as the L-quotient (non-gem). Every R class on S1's realization class is time-independent, hence global R by §1.1. | A |
| Q3b | On S1's realization class (one map, posit (xvi)): negative. No datum-preserving class meets the local-gauge criterion, because every morphism is time-independent; state dependence of the graph adds no new kind. On time-indexed descriptions: the hidden-supported time-dependent relabellings are R at `D^coh`, `D^pop`, `D^comb`, `D^pas`, meet the local-gauge criterion, and move hidden sites. Whether such descriptions are admissible under posit (xvi) is the precondition; the corpus does not settle it, and it is put to the owner. Q3b is therefore reported **inconclusive** for a local-gauge positive, with that blocking step. | A |
| Q3c | H-ATT is named as the plan states it, carried into every use. Its failure condition, made well posed as S1 §12 requires, depends on a choice the plan did not fix: the record-structure datum `r`. For every admissible `r` the outcome is already fixed by S1's results: tautological (no content) or met (refuted). Fixing `r` now would select the verdict. **Obstruction reported; no Q3c verdict printed.** | A (structural lemmas only) |
| Q3d | Conditions for a continuum statement listed; none is established; no continuum claim. | — |
| Controls | K8 applied to every R verdict at `D_I^rel` (all non-gem); K1, K2, K6 consistent. | A |

## 2. Setting

Site-structured realizations `x = (Λ, (S_i)_{i∈Λ}, φ)`: a finite site set, finite alphabets
(for the second-order rules of `Main:740` item (xiii) and `SM:104`, each site carries the pair of
current and previous values), a bijection `φ` of `∏ S_i`, and the uniform hidden prior (product,
invariant under every relabelling of hidden sites with equal alphabets). An interface `I` has visible
site set `V ⊂ Λ`. The relabellings considered are:

- `G_rel` (`Main:372`): within-factor bijections and permutations of equal-size factors, split by
  support: (a) supported on hidden sites; (b) acting within `V`; (c) moving a visible site to a
  hidden position or back;
- graph comparisons of Theorem 24(iv) (`Sub:264`);
- the GR finite-window site injections (J) (`GR:132`; S1 §4.1);
- lattice translations and rotations (point-group elements) of a periodic lattice (`Main:680`,
  E3.5);
- hidden-site permutations fixing `V`, time-independent and time-dependent;
- state-dependent relabellings on the state-dependent graph class (`SM:104`, constraints (i)–(iii)
  of `SM:108`).

**Lemma 2.1 (any configuration bijection is a relabelling).** *Every bijection `Ψ` of `C_V × C_H`
carries `x` to `Ψ·x = (Ψ φ Ψ^{-1})` and the dependency graph to its transport:
`G_{ΨφΨ^{-1}}(Ψs) = Ψ_*(G_φ(s))` when `Ψ` is a product of a site permutation and within-factor
bijections.* A. Its kind at fixed `I` depends only on its action on the visible coordinate:
`Ψ = id_V × σ` is S1 (i) (R at every datum); `Ψ(v, h) = (v, σ_v(h))` is S1 (i′) (R at `D^pop`, not
at `D^coh`); otherwise the visible readout `π_V` is not preserved, and the datum is preserved only
with the readout transported to `π_V ∘ Ψ^{-1}` (L; for a `Ψ` that mixes values across sites, the
transported readout need not be a site partition).

## 3. Q3a: classification

Kinds of plan §1.1, relative to S1's coordinate datum `D_I` with `I` fixed and to `D_I^rel`
(S1 Definition 7.2), on S1's realization class (time-independent conjugations). "Global R" and "local
gauge" are §1.1's criterion (§4).

| Relabelling | `D^coh` (coordinate) | `D^pop` (coordinate) | `D_I^rel` | Local-gauge criterion | K8 |
| --- | --- | --- | --- | --- | --- |
| `G_rel` (a), hidden-supported | R (S1 (i), transported prior = uniform) | R | R | global R (time-independent) | not needed: R at the coordinate datum |
| `G_rel` (b), within `V` | L (S1 Lemma 7.1); R only in instances that fix the data (`ST2_pairA`, K) | L | R by construction | global | non-gem: the coordinate kind is L and `D_I^rel` is its L-quotient |
| `G_rel` (c), moves visible sites | L (partition transported) | L | R by construction | global | non-gem |
| graph comparison, Theorem 24(iv) | out: not a relabelling of one system; quasi-isometric graphs need not give the same `T` (`Sub:264`, D) | out | out, except the strict dynamics-intertwining isomorphisms, which are `G_rel` (b)/(c) | — | — |
| injections (J), horizon `n` | out (S1 E1) | R for `t ≤ n` (D, `GR:132`) | R on hidden sites, `D^pop` per window | global R (time-independent; window-limited) | not needed |
| lattice translation or point-group element `g` with `gφg^{-1} = φ` | as a transformation of states: Y; as a relabelling of `(x, I)`: L | Y / L | R by construction (S1 Prop. 7.4, translation-invariant prior) | global | non-gem |
| the same, `gφg^{-1} ≠ φ` | L (and `g·x ≠ x`) | L | R by construction for the pair `(x, I) ~ (g·x, g·I)` | global | non-gem |
| boosts (`Main:680`) | not site relabellings; not invariances of the coarse-graining map under the lemma's hypothesis | — | — | — | — |
| hidden-site permutations fixing `V`, time-independent | R (= `G_rel` (a)) | R | R | global R | not needed |
| hidden-site permutations, time-dependent | not a morphism of S1's realization class (§4) | same | same | local gauge on time-indexed descriptions (§4) | not needed: R at the coordinate datum there |
| visible relabellings, time-dependent | L, with a time-indexed interface `I_t` | L | not defined by S1 Definition 7.2 (fixed transport); a time-dependent transport would quotient each time's labels independently, an L-quotient | — | non-gem if so defined |
| state-dependent relabellings (Lemma 2.1) | by visible action: (i), (i′) or L | same | same | global on the realization class | as the rows above |

**Plain reading (plan S3, confirmed).** Without a relational-interface hypothesis, the R classes
that are not L-quotients are supported on hidden sites. A transformation that moves the observer's
sites is L at the coordinate datum, and its R verdict at `D_I^rel` is the relabelling quotient.

## 4. Q3b: the state-dependent graph class and the local-gauge criterion

**Class.** The realizations of `SM:104` with constraints (i)–(iii) of `SM:108`, non-linear updates
admitted (A5 is conditional, `Sub:100`); the ring construction of `SM:112` is an instance.
Relabellings preserve the class when (i) and (iii) are read relative to the system's own reference
graph (transported by Lemma 2.1, A), and need not when they are read in fixed lattice coordinates.
(ii), center independence, is preserved by within-factor bijections and site permutations (A).

**Proposition 4.1 (realization class).** *On S1's realization class, which consists of iterates of
one map (posit (xvi), `Main:740`), every datum-preserving relabelling class is time-independent, so
no class meets the local-gauge criterion of plan §1.1. This holds for the state-dependent graph class
as for any other.* A: S1's morphisms are conjugations `x ↦ Ψ·x` of a single map, and a class whose
elements are fixed in time is global R by §1.1. State dependence of the graph adds no new kind
(Lemma 2.1). Outcome on this class: negative.

**Time-indexed descriptions.** A time-dependent relabelling `(σ_t)` of hidden configurations
describes the same history `s(t)` as `s'(t) = (id × σ_t)(s(t))`, with step maps
`φ'_t = (id × σ_t) φ (id × σ_{t-1})^{-1}` and prior `σ_0·ω`. Extend S1's data to a time-indexed
description by using the ordered product of its step maps in place of `U^t`.

**Lemma 4.2.** *For every sequence of hidden bijections `(σ_t)`, the description `(φ'_t)` has the same
`D^coh`, `D^pop`, `D^comb` and `D^pas` as `x`, at every horizon.* A: the product telescopes,
`U'_t ⋯ U'_1 = (1 ⊗ P_{σ_t}) U^t (1 ⊗ P_{σ_0})†`; the initial factor is absorbed by the transported
prior; the final factor drops out under `Tr_H` (S1 Lemma 4.1); visible-only instruments and readouts
commute with `1 ⊗ P_{σ_s}`. `D^bw` (block words of one step map) is not defined for a time-indexed
description.

**Proposition 4.3.** *On time-indexed descriptions, the class of time-dependent hidden-supported
relabellings, in particular independent choices `σ_t = ∏_{i ∈ H} g_{i,t}` of within-factor bijections
and of hidden-site permutations at each time step, is R at the data of Lemma 4.2, meets the
local-gauge criterion (for a fixed datum the coordinate evolution after any `t_0` is underdetermined
by the choice of `σ_t`, `t > t_0`), and moves sites when it contains site permutations. The moved
sites are hidden.* A. K8: the coordinate kind is R (`I` fixed), so the verdict is not an L-quotient.
Productivity (§A.31): the content is S1 Lemma 4.1 applied at each time (hidden labels are traced at
every step); it constrains no dynamics and says nothing about visible sites.

**Precondition and its status.** A local-gauge positive on this class needs time-indexed
descriptions to be admissible descriptions of a realization. That is a precondition (Proposition 4.1:
without time dependence the criterion fails). Whether it is met is not settled in the corpus:
- posit (xvi) states that the evolution is the iterate `φ^t` of one map;
- in the new coordinates the step maps `φ'_t` differ from step to step, so the described evolution is
  not presented as an iterate of one map, although the history is the same up to relabelling;
- whether (xvi) constrains the physical evolution only, or every admissible coordinate description,
  is not stated in `Main:740` or elsewhere in the corpus (searched: `composition`, `iterate`,
  `time-dependent` in `papers/Main.md` and `papers/Substratum.md`). The hits for `time-dependent`
  (`Main:656`, `Main:660`) concern time-dependent visible kernels of one fixed bijection and the
  time-dependent invisible deformations of coherent lifts (E2.7). Those are representation-level
  (kind C) freedoms, S2's material, not substratum descriptions. `Main:660` records that their
  nonuniqueness "is carried by time dependence specifically", the representation-side counterpart
  of Proposition 4.3, which is reported to S5 and not used here.

S3 does not decide this. Admitting time-indexed descriptions as realizations would change S1's
realization class and may weaken (xvi); per plan Q3b and §A.50 items 2 and 6, it is **put to the
owner and not assumed**. **Q3b verdict: inconclusive** for a local-gauge positive, blocking step: the
admissibility of time-indexed descriptions under posit (xvi). Even if admitted, the positive moves
hidden sites only; the observer's region stays as in §3's plain reading.

## 5. K8 record

Every R verdict at `D_I^rel` in §3 and §4:

| R verdict at `D_I^rel` | Kind at coordinate `D_I` without H-ATT | `D_I^rel` is the L-quotient? | Result |
| --- | --- | --- | --- |
| `G_rel` (a) | R | — | content at the coordinate datum; not an L-quotient verdict |
| `G_rel` (b), (c) | L | yes (S1 Lemma 7.1, Definition 7.2) | non-gem (coherence relabelling) |
| translations, point-group elements | L (Y on states) | yes | non-gem |
| (J) on hidden sites | R at `D^pop` per window | — | not an L-quotient verdict |
| time-dependent hidden relabellings | R (descriptions; Lemma 4.2) | — | not an L-quotient verdict; blocked by §4 precondition |

No positive for diffeomorphism-type redundancy on the observer's region is obtained at `D_I^rel`.

## 6. Q3c: H-ATT

**Naming.** The plan's re-review accepted H-ATT's motivation and tests as plan text (`GAUGE-REVIEW.md`,
B4 disposition), the condition the plan sets for naming it. It is named here exactly as plan S3
states it: posited for this investigation, local, not a framework premise; carried into every
conclusion that uses it. Plan §6 requires its statement and tests to be part of a reviewed S3 note
before any verdict using it is printed; this note is unreviewed.

**Two structural lemmas (H-ATT is not a premise of either).**

**Lemma 6.1 (covariance gives the L-quotient).** *Let an interface rule `x ↦ I(x)` be covariant,
`I(g·x) = g·I(x)` for every relabelling `g` (test (i)). Then `D_{I(g·x)}(g·x) = (g_V)_* D_{I(x)}(x)`, so
every relabelling of a realization is R at the datum read through the rule modulo visible labels,
and that datum restricted to the relabelling orbit of `x` is `D_I^rel`.* A (S1 Lemma 7.1). So for
relabellings of one realization, H-ATT's R verdicts are the L-quotient, and K8 reports them as
non-gem (test (iii)).

**Lemma 6.2 (marker).** *If the rule depends on the dynamics only and the automorphism group
`{g : gφg^{-1} = φ}` acts transitively on sites (for example a translation-invariant rule on a
periodic lattice), a covariant rule selects no proper nonempty region.* A: covariance gives
`I(x) = g·I(x)` for each automorphism `g`, so the selected region is invariant under a transitive
group. A proper region therefore needs a marker in the state, the situation plan test (ii) addresses;
the R class is then at most the marker's stabilizer.

Neither lemma uses H-ATT as a premise. Lemma 6.1 already fixes test (iii)'s outcome for relabellings
of one realization.

**The failure condition, made well posed (S1 §12), and the obstruction.** The plan fixes that
H-ATT's consequence ("observers whose regions carry isomorphic record structures have equal data
whatever their site labels") fails if two observers have isomorphic record structures and unequal
coordinate data. S1 §12 requires two choices before the check: a record-structure datum `r`, one of
S1's data or a stated coarsening; and the identification of labels, taken as the bijection `β` of
visible labels that carries one observer's `r` to the other's. With both fixed, the condition reads:
`r_{I_1}(x_1) = β_* r_{I_2}(x_2)` and `D_{I_1}(x_1) ≠ β_* D_{I_2}(x_2)`. Its outcome is then fixed by
S1 for every admissible `r`:

| Choice of `r` relative to `D` | Outcome | Basis |
| --- | --- | --- |
| `r` determines `D` (`r = D`, or `r` finer) | the consequence holds by definition; the check cannot fail; no content (K8-type) | S1 §3 order |
| `r` strictly coarser than `D` (e.g. `r = D^pop` or `D^pas`, `D = D^coh`) | the condition is met: two observers with equal `r` under `β` and unequal `D` exist, in two systems (S1 E1) and in one system (Example S3-1) | S1 Prop. 3.2 (O1), Example S3-1 |
| `r` incomparable with `D` | no datum of this kind is defined in S1 or the plan | — |

The plan as fixed names S1's Q1d as the place the condition is checked, and S1's Q1d exhibits no
such pair (S1 §6). The pairs in the second row come from S1's Q1a examples and from this note. So
the literal condition is not met. Each well-posed version is either empty or met, depending only on
`r`. The plan does not fix `r`. Choosing it now, with the outcomes above known, would select H-ATT's
verdict, which plan §3 and the instruction not to fit a hypothesis to outcomes exclude. **This is an
obstruction in the plan. S3 stops at this point for Q3c.** H-ATT is not used in any verdict of this
note. Tests (i) and (ii) are not run beyond Lemmas 6.1–6.2. Q3c is not answered. The decision
needed: fix `r` and `β` for H-ATT's consequence, or withdraw H-ATT from this investigation. This
belongs to the owner, or to the reviewer under the plan.

**Example S3-1 (one system).** Bits at sites `a`, `b`, `y`; `φ(a, b, y) = (a, b, y ⊕ b)`; uniform prior.
Observer 1 at `V = {a}`, observer 2 at `V = {b}`, `β : a ↦ b` on values. Passive records: both
constant, equal laws under `β`. Coherent data: at `{a}` the hidden part `(b, y ⊕ b)` does not depend
on `a`, so `Φ_1 = id`; at `{b}` the hidden part `(a, y ⊕ b)` differs between the `b`-branches, so
`Φ_1` is complete dephasing. (S1 E1 embedded in one system; checked by the coherence formula of
`Main:338`.)

## 7. Q3d: what a continuum statement would need

No continuum claim is made. A statement that a discrete local-gauge R class converges to
diffeomorphism redundancy would need all of the following, none established:
1. a discrete local-gauge R class that moves sites, admissible on the realization class: blocked at
   §4 (posit (xvi) question), and hidden-site-only where it exists;
2. for the observer's own region, content beyond the L-quotient (§5), which needs a relational
   interface hypothesis that survives K8; H-ATT is blocked at §6;
3. a smooth-manifold limit of the coupling graph with a metric: an input wherever used (E3.1,
   `GR:162`); the kinematic emergence results are consistency-level (E3.2, `GR:693–701`);
4. the curvature step (iv) of the discrete Einstein equation, open (E3.4, `SM:144`), outside S3 by
   the #873 boundary;
5. a convergence notion under which site maps of bounded graph-metric distortion, uniform over
   coarse-graining scales, define smooth maps, with S1's data invariant in the limit; none is stated
   in the corpus.

## 8. Controls, boundaries and reports

- **K8:** §5 (applied to every R verdict at `D_I^rel`); Lemma 6.1 for the H-ATT form.
- **K1, K2:** hidden-supported time-independent relabellings are S1 (i) (R at `D^coh`). Fibre-dependent
  state-dependent relabellings are (i′) (R at `D^pop` only), consistent with K2.
- **K6:** with hidden preparations admitted, the hidden-supported R classes of §3 and §4 shrink to the
  stabilizers of the prepared hidden states (S1 §9; S2 §5).
- **#1049 (report, no decision):**
  - site-dependent and time-dependent hidden relabellings preserve S1's data on time-indexed
    descriptions (Lemma 4.2);
  - visible-site relabellings are L at the coordinate datum;
  - internal site-dependent bijections (within-factor) are covered by the same rows, A6-cov's
    link-transported form being S4's;
  - none of this classifies an affine offset or a coordinate change as an admissible OI gauge
    transformation.
- **#873:** nothing in S3 bears on field equations, coupling or the curvature step.

## 9. To the owner, and what S4–S5 carry

**To the owner:**
1. **Posit (xvi).** Are time-indexed coordinate descriptions of one evolution admissible
   realizations? This needs an owner decision because it may weaken (xvi) (§4). Q3b stays
   inconclusive until then.
2. **H-ATT.** The record-structure datum `r` (and the label identification `β`) of H-ATT's consequence
   must be fixed, or H-ATT withdrawn, before Q3c can run (§6). Every admissible choice has a
   predetermined outcome, recorded in §6 so that any choice reads off mechanically.

**S4 carries:** §3's rows for site-dependent internal bijections; Lemma 2.1 (a configuration
bijection's kind is decided by its visible action); the hidden-supported versus visible split.

**S5 carries:**
- no diffeomorphism-type positive on the observer's region;
- the hidden-site local-gauge class is conditional on the posit (xvi) decision and has
  hidden-label content only (Proposition 4.3, productivity note);
- every `D_I^rel` R verdict for visible relabellings is non-gem under K8;
- H-ATT is unused, with Q3c blocked;
- the local-gauge criterion is not met on S1's realization class (Proposition 4.1), a negative
  scoped to that class;
- Q3d's conditions are unmet.

## 10. Established and open

**Established here (A or D, unreviewed):** Lemma 2.1, the §3 table, Propositions 4.1 and 4.3,
Lemma 4.2, Lemmas 6.1 and 6.2, Example S3-1, the §5 K8 record.

**Open:** the posit (xvi) question (owner); Q3c (owner or reviewer: `r` and `β`, or withdrawal); the
continuum conditions of §7; a relational-interface hypothesis other than H-ATT (none is constructed
here, as the plan states).
