# Finite-width transport · independent comparison · 29 December 2026

See [the channel result](REPORT.md) and [the 3 × 3 proof](THREE.md). Run python3 three.py separately for the 3 × 3 calculation. No network, solver, input data or repository access is required. Run from this folder with a POSIX shell, Python 3.9+ with assertions enabled, a C++17 compiler (g++ by default), sha256sum and diff.

    sh replay.sh

The script checks file integrity, runs each calculation in turn and compares the output to the recorded text. Allow several minutes and at least 2 GB of free memory. To check only the counterexample, run python3 physical.py. The Python code uses the standard library. The C++ code uses the standard library only.

- physical.py checks the period witnesses and local transport identity directly on vertices. Empty space surrounds the tube. For the infinite eight-slice pattern only, the longitudinal coordinate is reduced modulo the exact period. Damage tests use a separate bitwise diagonal implementation. Every starting context is exhausted.
- narrow.cpp uses recurrent transitions and iterative Kosaraju strongly connected components for the two widths. A proof explains why the surviving transitions are necessary and why the exceptional components do not carry positive rate. There is no assumption of periodic initial conditions.
- secondary.py cross-checks 3 x 4 by a different enumeration. It maintains allowed spatial words instead of time transitions. Starting from all pairs, join two length k+1 words overlapping in k symbols. Each length k+2 word determines the next k interior symbols. Retain only words whose current and next interior belong to the same recurrent component, then intersect the allowed prefixes and suffixes and iterate to stability. Increase k through four. The graph routine is Tarjan's algorithm. Counts of spatial words differ from counts of transition edges. Both methods give the same number of recurrent four-slice states and the same exceptional component sizes.
- The .txt files are expected outputs. There is no reliance on a claim of failure by any search solver. A search for moving changes to a periodic background supplied the 4 x 4 candidate. The finite translation identity checks the result without the search.

Research status: finite computer-assisted proofs with written infinite-line arguments. No Lean certification, external review or novelty claim. Keep outside all ongoing first attempts.
