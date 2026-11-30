# O-ACC2 under #914: evidence review before the plan

**Standing.** This is a read-only evidence review for the non-product O-ACC successor. It is a bounded, paper-only unit under #914 with Claude as writer, authorized by owner `amaybaum` at [#914 c.7272089508][auth] (recorded 2026-11-30T07:45:32Z). The owner's direction, quoted there verbatim, reads: "For O-ACC, build directly on LAW-LIFT and O-P2G. Prioritize independently justified probability laws rather than distributions selected to produce the desired observational behavior. Probability-law sourcing should now be a major scientific direction within OI–QM reconstruction." The same decision requires independent plan acceptance before any argument.

- Base: `main` at `ebf4dcc3`.
- Branches read: `research/law-lift-914-20261130` (PLAN at `ef90421b`; REPORT and PRESERVATION at `0ee9725d`) and `research/o-p2g-914-20261130` (PLAN and EVIDENCE at `9b3e6f2c`; REPORT at `cebc8364`).
- Issue text read through the REST API on 2026-11-30 between 07:45Z and 07:55Z: comments 6563978459, 6941836991, 6943163230, 7270573248, 7270669930 and 7272089508, and the #914 body.
- No computation was run. No candidate law or control was found by search over configurations. Off-`main` items are provenance or comparison targets only (§A.42 items 2 and 8).

## 1. What O-ACC asked and what was found

**The obligation.** The #914 body row reads "O-ACC: Is one retained tick of access native?". The obligation text is the native-access audit at [#914 c.6563978459][oacc-audit], r2, dated 2026-11-01. Its question was: "For an embedded, declared region V under the named full-support prior μ = counting measure on finite S (H-μ; Main Lemma 3), is one tick of retained previous-slice access *native*, i.e. physically derived from V's own coupling under the rule?" It reached three verdicts:

- **Overall: CONVENTION-H-2s.** The previous slice is a state coordinate (DERIVED, relative to the second-order form), but its accessibility is everywhere declared. Under the counting measure, `I(cur_t ; cur_{t+1}) = 0` for every copy-form bijection.
- **§6 item 2.** The audit names three exits from the obstruction: a non-copy-form step, observer-level apparatus, or "a prior other than the counting measure", which it carries as "[C: prior]".
- **Scope.** All negatives are scoped to the stated prior, rule and access class.

**The bounded unit (#1357, merged at `d4d0a070`).** The plan and owner scope are at [#914 c.6941836991][oacc-auth]. The result checkpoint is [#914 c.6943163230][oacc-result]. The record on `main` is `verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md`. It selected U1: equal-size finite read regions chosen from the previous slice. It worked on SM's exact rule `φ(x,y) = (y, Ay − x)` (`papers/SM.md:296,298`) and made three statements.

- **Proposition 1 (finite torus, product counting law H2-F).** `Pr(M=m, J=j, U=u | s) = Pr(M=m, J=j | s) q^{−k}`.
- **Proposition 2.** Exact recovery of `M` from `(J,U)` holds if and only if it holds from `J` alone, with both directions proved. Equation (2) gives the address-only posterior.
- **Proposition 3.** The same holds on `ℤ^d` under a supplied product-uniform law (H2-I), without A1.

Independent review returned ACCEPT WITH CHANGES. The grade is ELABORATING for the conditional mathematical result, and the physical verdict is **UNSOURCED / NOT PASSED**: the first missing step is a native preparation/request producer. Section 5 of that record states the open scope: "No result is claimed for the other U-classes or a physically produced non-product prior."

**Layer.** Propositions 1–3 are [P]: paper proofs on `main` with one independent model review. The same reduction is reconstructed in `physical-source-hypotheses-20261118/LEDGER.md:424-430` (R-U).

## 2. What "non-product successor" means concretely

The O-ACC question is kept unchanged: the rule, the U1 readout class (H3), exact recovery (H4) and the address/value split. The one change is the law. The successor asks the question under an invariant law `μ` on the pair of consecutive slices that is not product Haar (H2-I) or the torus product counting law (H2-F).

Every step of Propositions 1–3 uses one fact: conditional on `Y = y`, the earlier slice `X` is product-uniform. Under that law, `Z = Ay − X` is uniform and independent of `Y`. Two cases follow for a law that changes this:

- The law correlates `X` with `Y`. Then the next field `Z` can carry information about `M = m(Y)` beyond the address `J`. That information is a value channel, the thing the O-ACC record shows to be closed under the product law.
- The law keeps the slices independent but is not uniform. Then `U` is no longer uniform, but whether it carries message information is a separate question.

The successor's question is therefore whether some law that is **independently justified**, rather than chosen to open the channel, opens it.

## 3. Probability laws on `main` and their justification

The independence test for laws is LAW-LIFT's closed Q0 list (PLAN `ef90421b`, "Q0: closed list, fixed now"). It traces to P2-MIN's Q0 clauses (G) and (S) and its tuning test (`p2-min-20261127/PLAN.md:62-76`). The owner ruled that invariance alone does not qualify.

| Law | Source on `main` | Criterion it meets | Standing |
|---|---|---|---|
| A1 product Haar | `papers/Main.md:56` (Lemma 3), Main posit ledger item (iv) (`Main.md:738`: "the maximal-entropy invariant measure compatible with the observer's records"); `nr1-near-return-20261116/NR-1.md:103`, Prop. 4.3 (`:313`); `r1-inf-20261119/RESULT.md` Lemma 2 and Prop. 3 (P-ED) | Maximal entropy density among laws invariant under `φ` and translations, for any injective CA on a full product (R1-INF P-ED); infinite-volume limit of Lemma 3's counting laws (NR-1 Prop. 4.3) | Passes Q0 (A1). R1-INF is a writer's research record (see §7, item 6) |
| A2 cubic-torus counting law, lifted to periodic configurations | `Main.md:56`; NR-1 `:103`, `:313`; R1-INF Lemma 1 | Lemma 3's measure on a finite representative; the side `L` is free (tuning test) | Q0 entry. LAW-LIFT §4 finds that it fails as a lift positive by the tuning test. Its slices are independent and uniform, which is O-ACC's H2-F |
| A3 Cesàro limits of `φ^t_*` (Bernoulli product, parameter in `(0,1)`) | `papers/Substratum.md:58`, `:407`; C-ENV `REPORT.md:241-252` | Recorded physical role (low-entropy initial condition, "unselected" per P2-MIN r2 `:193-194`) | Existence and identity are **open**. Asymptotic randomization needs the Pivato–Yassawi diffusivity hypothesis for the second-order rule (C-ENV `REPORT.md:247`, D1, open, `#914`) |
| Generalized Gibbs family of the `d = 1` selected update with `α² ≡ 1` | R1-INF Prop. 6 (`RESULT.md:212-245`) | Maximal entropy at fixed conserved mover densities, with `2(q−1)` free parameters for `α = 1`. The movers `a_z = u_z − αv_{z+1}` and `b_z = u_{z+1} − αv_z` are transported rigidly. Kari–Taati Thms. 41–42 are cited there | **Not on Q0's list.** Its parameters are free. Its `d ≥ 2` analogue is "not determined" (R1-INF `:240`, open item `:461`) |
| Thermal and KVP Gaussian laws on the real lift | P2-MIN `REPORT.md:161-175`; `REPORT-r2.md:314-315` | Maximal entropy at a fixed mean of a conserved quadratic form | P2-MIN rules that (S) fails: the choice of form and the scale `c` are free. The law is on a real carrier (LAW-LIFT excludes x6) |
| Node 10 / x5, x4–x8, C-ENV Lagrangian class | P2-MIN r2 `:190-196`, `:332`; C-ENV `REPORT.md:16`, `:27` | none | Fail Q0, or are empty, or are not laws in `Inv` |
| natprep-1 untunedness U1–U4 | `natprep-1-20261119/RESULT.md:131-147` | U1 translation and point-group invariance, U2 site product, U3 no conditioning, U4 positive on an open parameter set | A diagnostic of untunedness, not justification: "Meeting U1–U4 … does not give `ν_ρ` the independent physical justification of that law which NSC-5 requires" (`:146-147`) |
| (IP), (IL), (NR) | `Main.md:62`, `:282` | Hypotheses of particular results | Assumed where stated, not adopted |

**Two record-dependent readings of the maximal-entropy principle.**

- Main's ledger item (iv) is phrased as maximal entropy "compatible with the observer's records". R1-INF Prop. 7 shows that, with Haar as reference and a record cylinder as constraint, this reading becomes the conditional law: a preparation, not an invariant law. Conditioning on the sought record is target-dependent under LAW-LIFT's exclusions.
- With conserved densities as the constraint, the same principle gives R1-INF's generalized Gibbs family. No record on `main` states which conserved densities, or which of their values, the principle fixes.

## 4. What LAW-LIFT and O-P2G jointly imply for any candidate law

Both reports are author arguments off `main` ([P-off]).

- **LAW-LIFT**, REPORT r1, answers a REJECT that was text-only. No later acceptance is recorded in the files read.
- **O-P2G**, REPORT, states that it awaits independent result review.

Each is used below only as a comparison target. Any step the successor needs is re-derived in the unit.

1. **Fine-tuning under noise (LAW-LIFT §5, Q4).** At `(q, α, d) = (2, 1, 3)`, consider the chain `X ↦ φX` followed by i.i.d. symmetric flips of the current slice. Its Fourier coefficients satisfy `ν̂(a,b) = (1−2ε)^{|a|} ν̂(A(a,b))`. Because `A(0,b) = (b,0)`, every nonzero label has a nonzero current component at least every second step. So product Haar is the unique stationary law for every `ε ∈ (0,1)`, and the zero-noise limit is Haar.
   - The result covers **every** invariant law other than Haar, not only the lift positives. Every such law is FINE-TUNED under this noise.
   - The argument uses only the copy form and the label recursion. Its extension to other `d` is not written in LAW-LIFT.
2. **The Q0 verdicts (LAW-LIFT §4).**
   - Every non-Haar algebraic law fails Q0, by C-ENV Theorem 1(c) (zero entropy density) and the A2 tuning test.
   - The exact positives `μ_{K_σ}`, K-stag and `μ_{K4}` fail Q0.
   - A3 is INCONCLUSIVE.
   - Its pressure test (§7) records the pattern: the positives are degenerate in kind, namely diagonal transport or period-2 orbits.
3. **The measure-class obstruction (O-P2G D1, D2).** For a copy-form Borel bijection, take a prior satisfying H-ac(t). Then no nontrivial `f` is exactly recovered from current-slice single-time readouts at `t` and `t+1`. H-eq(λ), equivalence to `λ⊗λ` with nonsingular fibres, implies H-ac at every tick.
   - The O-ACC exact-recovery question with a **constant** address is such a two-tick current-slice recovery: `M = m(y_t)` and `U = Z|_V`, a function of `y_{t+1}`.
   - So any law giving an exact value-channel record with a constant address must violate H-ac. In particular it is not equivalent to product Haar.
4. **The readiness trap (O-P2G D4 and §5 pressure test).** A topologically full-support atomic prior on `I1` (`d = 1`, `𝔄 = ℤ/2`) admits exact two-tick recovery.
   - It is chosen with knowledge of the target, so it is readiness, not a sourced law.
   - Full support is the wrong transfer of the finite hypothesis; the right transfer is a measure-class condition.
   - The same trap applies to any law selected because it opens the O-ACC value channel.
5. **AW-HAAR / F-B ([#914 c.7270573248][awhaar], unverified).** Across LIFT, P2-G A′, P2-MIN Lemma U, O-ACC #1357 and the K1-RDY blindness lemma, the law that passes Q0 forbids records, and the laws that permit them are chosen for the target. LAW-LIFT §8 states F-B was not tested beyond LIFT.

**Combined consequence for a candidate law.** To count, a law must meet four conditions:

- (i) pass a fixed independence test without reference to the record (items 2 and 4);
- (ii) be non-Haar, and hence FINE-TUNED under current-slice flip noise at `(2,1,3)` (item 1);
- (iii) for an exact constant-address record, lie outside the H-ac class (item 3);
- (iv) for any value-channel information, correlate consecutive slices. This last point is the writer's expectation from §2, to be proved in the unit; it is not established here.

On `main`, the only family that is not chosen for a target and correlates consecutive slices is R1-INF's `d = 1` generalized Gibbs family (§3). Its parameters are free.

## 5. Internal novelty search (§A.19)

**Scope and time.**
- Scope: `git grep` over `papers/`, `book/` and `verification/` at `origin/main` `ebf4dcc3`, Markdown, Lean, Python and JSON (JSON excluded for two patterns, as marked). Run between 2026-11-30T07:49:48Z and 07:55:11Z, interleaved with the external search of §6.
- Branch spot-check: the LAW-LIFT and O-P2G record directories on their branches, for "non-product", "conserved", "Gibbs" and "mover".
- #914: the comments listed in Standing, plus the body.

**Patterns.**
- Literature names: `non-product`, `nonproduct`, `Pivato`, `Yassawi`, `harmonically mixing`, `diffusiv`, `asymptotic(al)? randomi`, `Cesàro`/`Cesaro`, `Toom`, `Lebowitz`, `Gács`/`Gacs`, `Lind`, `Miyamoto`, `Host…Maass`, `Ferrari…Maass`, `Casse`, `Marcovici`, `Sablik`, `Kifer`, `Kari…Taati`, `Rigol`;
- Selection principles: `zero-noise`, `stochastically stable`, `stochastic stability`, `Jaynes`, `maximum/maximal entropy`, `measure of maximal entropy`, `generali[sz]ed Gibbs`, `GGE`, `conserved densit`;
- Slice independence: `product of (its|the) marginals`, `slices? (are )?independent`, `independent (consecutive )?slices`, `consecutive slices`, `invariant-product`, `(IP)`;
- O-ACC vocabulary: `previous slice`, `previous-slice`, `O-ACC`, `value channel`, `address channel`, `address-only`, `two-time (correlation|law)`;
- `mover…(law|density|conserv)` (JSON excluded).

**Found, with attribution.**
- R1-INF (`verification/audits/foundations/r1-inf-20261119/RESULT.md`):
  - Lemma 2: maximal entropy density is unique and equals Haar;
  - Prop. 3: P-ED;
  - Prop. 6: the `d = 1` movers and the generalized Gibbs family, labelled NEW at `:443`;
  - Prop. 7: maximal entropy compatible with records becomes conditioning;
  - E/N/U table `:330-345`.
- P2-MIN: constrained maximal entropy on the real lift fails (S) (`REPORT.md:161-175`).
- C-ENV:
  - Theorem 1(c);
  - R3, entropy-density monotonicity of Cesàro limits;
  - D1, asymptotic randomization open (`REPORT.md:236-256`, `:311`; `PRESERVATION.md:81`, `:110`).
- `phase1-post-a1-obstructions-20261127/REPORT-r3.md:216`: Pivato–Yassawi applicability left open.
- Slice independence under a product reference law: `p8-p12-forward-request-1411-20261119/RESULT.md:55`, `p8-p12-rounded-cubic-20261119/RESULT.md:29`.
- natprep-1 U1–U4 (`RESULT.md:131-147`, `:179`): "every non-product law fails" U2.
- Main (IP) (`Main.md:282`) and ledger item (iv) (`Main.md:738`).
- O-ACC #1357 and its reconstruction R-U (`physical-source-hypotheses-20261118/LEDGER.md:424-430`, `:473`; `RANKING.md:63`).
- Unrelated hits: Jaynes–Cummings, Goldstein–Lebowitz–Tumulka–Zanghì canonical typicality, the Toom/Gács reference in `o-ret-routes-20261103/DESIGN-PULSE.md:481`, and hydrodynamic conserved densities.
- Branches: no hit for these patterns in the LAW-LIFT and O-P2G record directories beyond the Berti–Pratelli–Rigo citation in O-P2G EVIDENCE.

**Not found in the searched record.** "New" below means only this.
- A characterization of the O-ACC value channel for a general invariant law. The searched records state it only under product laws.
- Any statement about previous-slice records, or the O-ACC address/value split, under the generalized Gibbs family.
- The flip-noise uniqueness argument for the second-order rule in `d ≠ 3`.
- The effect of periodicity (sites congruent mod `L`) on O-ACC's uniform factor under the lifted A2 law.

## 6. External literature search

**Scope.** Web search on 2026-11-30, run within the same window as §5 (07:49Z to 07:55Z). Only bibliographic records and abstracts or secondary descriptions were read; no primary text was read in full. Each source below is used only for the statement named, and nothing in the plan's decisions rests on an external statement that the unit does not re-prove, except the [O] items the plan names.

**Terms.**
- Pivato–Yassawi affine CA limit measures (diffusive, harmonically mixing);
- Lind 1984 sofic systems and CA;
- Host–Maass–Martínez uniform Bernoulli measure for permutative algebraic CA;
- Sablik measure rigidity;
- Marcovici–Sablik–Taati ergodicity of CA under noise;
- Kari–Taati statistical mechanics of surjective CA;
- Jaynes 1957; Rigol et al. 2007 generalized Gibbs ensemble;
- Kifer random perturbations and zero-noise limits;
- Miyamoto 1979;
- second-order or memory-two CA invariant measures.

**Sources found and the statement used.**

- **Invariant and limit measures of linear CA.**
  - M. Pivato and R. Yassawi, "Limit measures for affine cellular automata", *Ergodic Theory Dynam. Systems* 22 (2002) 1269–1287, arXiv:math/0108082; and "… II", *ETDS* 24 (2004), doi:10.1017/S0143385704000288, arXiv:math/0108083. Statement used: for a diffusive linear CA and a harmonically mixing initial law, the iterates converge to Haar in density. Diffusion is shown for LCA on `A^{ℤ^D}` with `A = ℤ/n` or `[ℤ/p^r]^J`. Use: the condition whose verification for the second-order rule C-ENV D1 records as open.
  - M. Pivato and R. Yassawi, "Asymptotic randomization of sofic shifts by linear cellular automata", *ETDS* (2006), arXiv:math/0306136. Use: known sufficient conditions usually assume full support. Context only.
  - D. A. Lind, "Applications of ergodic theory and sofic systems to cellular automata", *Physica D* 10 (1984) 36–44. Bibliographic record only; content not confirmed by the search. Not used.
  - B. Host, A. Maass and S. Martínez, "Uniform Bernoulli measure in dynamics of permutative cellular automata with algebraic local rules", *Discrete Contin. Dyn. Syst.* 9(6) (2003) 1423–1446. Use: as described secondarily, a characterization of `(F, σ)`-invariant measures of radius-1 affine bipermutative CA under positive-entropy hypotheses. Context only.
  - M. Sablik, "Measure rigidity for algebraic bipermutative cellular automata", *ETDS* 27 (2007) 1965–1990, doi:10.1017/S0143385707000247. Use: under positive-entropy hypotheses an invariant measure is Haar on a closed shift-invariant subgroup. Context for C-ENV Theorem 1(c) only.
- **Memory-two dynamics.** J. Casse and I. Marcovici, probabilistic cellular automata with memory two, *Annales Henri Lebesgue* (2020). Use: a characterization of when memory-two PCA have product or Markovian invariant laws. Context: the closest external treatment of product invariant laws on pairs of slices. Not used as support.
- **Selection by noise.**
  - I. Marcovici, M. Sablik and S. Taati, "Ergodicity of some classes of cellular automata subject to noise", *Electron. J. Probab.* 24 (2019) 1–44. Use: several CA families, algebraic and surjective ones among them, forget their initial condition under any positive noise. Context for LAW-LIFT Q4's uniqueness result; not support.
  - Y. Kifer, *Random Perturbations of Dynamical Systems*, Birkhäuser (1988), Progress in Probability 16. Use: zero-noise limits of noisy stationary laws as a selection criterion for physical invariant measures, a standard notion. The criterion N in the plan is this notion.
- **Selection by maximal entropy and conserved quantities.**
  - J. Kari and S. Taati, "Statistical mechanics of surjective cellular automata", *J. Stat. Phys.* 160 (2015) 1198–1243, arXiv:1311.2319. Use: the shift-invariant Gibbs measures for a Hamiltonian are mapped onto themselves by a surjective CA iff the CA conserves that Hamiltonian. This is the external statement behind R1-INF Prop. 6(c).
  - E. T. Jaynes, "Information theory and statistical mechanics", *Phys. Rev.* 106 (1957) 620, doi:10.1103/PhysRev.106.620. Use: maximal entropy subject to known constraints as the construction of equilibrium ensembles.
  - M. Rigol, V. Dunjko, V. Yurovsky and M. Olshanii, *Phys. Rev. Lett.* 98 (2007) 050405. Use: the generalized Gibbs ensemble, maximal entropy subject to all conserved quantities of an integrable system.
  - M. Miyamoto, "An equilibrium state for a one-dimensional life game", *J. Math. Kyoto Univ.* 19 (1979) 525–540. Bibliographic record only. Not used.
- **Standard probability, cited [O] in the plan.** Dynkin's π-λ theorem; the existence of regular conditional laws on standard Borel spaces; characters and Haar measure on compact abelian groups.

**Not found externally, in what was read.** No treatment of previous-slice readouts or address/value decompositions under invariant laws of second-order linear CA. No asymptotic-randomization theorem stated for the two-slice wave rule. These are absences in bibliographic records and abstracts only.

## 7. Conflicts between the evidence and the planning record

1. **"No successor authorized" and "deferred until LAW-LIFT gives direction".**
   - The #914 body's O-ACC row still reads "no successor authorized".
   - Checkpoint [c.7270669930][ckpt] reads "The non-product O-ACC successor stays deferred until LAW-LIFT gives direction".
   - Owner decision c.7272089508 authorizes the successor and says the planning entries are to be read with it. The body row and the checkpoint are superseded and unedited.
   - The O-ACC body lines 24–25 ("ready", "Codex sole writer") describe the first unit only.
2. **What "O-ACC" asked.**
   - The body row and the owner brief name the question "Is one retained tick of access native?". That is the audit at c.6563978459, verdict CONVENTION-H-2s under the counting measure.
   - The bounded unit #1357 asked a different, narrower question: whether a previous-slice-selected region yields a value-channel record.
   - The successor plan works with #1357's question, because the "[C: prior]" exit of the audit's §6 is the one a law can address. It records that both questions share the label.
3. **"Build directly on LAW-LIFT and O-P2G" against §A.42 item 8.**
   - Neither report is on `main`: LAW-LIFT is on PR #1648, described in the brief as about to merge; O-P2G is on PR #1650.
   - Neither report's result review is recorded as accepted in the files read. LAW-LIFT r1 answers a REJECT that was text-only. O-P2G awaits review.
   - The plan therefore re-derives every step it uses from them and labels them comparison targets [P-off]. If either merges before the report, the report cites `main` and states any difference.
4. **LAW-LIFT's noise finding is broader than the brief's wording.** The brief says "every non-Haar positive is fine-tuned". LAW-LIFT §5 proves that Haar is the unique stationary law, so every non-Haar invariant law at `(2,1,3)` is FINE-TUNED, positive or not. Its scope is one noise model and one tuple.
5. **Two tuning standards in the corpus.**
   - LAW-LIFT's Q0 uses P2-MIN's tuning test: a family passes only if every admissible parameter value yields the positive.
   - natprep-1's U4 counts a positive that holds on an open parameter set as untuned. U4 is that record's reading of NSC-3 and NSC-5, not a derivation from them.
   - The two disagree on a family that is positive at all but one parameter value. The plan fixes P2-MIN's test, as LAW-LIFT did, and reports U4 only as a diagnostic.
6. **R1-INF's standing line.**
   - `r1-inf-20261119/RESULT.md:3-8` reads "A delta review of the revised head is required".
   - Its latest commit (`ae72e9d4`) is titled "apply re-review nits".
   - Whether the standing line is stale cannot be decided from the files read. The plan treats Prop. 6 as unverified for use as a premise (§A.46 item 7) and re-derives the mover identities it needs.
7. **The maximal-entropy principle has two published forms on `main`.**
   - Lemma 3 (`Main.md:56`) selects the counting law among invariant laws, with no constraint.
   - Ledger item (iv) (`Main.md:738`) reads "compatible with the observer's records".
   - LAW-LIFT's A1 cites the first. R1-INF Prop. 7 shows that the second, conditioned on a record cylinder, is a preparation.
   - The generalized Gibbs reading, constrained by conserved densities, is stated nowhere on `main` as the content of item (iv). The plan therefore keeps it out of the base criterion and tests it under a separately named extension.
8. **O-ACC's H2-F against LAW-LIFT's A2.**
   - O-ACC Proposition 1 is stated on the finite torus, where the `k` read sites are distinct torus sites.
   - LAW-LIFT's A2 is the same counting law lifted to periodic configurations on `ℤ^d` and judged as a whole law. There, read sites distinct in `ℤ^d` can coincide mod `L`, and the factor `q^{−k}` then fails.
   - This is a scope difference, not an error in either record. The plan states it as T2.
9. **A3 cannot be closed inside a bounded paper unit on present evidence.** Its identity needs the Pivato–Yassawi diffusivity hypothesis for the two-slice rule (C-ENV D1, open). The plan leaves A3 undecided rather than shaping a criterion around it.

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
[oacc-audit]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6563978459
[oacc-auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6941836991
[oacc-result]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-6943163230
[awhaar]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270573248
[ckpt]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7270669930
