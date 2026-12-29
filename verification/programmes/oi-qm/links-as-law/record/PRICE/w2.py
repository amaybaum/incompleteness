import random
random.seed(1)
def run(kind,q,L=9,T=30):
    u=[[random.randrange(q) for _ in range(L)] for _ in range(3)];v=[[random.randrange(q) for _ in range(L)] for _ in range(3)]
    Q=lambda:tuple(sum(u[a][i]*v[b][i]-u[b][i]*v[a][i] for i in range(L))%q for a,b in ((1,2),(2,0),(0,1)))
    q0=Q();ok=True;moved=False
    for t in range(T):
        W=[[0]*L for _ in range(L)]
        for i in range(L):
            if kind=="one-sided": W[i][i-1]+=1;W[i][(i+2)%L if v[0][(i+1)%L]==0 else (i+1)%L]+=1
            else:
                W[i][(i+1)%L]+=1;W[(i+1)%L][i]+=1
        if kind=="symmetric links from state":
            for i in range(L):
                for j in range(i): 
                    if (v[0][i]*v[1][j]+v[0][j]*v[1][i]+v[2][i]*v[2][j])%q==1: W[i][j]+=1;W[j][i]+=1
        n=[[(sum(W[i][j]*v[a][j] for j in range(L))-u[a][i])%q for i in range(L)] for a in range(3)]
        u,v=v,n; ok&=Q()==q0
    return ok,q0
for k in ("fixed neighbours","symmetric links from state","one-sided"):
    for q in (2,3,5):
        r=[run(k,q) for _ in range(40)];print(k,"q",q,"arrow conserved in",sum(a for a,_ in r),"of 40; different arrows",len({b for _,b in r}))
