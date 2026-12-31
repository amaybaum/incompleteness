from hnf import *
from h3 import *
import time,random
def rule(rho,need):   # l line cells; near(k) = within k steps (side) of a line: inert for k<=rho
    def f(c,n,V,cl):
        l=V('l',c)
        cl+=[[-l,V('l',n[4])],[-l,V('l',n[5])]]+[[-l,-V('l',n[i])] for i in range(4)]
        # m_k(c): within k xy-steps
        for k in range(1,rho+1):
            for i in range(4): cl.append([-(V('m',k-1,n[i]) if k>1 else V('l',n[i])),V('m',k,c)])
            cl.append([-(V('m',k-1,c) if k>1 else V('l',c)),V('m',k,c)])
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits);an=[-V('s',u) if b else V('s',u) for u,b in zip(n,bits)]
            if S<2 or S>4 : cl.append(an);continue
            if not(bits in((0,0,0,0,1,1),(1,1,1,1,0,0))): cl.append(an+[-l])
            if S!=3: cl.append(an+[l,-V('m',rho,c)])
            one=[i for i in range(6) if bits[i]];zer=[i for i in range(6) if not bits[i]]
            for T in itertools.combinations(zer,5-S): cl.append(an+[l]+[-V('l',n[i]) for i in T])
            for T in itertools.combinations(one,S-1): cl.append(an+[l]+[-V('l',n[i]) for i in T])
    return f
if __name__=='__main__':
    t0=time.time();random.seed(int(sys.argv[5]) if len(sys.argv)>5 else 1);rho,lo,hi,TL=map(int,sys.argv[1:5]);fo=open('cand%d.txt'%rho,'a')
    for Vv in range(lo,hi,4):
        ls=list(lats(Vv));random.shuffle(ls);n=0;hit=0;unk=0
        for lat in ls[:400]:
            r=solve(lat,rule(rho,0),3);n+=1
            if r=='UNKNOWN': unk+=1
            if not isinstance(r,str):
                hit+=1;fo.write(' '.join(map(str,lat))+' '+''.join(str(r[k]) for k in r if k[0]=='s')+'\n');fo.flush()
            if time.time()-t0>TL: break
        print('rho',rho,'V',Vv,'tested',n,'of',len(ls),'unknown',unk,'hit',hit,'%.0f'%(time.time()-t0),flush=True)
        if time.time()-t0>TL: break
