# Independent paths and recording at a retreating boundary

Companion to [the path study](REPORT.md). Run `sh replay.sh` in this directory on Linux. Requires Python 3.10 or later, sha256sum, diff and mktemp. Use normal Python with assertions. No packages, network, repository or solver needed. Each program can also run separately. The script compares all recorded outputs byte for byte.

## Order of checks

- wave.py implements the alternating-corner cube rule directly on 16-site planes. Every interface emits XOR toggles. tick keeps the interior, opened uses a blank on the right and drops the left edge, and closed uses blanks on both sides. No injected updates or readout feedback.
- paths.py checks the no-false-word property for one physical flip anywhere in a through stream. The moving coordinate keeps the block alignment fixed. After a five-tick census, it closes the left and right state sets under all necessary transitions. The left set includes every truncated block phase at a blank end. The potential inequalities are checked on all edges. Isolated fragments are checked at every offset until stationary. Counts refer to supersets of possible states, not a minimal automaton.
- recorder.py checks the nine-tick writing identity, the shortest reset in the specified finite search class, both complemented packet forms, exact local repair after writing, and all 256 length-eight messages without intervention. Two concrete collisions refute a universal two-copy decoder restricted to the completed slots of this code. The three-lane remedy is a counting argument in the report.
- live.py implements the observation schedule and the validity check. For each of four payload pairs, all physical sites of a 36-slice input truncated by the causal cone are flipped in turn at ticks 0 through 17. The remaining slice counts descend from 36 to 19. A ninth word supplies the guard at the final two samples. The all-time justification is in the report. The flag and decisions are readout functions outside the cellular law.
- physical.py supplies a second implementation of the update by enumerating sets of the four alternating vertices on a full 9 by 4 cross section, including the separating plane. It tests two different streams and representative isolated faults. It reuses the initial words, expected output and observation schedule, not the bitwise update. This is an implementation cross-check by the same investigator.

## Scope

The physical rule creates the records. The redundancy is present in the initial conditions. The one-fault claims cover one instantaneous vertex toggle, not continuing noise, a corrupted common encoder, decoder faults or malicious access across paths. A live guard retires an invalid lane. It never restarts it. The mobile aperture and the completed-slot-only reader have different information. Replays are executable finite checks supporting written proofs, not Lean certificates.
