import numpy as np
def pairs(P,th,a):
    for o in(0,1):
        q=np.roll(P,-o,-1);x,y=q[...,0::2],q[...,1::2];d=(x-y)/2;s=(x+y)/2
        n=abs(d)**2;r=n.sum(0)+1e-300;w=n[::-1]/r
        d=d*np.exp(-1j*(th+a*w*w));q=np.empty_like(P);q[...,0::2]=s+d;q[...,1::2]=s-d;P=np.roll(q,o,-1)
    return P
import sys
TH=float(sys.argv[1])
for amp in(1.,):
  for l in tuple(map(int,sys.argv[2].split(","))):
    if amp>1 and l>16: continue
    L=12*l;x=np.arange(L);p=lambda c:np.exp(-(x-c)**2/(4*l*l))+0j
    P0=amp*np.stack([p(L/2-l/2),p(L/2+l/2)]);out=[]
    for a,b in((1.,1),(0.,1),(1.,0)):
        P=P0.copy();P[1]*=b;S0=P.sum(1)
        for t in range(l*l):P=pairs(P,TH,a)
        f=P[0];n=(abs(f)**2).sum();k=np.angle((np.conj(f)*np.roll(f,-1)).sum())
        out.append((f,((x-L/2+l/2)*abs(f)**2).sum()/n/l,k*l,abs(P.sum(1)-S0).max()/amp,n))
    print('height',amp,'l',l,'change %.4f'%np.sqrt((abs(out[0][0]-out[1][0])**2).sum()/out[1][4]),'alone %.1e'%np.sqrt((abs(out[2][0]-out[1][0])**2).sum()/out[1][4]),'centre/l %.4f (free %.1e)'%(out[0][1],out[1][1]),'k*l %.4f (free %.1e)'%(out[0][2],out[1][2]),'sum drift %.1e'%out[0][3],flush=True)
