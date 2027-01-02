# Which conditions have a physical explanation?

[Issue #2177](https://github.com/amaybaum/incompleteness/issues/2177) · [Guiding draft #2178](https://github.com/amaybaum/incompleteness/pull/2178) · Goal #1973 M1–M5 · Provisional research for owner assessment

**The central physical problem remains open.** The comparison identifies specific assumptions doing the work in other frameworks. We found no route from the OI microscopic update and available matter alone to the whole family of required instruments. A practical test emerged from combining the geometry and composition investigations.

## A test with four preparations

Suppose a cell has the state space, readings and composition rules specified in Main §3.2. Assume also that every boundary state has its designated exact question with a common center for opposites (R1), a sharp marginal forces a product state (R2), and every such question admits a reversible recording contact preserving its value on all pair states, with the required extensions (R3).

Prepare four inputs. Compare each of the last three with the first. On some trials read three questions directly, including the question to be recorded. On others, record that question and check one extra joint outcome on the two outputs. Keep the experiment fixed across preparations.

- Do the three direct readings vary in three independent directions?
- Is it impossible to fit the four joint yes probabilities by one straight line as a function of the recorded question's input probability?

**Both answers can be yes exactly when R4 and R5 hold together**, under those assumptions and with a suitable choice of preparations, contact and readings. The first answer tests dimension. The second implies that some sharp input must have a joint table no product mixture matches. All four actual probes can be mixed. For each input the record statistics fix the weights of the only two possible definite-answer products. Those weights must work for every joint entry at that input. No assumption that local readings identify every joint state is necessary.

A positive test certifies two mathematical hypotheses conditionally. Failure on a selected apparatus leaves other choices open. Four counts the different probe inputs and excludes calibration, the ready cell and repeated trials. The same four labels must specify the same preparations across settings. A noisy experiment cannot establish exact universal recording from these tables alone.

[Derivation and controls](ASSESSMENT.md) · [Corrections that govern all reports](review/RESPONSE.md) · [Synthesis review](review/S.md) · [Recheck](review/recheck-S.md)

## The four investigations

| Line | What supplied a restriction in the comparison | What survives transfer |
|---|---|---|
| [A · Embedded observation](A/REPORT.md) | Knowledge balance, permitted ready states and symplectic structure, or a conditional equilibrium law, depending on the model | One unknown orientation reused across specimens can reveal agreement while hiding every individual sign. Preserving every target possibility under arbitrary refinements imposes an exact constancy test. Its necessity depends on the refinements being allowed. |
| [B · Reconstruction](B/REPORT.md) | Assumptions on questions, dynamics, separation of joint states and composition | Separating pure joint states from alternatives by product tests across cell cuts suffices for R2 given the stated setting and R1. This is additional input. Real quantum cells show why separation after interventions differs from immediate local tomography. |
| [C · Apparatus](C/REPORT.md) | A specified conserved charge or a supplied coherent clock and interaction | If every effective recording process respects a symmetry moving the chosen axis, exact recording with universal preservation is impossible. With perpendicular ball axes the largest specified component error is at least (1−1/√2)/3, about 9.76%. A separate finite-controller exclusion needs the strengthened product and conditioning assumptions. |
| [D · Composition](D/REPORT.md) | Purification, permitted reversible interactions and constraints on correlations are distinct inputs | A perfect record fixes one candidate mixture. A single extra joint probability can rule it out. The corresponding noisy inequality is one-sided. A white-noise example at visibility 2/5 passes all the separate score tests while failing a common three-direction test. |

A lab restriction alone cannot contradict R3, which counts all mathematically qualifying maps. C's strengthened argument does not settle what happens without its extra assumptions. D excludes mixtures of allowed cell states in its test. The two-axis example admits a Bell-local description. No Bell violation follows.

## Dependency graph

The two solid paths into R4 and R5 give the forward proof. The reverse proof chooses an affine basis of the resulting three-dimensional ball. A and C test the physical interpretation of the inputs to this graph.

```mermaid
flowchart TD
  U["Main setting and R1–R3"] --> M["One candidate mixture"]
  M --> S["R4 strong link"]
  J["Contact table rank 2"] --> S
  U --> G["Ball of dimension 2 or 3"]
  S --> G
  G --> T["Three-dimensional ball"]
  I["Single-cell table rank 3"] --> T
  T --> B["R5 balanced triple"]
  B --> Q["Main state and reading theorem"]
  S --> Q
  U --> Q
  R["R6 continuation separation"] --> Q
```

R6 is the route shown. Main gives an alternative. The graph assumes all tests use the same cell model and the prescribed contact. The theorem gives states and probabilities for cell-by-cell readings. The physical availability of operations and an independent microscopic origin for probabilities remain open.

**Next physical decision.** Require a candidate cell to pass a joint history test before interpreting the tables. Include retained timing information, switching to different blanks, a second use of the same reference and the resources needed to replace it. Establish which procedures are realizable and check the universal premises separately. No new investigation is initiated here.

## Evidence and limits

Four first accounts were recorded before synthesis. Three parallel leads started separately and the coordinating author took D with prior owner-discussion exposure. No access to Claude's investigation or #2176 was used. The breadth pass compared published principles. Depth work tried to break each implication by varying readiness, available comparisons, symmetry or common preparation. The Lean pass formalized selected implications and bounds. Evidence for the pinned baseline is in papers/Main.md §3.2 and verification/lean-mathlib/OIBridge, especially CellsTwo.lean, CellsDim.lean and CellsRound.lean, at 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc.

[Review A](review/A.md) · [Review B](review/B.md) · [Review C](review/C.md) · [Review D](review/D.md) · [Controller recheck](review/recheck-C.md)

Five nonauthor AI critiques and two targeted rechecks on local content identified by SHA-256 were followed by [independent checks on the published commit](review/PUSHED.md). The author and synthesis files preserve the reviewed snapshots. Read the corrections first. Review is distinct from scientific acceptance. No priority claim or change to assumptions.

Run from this directory with Python 3.11 or later, NumPy (tested with 2.3.5) and Lean 4.33.0 on PATH.

```sh
sha256sum -c evidence.sha256
python3 replay.py --lean lean
```

Expected results include 29 named theorems across six standalone Std files, with no dependencies beyond the usual propext, Classical.choice and Quot.sound. The A enumerations give (6,2,2) and (10,2,2). The rebit and disk controls pass. All 4,140 C cases pass with minimum slack about 0.012254935221. Five D visibilities and the six-product mixture pass. The ideal ranks are three and two, the contact determinant is 1/8, and simultaneous rank loss is possible at an entry error of 1/6 in the difference tables. The general 4δ perturbation estimate concerns only a 2 by 2 determinant.

The 29 declarations include helper lemmas. Lean checks the support equivalences and injection, dominance, scalar error bounds, product-mixture arithmetic and determinant bounds. The full two-rank equivalence, controller argument, source interpretations and mappings to Main are analytical. Existing project dependencies were inspected without rebuilding the full baseline locally. Numerical cases are controls. No physical experiment in OI was performed.
