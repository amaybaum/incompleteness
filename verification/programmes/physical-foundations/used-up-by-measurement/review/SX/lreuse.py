# L* with its flag "a spent carrier decides nothing again" taken away. One contact J(i,j,m); everything else as in the line's law.
# usage: lreuse.py DA2_FOLDER
import sys,itertools,collections
sys.path.insert(0,sys.argv[1]); from law import *
def J(w,val,fresh,x,i,j,m,ban):
    if ban and not fresh[m]: return None
    v=table(x,w.g[i],val[m]) if w.p[i]==j else val[m]
    w.put(i,j,v); val[m]=v; fresh[m]=False; return v
# carriers a1 a2 b1 b2 = 0..3 (a1-b1, a2-b2 linked), c1..c4 = 4..7 B's, meters: A's 8, B's 9,10; 
def law(x,word,act,ban,rel=((0,0),(0,0))):
    c=collections.Counter()
    for d in itertools.product(range(4),repeat=4):
        w=Coarse([(0,2,rel[0]),(1,3,rel[1]),(4,5,(0,0)),(6,7,(0,0)),(8,9,(0,0)),(10,11,(0,0))])
        val=[0]*8+[d[0],d[1],d[2],0]; fr=[True]*12; out=[]
        k0=word[0]; out.append(J(w,val,fr,x,*k0,ban))          # before A's act
        if act: J(w,val,fr,x,0,1,8,ban)
        for k in word[1:]: out.append(J(w,val,fr,x,*k,ban))
        c[tuple(out)]+=1
    return c
def dist(a,b): return F(sum(abs(a[k]-b[k]) for k in set(a)|set(b)),2*sum(a.values()))
for x in (3,4):
    for ban in (True,False):
        best=max(((dist(law(x,wd,0,ban),law(x,wd,1,ban)),wd) for wd in
          [((4,6,9),(2,3,9)),((4,6,9),(3,2,9)),((4,6,9),(2,3,10)),((4,5,9),(2,3,9)),((2,4,9),(2,3,9),(2,3,9))]),key=lambda t:t[0])
        print('x',x,'| spent carriers decide nothing again:',ban,'| largest difference of B\'s lists with/without A\'s contact:',best[0],best[1])
