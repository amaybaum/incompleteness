import math, itertools, random
from collections import Counter
def need(n):
    s=n+sum(math.log2(2**j+1) for j in range(1,n+1)); return s-math.log2(5)-(n-2)*math.log2(3)
print("n need n(n-1)/2:",[(n,round(need(n),1),n*(n-1)//2) for n in (2,3,4,8,16,27,64)])
# control: count stabiliser states of n=1,2 by formula 2^n prod(2^j+1) = 6,60
print("control count",[2**n*math.prod(2**j+1 for j in range(1,n+1)) for n in (1,2,3)])
for c,t in ((2,"2 bits per cell (one digit, two steps)"),(12,"12 bits per cell (6 digits, two steps)")):
    print("per cell",t,"first n:",next(n for n in range(2,999) if need(n)>c*n))
for name,f in (("outer 6l^2",lambda l:6*l*l),("inner l^3-(l-2)^3",lambda l:l**3-max(l-2,0)**3)):
    for k in (1,12): print("cube",name,"x",k,"bits: first l",next(l for l in range(2,99) if need(l**3)>k*f(l)))
for nats in (1e122,): 
    b=nats/math.log(2); print("horizon",nats,"nats: n max",f"{math.sqrt(2*b):.2e}", "need for 1e80 cells",f"{1e160/2:.1e}","bits; have",f"{b:.1e}")
print("address bits for 1e183 sites",round(math.log2(1e183)))
# mutual information, ring of 6, q=2 or 3, state-dependent right neighbour of the worked example (needs L>=4)
def MI(q,L,start,bij=True,steps=3):
    out=[]
    dist=start
    for s in range(steps+1):
        reg=lambda z:(z[0][:2],z[1][:2]); rest=lambda z:(z[0][2:],z[1][2:])
        a,b,j=Counter(),Counter(),Counter()
        T=sum(dist.values())
        for z,w in dist.items(): a[reg(z)]+=w;b[rest(z)]+=w;j[reg(z),rest(z)]+=w
        ind=all(w*T==a[x]*b[y] for (x,y),w in j.items()) and len(j)==len(a)*len(b)
        out.append((round(sum(w/T*math.log2(w*T/(a[x]*b[y])) for (x,y),w in j.items()),4),"exactly independent" if ind else ""))
        nd=Counter()
        for (u,v),w in dist.items():
            n=tuple((v[i-1]+v[(i+2)%L if v[(i+1)%L]==0 else (i+1)%L]-(u[i] if bij else 0))%q for i in range(L)); nd[v,n]+=w
        dist=nd
    return out
for q,L in ((2,5),(3,4)):
    al=list(itertools.product(range(q),repeat=L)); U=Counter({(u,v):1 for u in al for v in al})
    print(q,L,"uniform",MI(q,L,U)); print("  control not reversible",MI(q,L,U,False))
    print("  control prepared (cells 1,3 equal)",MI(q,L,Counter({(u,v):1 for u in al for v in al if v[1]==v[3]})))
