"""A reversible world in which an observer with two bits of memory sees every past bit again and again, and never stops taking in new ones.
Cells x = 0..; lanes N, D run towards the observer at 0, lanes A, B run away, one cell per tick.  At x = 0 the observer holds (n,d) for one tick and sends them out in A, B.
One mirror: position p, phase 0,1,2.  Phase 0: A[p]<->D[p], B[p]<->D[p+1].  Phase 2: A[p+1]<->D[p], B[p+1]<->D[p+1], then p -> p+1.  Lane N passes it.
Every step is a one-to-one map.  All lanes start with independent fair bits everywhere: the surroundings contain no order except the one mirror."""
import random
def tick(w):
    N,D,A,B,o,p,f=w; n0,d0=N[0],D[0]
    N,D=N[1:]+[N[-1]],D[1:]+[D[-1]]                      # end cells are filler: used only inside the light cone
    A,B=[o[0]]+A[:-1],[o[1]]+B[:-1]; o=(n0,d0)           # the old contents of the register leave, the arrivals enter
    if f==0: A[p],D[p]=D[p],A[p]; B[p],D[p+1]=D[p+1],B[p]
    if f==2: A[p+1],D[p]=D[p],A[p+1]; B[p+1],D[p+1]=D[p+1],B[p+1]; p+=1
    return [N,D,A,B,o,p,(f+1)%3]
def back(w):
    N,D,A,B,o,p,f=[x[:] if isinstance(x,list) else x for x in w]; f=(f-1)%3
    if f==2: p-=1; A[p+1],D[p]=D[p],A[p+1]; B[p+1],D[p+1]=D[p+1],B[p+1]
    if f==0: A[p],D[p]=D[p],A[p]; B[p],D[p+1]=D[p+1],B[p]
    e=(A[0],B[0]); N,D=[o[0]]+N[:-1],[o[1]]+D[:-1]; return [N,D,A[1:]+[0],B[1:]+[0],e,p,f]
def test(T,seed,mirror=True):
    g=random.Random(seed); L=2*T+20; b=lambda:[g.randint(0,1) for _ in range(L)]
    w=[b(),b(),b(),b(),(g.randint(0,1),g.randint(0,1)),1 if mirror else L-3,0]; s=[x[:] if isinstance(x,list) else x for x in w]; seen=[]
    if not mirror: w[6]=1
    for t in range(T):
        w=tick(w) if mirror else tick(w[:5]+[L-3,1]); seen.append(w[4])
    v=w
    if mirror:
        for t in range(T): v=back(v)
        ok=all(v[k][:T]==s[k][:T] for k in range(4)) and v[4:]==s[4:]
    else: ok=True
    return seen,ok
def delay(seen,T):
    """find the return law from the record itself: at which c does d(2t+c) = n(t), d(2t+1+c) = d(t) hold for all late t"""
    n=[x[0] for x in seen]; d=[x[1] for x in seen]
    return [c for c in range(-6,12) if all(d[2*t+c]==n[t] and d[2*t+1+c]==d[t] for t in range(8,(T-14)//2))]
if __name__=='__main__':
    for s in range(5): r,ok=test(600,s); print(s,'reversed exactly',ok,'return shift c =',delay(r,600))
    r,_=test(600,9,False); print('without mirror: c =',delay(r,600))
