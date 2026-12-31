"""Finite search between H exposure and H closure. Times exclude those H's."""
OPS = {'-': None, 'TB': (0, 1), 'TE': (0, 2), 'BT': (1, 0),
       'BE': (1, 2), 'ET': (2, 0), 'EB': (2, 1)}


def moving(x):
    if x & 1:
        # q in low three bits, orientation in bit three, p coefficients in nibbles
        d = ((x >> 4) ^ (x >> 16)) & 15
        return x ^ 8 ^ (d << 4) ^ (d << 16)
    return x


def contact(x, op):
    if op is None:
        return x
    i, j = op
    if (x >> i) & 1:
        x ^= 1 << j
    return x ^ (((x >> (4+4*j)) & 15) << (4+4*i))


def inputs(h):
    return (4 + h) | 0x84210


def outputs(h):
    return inputs(h) ^ (h * 2) ^ (h << 13)


def search(rounds):
    front = {tuple(moving(inputs(h)) for h in (0, 1)): ()}
    back = {(outputs(0), outputs(1)): ()}
    sets = [front, back]
    levels = [list(front), list(back)]
    for n in range(rounds):
        k = n % 2
        here, other = sets[k], sets[1-k]
        nxt = []
        for a, b in levels[k]:
            for name, op in OPS.items():
                if k == 0:
                    z = moving(contact(a, op)), moving(contact(b, op))
                else:
                    z = contact(moving(a), op), contact(moving(b), op)
                if z in here:
                    continue
                word = here[a, b]
                here[z] = word+(name,) if k == 0 else (name,)+word
                if z in other:
                    ans = front[z]+back[z]
                    print('first meeting at total depth', n+1, *ans)
                    return ans
                nxt.append(z)
        levels[k] = nxt
        print('completed layer', k, n//2+1, 'new', len(nxt), 'total', len(here))
    return ()


if __name__ == '__main__':
    w = search(12)
    if w:
        for h in (0, 1):
            state = moving(inputs(h))
            vals = [state]
            for x in w:
                state = moving(contact(state, OPS[x]))
                vals.append(state)
            assert state == outputs(h)
            print(h, *(format(v, '05x') for v in vals))
