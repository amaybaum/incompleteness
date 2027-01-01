"""Equal-sector head-on encounters of two isolated axial pulses."""
from scatter import pulse

def cross(lag=0,sign=1):
    sites=range(-24,25)
    a,b=([pulse(w,t)+sign*pulse(-w,t,lag) for w in sites] for t in [-41,-40])
    top=2
    for t in range(-40,40):
        assert a[0]==b[0]==a[-1]==b[-1]==0
        c=[0]+[(l+r+1)//3-p for l,r,p in zip(b,b[2:],a[1:])]+[0]
        top=max(top,max(c),-min(c))
        a,b=b,c
    def detect(d):
        for k in range(-20,21,2):
            for s in [-1,1]:
                if all(v==s*pulse(w*d,t,k) for row,t in [(a,39),(b,40)] for w,v in zip(sites,row) if d*w>0):
                    return k,s
        return None
    return detect(1),detect(-1),top,[[(w,v) for w,v in zip(sites,row) if v] for row in (a,b)]

if __name__=='__main__':
    for k in [0,2,4,6,8,10]:
        for s in [-1,1]:print(k,s,cross(k,s))
