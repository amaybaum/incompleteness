# explicit plan: XX12, PP13 (notes +,+), then X3 or P3 against two acts on 1,2. Prints the best plan and its chances; LP for separate questions only
import numpy as np,itertools as I,sys
sys.argv=['x','3','0','0']; exec(open('NEED/chsh.py').read().split("lay=[((")[0])
def after(pl,no):
    x=psi
    for a,z in zip(pl,no): x=(x+z*(acts[a][1] @ x))/2
    return x,x @ x
def best(x,h,s,r):
    b=(abs(x @ D[h,s] @ x),'stop')
    if r:
        for k,(t,A) in acts.items():
            if h in t: continue
            Y=A @ x; l=[best((x+z*Y)/2,h,s,r-1) for z in(1,-1)]
            if l[0][0]+l[1][0]>b[0]+1e-12: b=(l[0][0]+l[1][0],(k,l[0][1],l[1][1]))
    return b
def nnls(A,b,it=3000):   # Lawson-Hanson
    n=A.shape[1]; x=np.zeros(n); Pn=np.zeros(n,bool); w=A.T @ (b-A @ x)
    while (~Pn).any() and w[~Pn].max()>1e-9 and it:
        it-=1; j=np.argmax(np.where(Pn,-9,w)); Pn[j]=True
        while True:
            s=np.zeros(n); s[Pn]=np.linalg.lstsq(A[:,Pn],b,rcond=None)[0]
            if s[Pn].min()>1e-12: break
            q=Pn&(s<=1e-12); al=(x[q]/(x[q]-s[q])).min(); x=x+al*(s-x); Pn&=x>1e-12
        x=s; w=A.T @ (b-A @ x)
    return np.linalg.norm(A @ x-b)
if __name__=='__main__':
    x,q=after(('XX12','PP13'),(1,1)); print('chance of the notes',q)
    for s in(1,-1):
        v,p=best(x,2,s,2); print('sign',s,'value',v/q,'acts on 1,2:',p)
        for k in set([p[0]]+[w[0] for w in p[1:] if w!='stop']): print('  ',k,[round(float(x @ (acts[k][1]) @ Q@x/q),5) for Q in(op({}),op({2:X}),op({2:P}))])
    # separate questions only
    sets=[c for r in(1,2,3) for t in I.combinations(range(3),r) for c in [dict(zip(t,qs)) for qs in I.product((0,1),repeat=r)]]
    asg=list(I.product((1,-1),repeat=6))
    def rows(maxq): 
        R=[c for c in sets if len(c)<=maxq]
        A=np.array([[np.prod([a[2*i+k] for i,k in c.items()]) for a in asg] for c in R]+[[1]*64],float); return R,A,[op({i:(X,P)[k] for i,k in c.items()}) for c in R]
    seen={}; out={2:[],3:[]}
    names=list(acts)
    for mq in(2,3):
        R,A,O=rows(mq); worst=(0,None); cnt=0; seen=set()
        for a,b in I.product(names,repeat=2):
            if len(a)<3 or len(b)<3 or len(acts[a][0]|acts[b][0])<3: continue
            for z in I.product((1,-1),repeat=2):
                x,q=after((a,b),z)
                if q<1e-9: continue
                b_=np.array([x @ o@x/q for o in O]+[1.]); key=tuple(np.round(b_,6)+0.)
                if key in seen: continue
                seen.add(key); cnt+=1; d=nnls(A,b_); worst=max(worst,(round(float(d),6),(a,b),z),key=lambda t:t[0])
        print('two comparisons, then',mq,'separate questions: different cases',cnt,'greatest distance from fixed digits',worst)
