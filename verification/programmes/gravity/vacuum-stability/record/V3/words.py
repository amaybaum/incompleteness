from gen import *
# repeated repair: error may hit at slice 1 of every period; big box, exact, raw rule q=5 (c=2) and q=8 (c=3)
def word(w,q,c,H=66,Dl=-6):
    N=2*H+1; a,b=state(10,1,[(MOT,Dl)],H,N); a0,b0=a.copy(),b.copy(); s=Sim(q,a+c,b+c,0); ok=[]
    for k,x in enumerate(w):
        if x: s.b[0+H,1+H,2+H]=(s.b[0+H,1+H,2+H]+1)%q
        s.to(96*(k+1)); m=12
        sl=(slice(H-m,H+m+1),)*3; ok.append(np.array_equal(s.a[sl],a0[sl]+c) and np.array_equal(s.b[sl],b0[sl]+c))
    A,B=cells(s.a-c,H),cells(s.b-c,H); dev=set(cells(a0,H))|set(cells(b0,H)); 
    out=[p for p in parse({k:v for k,v in A.items() if k not in dev},{k:v for k,v in B.items() if k not in dev})]
    return ok,out
if __name__=='__main__':
    import time;t=time.time()
    for w in ((1,1,1),(1,0,1),(0,0,0)):
        for q,c in((5,2),(8,3)): print(w,q,word(w,q,c),round(time.time()-t,1))
