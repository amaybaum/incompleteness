"""A finite pulse scanner and calibration tests under the integer rounded rule."""
import json
import numpy as np


def check(c):
    if not np.all(c):
        raise ArithmeticError("phase test failed")


def signals(n, switch, lengths, positions, t, sources, settings):
    h = 2*len(switch)
    r, q = h//2, n*h
    right, left = t-positions, t+positions
    u = np.where((0 <= right) & (right < lengths), (-right-h*sources) % q, 0)
    a = left % r
    v = np.where((0 <= left) & (left < lengths),
                 (2*left-a+h*(n//2-switch[a]+settings)) % q, 0)
    return u, v


def scanner(n, thresholds, direct):
    k = np.array(thresholds)
    r, h = len(k), 2*len(k)
    q = n*h
    check((k >= 1) & (k <= n//2))
    s, b = np.indices((n, n)).reshape(2, -1, 1)
    D, length = 12, 4*q
    pos = np.arange(-D-length-4, D+length+4)[None, :]
    for time in (-D, 1-D):
        u, v = signals(n, k, length, pos, time, s, b)
        check(np.logical_or(u == 0, v == 0))
        check(u == signals(n, k, length, pos, time, s+n, b)[0])
        check(v == signals(n, k, length, pos, time, s, b+n)[1])
        if time == -D:
            prev = u+v
        else:
            cur = u+v
    z = np.array([0, q//2])+pos.shape[1]//2
    samples = []
    for time in range(2-D, 3*q):
        total = 3*(np.roll(cur, -1, 1)+np.roll(cur, 1, 1))
        prev, cur = cur, ((total+1)//3-prev) % q
        if time >= q:
            samples.append(cur[:, z])
    raw = np.array(samples).reshape(2, n, h, n, n, 2)
    check(raw[0] == raw[1])
    check((raw[..., 0]+q//2) % q == raw[..., 1])
    cells = raw[0, ..., 0]
    frame = np.arange(n)[:, None, None, None]
    slot = np.arange(h)[None, :, None, None]
    block = frame+b.reshape(n, n)-s.reshape(n, n)+n//2-k[slot % r]
    check(cells == (slot-slot % r+h*block) % q)
    hit = (cells < q//2).astype(int)
    check(hit[:, :r] == hit[:, r:])
    check(hit == hit[:, :, 0, 0][(np.arange(n)[:, None, None]+b.reshape(n, n)
                                  -s.reshape(n, n)) % n].transpose(0, 3, 1, 2))
    f = hit[:, :r, 0, 0]
    check(f[:n//2] == (np.arange(n//2)[:, None] < k[None, :]))
    check(f[n//2:] == 1-f[:n//2])
    hist = np.bincount(signals(n, k, q, np.arange(q), 0, 0, 0)[1], minlength=q)
    check(hist == 2*(np.arange(q) % h < r))
    if direct:
        # Cubic torus. Keep the actual six directed shifts at every site.
        side = 2*q
        x, y, z0 = np.ogrid[:side, :side, :side]
        # Periodic waves at full overlap.
        def wave(t):
            l = x+y+z0
            a = (t+l) % r
            return (3*l+t-a+h*(n//2-k[a])) % q
        prev, cur = wave(-1), wave(0)
        for time in range(1, q+1):
            total = sum(np.roll(cur, j, axis=i) for i in (0, 1, 2) for j in (-1, 1))
            prev, cur = cur, ((total+1)//3-prev) % q
            check(cur == wave(time))
    return hit, hist, cells


def tests():
    rows = {}
    def run(n, ks, name, direct=False):
        hit, hist, cells = scanner(n, ks, direct)
        counts = hit[:, :len(ks), 0, 0].sum(axis=1)
        rows[name] = dict(r=len(ks), hits=counts.tolist(), raw_samples=4*n*n*n*2*len(ks))
        return hit, hist, cells
    run(4, [1, 2], "four", True)
    x, _, raw = run(6, [1, 2, 2, 3], "six")
    check(x[:, :4, 0, 0].sum(axis=1) == [4, 3, 1, 0, 1, 3])
    # All settings, same microscopic phase for both reads.
    pairs = 2*x[0, :4, :, 0]+x[2, :4, :, 0]
    def mix(i, j, weight):
        return weight*np.bincount(pairs[:, i], minlength=4)+(4-weight)*np.bincount(
            pairs[:, j], minlength=4)
    A, B = mix(0, 2, 2), mix(1, 4, 3)
    check(A == [0, 6, 6, 4])
    check(B == [2, 4, 4, 6])
    for r in (A, B):
        check(r[2]+r[3] == r[1]+r[3] == 10)
    check(abs(A-B).sum() == 8)
    rows["pairs_out_of_16"] = [A.tolist(), B.tolist()]
    z = raw[:, :, :, 0].reshape(-1, 6)
    first = z[:8]//8
    block = np.array([np.bincount(col, minlength=6) for col in first.T])
    raw_a = block[0]+block[2]
    raw_b = 3*block[1]+block[4]
    check(2*raw_a == [8, 8, 4, 0, 4, 8])
    check(raw_b == [12, 6, 2, 4, 2, 6])
    check(np.abs(2*raw_a-raw_b).sum() == 16)
    for length in (2, 3):
        words = {tuple(z[t:t+length, a]) for t in range(8) for a in range(6)}
        check((len(words) == 48) == (length == 3))
    x, ha, _ = run(8, [1, 1, 2, 2, 3, 3, 4, 4], "uniform")
    y, hb, _ = run(8, [1, 2, 2, 2, 3, 3, 3, 4], "weighted")
    check(ha == hb)
    check(x[::2].sum(axis=1)[:, 0, 0] == y[::2].sum(axis=1)[:, 0, 0])
    check(x[1, :8, 0, 0].sum() == 6 and y[1, :8, 0, 0].sum() == 7)
    # Compare fair +/- jitter to agreement of two independent phases.
    for key, row in rows.items():
        if key == "pairs_out_of_16":
            continue
        c, r = np.asarray(row["hits"]), row["r"]
        n = len(c)
        check(c == c[-np.arange(n)])
        i, j = np.indices((n, n))
        delta = r*(c[(i+j) % n]+c[(i-j) % n])-2*(c[i]*c[j]+(r-c[i])*(r-c[j]))
        row["defect"] = [int(abs(delta).max()), 2*r*r]
    check(rows["four"]["defect"][0] == rows["six"]["defect"][0] == 0)
    check(rows["uniform"]["defect"] == [16, 128])
    check(rows["weighted"]["defect"] == [4, 128])
    return rows


if __name__ == "__main__":
    print(json.dumps(tests(), sort_keys=True))
