"""Open patch (no periodicity): column (0,0) blinks 0,0,1,1 with antiphase sides; all other cells of the patch whose neighbours are known must have S in {0,3,6}.
UNSAT on a finite patch = no background on Z^3 at all has such a column with silent surroundings."""
import subprocess, itertools
CAD='cadical'
N=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def patch(R,H,T,ph=0,allowed=(0,3,6),tl=30):
    var={};cl=[];v=lambda *k:var.setdefault(k,len(var)+1)
    w=lambda t:((t+ph)%4)//2
    inside=lambda x,y,z:abs(x)+abs(y)<=R and 0<=z<H
    for t in range(T):
        for x,y,z in itertools.product(range(-R,R+1),range(-R,R+1),range(-1,H+1)):
            if (x+y+z+t)%2 or abs(x)+abs(y)>R: continue
            if (x,y)==(0,0): cl.append([v(t,x,y,z)*(1 if w(t) else -1)])
            if abs(x)+abs(y)==1: cl.append([v(t,x,y,z)*(-1 if w(t) else 1)])
    for t in range(T):
        for x,y,z in itertools.product(range(-R+1,R),range(-R+1,R),range(H)):
            if (x+y+z+t)%2==0 or abs(x)+abs(y)>=R or (x,y)==(0,0): continue
            nb=[v(t,x+a,y+b,z+c) for a,b,c in N]
            pm=(v(t+1,x,y,z),v(t-1,x,y,z)) if 0<t<T-1 else None
            for bits in itertools.product((0,1),repeat=6):
                S=sum(bits);ante=[-u if b else u for u,b in zip(nb,bits)]
                if S not in allowed: cl.append(ante)
                elif pm:
                    p,m=pm;cl+=[ante+[p,m],ante+[-p,-m]] if S in(2,3,4) else [ante+[p,-m],ante+[-p,m]]
    s='p cnf %d %d\n'%(len(var),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([CAD,'-q','-t',str(tl)],input=s,capture_output=True,text=True).stdout
    return 'SAT' if 's SAT' in r else 'UNSAT' if 's UNSAT' in r else 'UNKNOWN'
if __name__=='__main__':
    for R in(2,3,4):
        for H in (1,2,3):
            for T in (1,2,3,4,5,6): print('R',R,'H',H,'T',T,[patch(R,H,T,ph) for ph in range(4)],flush=True)
