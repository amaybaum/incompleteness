"""Reproduce small analytic controls before releasing the family."""
from domain import (O, X, Y, A, B, H, R, RV, SIGNS, INPUTS, WIRE, add, faces, g,
                    evolve, rewind, digest, parents, first_mix, check_window,
                    check_use, check_acts, commitment, starts, report, save)


def controls():
    sha = {}
    metrics = {}

    def run(key, start, horizon):
        tr = evolve(start, horizon)
        rewind(tr)
        sha[key] = digest(tr)
        return tr

    for x in SIGNS:
        tr = run("double%d" % x, ({}, {O: 2*x}), 1)
        assert tr[1] == ({O: 2*x}, dict.fromkeys(faces(O), x))
    a, b = {O: 1, add(X, Y): 1}, {X: 1, Y: 1}
    neg = lambda s: {i: -v for i, v in s.items()}
    clean = [a, {}, neg(a), neg(b), {}, b, a, {}]
    k2 = run("K2", (a, {}), 6)
    assert k2 == list(zip(clean, clean[1:]))
    opp = {O: 1, add(X, Y): -1}
    independent = [opp, {}, neg(opp), {}, opp, {}]
    assert run("opposite", (opp, {}), 4) == list(zip(independent, independent[1:]))
    low = -32768
    assert g(low) == -10923 and g(6*low) == -65536
    assert run("lowSix", ({}, dict.fromkeys(faces(O), low)), 1)[1][1].get(O, 0) == 0
    assert run("lowLag", ({O: low}, {}), 1)[1] == ({}, {O: low})

    # L4 comparison a,b,c,d (00,10,01,11). M = X, second input at 2X.
    params = (("edge", 32767, 0, 6, 2), ("sum", 0, 3, 9, 2),
              ("bypass", 0, -1, 3, 2), ("loss", 0, 1, 3, 4))
    for name, p, q, k, horizon in params:
        traces = []
        for i, (m, n) in enumerate(((p, 0), (q, 0), (p, k), (q, k))):
            state = ({X: -m} if m else {}, {add(X, X): n} if n else {})
            traces.append(run(name+str(i), state, horizon))

        def currents(t, site):
            return [tr[t][1].get(site, 0) for tr in traces]

        law = first_mix(*(parents(tr[1], O) for tr in traces))
        centre = currents(2, O)
        metrics[name] = dict(law=law, centre=centre)
        if name == "edge":
            assert law["crossings"] == -1 and law["defect"] == 21845
            assert centre == [10922, 0, -10922, 1]
        if name == "sum":
            assert centre == [0, 1, 1, 2] and law["defect"] == 0
        if name == "bypass":
            assert currents(1, X) == [0, -1, 1, 0] and centre == [0]*4
            assert currents(2, add(X, Y)) == [0, 0, 1, 0]
        if name == "loss":
            assert centre == [0, 0, 0, 1] and law["defect"] == 1
            assert currents(2, add(X, Y)) == [0, 0, 1, 1]
            assert currents(3, Y) == centre and currents(3, (-1, 0, 0)) == [0]*4
            assert currents(4, O) == [0]*4

    # Scorer fixtures are slot-consistent records, not asserted Q histories.
    # Unlisted currents (including the free field) are zero.
    def mock(x, variant="clean"):
        arrays = {t: {} for t in range(-1, 14)}
        if variant == "residual":
            arrays[6][H[1]] = 1
        elif variant != "blank":
            for j in SIGNS:
                arrays[9][R[j]] = arrays[10][RV[j]] = j
            if x:
                arrays[0][O] = x
                arrays[7][H[x]] = -x
                arrays[9][H[x]] = arrays[10][B[x]] = x
                if variant != "early":
                    arrays[11][A[x]] = x
                if variant in ("early", "duplicate"):
                    arrays[6][A[x]] = x
        tr = [(arrays[t-1], arrays[t]) for t in range(14)]
        sha[variant+str(x)] = digest(tr)
        return tr

    runs = {x: mock(x) for x in INPUTS}
    free = dict.fromkeys(INPUTS, mock(0, "blank"))
    assert not check_window(runs, free) and not check_use(runs) and not check_acts(runs)
    assert all(commitment(runs[x], x) for x in INPUTS)
    assert all(all(q in faces(k) for q in v) for k, v in WIRE.items())
    constant = dict.fromkeys(INPUTS, runs[0])
    assert check_window(constant, free)[0] == "holderCollision"
    assert check_use(constant)[0] == "wrongStart" and check_acts(constant)[0] == "acts"
    residue = free.copy()
    residue[1] = mock(1, "residual")
    assert check_window(runs, residue) == ["freeField", 7, 1, H[1], (1, 0)]
    for tag, expected in (("early", [(6, 1)]), ("duplicate", [(6, 1), (11, 1)])):
        bad = runs.copy()
        bad[1] = mock(1, tag)
        assert starts(bad[1], A) == expected
        assert check_use(bad)[0] == "earlyRead" and check_acts(bad)[0] == "acts"
    assert len(sha) == 29
    return {"histories": sha, "L4": metrics, "signedSpread": True, "K2": True,
            "boundary": True, "reversedAll22Q": True, "scorer": True}


if __name__ == "__main__":
    result = controls()
    save("controls.json", result)
    report(keys=len(result["histories"]), controls="PASS")
