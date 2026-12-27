# Independent review: GAUGE-S3.md (#1694, plan step S3)

- **Object reviewed.** `verification/programmes/gauge/oi-gauge-unification-1694-20261201/GAUGE-S3.md`
  at `c04c2a3d6b264cba867b6b2e410eae7650a2ac57`, on branch `research/gauge-unif-1694-20261201`. It
  executes S3 of the plan at `e708e850`, as amended by owner decision 7309633108. Corpus
  references are to `main` `29e3f44b`.
- **Reviewer.** A non-author agent session. It is the same reviewer as for the plan and S1, and it
  did not write S3. Work was read-only: no build, computation or GitHub write.
- **Owner records checked.** I checked the S3 note's quotations against three owner comments on
  #1694; all are quoted exactly:
  - 7309074522, by `amaybaum`, 2026-12-01T11:02:06Z: plan approved, three outcome classes
    preserved;
  - 7309633108, by `amaybaum`, 2026-12-01T11:25:53Z: P may be introduced after S1;
  - 7310007289, by `amaybaum`, 2026-12-01T11:42:01Z: S3 decisions, conclusions provisional.

## Verdict: ACCEPT WITH NITS (conclusions remain provisional until the two corrections are applied)

S3's verdicts follow the plan's rule. They are a Q3b negative on S1's realization class, a
conditional time-indexed observation, and no diffeomorphism-type positive on the observer's own
region, with every relational-datum verdict passing through K8. Each is correctly scoped. Lemma 4.2,
Lemma 6.1, Lemma 6.2 and Example S3-1 are correct by hand. The boundaries with #1049 and #873 are
respected. Nothing relies on H-ATT.

Two required corrections leave every conclusion intact:

1. Proposition 4.1 is false as worded, though its conclusion holds with a corrected argument.
2. One row of the H-ATT documentation misstates the case space. The correct row strengthens the
   withdrawal.

## Check 1: verdicts, layers, scope, direction

### Lemma 4.2 (telescoping)

For `φ'_t = (id×σ_t)φ(id×σ_{t−1})^{-1}`, the product is
`U'_t⋯U'_1 = (1⊗P_{σ_t})U^t(1⊗P_{σ_0})†`.

- **Coherent and population data.** The initial factor is absorbed by the prior `σ_0·ω`, and the
  final factor cancels under `Tr_H`. So `D^coh` and `D^pop` agree at every `t`.
- **Instrument data (`D^comb`).** Between steps the pair `(1⊗P_{σ_s})†(ℐ⊗id)(1⊗P_{σ_s})` acts as
  `ℐ⊗id`, because visible-only instruments commute with hidden conjugation. Hence `D^comb` agrees.
- **Passive data (`D^pas`).** The visible trajectories are unchanged, so `D^pas` agrees.
- **Block-word data (`D^bw`).** The note correctly marks it as undefined for time-indexed
  descriptions.

Layer A. **Correct.**

### Proposition 4.3

Independent per-site, per-step choices `g_{i,t}` make the hidden coordinate evolution after any `t₀`
underdetermined at fixed data. This is §1.1's local-gauge criterion. The moved sites are hidden; R at
the coordinate datum means K8 is not triggered; and the productivity note is accurate (the content is
S1 Lemma 4.1 applied at each step). **Correct.**

The plan makes "local gauge and sites move" only a *necessary* condition for the label
"diffeomorphism-type" (S3 decision rule). So withholding the label here is consistent with the rule,
not merely with the owner's decision. See finding 5.

### Example S3-1

The system is `φ(a,b,y) = (a,b,y⊕b)` with uniform prior.

- **At `V={a}`.** The hidden part `(b, y⊕b)` is independent of `a`, so `Φ_1 = id`.
- **At `V={b}`.** The hidden part `(a, y⊕b)` differs between the two `b`-branches, so `Φ_1` is
  complete dephasing.
- **Passive and population data.** Both are equal under `β`: constant trajectories from a uniform
  bit.

**Correct.** Note that `φ² = id`, so the difference is at `t = 1`.

### Lemmas 6.1 and 6.2

- **Lemma 6.1** is S1 Lemma 7.1 composed with covariance. **Correct.**
- **Lemma 6.2.** For automorphisms `g` (`g·x = x`, which uses the invariant uniform prior),
  covariance gives `I(x) = g·I(x)`. A region invariant under a group acting transitively on sites is
  empty or the whole site set. **Correct.**

### Lemma 2.1 and the §3 table

Spot-checked. They are consistent with S1's Lemma 7.1, S1's §8 table and the corrected Prop. 7.4
(translation-invariant prior). One exception is finding 3. The K8 record (§5) covers every R verdict
at `D_I^rel`, as re-review finding R3 required.

### Anchors

The following anchors are correct:

- `Main:656` and `Main:660`, the two `time-dependent` hits in Main;
- `Main:660`'s quotation, "carried by time dependence specifically";
- `Main:740` item (xiii);
- `SM:104`, `SM:108` and `SM:112`.

## Check 2: scope of Q3b and of the time-indexed case

- **The Q3b negative** is stated "on S1's realization class (one map; posit (xvi), unchanged)" in
  §1, §4 and §9. The constructions-only caveat is in §6. **Correctly scoped.** Its proof needs the
  correction in finding 1.
- **The time-indexed case** is labelled a "conditional mathematical observation without established
  physical consequences" in §1, §4 and §9, with its condition named. Its productivity note says it
  constrains no dynamics and says nothing about visible sites. The S5 carry repeats the label. **No
  physical consequence is claimed.**

## Check 3: the H-ATT withdrawal

- **Reason 1** (covariance gives the L-quotient, so the verdicts are K8 non-gems) is accurate by
  Lemma 6.1. H-ATT's own test (i) is exactly that covariance.
- **Reason 3** (a rule that depends on the dynamics alone selects no proper region in a symmetric
  system, so a marker is needed) is accurate by Lemma 6.2.
- **Reason 2** is accurate in its conclusion, but one row is wrong (finding 2).
- **No surviving reliance on H-ATT.** No verdict in S3 uses it. §7 item 2 and the S5 carry mention
  it only as withdrawn. Lemmas 6.1 and 6.2 do not assume it. K8 is applied in its relational-datum
  form.

## Check 4: hypotheses, boundaries, carry-forward

- **Hypotheses.** None is unstated. The time-indexed condition is named and not admitted. Posit
  (xvi) is unchanged, as the owner decided.
- **#1049.** §8 reports classifications only and states that none makes an affine offset or a
  coordinate change an admissible OI gauge transformation. **Respected.**
- **#873.** No field equations, coupling or curvature step appear; Q3d lists the continuum
  conditions without claiming any. **Respected.**
- **Carry-forward.** It is correct, apart from finding 6.

## Findings

**1. (Required correction.) Proposition 4.1 is false as worded; its conclusion holds by a different
argument.**

- **The claim.** "On S1's realization class, which consists of iterates of one map, every
  datum-preserving relabelling class is time-independent", because S1's morphisms are conjugations
  by one `Ψ`.
- **A counterexample.** Time-dependent hidden relabellings can carry one single-map realization to
  another.
  - Take `φ = id` on `C_V×C_H` with a hidden bit, and `σ_t = flip^t`.
  - Then `φ'_t = (id×flip^t)(id×flip^{−(t−1)}) = id×flip` for every `t`: a single map.
  - By Lemma 4.2 it is `D^coh`-equal to `φ`, since both give identity channels.
  - It is not conjugate to `φ = id`, so no time-independent `Ψ` relates the two.
  - More generally, `σ_t = c^t` with `c` a hidden bijection commuting with `φ` gives the
    single-map realization `(id×c)φ`.
- **The correct argument.** If both descriptions are iterates of single maps `φ` and `φ'`, then
  `σ_t = φ'∘(id×σ_{t−1})∘φ^{-1}` (restricted to the hidden factor), so the whole sequence is fixed
  by `σ_0` and `φ'`. Nothing is an arbitrary function of time, and the local-gauge criterion fails.
  The conclusion "no class on S1's realization class meets the criterion" therefore stands.
- **Fix.** Replace "every datum-preserving relabelling class is time-independent" with "every
  datum-preserving relabelling between single-map realizations is determined by its initial
  element (`σ_t = φ'σ_{t−1}φ^{-1}`), so no class meets the local-gauge criterion". Note that the
  `c^t` sequences exist, and lie in S1's category: the example pair is (iii)-related through the
  trivial hidden sector.

**2. (Required correction to the documentation.) Reason 2's third row ("`r` incomparable with `D`:
no such datum is defined in S1 or the plan") is inaccurate.**

- **The missing case.** The plan's own statement of H-ATT defines the interface by graph-intrinsic
  data, "for example the causal cone of a region". A record datum consisting of the local coupling
  graph or causal cone alone is defined by the plan. It is incomparable with `D`.
- **What happens in that case.** H-ATT's consequence is refuted on S1's own examples. In S1 E5,
  `φ(v,h) = (v⊕h,h)` and `φ'(v,h) = (v⊕h,h⊕1)` have the same dependency graph (`v` reads
  `{v,h}`; `h` reads `{h}`), but `Φ_2 = id` for `φ` and `Φ_2 = XρX` for `φ'`.
- **Where the other readings fall.** With `r` = graph plus local rule on the cone, `r` determines
  the windowed data (`GR:112`, `GR:132`), and the case falls in row 1, true by definition.
- **Fix.** Replace row 3 with this graph-only case, "false (S1 E5: same coupling graph, different
  data)". The conclusion, that the consequence is either empty or contradicted, then holds for every
  choice of `r` the plan defines. That is stronger than the current text.

**3. (Nit.) Lemma 2.1 overstates its decision rule.** "Its kind at fixed `I` depends only on its
action on the visible coordinate … otherwise … L" contradicts §3 row (b) ("R only in instances that
fix the data (`ST2_pairA`)"): whether the datum is preserved also depends on `φ`. Change it to
"otherwise L in general, R in instances where the conjugate has the same datum".

**4. (Nit.) Proposition 4.3's place on the state-dependent graph class is not checked.** The
proposition is stated for time-indexed descriptions in general. Whether time-dependent hidden-site
permutations keep constraints (i)–(iii) of `SM:108` (read relative to the transported reference
graph, §4 "Class") is not stated. Since the case is outside the realization class anyway, one
sentence suffices: either "not examined" or the check.

**5. (Nit.) State in the text why Proposition 4.3 is not labelled diffeomorphism-type.** Proposition
4.3 literally meets "local gauge holds and sites move". Add one sentence: under the plan's S3
decision rule that is a necessary condition for the label, not a sufficient one, and the moved sites
are hidden and the case is outside the realization class. This prevents a later reading of §1 as a
diffeomorphism-type positive.

**6. (Nit.) The carry-forward lists need small changes.**

- **S4.** The list cites "§3's rows for site-dependent internal bijections", but §3 has no such
  row; they are inside `G_rel` (a) and (b). Name those rows. S4 should also carry finding 3's
  "R in instances" qualification, because Q4a/Q4b depend on it.
- **S5.** It should carry the corrected Proposition 4.1 argument (finding 1), and the strengthened
  H-ATT documentation (finding 2).
