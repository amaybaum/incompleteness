import itertools
def dep(u,v,q):
    L=len(u); return [(u[i-1]+(u[(i+2)%L] if u[(i+1)%L]==0 else u[(i+1)%L])-v[i])%q for i in range(L)],u
for L,q,T in((8,2,2),(6,3,1)):
    bad=left=n=0
    for w in itertools.product(range(q),repeat=2*L):
        a,b=list(w[:L]),list(w[L:]);c=a[:];c[0]=(c[0]+1)%q;d=b
        for t in range(1,T+1):
            a,b=dep(a,b,q);c,d=dep(c,d,q);n+=1
            bad+=(c[t]-a[t])%q!=1; left+=(c[-t]-a[-t])%q!=1
    print(L,q,"steps",T,"cases",n,"right tip not 1:",bad,"control, left side at -t not 1:",left)
