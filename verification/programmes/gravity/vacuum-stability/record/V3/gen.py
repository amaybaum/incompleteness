from dev import *
H=30;N=61;D=10;s2=1;P_=96;Dl=-6
a,b=state(D,s2,[(MOT,Dl)],H,N);ae,be=state(D,s2,[(MOT+[ERR],Dl)],H,N)
def orbit(a,b,T):
    out=[cells(a,H),cells(b,H)]; s=Sim(0,a,b,0)
    for t in range(1,T+1): s.to(t); out.append(cells(s.b,H))
    return out
if __name__=='__main__':
    O=orbit(a,b,96); print('prepared',O[0],O[1]); assert O[96]==O[0] and O[97]==O[1]
    E=orbit(ae,be,96)
    print('err',[c for c in set(E[0])|set(E[1]) if E[0].get(c,0)!=O[0].get(c,0) or E[1].get(c,0)!=O[1].get(c,0)])
    for t in range(0,97): 
        d={c:E[t+1].get(c,0)-O[t+1].get(c,0) for c in set(E[t+1])|set(O[t+1]) if E[t+1].get(c,0)!=O[t+1].get(c,0)}
        if 20<=t<=60: print(t,d)
    print('max cells per slice',max(map(len,O)),max(map(len,E)),'box',min(min(c) for o in O for c in o),max(max(c) for o in O for c in o))
