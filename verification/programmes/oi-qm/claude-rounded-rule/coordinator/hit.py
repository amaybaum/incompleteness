# own scan: a mover meets one flipping cell (value 1, then 0, -1, 0). Classify cold ends (at most 40 cells).
import sys; sys.argv=['']; exec(open('MAIN/g3.py').read().split("for name")[0])
from collections import Counter
def shift(p,d): return {(x+d[0],y+d[1],z+d[2]):v for (x,y,z),v in p.items()}
def add(p,q):
    r=dict(p)
    for k,v in q.items(): r[k]=r.get(k,0)+v
    return {k:v for k,v in r.items() if v}
M={"diag":({(1,0,0):-1,(0,1,0):-1,(0,0,1):-1},{(0,0,0):-2},(8,8,8),(-1,-1,-1)),"three":({(0,0,0):-1,(0,0,2):1},{(0,0,1):-2},(0,0,-10),(0,0,1))}
def comp(cells):
    cells=set(cells); out=[]
    while cells:
        st=[cells.pop()]; c=list(st)
        while st:
            p=st.pop()
            for q in [q for q in cells if max(abs(q[i]-p[i]) for i in range(3))<=3]: cells.remove(q); st.append(q); c.append(q)
        out.append(c)
    return out
for name,(a0,b0,d,v) in M.items():
    C=Counter(); ex={}
    for ox in range(-3,4):
        for oy in range(-3,4):
            for ph in range(4):
                for sg in(1,-1):
                    fl=[({(0,0,0):1},{}),({},{(0,0,0):1}),({(0,0,0):-1},{}),({},{(0,0,0):-1})][ph]
                    D=(d[0]+ox,d[1]+oy,d[2]); a=shift({k:sg*x for k,x in a0.items()},D); b=shift({k:sg*x for k,x in b0.items()},D)
                    fa,fb=a,b; a,b=add(a,fl[0]),add(b,fl[1]); xa,xb=fl; hot=False
                    for t in range(100):
                        a,b=step(a,b); fa,fb=step(fa,fb); xa,xb=step(xa,xb)
                        if len(b)>40: hot=True;break
                    if hot: C['hot']+=1; continue
                    if a==add(fa,xa) and b==add(fb,xb): C['no hit']+=1; continue
                    mid=[]
                    for c in comp(set(a)|set(b)):
                        mid.append(tuple(round(sum(p[i] for p in c)/len(c)) for i in range(3)))
                    k='cold'; C[k]+=1; ex.setdefault(k,[]).append(((ox,oy,ph,sg),sorted(mid)))
    print(name,dict(C)); 
    for e in ex.get('cold',[])[:8]: print('  ',e)
