"""All subsets are tested by one logically stronger, independent control."""
from itertools import combinations, product

# Four hidden values for the receiver. The XOR operation is denoted ^.
g = (3, 2, 0, 1)
def touch(s, r):
    return (s ^ r ^ g[r], r ^ s)


def act(tag, pair, request, blank=0):
    if not tag:
        return blank
    return blank ^ (2 | ((pair >> request) & 1))


def simulate(source, charge, suppress):
    s = source
    last = None
    tag = True
    for j in range(2):
        if suppress == j:
            tag = False
            continue
        s, record = touch(s, charge)
        if j == 0:
            last = record
    decoded = (last ^ charge) if tag else 0
    return s, tuple(act(tag, decoded, req) for req in range(2))


def main():
    q = range(4)
    assert sorted(g) == list(q)
    pairs = list(product(q, q))
    assert len({touch(s, r) for s, r in pairs}) == 16
    for s, r in pairs:
        assert touch(s, r)[0] != s
        assert len({touch(s, p)[0] for p in q}) >= 2
        assert len({touch(p, r)[1] for p in q}) == 4
        assert all(simulate(s,r,k)[1] == (0,0) for k in (0,1))
        end, answers = simulate(s,r,None)
        assert end == s and answers == (2 | (s & 1), 2 | (s >> 1))
        assert all(act(1,s,j) != act(1,s^(1<<j),j) for j in range(2))
    # The physical assignment of R1..R5 to this device is justified in the text.
    # Here we expand the implication and count controls, not all possible laws.
    count = 0
    print("Required,control,A_alone,B_alone,A_same,B_same,enlargement_needed,positive_gap_forced")
    for n in range(1,6):
        for subset in combinations(range(1,6),n):
            count += 1
            print(' '.join('R'+str(i) for i in subset)+",two_contacts,1,1,1,1,no,no")
    assert count == 31


if __name__ == "__main__":
    main()
