# Operational equivalence · evidence guide

Research under #2162 and #1973 M1–M4, guided by [draft #2163](https://github.com/amaybaum/incompleteness/pull/2163). Start with [the decision and corrections](DECISION.md). Read [the author assessment](AUTHOR.md) and first reports as earlier checkpoints. All earlier reports stand as dated, with their stated evidence level. A checked research draft has no automatic acceptance or preservation on main.

| Question | Before testing | Evidence |
|---|---|---|
| Native read, hold and new use | [Protocol](PROTOCOL.md) and [A design](independent/A/first/PLAN.md) | [Initial test](independent/A/first/REPORT.md), [activation and bypass](depth/A/NOTE.md), [control table](JOIN.md) |
| Safe replacement | [B design](independent/B/first/PLAN.md) and [common test](COMPARISON.md) | [General theorem](independent/B/first/REPORT.md), [actual finite evaluator](depth/B/REPORT.md), [one or two receivers](field/PORTS.md) |
| Coherence, reuse and loss | [Independent design check](independent/DESIGN.md) and [C design](independent/C/first/PLAN.md) | [Bench and counterexamples](independent/C/first/REPORT.md), [second calculation](field/coherence.py) |
| Remaining system after a reading | [D design](independent/D/first/PLAN.md) | [Uncompiled specialization and compiled core](independent/D/first/REPORT.md), [connected proofs](depth/D/REPORT.md) |

Try [the preset comparison](review/Receiver.html) for the reviewed result. It computes the four neighbouring interventions locally, including the number of distinct timed logs and optimal second-bit accuracy. It illustrates mathematical access and supplies no physical switch. For the original passive control download [Boundary.html](field/Boundary.html) and open locally in a browser. It uses no network. The two-site illustration computes changes relative to the all-zero start at fixed time indices. The proof and exact Python checks are independent of the display.

## Reproduce this directory

Use the exact review or handoff revision recorded in the draft. From the corresponding repository checkout with Git, Python 3.12, SHA-256 utilities and Lean 4.33.0 already installed, run the following. An extracted copy containing this directory can start at the second block. Use the exact subtree syntax below. Export rules omit the programme from a repository-root archive. The replay itself uses no network or project build.

~~~sh
set -eu
folder=verification/programmes/oi-qm/operational-equivalence
out=$(mktemp -d)
git rev-parse HEAD
git archive "HEAD:$folder" > "$out/study.tar"
tar -xf "$out/study.tar" -C "$out"
cd "$out"
~~~

~~~sh
set -eu
sha256sum -c --quiet PACKET.sha256
sha256sum -c --quiet FIRST-RETURNS.sha256
sha256sum -c --quiet STUDY.sha256
receipt=$(mktemp)
export LEAN="$(command -v lean)"
python3 -I -B replay.py > "$receipt"
diff -u receipts/author.json "$receipt"
python3 -I -B review/replay.py > "$receipt"
diff -u receipts/opposition.json "$receipt"
(cd review && sha256sum -c --quiet amendments/RECHECK.sha256)
(cd review/R2 && sha256sum -c --quiet CHECKS.sha256)
~~~

Run from a shell with the exact compiler on PATH, or replace the export with its absolute path. A different platform or Python patch version can change the version strings in the last comparison. The replay checks the individual output bytes before printing JSON. See [the author receipt](receipts/author.json) for the environment, exact digests and per-command exit codes. In the author pass all eleven exact computations are deterministic with no sampled seeds. For each Python source listed in that receipt the command in its own directory is `python3 -E -s -B NAME.py`. For each of thirteen Lean sources use `lean -j1 -o "$tmp/NAME.olean" NAME.lean` with a fresh common temporary LEAN_PATH in replay order. The 35-second timeout is per invocation.

The [source index](receipts/lean-index.txt) lists declaration headers, namespaces and printed targets by file and line. The direct inventories are Recorder.txt and Return.txt under independent/A/first, axioms.txt under independent/{B,D}/first and depth/{B,D}, and Native.out and Flag.out under field. The B depth inventory also includes its imported evidence from the separate builds. Every selected target reports only the usual Lean dependencies among propext, Classical.choice and Quot.sound, or no axioms. No placeholders or native decision axioms. This checks statements under their actual hypotheses. It does not verify the main-library adaptation, real apparatus, unrestricted probability measures or interpretation of a coordinate as a sensor.

[SOURCES.tsv](SOURCES.tsv) gives the earlier baselines, line ranges used and whole-file digests. The additional D source manifests use paths relative to the pinned repository at 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc. These are provenance references for a separate source audit, unnecessary for the standalone build. Main does not contain this draft evidence. CI does not compile these files.

## Opposition and scoped corrections

[The verdicts](review/OUTCOME.md) preserve the criticisms, recheck and change history. [The decision](DECISION.md) takes precedence over all earlier language, including the archived pre-recheck decision under review. The final PACKET.sha256 covers the handoff subtree except itself. The historical manifest under review/author applies to the immutable author SHA only.

The second command checks the critics’ two independent computations, the writer’s comparison, and six further Lean files with their original dependencies. See the [receipt](receipts/opposition.json) and [additional index](receipts/lean-supplement.txt). The two Overwrite modules use different build directories and proofs. R2's printed targets are included in review/R2/lean.txt and each writer amendment has a matching .out. In all, 19 distinct Lean source files and 14 exact computations. Additional imported dependencies are compiled again where needed, without counting these as new results. The standard library suffices. No shared verifier command or external library is required. The browser displays are illustrations outside these numbers.

## Provenance for opposition

Protocol e7ce70931d28b0a469fa022794207e66a3e29713 precedes the four independent reports and A–B mapping at ac4c73274adb57603ab3a2616963272fefe04e42. Those four initial reports were checked by digest before disclosure. D reviewed C's proposed controls before C began. Later depth reports are author follow-ups. The coordinating writer compared the four contributions and implemented the field proofs and independent numerical controls. See [the comparison](COMPARISON.md), [port design](https://github.com/amaybaum/incompleteness/pull/2163#issuecomment-8277455851), [return comparison](https://github.com/amaybaum/incompleteness/pull/2163#issuecomment-8277708455) and [location extension](field/LOCATION-PLAN.md). Study hashes cover inputs, proofs, supporting reports and expected results. Review uses a separate whole-checkpoint manifest.

Two fresh nonauthor AI critics received the identical committed author packet and tested A–B. R1 concentrated on the physical control and R2 on mathematical and operational interpretation. Recommendations serve #1973 M1–M4 by testing which substitutions and physical suppliers have actually been established. No external scientific review is implied.
