# Measurement reversal

WP-2 under #2131 · guiding draft #2132 · #1973 M2 and M4 · QS-COPY-20261230-05

**Research checkpoint for non-author examination.** No change of premise or release claim. The [preceding two-output work](../both-outputs/README.md) at `1966c5e1aa9aa6427ad8997e938ec346d6288d76` is conditional. Its polar recovery test concerns one distinction. Here the challenge is to restore the process and keep an actual record.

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

## Local checks

See [first evidence and scope](EVIDENCE.md). Run from this directory with Python 3.11+ and Lean 4.33.0. No project changes, numerical libraries or network are needed.

```sh
set -eu
for f in paths world quantum capacity; do python3 -IB "$f.py"; done
for f in Cut ReturnCheck; do lean -j1 "$f.lean"; done
```

`Cut.lean` proves the exact rational factorization bound for the recursively defined noisy binary word channel at every finite length. It constructs a decoder for the linear algebra proof, not a physical decoder. Interpreting a cut as a factorization and extending the paper proof to real probabilities are separate. `ReturnCheck.lean` proves the rational coordinate criterion after the signed test reduction, the one-event error inequality and a last volume-bound rearrangement. No quantum-channel optimization, Markov lifetime argument, continuous geometry or physical accessibility is certified by these modules. The four Python files check particular constructions, finite instances and numerical controls. The analytical claims are paper arguments.
