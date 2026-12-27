"""CTRL-COH-2 (#865) verdicts (plan §5), generated from measurements and proof flags over the
controls. Usage: python3 verdict.py PRIMARY.json REPLAY.json LEAN.json TDCHECK.json PROOFS.json
Window sequences never reach a label; only the proof flags of PROOFS.json do, and only when
every control is green."""
import json
import sys

RULES = ["R1", "R2", "R3"]
OPS = ["O0", "O1"]
CGS = ["occ", "sum"]
CLASSES = ["hres", "1/3", "2/3"]


def label(case, proofs, green):
    """case = (rule, O, cg, class). Returns the label text."""
    if not green:
        return "VOID"
    hits = {}
    for kind in ("VANISH", "BOUND", "APPROX-CONTINUOUS"):
        for p in proofs.get(kind, []):
            if (case[0] == p["rule"] and case[1] in p["O"] and case[2] in p["cg"]
                    and case[3] in p["classes"]):
                hits[kind] = p
    if "VANISH" in hits and "BOUND" in hits:
        return "VOID"
    if "APPROX-CONTINUOUS" in hits and "VANISH" in hits:
        return f"APPROX-CONTINUOUS (stochastic, {hits['VANISH']['sublabel']})"
    if "VANISH" in hits:
        return f"VANISH ({hits['VANISH']['sublabel']})"
    if "BOUND" in hits:
        return "BOUND (APPROX-OBSTRUCTED)"
    return "OPEN"


def k6():
    planted_seq = {"delta": ["1/2", "1/4", "1/8", "1/16"], "proof": None}
    case = ("R9", "O0", "sum", "hres")
    a = label(case, {}, True)
    b = label(case, {"VANISH": [{"rule": "R9", "O": ["O0"], "cg": ["sum"], "classes": ["hres"],
                                  "sublabel": "x"}]}, False)
    return {"decreasing_no_proof": a, "proof_over_red": b, "sequence": planted_seq["delta"],
            "green": a == "OPEN" and b == "VOID"}


def main():
    prim, rep, lean, td, proofs = (json.load(open(p)) for p in sys.argv[1:6])
    c = prim["controls"]
    controls = {"K1": c["K1"]["green"], "K2": c["K2"]["green"], "K3": rep["green"],
                "K4": all(lean[k] for k in ("C0", "C1", "C2", "C3")), "K5": c["K5"]["green"],
                "K6": k6()["green"], "K7": c["K7"]["green"], "TD-check": td["green"],
                "R3-provenance": prim["r3_crosscheck_min_delta_len6"] == "1/16"}
    green = all(controls.values())
    print("controls: " + " ".join(f"{k}={'green' if v else 'red'}" for k, v in controls.items()))
    for r in RULES:
        for o in OPS:
            labs = {(cg, cl): label((r, o, cg, cl), proofs, green) for cg in CGS for cl in CLASSES}
            vals = set(labs.values())
            if len(vals) == 1:
                print(f"{r} {o}: {vals.pop()} (both coarse-grainings; H-res and product priors)")
            else:
                for (cg, cl), v in labs.items():
                    print(f"{r} {o} {cg} {cl}: {v}")
    out = {"controls": controls, "green": green}
    json.dump(out, open("verdict.json", "w"), indent=1)


if __name__ == "__main__":
    main()
