# Joint restrictions on two readings · Assessment for the owner

WP-2 · [#2160](https://github.com/amaybaum/incompleteness/issues/2160) · [draft #2161](https://github.com/amaybaum/incompleteness/pull/2161) · #1973 M1 and M4. Codex coordinates. No scientific adoption, merge or further investigation is authorized by this record.

## What to read first

[Decision and evidence levels](ASSESSMENT.md) · [independent criticism and corrections](opposition/DECISIONS.md) · [timing counterexamples](opposition/TIMING.md).

The five broad requirements allow perfect retrieval. In the selected binary specialization a conserved relation gives a conditional 75% limit with additional preparation and delivery assumptions. Two independent timing attacks show why the time of use has to be specified. A first-arrival score can also beat the bound on a common physical action. None of these results selects a quantum rule or derives the required apparatus and preparation from OI.

## Supporting records

* [Unedited pre-review claims](CANDIDATE.md) and [the original protocol](PROTOCOL.md). The [owner's administrative resolution](https://github.com/amaybaum/incompleteness/issues/2160#issuecomment-8273628508) adjusts only the time budget by excluding governance wait and resolves the one draft creation halt.
* [All 31 comparisons](COMBINATIONS.md), [the physical pairing proof](depth/writer/JOINT.md), [one request at a movable address](ADDRESS.md), [why the same supply gives different losses](depth/writer/STOCK.md), [geometry](GEOMETRY.md) and [enlargement](STABILITY.md).
* [Independent first attempts](exploration/SELECTION.md) and the respective [mathematics](depth/A/DEPTH.md), [microscopic realization](depth/B/DEPTH.md) and [adversarial controls](depth/C/DEPTH.md). First attempts precede corrections and remain unedited. Each interpretation has to meet the physical restrictions attached to it.

## Local replay

Run from this directory in the scoped snapshot. Python 3.11 or later from the standard library and standalone Lean **4.33.0** suffice. No package builds, repository dependencies or network needed. Replace the executable path below. For strict replay capture the JSON outside the research tree.

```sh
(cd exploration && sha256sum -c SEALED.sha256)
python3 -I -B reproduce.py --lean /absolute/path/to/lean > ../col-checks.json
cmp ../col-checks.json CHECKS.json
```

This checkpoint includes 16 Python controls and six standalone Lean files with 58 printed axiom reports. Of the 58, 14 report no axioms. The others list only subsets of `propext`, `Quot.sound` and `Classical.choice`. These are counts of printed declarations, not complete scientific theorems. The 16 controls include three separate reviewer implementations and a subsequent writer check of their timing attacks. The largest exact reviewer recursion examines over three million bisections.

Success means every executable returned zero without stderr, all Python stdout matched its adjacent expected .txt byte for byte and Lean printed the listed inventories without warnings or a rejected dependency. [CHECKS.json](CHECKS.json) includes source hashes, output hashes and every requested axiom inventory. Inspect inventories independently as well. For a single language use `--only python` or `--only lean`. Those partial JSON files contain only the corresponding entries. The inexpensive programs are frozen comparison checks. They are not a search over all worlds.

### Formal scope

| Module | Kernel-checked object | Interpretation still requiring an argument |
|---|---|---|
| [Recovery](depth/writer/Recovery.lean) | Two-packet inversion, reaction, readout and logical weakening | Timing, tags, physical installation and R1 to R5 |
| [Joint](depth/writer/Joint.lean) | Fixed and crossed outputs, arbitrary finite pullbacks, exact shifts, four late decoders, per-leaf and combined inequalities, local laws | Affine world and ports, matrix instances, weighted stock law, physical control |
| [Ring](depth/writer/Ring.lean) | Three-site transfers, exterior decoder and pairing invariant | Construction of readers and general lattice proof |
| [Survey](depth/A/Survey.lean) | Tree estimates and finite seven-digit certificates | Character-sum proof through six digits, reduction to surveys, infinite stocks |
| [Actuate](depth/B/Actuate.lean) | Affine response tests and selected threshold controls | Spatial compilation, material resource and disturbance claims |
| [FirstContact](depth/C/FirstContact.lean) | Local contact identities, conditional counts, alternating recovery and comparisons | Full geometry, path exclusivity and asymptotic criteria |

The [full opposition packet](opposition/DECISIONS.md) identifies the exact author head, independent reviewer coverage, objections and rechecks. Use the GitHub draft's final status comment for ordinary CI and the resource receipt. It necessarily follows the last source checkpoint.

See also the [small writer controls](depth/writer/NOTES.md). Old research heads are identified in the protocol as sources of hypotheses and for comparison. These drafts remain separate. The proofs of new results are supplied here. No previous research branch is advanced. Source-level checks of RecordUse and RetainedStrength do not constitute a new standalone certification of those older modules. Repository CI and the direct Lean replay have different coverage. This work is a WIP research package, outside any frozen scientific verification round.
