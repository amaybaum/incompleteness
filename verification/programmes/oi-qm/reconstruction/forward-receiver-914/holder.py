"""Original two-holder decoding at 10 and 11 on the supplied triples only."""
from itertools import combinations
import json
from pathlib import Path
import sys
from replay import (BOOK, CASES, SIGNS, SITE, changed, cost, edit, equation, inputs, load,
                    pair, prefix_code, save, starts, usage, verify_use, y)


def observe(fs, t):
    states = {x: [pair(f, t, SITE[j]["H"]) for j in SIGNS] for x, f in fs.items()}
    collisions = [(a, b) for a, b in combinations((*SIGNS, 0), 2) if states[a] == states[b]]
    return dict(states=states, equal=collisions, decodes=not collisions)


def check(root):
    data, fs = load(root)
    v = fs["vacancy"]
    output = {}
    edits = {}
    for case in CASES:
        original = {x: fs[case+str(x)] for x in SIGNS}
        original[0] = v
        assert prefix_code(original)
        arms = dict(original=original, sham={0: v}, erased={0: v})
        for x in SIGNS:
            f = original[x]
            for name, t, r, donor in (("sham", 9, "H", f), ("erased", 10, "B", v)):
                key = f"{case}{x}/{name}"
                h = edit(key, f, t, r, donor)
                arms[name][x] = h
                assert all(h[s] == f[s] for s in range(-1, t))
                if name == "sham":
                    assert h == f
                else:
                    assert changed(h, f, 10) == {SITE[x]["B"]}
                verify_use(h, x, erased=(name == "erased"))
                edits[key] = dict(starts={q: starts(h, q) for q in "BA"}, cost=cost(h, v),
                                  displaced=[pair(f, t, SITE[j][r]) for j in SIGNS])
                for a in SITE.values():
                    assert equation(inputs(h, 11, a["H"])) == y(h, 11, a["H"])
                edits[key]["holder11Inputs"] = [inputs(h, 11, SITE[j]["H"]) for j in SIGNS]
        cases = {name: {t: observe(group, t) for t in (10, 11)} for name, group in arms.items()}
        assert cases["original"] == cases["sham"]
        output[case] = cases
    assert len(BOOK) == 8 and data["attempts"] + len(BOOK) <= 96
    failures = [(c, t, a, b) for c in CASES for t in (10, 11)
                for a, b in output[c]["original"][t]["equal"]]
    if not failures:
        result = "no loss on tested cuts"
    elif failures == [("full", 11, 1, 0)] and output["full"]["erased"][11]["decodes"]:
        result = "only full positive and vacancy collide at 11, separated on erasure"
    elif any((a, b) in output[c]["erased"][t]["equal"] for c, t, a, b in failures):
        result = "a collision survives erasure"
    else:
        result = "other pattern"
    save(root/"holder.json", dict(triples=output, edits=edits, result=result, hashes=BOOK,
                                  totalAttempts=data["attempts"]+len(BOOK)))
    print(json.dumps(dict(result=result)))
    usage()


if __name__ == "__main__":
    check(Path(sys.argv[1]))
