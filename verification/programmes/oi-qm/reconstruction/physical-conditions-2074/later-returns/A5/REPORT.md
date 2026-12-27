# A5. Report
"Further number" = pair number not found from joint local readings but able to influence them after some laws.

**What C says.** All states of cell 1 conditioned on a reading of cell 2 are locally determined. It is silent about numbers that show only when both cells meet again. It agrees with k=1 (Y=y⊗y gives nothing after a single reading) but doesn't bound k.

## Results
**X1 (COUNTEREXAMPLE; proved, C in Lean for any number of cells). C does not force exactly one further number.** Label world: qubits read only in the (x,p) disc, each with a private random bit z read by nothing; contact exp(-itY1Y2/2), Y=sigma_y z. The law is non-local and reversible, also with bystanders; k=4; C holds after every history. Local statistics equal those of random joint half-turns, so no Bell violation, not even with spare cells and records (unlike the unlabelled k=4 case K2 used). My conjecture W6 in A4 is refuted in general.
**X2, UNEXPECTED (UNIQUENESS; proved on paper, brackets computed exactly).** Replace C by C*: a further number doesn't change when one cell alone is turned. Disc cells + separate reversible turns + C* + one non-local reversible law, with composition => exactly one further number, and the pair is the real two-qubit pair. The count is now a conclusion.
**X3, UNEXPECTED (NECESSITY; proved on paper).** Ball cells (all turns SO(3)) + C* => no further number at all: local tomography is a conclusion. With a non-local reversible law the pair is then the complex two-qubit pair, by the theorem of Masanes, Mueller, Perez-Garcia, Augusiak (from memory; not reproved).
**X4 (paper + the same literature theorem).** For balls of any dimension d>=2 with all turns: C* and a non-local reversible law leave only d=2 (real, k=1) and d=3 (complex, k=0).

## Shortest premise lists
1. Alternative sharp readings of a cell are connected by continuous reversible turns of that cell alone; cells can be prepared and read independently.
2. What joint local readings don't show is untouched by turning one cell (C*).
3. One reversible non-local pair law; laws compose.
Real pair: with two numbers per cell. Complex pair: with three. No premise about the number of pair quantities is left; the number per cell remains as the only choice.

## Attack
- C* is stronger than C and does the work. Reading: "every number that reacts to turning one cell can be found by local readings". It is a weak form of local tomography, natural but not derived; insiders can test it.
- The label world shows that C* can fail for a sensible, even quantum, world: hidden labels are what C* excludes.
- Premise 1 contains the disc or ball and "all turns SO(d)". For d=3 waiting supplies only turns about one axis; A4's argument doesn't give the rest.
- X3 and X4 use a literature theorem with its own premises (continuity, local tomography, all product readings).
- The result concerns pairs. A4's three-cell step has its extra locality premise. Nothing here explains why composition and reversibility hold for insiders.
- Whether C plus "some law yields local statistics that aren't a mixture of products" forces k=1 is open.
- Lean covers C in the label world and one inequality only. X2 and X3 are unchecked by others.
- Literature: X2, X3: don't know; related to Hardy-Wootters (limited holism) and de la Torre, Masanes, Short, Mueller (local structure).

## Next step
Find a reason for three numbers rather than two: X4 leaves exactly these two worlds, so one physical fact separates observed quantum theory from its real version.

Files: BFS.md, PROOFS.md, a5.py, A5.lean.
