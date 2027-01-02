import numpy as np, sys
# (a) Rule 54 on one half-world of a column: d(t+1,z)=d(t-1,z)^(d(t,z-1)|d(t,z+1)). unknown: L neighbouring cells, both slots (each half world separately)
def clean_time(L,world,Tmax=None):
    T=Tmax or 6*L+12; W=2*T+L+6; o=T+3
    sl=[(z,(z+world)%2) for z in range(L)]   # one slot per cell belongs to this half world
    B=1<<L; S=[np.zeros((B,W),bool),np.zeros((B,W),bool)]
    b=np.arange(B)
    for i,(z,s) in enumerate(sl): S[s][:,o+z]=(b>>i&1).astype(bool)
    P,C=S; last=0; 
    for t in range(1,T+1):
        n=np.zeros_like(C); n[:,1:-1]=C[:,:-2]|C[:,2:]
        P,C=C,P^n
        if (P[:,o:o+L]|C[:,o:o+L]).any(): last=t
        # full emptiness of interval once empty: also check wide wedge
    return last+1, T, int((P|C).sum(1).max())
if __name__=="__main__":
  for L in range(1,13):
    print('L',L,'column of L wholly unknown cells: known again from tick',[clean_time(L,w)[0] for w in (0,1)],'max wrong cells far away',[clean_time(L,w)[2] for w in (0,1)],flush=True)
