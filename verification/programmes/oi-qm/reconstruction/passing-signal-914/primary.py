"""Evaluate exactly the registered family, with no alternative preparations."""
from itertools import product
from pathlib import Path

import study as s
from domain import INPUTS, A, starts, save, report


def name_events(tr):
    return "|".join("%d/%+d" % e for e in starts(tr, A)) or "-"


def table(params, runs, decisions, reads):
    header = ("n", "d", "q", "r", "slots", "sites", "completed", "firstFailure",
              "actPlus", "actMinus", "actVacant", "disabledHBA", "wideMismatchCount",
              "window", "clockFree", "read", "acts", "noDActs", "disabledActs")
    lines = ["\t".join(header)]
    for p in params:
        item = decisions[p]
        _, no_d, off, _ = s.family(p)
        fields = (*p, *item["initial"], item["completed"],
                  item["failure"][1] if item["failure"] else "pass",
                  *(name_events(runs[p][x]) for x in INPUTS),
                  "different" if item["disabledMismatch"] else "equal",
                  len(item["wideChanges"]),
                  reads[p]["window"][0] if reads[p]["window"] else "pass",
                  int(reads[p]["clockFree"]),
                  reads[p]["read"][0] if reads[p]["read"] else "pass",
                  int(not reads[p]["acts"]), int(not reads[no_d]["acts"]),
                  sum(len(starts(runs[off][x], A)) for x in INPUTS))
        lines.append("\t".join(map(str, fields)))
    Path("designs.tsv").write_text("\n".join(lines)+"\n", encoding="ascii")


def named(data):
    return {s.line(k): v for k, v in data.items()}


def main():
    s.control_gate()
    params = sorted(product((1, 2), (-1, 1), (0, 2, 4), (-1, 1)), key=s.price_order)
    cases = sorted({case for p in params for case in s.family(p)})
    assert len(params) == 24 and len(cases) == 42
    ledger, records, runs = {}, [], {}
    for k in cases:
        runs[k] = s.triplet(ledger, k)
        s.add_registry(records, k, runs[k])
    assert len(ledger) == 126
    save("base.json", ledger)

    waves, reads, routes, decisions, cones = {}, {}, {}, {}, {}
    for n in (1, 2):
        free = runs[n, 0, -1, 0]
        assert all(not s.support(cut) for cut in free[0])
        waves[n] = dict(source=s.emission(n, free), clearance=s.distances(free))
    for p in cases:
        _, nd, _, src = s.family(p)
        free = runs[src]
        reads[p] = s.reader_statistics(p, runs[p], free)
        if p[1]:
            routes[p] = s.current_path_report(p, runs[p], free, runs[nd])
        if p in params:
            reads[p]["residual"] = s.other_records(runs[p])
            cones[p] = s.opportunities(runs[p])
    for p in params:
        decisions[p] = s.primary_decision(p, runs, reads, routes, ledger, records)
    selected = min(params, key=lambda p: (-decisions[p]["completed"], *s.price_order(p)))
    winners = [p for p in params if not decisions[p]["failure"]]
    assert len(ledger) == len(records) == 126+sum(len(v["edits"]) for v in decisions.values())
    assert len(ledger) <= 366
    table(params, runs, decisions, reads)
    # Only the added histories carry edit keys.
    save("edits.json", {k: v for k, v in ledger.items() if not k.endswith(",base")})
    save("assessment.json", dict(designs=named(decisions), selected=selected, winners=winners))
    save("observations.json", named(reads))
    save("contacts.json", named(routes))
    save("emission.json", waves)
    save("phases.json", s.phase_pairs(params, runs, decisions))
    save("ancestors.json", named(cones))
    save("local.json", s.registry(records))
    report(primary=len(ledger), witnesses=len(winners), selected=selected,
           completed=decisions[selected]["completed"])


if __name__ == "__main__":
    main()
