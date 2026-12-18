# Reproducing the common calibration decision

**Goal link (§A.47).** Can a *single* setting retain the archive's first record while the actuator receives the second? The decision applies only to [this installation](SCOPE.md). See [the domain argument](COVERAGE.md) before interpreting any count. Full coverage of the physical coordinates is essential even if the two implementations agree.

## One clean pass

Use the three source files beside this record, from one immutable commit. Check the source manifest from their directory with `sha256sum -c SOURCES.sha256`. Start with an empty output directory. The commands below use a POSIX shell from the source directory and an empty directory specified by `OUT` outside the source. Use GNU g++ 14.2.0 with C++17 and CPython 3.13.5. No external libraries, accelerators or network service are required. The CPU ledger and run times are separate from the deterministic results.

~~~sh
set -eu
test -n "${OUT:?supply a fresh empty directory}"
cp direct.cpp reduced.py reconcile.py "$OUT/"
cd "$OUT"
/usr/bin/g++ -std=c++17 -O2 -fno-tree-vectorize -Wall -Wextra -pedantic direct.cpp -o direct
./direct controls
/usr/bin/python3 -I -B reduced.py controls
/usr/bin/python3 -I -B reconcile.py controls
./direct production
/usr/bin/python3 -I -B reduced.py production
/usr/bin/python3 -I -B reconcile.py production
~~~

One successful command sequence constitutes one pass. Stop on nonzero status or failed controls, before continuing. The independent reviewer uses fresh copies of the locked files, a new build and a different empty directory. Compare every deterministic output byte for byte between passes. An execution failure, omitted case, disagreement or resource stop leaves the decision open. No source adjustment after lock.

## Inputs and expected controls

All field values use integer residues 0 through 4, including the two labels. Each tuple has order $(p,q,u,v,w,z,C,d,D)$ from [the preparation equations](../archive-second-write-914/PROOF.md). Read the nine digits as a base-five integer with $D$ fastest. Within a preparation the inputs are the ordered pairs $(x,y)$, with $x$ first. Read a pair at a recipient as current followed by lag. Each cut has a separate decoder on the entire support.

- Zero stock must give U and fail H at tick 7. Require $H_5=-x^3$, $F_5=H_7=0$ and the physical code $F_7=-y$.
- The [archive witness](../archive-second-write-914/PROOF.md) must give H and fail U. Require a shared final actuator pair with different second labels. Both positive individual tests include their original calibrated starts before any joint normalization.
- The pooled readout must reject $(x+y,0)$ as a code for $y$. It must detect a leak before the first required read and allow a lag-only record at 4 or 6. These are isolated readout fixtures.
- Empty sets must match. Two equal-size sets differing by one replacement must disagree. Check base-five indexing in both directions at the endpoints and the unit step.

## Structured outputs

JSON files use UTF-8, integral counts, booleans, arrays and object fields with one final newline. No floating-point tolerance enters any test. Each controls file must declare `passed` true. A failed predicate for a setting is an ordinary rejection. An internal contradiction is an execution failure.

| File | Meaning |
|---|---|
| `direct-controls.json`, `reduced-controls.json` | Witness checks, opposite failures and diagnostics for the isolated readout tests |
| `reconcile-controls.json` | Empty comparison, first differing member and endpoint checks |
| `direct.json` | Counts P, H, U and J, total tuples, trajectories, nested stages and release diagnostics |
| `reduced.json` | Branch visits in nonidentity, identity nonzero and identity zero order, rejection accounting and sorted normalized representatives |
| `trace.json` | One rejection or path record per triple. Column names and path field names appear in the file. The last slot contains every candidate and its first failed predicate, if any. |
| `reconciliation.json` | Raw and normalized comparison flags, first hit or null, counts, stage losses, first empty stage or null, bitmap SHA-256 values |
| `witness.json` | Required only for a hit. First effective setting, physical realization, all 25 local histories, decoder data and the exception |

Stages are indexed from 0 through 4 in [the declared order](SCOPE.md). Direct counts include the four adjacent drops and the index of the first empty stage, if any. The two U histograms are indexed by first label. They count the positions where $e=A$ and where $F_5$ actually differs from $D$, respectively. The reconstruction trace follows lexicographic triples, rightmost field fastest. Each rejection names the first failed condition in the locked source order. A path can fail multiple conditions. Counts of visited triples are distinct from the counts of reconstructed candidates and full calibrations.

Keep raw bitmap files in the working directories. They can be regenerated from the locked sources. `P.bin`, `H.bin`, `U.bin`, `J.bin` and `stage0.bin` through `stage4.bin` are direct outputs. `expanded.bin` contains all raw representatives produced by reversing the analytical normalization. Each is 244,141 bytes. Index $i$ occupies bit $i\bmod 8$ in byte $\lfloor i/8\rfloor$ using the least significant bit first. Unused high bits of the last byte are zero. No native-endian integers are serialized.

The direct procedure preserves J before comparing against the diagnostic stages. The comparator checks set inclusion, the intersection H and U, every stage count and the final stage against J. It compares the expanded and raw sets as bytes. It independently normalizes **each** direct hit, checks the 100-fold orbit size and tests the representative lists as sets. The factor 125 for physical lifts comes separately from the coverage proof. Neither an equal count nor an equal checksum can replace member comparison.
