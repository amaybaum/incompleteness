# How to check the switch comparison

[Result](RESULT.md) · [history and clock analysis](ACCESS.md) · [registered tests](REGISTER.md) · [control checkpoint](CONTROLS.md) · [decision data](decisions.json)

**Goal link (§A.47).** For [#914][index] and [#1958][guide], let a reviewer check whether the recorded response came through the requested contact, what the recipient actually used and which local laws change. A replay must include the failures, residuals and controls, including the negative attribution of an index effect.

## Exact recipe and recorded costs

Use the six Python files from the [author computation](https://github.com/amaybaum/incompleteness/blob/e79820f5ff435eb5bd2bf84a172c0019f515f05e/verification/programmes/oi-qm/bell/switch-delivery-914/trial.py#L1) together in a fresh output directory. The scripts use Python's standard library on Linux, without installed packages beyond the interpreter. Existing output names are protected against overwriting. The author used Bash, Python 3.12.14, CPU 0, one serial worker, disabled bytecode output and an address-space limit of 524,288 KiB. The following are the two scientific commands, one per stage. Run each line in its own Bash session in that directory because each returns an explicit exit status. The checks on the controls in [trial.py](trial.py) read the original measurements without resimulating them.

```bash
ulimit -v 524288 && { begin=$EPOCHREALTIME; taskset -c 0 python3 -s -B controls.py; status=$?; printf "begin %s end %s exit %d\n" "$begin" "$EPOCHREALTIME" "$status"; exit "$status"; }
ulimit -v 524288 && { begin=$EPOCHREALTIME; taskset -c 0 python3 -s -B trial.py; status=$?; printf "begin %s end %s exit %d\n" "$begin" "$EPOCHREALTIME" "$status"; exit "$status"; }
```

| Stage | Histories | Shell seconds | Timed body, seconds | Peak RSS, KiB | Exit |
|---|---:|---:|---:|---:|---:|
| Controls | 12 | 0.099384 | 0.017608116 | 11,776 | 0 |
| Static syntax check | 0 | 0.059633 | — | 11,520 | 0 |
| Program comparison | 2,560 | 10.983944 | 10.850265306 | 32,416 | 0 |

Elapsed shell total 11.142961 s includes interpreter startup and the syntax check. The main invocation ran from 1797333392.106480 to 1797333403.090424 on the shell clock. Control and main alarms were set at 6 and 65 seconds respectively. The conservative budget also reserves the balance for file preparation, checksums and inspection. No other solver, setup run, failed execution, retry, trial or scientific probe was used. Output bytes total 18,593 for controls and 2,793,291 for the main comparison. Including the source and notes the author files occupy under 3 MiB. No unpacked working ledger was written to scratch.

The intervening syntax check used `ulimit -v 524288` and the following command, timed by the same Bash wrapper (1797333308.410045 to 1797333308.469678). It covered the five files present at that stage. The final evidence reader and its import in the driver were compiled by the main invocation.

```bash
taskset -c 0 python3 -s -B -c 'from pathlib import Path
from resource import getrusage,RUSAGE_SELF
for path in sorted(Path(".").glob("*.py")):
    compile(path.read_bytes(), path.name, "exec")
    print(path.name, path.stat().st_size)
print(getrusage(RUSAGE_SELF).ru_maxrss)'
```

A successful script exits zero. Compare the deterministic files, excluding timing and resource telemetry printed to standard output. The [registered byte convention](REGISTER.md) gives control collection SHA-256 `87e7901d3a5be193857ea33bf1da1e13fa273f972dbdb282b4b8fffca0efb2c0` and main collection SHA-256 `9fd62c090ccc705d68c3f212c1e2bcd11dd3b5e003eb106f4423e92a08002f1c`. The SHA-256 of `decisions.json` is `25016c204dfa49a12f18796cb8b83e33be917546d28e8dd12b9c7180b0a091b0`. It lists digests of every main measurement table. The control file hashes are in the main driver. Durations and peak memory are run provenance.

## What to inspect

The TSV files use LF, simple tab separation and an initial row of field names. Keep leading zeros on all word, program and residue columns. True and false are 1 and 0. A dash denotes absence or inapplicability. Ordered differences of residues take changed minus initial modulo four. Law gaps take left minus right. Case numbers in textual IDs use the [registration](REGISTER.md).

### Physical states, reads and routes

1. [Natural trajectories](traces-A.tsv), [crossed cuts from 19](traces-C19.tsv) and [20](traces-C20.tsv), [index interventions](traces-I.tsv) and [controls](control-traces.tsv) store all states in the packed convention of [CONTROLS.md](CONTROLS.md). The 512 diagonal cuts are references to existing histories. For the main pass [ring.py](ring.py) checks all 29,696 steps and 2,375,680 site updates, using the output lag vector as the old current vector for inversion. The override index is used only at site 14 at 3, even for an unchanged-index sham. [mechanism.py](mechanism.py) checks starting fields, matching across layouts, diagonal reconstruction, identical cuts, the one edited read per override and 2,048 natural current copies at the registered commitments. [evidence.py](evidence.py) expands every main row and checks its digest before scoring. Its `ledger` returns both alternatives, the address actually used, lag, left and output. Its `differences` lists paired rows with any change, including a change only to a rejected alternative. No physical sensor reads that alternative merely because the ledger lists it.
2. [Toggles](toggles.tsv) names both endpoints of each of 1,024 contrasts. `dp` and `dc` list the two field differences on the sending port through 18, one digit per cut. `before` and `clear` mean no forbidden earlier and no other simultaneous differences in [0,16]. `extra` and `outside` name other affected sites on the due cut. `slots` counts changed fields over all cuts. `addresses` counts differing indices and `sharp` the subset with a different return. `Astrip` and `Bstrip` are first state differences. `at9` and `remote9` give local and opposite pair differences. `answer` gives the opposite contrast at commitment. `hypothesis`, `far` and `chain` are forward-only, with one successful-link bit per step. The use columns give the change at acquisition, operand differences, net change and two swapped-lag current values. [Hit rows](hits.tsv) record each hit's two input tuples and next currents. Symbols p, l, n, j and r mean lag, left, near, selected index and returned value. The row tick is the output time.
3. [Paths](paths.tsv) contains one witness per reachable target slot in each graph. Each entry is lag/current. In a heading such as `v21`, g means graph reach, v restricts to differing endpoints at every edge, the first digit 0/1/2 means unrestricted, omit due current, or omit the port throughout, and the last digit chooses the graph. Start at the programmed lag. D denotes subtraction into current, P copying into lag and L use as a left input one site to the right. S and N are the near selector and near payload roles one site to the left. F is a far payload two sites to the left. Right-input change paths additionally require unequal returned values. S also requires a changed index. Paths evidence opportunity or propagated contrast as stated. Neither role by itself certifies the result of an isolated index edit.
4. [Contacts](contacts.tsv) contains the eight cells of each cube and both index checks. Key digits are L,z,x,y,v. Each row includes the switch field, actual site-14 read, Bob's pair at 11 and update operands at 12. [Cubes](cubes.tsv) orders responses 000 through 111. For contact payload, F, consumed lag and net action it lists all three four-bit edge masks. In axis order S,N,R use increasing binary cell numbers with that bit clear and compare to the same number with it set. `active` names axes with any changed edge. Restored, transfer and competitor compare 011 with 000, 100 with 111 and 011 with 111 respectively, requiring distinct endpoints. N and R columns test 010 or 001 for reproduction. `ix`, `ix_lag`, `ix_net` compare the isolated override with the natural run at each endpoint in u order. Selector and near routes are forced through site 14 at 3, far13 through site 13 at 3. The first-response and use flags take both u values in order when two digits are given. Companion checks require all x,y,v deliveries across both u values. The column exclusive_reuse requires exclusivity at 11 and both actual chains with consequential first use. It imposes no exclusivity condition on the current at 13. The all-context flags require both endpoints.
5. [Blank comparisons](source.tsv) use both endpoint strings of eight offsets in the candidate chain. Each digit 1 or 2 is the actual chosen offset at the stated link, independent of whether a signal traversed the chain. [Matched layouts](matched.tsv) compares the u=1 histories, first changed field time, cut-3 differing sites, switch and near values, indices, commitments and later actions.

### Probabilities, access and clocks

[histories.py](histories.py) represents complete atoms by exact byte words. The local command and time are fixed in each comparison. In [atoms.tsv](atoms.tsv), Alice's program word is layout followed by x,u and Bob's is y,v. For one wing, local word, menu and tick, labels are assigned on first occurrence in sorted remote word order then z=0,…,15. Labels are two-digit hexadecimal numbers, compared only within that context. P,W,Q,R follow [the access definitions](ACCESS.md). Y is the prefix of port-current parities. These five columns each store 19 consecutive labels. J,C,Y with suffix 9, 11 or both are separate projections of port pairs, currents and parities. For each label the complete preimage is exactly the set of matching rows. No probabilistic hash is used for equality.

The 192 alternatives in [clocks.tsv](clocks.tsv) each have 14 rows in [laws.tsv](laws.tsv). The group begins with the recipient, followed by layout or `cross`. Any final letter names the single bit tested while averaging over the companion. For each side concatenate its listed remote words in order, 16 rows per word in source order. Preimage positions below are zero-based **decimal** positions in that list.

* E, S and D designate equality, statistical discrimination with overlap and disjointness. The 19 entries in a prefix row are ordered by tick. A commitment projection uses one symbol. `onset` and `perfect` give first inequality and first disjointness. The first gap records label, signed numerator, left and right positions separated by slashes. The first shared witness uses tick, label, left and right positions. `overlap` gives a shared label at every S entry, with ff elsewhere. [counts.tsv](counts.tsv) totals classifications. The main run checked all 19,968 comparisons against the exported preimages. For any row and tick, `evidence.masses` returns both full trace ID sets and the signed numerator over the row's denominator.
* Launch, first current and scheduled delivery give one-site reference deadlines to the opposite port and a pair of traces. The P,W,Q,R clock tuples give first prefix at risk, source site and time, receiving field site and time, then the trace pair. Prefix and input time may differ for Q. For states a future geometrical bound can exceed 18. Boundary reads use only reads actually scheduled through 17. When the layouts differ but all dynamic inputs coincide, there is no varying initial field. Law timing `early` means strict exclusion in that menu at first difference, `open` means the bound permits communication, and `equal` means there is no onset.

## Disposition

This is a conditional research record for [#914][index], under [the approved limits][auth], with no request for a new premise. The earlier issue decisions identify authorization and priorities. The original rule and mathematical comparisons are linked at their source commits in [ADMISSION.md](ADMISSION.md) and [ACCESS.md](ACCESS.md). The scientific evidence for this comparison is contained in this directory. The other investigations, including #1959, do not supply a numerical input. The reason to retain the record is the difference between a delivered command, exclusive mediation of the next answer and mediation of a later action, with a matched example and complete denominators. Author runs alone leave independent reproduction and review pending. A conflict requires a stop and resolution on the guiding draft. Physical gaps require the source and access evidence specified in the analysis and a separate owner decision. No further trials, acceptance, integration or preservation are granted here.

Codex `delivery_trial` · F4 scientific author · 15 December 2026 UTC

[index]: https://github.com/amaybaum/incompleteness/issues/914
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7732059987
