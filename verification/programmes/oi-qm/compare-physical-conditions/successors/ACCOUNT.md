# A shorter test, a classical imitation and a limit on exact recording

Successor research for #2177 · Goal #1973 M1–M5 · 2 January 2027

**Decision.** The algebraic test can be shortened. The same microscopic rule can imitate the ideal numbers while the relevant state space remains entirely classical. The key question is therefore which preparations, questions and interventions define the cell, including everything the observer could do later. There is now a concrete conditional reason to doubt the literal availability of a continuum of exact questions in finite experiments.

| Line | Main result | What remains unresolved |
|---|---|---|
| [I · Formal equivalence](I/REPORT.md) | One matrix suffices. The original two-table test, the shorter test and R4 with R5 are equivalent in the exact model. | Lean proves the theorem for an explicit interface. The translation from Main's native World to that interface is analytical. |
| [II · Imperfect records](II/REPORT.md) | Distinguishing the two directions of error gives a sharp common-mixture test for a calibrated projection. In the worked family the exact distance is γ/18. | This is neither an error estimate on the whole reconstructed theory nor a proof of approximate physical R3. |
| [III · Recorder](III/REPORT.md) | A prepared nine-site square on the rounded lattice records one bit in 12 ticks and returns in 24 for every q ≥ 3 and interior constant background. | The return removes the copy. Retention, loading, independent timing, manufacture and repair are additional obligations. |
| [IV · Coexistence](IV/REPORT.md) | On the same q = 2 rounded dynamics a three-bit port passes the raw tables and a one-bit port cannot, even under unrestricted preparation-independent processing. | Both examples are classical. The separation is lost under free regrouping. Quantum-compatible and incompatible closed sectors have not been exhibited. |

## What to measure

Use the same four preparations on separate trials. Form three rows by subtracting the response on the first preparation from each of the other three.

1. Read the designated input question P directly.
2. Read a second question L directly.
3. Perform the fixed recording interaction and measure one joint yes probability j on the outputs.

Some such square table is invertible exactly when R4 and R5 hold together, under the exact framework and R1–R3. There are three scalar response rows. Measuring the third can require two local devices and a joint comparison. Universal hypotheses, input identity and the recording calibration are outside the table.

In the earlier supplied qubit example take probes center, +Z, +Y, +X. Take P=Z+, L=Y+ and j the X+,X+ joint probability after copying the Z basis. The matrix is diagonal with entries 1/2, 1/2 and 1/4. Its determinant is 1/16. In general, a product mixture fitting a perfect record must predict a line in p. Departing from the line implies a strong link. Only then invoke the earlier ball and dimension alternatives. A three-dimensional ball supplies perpendicular questions. Conversely a joint response off the line must change along at least one transverse axis. Drop that direct question and retain the other. [Projection.lean](I/Projection.lean) states the precise coordinate assumptions.

## A stronger classical control using the same logical question

IV reproduces both original tables with different direct and output effects. [Matched.lean](Matched.lean) closes that particular loophole. In the binary lattice encode two logical three-bit registers on disjoint coordinates. Call their contents (z,x,r) and (u,v,w). The source stores r redundantly with its complement. At the two-tick boundaries use IV's four lanes y = 0,3,6,9. Their controls, markers and targets are respectively

    (z, 1−r, r, 0),    (1, 1, 1, 0),    (u, x, v, w).

Unused entries are zero. IV's whole-field update gives the exact logical map

    (z,x,r), (u,v,w)  ↦  (z, x XOR (1−r), r), (u XOR z, v XOR r, w).

The same logical first- and second-bit readings are used on the two registers and before and after recording. Encodings and physical positions differ. With the pure zero word as blank, the first bits agree. The second bits are [x = r] and r. Thus their joint yes event is identical pointwise to IV's, and both mixed record–second-bit probabilities still equal p/2 on the four specified laws. Use the direct parity z XOR x as L. With the uniform law, then laws conditioned on z, parity and x being one, the shorter matrix is again diag(1/2,1/2,1/4). The full direct and joint tables of the earlier test also match after aligning column order. The two-tick map is a permutation on all 64 pairs and involutive. Preparation of the code and readout are supplied.

This example does not contradict I. There are four definite words answering yes to P. No unique endpoint forces a common interpolation in p. A single additional **input** comparison already distinguishes the illustrated controls. In the classical case the preparation conditioned on parity one is a half mixture of words with (z,x)=(0,1) and (1,0), with r fair. The two components have opposite definite P answers and both have definite parity. On the unit ball an affine question Y+ with unique yes state cannot admit this decomposition. Testing the components requires their separate physical availability. This is a check on the preparation model, not a general discriminator against every classical model.

## Why timing matters to exact R3

III and IV found related obstructions independently. A finite-time binary read at a fixed finite location sees a finite input patch on a finite-speed lattice. Even with arbitrary real randomness, whether the rejection probability is zero depends only on which patch patterns have positive probability of causing rejection. There are countably many choices of a finite patch and such a subset on a countable finite-alphabet lattice. The state-to-source-law assignment may be nonlinear, but the law for a preparation must be shared across settings. Conditional responses must be independent of the preparation label given the patch.

For an exact R3 recorder with its ready input the first and pointer answers agree on all inputs, by the midpoint argument. The pointer's negative probability thus vanishes at exactly one sharp input. Suppose rejection, whenever of positive probability, has some finite partial event of positive probability, such as rejection by tick n. Assume each such event is an affine nonnegative response on the common operational body, with a finite patch as above. Almost-sure stopping suffices with these access assumptions. At the sharp input every partial rejection has probability zero. Pick one positive at the opposite. It cannot vanish at a second sharp input, since their midpoint is interior by R1 and a nonnegative affine function zero there vanishes everywhere. A different finite support code is therefore needed for each of uncountably many sharp directions. This is impossible.

[FiniteEvents.lean](FiniteEvents.lean) combines I's mismatch theorem with IV's encoding and diagonal argument. It selects an active finite stage for each question. Its interior equation follows by expressing a midpoint of distinct sharp states as a mixture giving positive weight to the opposite and applying the affine event. Choosing an injectively indexed arc and identifying the actual laboratory's partial events remain analytical requirements. This result permits unbounded times across settings and does not require a uniform finite deadline. It makes no claim for inaccessible or nonaffine timing refinements, purely limiting verdicts, nonlocal tests without finite footprints or preparation information hidden in the apparatus. No positive universal error floor follows.

## What survives noise

For a calibrated record with joint outcome probabilities a,b,c,d in order 00,01,10,11, let T be the matrix of signed transverse correlation moments. For product mixtures, II bounds the sum of its singular values by four times the smaller of √(ad) and √(bc). This is necessary and sufficient for those projected data when both calibrated local response balls are filled at each record probability. It is unsafe to assume ball calibration on an unknown OI system. The full outcome probabilities matter because a separable channel can copy both raw rank tables of an imperfect channel. In the illustrated family the contact signal also shrinks with γ. No claim of an arbitrarily close imitation of the fixed ideal determinant by this noisy construction follows.

## Reproduction and independence

The separate first accounts are indexed by [FIRST.sha256](FIRST.sha256). The coordinating author, previously responsible for the comparison synthesis, took I and the combined controls. Three fresh authors took II–IV. No use of Claude's work or #2176. All results concern conditional mathematics or prepared computational controls. No experiment in a laboratory, change to OI premises or general scientific acceptance follows.

In this directory use Lean 4.33.0 on PATH and Python 3.11 or later. Run the commands below. The standalone replay uses a temporary build directory, checks all declared theorem dependencies including private helpers, and uses the two earlier files identified in the research manifest. It requires no external Python packages. The repository CI has separate responsibilities.

```sh
sha256sum -c research.sha256
python3 replay.py --lean lean
```
