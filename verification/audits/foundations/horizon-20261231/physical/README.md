# What can finite measurements establish?

Independent Codex round for #2141 and draft #2142, 31 December 2026. [Owner scope](https://github.com/amaybaum/incompleteness/issues/2141#issuecomment-8242233490) · [Plan](https://github.com/amaybaum/incompleteness/pull/2142#issuecomment-8242233859) · [Earlier scope](../README.md). Goal link to #1973 M1–M4. Three parallel investigations from abd967f02063a66634a687ffdb8c4b01d5e3e39c, followed by an internal challenge and a joint test in the rounded rule. A1 stays retired.

**Decision.** Count the physically different actions available under a stated budget. A finite menu of finite, clocked, finite-alphabet experiments with all carriers and inputs bounded admits a finite description. One finite outcome per trial does not by itself bound the common memory needed to reproduce every experiment. The difference can already be seen in a single switch.

## A physical test in the OI rule

[The selected-bit experiment](Contact.md) puts N data bits, one question marker and a receiver in the binary rounded cubic dynamics. A fixed pointer reads the chosen bit at tick 2N+2 and a separate enabled target uses it one tick later. For example, with three bits a single trial has two possible actions, while an exact common classical representation prepared before the question needs at least eight states. No observer consults an entire history. The experiment requires precisely prepared finite layers and enough time. Changing a single cell inside the preparation can spoil it. The rule implements the read and action after loading. The availability of the loader itself is open.

## Breadth, depth and formal checks

| Line | Alternatives and result | Limitation |
|---|---|---|
| [A. One detector](Detector.md) | With N target labels and K distinguishable signals, private randomness gives sharp worst-case success 1/ceil(N/K). With three labels and two signals a stored common selector improves 1/2 to 2/3. | Every influence must pass through the counted transfer and the stated controls. The constructive example uses reversible circuit gates. |
| [B. Lifetime](Lifetime.md) | A finite reversible device can repeatedly act on a retained sample. Serial remote replies in exponential expansion obey a strict weighted distance budget. Local renewals face a separate energy test. | Reuse supplies no fresh bit by itself. A minimum comoving distance or a net positive energy cost with bounded supply is an additional physical assumption. |
| [C. One common model](Equivalent.md) | A reversible local ring implements an independent question. Exact common classical simulation costs N bits for N data bits. Even allowing a fixed error below half on every query, the cost grows at least linearly in N. | The carrier, setting and preparation are counted. No unlimited family of realizable sizes in nature is presumed. The entropy extension is a paper proof. |

A counts which of N targets must be fired in one run. C asks a yes-or-no question about an N-bit preparation. These are different tasks. B counts how many trials can be completed and how the next input is obtained. The ring and gate constructions establish conditional possibilities in their specified local models. Only the selected-bit experiment here establishes the write and use in the original rounded rule, at q=2.

## What survives from the first round

- A raw site history needs a transducer. The new transfer supplies an acted bit from distant data. It does not supply a physical archive of an arbitrary incoming stream.
- The adaptive Bell bounds remain mathematical tests. An agent would have to obtain the joint past, set the next apparatus and implement the final comparison within the budget. A gap in full transcript probabilities alone gives no such device.
- Distributed boundary records count as accessible only when a permitted interaction can use them. A finite geometrical horizon becomes useful when it bounds all relevant paths and the physically distinguishable resources on them over the whole task. No inference about fundamental information density is needed for a specified finite circuit.

**Next discriminating experiment.** Can the same rounded dynamics load or renew the marker and the clean row from finite local resources while preserving a usable target? Charge the spent carriers, clock and errors. Without such a construction, repeated autonomous access remains unresolved. The present results change no manuscript or physical premise.

## Replay

From this directory run `python3 -I -B replay.py` with Python 3.11+ and Lean 4.37.1 on PATH or LEAN set to its executable. The runner copies the sources to an empty temporary directory, compiles five modules with warnings as errors, checks 32 printed axiom inventories against the standard list and runs four independent control programs. It emits the inventories, controls and file hashes. The earlier round has its own runner one directory up. These local checks are separate from repository CI. Each report identifies the parts left to paper proof or experiment.
