"""DIST-1 verdict lines, generated from dist1_main.json, dist1_armB8.json and dist1_torusA.json
under the preregistered decision rule (PLAN.md section 6).  Prints nothing but the inputs and
'withheld' unless every control is green.

Run from this directory after the three computations:  python3 dist1_verdict.py > dist1_verdict.txt
"""
import json

CONTROLS = ("K-HEL", "K-SPEK", "K-CONT", "K-NONLIN", "K-BB", "K-SITE")


def load(name):
    with open(name) as fh:
        return json.load(fh)


def summary(labels):
    """'sufficient' when every case is; otherwise the incompatibility labels with counts."""
    total = sum(labels.values())
    if set(labels) == {"sufficient"}:
        return "sufficient (%d of %d cases)" % (total, total)
    parts = ["%s %d" % (k, v) for k, v in sorted(labels.items())]
    if "incompatible-pairing" in labels:
        head = "incompatible-pairing"
    elif "incompatible-capacity" in labels:
        head = "incompatible-capacity"
    else:
        head = "open"
    return "%s (of %d cases: %s)" % (head, total, ", ".join(parts))


def main():
    m = load("dist1_main.json")
    b8 = load("dist1_armB8.json")
    ta = load("dist1_torusA.json")
    ctl = m["controls"]
    for k in CONTROLS:
        print("control %s: %s" % (k, "green" if ctl.get(k) else "RED"))
    if not all(ctl.get(k) for k in CONTROLS):
        print("VERDICT withheld: a control is not green")
        return
    d0_ok = all(r["bad_protocols"] == 0 and r["bad_hulls"] == 0 for r in m["d0"])
    print("D0: %s" % ("proved (kernel lemmas for each step, assembled on paper in RESULT.md); "
                      "exhaustive check at q=3, rings L=4,5,6 consistent" if d0_ok
                      else "exhaustive check contradicts D0: see dist1_main.json"))
    # merge the ring rows: L = 8, q = 3 arm B comes from dist1_armB8.json
    rows = [r for r in m["d1"]]
    b8map = {tuple(r["E"]): r["armB"] for r in b8["d1"]}
    for r in rows:
        if r["geometry"] == "ring" and r["q"] == 3 and r["L"] == 8:
            r["armB"] = b8map[tuple(r["E"])]
    groups = {}
    identity = True
    for r in rows:
        if r["geometry"] != "ring":
            continue
        key = ("ring", r["q"], r["L"], len(r["E"]))
        g = groups.setdefault(key, {"A": {}, "B": {}, "B_done": True, "transA": 0, "n": 0})
        g["n"] += 1
        g["A"][r["armA"]["label"]] = g["A"].get(r["armA"]["label"], 0) + 1
        g["transA"] += 1 if r["armA"]["transparent"] else 0
        if "armB" in r:
            identity &= r["armB"]["identity"]
            for k, v in r["armB"]["stats"].items():
                lab = k.split("|")[0]
                g["B"][lab] = g["B"].get(lab, 0) + v
        else:
            g["B_done"] = False
    for key in sorted(groups):
        g = groups[key]
        _, q, L, ne = key
        print("D1 ring q=%d L=%d |E|=%d, arm A: %s; R's pair transparent at %d of %d positions"
              % (q, L, ne, summary(g["A"]), g["transA"], g["n"]))
        if g["B_done"]:
            print("D1 ring q=%d L=%d |E|=%d, arm B (H-ISO-loc, every maximal law, each (position, "
                  "law) a case): %s" % (q, L, ne, summary(g["B"])))
        else:
            print("D1 ring q=%d L=%d |E|=%d, arm B: open (the %d^%d maximal laws per position were "
                  "not enumerated within the computation budget)" % (q, L, ne, q + 1, L - 1 - ne))
    tg = {}
    for r in ta["d1"]:
        ne = len(r["E"])
        g = tg.setdefault(ne, {"A": {}, "trans": 0, "n": 0})
        g["n"] += 1
        g["A"][r["armA"]["label"]] = g["A"].get(r["armA"]["label"], 0) + 1
        g["trans"] += 1 if r["armA"]["transparent"] else 0
    for ne in sorted(tg):
        g = tg[ne]
        print("D1 torus q=3 d=2 L=5 |E|=%d, arm A: %s; R's pair transparent at %d of %d positions"
              % (ne, summary(g["A"]), g["trans"], g["n"]))
    tB = [r for r in m["d1"] if r["geometry"] == "torus"]
    labs = {}
    for r in tB:
        identity &= r["armB"]["identity"]
        for k, v in r["armB"]["stats"].items():
            labs[k.split("|")[0]] = labs.get(k.split("|")[0], 0) + v
    print("D1 torus q=3 d=2 L=5, arm B: open (sampled only: %d (position, law) cases at %d positions, "
          "all %s; the 4^23 and 4^22 maximal laws per position were not enumerated)"
          % (sum(labs.values()), len(tB), "/".join(sorted(labs))))
    print("complement identity on every insufficient arm-B law computed: %s" % identity)


if __name__ == "__main__":
    main()
