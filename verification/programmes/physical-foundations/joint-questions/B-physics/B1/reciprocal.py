"""Bodies with two bits q,p. Contacts: turn (q<->p), linear reading (q_j+=q_i, p_i+=p_j), and the conditional reciprocal contact
(q_k+=q_i q_j, p_i+=q_j p_k, p_j+=q_i p_k). Start: q known 0, p unknown, each body. Can one body get q AND p known (q,p constant on the possible set)?"""
import sys,random
from itertools import permutations,product
n=int(sys.argv[1]); N=4**n
def bits(s): return [(s>>i)&1 for i in range(2*n)]      # q_i = bit 2i, p_i = bit 2i+1
def enc(b): return sum(v<<i for i,v in enumerate(b))
def table(g): return [enc(g(bits(s))) for s in range(N)]
def turn(i):
    def g(b): b[2*i],b[2*i+1]=b[2*i+1],b[2*i]; return b
    return g
def read(i,j):
    def g(b): b[2*j]^=b[2*i]; b[2*i+1]^=b[2*j+1]; return b
    return g
def cond(i,j,k):
    def g(b):
        qi,qj,pk=b[2*i],b[2*j],b[2*k+1]; b[2*k]^=qi&qj; b[2*i+1]^=qj&pk; b[2*j+1]^=qi&pk; return b
    return g
lin=[('T%d'%i,table(turn(i))) for i in range(n)]+[('R%d%d'%(i,j),table(read(i,j))) for i,j in permutations(range(n),2)]
non=[('C%d%d%d'%(i,j,k),table(cond(i,j,k))) for i,j,k in permutations(range(n),3) if i<j]
assert all(len(set(t))==N for _,t in lin+non)
start=frozenset(s for s in range(N) if all(not(s>>(2*i))&1 for i in range(n)))
def known(S):
    """number of bodies with q and p both known; and the best chance of a correct guess of (q,p) of one body"""
    best=0
    for i in range(n):
        c=[0]*4
        for s in S: c[(s>>(2*i))&3]+=1
        best=max(best,max(c)/len(S))
    return best
def search(gens,cap):
    seen={start:()}; layer=[start]; best=(known(start),())
    while layer and len(seen)<cap:
        new=[]
        for S in layer:
            for nm,t in gens:
                R=frozenset(t[s] for s in S)
                if R not in seen:
                    seen[R]=seen[S]+(nm,); k=known(R); new.append(R)
                    if k>best[0]: best=(k,seen[R])
                    if k==1: return len(seen),best,'found'
        layer=new
    return len(seen),best,'complete' if not layer else 'stopped'
print(n,'bodies, linear contacts only :',search(lin,10**6))
if non: print(n,'bodies, with conditional one:',search(lin+non,int(sys.argv[2])))
