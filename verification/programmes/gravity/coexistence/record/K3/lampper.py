from g2 import *
LAMPS={'A':({(0,0,0),(2,0,0)},{(0,2,-1),(1,1,-1)}),'B':({(0,0,0),(1,1,0)},{(0,2,-1),(2,2,1)}),'C':({(1,2,1)},{(0,1,0),(1,0,0),(1,2,0)}),'pair of columns':({(0,0,0),(0,1,1)},{(0,0,1)})}
if __name__=='__main__':
  for name,(P,C) in LAMPS.items():
    P,C=set(P),set(C);W=8;H=[]
    for t in range(500):
        H.append(frozenset(c for c in C if abs(c[2])<=W+10));P,C=step3(P,C)
    hist=[frozenset(c for c in h if abs(c[2])<=W) for h in H]
    pt=None
    for a in range(0,300,10):
        pt=next((p for p in range(1,200) if all(hist[t]==hist[t+p] for t in range(a,480-p))),None)
        if pt: break
    # shift periods (dt,dz)
    sh=[]
    if pt:
        for dt in range(0,pt+1):
            for dz in range(0,11):
                if (dt,dz)!=(0,0) and all({(x,y,z+dz) for x,y,z in H[t] if -W<=z<=0}=={c for c in H[t+dt] if -W+dz<=c[2]<=dz} for t in range(a+20,a+20+pt)): sh.append((dt,dz))
    print(name,'periodic from',a,'period',pt,'columns',len({c[:2] for c in hist[-1]}),'mean marks per tick in window',sum(map(len,hist[-60:]))/60,'shifts',sh[:6])
