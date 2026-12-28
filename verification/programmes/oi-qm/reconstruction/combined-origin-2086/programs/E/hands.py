# Handedness world: each cell has a hidden hand s=+-1; only products s_i s_j matter. Exact, integers.
import os,runpy,io,contextlib
with contextlib.redirect_stdout(io.StringIO()): T=runpy.run_path(os.path.join(os.path.dirname(os.path.abspath(__file__)),'tables.py'))
contact,word=T['contact'],T['word']; nm='1xyz'
# linked pair from separate sharp cells: question z, cell sharp in x, recorder start z, blank axis x
def run(hand,start,a):
    c=contact(a,hand); out={}
    for k,v in start.items(): s,p,q=c[k]; out[p,q]=out.get((p,q),0)+s*v
    return out
st={(0,0):1,(1,0):1,(0,3):1,(1,3):1}
P,M=run(1,st,3),run(-1,st,3)
sh=lambda d:{nm[i]+nm[j]:v for (i,j),v in sorted(d.items()) if v}
print("same hands:",sh(P)); print("opposite hands:",sh(M))
print("separately prepared (both equally likely), twice the table:",sh({k:P.get(k,0)+M.get(k,0) for k in set(P)|set(M)}))
# reading s1 s2 with one fresh recorder in z: quarter turn by cell 1, then by cell 2; cells untouched
def rec(h,j): s,p,q=word((1,2,3),h)[0,j]; return s,q
for h1 in(1,-1):
    for h2 in(1,-1):
        s,q=rec(h1,3); t,q2=rec(h2,q); print("hands",h1,h2,"recorder z ->",'+' if s*t>0 else '-',nm[q2])
# a sharp cell in +z next to any partner: the contact leaves every number a*y as it is, for both hands
for h in(1,-1):
    c=contact(3,h); print("hand",h,"certain question asked, nothing changes:",all(run(h,{(0,j):1,(3,j):1},3)=={(0,j):1,(3,j):1} for j in range(4)) , "(sum over yes part)")
