#!/usr/bin/env python3
"""R-SEL D4 (K9): apply the frozen decision rule of 01-R-SEL-PLAN.md to the records.

Reads results/r-sel-classification.json (D1, D2, fragment placements), results/r-sel-c1.json and
results/r-sel-c2-*.json; prints the outcome text and writes results/r-sel-outcome.json.
Exit: 0 = an outcome other than Incomplete, for both the unlabelled case and the T1 variant;
3 = Incomplete in at least one; 2 = C1 void (a red control); 1 = a record is missing.
"""
import json
import os
import sys
from collections import Counter
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.join(HERE, "results")


def load(name):
    with open(os.path.join(R, name)) as fh:
        return json.load(fh)


def above_tsirelson_pom(c2):
    """Exact test LP_value > cos^2(pi/8) = (2+sqrt2)/4, for a completed C2 run (exit 5)."""
    if c2.get("exit_status") != 5 or "LP_value" not in c2:
        return False
    w = 4 * Fraction(c2["LP_value"]) - 2
    return w > 0 and w * w > 2


def main():
    cls, c1 = load("r-sel-classification.json"), load("r-sel-c1.json")
    if c1.get("red_controls") or c1.get("exit_status") not in (0, 4):
        print("C1 void: D3 proceeds without it; the n=7, Sigma=4 layout is Incomplete")
        c1_ok = False
    else:
        c1_ok = True
    d1, d2 = cls["D1"], cls["D2"]
    native_proc = {"classA": d1["P1_classA"] == "forced", "envelope": d1["P1_envelope"] == "forced"}
    frags = []
    for f in cls["fragments"]:
        f = dict(f)
        if f["placement"] == "from C2":
            try:
                c2 = load(f["c2"])
                f["placement"] = ("R-B" if c2["exit_status"] == 0 or above_tsirelson_pom(c2)
                                  else "unclassified (C2 incomplete)")
                f["support"] = c2.get("verdict")
            except FileNotFoundError:
                f["placement"] = "unclassified (C2 not run)"
        if not c1_ok and "n=7, Sigma=4" in f["id"]:
            f["placement"] = "unclassified (C1 void)"
        f["counted"] = native_proc[f["procedure"]] and f["preparations"] == "P2"
        frags.append(f)

    # D2 route check for Positive: every row of a route "follows" or "conditional" (finite form,
    # or limiting form for a route with a finite-form failure).
    routes = {}
    for row, v in d2.items():
        for rt in v["routes"]:
            routes.setdefault(rt, []).append((row, v))
    limiting = {rt for rt, rows in routes.items() if any(v["finite"] == "fails" for _, v in rows)}
    route_ok = {}
    for rt, rows in routes.items():
        form = "limiting" if rt in limiting else "finite"
        route_ok[rt] = all(v.get(form, v["finite"]) in ("follows", "conditional") for _, v in rows)

    def outcome(t1):
        cf = [f for f in frags if f["counted"] and f["T1"] == t1]
        uncl = [f["id"] for f in cf if f["placement"].startswith(("unclassified", "not computed"))]
        if any(f["placement"] == "R-B" for f in cf):
            return "1 Negative (R-B finding)", uncl
        if not t1 and not d1["T1_removed_by_D1"]:
            return "Incomplete (no D1 derivation removes T1; no fragment without T1 classified)", uncl
        if not cf:
            return "Incomplete (no fragment counted)", uncl
        if uncl:
            return "Incomplete", uncl                       # an unclassified layout could give 1 or 2
        if all(f["placement"] == "R-C" for f in cf):
            return "2 Negative (classical selection)", uncl
        if any(route_ok.values()):
            return "4 Positive", uncl
        return "3 Partial", uncl

    un, un_l = outcome(False)
    t1, t1_l = outcome(True)
    env = [f for f in frags if f["procedure"] == "envelope"]
    chosen_or_supplied = [f for f in frags if not f["counted"]]
    tally = dict(sorted(Counter(v["finite"] for v in d2.values()).items()))
    out = {"schema": "r-sel-outcome/1", "D2_finite_form_tally": tally,
           "D2_unclassified_rows": sorted(k for k, v in d2.items() if v["finite"] == "unclassified"),
           "D2_unresolved_notes": {k: v["unresolved"] for k, v in d2.items() if "unresolved" in v}, "unlabelled": un, "unlabelled_unclassified": un_l,
           "T1_variant": t1, "T1_unclassified": t1_l, "routes_supporting_positive": route_ok,
           "routes_judged_in_limiting_form": sorted(limiting),
           "not_counted": [{"id": f["id"], "procedure": f["procedure"],
                            "preparations": f["preparations"], "placement": f["placement"]}
                           for f in chosen_or_supplied]}
    with open(os.path.join(R, "r-sel-outcome.json"), "w") as fh:
        json.dump(out, fh, indent=1, sort_keys=True)
        fh.write("\n")
    print("D2 finite-form tally:", tally)
    print(f"Unlabelled outcome: {un}; unclassified: {un_l or 'none'}")
    print(f"T1 variant: {t1}; unclassified: {t1_l or 'none'}")
    print("Routes supporting Positive:", {k: v for k, v in route_ok.items()},
          "| judged in limiting form:", sorted(limiting))
    for f in chosen_or_supplied:
        print(f"Not counted ({f['procedure']}, {f['preparations']}): {f['id']}: {f['placement']}")
    if not c1_ok:
        return 2
    return 3 if un.startswith("Incomplete") or t1.startswith("Incomplete") else 0


if __name__ == "__main__":
    sys.exit(main())
