# OI-GAUGE-UNIFICATION (#1694), unit 1: evidence and dependency audit (revision 2)

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Revision 2, answering the independent
  review `GAUGE-REVIEW.md` (verdict REJECT, findings B1–B4, N1–N13); the disposition is §7. For
  owner approval after the revision is checked against that review. Nothing here is adopted, changes
  a manuscript statement or a status, or is a premise of an established claim (AGENTS.md §A.46
  item 7).
- **Authorization.** Owner decision quoted on #1694, comment 7307356625 (`amaybaum`,
  2026-12-01T09:53:28Z): "#1694 — OI-GAUGE-UNIFICATION: Update its readiness status and execute the
  bounded evidence and dependency audit. Draft the paper-level investigation plan and obtain one
  independent review before presenting it for my approval." The same decision: "No manuscript
  changes, new verification machinery or experiments are authorized at this stage."
- **Goal link (§A.47).** Serves #1694 (High, provisional). The audit decides which existing results
  each of #1694's five objectives may start from, at which scope, and what is missing. It does not
  decide any objective.
- **Pin.** All references are to `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. `Sub:n`,
  `Main:n`, `GR:n`, `SM:n`, `Str:n`, `Meth:n`, `Comp:n` are line n of `papers/Substratum.md`,
  `papers/Main.md`, `papers/GR.md`, `papers/SM.md`, `papers/Structure.md`, `papers/Methodology.md`,
  `papers/Computation.md`; `chNN:n` is line n of the book chapter `book/chNN-*.md`; `FULL:n` and
  `FULL.tex:n` are lines of `book/The-Incompleteness-of-Observation-FULL.md` and `.tex`. Lean modules
  are under `verification/lean-mathlib/OIBridge/`; identifiers were confirmed by name and statement
  at the pin; nothing was built. Issue planning blocks were read on 2026-12-01.
- **Method.** Source reading only; no computation, no Lean build, no new proof. A negative statement
  ("no result states X") records the result of the corpus search in §5, at the pin, and is scoped to
  that search (§A.19).
- **Level notation.** The corpus uses three numberings of gauge levels (finding F7). This audit uses
  Structure §2.2's scheme throughout and writes it with a subscript: G1ₛ (D-gauge on the emergent
  Hamiltonian), G2ₛ (SM gauge group on the emergent QFT), G3ₛ (fixed-interface substratum
  representative freedoms `𝒢_sub`), G4ₛ (universality-class equivalence) (`Str:150-156`).

### Evidence labels

| Label | Meaning |
| --- | --- |
| K | kernel-checked Lean theorem, for the statement the identifier proves |
| A | exact algebra in a paper proof, short and checkable by hand; no kernel witness located |
| D | paper derivation (longer argument, or one resting on cited external theorems) |
| R | reviewed research record on `main`, not an established claim |
| P | proposal or framing prose; no proof |
| O | stated open in the corpus |

Each entry carries its hypotheses; a conclusion takes its weakest link and every link's hypotheses.

## 1. Summary

1. **The thesis #1694 tests is already asserted, as a proposal, in Methodology §19.** `Meth:459-463`
   argues that gauge freedom and observational incompleteness are "on a precisely delimited class,
   one principle": the surplus of a representation "is constituted by" the observer's inability to
   distinguish representatives. Its own status line calls it "developmental … offered as a proposal
   for scrutiny" (`Meth:459`). Methodology §22 (`Meth:495-507`) states a fixed-interface
   gauge-invariance no-go: any quantity determined by fixed data is invariant under the established
   data-preserving transformations. #1694 is therefore a test of an existing proposal, at the QM,
   gravitational and SM levels, not a new conjecture.
2. **Methodology §19 and §21 read Theorem 24 as a classification; the corpus elsewhere states that
   its completeness is open** (finding F6). `Meth:473` says the framework's gauge is "classified by
   the gauge-classification theorem" and that "the theorem classifies transformations that
   preserve every observable"; `Meth:477`, `Meth:479` and `Meth:489` use the same reading.
   `Meth:351`, `Meth:355` ("exhaustiveness is open"), `Sub:276` and the kernel counterexample
   `ST3_pairC` state completeness open. `ch19:234` defines `𝒢_sub` as "the transformations
   preserving all observables of `(S,φ)`", the completeness-as-definition reading.
3. **The substratum gauge "group" is not a group acting on one carrier.** Theorem 24(i) acts on a
   fixed carrier. (iii) maps `S → S×A`, and (ii) compares different alphabets with no constructed
   correspondence (`SM:94`). The algebraic type of the generated relation (group, groupoid, or
   category with non-invertible morphisms) is not stated in the corpus.
4. **The observational datum is defined differently in different places, and only one relation
   among the induced equivalences is stated.** Substratum §4 uses the coherent-channel family at a
   fixed interface and uniform hidden prior (`Sub:249`); Structure Definition 9.3 uses one channel
   and a von Neumann algebra (`Str:618`); GR §3.3 uses `T_ij(t)` for the D-gauge theorem and
   complete operational data for the coherent-completion classification (`GR:174`, `GR:194`); Main
   §1.4 makes every datum relative to the partition and hidden prior (`Main:86`). Structure
   Proposition 9.5 (`Str:629-631`) relates generators (i),(iii) to Definition 9.3, and `Str:158`
   records that G3ₛ–G4ₛ relation as the one established inter-level inclusion; equality of the
   coherent family implies equality of each single channel. No result states the general relation
   among these data.
5. **QM phase freedoms are, on the present record, fibres of representation maps, not stated
   images of substratum transformations.** G1ₛ, the phase-locking rephasing, the coherent-completion
   unitary/transpose classification and the Track B coherent-lift gauge act on emergent or
   representational objects. Theorem 24 acts on realizations; the emergent global phase is the
   identity on `(S, φ)` (`Sub:288`). The dilation-level fact that every uniform hidden relabelling is
   a hidden unitary, and that hidden-unitary conjugation preserves the channel family, is kernel-
   checked (`familyAt_hiddenConjugate`); no map from `𝒢_sub` to G1ₛ is stated.
6. **No OI result concerns diffeomorphism redundancy.** Diffeomorphism invariance appears in an OI
   argument only as the hypothesis of an external theorem (`GR:162`); the continuum curvature step
   is open (`SM:144`, `GR:701`). The discrete material is the site-identification remark
   (`Main:372`), the finite-window site injections (`GR:132`), Theorem 24(iv)'s graph comparison
   (`Sub:264`), and the state-dependent graph, which needs a non-linear update (`SM:104`). No
   statement in the corpus applies a criterion of local gauge (underdetermination of evolution by
   arbitrary functions of place and time) to any of these.
7. **No substratum-level transformation reaches the Standard Model group.** The `U(6)` of Theorem 5
   acts on the observer-level complex lift; the substratum carries only additive automorphisms of
   `(ℤ/q)^K`, and A6-cov is an identity on link-coupled rules (`a6cov_all`). The Theorem 5 premise
   ledger (R) records that a "locally U(6) invariant" reading has no content at the `ℤ/q` level
   (`REPORT-r3.md:287`, `:418`). Apart from the G3ₛ–G4ₛ relation of item 4, inclusions between
   levels and a map from `𝒢_sub` onto the SM group are recorded as not established (`Sub:298`,
   `Sub:395`, `Str:158`, `ch02:168`, `ch03:92`).
8. **Consistency findings F1–F7** (§3) are routed for owner decision, not corrected.

## 2. Evidence by objective

### Objective 1: the observational-equivalence structure

| # | Claim (as stated) | Where | Layer | Hypotheses and scope | Establishes for #1694 | Does not establish |
| --- | --- | --- | --- | --- | --- | --- |
| E1.1 | The reduced law is `T = T(φ, 𝒫, μ_H)`: dynamics, partition and hidden prior jointly fix the visible process | `Main:86-92` (Lemma, partition-relativity) | A | specified dynamics and joint preparation | the datum is a function of a triple; any equivalence must fix or transport the partition and prior | a choice of datum (one-time, multi-time, instruments) |
| E1.2 | `∼` is equality of the specified coherent-channel data at a fixed visible/hidden interface, with admissible preparations and readouts specified; population-only comparisons are separate | `Sub:249` | P (definition) | fixed interface; uniform hidden prior for (i) | the fixed-interface relation Theorem 24 uses | equivalence over all partitions or physical implementations (stated at `Sub:249`) |
| E1.3 | Theorem 24(i): uniform hidden relabelling `π(v,h)=(v,σ(h))` preserves every `Φ_t`; fibre-dependent `σ_v` preserves every `T_ij(t)` but not, in general, `Φ_t` | `Sub:253`, proof `Sub:266`; `SemigroupTransfer.lean` `familyAt_hiddenConjugate` (ST1′), `hiddenConjugate_family` | K for channel preservation (hidden-unitary conjugation preserves the uniform-prior family `familyAt` at every `t`; `W = P_σ` is a special case); A for the fibre-dependent population clause | finite `𝒞_H`, uniform hidden prior | a fixed-carrier group action preserving the coherent family; a control separating population from coherent data | that these are all channel-preserving transformations |
| E1.4 | Theorem 24(iii): an independently prepared, normalized decoupled factor with bijective (or unitary/isometric) dynamics leaves every reduced channel unchanged; unnormalizable and later-coupled factors excluded | `Sub:257`, proof `Sub:266`; block- and word-level kernel lemmas `enlarge`, `visibleBlock_enlarge`, `trace_wordEval_enlarge` (`SemigroupTransfer.lean`) | A at channel level (no channel-level kernel witness located); K for the block and word-trace identities | `Tr σ_A = 1` (or `α(A)=1`); product dynamics; fixed observed data | a carrier-changing morphism `S → S × A`; "removing the factor reverses this comparison" | invertibility inside a fixed class; composition laws with (i) or (ii) |
| E1.5 | Theorem 24(ii): alphabet change preserves all observables under the alphabet-size hypothesis | `Sub:255`; `SM:88-96`; `ch05:43` | O (hypothesis) | `SM:94`: the required correspondence of visible matrices across `q` is not constructed | nothing beyond the hypothesis | that (ii) is a well-defined map of data |
| E1.6 | Theorem 24(iv) is a structural comparison of graphs, not a family of `𝒢_sub`; quasi-isometric graphs need not give the same `T_ij(t)` | `Sub:264` | D | growth exponent, spectral count, statistical isotropy | that graph equivalence is not an observational equivalence at fixed interface | — |
| E1.7 | Generator completeness is open; equal visible channels at every time do not determine the bijection up to hidden unitary | `Sub:276`; `Meth:351`, `Meth:355`; `SemigroupTransfer.lean` `ST3_pairC`, `pairC_wordTraces`; #914 row 19 ("Lemma 24.1: gauge exhaustiveness") | K (counterexample), O (completeness) | `|V|=2`, `|H|=3`, trivial hidden commutants | the channel-family relation is strictly coarser than hidden-unitary conjugacy | a characterization of the relation |
| E1.8 | Proposition 24.2: on a fixed carrier, equality of all block-word traces with spanning blocks is equivalent to hidden-unitary conjugacy | `Sub:280-282`; `WT2gen_oneSided`, `trace_wordEval_hiddenConjugate`, `WT3_spanning_iff`, `blockSpanning_of_wordTracesEqual` | K | same hidden index set; spanning premise | a datum (block-word traces) whose equivalence classes are exactly orbits of a group on a fixed carrier | that OI observers access block-word traces |
| E1.9 | Propositions 24.3–24.5: minimal linear word realizations unique up to similarity; passive finite-permutation predictive quotient determined up to readout-preserving conjugacy; record-fibre limits | `Sub:306`, `Sub:331`, `Sub:348`; controls in `verification/audits/manuscript/hidden-state-identifiability-20261028/` | D (classical results; R for controls) | reachable/observable realizations; known dynamics and support for 24.5 | the multi-time passive datum identifies a quotient up to conjugacy | identification of coherent instruments or "the full gauge relation" (`Sub:361`) |
| E1.10 | Corollary (deep-sector cardinality is gauge): visible data on `[0, nΔt]` do not depend on the hidden sector beyond the causal cone; systems agreeing on `V ∪ B_{n-1}` through an injection `e` fixing `V` give the same data | `GR:132` (with Lemma `GR:112`; Appendix B `GR:889-897`) | D | **finite window `[0, nΔt]` only**; uniform prior on the cone; (D1)–(D5) for infinite deep sectors | a finite-window equivalence across carriers given by site injections | an all-time equivalence; H-BD versions are conditional |
| E1.11 | Nested trace-outs: direct and sequential procedures give the same channel | `GR:743` (Theorem A.2) | A | finite configuration spaces | a composition law for nested partitions | a relation between equivalences under different partitions |
| E1.12 | Definition 9.3 / 9.4 (observational equivalence: `*`-isomorphism intertwining one channel's Heisenberg adjoint); Proposition 9.5 (Theorem 24(i),(iii) induce it with `θ = id`) | `Str:618-631`; Corollaries 9.6, 9.8 at `Str:635`, `Str:664`; inclusion recorded at `Str:158` | D (9.5 is a proof sketch; its channel premise is K for (i) via E1.3) | one channel; separable Hilbert spaces; OI-class finite substrata | a coarser equivalence (G4ₛ) containing (i),(iii): the one established inter-level inclusion | multi-time or instrument data; completeness (open, `Str:633`) |
| E1.13 | Corollary 9.8 and its scope: off-reference extension of a realization is gauge only because the hidden reference preparation is fixed | `Str:664-668` | D | fixed reference preparation | the dependence of "gauge" on the preparation class | — |
| E1.14 | Remark (selection of the identification): no criterion depending only on shape, coordinate form and a `φ`-invariant law selects, up to `G_rel` (within-factor bijections and factor permutations), an identification in which `φ` couples sites | `Main:372`; posit (viii) `Main:740` | A | that class of criteria and that equivalence; an observer-given partition is outside it | that site factorization carries a relabelling freedom not fixed by intrinsic data | that relabellings are observational redundancies at a fixed interface |
| E1.15 | Gauge-invariance no-go: at a fixed interface, every quantity determined by the accessed data is invariant under the transformations established to preserve those data; a representative-dependent output needs a finer interface | `Meth:495-507` | D (immediate from the definitions; the section cites the technical record) | fixed interface, data and established data-preserving transformations (soundness only) | that the fixed-interface relation is the right object for invariance statements | completeness, or a statement for data beyond the interface |

**Assessment.** The corpus supplies one fixed-carrier group action with a precise, kernel-checked
datum (E1.3, E1.8), carrier-changing morphisms (E1.4, and E1.10 on finite windows), a coarser
one-channel equivalence with one proved inclusion (E1.12), explicit controls separating data
levels (E1.3's fibre-dependent relabelling; E1.7), and a soundness-level no-go (E1.15). It does not
supply one definition of observers, preparations, readouts, horizon and dynamics covering all
these, a composition law for families (i)–(iii) and the GR injections, or the algebraic type of the
resulting relation.

### Objective 2: QM phase and representation freedoms

| # | Claim | Where | Layer | Hypotheses and scope | Establishes | Does not establish |
| --- | --- | --- | --- | --- | --- | --- |
| E2.1 | `Θ` with `T_ij = |Θ_ij|^2` exists and is not unique: entrywise phase freedom | `Main:220` | D (external correspondence, in-house equivalence) | supplied finite law | the representation map from stochastic data to complex matrices is many-to-one | which fibres are gauge |
| E2.2 | Phase-locking lemma: double-difference phases determine `V` up to `φ_ik → φ_ik + α_i + β_k`; ancilla-marginal kernel contains the `(D−1)`-dimensional coboundary space, equal to it for certified block structures | `Main:240-256` | D; certified cases by exact computation as stated there | (G1)–(G4) genericity | row and column rephasing as the residual of the representation | a substratum origin of `α`, `β` |
| E2.3 | Bohr-frequency completeness: transition probabilities determine the gap set | `GR:168`; `BohrFrequency.bohr_frequency_completeness` | K | non-degenerate spectrum, non-vanishing overlaps | — | — |
| E2.4 | D-gauge completeness (two-branch): equal `|U_ij(t)|^2` gives `H' = DHD† + E_0` or `H' = −D H̄ D† + E_0` | `GR:174`; `twoBranch_of_BGSignedClassification`, `twoBranch_of_signed_spectral_classification` (`PairIdentification.lean`); `real_to_integer_surrogate` | K from H-BG; H-BG unproved (O) | `m ≥ 3`, distinct nonzero gaps, non-vanishing overlaps, H-BG; the unsigned premise `BGIntegerClassification` is false (`GR:178`) | G1ₛ as the fibre of `H ↦ T(t)` on the stated class, conditional on H-BG | that `D` is induced by anything below the emergent Hamiltonian |
| E2.5 | Coherent-completion classification: same complete operational data ⇒ unitary or transpose relation | `GR:194`; `sameData_unitary_or_transpose` (`JordanClassification.lean`) | K | existing OI-compatible completions; spanning menus; separating, cone-generating state families | the fibre of the operational-data map over completions is `PU ⋊ ℤ₂` | existence of a completion for the substratum (open, `GR:190`) |
| E2.6 | Operational orientation no-go; thermal orientation corollary | `GR:200`, `GR:184`; `OrientationSelection.lean`, `OrientationClosure.lean`, `ThermalOrientation.lean` | K | stated | the transpose branch is not removable by unoriented data | — |
| E2.7 | Coherent-lift gauge (Track B acts 11, 12): maximal uniform right and left visibility-preserving actions on dilations; two-sided orbits classified by fibre-Gram data; a time-dependent gauge moves the relative evolution | `CoherentLiftGauge.lean`, `TwoSidedGauge.lean`; `verification/programmes/oi-qm/track-b/act-11-coherent-lift-gauge/result.md`, `.../act-12-two-sided-gauge/result.md` | K for the structural characterizations (Lie-group identifications not kernel theorems) | `AdmissibleDilationAt` interface (anchored modulus marginal) | a kernel-level description of lift freedom over one visible family, including a time-dependent gauge | identification with D-gauge or with `𝒢_sub` |
| E2.8 | Minimal Kraus and minimal pure-reference dilation uniqueness; three pieces of realization freedom (hidden unitary, off-reference extension, enlargement); hidden unitary is the "algebraic counterpart" of family (i) | `Str:643-668`; `KrausUniqueness.proposition_9_7a`, `StinespringUniqueness.proposition_9_7b` | K for 9.7a and 9.7b (finite dimension); P for the counterpart reading | minimal, pure-reference realizations; OI's own realization uses a mixed reference and "the uniqueness statements below must not be read as applying to it directly" (`Str:616`) | at the dilation level, permutations of `𝒞_H` are hidden unitaries, and hidden-unitary conjugation preserves the family (E1.3, K) | a theorem mapping (i) to G1ₛ |
| E2.9 | The emergent global phase `U → e^{iθ}U` is the identity on `(S, φ)` | `Sub:288` | A | — | a phase freedom with no substratum preimage other than the identity | — |
| E2.10 | Factorization-preserving symmetries `S_V ⊗ S_H` of `H_tot` descend to symmetries `S_V` of `H_eff` under the uniform-bath trace; "the visible-internal ones … are precisely the gauge symmetries of the emergent description" | `Main:264` | A (descent of a symmetry); P (the identification) | uniform hidden prior | a descent map for symmetries through the partial trace | that a descended symmetry is a redundancy (F4) |

**Assessment.** On the present record the QM freedoms (E2.1–E2.7) are characterized as fibres of
maps from emergent or operational objects to data. Theorem 24 acts on realizations. The record
contains a kernel-checked dilation-level inclusion (E1.3, E2.8), one descent map for symmetries
(E2.10), and Methodology §19's proposal (E5.1), but no statement mapping a substratum equivalence
onto G1ₛ or onto the coherent-completion fibre. Fixed-interface invariance (E1.2) and operational
equivalence (E2.5) are distinct notions in the corpus; E1.13 records where the former depends on
the fixed preparation.

### Objective 3: diffeomorphism redundancy

| # | Claim | Where | Layer | Hypotheses and scope | Establishes | Does not establish |
| --- | --- | --- | --- | --- | --- | --- |
| E3.1 | Gravitational closure (Düll et al.), Lovelock, spin-2 routes give Einstein–Hilbert dynamics from hypotheses the framework has not established; diffeomorphism invariance enters as a hypothesis of the external theorem | `GR:162` | D (external) | single-cone principal polynomial; listed hypotheses not established | that diffeomorphism invariance is an input wherever it is used | any OI derivation of it |
| E3.2 | Kinematic emergence program: spectral dimension, Ollivier–Ricci agreement with an encoded metric, Newtonian weak field; full nonlinear equations and the Lorentzian generalization not established | `GR:693-701` | N and D; consistency level | weak field; metric chosen and encoded | — | redundancy of any transformation |
| E3.3 | State-dependent coupling graph (A6-sd): `s(t+1) = φ_{s(t)}(s(t))`; under A5 dependences are state-independent, so a state-varying graph needs a non-linear update | `SM:104`; explicit ring construction `SM:112` | A (bijectivity, construction) | constraints (i)–(iii) of `SM:108` | the class in which a dynamical geometry is admissible; A5 is a named conditional assumption (`Sub:100`), so this class is not excluded | a transformation group acting on it |
| E3.4 | Discrete Einstein equation (target form); curvature step (iv) open; sparse preparation-edge diagnostic is a sufficient condition for typical neighbourhoods only | `SM:144-152` | O (step iv); A (diagnostic) | Bisognano–Wichmann hypothesis; H-Hawking | — | a continuum limit in which relabellings become diffeomorphisms |
| E3.5 | Rest-frame selection: when the coarse-graining map determines the horizon foliation, its Lorentz invariance group lies in the stabilizer of `ℝn`; boosts are not invariances; the cubic step kernel has invariance group `O_h` | `Main:680-682`; converse `Main:686` | A | the stated hypothesis on `T` | the partition breaks spacetime symmetries | redundancy of anything |
| E3.6 | Spatial translations "merely relabel the observer's origin" and are recovered as spatial homogeneity, "the equivalence of all worldline-centered descriptions"; the framework does not derive the FRW structure | `Sub:379` | P | — | a stated equivalence across observer partitions, without proof | — |
| E3.7 | Selection of the identification (E1.14) and Theorem 24(iv) (E1.6) | `Main:372`; `Sub:264` | A; D | as above | the discrete relabelling freedoms present in the corpus | that they leave a fixed observable datum invariant |
| E3.8 | The GR projection is "a parallel structure at Level 2" acting on the partition; no gauge group is named for it | `Sub:397` | P | — | — | a gravitational gauge level |
| E3.9 | Deep-sector injections (E1.10) | `GR:132` | D | finite window | local site-injection equivalence on a window | diffeomorphism content |

**Assessment.** No result states that any transformation of the substratum or of the partition is
a redundancy of observable data in the gravitational sector, and none applies a local-gauge
criterion (underdetermination of evolution by arbitrary functions of site and time, as in Dirac's
and Bergmann's analysis of constrained systems and the hole argument). Diffeomorphism invariance is
used only as an external hypothesis (E3.1) and the continuum step is open (E3.4). The discrete
candidates separate into kinds the corpus does not compare: relabellings that move visible sites
and so preserve the datum only with the interface transported; relabellings supported on hidden
sites, which leave a coordinate-labelled datum unchanged and, when time-independent, appear from
the definitions to be instances of Theorem 24(i) (not checked here; plan S3); finite-window
injections (E1.10). With a coordinate-labelled interface, a transformation that moves the
observer's sites cannot preserve the datum without transporting the interface; a positive for
such transformations therefore needs a relational datum or a hypothesis attaching the interface
to graph-intrinsic data (plan §1.1, S3).

### Objective 4: Standard Model gauge structure

| # | Claim | Where | Layer | Hypotheses and scope | Establishes | Does not establish |
| --- | --- | --- | --- | --- | --- | --- |
| E4.1 | Theorem 7: the six signed links decompose as `T_1 ⊕ E ⊕ A_1` under the cubic rotation group | `SM:374`; `LinkDecomposition.lean` | K (projectors, dimensions) | `d = 3` simple cubic | the representation | the physical carrier (H-link) |
| E4.2 | Theorem 5: under H-link (one copy) and H-cust, the stabilizer in `U(6)` of an `O`-equivariant condensate with distinct block values is `U(3)×U(2)×U(1)` | `SM:340-344` | A (Schur); T5 ledger (R) finds the statement supported by stated premises and exact algebra | H-link, H-cust, `O`-equivariant `Σ`, observer-level complex lift | the stabilizer | that the `U(6)` acts on the substratum |
| E4.3 | Theorem 5 premise ledger: R-kin implies R-dyn on the stated class; a "locally U(6) invariant" reading has no content at the `ℤ/q` level, where no `U(6)` acts; no stated class found for "site-wise U(6)" | `verification/programmes/oi-qm/reconstruction/theorem5-premise-ledger-20261126/REPORT-r3.md` §0, §2.7 (`:287`, `:418`) | R | offset-free linear observer-level update | that the unitary group lives at the observer level | — |
| E4.4 | A6-cov: covariance under `g : ι → AddAut V` with link data transported is an identity on link-coupled rules; A6-inv is restrictive and fails on frozen witnesses | `Sub:102`; `BackgroundIndependence.lean` (`a6cov_all`, `d3b_not_a6inv`) | K | additive link couplings, finite alphabet | that A6-cov fixes an interface and imposes no condition | a dynamical gauge connection (Wilson action not derived, `SM:118`) |
| E4.5 | A6 instantiation: the `K = 6` rule packages as a substratum; the complex carrier satisfies the covariance statement but is not a finite substratum; `U(6)` sits inside `AddAut(Fin 6 → ℂ)` | `A6Instantiation.lean` (`pk2b_covariance`, `cx2_unitary_gaugeLink`, `cx3b_complex_not_A1`) | K | stated | the finite/complex split of the gauge interface | that the physical substratum is the packaged carrier |
| E4.6 | Proposition 14a: `G_0/K ≅ S(U(3)×U(2))`; amplitude-scale invariance supplies at most the common-phase circle | `SM:579-585` | A | — | — | selection of `K` |
| E4.7 | Proposition 15a, Theorem 15: charged-family image `P/ℤ_6`; hypercharges on the nonzero-`Y_Q` branch | `SM:589-597` | A | specified charged action | — | that the raw carrier selects that action |
| E4.8 | Amplitude-scale gauge: proposed fixed-alphabet affine relabellings `φ ↦ λφ + c`; independent warrant open | `Sub:270-274`; `SM:96` | O | — | — | — |
| E4.9 | Conditional A1-free forward local gauge algebra: assembly of the implications L, H, C, Q, R, A with a dependency ledger | `verification/audits/foundations/a1-11-local-gauge-forward/FORWARD-ALGEBRA.md` (#1336, #1169 family) | R (reviewed, not adopted) | as listed there | a node-by-node ledger of what is imported for the SM level | — |
| E4.10 | Gauge-boson content from the Schur complement: `End(V_3 ⊕ V_2 ⊕ V_1)` blocks; cross-block modes gapped by the condensate | `SM:481-487` | D | Theorem 5 inputs | — | — |
| E4.11 | Levels with distinct equivalence notions; apart from G3ₛ–G4ₛ, inclusions and a map from `𝒢_sub` onto the SM group not established | `Sub:290-298`, `Sub:395`, `Str:148-158`, `ch02:160-168`, `ch03:92` | P (status) | — | the open status of every other inter-level map | — |

**Assessment.** SM-level gauge content rests on observer-level objects (complex lift, `U(6)`,
condensate, charged action). The substratum-level transformations available are bijections of `S`
(Theorem 24) and additive site-dependent automorphisms (A6-cov). One relation between them is
suggested by the definitions but not stated or checked: an A6-cov transformation supported on
hidden sites, applied by conjugation, has the form of Theorem 24(i). It is a question for the plan
(S4), not a result.

### Objective 5: bridge conditions and descent maps

| # | Item | Where | Layer | Bearing |
| --- | --- | --- | --- | --- |
| E5.1 | Methodology §19: gauge freedom and observational incompleteness are "on a precisely delimited class, one principle"; the surplus is "constituted by" the observer's inability to distinguish representatives; delimited to transformations preserving all records of a specified interface (Theorem 24(i),(iii) as examples) and separated from inference incompleteness | `Meth:457-475` | P (its status line: "developmental … offered as a proposal for scrutiny") | the shared conceptual principle objective 5 asks about; it is the prior the plan tests, not a result |
| E5.2 | Methodology §22 gauge-invariance no-go (E1.15) | `Meth:495-507` | D at its fixed-interface, soundness scope | the invariance half of §19's identification |
| E5.3 | The synthesis proposes QM and GR as projections of one `(S, φ)` and the SM group and Einstein's equations as co-derived; common realization, native completion and covariant field equations open | `Sub:365-397`, `Sub:417-423` | P / O | no common-origin theorem |
| E5.4 | Nested trace-out consistency | `GR:743` | A | a composition law any descent map must respect |
| E5.5 | Symmetry descent through the partial trace | `Main:264` | A | one existing descent map, for symmetries |
| E5.6 | Proposition 9.5 | `Str:629` | D | one existing map: (i),(iii) into G4ₛ with `θ = id` |
| E5.7 | OI⁺ completion characterization; bare finite OI does not imply QM | `GR:215-227`; `general_characterization`, `carrier_general_oiPlus`, `oi_alone_not_qm` | K | the QM-side target is a completed theory whose extra principles are not sourced; a descent to QM freedoms inherits this |
| E5.8 | `ch19:234`: QM, gravity and the SM as "three projections of the one equivalence class `[(S,φ)]/𝒢_sub`" is "the framework's statement of scope" | `ch19:234` | P | the same thesis in the book's open-problems framing; it also defines `𝒢_sub` by completeness (F6) |

**What §19 delivers and leaves open.** In the soundness direction §19's identification is immediate:
a transformation established to preserve the interface's data is invisible to the observer
(E1.15). The converse — that every pair of representatives the observer cannot distinguish is
related by an exhibited gauge transformation — is the completeness question, open (E1.7). §19
applies the identification to substratum representatives only; it does not state whether the QM
representation freedoms (E2.1–E2.7), gravitational relabellings (E3.·) or SM transformations
(E4.·) are instances, and with which datum.

## 3. Cross-document consistency findings

Recorded for routing; no correction in this unit. Each needs §A.25's corpus-wide grep before
correction.

- **F1 (book Level-2 wording).** `ch02:164` states the SM gauge group "follows from the substratum
  construction (Stage 2)". The same chapter states the conditions elsewhere (H-link, H-cust and the
  cubic-lattice selection at `ch02:170`, `ch02:214`), but omits the specified charged action that
  `Sub:294` and `Str:152` include. A local wording defect with F2's omission. Mirrors:
  `FULL:796`, `FULL:802`, `FULL:846`; `FULL.tex:3552`, `FULL.tex:3572`, `FULL.tex:3885`.
- **F2 (Substratum §5.3, Level 2).** `Sub:393`, `Sub:395` say the SM gauge group is obtained "from
  the stabilizer of the equivariant condensate". Theorem 5 gives `U(3)×U(2)×U(1)`; reaching
  `SU(3)×SU(2)×U(1)` (or its `ℤ_6` quotient) uses Proposition 14a or 15a and a specified charged
  action (`SM:585`, `SM:597`). `Sub:294` states those conditions; §5.3 omits them.
- **F3 (emergent analogue of family (i)).** `Sub:395` lists hidden-sector relabelling among
  level-3 transformations "with no analog in the emergent description"; `Sub:292` lists only
  deep-sector enlargement and alphabet change; `Str:662` names the hidden-sector unitary as the
  algebraic counterpart of family (i). The three do not agree.
- **F4 (Main §3.1, symmetry vs redundancy).** `Main:264` says the visible-internal factorization-
  preserving symmetries "are precisely the gauge symmetries of the emergent description". The
  argument shows that such symmetries descend to symmetries of `Ĥ_eff`. A symmetry maps a state to
  a different state with the same dynamics; a redundancy identifies descriptions of one state.
  "Precisely" also asserts an unargued converse (§A.34). The phase-locking argument uses only the
  descent and is unaffected.
- **F5 (the word "group" and the quotient).** Families (ii) and (iii) change the carrier (E1.4,
  E1.5), so the generated structure is not a group action on one set. Sites treating `𝒢_sub` as a
  group, or `[(S,φ)]/𝒢_sub` as a quotient by one: `Sub:139`, `Sub:191`, `Sub:247-251`, `Str:154`,
  `Meth:353` ("contains three families"), `Comp:254` and `ch14:234` ("partitions the space of
  bijections into equivalence classes"), `SM:1394`, `SM:1400`, `ch02:126`, `ch02:132`, `ch02:162`,
  `ch03:98`, `ch19:234`. `Str:154` already uses the scoped term "representative freedoms".
  Whether a correction is warranted depends on plan step S1; the list is recorded so that S1's
  outcome can be propagated.
- **F6 (completeness read as classification).** `Meth:473`: the framework's gauge is "classified by
  the gauge-classification theorem … the theorem classifies transformations that preserve every
  observable"; `Meth:477` ("the framework's gauge-classification theorem identifies"), `Meth:479`
  ("the gauge-classification theorem establishes that observation, structurally, cannot reach the
  substrate's gauge equivalence class"), `Meth:485` ("the substratum gauge group classified by Part
  II") and `Meth:489` ("the gauge group classified by the gauge-classification theorem") read
  Theorem 24 as a complete classification. `Meth:351`, `Meth:355`, `Sub:276` and `ST3_pairC` state
  completeness open. This is soundness → classification (claim/evidence boundary). Related sites:
  `ch19:234` (definition of `𝒢_sub` as all observable-preserving transformations), and `Meth:359`
  ("which specific construction … is — provably — without empirical content, because the gauge
  group relates all representatives to identical observables"), whose "provably" for every
  representative of the class needs the same check.
- **F7 (level numbering).** Three schemes coexist: `ch09:36` defines a "gauge level" axis G1–G4
  (general axioms; lattice content; specific bijection; universality class); `Str:150-156` define
  G1–G4 as D-gauge, SM group, `𝒢_sub`, universality equivalence; `Sub:290-296` and `ch02:160-166`
  number the levels 3/2/1 (substratum, QFT, Hamiltonian). The same symbol "G1" names different
  levels in `ch09` and Structure. This audit uses Structure's scheme with a subscript (§0).

## 4. Overlap with other accountable work

| Issue | What it owns (planning blocks read 2026-12-01) | Interface with #1694 | Rule for the plan |
| --- | --- | --- | --- |
| #914 (OI ↔ QM proof gate) | F2 extension; O-ACC/O-REC successor plan (authorized, Claude writer, parallel); O-PHASE; O-INS; LIFT; O-BSEL2-1T; row 19, "Lemma 24.1: gauge exhaustiveness" (negatives `ST3_pairC`, `ST4_pairC`; `WT3_spanning_iff`); linked closed PR #1003 ("gauge-action non-uniqueness") | E1.7, E2.4–E2.7; completeness of Theorem 24's generators (G1.5) | #1694 uses these results at their scope; it does not attempt sourcing of operations, phases, instruments or completions, nor generator completeness, which row 19 owns |
| #873 (gravity, G3 coupling) | G3 coupling feasibility; weak-field response; matter coupling | E3.1–E3.4 | #1694 does not attempt field equations, source coupling or the curvature step |
| #1049 (linear vs affine; A5) | A5 as a named conditional assumption (#1692, `c38d3162`); amplitude-scale gauge; linear/affine selection unit; Theorem 5 premise ledger and H-ZM records landed; its body states that the admissibility of site-dependent and time-dependent coordinate changes "as OI gauge transformations must be established separately" | E4.3, E4.8; the admissibility of site- and time-dependent transformations | #1694 does not assess amplitude-scale gauge or linearity selection, and uses the Theorem 5 ledger as R. Where S3 and S4 classify site- or time-dependent transformations, they classify them against S1's datum only (R/Y/L/C); physical admissibility of affine offsets and coordinate changes as OI gauge transformations for #1049's question stays with #1049, and S3/S4 findings bearing on it are reported there |
| #1169 (OI-QM-EXT-1; posit ledger; A1-EXIT) | posit-ledger changes and their owner gates; the A1-11 forward local gauge algebra record (E4.9, #1336) | any new hypothesis #1694 might name; E4.9 | no posit-ledger change (§A.50 items 2 and 6); E4.9 is used as R and not redone |
| #1217 / #1211 (complex carrier; OI-SM-QM bridge) | complex structure on the six-link carrier; SM-to-QM prerequisites | E4.2, E4.5 | complex-structure sourcing is theirs |
| #983 (local-branch selection, gauge uniqueness) | branch selection; blocked on owner questions | objective 4 | #1694 does not address branch selection or uniqueness of the SM group |
| #1245 (H-BD) | deep-to-boundary bound | E1.10's H-BD clause | #1694 uses only the finite-window, H-BD-free statements |

## 5. Corpus search record

Searched at the pin: all `papers/*.md` (including `Methodology.md` and `Computation.md`);
`book/ch02-substratum.md`, `ch03-structural-realism.md`, `ch05-gauge-structure.md`,
`ch09-universality.md`, `ch14-quantum-computing.md`, `ch19-open-problems.md` and the FULL mirror
for the F1 sites; `verification/lean-mathlib/OIBridge/*.lean` (module names, `theorem`/`def` lines,
module headers); and `verification/` record paths. Terms: `gauge`, `gauge-classification`,
`diffeomorph`, `relabel`, `enlarg`, `inclusions between`, `gauge hierarchy`, `gauge level`, `A6`,
`background independence`, `covarian`, `G_sub` and typeset forms, `word trace`, `deep-sector`,
`incompleteness`.

- **Diffeomorphism.** In OI's papers: `GR:162` (external theorem's hypothesis); `Str:454` (string
  theory's linearized diffeomorphisms), `Str:991`, `Str:1168` (loop quantum gravity), `Str:1182`
  (causal sets) — all descriptions of other programmes. No hit in `book/`. In records: external
  citation or continuum source construction only
  (`verification/programmes/gravity/drafts/g3-coupling-feasibility-20261118/`).
- **Kernel witnesses for Theorem 24.** (i): `familyAt_hiddenConjugate` and
  `hiddenConjugate_family` (`SemigroupTransfer.lean`) prove channel-family preservation under any
  hidden unitary, uniform relabelling included. (iii): no channel-level witness was located by
  name search; `enlarge`, `visibleBlock_enlarge` and `trace_wordEval_enlarge` are block- and
  word-trace-level. Theorem 24(iii)'s channel identity therefore rests on the paper proof at
  `Sub:266`.

## 6. Gap list

**Objective 1.**
- G1.1: one definition of the observational datum (observer partition, preparations including the
  hidden prior, readouts, multi-time and instrument access, time horizon, dynamics), with the
  existing data (coherent family, one channel, `T_ij(t)`, block-word traces, passive word laws,
  complete operational data) as special cases.
- G1.2: the algebraic type of the relation generated by Theorem 24(i), (iii) and the GR site
  injections, with composition stated per time window and proved.
- G1.3: a well-defined version of family (ii); at present it is a hypothesis without a map.
- G1.4: the dependence of the relation on the interface: how equivalence under one partition
  relates to equivalence under a nested or different one (E1.11, E1.13, E3.6).
- G1.5: completeness of the generators: owned by #914 row 19; not a target here.

**Objective 2.**
- G2.1: a map, or a proof that none exists in a stated class, from substratum equivalences to
  G1ₛ, the phase-locking rephasing and the coherent-completion fibre.
- G2.2: a statement separating fixed-interface invariance from operational equivalence with
  instruments, in one setting, with the transpose branch placed.
- G2.3: the scope of the kernel-checked dilation-level inclusion (E1.3, E2.8) for OI's mixed
  reference, stated as a theorem.

**Objective 3.**
- G3.1: a classification of the discrete relabellings in the corpus into redundancy, physical
  symmetry, passive relabelling and representation covariance, for a coordinate-labelled datum and
  for a relational datum.
- G3.2: a stated local-gauge criterion (underdetermination of evolution by arbitrary functions of
  site and time) and its application to these classes.
- G3.3: any transformation class acting on a state-dependent graph (E3.3) that preserves a fixed
  datum, meets G3.2's criterion and moves the observer's sites. With a coordinate-labelled
  interface no such class exists by definition (§2 assessment); a positive needs a relational datum
  or an attachment hypothesis.
- G3.4: a continuum statement; it depends on the open curvature step.

**Objective 4.**
- G4.1: the candidate inclusion of hidden-site A6-cov transformations in Theorem 24(i), stated and
  proved or refuted.
- G4.2: any map from a substratum-level structure to the stabilizer of Theorem 5 or its local
  version; at present the `U(6)` and the condensate are observer-level inputs.
- G4.3: whether the A6-cov local transport is a redundancy of the fixed-interface datum or a
  covariance of the observer-level representation.

**Objective 5.**
- G5.1: candidate descent maps (from the S1 structure to each level) tested for well-definedness,
  compatibility with composition, kernel and image, with the corpus's counterexamples as controls.
- G5.2: a test, level by level, of Methodology §19's proposed identification (E5.1), with the
  top-level outcome classified into one of three classes whose criteria are fixed in advance in
  the plan (S5): (a) physical unification by one independently justified principle, its warrant
  judged under §A.29; (b) mathematical correspondence: a stated, proved shared structure without an
  established common physical origin; (c) no substantive unification beyond existing results.
  Shared mathematical language alone does not qualify for (a). §19 is the prior under test, not a
  result.

## 7. Review disposition

| Finding | Change in this revision |
| --- | --- |
| B1 | Added Methodology §19 (E5.1, P) and §22 (E1.15 and E5.2, D at fixed-interface soundness scope), `ch19:234` (E5.8); Summary items 1–2; new finding F6 (classification overclaim at `Meth:473`, `:477`, `:479`, `:485`, `:489`, with `ch19:234` and `Meth:359` as related sites); "What §19 delivers" paragraph; G5.2 rewritten so §19 is the prior under test; §5 search list corrected |
| B2 | E1.3 channel clause relabelled K (`familyAt_hiddenConjugate`, `hiddenConjugate_family`); E2.8 relabelled K (`proposition_9_7a`, `proposition_9_7b`); E1.4 and §5 restrict the no-witness statement to Theorem 24(iii) at channel level, naming the block/word lemmas; Summary item 5 and objective-2 assessment updated; no conclusion changes |
| B3 | Audit side: G5.2 names the three top-level outcome classes (a) physical unification, (b) mathematical correspondence, (c) no substantive unification, as the coordinator's instruction of the same revision requires; their criteria are fixed in the plan, S5 |
| B4 | Objective-3 assessment and G3.1–G3.3: coordinate-labelled vs relational datum, the local-gauge (Dirac/Bergmann) criterion, and the plain statement that with a coordinate-labelled interface no transformation moving the observer's sites can be a redundancy; hidden-site relabellings identified as the only H-free candidates (unchecked) |
| N1 | Summary item 4 narrowed; Proposition 9.5 and `Str:158` cited; Summary item 7 and E4.11 note the G3ₛ–G4ₛ exception |
| N2 | E1.6, E3.7 and Summary item 6 cite `Sub:264` |
| N3 | §5 lists `Str:454` and `Str:1182`; no book hits |
| N4 | F1 rewritten: conditions at `ch02:170`, `ch02:214`, charged action omitted; mirrors `FULL:796`, `:802`, `:846`, `FULL.tex:3552`, `:3572`, `:3885` listed |
| N5 | New finding F7; notation fixed to Structure's scheme with subscript (§0), used throughout |
| N6 | F5 site list completed (`Meth:353`, `Comp:254`, `ch14:234`, `SM:1394`, `SM:1400`, `ch02:126`, `ch02:132`, `ch03:98`, `ch19:234`, `Sub:139`, `Sub:191`); `ch05` added to search and E1.5 |
| N7–N9, N12, N13 | Plan-side; see the plan's disposition |
| N10 | E1.10 marks the finite window; G1.2 requires composition per window |
| R1–R5 (re-review) | Plan-side; see the plan's disposition. G5.2's class list is unchanged; the classes' precedence and definitions are in plan §1.2 |
| N11 | §4: #914 row 19 and PR #1003 named as owners of completeness (G1.5); #1049's admissibility clause and the boundary with S3/S4 stated; E4.9 tagged as a #1169-family record, used as R |
