# Rounded rule: records, waves, signals, devices and returning information

Support for the statements on the rounded rule in `papers/SM.md`, §4.2:
`x(t+1) = floor((sum of the six neighbours of x(t) + 1) / 3) - x(t-1)`, modulo `q` where stated.

| Statement | Paper proof | Kernel (`verification/lean-mathlib/OIBridge/`) | Program here |
|---|---|---|---|
| No exact record of a finite region | yes | `LocalRecord.lean` | constant cubes that outlast the bound |
| Return of erased information, (a) `q = 6` | yes, with an exact count | – | `check.py`, exact count over 19 sites |
| (b) `q = 2`, cube of side 2 | equalities | – | `cube.py`, exact count; `check.py`, sampling |
| (c) `q = 2`, half-space | probability 1/32 | `ErasedReturn.lean` | – |
| Mean wave law | yes | `MeanWave.lean` (`mean_wave`), finite lattices | sampling |
| Added signals in the uniform state | yes | `MeanWave.lean` (`pad`) | – |
| Two transverse signals, one-column signal | yes | `ExactSignals.lean` | first part, exact |
| One observation cycle, `q = 8` | reduction | `ObservationCycle.lean`, including the evaluation | full rule on a 4 x 4 x N torus |
| Repetition of the cycle | yes | – | five rounds |
| Striped background, `q = 2`: an isolated error leaves, a pattern of bits runs | yes | – | exact on a finite block, with an error beside a signal as control |

Computation only: a wave in thin noise and its loss at `q = 48`; the growth of small errors in the flat background; the
effect of one wrong value on the observation cycle.

    python3 check.py    # about 60 s, needs numpy; ends "all as expected"
    python3 cube.py     # about 2 s

Each check has a control that must fail. The device, its background and its signals are prepared exactly; apart from the striped background, none of the exact
statements concerns errors in the initial data. The devices were found by the investigations recorded on the branch `research/cosmic-rotation`
(draft pull request 2128); the programs here were written separately.
