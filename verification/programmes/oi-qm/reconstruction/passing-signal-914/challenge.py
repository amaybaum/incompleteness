"""Two reserved release changes and the one fixed-wiring comparator."""
import hashlib
import json
from pathlib import Path

import study as s
from domain import (
    INPUTS, SIGNS, WIRE, HOLD, READ, B, A, ZONE, starts, project, pair,
    output, report, save,
)


def forecast_sample(runs):
    return {x: dict(holder=[project(tr[t], HOLD) for t in (7, 8, 9)],
                    bridge=starts(tr, B), acts=starts(tr, A),
                    actuator=[project(state, tuple(A.values())) for state in tr])
            for x, tr in runs.items()}


def arrival(runs):
    """First changed current on each named layer, then at each H."""
    rows = {}
    for x in SIGNS:
        def delta(t, p):
            return s.current(runs[x], t, p) != s.current(runs[0], t, p)
        layer = [next((t for t in range(14)
                       if any(sum(p) == k and delta(t, p)
                              for p in runs[x][t][1].keys() | runs[0][t][1].keys())),
                      None) for k in (1, 2, 3)]
        holder = [next((t for t in range(14) if delta(t, p)), None) for p in HOLD]
        rows[x] = dict(layers=layer, H=holder)
    return rows


def trial(p, source, ledger, records, variant):
    runs, free = (s.triplet(ledger, k, variant) for k in (p, source))
    for k, histories in ((p, runs), (source, free)):
        s.add_registry(records, k, histories, variant)
    return dict(booking=forecast_sample(runs), freeArrival=arrival(free),
                actualArrival=arrival(runs), clearance=s.distances(free),
                read=s.reader_statistics(p, runs, free),
                residual=s.other_records(runs), cones=s.opportunities(runs))


def prior_projection(prior, p):
    """Compare the relay equations on already recorded Q inputs.

    Equality at all four modified sites implies full equality by induction.
    Return only the named Q local pairs for the free-field window check.
    """
    sites = [tuple(v) for v in prior["sites"]]
    assert set(sites) >= set(ZONE)
    samples, first = {}, {}
    for x in INPUTS:
        indices = prior["words"][s.key(p, x)]
        cuts = []
        for t in range(13):
            a, b = {}, {}
            for i, site in enumerate(sites):
                row = prior["rows"][indices[t*len(sites)+i]]
                assert row[10] == row[11]
                if row[6]:
                    a[site] = row[6]
                if row[7]:
                    b[site] = row[7]
                if site in WIRE and x not in first:
                    y = output(site, row[:7], True)
                    if y != row[11]:
                        first[x] = [t+1, site, row[:7], row[11], y]
            cuts.append((a, b))
        samples[x] = cuts
    return first, samples


def compare(p, primary, ledger, records):
    q_data = json.loads(Path("local.json").read_bytes())
    q_book = json.loads(Path("base.json").read_bytes())
    _, no_d, off, source = s.family(p)
    free_difference, q_region = prior_projection(q_data, source)
    # Never add a fourth relay triplet. If the Q reference breaks, report
    # the mismatch and withhold attribution of free clearance to the relay.
    free = None if free_difference else q_region
    info = dict(freeDifference=free_difference, cases={})
    histories = {}
    for params in (p, no_d, off):
        runs = s.triplet(ledger, params, relay=True)
        s.add_registry(records, params, runs, relay=True)
        histories[params] = runs
        different, _ = prior_projection(q_data, params)
        for x in INPUTS:
            relay_sha = ledger[s.key(params, x, relay=True)]["sha256"]
            assert (relay_sha != q_book[s.key(params, x)]["sha256"]) == (x in different)
        stats = s.reader_statistics(params, runs, free, relay=True)
        info["cases"][s.line(params)] = dict(firstDelta=different, read=stats,
                                             booking=forecast_sample(runs),
                                             residual=s.other_records(runs),
                                             arrival=arrival(runs))
    runs, disabled = histories[p], histories[off]
    info["disabledMismatch"] = s.reader_match(runs, disabled)
    info["wideChanges"] = s.wide_match(runs, disabled)
    info["cones"] = s.opportunities(runs)
    if primary["edits"]:
        info["edits"] = s.counterfactuals(p, runs, ledger, records, relay=True)
    else:
        info["edits"] = {}
    return info


def main():
    s.control_gate()
    forecast = Path("PREDICTION.md").read_bytes()
    chosen = json.loads(Path("assessment.json").read_bytes())
    p = tuple(chosen["selected"])
    assert s.line(p).encode() in forecast
    ledger, records = {}, []
    tests = {}
    for variant in ("front", "delay"):
        tests[variant] = trial(p, s.family(p)[3], ledger, records, variant)
    assert len(ledger) == 12
    primary = chosen["designs"][s.line(p)]
    relay = compare(p, primary, ledger, records)
    assert len(ledger) == len(records) == 21+len(primary["edits"]) <= 31
    save("challenge-local.json", s.registry(records))
    save("challenge.json", dict(selected=p, histories=ledger, releases=tests, relay=relay,
                                forecastSha256=hashlib.sha256(forecast).hexdigest()))
    report(reserved=len(ledger), selected=p)


if __name__ == "__main__":
    main()
