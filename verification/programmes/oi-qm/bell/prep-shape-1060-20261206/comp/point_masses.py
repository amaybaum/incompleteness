"""Exact check for PREP-SHAPE-1060 step 3: a deterministic response table, prepared with
certainty, gives a no-signalling box exactly when the table is local.

Reuses the definitions of controls.py (imported from this directory). Exit status 0 iff the
equivalence holds for all 256 tables and the countercontrol comes out as expected.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import controls as c  # noqa: E402  (importing reruns the step 1 checks)

ok = all(c.is_ns(c.box([(c.Q2(1), t)])) == (not c.dep(t)) for t in c.TABLES)
c.check("PM point mass on table t is NS iff t is local, all 256 tables", ok)
n_ns = sum(c.is_ns(c.box([(c.Q2(1), t)])) for t in c.TABLES)
c.check("PM countercontrol: exactly 16 of 256 point masses are NS (not all, not none)", n_ns == 16)
print("RESULT", "PASS" if not c.FAIL else "FAILED: " + ", ".join(c.FAIL))
sys.exit(1 if c.FAIL else 0)
