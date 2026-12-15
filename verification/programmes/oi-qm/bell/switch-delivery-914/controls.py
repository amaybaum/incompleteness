"""Execute exactly the twelve controls and the specified synthetic tests."""
from ring import (BITS, CUBE, EMPTY, SITES, chain, compare, diff, digits, early,
                  factors, fingerprint, finish, lift, paths, product, run, save_json,
                  single_read, start, trace_table, vector)


def classifier_controls():
    tests = {}
    for name, fn, expected in (
        ("S", lambda i, j: i, ("S", True, False, False)),
        ("N", lambda i, j: j, ("N", False, True, False)),
        ("OR", lambda i, j: i | j, ("SN", False, True, True)),
        ("constant", lambda i, j: 0, ("-", False, False, False)),
    ):
        cube = [(0, fn(i, j)) for i, j, k in CUBE]
        f = factors(cube)
        assert (f["active"], f["switch_only"], f["competitor"], f["redundant"]) == expected
        assert f["N"] == (name in ("N", "OR")) and not f["R"]
        assert f["moves"] == (name != "constant")
        assert f["transfer"] == (name in ("S", "OR"))
        tests[name] = [cube, f]

    def show(x, y, expect):
        decision, left, right, gaps, common = compare(x, y)
        assert decision == expect
        return dict(x=x, y=y, decision=decision, shared=common,
                    atoms=[[k, left.get(k, []), right.get(k, []), gaps[k]] for k in gaps])

    p = [(r, r) for r in BITS]
    q = [(r, 1 - r) for r in BITS]
    tests["joint"] = show(p, q, "D")
    tests["same"] = show(p, p, "E")
    tests["separate"] = [show([t[i] for t in p], [t[i] for t in q], "E") for i in BITS]
    tests["full"] = show([0, 1], [1, 2], "S")
    assert tests["full"]["shared"] == [1]
    tests["parity"] = show([a % 2 for a in (0, 1)], [a % 2 for a in (1, 2)], "E")
    return tests


def main():
    t0 = start(6)
    traces = {}
    result = {"synthetic": classifier_controls(), "contact": {}, "screen": []}
    for s, n in product(BITS, repeat=2):
        name = "T" + digits((s, n))
        a = traces[name] = run(name, 3, 11, EMPTY, vector({16: s, 15: n}))
        p, left, near, index, payload, out = a.read(3, 14)
        assert (p, left, near) == (0, 0, n)
        assert index == (15 if n else 16)
        assert a.pair(4, 14) == (0, s | n) and payload == out
        sham = single_read(a.p[3], a.c[3], 14, index)
        flip = single_read(a.p[3], a.c[3], 14, 31 - index)
        assert sham == (payload, out)
        assert flip == ((s, s) if n else (n, n))
        if (s, n) == (1, 0):
            assert flip == (0, 0) and sham == (1, 1)
        if (s, n) == (1, 1):
            assert flip == sham == (1, 1)
        result["contact"][name] = dict(row=a.read(3, 14), sham=sham, flip=flip)

    for s in BITS:
        name = "H" + str(s)
        a = traces[name] = run(name, 3, 11, vector({40: 1}), vector({16: s}))
        b = traces["T" + str(s) + "0"]
        assert a.read(3, 14) == b.read(3, 14)
        assert all(a.pair(t, 0) == b.pair(t, 0) for t in range(3, 12))
        assert all(a.read(3 + k, 14 - 2 * k) == b.read(3 + k, 14 - 2 * k) for k in range(8))
    for first, second in (("T00", "T10"), ("H0", "H1")):
        a, b = traces[first], traces[second]
        data = chain(a, b, 3)
        assert data == ("11111111", True, True, True)
        route = paths(a, b, 16, 1, 16, 3, 0, 11, changes=True)
        assert route == ("-", "FFFFFFFF")
        assert early(16, 3, 0, 11)
        result[first + "-" + second] = dict(chain=data, path=route,
                                             Bob=[a.pair(11, 0), b.pair(11, 0)])

    for a, b in product(BITS, repeat=2):
        name = "G" + digits((a, b))
        traces[name] = run(name, 4, 11, EMPTY, vector({16: a, 0: b}))
    for fixed in BITS:
        for src, dst, names in (
            (16, 0, ("G0" + str(fixed), "G1" + str(fixed))),
            (0, 16, ("G" + str(fixed) + "0", "G" + str(fixed) + "1")),
        ):
            a, b = (traces[n] for n in names)
            assert early(src, 4, dst, 11) and not lift(src, dst, 7)
            assert all(a.pair(t, dst) == b.pair(t, dst) for t in range(4, 12))
            for u, v in ((a, b), (b, a)):
                assert paths(u, v, src, 1, src, 4, dst, 11) == ("-", "-")
            result["screen"].append([names, src, dst, a.pair(11, dst), b.pair(11, dst)])

    for s in BITS:
        name = "B" + str(s)
        traces[name] = run(name, 0, 18, vector({0: -s}), EMPTY)
    a, b = traces["B0"], traces["B1"]
    assert all(a.c[t] == a.p[t] == EMPTY for t in range(19))
    actual = []
    for i in range(18):
        t = i + 1
        assert all(diff(a, b, r, i)[1] == 0 for r in range(t))
        assert diff(a, b, t, i) == (0, 1)
        left = b.read(t - 1, i)
        if i:
            assert left[1] == 1 and left[4] == left[0] == 0
        else:
            assert left[0] == 3 and left[1] == left[4] == 0
        assert not early(0, 1, i, t)
        actual.append([i, t, left])
    assert not early(0, 0, 16, 16) and early(0, 0, 16, 15)
    assert not early(0, 1, 16, 17) and early(0, 1, 16, 16)
    assert not early(0, 1, 15, 16)
    route = paths(b, a, 0, 0, 0, 1, 16, 17, changes=True)
    assert route == ("-", "D" + "L" * 16)
    assert paths(b, a, 0, 0, 0, 1, 16, 17, avoid=1) == ("-", "-")
    result["ordinary"] = dict(front=actual, path=route, launch_bound=16,
                              first_current_bound=17, port_pairs=[b.pair(t, 16) for t in range(19)])

    steps = sum(tr.last - tr.first for tr in traces.values())
    assert len(traces) == 12 and steps == 112
    result.update(count=len(traces), inversions=steps, checked_reads=steps * len(SITES),
                  collection_sha256=fingerprint(traces), controls="PASS")
    outputs = [trace_table("control-traces.tsv", traces), save_json("controls.json", result)]
    finish(t0, outputs)


if __name__ == "__main__":
    main()
