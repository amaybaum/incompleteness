# A one-shot physical selector

Run `sh replay.sh` with Python 3.9+, g++ with C++17, diff and sha256sum.
This requires no downloads, project checkout, data or random seeds.
Use `python3 -B selector.py` alone for just the physical tests.
Keep assertions enabled. Expected outputs are checks.txt and census.txt.

Coordinates increase from left to right, x = -4 through 5 for W and tag,
-3 through 4 for late. Each slice has 16 bits indexed by 4y+z.
The exterior is blank. The common right reflection reverses both x and y.
At each tick a cube fires if all four vertices of either parity class
are occupied. Each site becomes the parity of all incident firing cubes.
One blank plane stays blank, since every possible tetrahedron uses
two vertices on each side. The finite calculation is therefore exact.

The output is the firing of the cube with minimum vertex (0,1,1) at
tick 3, contributing to the update into tick 4. It fires on ticks 0..2.
The tests exhaust 4 ordered inputs times 33 initial header conditions
in each variant. The programmed input in late overwrites the two outer
slices per arm after the first natural step. The other two variants are
closed from the start. The marker substitutions are separate diagnostics.

The census uses W only and allows every independent pair of central
slice masks. It requires clean 00 and 11 to work, and after every one-site
C flip all four inputs to follow the other arm. It counts positions in D
and M that individually tolerate one toggle for both equal inputs.
It does not require the clean off-diagonal truth table. The printed
example is one maximizer. Ties may be resolved differently on other builds.

In census.cpp each face mask F returns vertex contributions on both sides.
The two local frames are related by rev. In part(), l is the central slice
after one step, w the adjacent marker and r their face contribution.
test() computes central slices at steps two and three. The number 0xf99f
is F(C,D). A is out of range. test with row=1 requires right-arm selection.
Symmetry allows a swap for right damage. Only the two diagonals of each
2x2 square matter in forming F. The algorithm groups unperturbed masks by
these 18 bits, then expands each winning group for flips to M itself.
In that last step the unflipped side can use any representative. The
best left and right scores therefore add. No result covers other rules,
arbitrary path faults, multiple faults, or unbounded reuse.

Two implementations of the dynamics are included in selector.py.
All checks are internal to this study. No formal proof assistant was used.
