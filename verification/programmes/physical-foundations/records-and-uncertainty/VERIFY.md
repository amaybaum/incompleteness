# Scientific reproduction for #2151

Use CPython 3.12.14, Lean 4.33.0 (d8b18978322de05a8f3dba51ef03cf5461676c17), Std only. The folder is standalone. No Lake build or network is needed. In a clean copy from the named revision use

```sh
python3 -I -B reproduce.py --lean "$(command -v lean)" > oi2151-replay.json
cmp CHECKS.json oi2151-replay.json
```

Use a fresh output path if that filename is occupied. The options `--only python` and `--only lean` run individual parts. Invoke the scripts only on a trusted copy. No tests are statistical simulations. The local runner requires successful subprocess exits and matched program outputs, captures the compiler inventories, and treats stderr as a failure. CHECKS.json has per-source hashes, exit statuses, matched file names and printed inventories. Exact byte replay uses the versions above. Display order of sets or diagnostics may differ in other releases. The first C log includes actual processor time. The first attempt to match this whole file failed on this one field, already identified in exploration/README.md. The runner now compares all other bytes and requires that one final field with three decimals. The comparison of first returns uses the raw hashes, including that field. See exploration/README.md for the one display whitespace adjustment.

## Computation and coverage

The original two ordered four-value permutations give (16!)² = 437763136697395052544000000 labelled pairs. The passive-log symbolic result in A covers that whole domain by proof with an exact finite calculation of reductions. It has different access assumptions from the following tests. These tests use no sample-based extrapolation.

- Writer, two-site subclass. Fix H on the first wire and choose any permutation realizing (a,b) ↦ (a,b+a) on visible bits. There are (4!)⁴ = 331776 choices because each visible profile permits its own permutation of the four hidden pairs. One swapped first input sets p₁, makes a random, and each output q fixes a. At each input profile, if varying p₂ fails to flip *both* hidden outputs, one output carrier is fully known conditional on the opposite visible record. The initial q can be chosen to prescribe the fixed p₁. A swapped second input likewise forces varying p₁ to flip p₁′ at each fixed p₂, by conditioning on q₂′. These are necessary tests. They leave exactly p₁′=p₁+p₂+f(a,b), p₂′=p₂+g(a,b). The last form follows from bijectivity and the first test. The tests on all 24 local permutations leave four choices independently per profile, 256 total.
- exploration/writer/explore.py traverses reachable four-row supports for these 256 until any strict majority on a remaining site. It stops at a first violation. A 2/3 outcome there does not decide if certainty is possible. depth/writer/tables.py separately uses exact exposure as the stopping rule and starts only at visible 00 for that residual check. All 224 failures have an exact witness in at most five gates. The 32 survivors are precisely the affine symplectic writes, hence protected on any stock by the proof. To check the test, compose with the inverse unmodified controlled write. The correction to p as a function of the output q must be affine with symmetric linear part, equivalent by polarization to the symplectic condition. This gives 8 linear parts and 4 offsets. No classification of *all* material-log pairs is claimed.
- exploration/writer/planes.py exhausts 20160 invertible linear maps in dimension four as an additional contact with H,C. It explores reachable two-dimensional direction spaces among 35 binary planes. All 19440 nonsymplectic maps can reach a plane varying only one whole site within seven gates, so the other is known. None of the 720 symplectic maps can. The gate theorem in CONTACTS.md is the separate analytical extension to arbitrary permutations and arities. The proposed component shortcut in exploration/writer/pretest2.md is not needed.
- depth/writer/priors.py compares the flat formula with actual orbits of labelled rows over every H,C word starting at zero visible bits. Equal row maps have identical successors. Known q offsets only translate the records and guesses. Target prefixes suffice by output swaps. Counts of distinct maps at n=1,2,3 are 2,36,5040. The first two stocks use all 8 and 80 nonzero weight arrays with entries 0,1,2. The third uses 512 stated arrays, all nonempty subset indicators, their unit-uniform increments, and two weighted examples. They are weight arrays, possibly proportional. Every positive-size target prefix and possible selected record is included, plus all-run and affine scores for a single site. No larger-stock numerical claim.
- Read the concluding verification sections in A, B and C and the first-return accounts for all other finite domains, controls and search limitations. Their scripts, inputs and outputs are in the same directories. Early estimates and predictions are historical. The writer forecast for the prior test was recorded before that check. The raw author returns are attributed by role. No independent human review is implied.

## Formal scope

Each file is a standalone Std module. The compiler processes each with `lean -j1`. Inspect the sources for definitions and quantifiers. The inventory lists selected declarations and transitive axiom sets, with no claim that repositories' ordinary checks build these files.

- Access.lean proves the arbitrary compatible-record half inequality on an invariant mass and the natural-weight bound, constructs base masses and products, and proves the pullback word result under form preservation. It also proves that an isotropic translated graph forces additive B preservation, the nonorthogonal witness, the doubling identity and faithfulness of the binary product pairing.
- Compile.lean constructs words to concentrate any singular nonzero difference by a restricted pivot sweep. Collision.lean proves the small-support lemma and the sufficient collision condition on a list of rows, including distinct exterior tests. The assembly from the offending graph to the two-copy circuit, transport of differences and probability accounting remain on paper. No claim of end-to-end certification of the iff theorem.
- Conveyor.lean checks a whole frame and the arbitrary finite list of ticks. A proves the elementary contacts, physical versus free read, persistence and the inverse-closed three-carrier passive classification. B proves the direction invariant, disjoint bit alternatives, independent coordinate pivots and directed probe identities. C proves finite information pooling and diagnosis, exact depth recursion, first departure and adaptive counting transfer. Each author gives the assumptions and omissions beside the source. None formalizes the physical necessity of this laboratory, controller synthesis in general, a Bell conclusion or an OI premise.

Local development included rejected proof attempts (finite product decidability, a Boolean simplification, a projection rewrite and an incomplete filter-length normalization). All compiler verdicts here use the corrected sources. The first legacy smoke invocation supplied a symbolic HEAD and was rejected locally. It was rerun with the full object ID before the opening write. The scientific reproduction and the ordinary repository CI have separate scopes.

## Verification after opposition

The release source archive omits this research folder. Use the dedicated Git branch at the revision recorded on [#2152](https://github.com/amaybaum/incompleteness/pull/2152), or the verified owner packet. The author and final packages have distinct CHECKS.json files. A reproducible way to extract the original author package from a trusted local clone is shown below. Run at the Git root with a new local destination. The command uses that commit's scoped tree. It does not change the working tree.

```sh
root=verification/programmes/physical-foundations/records-and-uncertainty
reviewed=c7185bbc0a70c08c780b61d0d67f7a57688e512e
mkdir oi2151-author
git archive "$reviewed:$root" | tar -xf - -C oi2151-author
(cd oi2151-author && sha256sum -c "../$root/opposition/AUTHORS.sha256")
```

The original snapshot is also provided directly in the owner packet. If local archive filters suppress research records, read the identified paths directly with Git show or cat-file and verify against the same manifest. The reviews use that pinned tree before the changes listed in [DECISIONS](opposition/DECISIONS.md). The scientific core now replays 13 Python programs and 12 standalone Lean files. CHECKS.json captures 90 selected declaration inventories. Axioms are subsets of propext, Classical.choice and Quot.sound. Sharp.lean and the separately authored Controls.lean check the two corrected examples and local identities for the limited-use test. The full one-use criterion uses mathematical counting in REUSE.md. See the independent reviewers' scripts for admissibility tests, controls and domain sizes. The stock reviewer's original comparison utility is deliberately separate, since it takes the earlier author packet as input. The appendix on physically prescribed pairs is a reviewer's exploratory proposal.

## Ledger and stopping rule

At consolidation on 31 December 2026 seven participants had been used, with a maximum of four active. One coordinator, three independent leads, then three new reviewers. The allocated 45/35/20 emphasis guided the parallel start. The common reciprocal device attracted all three depth tests because it removes the need to forbid reuse. The reserve reviewer covered the new correlated-stock scoring problem. No successor, external review, special launch or shared infrastructure change.

Clock start 16:57:51 UTC. Cumulative environment processor counter started at 391261019 microseconds. At 17:43:50 UTC it read 671293899, a difference of 280.033 seconds including unrelated environment overhead if present. This is a checkpoint. A common counter covers all participants without adding their estimated CPU again. Limits of 90 minutes and 1,200 seconds include the protected final 20 minutes and 300 CPU seconds. Review began with both reserves intact. Exact closing records and final CI are reported separately to avoid a self-referential commit.

| Published checkpoint | Ordinary PR run | Observation |
|---|---|---|
| [Prospective protocol](https://github.com/amaybaum/incompleteness/commit/6bfc08528bf699d59584e981a03d0cebac322fd5) | [53005072325](https://github.com/amaybaum/incompleteness/actions/runs/53005072325) | 26 success, two skipped |
| [Exploration](https://github.com/amaybaum/incompleteness/commit/712da2d38b971e48bd4879039718f1f2ba229b75) | [53006466343](https://github.com/amaybaum/incompleteness/actions/runs/53006466343) | 26 success, two skipped |
| [Author revision](https://github.com/amaybaum/incompleteness/commit/c7185bbc0a70c08c780b61d0d67f7a57688e512e) | [53008871925](https://github.com/amaybaum/incompleteness/actions/runs/53008871925) | 24 success, two skipped, core B and aggregate failed |
| Consolidation | Fourth and last ordinary run on the draft | See [guiding draft](https://github.com/amaybaum/incompleteness/pull/2152) for the resulting commit, run and outcome |

The third run's failure is confirmed by the job and step conclusions. The step was SC-42 integration source scope and must-fail controls in [core B](https://github.com/amaybaum/incompleteness/actions/runs/53008871925/job/164133375828). The diagnostic identified two local-path matches on the same example output name in the reproduction commands. Those instructions now use a relative file name. No verifier changed. Compiler checks here are separate from ordinary repository CI, which does not certify the scientific claims.
