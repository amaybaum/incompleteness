"""Second program for the half-known broadcast of record/C/Half.lean (raw rule, 3-D, unknown slots random). The lists are read from the Lean file."""
import re,numpy as np,sys
rng=np.random.default_rng(5)
t=open(sys.argv[1]).read()
def lst(name):
    s=t[t.index('def '+name):]; s=s[s.index('['):]; s=s[:s.index(']')]
    return [tuple(int(v) for v in m[:3])+(int(m[3]=='true'),) for m in re.findall(r'\((-?\d+),\s*(-?\d+),\s*(-?\d+),\s*(true|false)\)',s)]
O,N=lst('olderCells'),lst('newerCells'); K=15;c=7
assert not {a[:3] for a in O}&{a[:3] for a in N} and (0,0,0) not in {a[:3] for a in O+N}; print(len(O),len(N),'known slots')
def run(add,wrong=None,n=2000):
    bad=0
    for _ in range(n):
        P,C=rng.integers(0,2,(2,K,K,K))
        for i,a in enumerate(O): P[a[0]+c,a[1]+c,a[2]+c]=a[3]^(wrong==i)
        for i,a in enumerate(N): C[a[0]+c,a[1]+c,a[2]+c]=a[3]^(wrong==len(O)+i)
        a,b=P[c,c,c],C[c,c,c]
        def st(P,C):
            s=sum(np.roll(C,d,x) for x in range(3) for d in(1,-1)); return C,((s if add else (s+1)//3)-P)%2
        P,C=st(P,C); P,C=st(P,C)
        g=lambda A,x:A[c+x,c,c]
        # tick 2: older slice P, newer slice C
        bad+=not(g(C,-1)==a and g(P,1)==1-b and g(P,0)==a and g(C,2)==b)
    return bad
print('rounded: failures',run(False),'of 2000 | additive: failures',run(True,n=400),'of 400')
w=[run(False,i,150) for i in range(len(O)+len(N))]; print('one known slot wrong: noticed at',sum(x>0 for x in w),'of',len(w),'slots')
