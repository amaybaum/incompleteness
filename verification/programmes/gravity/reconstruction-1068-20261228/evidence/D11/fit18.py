import numpy as np, sys
L=64;ks=[(1,0,0),(0,2,0),(0,0,3),(0,0,4),(1,1,0),(0,2,2),(1,1,1),(2,2,2)]
for f in sys.argv[1:]:
    r=np.fromfile(f).reshape(-1,8,4); r=np.stack([r[...,0]+1j*r[...,1],r[...,2]+1j*r[...,3]],-1); T=len(r)-1; out=[]
    for j,k in enumerate(ks):
        K=2*np.pi/L*np.linalg.norm(k); c=.7559
        sig=np.sqrt(L**3*.42*7)
        e=T
        y=np.stack([r[5:e+1,j,0]/(7.5533/.21)**.5,r[5:e+1,j,1]/(1.4689/.21)**.5],1); t=np.arange(5,e+1); best=None
        W0,G0,hw,hg=c*K,.15*K*K,.5*c*K,.15*K*K
        for it in range(5):
            res=[]
            for W in np.linspace(max(W0-hw,1e-4),W0+hw,13):
                for G in np.linspace(max(G0-hg,0),G0+hg,13):
                    A=np.stack([np.exp((-1j*W-G)*t),np.exp((1j*W-G)*t)],1); q,_=np.linalg.qr(A); rr=y-q@(q.conj().T@y); res.append(((abs(rr)**2).sum(),W,G))
            b=min(res); W0,G0=b[1],b[2]; hw/=4;hg/=(4 if it else 1)
        out.append((K,W0,G0)); per=W0/max(G0,1e-9)/2/np.pi
        print(f,k,"wavelength %.1f"%(2*np.pi/K),"W/K %.4f"%(W0/K),"c %.4f ratio %.3f"%(np.hypot(W0,G0)/K,np.hypot(W0,G0)/K/.7559),"fading/k^2 %.3f"%(G0/K/K),"periods to 1/e %.1f"%per,"resid/noise %.2f"%np.sqrt(b[0]/len(t)/2/(L**3*.21)))
    a=np.array(out[:4]); print("  axis fading exponent %.2f"%np.polyfit(np.log(a[:,0]),np.log(a[:,2]),1)[0])
