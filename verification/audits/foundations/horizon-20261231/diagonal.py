"""Independent finite cone evaluation. Same settings for the control as for the test."""
from itertools import product

def trace(q, delay, word, clip, corrupt=False):
    t = delay + len(word) - 1
    c = q - 1
    offsets = list(product(range(3), repeat=3))
    steps = [tuple(x-1 for x in v) for v in offsets if sum(abs(x-1) for x in v) == 1]
    def box(r):
        return product(range(-r, r+1), repeat=3)
    def initial(p, time):
        if max(map(abs,p)) > clip:
            return c
        k = sum(p) + time - delay
        return word[k] if 0 <= k < len(word) else c
    old, now = [{p:initial(p,k) for p in box(t)} for k in (-1,0)]
    assert all(old[p] == now[p] == c for p in now if sum(map(abs,p)) < delay)
    if corrupt:
        # Forget the last incoming layer in the current slice.
        for p in now:
            if sum(p) == t:
                now[p] = c
    log = [now[0,0,0]]
    for r in reversed(range(t)):
        nxt = {}
        for x,y,z in box(r):
            s = sum(now[x+a,y+b,z+d] for a,b,d in steps)
            nxt[x,y,z] = ((s+1)//3 - old[x,y,z]) % q
        old, now = now, nxt
        log.append(now[0,0,0])
    return tuple(log)

def check():
    cases = 0
    for q,delay,m in [(2,2,4),(3,1,3),(4,2,2),(8,2,2),(11,3,1)]:
        t = delay+m-1
        for w in product(range(q),repeat=m):
            assert trace(q,delay,w,t) == (q-1,)*delay + w
            cases += 1
        # Failing control. The last symbol cannot be produced without the last layer.
        w = (0,)*m
        assert trace(q,delay,w,t,True) == (q-1,)*delay + w[:-1] + (q-1,)
    for m in range(1,9):
        for r in range(1,10):
            assert len({tuple(w[i%r] for i in range(m))
                        for w in product(range(2),repeat=r)}) == 2**min(m,r)
    print(f"diagonal: {cases} words, 5 omitted-layer controls, 72 ring cases")

if __name__ == "__main__":
    check()
