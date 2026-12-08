"""Finite check: intersection of the images of two sites on the time-t slice of the ring update.

For coefficients Z/m and an L-site ring, the image of site i at time t is
{b * tau_i u(t+1) - a * tau_i u(t) : a, b in Z/m}, with u(0) = 0, u(1) = delta_0 and
u(n+2) = A u(n+1) - u(n). For each pair of sites, the script counts the times t < 200 at which
the two images share a nonzero vector. The adjacent pair {0, -1} is the pair of the kernel theorem
adjacent_images_trivial; the same-parity pair {0, 2} is the countercontrol.
"""


def run(m, L, sites, tmax=200):
    def A(f):
        return tuple((f[(j - 1) % L] + f[(j + 1) % L]) % m for j in range(L))

    def tau(i, f):
        return tuple(f[(j - i) % L] for j in range(L))

    u = [tuple([0] * L), tuple([1] + [0] * (L - 1))]
    while len(u) < tmax + 3:
        u.append(tuple((x - y) % m for x, y in zip(A(u[-1]), u[-2])))
    n = 0
    for t in range(tmax):
        common = None
        for i in sites:
            S = {tuple((b * x - a * y) % m for x, y in zip(tau(i, u[t + 1]), tau(i, u[t])))
                 for a in range(m) for b in range(m)}
            common = S if common is None else common & S
        if any(any(g) for g in common):
            n += 1
    return n


for m in (3, 4, 9, 5):
    for L in (4, 6, 8, 10):
        print(m, L, "adjacent pair {0,-1}: times with nonzero intersection:", run(m, L, [0, L - 1]),
              "| pair {0,2}:", run(m, L, [0, 2]))
