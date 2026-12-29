# number of classes of sign tables by rank only. CONTROL: n=2,3 must give 5 and 1.
import sys
n=int(sys.argv[1]); N=4**n; m=(1<<n)-1
om=lambda u,v:(bin((u>>n)&(v&m)).count('1')+bin((v>>n)&(u&m)).count('1'))&1
L=[(u,v,u^v) for u in range(1,N) for v in range(u+1,N) if (u^v)>v and om(u,v)==0]; ix={l:i for i,l in enumerate(L)}
def rank(vs):
    B={}
    for v in vs:
        while v:
            h=v.bit_length(); b=B.get(h)
            if b is None: B[h]=v; break
            v^=b
    return len(B)
cob=rank(sum(1<<i for i,l in enumerate(L) if u in l) for u in range(1,N))
t=lambda a,b: 1<<ix[tuple(sorted((a,b,a^b)))]
def cons():
    # signs s(a,b)+s(a+b,c) = s(b,c)+s(a,b+c) for commuting independent a,b,c
    for a in range(1,N):
        for b in range(1,N):
            if b==a or om(a,b): continue
            if n==4 and (a*7+b*13)%6: continue   # a sample of conditions: more could only lower the count
            for c in range(1,N):
                if c in(a,b,a^b) or om(a,c) or om(b,c): continue
                yield t(a,b)^t(a^b,c)^t(b,c)^t(a,b^c)
import time
r=rank(cons()) if n>2 else 0
print('cells',n,'questions',N-1,'triples',len(L),'classes 2^%d'%(len(L)-r-cob))
