# Coexistence of waves, contained errors and information: record

**All three investigations and their three opponents have finished.** Start with [`REPORT.md`](REPORT.md): it replaces the first reports in `record/` wherever they differ. Those contain statements that are too wide.

| Path | What it is | State |
|---|---|---|
| `REPORT.md` | overall assessment with the corrected statements | finished |
| `PLAN.md` | the question and the rules of work | – |
| `record/K1/` | waves and containment: `Price.lean`, `Crossed.lean`, `check.py` | finished; narrowed by O1 |
| `record/O1/` | opponent of K1: `Damped.lean`, `check.py`; section 7 of its report lists the corrected wording | finished |
| `record/K2/` | interacting errors: `Freeze.lean` (imports `Line.lean`, copied from #2140), `check.py` | finished; corrected by O2 |
| `record/K3/` | information: five Lean files, `lean.sh`, `check.py` | finished; narrowed by O3 |
| `record/O3/` | opponent of K3: `Islands.lean`, `Mover.lean`, `Needs.lean`, `check.py`; section 8 of its report lists the corrected wording | finished |
| `record/O2/` | opponent of K2: `Bg8.lean`, `Wires.lean`, `Stairs.lean`, `Hold.lean`, `check.py`; section 6 of its report lists the corrected wording | finished |
| `record/OWN/` | second program for the 8×8 background: `check.sh`; `wide.log` holds a random sample of 131,532 wider pairs (`own8w.cpp`) | finished |
| `record/LINK/` | two linked voters: does a longer wait remove the extra failures? `check.py`; `delay.py` counts signals after a late ray | finished |

**Correction that already applies.** Do not cite from K1 that containment and isotropic waves exclude each other without conditions, or that every small disturbance is a source. What holds: if the *mean* number of cells changed by one error stays bounded, the mean response of a bounded local observable to such errors cannot be an isotropic wave, damped or not, that travels ever more of its own wavelengths (two or more dimensions, any q). Rare spreading errors, errors that do not excite the wave, and waves of limited range are not excluded.

**Further corrections, for K3.** Copies are sufficient, not necessary. Necessary is that two messages differ in more than 2k cells at every tick at which k cells may be wrong (`must_be_apart`). The world can vote if signals run in columns that bridge the copies from the start (`islands` states when it cannot). The factor between the voting chain and a bare signal is not fixed; it lies between 3 and 20 in the comparisons made.

**The price of exact repair** (`outside_pays` in `Needs.lean`). One round is one injective step of memory and outside together. If each of E different faults may strike in each round, and the memory is back in the same state after every round, then after n rounds the outside must have at least A·E^n possible states, where A counts its possible starting states. This is a statement about capacity. It does not say that the outside is used up for ever by every kind of repair: a memory that only keeps its reading, faults that depend on each other, and an outside that grows are not covered.

**Linked voters.** For single flipped cells a longer wait does not remove the extra failures: the error leaves signals that travel with the message at the same speed. For one incoming ray that is two ticks late there are no extra failures from spacing 4 on. These are two different faults.

**Signals do not force growing pairs of errors.** The first report of K2 expected this. O2 found a background that carries signals and in which no pair grows. K2's table on random errors must not be used.

Lean: the files in K3, `Islands.lean`, `Mover.lean` and `Crossed.lean` need core Lean 4.37.1 only; the others use Lean 4.33.0 with Mathlib. No file contains `sorry` or `native_decide`; the axioms are propext, Classical.choice and Quot.sound. Each `check.py` needs numpy (some also g++), runs in about a minute or less and ends "all as expected". The files are not part of the automatic checks. The checks in K1 and O2 and the search programs need a SAT solver called `cadical` on the PATH; the check in O1 calls `lean`. Paths to local tools were shortened in the programs.
