import re,numpy as np,sys,pickle
from s4 import *
s="-3A0 -1B0 -1B1 -1C0 -3D0 -1A1B0 -1A1B1 +1A0C0 +2A1C0 +1A0D0 +1B0D1 -1B1D1 -1C0D0 -2C1D1 +1A0B0D0 +1A0B0D1 +1A0B1D0 -1A0B1D1 -1A1B0D0 -1A1B1D0 +1A0C0D0 +2A1C0D0 -2A0C1D1"
def parse(s,co):
    w=np.zeros(len(co))
    for t in s.split():
        m=re.match(r'([+-]\d+)((?:[ABCD]\d)+)$',t); d=dict(re.findall(r'([ABCD])(\d)',m[2]))
        k=(int(d['A']) if 'A' in d else None,int(d['D']) if 'D' in d else None)+(('B',int(d['B'])) if 'B' in d else ('C',int(d['C'])) if 'C' in d else (None,0))
        w[co.index(k)]+=int(m[1])
    return w
if __name__=="__main__":
    Ms=build(True);Mw=build(False);w=parse(s,Ms[3])
    print("LP strong",lmax(Ms,w),"weak",lmax(Mw,w))
    rng=np.random.default_rng(0);best=0
    for t in range(60):
        O=[[obs(rng.uniform(0,2*np.pi)) for _ in(0,1)] for _ in range(4)]
        q,psi,O=seesaw(Ms[3],w,O,40)
        if q>best+1e-6: best=q;print(t,q); pickle.dump((w,O,psi,7,q),open('rem.pkl','wb'))
