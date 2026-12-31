# The checked bound on outward signals

[Pulse.lean](Pulse.lean) imports only `Std`. Run in this directory using [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain).

```sh
lean --version
lean Pulse.lean
```

Expect exit 0, no warnings or errors, and four axiom reports in namespace `Pulse`. Each lists only `propext`, `Classical.choice` and `Quot.sound`. No generated input, Lake build or external solver is involved.

## What to substitute

The [registered source](SCOPE.md) carries current $x$. For each first neighbour, `Face.side` is its initial neighbour sum excluding the source and pulse and `Face.lag` is its initial lag. Place the face towards the pulse first, then the other five once each. Only the first sees the pulse $3k$. Use the same list in both hypotheses. The conclusion allows arbitrary integer sides and lags, even ones that would be hard to realize together.

* `unit_step`, `face_lift` and `changed_iff` show that a face contributes zero or one to the change before centring. A contribution of one is equivalent to different actual outputs for the two marks, at any fixed $k$. By `count_cons`, `count` adds these indicators, with multiplicity.
* `arriving` sums the actual centred currents. `Matches` compares the source's next current to the exact reference, subtracting the same direct lag $x$ in both. `others_lift` and `matched_lift` carry all reductions through that comparison.
* `two_rows` bounds the count modulo 65536 from just two matches. If $e(s)=s-3\lfloor(s+1)/3\rfloor$, matching mark zero at $a$ and mark one at $b$ places $\mathrm{count}+e(b)-e(a)$ within two of a multiple of 65536. For at most 65531 faces, `capacity` gives $\mathrm{count}\le 2+e(a)-e(b)$. The size bound suffices to prevent ambiguity with the next multiple.
* `silent` uses $a=5,b=7$, hence zero capacity. Each face has equal current for the two marks at every pulse of the specified form. Its lag at cut 1 is its common initial current in the lattice application.

The first four definitions and `rem3_bounds` reproduce [the existing local rule](../cumulative-access-1723/L4.lean#L10-L25) directly. There is no compiled project dependency here. [The related fixed-displacement bound](../cumulative-access-1723/L2.lean#L328-L340) uses Mathlib and starts with an integer sum displacement. Centring the first outputs here can change that displacement by a multiple of 65536. The proof derives the required modular relation from the two rounds of local updates.

The correspondence to a lattice, the subsequent paths, actual common preparations, controls and operational interpretation are paper arguments. No physical implementation or general measurement law is a conclusion of these declarations.

## Author invocations

Each command used the pinned binary directly with a 20 s timeout. Elapsed seconds include failures and round up to milliseconds.

| Command | Exit | Seconds | Diagnostics |
|---|---:|---:|---|
| `lean --version` | 0 | 0.048 | Lean 4.33.0, x86_64 Linux, release |
| `lean Pulse.lean` working draft | 1 | 0.793 | Unknown tactic `by_contra`, unresolved equality and error recovery axiom in `silent`. No certification. |
| `lean Pulse.lean` final | 0 | 0.803 | Explicit proof by contradiction. Four reports as above. |

Total 1.644 s of 160 s. Independent replay has its own 80 s limit.
