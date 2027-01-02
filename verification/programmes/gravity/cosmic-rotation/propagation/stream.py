"""Check a train using the full rounded update and two local readings per lane."""
from itertools import product
import json

if not __debug__:
    raise RuntimeError("Assertions required")
S = (0, 1, 0, -1)
C = (1, 0, -1, 0)
P = (1, 0, -2, 0, 2, 0, -1)
length = 128
sites = list(product(range(4), range(4), range(length)))


def field(x, y, z):
    x = (x+1) % 4
    y = y % 4
    z = z % 4
    return ((-1)**y*((x+y) % 2)*C[z] + (-1)**z*((y+z)%4 == 1)*C[x]
            + (-1)**x*((z+x)%4 == 3)*C[y])


def launch(bits, tick, hand):
    result = {}
    for x, y, z in sites:
        h = 2 + (1, 1, -1, -1)[(tick+1)%4]*field(x, hand*y, z)
        for j, (a, b) in enumerate(bits):
            n = (3*z - tick + 16*j) % (3*length)
            if n < len(P):
                h += (-1)**tick * P[n]*(a*S[x]*C[y] + b*C[x]*S[y])
        assert 0 <= h < 8
        result[x,y,z] = h
    return result


def advance(prev, now):
    out = {}
    for x, y, z in sites:
        adj = (now[(x-1)%4,y,z] + now[(x+1)%4,y,z]
               + now[x,(y-1)%4,z] + now[x,(y+1)%4,z]
               + now[x,y,(z-1)%length] + now[x,y,(z+1)%length])
        out[x,y,z] = ((adj+1)//3 - prev[x,y,z]) % 8
    return out


def run(bits, hand):
    a, d = launch(bits,0,hand), launch(bits,1,hand)
    log = {}
    count = 0
    for t in range(2,3*18+16*(len(bits)-1)-1):
        a,d = d,advance(a,d)
        for z in range(4,19):
            log[t,z] = (d[1,0,z],d[0,1,z])
            j, r = divmod(t+2-3*z,16)
            if r == 0 and 0 <= j < len(bits):
                obs = tuple((v-w)*(-1)**(t+1)
                            for v,w in zip(log[t,z],log[t-8,z]))
                assert obs == tuple(2*b for b in bits[j])
                count += 1
    assert count == 15*len(bits)
    return count


if __name__ == '__main__':
    # Traverse every ordered pair of successive symbols
    # consecutively in a de Bruijn cycle with the first symbol repeated.
    alphabet = list(product(range(2), repeat=2))
    order = [0,0,1,0,2,0,3,1,1,2,1,3,2,2,3,3,0]
    assert len(set(zip(order,order[1:]))) == 16
    seq = [alphabet[i] for i in order]
    assert 3*length > 16*len(seq)+12
    checks = sum(run(seq,hand) for hand in (1,-1))
    print(json.dumps(dict(transitions=16, symbols=17, planes=15, reads=checks)))
