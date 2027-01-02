import itertools as it
from random import Random
def tile(S,N):
    diff={x^y for x in S for y in S}
    def go(C,B):
        if len(C)==N//len(S):return C
        while len(C)+len(B)>=N//len(S):
            z=B.pop()
            r=go(C+[z],[b for b in B if b^z not in diff])
            if r:return r
    return go([0],[b for b in range(1,N) if b not in diff])
def pattern(n):
    return [sum((1+((x>>((i+1)%n))&1))*((x>>i)&1)<<(2*i) for i in range(n)) for x in range(1<<n)]
def run(n,tries):
    r=Random(212+n)
    vals=[0]*(2**(n-1))+[1,2]*(2**(n-2))
    a=pattern(n)
    print('good',a,tile(a,4**n))
    distinct=0
    for k in range(tries):
        X=[0]*(1<<n)
        for i in range(n):
            r.shuffle(vals)
            for j,v in enumerate(vals): X[j]|=v<<(2*i)
        X=sorted(set(X))
        if len(X)<1<<n:continue
        distinct+=1
        if not tile(X,4**n):return k,distinct,X
    return tries,distinct,None
if __name__=='__main__':
 for n in [2,3,4]:
    z=run(n,500)
    print(n,z,flush=True)
    if z[2]:break
