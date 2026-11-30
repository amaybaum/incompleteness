# O-ACC2 under #914: evidence review before the plan (rev 1)

**Standing.** This is a read-only evidence review for the non-product O-ACC successor. It is a bounded, paper-only unit under #914 with Claude as writer, authorized by owner `amaybaum` at [#914 c.7272089508][auth] (recorded 2026-11-30T07:45:32Z). The owner's direction, quoted there verbatim, reads: "For O-ACC, build directly on LAW-LIFT and O-P2G. Prioritize independently justified probability laws rather than distributions selected to produce the desired observational behavior. Probability-law sourcing should now be a major scientific direction within OI–QM reconstruction." The same decision requires independent plan acceptance before any argument.

- **Base.** `main` at `bfb66ac3` (the #1650 merge).
- **Delta from `ebf4dcc3`, the rev 0 base:**
  - the LAW-LIFT record directory (#1648, merged at `5d5c4a2c`);
  - the O-P2G record directory (#1650, merged at `bfb66ac3`);
  - #1652's paper corrections (`5f228a6a`). These are in-line edits in SM, Substratum, Computation, the book and the README. None of them touches a line cited here: SM:296,298 and Substratum:58,407 are unchanged, and `papers/Main.md` and every other record cited below are byte-identical across the delta.
- **Records read on `main`.**
  - LAW-LIFT: `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/` (PLAN `ef90421b`, REPORT `ce537ac7`, PRESERVATION).
  - O-P2G: `verification/programmes/oi-qm/reconstruction/o-p2g-914-20261130/` (EVIDENCE and PLAN `9b3e6f2c`, REPORT `cebc8364`, PRESERVATION `fc831860`).
- **Issue text.** Read through the REST API on 2026-11-30 between 07:45Z and 07:55Z: comments 6563978459, 6941836991, 6943163230, 7270573248, 7270669930 and 7272089508, and the #914 body.
- **Method.** No computation was run, and no candidate law or control was found by search over configurations.

## 1. What O-ACC asked and what was found

**The obligation.** The #914 body row reads "O-ACC: Is one retained tick of access native?". Its obligation text is the native-access audit at [#914 c.6563978459][oacc-audit], r2, dated 2026-11-01. The audit's question was: "For an embedded, declared region V under the named full-support prior μ = counting measure on finite S (H-μ; Main Lemma 3), is one tick of retained previous-slice access *native*, i.e. physically derived from V's own coupling under the rule?"

- **Overall verdict: CONVENTION-H-2s.** The previous slice is a state coordinate (DERIVED, relative to the second-order form), but its accessibility is everywhere declared.
- **The H-cur quantity.** The audit's §3 records `I(cur_t ; cur_{t+1}) = 0` under the counting measure "for every copy-form bijection", citing P2-G A′.
- **§6 item 2, the exits.** The audit gives three exits for the earliest physical ingredient, which it names "O-RET's first tick". A first tick "must therefore come from outside those hypotheses":
  - "a step not of copy form";
  - "observer-level apparatus (MR★ M.3 (iii))";
  - the [C: prior] exit, quoted in full: "a prior other than the counting measure: restricted support, with every y-section X_y proper (necessary, not sufficient), for exact recovery; any non-uniform prior for approximate recovery (P2-G's ε-family exhibits it under a non-uniform full-support prior). That is O-RDY's question, carried as [C: prior]."
- **Scope.** The audit adds that "These are scoped negatives, not a no-go for any observer-level extension."

**The bounded unit (#1357, merged at `d4d0a070`).** The plan and owner scope are at [#914 c.6941836991][oacc-auth], and the checkpoint is at [#914 c.6943163230][oacc-result]. The record is `verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md`. It selected U1, equal-size finite read regions chosen from the previous slice, on SM's exact rule `φ(x,y) = (y, Ay − x)` (`papers/SM.md:296,298`).

- **Proposition 1** (finite torus, product counting law H2-F): `Pr(M=m, J=j, U=u | s) = Pr(M=m, J=j | s) q^{−k}`.
- **Proposition 2:** exact recovery from `(J,U)` is equivalent to recovery from `J` alone, both directions proved. Equation (2) gives the address-only posterior.
- **Proposition 3:** the same on `ℤ^d` under a supplied product-uniform law (H2-I).

The independent review returned ACCEPT WITH CHANGES. The result is graded ELABORATING, and the physical verdict is **UNSOURCED / NOT PASSED**. The record's §5 says: "No result is claimed for the other U-classes or a physically produced non-product prior."

**Layer.** Propositions 1–3 are [P] on `main`, with one independent model review. They are reconstructed in `physical-source-hypotheses-20261118/LEDGER.md:424-430` (R-U).

## 2. What "non-product successor" means concretely

The successor keeps the rule, the U1 readout class (H3), exact recovery (H4) and the address/value split. It changes only the law: an invariant law `μ` on the pair of consecutive slices other than product Haar (H2-I) or the torus product counting law (H2-F).

Every step of Propositions 1–3 uses one fact: under the product law, `X` is product-uniform given `Y = y`, so `Z = Ay − X` is uniform and independent of `Y`. Under an invariant law, the pair `(Y, Z)` has the law of `(X, Y)`. Two cases follow.

- **The law correlates consecutive slices.** Then `Z` can carry information about `M = m(Y)` beyond the address `J`: a value channel.
- **The slices are independent but not uniform.** Then `U` is not uniform. Whether it carries message information is decided by the plan's S1⇐ (PLAN §3), which states that it does not, for every invariant law with independent slices.

## 3. Probability laws on `main` and their justification

**The independence test.** The test for laws is LAW-LIFT's closed Q0 list (PLAN `ef90421b`, "Q0: closed list, fixed now"). It traces to two sources:
- P2-MIN's Q0 clauses (G) and (S) and its tuning test (`p2-min-20261127/PLAN.md:62-76`);
- the owner's ruling that invariance alone does not qualify.

| Law | Source on `main` | Criterion it meets | Standing |
|---|---|---|---|
| A1 product Haar | `papers/Main.md:56` (Lemma 3); `nr1-near-return-20261116/NR-1.md:103`, Prop. 4.3 (`:313`); `r1-inf-20261119/RESULT.md` Lemma 2, Prop. 3 (P-ED) | Maximal entropy density among laws invariant under `φ` and translations; infinite-volume limit of Lemma 3's counting laws | Q0 entry A1. R1-INF is a writer's research record (§7.6) |
| A2 cubic-torus counting law, lifted to periodic configurations | `Main.md:56`; NR-1 `:103`, `:313`; R1-INF Lemma 1 | Lemma 3's measure on a finite representative; `L` free (tuning test) | Q0 entry A2. Independent uniform slices, as in O-ACC's H2-F |
| A3 Cesàro limits from Bernoulli product laws, parameter in `(0,1)` | `papers/Substratum.md:58`, `:407`; C-ENV `REPORT.md:241-252` | Low-entropy initial condition, "unselected" (P2-MIN r2 `:193-194`) | Existence and identity **open**: needs the Pivato–Yassawi diffusivity hypothesis for the second-order rule (C-ENV `REPORT.md:247`, D1) |
| Generalized Gibbs family of the `d = 1` selected update, `α² ≡ 1` | R1-INF Prop. 6 (`RESULT.md:212-245`) | Maximal entropy at fixed densities of the movers `a_z = u_z − αv_{z+1}` and `b_z = u_{z+1} − αv_z`, which are conserved additive quantities of range 2 (see below); `2(q−1)` free parameters for `α = 1` | **Not on Q0's list.** `d ≥ 2` analogue "not determined" (R1-INF `:240`, `:461`) |
| Thermal and KVP Gaussian laws on the real lift | P2-MIN `REPORT.md:161-175`; `REPORT-r2.md:314-315` | Maximal entropy at a fixed mean of a conserved quadratic form | (S) fails: "infinitely many" conserved forms, so the choice of form and the scale are free. Real carrier (LAW-LIFT excludes x6) |
| Node 10 / x5, x4–x8, C-ENV Lagrangian class | P2-MIN r2 `:190-196`, `:332`; C-ENV `REPORT.md:16`, `:27` | none | Fail Q0, are empty, or are not laws in `Inv` |
| natprep-1 untunedness U1–U4 | `natprep-1-20261119/RESULT.md:131-147` | U4: a positive on an open parameter set | A diagnostic, not justification (`:146-147`) |
| (IP), (IL), (NR) | `Main.md:62`, `:282` | Hypotheses of particular results | Not adopted |

**The constraint-set choice in the Gibbs family.** At `d = 1`, `q = 2`, `α = 1`, the movers are transported rigidly (`a′_z = a_{z−1}`, `b′_z = b_{z+1}`). So every local function of `a` alone, or of `b` alone, is a conserved additive density; one example is `a_z a_{z+1}`. The consequences depend on which set is fixed.

- **All such densities fixed.** Maximal entropy gives the fibre lift of `λ_a ⊗ λ_b` for arbitrary shift-invariant `λ_a`, `λ_b`. That is an infinite-dimensional class, and it includes target-selectable laws.
- **Single-mover (range-2) densities fixed.** Only this choice gives R1-INF's two-parameter Bernoulli family. Range 2 is the range R1-INF counts on tori (`RESULT.md:225-227`, by exact finite computation, not proof).

The choice of constraint set is the same freedom on which P2-MIN's (S) ruling turns for the real lift.

**The maximal-entropy principle on `main`.**
- Lemma 3 (`Main.md:56`) selects the counting law among invariant laws on a finite representative, with no constraint.
- Ledger item (iv) (`Main.md:738`) reads "the maximal-entropy invariant measure compatible with the observer's records", on a finite representative. R1-INF Prop. 7 shows that, with Haar as reference and a record cylinder as constraint, this reading becomes a conditional law: a preparation, not an invariant law.
- No record on `main` reads item (iv) as a constraint by conserved densities.

## 4. What LAW-LIFT and O-P2G jointly imply for any candidate law

**Standing of both records.** Both are on `main` and preserved under §A.46 item 8.

| Record | Plan acceptance | Result review | Verification gap |
|---|---|---|---|
| LAW-LIFT (PRESERVATION) | Plan accepted at `ef90421b` | REJECT at `1d592bff` (text), then a targeted re-check ACCEPT-WITH-NITS, with nits applied at `ce537ac7` | "Independent mathematical verification beyond model review is outstanding for established-claim use" |
| O-P2G (PRESERVATION `fc831860`) | ACCEPT-WITH-NITS at `fbb742d1`, nits applied at `9b3e6f2c` | ACCEPT at `cebc8364` | Same wording as LAW-LIFT |

Both records are [P] on `main` with model review. Under §A.46 item 7, the successor re-derives every step its verdicts rely on.

1. **Fine-tuning under noise (LAW-LIFT §5, Q4).** Take the chain `X ↦ φX` followed by i.i.d. symmetric flips of the current slice. Its stationary laws satisfy `ν̂(a,b) = (1−2ε)^{|a|} ν̂(A(a,b))`. Since `A(0,b) = (b,0)`, every nonzero label has a nonzero current component at least every second step. So product Haar is the unique stationary law for each `ε ∈ (0,1)`.
   - LAW-LIFT states this at `(2,1,3)`, but the step uses no property of `d`.
   - It makes **every** invariant law other than Haar FINE-TUNED under this noise, not only the lift positives.
   - LAW-LIFT §9 attributes the first-order analogue to Toom et al., *Discrete local Markov systems* (1990), and to Lebowitz, Maes & Speer, *J. Stat. Phys.* 59 (1990). These are pointers, not re-read.
2. **Q0 verdicts (LAW-LIFT §4).**
   - Every non-Haar algebraic law fails Q0: C-ENV Theorem 1(c) and the A2 tuning test.
   - `μ_{K_σ}`, K-stag and `μ_{K4}` fail Q0.
   - A3 is INCONCLUSIVE.
   - The positives are degenerate in kind: diagonal transport, or period-2 orbits (§7).
3. **The measure-class obstruction (O-P2G D1, D2, L2).**
   - **D1.** For a copy-form Borel bijection under H-ac(t), no nontrivial `f` is exactly recovered from current-slice single-time readouts at `t` and `t+1`.
   - **D2.** H-eq(λ) gives H-ac at every tick.
   - **L2.** Exact two-tick recovery is equivalent to nontriviality of the completed common σ-algebra `(σ(R_t) ∨ 𝒩) ∩ (σ(R_{t+1}) ∨ 𝒩)`.
   - **Link to O-ACC.** VR-exact with a constant address is O-P2G's two-tick recovery restricted to finite-cylinder readouts at `t+1`. A law giving it must lie outside H-ac, and in particular must not be equivalent to product Haar.
4. **The readiness trap (O-P2G D4, §5).**
   - A topologically full-support atomic prior on I1 (`d = 1`, `ℤ/2`) admits exact two-tick recovery. It is selected for the recovery it permits, which is readiness, not a sourced law.
   - O-P2G's PRESERVATION lists "Recovery under non-atomic full-support priors singular to product Haar" as open.
   - The Gibbs family members other than the uniform one are non-atomic, full-support and singular to Haar, so they lie in exactly that open class.
5. **AW-HAAR / F-B ([#914 c.7270573248][awhaar], unverified).** The law that passes Q0 forbids records, and the laws that permit them are chosen for the target. LAW-LIFT §8 and its PRESERVATION record F-B as untested beyond LIFT.

**Consequences for a candidate law.**
- (i) It counts only if it passes a fixed independence test that makes no reference to the record (items 2 and 4).
- (ii) Any law other than Haar is, as a consequence, FINE-TUNED under current-slice flip noise (item 1). This is a property any non-Haar candidate has, not a condition for counting.
- (iii) A law supporting an exact constant-address record lies outside H-ac (item 3).
- (iv) Value-channel information requires correlated consecutive slices. This is the plan's S1, to be proved in the unit.

The only family on `main` that is not chosen for a target and has correlated slices is R1-INF's `d = 1` Gibbs family. Its range-2 constraint set and its parameters are both free (§3).

## 5. Internal novelty search (§A.19)

**Scope and time.**
- `git grep` over `papers/`, `book/` and `verification/` at `ebf4dcc3`, from 2026-11-30T07:49:48Z to 07:55:11Z, interleaved with §6.
- A supplementary run for the rev 1 patterns below at `bfb66ac3`, 08:09:42Z.
- The LAW-LIFT and O-P2G record directories were spot-checked (now on `main`).
- #914: the comments listed in Standing, and the body.

**Patterns.**
- External names: `non-product`, `nonproduct`, `Pivato`, `Yassawi`, `harmonically mixing`, `diffusiv`, `asymptotic(al)? randomi`, `Cesàro`/`Cesaro`, `Toom`, `Lebowitz`, `Gács`/`Gacs`, `Lind`, `Miyamoto`, `Host…Maass`, `Ferrari…Maass`, `Casse`, `Marcovici`, `Sablik`, `Kifer`, `Kari…Taati`, `Rigol`.
- Selection principles: `zero-noise`, `stochastically stable`, `stochastic stability`, `Jaynes`, `maximum/maximal entropy`, `measure of maximal entropy`, `generali[sz]ed Gibbs`, `GGE`, `conserved densit`.
- Slice independence: `product of (its|the) marginals`, `slices? (are )?independent`, `independent (consecutive )?slices`, `consecutive slices`, `invariant-product`, `(IP)`.
- O-ACC vocabulary: `previous slice`, `previous-slice`, `O-ACC`, `value channel`, `address channel`, `address-only`, `two-time (correlation|law)`.
- Other: `mover…(law|density|conserv)`.
- Rev 1 additions: `mutual information`, `I(cur`, `A′`/`A-prime`.
- JSON was excluded for the mover pattern and the rev 1 additions.

**Found, with attribution.**
- **The finite counting-measure case of S1⇐ is prior corpus.**
  - P2-G A′ states independence of consecutive current slices under the uniform prior for every copy-form bijection (#914 c.6563955678, preserved via O-P2G D5 on `main`).
  - The audit's H-cur zero `I(cur_t; cur_{t+1}) = 0` is the same fact (c.6563978459 §3, quoted in `o-ret-routes-20261103/SOURCES.md:40`).
  - O-ACC Proposition 1 is its joint-law form for the previous-slice address (`O-ACC.md:244`).
- **R1-INF:**
  - Lemma 2 (unique maximal entropy density = Haar);
  - Prop. 3 (P-ED);
  - Prop. 6 (movers and the Gibbs family, NEW at `:443`);
  - Prop. 7 (records-compatible maximal entropy is conditioning);
  - the E/N/U table `:330-345`.
- **P2-MIN.** Constrained maximal entropy on the real lift fails (S) (`REPORT.md:161-175`).
- **C-ENV:**
  - Theorem 1(c);
  - R3;
  - D1, asymptotic randomization open (`REPORT.md:236-256`, `:311`; `PRESERVATION.md:81`, `:110`).
- **Pivato–Yassawi applicability open.** `phase1-post-a1-obstructions-20261127/REPORT-r3.md:216`.
- **Slice independence under product reference laws.** `p8-p12-forward-request-1411-20261119/RESULT.md:55`; `p8-p12-rounded-cubic-20261119/RESULT.md:29`.
- **natprep-1 U1–U4.** `RESULT.md:131-147`, `:179`.
- **Main.** (IP) (`Main.md:282`) and ledger item (iv) (`Main.md:738`).
- **O-ACC R-U.** `physical-source-hypotheses-20261118/LEDGER.md:424-430`, `:473`; `RANKING.md:63`.
- **The flip-noise uniqueness step and its first-order pointers.** LAW-LIFT REPORT §5 and §9 (`:224-247`, `:327`).
- **Unrelated hits:**
  - Jaynes–Cummings;
  - canonical typicality;
  - Toom/Gács in `o-ret-routes-20261103/DESIGN-PULSE.md:481`;
  - hydrodynamic conserved densities;
  - matrix "A′" notation in approximation units;
  - mutual-information uses in unrelated preregistrations.

**Not found in the searched record.** "New" means only this.
- A characterization of the O-ACC value channel for a general invariant law, rather than a product one.
- Statements about previous-slice records, or about the address/value split, under the Gibbs family.
- The effect of coincidence mod `L` on O-ACC's uniform factor under the lifted A2 law.

The flip-noise uniqueness for `d ≠ 3` is not stated, but LAW-LIFT's argument covers it unchanged, so it is treated as prior corpus.

## 6. External literature search

**Scope.** Web search on 2026-11-30, within the window of §5 (07:49Z to 07:55Z). Only bibliographic records, abstracts and secondary descriptions were read. Each source is used only for the statement named. The plan rests on no external statement except the [O] items it names.

**Terms.**
- Pivato–Yassawi limit measures (diffusive, harmonically mixing);
- Lind 1984;
- Host–Maass–Martínez;
- Sablik measure rigidity;
- Marcovici–Sablik–Taati, CA under noise;
- Kari–Taati;
- Jaynes 1957;
- Rigol et al. 2007;
- Kifer, zero-noise limits;
- Miyamoto 1979;
- second-order or memory-two CA invariant measures.

**Sources found and the statement used.**

- **Limit and invariant measures of linear CA.**
  - M. Pivato and R. Yassawi, "Limit measures for affine cellular automata", *ETDS* 22 (2002) 1269–1287, arXiv:math/0108082; and "… II", *ETDS* 24 (2004), doi:10.1017/S0143385704000288, arXiv:math/0108083. Statement used: a diffusive LCA sends a harmonically mixing law to Haar in density. Use: the condition C-ENV D1 records as unverified for the second-order rule.
  - M. Pivato and R. Yassawi, "Asymptotic randomization of sofic shifts by linear cellular automata", *ETDS* (2006), arXiv:math/0306136. Context only.
  - D. A. Lind, *Physica D* 10 (1984) 36–44. Bibliographic record only; not used.
  - B. Host, A. Maass and S. Martínez, *Discrete Contin. Dyn. Syst.* 9(6) (2003) 1423–1446; M. Sablik, *ETDS* 27 (2007) 1965–1990. Use: invariant measures of algebraic bipermutative CA under positive-entropy hypotheses are Haar on closed shift-invariant subgroups. Context for C-ENV Theorem 1(c) only.
- **Memory two.** J. Casse and I. Marcovici, probabilistic cellular automata with memory two, *Annales Henri Lebesgue* (2020). Use: a characterization of when memory-two PCA have product or Markovian invariant laws. Context; not support.
- **Selection by noise.**
  - I. Marcovici, M. Sablik and S. Taati, *Electron. J. Probab.* 24 (2019) 1–44. Use: algebraic and surjective CA forget initial conditions under positive noise. Context for T4; not support.
  - Y. Kifer, *Random Perturbations of Dynamical Systems*, Birkhäuser (1988). Use: zero-noise limits as a selection criterion for physical invariant measures. Criterion N is this notion.
- **Selection by maximal entropy.**
  - J. Kari and S. Taati, *J. Stat. Phys.* 160 (2015) 1198–1243, arXiv:1311.2319. Use: a surjective CA maps the shift-invariant Gibbs measures of a Hamiltonian onto themselves iff it conserves it.
  - E. T. Jaynes, *Phys. Rev.* 106 (1957) 620. Use: maximal entropy under known constraints constructs equilibrium ensembles.
  - M. Rigol, V. Dunjko, V. Yurovsky and M. Olshanii, *Phys. Rev. Lett.* 98 (2007) 050405. Use: the generalized Gibbs ensemble.
  - M. Miyamoto, *J. Math. Kyoto Univ.* 19 (1979) 525–540. Bibliographic record only; not used.
- **Standard probability, cited [O].** Dynkin's π-λ theorem; regular conditional laws on standard Borel spaces; characters and Haar measure on compact abelian groups.

**Not found externally, in what was read.** No treatment of previous-slice readouts or address/value decompositions under invariant laws of second-order linear CA. No asymptotic-randomization theorem for the two-slice wave rule.

## 7. Conflicts between the evidence and the planning record

1. **Authorization entries.**
   - The #914 body's O-ACC row reads "no successor authorized".
   - Checkpoint [c.7270669930][ckpt] reads "The non-product O-ACC successor stays deferred until LAW-LIFT gives direction".
   - Owner decision c.7272089508 supersedes both. Neither is edited.
   - The body's O-ACC lines 24–25 ("ready", "Codex sole writer") describe the first unit only.
2. **What "O-ACC" asked.** The label names two questions.
   - The body row and the owner brief name the audit's question at c.6563978459: one tick of retained access, under the counting measure, with verdict CONVENTION-H-2s.
   - #1357 asked whether a previous-slice-selected region yields a value-channel record.
   - The [C: prior] exit belongs to O-RET's first tick and is "O-RDY's question" (audit §6 item 2, quoted in §1).
   - The successor serves the O-ACC row as the owner-authorized successor and bears on that exit. VR-stat with a constant address is exactly the audit's H-cur quantity, `I(cur_t; cur_{t+1}) > 0`. So the successor's S1 bears on the audit's question as well as on #1357's.
3. **Status of LAW-LIFT and O-P2G.**
   - Rev 0 stated that neither result review was recorded as accepted. That was incorrect: LAW-LIFT's PRESERVATION records the ACCEPT-WITH-NITS re-check, with its nits applied at `ce537ac7`.
   - Both records are now on `main`: LAW-LIFT at `5d5c4a2c`, O-P2G at `bfb66ac3`. Both are preserved under §A.46 item 8, with independent verification beyond model review outstanding.
   - The plan labels them [P] on `main` and re-derives every step its verdicts rely on (§A.46 item 7).
4. **LAW-LIFT's noise finding is broader than the brief's wording.** Every non-Haar invariant law is FINE-TUNED under the stated noise, not only the positives. The step does not depend on `d`.
5. **Two tuning standards.**
   - P2-MIN's tuning test, used by LAW-LIFT's Q0, requires the positive at every admissible parameter value.
   - natprep-1's U4 counts a positive on an open parameter set as untuned.
   - The plan fixes P2-MIN's test and reports U4 as a diagnostic.
6. **R1-INF's standing line.**
   - `r1-inf-20261119/RESULT.md:3-8` reads "A delta review of the revised head is required", while its latest commit `ae72e9d4` is titled "apply re-review nits".
   - The plan treats Prop. 6 as unverified for premise use and re-derives the mover identities.
7. **The maximal-entropy principle.**
   - Lemma 3 is unconstrained.
   - Ledger item (iv) is constrained by records on a finite representative, and becomes conditioning in R1-INF Prop. 7.
   - No record on `main` reads it as constrained by conserved densities, and the Gibbs family needs an unrecorded choice of constraint set (§3).
   - The plan therefore uses the Gibbs family only as a probe, not as a criterion entry.
8. **O-ACC's H2-F against LAW-LIFT's A2.** O-ACC Proposition 1 uses distinct torus sites. The lifted A2 law admits read sites distinct in `ℤ^d` but congruent mod `L`, where the factor `q^{−k}` fails. This is a scope difference, not an error.
9. **A3 cannot be closed in a bounded paper unit on present evidence** (C-ENV D1). The plan leaves it undecided.

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
[oacc-audit]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563978459
[oacc-auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6941836991
[oacc-result]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6943163230
[awhaar]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270573248
[ckpt]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270669930
