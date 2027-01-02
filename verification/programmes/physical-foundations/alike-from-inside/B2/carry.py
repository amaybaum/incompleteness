"""What carries over to 0, 45, 90 degrees (decimal numbers): smallest set of answer lists, forced forgetting, undo bound."""
from itertools import product,combinations
from math import cos,radians,log
def study(ang):
    P=lambda a,b:cos(radians(a-b)/2)**2
    pats=list(product((1,0),repeat=3)); E=1e-9
    def spread(sub,q,s):
        o=[m for m in range(3) if m!=q]; u,v=[P(ang[q],ang[m]) if s else 1-P(ang[q],ang[m]) for m in o]
        cell=lambda a,b:tuple({q:s,o[0]:a,o[1]:b}[i] for i in range(3))
        f=[c for c,x in((0,cell(1,1)),(u,cell(1,0)),(v,cell(0,1)),(u+v-1,cell(0,0))) if x not in sub]
        if f and (max(f)-min(f)>E or f[0]<max(0,u+v-1)-E or f[0]>min(u,v)+E): return None
        c=f[0] if f else None
        return {cell(1,1):c,cell(1,0):u-c,cell(0,1):v-c,cell(0,0):1-u-v+c} if f else {}
    for n in range(1,9):
        ok=[S for S in combinations(pats,n) if all(spread(S,q,s) is not None for q in range(3) for s in(1,0))]
        if ok: break
    S=ok[0]; dets=[]
    for t in range(3):
        side=[p for p in S if p[t]]; M=[[spread(S,q,1).get(p,0) for p in side] for q in range(3)]
        dets.append(M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
    d=lambda i,j:1-P(ang[i],ang[j])
    print(ang,": smallest number of lists",n,"in",len(ok),"way(s); determinants (not 0 = forgetting forced):",[round(x,4) for x in dets])
    print("   read along",ang[1],"and undo, then",ang[2],": even-0 at least",round(d(0,2)-d(0,1),4),", even-%s exactly"%ang[1],round(d(1,2),4),"; price of likeness",round(d(0,2)-d(0,1)-d(1,2),4))
    m=max(d(0,1),1-d(0,1)); print("   kept answers from K contents: at most log K /",round(-log(m,2),4),"(log to base 2), alternating",ang[0],"and",ang[1])
study((0,60,120)); study((0,45,90))
