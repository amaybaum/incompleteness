import numpy as np
rng = np.random.default_rng(77)
def run(d, L, law, seeds, q=2 ** 16):
    c = []
    for s in range(seeds):
        sh = (L,) * d
        if law == "angle":
            y = rng.uniform(0, 2 * np.pi, sh); x = rng.uniform(0, 2 * np.pi, sh)
        else:
            y = rng.integers(0, q, sh); x = rng.integers(0, q, sh)
        h = [y, x]
        for t in range(3):
            if law == "angle":
                e = np.exp(1j * h[-1]); z = sum(np.roll(e, 1, j) + np.roll(e, -1, j) for j in range(d))
                h.append(2 * np.angle(z) - h[-2])
            else:
                z = sum(np.roll(h[-1], 1, j) + np.roll(h[-1], -1, j) for j in range(d)); h.append((z - h[-2]) % q)
        f = 1 if law == "angle" else 2 * np.pi / q
        c.append(np.mean(np.exp(1j * f * (h[4] - 2 * h[2] + h[0]))))
    c = np.array(c); return c.mean(), c.std() / np.sqrt(seeds)
for d, L, S in ((2, 1024, 10), (3, 96, 5)):
    print(d, "angle", *run(d, L, "angle", S), "| linear control", *run(d, L, "lin", S))
