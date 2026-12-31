"""Exact controls. The analytical result is separate."""
import itertools
from collections import Counter

def fan(q,p,i):
    q[i+1]^=q[i]
    p[i]^=p[i+1]

def crossing(q,p,s,l,r,a,o,v):
    # s goes into the flying medium only. C from data into velocity.
    n=len(q)
    for i in range(n):
        if a[i]:
            r[i]^=q[i]
            p[i]^=s[i]
    for i in range(n):
        l[i]^=r[i]
    for i in range(n):
        if a[i]:
            r[i-1]^=q[i]
            p[i]^=s[i-1]
    # Only receiver 0 is deployed. Indicator is track occupancy.
    if l[0]:
        o^=r[0]
        s[0]^=v
    return o

def trial(n,z,cut):
    q=[z[0]]+[0]*(n-1)
    p=list(z[1:n+1])
    v=z[n+1]
    s=list(z[n+2:])
    l=[1]*n
    r=[1]*n
    a=[True]*n
    if cut:a[-1]=False
    q[0],p[0]=p[0],q[0]
    for i in range(n-1):fan(q,p,i)
    o=crossing(q,p,s,l,r,a,0,v)
    for i in reversed(range(n-1)):fan(q,p,i)
    q[0],p[0]=p[0],q[0]
    assert q[1:]==[0]*(n-1)
    assert o==z[1]
    assert p[0]==z[1]
    assert (q[0]^z[0])==((z[-1]^z[-2]) if cut else 0)
    return (q[0]==z[0],o)

def sweeps(n):
    # n surface bits and n pulses. All data, all flying bits, all addresses
    # and both receiver bits, with all shutters on n=3 only.
    masks=0
    for a in itertools.product(range(2),repeat=n):
        hist=Counter()
        for s in itertools.product(range(2),repeat=n):
            row=tuple((s[i]^s[i-1]) for i in range(n) if a[i])
            hist[row]+=1
        assert len(hist)==2**(sum(a)-int(all(a)))
        assert len(set(hist.values()))==1
        masks+=1
    return masks

def force(n):
    # n=3. Check the whole crossing permutation with fixed geometry and detector.
    count=0
    for a in itertools.product(range(2),repeat=n):
        outputs=set()
        for values in itertools.product(range(2),repeat=5*n+2):
            q,p,s,l,r=[list(values[i*n:(i+1)*n]) for i in range(5)]
            o,v=values[-2:]
            b=crossing(q,p,s,l,r,a,o,v)
            outputs.add(tuple(q+p+s+l+r+[b,v]))
            count+=1
        assert len(outputs)==1<<(5*n+2)
    return count

if __name__=='__main__':
    if not __debug__:raise RuntimeError('enable checks')
    print("n shutter_patterns ring_wins cut_wins trials_per_setup")
    for n in range(3,7):
        masks=sweeps(n)
        h=[]
        for cut in (False,True):
            results=Counter(trial(n,z,cut) for z in itertools.product(range(2),repeat=2*n+2))
            assert results[True,0]==results[True,1]==2**(2*n+1-int(cut))
            h.append(sum(results[True,k] for k in (0,1)))
        print(n,masks,*h,sum(results.values()))
    print('three-column crossing inputs all shutters',force(3))
