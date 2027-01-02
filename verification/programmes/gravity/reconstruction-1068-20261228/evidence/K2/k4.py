# World 2 dynamics, round case: w=r*phi, w_tt=w_xx, cells freeze when phi reaches phi0=1. Weak ingoing pulse on the static state.
import numpy as np
def run(R,amp,wid,N=3000):
    r=np.arange(N,dtype=float);w=np.full(N,float(R));w[:R+1]=r[:R+1]        # phi=R/r outside, 1 inside
    c=R+12*wid; f=lambda s:amp*np.exp(-((s-c)/wid)**2)
    w0=w+np.where(r>R,f(r),0); wm=w+np.where(r>R,f(r-1),0)  # unit Courant: exact ingoing wave w(r+t)
    b=R; w0[:b+1]=r[:b+1]; dE=2*np.pi*np.sum(np.diff(f(r))**2)*2
    for t in range(int(2*c)):
        wn=w0.copy();wn[1:-1]=w0[2:]+w0[:-2]-wm[1:-1];wn[:b+1]=r[:b+1]
        while wn[b+1]>=r[b+1]: b+=1;wn[b]=r[b]
        wm,w0=w0,wn
    return b-R,dE
for R in(50,100,200):
    for wid in(5,20):
        print("R",R,"width",wid,[(a,)+tuple(np.round(run(R,a*wid,wid),2)) for a in(.05,.2,.4,.6,.8,1.0,1.5)])
