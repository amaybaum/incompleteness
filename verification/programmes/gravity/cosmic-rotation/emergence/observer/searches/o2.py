from observer import *
def trial(D,G,Q,T,sg=(1,1,1),osc=None,err=None,t1=None,H=None,verbose=False):
    H=H or 60+(Q or G)//2+3*D; z=np.arange(-H-200,D+40); u=lambda t:t-T
    f=lambda t: dev(z,t,osc=osc or [(0,1),(D,1),(D+1,-1),(D+5,1)])+sg[0]*pulse(z,t-T,0)+sg[1]*pulse(z,t-T,G)+(sg[2]*pulse(z,t-T,Q) if Q else 0)
    t=-40;a,b=f(t-1),f(t)
    if err: b=b+err[1]*(z==err[0])
    t1=t1 or max(G,Q or 0)+6*D+260; rec={}
    base=lambda t: dev(z,t,osc=osc or [(0,1),(D,1),(D+1,-1),(D+5,1)])
    i=int(np.flatnonzero(z==-4)[0]); on=[]
    while t<t1:
        a,b=step(a,b);t+=1; on.append(bool(a[i] or b[i]))
        if abs(b).max()>50: return None
    da,db=a-base(t-1),b-base(t)
    # outgoing pulses only?
    ex=[]; A,B=da.copy(),db.copy()
    for _ in range(4):
        nz=np.flatnonzero(B); 
        if len(nz)==0: break
        w=int(z[nz[0]]); ok=False
        for e in range(t-T+3*w-9,t-T+3*w+10):
            for s in (1,-1):
                pa,pb=s*pulse(-z,t-1-T,e),s*pulse(-z,t-T,e)
                m=(pa!=0)|(pb!=0)
                if pa.any() and np.array_equal(A[m],pa[m]) and np.array_equal(B[m],pb[m]): A-=pa;B-=pb;ex.append((e,s));ok=True;break
            if ok:break
        if not ok: return ('mess',)
    if A.any() or B.any(): return ('mess',)
    on=np.array(on); ts=np.arange(-39,t1+1)-T
    seg=[]; 
    for q in ts[on]:
        if seg and q==seg[-1][1]+1: seg[-1][1]=int(q)
        else: seg.append([int(q),int(q)])
    return tuple(sorted(ex)),[s for s in seg if s[1]-s[0]>20]
if __name__=="__main__":
    print("Gmin for D (G=0 mod 12 equal, 6 mod 12 opposite), no query")
    for D in (6,8,10,12,15,20,29,30,31,45,60):
        good=[]
        for G in range(6*D+60,6*D+330,6):
            ok=True
            for T in (0,2):
                x=trial(D,G,None,T)
                if x is None or x[0]=='mess' or len(x)<2 or len(x[0])!=2: ok=False;break
                last=[s for s in x[1] if s[0]>G-60]
                if bool(last)!=(G%12==6): ok=False
            good.append((G,ok))
        bad=[g for g,o in good if not o]; print(D,'last bad G',max(bad) if bad else None,'offset',(max(bad)-6*D) if bad else None)
    print('other residues G mod 6'); 
    for G in (362,364,368,370): print(G,[trial(30,G,None,T) for T in (0,2)])
    print('sign variants'); 
    for sg in ((-1,-1,-1),(1,-1,1),(-1,1,1)):
        for G in (360,366): print(sg,G,[trial(30,G,500,T,sg) for T in range(4)])
