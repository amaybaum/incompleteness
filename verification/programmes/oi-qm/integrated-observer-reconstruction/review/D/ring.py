"""Dense cyclic simulation of D. Run with python3 -B ring.py and NumPy."""
from itertools import product
import numpy as np

assert __debug__
cases = np.array(list(product((0,1),repeat=8)), dtype=np.int8)
p,m,u,v,k,j,x,y = cases.T
rows = np.arange(len(cases))


def evolve(older, now, modulus):
    z = np.zeros_like(now)
    for axis in (1,2,3):
        for step in (1,-1):
            z += np.roll(now,step,axis=axis)
    if modulus == 8:
        z = (z+1)//3
    return (z-older) & (modulus-1)


def install(modulus, remote):
    base = 3 % modulus
    a = b = np.full((len(rows),320,4,4),base,dtype=np.int8)
    for t in range(-4,remote+5):
        a,b = b,evolve(a,b,modulus)
        for L,T,left,right,switch in ((0,0,p,m,0),(0,48,u,v,x),(73,remote,k,j,y)):
            for center,bit in ((L-3,left),(L+3,right)):
                for h in range(4):
                    for offset in (-1,1):
                        if t == T-4:
                            b[:,center+offset,-h,h] += (-1)**h
                        if t == T:
                            b[:,center+offset,-h,h] -= offset*(-1)**h*(1-2*switch)
                    if t == T-3:
                        b[:,center,-h,h] += (1-bit)*(-1)**h
        b &= modulus-1
        if t == 4:
            early = b[:,0,0,0].copy()
        if t == 43:
            quiet = np.all((a[:, -7:] == base) & (b[:, -7:] == base),axis=(1,2,3))
            quiet &= np.all((a[:, :8] == base) & (b[:, :8] == base),axis=(1,2,3))
        if t == 53:
            before = (a,b)
    prev, last = a,b
    for _ in range(remote-49):
        prev,last = evolve(last,prev,modulus),prev
    assert np.array_equal(before[0],prev) and np.array_equal(before[1],last)
    raw = np.array([prev[:,16,0,0],prev[:,22,0,0],prev[:,0,0,0],
                    prev[rows,6*(1-2*x),0,0],b[:,73,0,0],b[rows,73+6*(1-2*y),0,0]])
    assert np.array_equal(early,raw[0])
    if modulus == 8:
        intended = np.array([p,m,np.where(x,v,u),np.where(x,u,v),np.where(y,j,k),np.where(y,k,j)])
        assert np.array_equal(4-raw,intended) and quiet.all()
        r,alt,local,_,away,_ = 4-raw
        def wins(first):
            return (local^away) == y*((1-x)^first)
        assert wins(r).reshape(-1,4).sum(axis=1).max() == 3
        reported = np.where(x,alt,r)
        assert (wins(reported).reshape(-1,4).sum(axis=1) == 4).sum() == 4
        # Attach the 200 prepared weights to physical observations.
        from check import target
        w = np.zeros(len(rows),dtype=int)
        w += ((u != v) & (p == m) & (p == (1^u^j))) * (9-8*k)
        w += ((u == 0) & (v == 0) & (k == 0) & (p == m)) * 32
        w += ((u == k) & (v == k) & (p != m) & (p == (1^k^j))) * 8
        assert w.sum() == 800 and w[wins(r)].sum() == 600 and w[wins(reported)].sum() == 632
        for (phase,marker),law in target.items():
            chosen = (1-2*x == phase) & (y == (marker == "X"))
            for (h,c,d),prob in law.items():
                seen = (1-2*reported == h) & (1-2*local == c) & (1-2*away == d)
                assert w[chosen & seen].sum() == 200*prob
    else:
        assert (raw[0] == (1^p^m)).all() and (raw[1] == raw[0]).all()
        assert (raw[2] == (1^p^m^u^v)).all() and (raw[4] == (1^k^j)).all()
        assert quiet.sum() == 128
    print("Alphabet",modulus,"remote command",remote,"cases",len(rows),
          "quiet at 42,43",int(quiet.sum()),"archive recovered")
    if remote == 53 and modulus == 8:
        # Retain just two runs with word 000100, marker X and opposite x.
        mask = np.all(cases[:, :6] == [0,0,0,1,0,0],axis=1) & (y == 1)
        a,b = a[mask],b[mask]
        assert list(x[mask]) == [0,1]
        assert list(early[mask]) == [4,4]
        for t in range(58,101):
            a,b = b,evolve(a,b,modulus)
        assert list(b[:,16,0,0]) == [4,3]
        print("No drives after 53. Same site w=16 at 100 for opposite x", *b[:,16,0,0])


if __name__ == "__main__":
    for q,T in product((8,2),(49,53)):
        install(q,T)
