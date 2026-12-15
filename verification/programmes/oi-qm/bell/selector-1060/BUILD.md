# Reproduction and evidence limits

**Goal link (§A.47).** Check how a history retained at one port constrains the possibility of concealing a physical switch. The proofs and finite tests answer different parts of that question.

## Kernel layer

The first conjecture was a unit shift through the two contacts. After checking that lemma the proof moved to the full shrinking interval and arbitrary distance. Both finished modules and the controls were committed on the [protected source checkpoint](https://github.com/amaybaum/incompleteness/commit/185e09df0f183bee6e2b5f79dee1ea2ae1e0c765) before finite inspection. Sources and all dependencies specific to this result are in the record directory.

Use the [pinned environment](https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/lean-mathlib/lean-toolchain#L1) with Lean 4.33.0, upstream release [v4.33.0](https://github.com/leanprover/lean4/releases/tag/v4.33.0). Only Std and the sibling module are imported. No Lake invocation, dependency rebuild, Mathlib import, added axiom, native evaluation shortcut or placeholder. From a clean copy of this directory with the pinned compiler on PATH, run in order.

```sh
set -eu
out=$(mktemp -d)
export LEAN_NUM_THREADS=2
export LEAN_PATH="$out"
lean --version
lean --root="$PWD" -DwarningAsError=true -o "$out/Selector.olean" "$PWD/Selector.lean"
lean --root="$PWD" -DwarningAsError=true -o "$out/Balance.olean" "$PWD/Balance.lean"
```

Expect success and six axiom reports. In namespace `Selector`, `through_contact`, `four_site`, `first_arrival` and `port_balance` use propext, Classical.choice and Quot.sound. For `balance` and `delete` only propext and Quot.sound occur. These are abstract proofs. Their instantiation on a periodic ring, real nonnegative weights and a physical local record is explained in [ANALYSIS.md](ANALYSIS.md).

### Author accounting

All version probes, development checks and unsuccessful attempts count. Commands used the form above with separate object and source directories. The first two contact attempts left an associativity obligation after simplification. The first balance attempt needed an explicit positivity witness for the modulus. There were no failed checks on the two final files.

| Sequence | Module or probe | Exit | Wall seconds | Peak KiB |
|---|---|---|---|---|
| 1 | preflight | 0 | 0.119 | 87716 |
| 2 | Selector | 1 | 1.302 | 781464 |
| 3 | Selector | 1 | 1.449 | 780008 |
| 4 | Selector | 0 | 1.563 | 793100 |
| 5 | Selector | 0 | 2.761 | 806876 |
| 6 | Balance | 1 | 0.991 | 793096 |
| 7 | Balance | 0 | 1.597 | 806332 |
| 8 | Balance | 0 | 1.367 | 805800 |
| 9 | Balance | 0 | 1.581 | 806940 |
| 10 | Balance | 0 | 1.545 | 807676 |

Total 14.275 seconds, rounded up to 15 seconds against the 180 author limit. At least 120 seconds stay reserved for review within the 300 aggregate limit. Serial commands, two Lean threads, 10 GiB ceiling. Clean review timings and disposition belong in [the independent review](RESULT-REVIEW.md).

## Exact finite layer

Run with Python 3.12, assertions enabled and one CPU. From the record directory, use a new output location.

```sh
work=$(mktemp -d)
timeout -k 1s 11s python3 -I -B trace.py "$work/finite.raw" > "$work/out" &&
head -n -1 "$work/out" | cmp - finite.txt
```

Expected exit zero, no differences. The compact [tables](finite.txt) give the controls, outcome counts, setting laws, preimages, exclusions and reasons. The last stdout line is a local integrity check on the regenerated detailed stream. This line and raw diagnostic traces remain outside the committed tables under §A.42. The per-trial values, cut comparisons and complete laws can be regenerated from the source. Timing goes to stderr. See [DETAILS.md](DETAILS.md) for the key and the scope of physical access.

The author ran the finite command once at 04:52:15 UTC on 15 December 2026 with the same arguments and separate local paths. Exit 0, 3.309 s elapsed, 3.305 s process, 16,640 KiB peak, 774 ring histories and 28 abstract cases. One independent replay is reserved. No fitting, change of law, status-based postselection or expansion of the history set.
