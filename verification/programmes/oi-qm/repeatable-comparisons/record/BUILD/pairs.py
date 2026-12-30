# two pairs, A asks first; mean sign of agreement c, parity x+p has mean e (s=0), -e (s=1). signs +1/-1. exact fractions
from fractions import Fraction as Q; import itertools as I
c,e=Q(7,10),Q(2,5)
def one(s,a): # law of (x,p) given A's question s and answer a
    k=(1,-1)[s]; return {(x,p):(1+c*a*x+c*k*a*p+k*e*x*p)/4 for x in(1,-1) for p in(1,-1)}
def rank(M):
    M=[r[:] for r in M]; r=0
    for j in range(len(M[0])):
        q=next((i for i in range(r,len(M)) if M[i][j]!=0),None)
        if q is None: continue
        M[r],M[q]=M[q],M[r]
        for i in range(r+1,len(M)):
            f=M[i][j]/M[r][j]; M[i]=[x-f*y for x,y in zip(M[i],M[r])]
        r+=1
    return r
P=[one(s,a) for s in(0,1) for a in(1,-1)]; key=list(P[0]); print('smallest chance',min(min(d.values()) for d in P),'S =',4*c)
R1=[[d[k] for k in key] for d in P]; R2=[[f[k]*g[l] for k in key for l in key] for f in P for g in P]
print('rank one pair',rank(R1),'of 4; two pairs',rank(R2),'of 16')
def notes(s1,s2,a1,a2,order,mode):
    out={}; k=(1,-1)[s1]*(1,-1)[s2]; E=e*e; D=Q(1)/4*E; cc=c*c
    for (x1,p1),w1 in one(s1,a1).items():
        for (x2,p2),w2 in one(s2,a2).items():
            u,v=x1*x2,p1*p2; nu,nv=u*a1*a2,v*a1*a2*k
            d=lambda y,z:(1+cc*y+cc*z+E*y*z)/4
            if mode=='true': q=Q(0)
            elif mode=='plain': q=Q(1,2)
            else: q=(D/d(nu,nv) if nu==nv else Q(0)) if D>0 else (-D/d(nu,nv) if nu!=nv else Q(0))
            assert 0<=q<=1
            for h,w in((1,1-q),(-1,q)):
                n=(u,v*h) if order=='XP' else (u*h,v)
                z=(n,(u,v),h); out[z]=out.get(z,0)+w*w1*w2
    return out
def marg(d,f):
    o={}
    for z,w in d.items(): o[f(z)]=o.get(f(z),0)+w
    return {k:v for k,v in o.items() if v}
for mode in('true','plain','linked'):
    f_ok=True; sig={}; tr=[]; same=True
    for s1,s2 in I.product((0,1),repeat=2):
        tot={}
        for a1,a2 in I.product((1,-1),repeat=2):
            X=notes(s1,s2,a1,a2,'XP',mode); Y=notes(s1,s2,a1,a2,'PX',mode)
            f_ok&=marg(X,lambda z:z[0][1])==marg(X,lambda z:z[1][1]) and marg(Y,lambda z:z[0][0])==marg(Y,lambda z:z[1][0])
            same&=marg(X,lambda z:z[0])==marg(Y,lambda z:z[0])
            for z,w in X.items(): tot[z]=tot.get(z,0)+w/4
        for nm,f in(('notes',lambda z:z[0]),('h alone',lambda z:z[2]),('notes+h',lambda z:(z[0],z[2]))): sig.setdefault(nm,[]).append(marg(tot,f))
        tr.append(float(sum(w for z,w in tot.items() if z[0]==z[1])))
    tv=lambda L:max(float(sum(abs(p.get(k,0)-q.get(k,0)) for k in set(p)|set(q))/2) for p in L for q in L)
    print(mode,'| (f)',f_ok,'| both orders same joint table with A',same,'| signal (total variation)',{k:tv(v) for k,v in sig.items()},'| chance both notes true',tr)
# is h, in the linked case, a function-of-chance of the B digits alone?  chance of h=1 given all four digits and A's data
o={}
for s1,s2,a1,a2 in I.product((0,1),(0,1),(1,-1),(1,-1)):
    X=marg(notes(s1,s2,a1,a2,'XP','linked'),lambda z:(z[1],z[2])); 
    for uv in I.product((1,-1),repeat=2):
        t=X.get((uv,1),0)+X.get((uv,-1),0)
        if t: o.setdefault(uv,set()).add((a1*a2,s1^s2,str(X.get((uv,-1),0)/t)))
print('chance that h acts, by (u,v): (a1a2, s1+s2, chance)',{k:sorted(v) for k,v in o.items()})
for n in range(2,9): print(n,'limit',round(2+2/n**.5,3),end='; ')
print()
