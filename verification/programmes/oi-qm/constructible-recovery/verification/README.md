# Reproduce the work

Read [PROTOCOL](../PROTOCOL.md) first. Use Python 3.11 or later with NumPy, Node 18+ and Lean 4.33.0 on PATH (or set LEAN to the full path to the executable). Std is sufficient. Run from the package directory in a clean copy. No network calls, project edits, installed plugins or additional verification workflows are required.

    python3 -IB verification/replay.py --tests
    python3 -IB verification/replay.py --inventory > inventory.json

The first checks the preserved manifests and deterministic outputs with assertions enabled. The second compiles sources into a temporary module directory with one Lean thread, checks all declared theorems and reports imports, source lines, digests, print requests, axioms and warnings. A nonzero exit is a failure. Use the full comparison below once the inventory and case records are present in the integrated checkpoint.

    python3 -IB verification/replay.py

For individual checks see A, B, C and D reports and [Orders](../D/orders/README.md). Run each Python file in its directory, with assertions enabled. The demo works offline by opening common/lab.html. Use node common/check.cjs to check the solver and a minimal interface harness. Its 80 runs cover quiet launches with and without one specific prior word. It visualizes the mathematical field.

The auxiliary programs in common after the depth investigation reference A/depth/recovery.py. The first unit test development pass failed on a transverse index when moving off the displayed four by four cell. The corrected code wraps both transverse coordinates and uses a padded 128-site axis. No result from that failed neighbourhood calculation is retained as evidence. Pre-assembly use.py needed A in the import path. With all four accounts assembled, use the local paths as supplied.

Repository automatic verification and the local scientific proof checks are distinct. This research package has no native run or change to a shared verification system.
