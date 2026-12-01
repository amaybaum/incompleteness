# OI-GAUGE-UNIFICATION (#1694), step S3: diffeomorphism redundancy

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. The conclusions were independently
  reviewed (`GAUGE-S3-REVIEW.md`, ACCEPT WITH NITS) and corrected per its findings (§11), as the owner
  required ("Keep S3's conclusions provisional until independently reviewed.", #1694 comment
  7310007289, `amaybaum`, 2026-12-01T11:42:01Z). Result note of plan step S3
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
  their admissibility as OI gauge transformations stays with #1049 (§8). Posit (xvi) is unchanged:
  "Keep posit (xvi) unchanged." (#1694 comment 7310007289, `amaybaum`, 2026-12-01T11:42:01Z).
- **Owner decisions applied** (#1694 comment 7310007289, `amaybaum`, 2026-12-01T11:42:01Z): "Keep posit (xvi) unchanged."; "Retain the
  time-indexed case as a conditional mathematical observation without established physical
  consequences."; "Withdraw H-ATT and document why it does not provide an independent physical
  explanation."; "Keep S3's conclusions provisional until independently reviewed."; "Preserve all
  three overall outcome classes." 
- **Pin and notation.** As in `GAUGE-S1.md` §0. S1's data, morphisms, Lemma 7.1 (naturality),
  Definition 7.2 (`D_I^rel`) and Examples E1–E7 are cited as "S1 §n". Results produced here are A or
  D. Every R verdict at `D_I^rel` carries its K8 record (§5).

## 1. Outcomes

| Question | Outcome | Layer |
| --- | --- | --- |
| Q3a | Classification complete for both data (§3 table). At the coordinate datum the R classes are the hidden-supported relabellings (and, at `D^pop` per window, the GR injections); every relabelling that moves or relabels visible sites is L. At `D_I^rel` those L classes become R, each by construction, and K8 records them as the L-quotient (non-gem). On S1's realization class no R class is an arbitrary function of time (every relabelling between single-map realizations is fixed by its initial element, Prop. 4.1), so each is global R by §1.1. | A |
| Q3b | **Negative on S1's realization class** (one map; posit (xvi), unchanged): no datum-preserving class meets the local-gauge criterion, because every datum-preserving relabelling between single-map realizations is fixed by its initial element (Prop. 4.1); state dependence of the graph adds no new kind. The time-indexed case (hidden-supported time-dependent relabellings: R at `D^coh`, `D^pop`, `D^comb`, `D^pas`, meeting the criterion, moving hidden sites) is retained as a conditional mathematical observation without established physical consequences. | A |
| Q3c | **H-ATT withdrawn** by owner decision. Documented reason (§6): its consequence cannot be tested independently. For every record-structure datum it either holds by definition or fails on S1's own examples; and on the relational datum its R verdicts are K8 non-gems. Without H-ATT there is no route in this investigation to diffeomorphism-type redundancy on the observer's own region. | A |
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
at `D^coh`); otherwise the visible readout `π_V` is not preserved, and the datum is in general
preserved only with the readout transported to `π_V ∘ Ψ^{-1}` (L in general; for a `Ψ` that mixes
values across sites, the transported readout need not be a site partition), and R in instances
where the conjugate `Ψφ Ψ^{-1}` has the same datum (as for `ST2_pairA`, K): whether the datum is
preserved also depends on `φ`.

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
one map (posit (xvi), `Main:740`), every datum-preserving relabelling `(σ_t)` between two single-map
realizations `φ` and `φ'` is determined by its initial element:
`(id × σ_t) = φ' ∘ (id × σ_{t−1}) ∘ φ^{-1}`, hence `(id × σ_t) = φ'^t (id × σ_0) φ^{-t}`. So no element is
an arbitrary function of the time step, and no class meets the local-gauge criterion of plan §1.1.
This holds for the state-dependent graph class as for any other.* A: if `s'(t) = (id × σ_t)s(t)` with
`s(t) = φ^t s(0)` and `s'(t) = φ'^t s'(0)` for every initial state, then
`(id × σ_t) = φ'^t (id × σ_0) φ^{-t}`. State dependence of the graph adds no new kind (Lemma 2.1).
Outcome on this class: negative.
Time-dependent sequences between single-map realizations do exist. For example, with
`σ_t = c^t` and `c` a hidden bijection commuting with `φ`, the sequence carries `φ` to the single map
`(id × c)φ`. With `φ = id` on a hidden bit and `c = flip`, the realizations `id` and `id × flip` are
`D^coh`-equal (Lemma 4.2) and not conjugate. Each such sequence is fixed by `σ_0` and `φ'`, as stated.
The example pair also lies in S1's category: both are (iii)-related to the trivial hidden sector.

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
every step); it constrains no dynamics and says nothing about visible sites. It is not labelled
diffeomorphism-type: under the plan's S3 decision rule "local gauge holds and sites move" is a
necessary condition for that label, not a sufficient one, and here the moved sites are hidden and the
case lies outside the realization class. Whether time-dependent hidden-site permutations keep
constraints (i)–(iii) of `SM:108` (read relative to the transported reference graph) is not
examined; the case is outside the realization class in any event.

**Conditional observation (time-indexed case).** Lemma 4.2 and Proposition 4.3 are retained as a
conditional mathematical observation without established physical consequences, by owner decision
("Retain the time-indexed case as a conditional mathematical observation without established
physical consequences." (#1694 comment 7310007289, `amaybaum`, 2026-12-01T11:42:01Z)). Their condition is that time-indexed descriptions be
treated as descriptions of a realization; S1's realization class, fixed by posit (xvi) ("Keep posit
(xvi) unchanged."), does not contain them, and none is admitted here. The corpus hits for
`time-dependent` (`Main:656`, `Main:660`) concern representation-level freedoms: time-dependent
visible kernels of one fixed bijection, and the time-dependent invisible deformations of coherent
lifts (E2.7), whose nonuniqueness `Main:660` records as "carried by time dependence specifically".
Those are reported to S5 as the representation-side counterpart of Proposition 4.3, not used here.

**Q3b verdict: negative on S1's realization class** (Proposition 4.1): no datum-preserving class on
the state-dependent graph class meets the local-gauge criterion. The conditional observation above
moves hidden sites only, and has no established physical consequence.

## 5. K8 record

Every R verdict at `D_I^rel` in §3 and §4:

| R verdict at `D_I^rel` | Kind at coordinate `D_I` without H-ATT | `D_I^rel` is the L-quotient? | Result |
| --- | --- | --- | --- |
| `G_rel` (a) | R | — | content at the coordinate datum; not an L-quotient verdict |
| `G_rel` (b), (c) | L | yes (S1 Lemma 7.1, Definition 7.2) | non-gem (coherence relabelling) |
| translations, point-group elements | L (Y on states) | yes | non-gem |
| (J) on hidden sites | R at `D^pop` per window | — | not an L-quotient verdict |
| time-dependent hidden relabellings | R (descriptions; Lemma 4.2) | — | not an L-quotient verdict; conditional observation only (§4) |

No positive for diffeomorphism-type redundancy on the observer's region is obtained at `D_I^rel`.

## 6. Q3c: H-ATT, withdrawn

**Decision.** "Withdraw H-ATT and document why it does not provide an independent physical
explanation." (#1694 comment 7310007289, `amaybaum`, 2026-12-01T11:42:01Z). H-ATT is used in no verdict of this note. Q3c is not run. The
documentation follows; it rests on two structural lemmas and S1's results, none of which uses H-ATT
as a premise.

**Lemma 6.1 (covariance gives the L-quotient).** *Let an interface rule `x ↦ I(x)` be covariant,
`I(g·x) = g·I(x)` for every relabelling `g` (H-ATT's test (i)). Then
`D_{I(g·x)}(g·x) = (g_V)_* D_{I(x)}(x)`, so every relabelling of a realization is R at the datum read
through the rule modulo visible labels, and that datum restricted to the relabelling orbit of `x` is
`D_I^rel`.* A (S1 Lemma 7.1).

**Lemma 6.2 (marker).** *If the rule depends on the dynamics only and the automorphism group
`{g : gφg^{-1} = φ}` acts transitively on sites (for example a translation-invariant rule on a
periodic lattice), a covariant rule selects no proper nonempty region.* A: covariance gives
`I(x) = g·I(x)` for each automorphism `g`, so the selected region is invariant under a transitive
group. A proper region needs a marker in the state, and the R class is then at most the marker's
stabilizer (H-ATT's test (ii)).

**Why H-ATT gives no independent physical explanation.**
1. *On the relational datum, its R verdicts are K8 non-gems.* By Lemma 6.1 any interface rule that
   passes H-ATT's own covariance test turns every relabelling of a realization into R exactly as
   `D_I^rel` does: the L-quotient. K8 reports such verdicts as coherence relabellings. H-ATT therefore
   adds nothing to S1's hypothesis-free relational datum for transformations of one realization.
2. *Its stated consequence cannot be tested independently.* The consequence (observers whose regions
   carry isomorphic record structures have equal data whatever their site labels) becomes a checkable
   statement only once a record-structure datum `r` and a label identification `β` are fixed (S1 §12).
   Its condition reads `r_{I_1}(x_1) = β_* r_{I_2}(x_2)` and `D_{I_1}(x_1) = β_* D_{I_2}(x_2)`. For
   every choice of `r` its truth is already settled by S1:

   | Choice of `r` relative to `D` | Status of the consequence | Basis |
   | --- | --- | --- |
   | `r` determines `D` (`r = D`, or finer) | true by definition; no observation can contradict it | S1 §3 order |
   | `r` strictly coarser than `D` (e.g. `r = D^pop` or `D^pas`, `D = D^coh`) | false: two observers with equal `r` under `β` and unequal `D` exist, in two systems (S1 E1) and in one system (Example S3-1) | S1 Prop. 3.2 (O1); Example S3-1 |
   | `r` the coupling graph or causal cone of the region alone (the plan's own example of graph-intrinsic data; incomparable with `D`) | false: `φ(v,h) = (v⊕h, h)` and `φ'(v,h) = (v⊕h, h⊕1)` have the same dependency graph (`v` reads `{v, h}`, `h` reads `{h}`), but `Φ_2 = id` for `φ` and `Φ_2 = XρX` for `φ'` | S1 Example E5 |

   With `r` the graph together with the local rule on the cone, `r` determines the windowed data
   (`GR:112`, `GR:132`) and the case falls in the first row. So, for every choice of `r` the plan
   defines, the consequence is either empty or contradicted by S1's own constructions. Choosing `r` would
   select the outcome; neither choice is a prediction beyond the material H-ATT was formulated from.
3. *Its motivation does not single out a region.* By Lemma 6.2 a rule that depends on the dynamics
   alone cannot identify a proper region in a symmetric system; the identification needs a marker in
   the state. The marker's stabilizer then bounds the R class.

**Consequence for objective 3.** Without H-ATT, and with no other relational-interface hypothesis
constructed (as the plan states), there is no route in this investigation to diffeomorphism-type
redundancy on the observer's own region. A transformation that moves the observer's sites is L at
the coordinate datum, and its R verdict at `D_I^rel` is the L-quotient (§3, §5). This negative is
scoped to the constructions tested; it is not a statement about every observer-level extension.

**Example S3-1 (one system).** Bits at sites `a`, `b`, `y`; `φ(a, b, y) = (a, b, y ⊕ b)`; uniform prior.
Observer 1 at `V = {a}`, observer 2 at `V = {b}`, `β : a ↦ b` on values. Passive records: both
constant, equal laws under `β`. Coherent data: at `{a}` the hidden part `(b, y ⊕ b)` does not depend
on `a`, so `Φ_1 = id`; at `{b}` the hidden part `(a, y ⊕ b)` differs between the `b`-branches, so
`Φ_1` is complete dephasing. (S1 E1 embedded in one system; checked by the coherence formula of
`Main:338`.)

## 7. Q3d: what a continuum statement would need

No continuum claim is made. A statement that a discrete local-gauge R class converges to
diffeomorphism redundancy would need all of the following, none established:
1. a discrete local-gauge R class that moves sites on the realization class: none exists there
   (Proposition 4.1); the time-indexed case is a conditional observation, moving hidden sites only;
2. for the observer's own region, content beyond the L-quotient (§5), which needs a relational
   interface hypothesis that survives K8; H-ATT is withdrawn (§6) and none other is constructed;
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

**Owner decisions recorded** (#1694 comment 7310007289, `amaybaum`, 2026-12-01T11:42:01Z): posit (xvi) unchanged; the time-indexed case
retained as a conditional mathematical observation without established physical consequences;
H-ATT withdrawn, with the reason documented in §6; S3's conclusions provisional until independently
reviewed (review done: `GAUGE-S3-REVIEW.md`, corrections applied, §11); all three overall outcome
classes preserved.

**S4 carries:** §3's rows `G_rel` (a) (hidden-supported, within-factor bijections included: R) and
`G_rel` (b) (within `V`: L, R only in instances that fix the data); Lemma 2.1 with its qualification
(L in general off the hidden-supported forms, R in instances where the conjugate has the same datum,
which depends on `φ`); the hidden-supported versus visible split.

**S5 carries:**
- no diffeomorphism-type positive on the observer's region;
- the hidden-site local-gauge class is a conditional mathematical observation without established
  physical consequences, outside S1's realization class (posit (xvi) unchanged), with hidden-label
  content only (Proposition 4.3, productivity note);
- every `D_I^rel` R verdict for visible relabellings is non-gem under K8;
- H-ATT is withdrawn (§6); without it there is no route to diffeomorphism-type redundancy on the observer's own region;
- the local-gauge criterion is not met on S1's realization class (Proposition 4.1, corrected: every
  datum-preserving relabelling between single-map realizations is fixed by its initial element), a
  negative scoped to that class;
- the strengthened H-ATT documentation (§6): for every record datum the plan defines, including the
  graph-only datum (refuted by S1 E5), the consequence is either empty or contradicted;
- Q3d's conditions are unmet.

## 10. Established and open

**Established here (A or D; independently reviewed, corrections applied):** Lemma 2.1, the §3 table, Propositions 4.1 and 4.3,
Lemma 4.2, Lemmas 6.1 and 6.2, Example S3-1, the §5 K8 record.

**Open:** the continuum conditions of §7; a relational-interface hypothesis other than H-ATT (none is constructed
here, as the plan states).

## 11. Review disposition

Review `GAUGE-S3-REVIEW.md` (ACCEPT WITH NITS) of the note at `c04c2a3d`.

| Finding | Change |
| --- | --- |
| 1 (required) | Proposition 4.1 restated: a datum-preserving relabelling between single-map realizations is fixed by its initial element (`σ_t = φ'σ_{t−1}φ^{-1}`); the `c^t` sequences are recorded; the negative stands |
| 2 (required) | §6 reason 2, third row: the graph or causal-cone datum, refuted by S1 E5; the graph-plus-rule case noted as row 1; the conclusion holds for every `r` the plan defines |
| 3 | Lemma 2.1: "L in general, R in instances where the conjugate has the same datum" |
| 4 | Proposition 4.3: the `SM:108` constraints under time-dependent hidden-site permutations recorded as not examined |
| 5 | Proposition 4.3: why it is not labelled diffeomorphism-type |
| 6 | §9: S4 carry names `G_rel` (a) and (b) and carries finding 3's qualification; S5 carry adds corrected Prop. 4.1 and the strengthened H-ATT documentation. `GAUGE-S4.md` updated to match |
| Status | the provisional marking replaced by the review record (§0) |
