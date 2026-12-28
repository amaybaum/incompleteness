import sys
base=open('gas.py').read().split("rng=np.random.default_rng(int")[0]
def run(seed,var,L,R,T,f=.3,feat=False):
    sys.argv=["x",str(var),"0","both"]; g={}; exec(base.replace("L=64",f"L={L}").replace("default_rng(11)",f"default_rng({seed})").replace("print(","(lambda *a:0)("),g)
    np=g['np'];bits,N,tab,stream=g['bits'],g['N'],g['tab'],g['stream']; m=N-bits[:,6]-bits[:,13]-6/7*N
    rng=np.random.default_rng(seed); F=f*(1-f); V=L**3; Z=(bits-f)/F**.5; iu=np.triu_indices(14,1); ZZ=(Z[:,iu[0]]*Z[:,iu[1]])
    pl=0;v=0;co=np.zeros(91);sq=0
    for r in range(R):
        s=np.zeros((L,)*3,np.int64)
        for i in range(14): s|=(rng.random((L,)*3)<f).astype(np.int64)<<i
        s0=s;a=[m[s].sum()]
        for t in range(T): s=stream(tab[s]);a.append(m[s].sum())
        l=np.mean(a[T//2:]); pl+=a[0]*l; v+=l*l
        if feat: co+=ZZ[s0].reshape(-1,91).sum(0)*l
    return pl/R/V/F,v/R/V/F,co/R/V/F**.5,iu
import numpy as np
if __name__=="__main__":
    for seed in (11,12,13): print("seed",seed,"plateau, var of late mean",np.round(run(seed,1,8,60,30)[:2],3))
    print("variant 2",np.round(run(11,2,8,60,30)[:2],3)); print("filling .5",np.round(run(11,1,8,60,30,.5)[:2],3)); print("odd side 9",np.round(run(11,1,9,50,40)[:2],3))
