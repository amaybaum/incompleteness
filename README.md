# The Incompleteness of Observation

**Author:** Alex Maybaum  
**Field:** Theoretical physics / foundations

This repository develops the **Observational Incompleteness (OI)** framework, a programme for investigating what laws an embedded observer can recover from a deterministic system through a specified finite-capacity interface. Finite reversible systems give exact representatives of finite-horizon observable laws. The framework leaves the size of the full substratum and the reversibility of nature's hidden dynamics open. Results that require a finite carrier or a bijective update state those hypotheses.

The framework is inspired by the same broad kind of self-reference constraint that appears in Gödel and Turing: an embedded system cannot, in general, obtain complete access to itself. OI studies the physical consequences of that limitation.

> **Scope note.** Throughout the project, “derived” means derived **relative to the named structural and empirical premises**. OI begins from two axioms (registered differentiation occurs, and it recurs), a definition of the observer and the further premises listed in `Main` §4.5, and studies the consequences of embedded observation. Recovering the specific physical structure of our universe requires additional assumptions, whose necessity, independence and physical origins remain under investigation. See the book §4.7 and `SM` §8.3.

## Start here

| If you want | Start with |
| --- | --- |
| A short introduction to the framework's finite-observer results | [`papers/Introduction.md`](papers/Introduction.md) |
| The foundational finite-observer result | [`papers/Main.md`](papers/Main.md) |
| A short, self-contained phenomenology paper | [`papers/Juno.md`](papers/Juno.md) |
| The current formal-verification programme | [`verification/README.md`](verification/README.md) |
| Tracked obligations, planned work and priorities | the open [Issues](https://github.com/amaybaum/incompleteness/issues), under the rules of [`AGENTS.md`](AGENTS.md) §A.45 |
| The full book-length exposition | [`book/README.md`](book/README.md) |
| The physics papers | [`papers/`](papers/) |

## The foundational correspondence

At finite observational horizon, the framework relates three descriptions:

```mermaid
flowchart LR
    S["<b>S</b><br/>finite stochastic law"]
    D["<b>D</b><br/>finite reversible realization"]
    Q["<b>Q_fb</b><br/>fixed-basis unitary /<br/>Born representation"]
    S <==> D
    D <==> Q
```

Every stochastic law on a finite alphabet over a finite observation window has both representations. This includes the statistics of a finite quantum experiment once its probabilities are supplied. Because every such law has them, the representations do not single out quantum statistics. The Born rule enters the fixed-basis representation through the definition of its probabilities.

Predictive memory is conditional. History readback (C4) is an additional condition: two observed histories ending in the same present can give different predictions. The other hidden-sector conditions do not imply it. Where it holds, every faithful deterministic realization must retain predictive information about the past.

### Three questions about quantum mechanics

| Question | Verdict |
| --- | --- |
| Can deterministic OI realizations represent quantum statistics? | **Yes**, within the scope of the finite-horizon representation theorem ([Main §3.4](papers/Main.md#34-the-characterization-theorem-necessity-of-the-conditions)). |
| Do the basic OI assumptions (the two axioms, the definition of the observer and C1–C4) uniquely select operational quantum mechanics? | **No**, by formal counterexamples on a qubit that realize the finite OI core ([formal results](verification/README.md#the-flagship-result)). |
| Does the complete physical proposal, with all its additional conditions, uniquely select quantum mechanics? | **Unresolved.** |

### Which experiments can an observer perform?

Reproducing a table of probabilities leaves open which preparations, measurements and combinations of systems the dynamics makes available.

- **The finite OI core does not uniquely select quantum mechanics.** Take complex matrix kinematics as given, tensor-product composites included. Within that setting, five conditions together characterize exact finite operational quantum mechanics. For each condition there is a qubit example with the same finite OI process that satisfies the other four and fails that one. The characterization does not show that the physical dynamics supplies the conditions. Part of the matrix kinematics has a conditional derivation of its own: for groups of identical smallest systems (cells), six hypotheses on exact questions and reversible records, which mention no complex numbers, imply that the states are those of $n$ qubits and that readings made cell by cell follow the quantum rule ([Main §3.2](papers/Main.md#32-independent-derivation-via-stinespring-dilation), checked in Lean). These hypotheses are additional to OI's own assumptions ([Main §4.5](papers/Main.md#45-assumptions-limitations-and-falsifiability)) and have not been derived from them. See [GR §3.3](papers/GR.md#33-gauge-fixing-and-the-dimensional-obstruction) and [Main §3.4](papers/Main.md#34-the-characterization-theorem-necessity-of-the-conditions).
- **The full physical proposal remains unresolved.** One spatial case is settled. Let the deterministic nearest-neighbour cubic update govern everything relevant to a Bell experiment, in every state. Let the settings act at one step on two disjoint finite regions, each reading and changing only its own, and let the settings be independent of the underlying data that fix the responses. Let each wing record an outcome $\pm1$ in every run, read from a finite region that the opposite setting cannot yet have influenced. Then the CHSH value satisfies $|S| \le 2$. Quantum mechanics reaches $2\sqrt{2}$, so the proposal needs more than this fixed graph; H-Bell, below, names what is open. See [Main §3.3](papers/Main.md#33-bell-inequality-violations).
- **Two limits of the selected microscopic rule.** Take that rule on the infinite lattice in two or more dimensions. With independent, uniform initial values, the contents of two finite regions at two moments are exactly independent once the time between them exceeds a bound set by the regions' sizes ([SM §4.1.2](papers/SM.md#412-preparation-recording-and-readiness-in-the-wave-rule-model)). Neither that rule nor, for alphabets of at least five values, its rounded version exactly conserves a nonconstant sum of local terms with real values ([SM §4.2](papers/SM.md#42-factorization-into-dirac-operators)). Both statements are checked in Lean. Other initial laws, more than two moments, approximate energies and other rules remain open.
- **What the rounded microscopic rule permits and excludes.** For alphabets of at least four values, no finite region keeps an exact record of its earlier content in arbitrary surroundings beyond a time set by its size. A prepared device in an exact flat background can compare two pulses, store and use the result, and return exactly to its initial state; the message is then in the outgoing pulses. Information erased from a region can return to it from uniform surroundings, shown for two and six values. For suitable noisy initial data the mean effect of a change obeys a scalar lattice wave equation for a limited time ([SM §4.2](papers/SM.md#42-factorization-into-dirac-operators)). Computations show that sparse unit errors in a flat background, and already one kind of close pair of them, start a growing disorder. For two values one background carries signals and recovers from every isolated wrong cell, which leaves it as two outgoing signals; errors that meet each other or a signal can still start growing damage. A background that carries signals and also recovers from such interacting errors is not known, and no electromagnetic field or quantum law follows from these results.

The central open question has two sides: can the physical conditions that make embedded observation possible simultaneously enforce the information restrictions and enable the nonclassical correlations characteristic of quantum mechanics? An answer must establish why correlations can exceed the classical bound $2$ and why they remain within the quantum bound $2\sqrt{2}$. A microscopic law, a small number of independently justified physical principles, or a combination of these might supply the missing structure.

[Main](papers/Main.md) also gives the recurrence results and their hypotheses. Research priorities are tracked in [GitHub Issues](https://github.com/amaybaum/incompleteness/issues).

## What is core, conditional, and conjectural

The repository deliberately separates three levels of claim.

### 1. Core mathematical and physical programme

The physics core is developed in `Main`, `SM`, `GR`, `Substratum`, `Structure`, `Methodology`, and the focused `Juno` paper. Formal and computational certificates live under [`verification/`](verification/). The finite-horizon correspondence is a theorem and is not itself tested by experiment; [`Substratum` §6.4](papers/Substratum.md) lists observations that would count against parts of the physics programme.

### 2. Conditional bridges

Several later physics conclusions require explicitly named hypotheses or bridge statements. These are not silently promoted to consequences of OI. Important examples include:

- **H-link** — identifies the exact six-link cubic representation with a physical gauge carrier; the single-copy clause gives the $K=6$ reading.
- **H-cust** — the custodial kinetic/condensate premise used by the stabilizer route.
- **H-Bell** — the open compatibility requirement that preparation-indexed graphs (i) supply the required ontic parameter dependence, (ii) preserve operational no-signaling, and (iii) preserve the metric/Ollivier--Ricci structure strongly enough for the continuum-curvature step.
- **Starting states and apparatus** — supplied initial distributions, ordered environments, prepared apparatus and independent settings are assumptions wherever a result uses them. A physical source for preparation, readiness and measurement has not been established.
- other manuscript-specific bridge hypotheses and obligations recorded in the papers and the verification records.

### 3. Conjectural extensions

Applications outside the physics core are exploratory and carry **no evidential weight for the core framework**:

- [`papers/Complexity.md`](papers/Complexity.md) — the structural chain toward evolution and complexity;
- [`papers/Computation.md`](papers/Computation.md) — computation and complexity theory;
- [`papers/Medicine.md`](papers/Medicine.md) — medicine;
- [`papers/Bioinformatics.md`](papers/Bioinformatics.md) — computational biology;
- the consciousness discussion in the book.

Each extension should be judged on its own test-or-break conditions.

## Core papers

| Work | Role |
| --- | --- |
| [`Main`](papers/Main.md) | Finite embedded observers, hidden memory, the finite-horizon $S \iff D \iff Q_{\mathrm{fb}}$ correspondence, and what a test of the ontology would require. |
| [`SM`](papers/SM.md) | The $d=3$ simple-cubic branch, exact lattice/representation results, and the Standard-Model phenomenology with its named bridge assumptions. |
| [`GR`](papers/GR.md) | The cosmological-horizon route to the gravitational and dark-sector programme, with assumptions and open calculations stated where they enter. |
| [`Substratum`](papers/Substratum.md) | Reconstruction and substratum gauge structure; the proved converse is scoped to the local propagating lattice/gauge residue under its stated hypotheses. Bell-inclusive existence is conditional on H-Bell; its uniqueness is open. |
| [`Structure`](papers/Structure.md) | Observation/gauge hierarchies, universality classes of embedded observers, and comparison with other unification programmes. |
| [`Methodology`](papers/Methodology.md) | **Developmental draft** on the framework's foundations, methodology, and axiom structure. |
| [`Juno`](papers/Juno.md) | Leading solar-mixing calculation on the stated flavor branch and its empirical tests. |

## A focused empirical example: JUNO

On the stated flavor branch, `Juno` obtains the leading solar value

$$
\sin^2\theta_{12}=\frac13-\frac{1}{4\pi^2}\approx0.308003.
$$

The calculation followed JUNO's first measurement, so the agreement is a **retrodiction**. More precise data can test this fixed numerical value. Testing the underlying flavor model also requires an independently justified range for higher-order corrections. The [Juno paper](papers/Juno.md) gives the numerical comparison and the assumptions of the flavor models.

## Verification

The verification suite is the authoritative place for machine-checked status. It has three main layers:

- [`verification/lean/`](verification/lean/) — dependency-free Lean 4 kernels plus concrete numerical probes;
- [`verification/lean-mathlib/`](verification/lean-mathlib/) — the Mathlib-based `OIBridge` theorem programme;
- [`verification/coverage/`](verification/coverage/) — the manuscript-to-certificate coverage ledger.

Two bodies of formal work are kept apart. **Manuscript verification** covers statements in the papers: the certificates are in the layers above or in a research record that the paper or the ledger cites. **Supplementary formal research** is the set of 17 records of December 2026 with standalone Lean proofs on preparation, measurement, disturbance, access and composition. No paper cites them, their theorems hold under operational hypotheses that OI does not derive, and they change no manuscript status; see [the index](verification/README.md#supplementary-conditional-proofs-december-2026).

CI checks the proof layers, probes, coverage and governed receipts. Exact theorem counts and current obligations change as the programme advances, so this README intentionally does **not** hard-code those counts.

The verification architecture and flagship formal results are described in `verification/README.md`, and planning and priorities are kept in GitHub Issues, under the rules of `AGENTS.md` §A.45; both are linked under *Start here*. `verification/ROADMAP.md` is the obligation queue as it stood at `9613b21c`, kept as a historical record. To run the zero-import checks, see [`verification/lean/VERIFYING.md`](verification/lean/VERIFYING.md); the narrower zero-import formalization roadmap is [`verification/lean/ROADMAP.md`](verification/lean/ROADMAP.md).

## Repository map

```text
incompleteness/
├── papers/           Research papers and lattice-computation source
├── book/             Book-length exposition
├── verification/     Lean proofs, Mathlib bridge, probes, coverage and receipts
├── tools/            Build, audit and release-gate tooling
└── README.md
```

### Other materials in `papers/`

- [`papers/Introduction.md`](papers/Introduction.md) — short introduction for newcomers, written for readers without a background in quantum theory: the finite-horizon correspondence among stochastic laws, reversible realizations and fixed-basis quantum records; why any memory in the records must sit in the hidden state; recurrence and forecasts that cannot be chained; what the correspondence does not establish about quantum mechanics; and scoped applications to vacuum energy and black-hole information. Its proofs and their verification are in the formal papers it cites.
- [`papers/oi_lattice_code/`](papers/oi_lattice_code/) — lattice Monte Carlo and related numerical source.

The core papers are tabulated above; the conjectural-extension papers are listed under *3. Conjectural extensions*.

## Current research frontier

The verification programme changes faster than this README should. Planning and priorities —
which obligations are tracked and in what order — are kept in GitHub Issues, under the rules of
`AGENTS.md` §A.45. The status of a result is what its proof, Lean module, manuscript statement
and verification record establish; the coverage ledger and the Lean-to-manuscript census keep the
manuscripts aligned with the kernel.

The backlog tracks, among other areas, operational/composite refinements; the **K1–K3 / K∞ / Kₙ
pre-quantum kinematics programme**; physical-carrier identification; Standard-Model bridge
conditions; Bell-compatible completion; gravity/running obligations; and continuum emergence.
`verification/ROADMAP.md` records the queue as it stood at `9613b21c` and is not maintained.

A finite-grid theorem constrains the powers used in probability readout under stated encoding, linearity, normalization and mixing hypotheses. A paper criterion describes which operations can share an accessible state description over two consecutive uses on a specified domain. Under the K2 hypotheses, two specified finite-order operations select the quantum pair cone as the closure of the candidate. Under shared-table and calibration hypotheses, a separate theorem bounds the distance of complete Bell records from one quantum model. Native preparations, interventions and measurements remain open. [Born exponent](papers/Main.md) · [Two-use criterion](verification/programmes/oi-qm/reconstruction/native-two-use-868-20261208/RESULT.md#conditional-paper-criterion) · [Composite selection](verification/programmes/oi-qm/reconstruction/two-operation-k2-868-20261209/RESULT.md) · [Bell-set soundness](verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/RESULT.md)

## Book

**The Incompleteness of Observation: A Unified Framework from Quantum Mechanics to Computational Biology** develops the framework across 20 chapters with expanded exposition, appendices, glossary and bibliography.

The reader's guide is `book/README.md` (linked under *Start here*); the compiled manuscript is [`book/The-Incompleteness-of-Observation-FULL.pdf`](book/The-Incompleteness-of-Observation-FULL.pdf).

## Citation and archive

The repository is archived on Zenodo under concept DOI **10.5281/zenodo.19060318**, which resolves to the latest version. For a claim tied to a particular release, cite that release's version DOI. The release archive contains every research record that the papers or the book cite, and the seventeen [supplementary records](verification/README.md#supplementary-conditional-proofs-december-2026) of December 2026. The other records under `verification/programmes/` and `verification/audits/` are kept in this repository.

> Maybaum, A. (2026). *The Observational Incompleteness Framework*. Zenodo. https://doi.org/10.5281/zenodo.19060318

## Licensing

This repository contains both code and authored research material:

| Scope | License |
| --- | --- |
| Source code — including `papers/oi_lattice_code/`, `verification/`, `tools/`, and other program source | **MIT**, per [`LICENSE`](LICENSE) |
| Manuscripts — the papers and book | **CC-BY-4.0** |

`LICENSE` is intentionally the repository's machine-detected MIT license file; the manuscript licence applies by scope to the authored research works.

## AI assistance

**Current practice.** This is the repository's single AI-assistance disclosure; the papers and the book point here.

**AI assistance.** The author has used Claude (Anthropic) and Codex (OpenAI) as AI assistants for drafting and editing, critique and refinement of arguments, and literature exploration. AI-generated material is not independently established evidence or mathematical proof; scientific claims must be assessed against their derivations, formal checks, and cited sources. The author is responsible for the framework's content, citations, and any remaining errors.

The same assistants are also used for code, Lean formalization and verification records.

## Contact

Alex Maybaum — Independent Researcher  
[LinkedIn](https://www.linkedin.com/in/amaybaum)
