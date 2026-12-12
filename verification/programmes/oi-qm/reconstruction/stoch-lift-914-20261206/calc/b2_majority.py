"""B2, finite computation: the second-order majority rule on Z^3 with records on 2Z^3.

Rule: u(t+1)_j = maj(u(t) on the six neighbours of j) xor u(t-1)_j, maj = "at least 4 of 6".
The same formula runs the rule backward. Configurations here have finite support and are
simulated exactly on a periodic box large enough that the support never wraps (checked).

Default mode verifies two witness pairs against the all-zero history A (records 0, u(1)_0 = 0):
  B4  : every bit on 2Z^3 is 0 at ticks 0..-4 (nonzero at -5), and u(1)_0 = 1;
  B12 : every bit on 2Z^3 is 0 at ticks 0..-12 (nonzero at -13), and u(1)_0 = 1.
Records vanish on all of 2Z^3, so each pair refutes FutureBitDetermined for every radius at
the stated depth. Nothing is computed about larger depths.
It also verifies OSC120: a pair of odd-sublattice configurations in {-2,...,2}^3 whose pair state
first recurs after exactly 120 ticks, with no bit on 2Z^3 set at any tick of the period and some
site triggered (so it is not a period-2 history). Since the pair map is a bijection, the history
is periodic for all time and never sets a bit on 2Z^3.

--survey SEED TRIALS T: random odd-sublattice seeds, classified by whether some bit on 2Z^3
becomes nonzero within T ticks, the pair (u(t), u(t+1)) repeats first, or neither.
"""
import sys
import numpy as np

K = 4
N, C = 48, 24

def nbsum(u):
    s = np.zeros(u.shape, dtype=np.int8)
    for ax in range(3):
        s += np.roll(u, 1, ax)
        s += np.roll(u, -1, ax)
    return s

def step(u, w):
    return ((nbsum(u) >= K).astype(np.int8)) ^ w

IDX = np.indices((N, N, N)) - C
EVEN = (IDX[0] % 2 == 0) & (IDX[1] % 2 == 0) & (IDX[2] % 2 == 0)
RIM = (np.abs(IDX) >= C - 2).any(0)

def cfg(points):
    u = np.zeros((N, N, N), np.int8)
    for p in points:
        u[tuple(np.array(p) + C)] = 1
    return u

def check(u0, um1, depth):
    """Return (u(1)_0, first past tick with a nonzero bit on 2Z^3) for the history (u0, um1)."""
    fut = step(u0, um1)[C, C, C]
    x, y = u0, um1          # (u(-k), u(-k-1)) with k = 0
    k = 0
    while True:
        assert not np.any(x & RIM), "support reached the box rim"
        if np.any(x[EVEN]):
            return int(fut), -k
        x, y = y, step(y, x)
        k += 1
        if k > depth + 5:
            return int(fut), None

def units(dims):
    out = []
    for a in dims:
        for s in (1, -1):
            v = [0, 0, 0]; v[a] = s; out.append(v)
    return out

B4_0 = units(range(3))                                   # the six face sites of the origin
B4_1 = [[sa if i == a else sb if i == b else 0 for i in range(3)]
        for a in range(3) for b in range(a + 1, 3) for sa in (1, -1) for sb in (1, -1)]  # 12 edge sites
B12_0 = [[-1,-1,-1],[-1,-1,1],[-1,0,-1],[-1,0,0],[-1,0,1],[-1,1,-1],[0,-1,-1],[0,-1,0],
         [0,-1,1],[0,0,-1],[0,1,1],[1,-1,-1],[1,-1,1],[1,0,0],[1,1,1]]
B12_1 = [[-1,0,-1],[-1,0,1],[-1,1,-1],[-1,1,0],[0,-1,1],[0,1,-1],[0,1,0],[1,-1,0],
         [1,0,-1],[1,0,1],[1,1,-1],[1,1,0]]

OSC120_0 = [[-2,-1,-2],[-2,-1,-1],[-2,-1,0],[-2,-1,1],[-2,0,1],[-1,-2,-1],[-1,-2,0],[-1,-2,1],
            [-1,-1,-1],[-1,-1,1],[-1,-1,2],[-1,0,-1],[-1,0,0],[-1,1,-1],[-1,1,0],[-1,1,1],[-1,1,2],
            [-1,2,-2],[-1,2,0],[-1,2,1],[0,-2,1],[0,-1,-1],[0,-1,2],[0,1,-2],[0,1,-1],[0,2,1],
            [1,-2,-2],[1,-2,2],[1,-1,1],[1,-1,2],[1,0,-2],[1,0,2],[1,1,-2],[1,1,-1],[2,-2,1],
            [2,-1,2],[2,1,-1],[2,1,0]]
OSC120_1 = [[-2,-2,-1],[-2,0,-1],[-2,1,-1],[-2,1,0],[-2,1,1],[-2,1,2],[-2,2,1],[-1,-2,-1],
            [-1,-2,2],[-1,-1,-1],[-1,0,-2],[-1,0,-1],[-1,0,2],[-1,1,0],[-1,2,-1],[0,-2,1],
            [0,0,-1],[1,-2,0],[1,-2,1],[1,-2,2],[1,-1,0],[1,0,-1],[1,0,1],[1,0,2],[1,1,-1],
            [1,1,1],[1,1,2],[1,2,0],[1,2,1],[2,-2,1],[2,-1,-1],[2,-1,2],[2,0,-1],[2,1,-1],
            [2,1,0],[2,1,1],[2,1,2],[2,2,-1]]

def check_osc(a, b, period):
    """Exact: first recurrence of the pair state at `period`, no bit on 2Z^3 in the period,
    support inside {-2,...,2}^3, and some site triggered in the period."""
    x, y = cfg(a), cfg(b)
    x0, y0 = x.copy(), y.copy()
    inner = (np.abs(IDX) <= 2).all(0)
    trig = False
    for t in range(1, period + 1):
        if np.any(x[EVEN]) or np.any(x & ~inner):
            return False
        trig |= bool(np.any(nbsum(x) >= K))
        x, y = step(x, y), x
        if np.array_equal(x, x0) and np.array_equal(y, y0):
            return t == period and trig
    return False

def survey(seed, trials, T):
    rng = np.random.default_rng(seed)
    counts = {"even": 0, "repeat": 0, "neither": 0}
    for _ in range(trials):
        r = int(rng.integers(1, 4)); dens = rng.uniform(0.15, 0.8)
        box = (np.abs(IDX) <= r).all(0)
        x = ((rng.random((N, N, N)) < dens) & box & ~EVEN).astype(np.int8)
        y = ((rng.random((N, N, N)) < dens) & box & ~EVEN).astype(np.int8)
        seen = set(); res = "neither"
        for _t in range(T):
            z = step(x, y)
            assert not np.any(z & RIM)
            if np.any(z[EVEN]):
                res = "even"; break
            key = (x.tobytes(), z.tobytes())
            if key in seen:
                res = "repeat"; break
            seen.add(key); y, x = x, z
        counts[res] += 1
    return counts

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--survey":
        print(survey(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])))
        sys.exit(0)
    ok = True
    for name, a, b, depth in (("B4", B4_0, B4_1, 4), ("B12", B12_0, B12_1, 12)):
        u0, um1 = cfg(a), cfg(b)
        assert not np.any(u0[EVEN]) and not np.any(um1[EVEN])
        fut, first = check(u0, um1, depth)
        good = fut == 1 and first == -(depth + 1)
        ok &= good
        print("%s: u(1)_0 = %d; records on 2Z^3 zero at ticks 0..-%d, first nonzero at tick %s: %s"
              % (name, fut, depth, first, "PASS" if good else "FAIL"))
    osc = check_osc(OSC120_0, OSC120_1, 120)
    ok &= osc
    print("OSC120: least period 120, no bit on 2Z^3, triggered sites present:", "PASS" if osc else "FAIL")
    print("control: all-zero history gives u(1)_0 =", check(cfg([]), cfg([]), 0)[0])
    # control: the simulator is exactly reversible (20 ticks forward, then 20 back)
    x, y = cfg(B12_0), cfg(B12_1)
    for _ in range(20):
        x, y = step(x, y), x
    x, y = y, x
    for _ in range(20):
        x, y = step(x, y), x
    rev = np.array_equal(y, cfg(B12_0)) and np.array_equal(x, cfg(B12_1))
    ok &= rev
    print("control: reversibility over 20 ticks:", "PASS" if rev else "FAIL")
    sys.exit(0 if ok else 1)
