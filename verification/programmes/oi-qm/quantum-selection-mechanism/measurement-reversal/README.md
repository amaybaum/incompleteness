# Measurement reversal

WP-2 under #2131 · guiding draft #2132 · #1973 M2 and M4 · QS-COPY-20261230-05

**Conditional evidence for owner assessment.** See [non-author examination, corrections and limits](REVIEW.md). No change of premise or release claim. The [preceding two-output work](../both-outputs/README.md) at `1966c5e1aa9aa6427ad8997e938ec346d6288d76` is conditional. Its polar recovery test concerns one distinction. Here the challenge is to restore the process and keep an actual record.

## Which reversal?

* Rewind the entire physical world, including the observer's blank memory, timing cues, references and stray records. A decoder supplied the same physical data gains no new predictive power. A pre-existing copy or an externally advanced clock changes the specification.
* Rewind the measured system, pointer and work registers while allowing a separate archive to change. An [autonomous local example](WORLD.md) does this. A pulse carries the bit, the mechanism records it and a reverse trip removes the temporary physical traces. The archive can drive a later action. This is a programmed world with supplied hardware and initial conditions.
* Restore statistics while keeping a result. Specify the subsequent operations, the state of independent references and whether the answer can affect conditional predictions. A [test using finite tables](SECTORS.md) identifies exactly when a copy and a fresh response can coexist under the specified mixture protections. Mere equality of subsequent single averages is weaker.
* Reverse an interaction with a freely manipulable coherent input. The [quantum calculation](QUANTUM.md) gives a conditional benchmark, including successful selected trials. A genuinely random result can persist when its distribution carries no information about the recovered input. Replacing a result by a new draw with the same histogram fails an agreement test against a protected witness.

## Physical tests

| Experiment | Conditional consequence |
|---|---|
| [Test the copy and a later sign together](PATHS.md) | With record contrast g, exact path concealment forces at least $(1-\sqrt{1-g^2})/2$ worst-case probability error for perpendicular return. A noiseless return of all the tested averages instead leaks at least $\sqrt{1+g^2}-1$ in path TV. These are alternative tests. |
| [Check for residual predictive information](CAUSAL.md) | For a 75% meter, exact X return and just one protected equality, a later detector on the Z mixture must still match a saved fair result at least 75% of the time. A complete reset of all predictors of that result fails. |
| [Keep a block of n results](CAUSAL.md) | With independent errors on a uniform X word, exact X return and protected joint law, any full classical cut between the archive and late answers needs at least $2^n$ states for positive contrast. This is n bits of capacity. The source can already carry that capacity. |
| [Hold through consecutive resets](WORLD.md) | With a fixed decoder, one common blank and exact return elsewhere, a finite doubly stochastic world needs at least K+1 archive states to keep one initially nondefault bit through K consecutive checkpoints. The bound is attainable. |
| [Try again on selected trials](QUANTUM.md) | For a symmetric binary measurement with contrast 1/2 on complementary sectors, control over the branch and an adequate success flag allow exact recovery on half the trials. Among successes the actual label is independent of the unknown input. |

The underlying restrictions are different. A hidden classical table can defeat an inference based on averaged returns. A closed causal cut need not carry a new physical channel. A finite balanced dynamics assumption limits storage time. The geometry of preparations and joint observational equivalence constrain which tables are possible. A quantum instrument already imports stronger structure. None of these alone is an OI derivation.

## Additional tests after comparison

1. [Remove a physical connection](LINK.md). A local pointer first acquires a genuinely noisy result. It is then copied to a separate register. At a cut where the pointer still holds the result, a closed reset by permutations or their mixtures cannot restore the entire lab more often than it can predict the result from the initial conditions and available return signals. With a 1/4 chance of a fresh flip this gives **75%**. Allow the archive to control the reset, preload the seed, or use an irreversible overwrite and the constructed lab returns **100%** of the time, except for the separate archive. It can display that actual record in the next cycle.
2. [Select successes and test them](SELECT.md). In the protected path model an exact recovery retaining the label has probability at most the sum of the minimum probabilities of each recorded label over preparations. This bound needs only two nonparallel perfect late polar tests with full path protection. It is attained with an engineered ball filter and a genuinely later recovery decision. No quantum instrument assumption enters. For the symmetric binary 75% meter the ceiling is **50%**. Keeping a further noise bit with no marginal information can reduce the ceiling to **zero**. Repeating failed attempts on the same input cannot defeat the result if the earlier record survives and the entire procedure remains protected.

An exact return of the full lab microstate in the first example need not supply a fresh independent statistical preparation. Conversely, the second test returns an operational signal and places no requirement on the microscopic controller. Both questions matter to an embedded observer.

**Use a small menu.** [Finite test and construction](FINITE.md). A refinement from the review gives an exact tradeoff for three finite comparison designs. One uses eight inputs, a fixed late command and five comparisons. At 75% symmetric calibration, perfect acceptance and correct late signs at both perpendicular poles force at least 5/396 joint variation in one comparison.

## What remains open

The priority under #1973 M2 and M4 is to find or defeat a physical reason that different preparation routes stay indistinguishable even after comparing every constructible record. Include returning signals, the observer's timing, waste and renewal. Then test the return with a reference outside the apparatus and a command selected after the success flag. Exact lab return, statistical renewal and complete operational restoration have different requirements. A local example or a match to the quantum curve does not select the correct hypothesis.

## Local checks

See [first evidence and scope](EVIDENCE.md). Run from this directory with Python 3.11+ and Lean 4.33.0. No project changes, numerical libraries or network are needed.

```sh
set -eu
for f in paths world quantum capacity link choose witness; do python3 -IB "$f.py"; done
for f in Cut ReturnCheck Archive Select; do lean -j1 "$f.lean"; done
```

`Cut.lean` proves the exact rational factorization bound for the recursively defined noisy binary word channel at every finite length. It constructs a decoder for the linear algebra proof, not a physical decoder. Interpreting a cut as a factorization and extending the paper proof to real probabilities are separate. `ReturnCheck.lean` proves the rational coordinate criterion after the signed test reduction, the one-event error inequality and a last volume-bound rearrangement. No quantum-channel optimization, Markov lifetime argument, continuous geometry or physical accessibility is certified by these modules. The original four Python files check particular constructions, finite instances and numerical controls. The analytical claims are paper arguments.

## Verification of the addition

`witness.py` reconstructs nine rational vertices of the finite comparison problem and checks every event against the reference in each case. `link.py` replays all four reset variants, including a delayed display, and a small two-message problem. `choose.py` checks rational filter identities, finite coefficients and a numerical comparison with integer allocations. The latter uses tolerance $10^{-12}$ and is a control, not the proof of the continuous optimum.

`Archive.lean` verifies the rational target-column inequality and a recurrence for the finite retention argument. In that recurrence let entry be the first step into the good states and T the submatrix inside them. Cumulative good-path mass for horizons 1 through k+1 is entry plus the previous cumulative mass propagated through T. The column inequality gives at most one unit per good state. The interpretation of the recurrence and the physical partition are paper steps. `Select.lean` verifies the finite two-triangle inequality from the displayed primitive inequalities, a numerical consequence, the finite common-mass sum after constancy, and the mass and longitudinal composition identities after clearing the determinant. These checks do not prove the continuous optimization, geometric inputs or physical implementation.
