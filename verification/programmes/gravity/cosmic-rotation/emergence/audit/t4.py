from t1 import *
import sys
h=350;w=np.arange(-h,h);N=16
def run(bit,errs):   # errs: list (slice,x,y,wi,delta)
    a,b=field(init([bit],w,-1),N,N),field(init([bit],w,0),N,N)
    for s_,x,y,z,d in errs:
        A=(a,b)[s_]; A[x,y,z]=(A[x,y,z]+d)%8
    s=Sim(8,a,b,0); s.to(660); val=int(s.b[0,0,h+72]); s.to(1628)
    # finite axis: h=350 so exits pass periodic seam? record only core
    c=slice(h-30,h+31)
    return val,(s.b,s.a)
def core(bit):
    return run(bit,[])
if __name__=='__main__':
    h=700
    import t1
    w=np.arange(-h,h)
    ref={}
    for bit in (0,1):
        v,(B,A)=run(bit,[]); ref[bit]=(v,B,A); print(bit,v,(B[:,:,h-90:h+91]==field(init([],w,0),N,N)[:,:,h-90:h+91]).all())
    rng=np.random.default_rng(5)
    n=30; bad=reset=0; loc=[]
    for k in range(n):
        bit=int(rng.integers(2)); e=[(int(rng.integers(2)),int(rng.integers(-3,4)),int(rng.integers(-3,4)),h+int(rng.integers(-90,91)),int(rng.choice([-1,1])))]
        v,(B,A)=run(bit,e); r=ref[bit]; c=slice(h-90,h+91)
        ok=(v==r[0]); rs=(B[:,:,c]!=r[1][:,:,c]).sum()+(A[:,:,c]!=r[2][:,:,c]).sum()
        bad+=not ok; reset+=rs>4; loc.append((e[0][0],*e[0][1:3],e[0][3]-h,e[0][4],ok,int(rs)))
    print('single error: wrong reads',bad,'spoiled reset (more than the static error itself)',reset,'of',n)
    for l in loc: print(l)
    for p in (1e-5,1e-4,1e-3):
        bad=0;frac=[]
        for k in range(6):
            bit=k%2; e=[]
            for s_ in(0,1):
                m=np.argwhere(rng.random((N,N,2*h))<p)
                e+=[(s_,*map(int,q),int(rng.choice([-1,1]))) for q in m]
            v,(B,A)=run(bit,e); bad+= v!=ref[bit][0]; frac.append(float((B[:,:,h-90:h+91]!=ref[bit][1][:,:,h-90:h+91]).mean()))
        print('density',p,'wrong reads',bad,'of 6; core cells differing at 1628',np.round(frac,3),flush=True)
