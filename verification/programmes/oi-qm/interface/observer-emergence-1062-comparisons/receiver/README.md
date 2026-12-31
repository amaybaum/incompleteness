# OI receiver checks · 29 December 2026

Companion to [the receiver study](REPORT.md). Uses the alternating-tetrahedra OR rule with XOR at vertices, vacuum exterior, arbitrary prepared words from the left. No other programme's results or code are needed.

Run `sh replay.sh` inside this directory. Requirements are Python 3.9+ with assertions enabled, a C++17 compiler, diff, mktemp and sha256sum. No network, packages or solver required. SHA256SUMS covers the sources, instructions and expected outputs. The replay script builds in a temporary directory and compares fresh results with the recorded text.

- receiver.py constructs the seven-slice device. It evolves sets of occupied vertices by testing actual tetrahedra. Sixteen input prefixes cover the causal cone. Counterfactual slice substitutions test whether the memory matters. These substitutions and fault injections are diagnostic only.
- live.py imports the preceding checks and runs an additional census of exact one-step restoration at ticks 0 through 8. Only b and c can affect the neighbourhood relevant to this test by tick 8. Blank and inactive sites are included.
- fault.py works on raw 16-bit slices. It tries all entrance cores and all eight vulnerable edge sites with the corresponding data bit. After the fault, a surviving last upstream slice must stay the same square. A blank there already ends the test in a cut. Otherwise this program tracks the inner upstream slices, covering the next two bits.
- rigidity.py enumerates necessary local histories for a 4 by 4 tube using sets of sites. wider.cpp computes them again using diagonal bit planes and extends the test to one extra row. Both relax the consistency of neighbours beyond the second receiver slice. The written argument explains why the retained candidates suffice for a universal implication.
- Each .txt file is the expected output of the matching executable.

These are finite checks supporting written proofs. They are not Lean certificates. No claim of independent external verification, physical formation, optimal device size or a general obstruction for noisy decoders is made.

For preservation, wider.cpp omits the trailing space before each line break in the two printed result rows per width. The reference output reflects this formatting change. The calculation is unchanged.
