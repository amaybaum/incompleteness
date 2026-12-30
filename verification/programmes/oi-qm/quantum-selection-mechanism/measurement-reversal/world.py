"""Exact small checks for a radius-one scattering and shift law."""
from fractions import Fraction
from itertools import product

D, J = 6, 3


def tick(tags, state, base, coin):
    """Enumerated runs have at most one noisy arrival on any tick."""
    u, belt, right, left = map(list, state)
    for i, tag in enumerate(tags):
        if tag == "M":
            right[i], left[i] = left[i], right[i]
        elif tag == "J":
            u[i] ^= belt[i]
        elif tag == "Q":
            j = (i + 1) % len(tags)
            triggered = (state[2][i - 1] is None) != (state[2][i] is None)
            if triggered and tags[j] in "ANPT" and state[0][j]:
                u[i] ^= 1
        elif tag != "I":
            for lane in (right, left):
                if lane[i] is None:
                    continue
                b, c = lane[i]
                if tag == "S":
                    u[i], b = b, u[i]
                elif tag == "E":
                    u[i] ^= b
                elif tag == "F":
                    u[i] ^= c
                else:
                    assert tag in "ANPT"
                    if lane is right:
                        if tag == "A":
                            u[i] = (u[i] + b) % base
                        elif tag == "P":
                            u[i] = b
                        else:
                            u[i] ^= b ^ coin
                    c ^= int(u[i] != 0)
                    if lane is left and tag == "T":
                        u[i], belt[i] = belt[i], u[i]
                lane[i] = (b, c)
    return (u, belt[-1:] + belt[:-1], right[-1:] + right[:-1],
            left[1:] + left[:1])


def start(mode, x, e=0, a=0, f=0, g=0, b=0, c=0, size=12, detector=False):
    tags = ("MSE" + mode + "FFM" + ("J" if detector else "")).ljust(size, "I")
    u = [0, x, e, a, f, g] + [0] * (size - 6)
    right = [None] * size
    right[1] = (b, c)
    return tags, (u, [0] * size, right, [None] * size)


def cycle(tags, state, base=2, coin=0):
    history = [state]
    for _ in range(2 * D):
        history.append(tick(tags, history[-1], base, coin))
    return history


def echoes():
    count = 0
    for mode, base in (("A", 2), ("A", 4), ("N", 2), ("P", 2)):
        for a, n in product(range(base), range(2 if mode == "N" else 1)):
            for x, e, f, g, b, c in product(range(2), repeat=6):
                tags, init = start(mode, x, e, a, f, g, b, c)
                states = cycle(tags, init, base, n)
                value = {"A": (a + x) % base, "N": a ^ x ^ n, "P": x}[mode]
                toggle = c ^ int(value != 0)
                assert states[D][0][1:6] == [b, e ^ x, value, f ^ toggle, g ^ toggle]
                for t in range(D):
                    out, back = states[t], states[2 * D - 1 - t]
                    assert out[2][t + 1] == back[3][t] is not None
                    assert out[1] == back[1]
                    assert all(out[0][i] == back[0][i] for i in range(2 * D) if i != J)
                target = init[0].copy()
                target[J] = value
                assert states[-1] == (target, *init[1:])
                count += 1
    print("paired echoes", count)
    for mode, base, expected in (("A", 4, [1, 2, 3, 0]), ("P", 2, [1] * 40)):
        tags, state = start(mode, 1)
        values = []
        for _ in expected:
            state = cycle(tags, state, base)[-1]
            values.append(state[0][J])
        assert values == expected
        print(mode, len(values), "checkpoints, first four", values[:4])


def streaming():
    paths = 0
    for x, draws in product(range(2), product(range(2), repeat=5)):
        tags, init = start("T", x, size=72)
        state = init
        answers = []
        for n in draws:
            answers.insert(0, x ^ n)
            state = cycle(tags, state, coin=n)[-1]
            belt = [0] * len(tags)
            for k, bit in enumerate(answers):
                belt[2 * J + 1 + 2 * D * k] = bit
            assert state == (init[0], belt, *init[2:])
        paths += 1
    print("five-cycle tape paths", paths)
    for x, n in product(range(2), repeat=2):
        tags, init = start("T", x, detector=True)
        after = cycle(tags, init, coin=n)[-1]
        assert after[0] == init[0] and after[1][7] == x ^ n
        assert tick(tags, after, 2, 0)[0][7] == x ^ n
    print("post-return switch at site 7, tick 13 verified")


def delayed_read():
    for mode, x, n in product("ANP", range(2), range(2)):
        tags = "MSEQ" + mode + "FMIIIII"
        _, init = start(mode, x)
        first = cycle(tags, init, coin=n)
        value = x ^ n if mode == "N" else x
        final = init[0].copy()
        final[4] = value
        assert first[-1] == (final, *init[1:])
        for t in range(D):
            out, back = first[t], first[2 * D - 1 - t]
            assert out[2][t + 1] == back[3][t] is not None
            assert all(out[0][i] == back[0][i] for i in range(2 * D) if i != 4)
        second = cycle(tags, first[-1], coin=1 - n)
        assert [s[0][3] for s in second] == [0, 0, value] + [0] * 10
    print("Q reads retained archive at tick 14, clears at tick 15")


def challenge():
    # Enumerate all three-state transition matrices with entries 0, 1/2, 1.
    # Start in 0, and kill paths at their first return to 0.
    rows = [r for r in product(range(3), repeat=3) if sum(r) == 2]
    closed, other = [], []
    for matrix in product(rows, repeat=3):
        live = [1, 0, 0]
        total = Fraction(0)
        for t in range(1, 9):
            live = [0] + [sum(live[i] * matrix[i][j] for i in range(3))
                          for j in (1, 2)]
            total += Fraction(sum(live), 2 ** t)
        balanced = all(sum(col) == 2 for col in zip(*matrix))
        (closed if balanced else other).append(total)
    assert max(closed) == 2 and max(other) == 8
    print("balanced matrices", len(closed), "largest sum", max(closed))
    print("unbalanced matrices", len(other), "above two", sum(v > 2 for v in other),
          "largest sum", max(other))
    by_label = []
    for z in range(2):
        marginals = [[], []]
        for x in range(2):
            tags, state = start("A", x, a=x ^ z)
            for values, i in zip(marginals, (1, J)):
                values.append(state[0][i])
            assert cycle(tags, state)[-1][0][J] == z
        by_label.append([sorted(v) for v in marginals])
    assert by_label[0] == by_label[1]
    print("equal marginals, labels decoded 4/4")


if __name__ == "__main__":
    echoes()
    streaming()
    delayed_read()
    challenge()
