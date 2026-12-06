"""NLREACH-1060 step 4 (E-8, plan section 10), exact integer arithmetic, run only over green controls.

Run because T-NL fails (lean/NLReach.lean, section W). The E-6 grid of e6.py at ring size 8, with
arranged sets every subset of the non-wing sites within distance 1 of either wing; herald regions,
herald sets, kicks, outcomes and the admission rule (H-REC-R: every cell of the complete non-wing
state at every t'' <= t no-signalling in the complete readout states) as in e6.py. The cost was
estimated from timed runs before launch (about 30 to 40 minutes of computation in all, three
worker processes).

Exit status 0 iff the controls are green and the run completes; the verdict line is generated from
the measured maxima by the rule of plan section 8.
"""
import multiprocessing
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import controls  # noqa: E402
import e6  # noqa: E402
import nl  # noqa: E402


def one(r):
    return r, e6.run_rule(r, L=8, near=True)


def main():
    if not controls.run():
        print("CONTROLS FAILED: no enumeration is run and no verdict is printed (VOID)")
        return 1
    print("CONTROLS GREEN", flush=True)
    rows = {}
    with multiprocessing.Pool(3) as pool:
        for r, (best, bsite, wit, n, na) in pool.imap(one, range(16)):
            rows[r] = (best, bsite)
            print(f"E8 rule {r:2d} ({nl.Z2_NAMES[r]}): {n} laws, {na} admitted; S* (O-all) = {best['adm']}, "
                  f"S* (O-site) = {bsite}; dropped filters: none {best['unf']}, law only {best['lawns']}, "
                  f"herald components only {best['compns']}, refinement at t'' = t only {best['reft']}", flush=True)
            for key in e6.KEYS:
                print(f"E8 rule {r:2d} witness ({key}, largest value, smallest support): {wit[key]}", flush=True)
    sstar = max(rows[r][0]["adm"] for r in rows)
    ssite = max(rows[r][1] for r in rows)
    ssym = max(rows[r][0]["adm"] for r in nl.Z2_SYMMETRIC_NONAFFINE)
    print(f"E8 S* = {sstar} (O-all), {ssite} (O-site); reflection-symmetric non-affine rules {ssym}")
    for key, name in (("unf", "no filter"), ("lawns", "no-signalling of the law alone"),
                      ("compns", "herald components alone"), ("reft", "refinement at t'' = t alone")):
        print(f"E8 with H-REC-R replaced by {name}: max |S| = {max(rows[r][0][key] for r in rows)}")
    scope = ("for the enumerated Z_2 neighbour-reading rules, ring size 8, arranged sets near the wings, kick "
             "settings and N-PREP, under (xiv) measurement independence, kick settings as the admissible settings "
             "and complete detection records")
    if sstar == 2:
        print(f"VERDICT BOUNDED-2 ({scope}): No native law in the enumerated class exceeds 2 under H-REC-R; "
              f"the class gives no route past 2.")
    elif sstar * sstar <= 8:
        print(f"VERDICT EXCEEDS-WITHIN-TSIRELSON ({scope}): Non-additive native dynamics exceed 2 without "
              f"native-record signalling, up to S* = {sstar}, within 2 sqrt 2; S* (O-site) = {ssite}.")
    elif sstar > 2:
        print(f"VERDICT EXCEEDS-BEYOND-TSIRELSON ({scope}): reach {sstar} > 2 sqrt 2; S* (O-site) = {ssite}.")
    else:
        print(f"VERDICT UNDECIDED: S* = {sstar} below 2 is not a measurement of the bound")
    return 0 if not nl.FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
