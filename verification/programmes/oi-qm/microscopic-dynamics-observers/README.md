# Microscopic dynamics and sustained observation

**Scientific research WP-2 · [#2096](https://github.com/amaybaum/incompleteness/issues/2096) · MD-WP2-20261228-01**
[Owner scope](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-8162254898) · [Goal #1973](https://github.com/amaybaum/incompleteness/issues/1973) M1–M5. Which conditions on a physical world allow persistent signals, active observers and reproducible experiments? Which further conditions select the quantum operations?

## Research package

Start with the [decision and dependency map](SYNTHESIS.md), then see the [corrections](CORRECTIONS.md), [review ledger](REVIEW.md), [comparison log](PROCESS.md) and [guiding draft](https://github.com/amaybaum/incompleteness/pull/2097). Conditional research only. Original private first attempts are preserved separately from the branch versions. Scientific acceptance and integration are reserved to the owner.

| Question | Derivations and controls |
|---|---|
| Which signals survive? | [A](A/FIRST.md) · [finite alphabets](RIGIDITY.md) · [stationary information](REMOTE.md) · [crossings](BEAMS.md) |
| Which observer can use them? | [B](B/FIRST.md) · [active wave port](JOINT.md) · [aperture](APERTURE.md) · [nonlinear extension](NONLINEAR.md) |
| What replenishes the supply? | [C](C/FIRST.md) · [contact material](BINDING.md) |
| How much does changing the law buy? | [D](D/FIRST.md) · [prospective comparison](D/CHOICES.md) · [energy and lifetime](COSTS.md) |
| What fixes the update? | [E](E/FIRST.md) · [meter](METER.md) |

### Exact local reproduction

In this directory, on Linux with Bash, standard Python 3.10 or newer, diff and Lean 4.33.0 on PATH, run

```bash
bash replay.sh
```

This runs 21 standalone Python programs and four Lean files using Std. It checks all 48 printed dependencies against [AXIOMS.txt](AXIOMS.txt) and ends with “Scoped checks and axiom comparisons complete.” No package download, lake build or network operation. Do not optimize away assertions. The controls are diverse. Some exhaust indicated finite classes, some test selected paths and some deliberately use an altered hypothesis. The private bundle additionally contains sealed inputs, previous versions, independent reviews and a clean run. Neither the replay nor ordinary repository CI certifies the complete paper arguments.

## Comparison design

Fix release 3.2.3 at `f6541a73076f614eb961ff7fe64ded64bddf98e0`. Main §4.5 separates the primitive account from additional model hypotheses, including initial states. SM §4.1 treats observer-level propagation separately. Test the proposed physical realization with the same questions as alternatives. Use the conditional results of #2093 at `4571d4065a3f3da1aeb09304954bade41599c197` and #2089 at `5f4f2856f33b39883ebae7c83616a6425119ca92`. The [guide](https://github.com/amaybaum/incompleteness/issues/1958) and [index](https://github.com/amaybaum/incompleteness/issues/914) motivate testing preparation, control and reuse together.

| Investigation | Witness to seek | Attempt to invalidate it |
|---|---|---|
| A · Propagation | A realizable local readout with a measured dispersion or transport law | Change alphabet, initial ensemble, boundaries, observation scale or accuracy. Compare causal and measured speeds |
| B · Formation | Native transmission, retention, comparison and feedback after equipment forms | Trace any preview of the past, stored phase, displaced information or extra connection |
| C · Statistics | Conditional arrival law given formation and the observer's records | Bias the supply, keep a correlated scout, change selection or repeat |
| D · Selection | Physical conservation, reliable signals and active matter under families chosen before scoring | Exhibit competing rules and failed candidates under identical tests |
| E · Disturbance | A physical reason for preserving a determining family | Compare a phase change and a hidden refinement on repeatable parity tests |

Compare retention, generalization and reselection by signal law, conservation, observer formation, source of novelty, access under enlargement, measurement, stability and added assumptions. Count a conjunction only in one specified world. Separate mathematical existence, autonomous operation, spontaneous formation and stability. Classify negative results by quantifiers. Neither a chosen material nor a constructed detector is a new foundation.

Five initial attempts were sealed before comparison. The goal of formal verification is the strongest tractable implication with explicit hypotheses. Independent mathematical criticism, comparison with the actual Lean statements, a fresh reader and clean replay precede consolidation. Ordinary CI is separate. No integration, adoption, historical artifact change or change to shared verification.
