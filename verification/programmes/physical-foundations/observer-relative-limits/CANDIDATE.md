# Claims submitted for independent opposition

Research only. [Protocol](PROTOCOL.md) and [sealed first returns](exploration/README.md). Treat this document as the author's proposed scope. Subsequent adjudication and the final assessment take precedence.

## Central decision

There is no deduction from failure of universal inference to a nonzero loss on a prescribed ordinary pair. Even the existence in every world of *some* such pair fails for the compatible terminal tasks defined in C. Arbitrary timed control tests are a different, larger class. Independent late inputs and irreversible earlier decisions can introduce a gap even with completely classical information. There is no assertion that no world has any tradeoff, that the examples exhaust all tasks, or that quantum mechanics follows.

The two questions for a positive claim are whether a bound holds against **every** available apparatus for the same experiment, and what physical premise actually makes that true. A=1 or B=1 separately must be tested. A sum gap for prediction and preservation need not be the same as a cost for answering two late requests.

## Claims to attack

1. [Records](depth/writer/RECORDS.md). In a specified common-record architecture, absence of gaps for finite fact pairs is equivalent to jointly approximating every finite list of individually readable bits. With separability one sequence suffices pointwise. A fixed average conflict can be approximated by finite lists with suitable routing. Does any step need a stronger physical assumption?
2. [1A](depth/A/DEPTH.md). With at most k messages under the stated independence, failure of every ideal code forces a short menu. For independent calibration, R^k ≤ D ≤ k(k+1)R. Distinguish averaged from forced settings and check the [noisy-address example](exploration/A/FIRST.md) outside the common-record hypothesis.
3. [1C](depth/C/DEPTH.md). Finite accessible registers in a copyable recurrent world allow every compatible terminal pair to arbitrary accuracy under the stated observation and audit conditions. Check the event criterion, causal value, support formula and arbitrary-K optimum for the tape. Test whether more equipment, postselection, hidden data or a time cap change any assertion.
4. [1B](depth/B/DEPTH.md). A moving writing task has sum gap 1/2 under specified causal separation even without a common cutoff. Changing the propagation rate can remove it. Check geometry, absence and verification, the leakage formula, physical construction and equality. The four-setting arithmetic is the standard classical CHSH game. No new nonlocal mechanism is claimed.
5. [Measurement and preservation](depth/writer/PROBES.md). Check the sharp symmetric tradeoff over adaptive contact trees, asymmetric bound, repeatable-menu converse, two versus three thresholds, the residual bit and the sharp order of probe cost. Seek any alternative acquisition, renewal or reversal violating the bound under the actual hypotheses. The fuse and access architecture are additional laws. No measurement-preservation law is asserted for all embedded observers.

## Checking

Use Python 3 standard library and standalone Lean 4.33.0. From this directory run

~~~sh
(cd exploration && sha256sum -c SEALED.sha256)
python3 -I -B reproduce.py --lean /path/to/lean > reproduced.json
cmp CHECKS.json reproduced.json
~~~

Put fresh output outside a read-only copy. For partial checks add '--only lean' or '--only python' and compare the corresponding entries. Every Python control has adjacent exact output. The replayer records the printed declarations and dependencies. No large project build is required. The Lean checks address specific mathematical claims. Probability laws, physical closure, implementation, the infinite limits and the full class of OI observers require separate arguments. Ordinary repository CI is independent of this replay.

The earlier checks used the same selected toolchain. Engineering trials during drafting included invalid class names, substitutions and failed simplifications. The retained proofs replace those trials. An alternative rational summation reproduced the staged detector numbers exactly but did not reduce the run cost and was dropped. No adverse scientific control was dropped.
