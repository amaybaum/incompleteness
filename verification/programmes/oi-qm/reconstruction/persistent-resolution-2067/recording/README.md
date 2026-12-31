# Where can a recorded distinction return?

**WP-2 research draft. WIP / UNVERIFIED.** This is a separate non-blind continuation under #2067 on draft #2076. The [owner record](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8143285932) limits the work to this stream. Codex is the sole writer. No change to the comparison exercise, manuscripts or adopted premises. The reporting coordinator is exposed. Screened attempts within this round are not blind replications.

**Goal link.** For #1973 M1, M4 and M5 under #1838 and #2067, determine where a hidden distinction can physically reside after recording, which observations can recover it, and which claims require extra assumptions.

## Read first

[Consolidated assessment](ASSESSMENT.md) · [Independent checks and corrections](REVIEW.md)

[The returning bit](LOOP.md) is a three-tick experiment. Both recording sites lose an earlier bit and display a new common answer. At the next tick the earlier bit is readable on either site. It can be redirected by changing two exterior cells. All of this occurs classically. [A shorter control](RETURN.md) starts the hidden bit outside the pair and gives a finite preparation on a random background.

| Question | Argument |
|---|---|
| When does one recovered difference certify entanglement? | [Exact mixtures and calibrated events](EXACT.md) |
| How strong can recovery be with imperfect agreement? | [Sharp bounds for specified tests and channels](BOUNDS.md) |
| Can local correlations, a joint gate and an enlarged receiver differ? | [Classical and quantum controls](CONTROLS.md) |
| Can the receiver's formation history change persistent resolution? | [Past digits, a commanded bit and interruption](FORMATION.md) |

**Evidence boundary.** The two owner-held files named in the [verification request](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8142826264) were unavailable to this writer. The work here is independent reconstruction from the questions, with new controls. No authentication, comparison of private formulas or reproduction of that archive is claimed. The proposed formulas themselves were not needed to produce these tests.

## Replay in this directory

Use standalone Lean 4.33.0 with its bundled Std and Python 3.12 (tested with 3.12.14). No downloads, machine-specific data or third-party libraries are needed once those runtimes are installed. Keep Python assertions enabled.

~~~bash
set -e
for f in *.lean; do lean -j1 -M2000 -DwarningAsError=true "$f"; done
for f in *.py; do python3 -I -B "$f"; done
~~~

All modules should compile with the printed dependencies empty or subsets of `propext`, `Classical.choice`, `Quot.sound`. The scope of the kernel checks is limited.

| File | Checked part | Additional argument outside Lean |
|---|---|---|
| [Loop](Loop.lean) | Side-five periodic initial exterior, record and return, two-site intervention | Probability law, physical access and general delay |
| [Return](Return.lean) | Two native ticks, substitution, snapshot invariance, loader identity and parity conditions | Random background, accessible apparatus and noise |
| [Exact](Exact.lean) | Positive finite rational mixtures, exact agreement and event evaluation | Product meaning, mixtures of measures, physical calibration |
| [Bounds](Bounds.lean) | Finite rational disk rows, both squared diagonal bounds and column decomposition | Real extrema, channels, trace norm and calibration error |
| [History](History.lean) | Formation coordinates, late versus early visibility, digit parity and pivot arithmetic | Actual update, probability, formation assumptions and implementability |

Expected Python output in filename order follows.

~~~text
exact disk mixtures 62208
tables 2925 exact rational splits 1491 floating signed outputs 11500
meter trials 8 joint tag trials 4 two-question cells 32
real product basis checks 18 shared reference cells 8
complementary cells 520 meter branches 4
pivot trials 64
matched age comparisons 18434 marker depths 10
prefix histograms 1032
loop frames 352 two-post interventions 8
deadline 5, matched frames 32
native layout 65536 accepted 1024 per (j,h) 256
replacement and erasure 289
~~~

[bounds_check.py](bounds_check.py) uses integer disk points, then denominator-24 tables with exact discriminant checks. A second count groups integer rank-one tables by primitive row direction without taking any square roots. Its 11,500 channel outputs are floating evaluations at tolerance $10^{-10}$ on nonzero row masses. The other programs use integer or rational arithmetic. [controls.py](controls.py) checks selected truth tables, product bases and meter probabilities. [formation_check.py](formation_check.py) uses finite linear forms, binary grids and marker histories. [loop_check.py](loop_check.py) simulates sparse cubic updates. [return_check.py](return_check.py) includes the rejected assignments and the erasure flag. The counts refer to the indicated finite inputs, without statistical generalization.

The evidence is a draft. Automatic repository CI is a separate check and does not establish these claims. Scientific acceptance remains with the owner.
