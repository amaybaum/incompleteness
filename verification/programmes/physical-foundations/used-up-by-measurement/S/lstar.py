# Law L*: law L of #2150 with one change: the deciding digit sits on a third, fresh carrier m and is overwritten by the result.
# Carrier: link (partner, relation), flag fresh/used, value 0..3. Only contact J(i,j,m). Used values may be looked at freely.
import sys,os,itertools,collections,random
sys.path.insert(0,sys.argv[1]); from law import *
def J(w,val,fresh,x,i,j,m):
    if not fresh[m]: return None                       # spent carriers decide nothing
    v=table(x,w.g[i],val[m]) if w.p[i]==j else val[m]
    w.put(i,j,v); val[m]=v; fresh[m]=False; return v
I=(0,0)
# Bell run: a1,a2=0,1 b1,b2=2,3 ; links a1-b1 by r, a2-b2 by 1; setting = who stands on the left; meters 4,5 linked with each other
def S(x):
    E={}
    for sA in (0,1):
        for sB in (0,1):
            c=collections.Counter()
            for dA,dB in itertools.product(range(4),repeat=2):
                w=Coarse([(0,2,(1,0)),(1,3,I),(4,5,I)]); val=[0]*4+[dA,dB]; fr=[True]*6
                a=J(w,val,fr,x,*((0,1) if sA==0 else (1,0)),4); b=J(w,val,fr,x,*((2,3) if sB==0 else (3,2)),5); c[a,b]+=1
            E[sA,sB]=c
    best=None
    for fa in itertools.product((1,-1),repeat=8):
        # best two-valued reading of the four results for A (per setting), B answers optimally for the CHSH sum
        t=F(0)
        for sB in (0,1):
            for b in range(4):
                z=sum((-1 if sA and sB else 1)*fa[4*sA+a]*E[sA,sB][a,b] for sA in (0,1) for a in range(4)); t+=abs(z)
        best=t/16 if best is None or t/16>best else best
    return best
print('S of L*: x=3',S(3),' x=4',S(4),' x=2',S(2))
# silence: B holds b1,b2 and a linked pair c1,c2 (4,5); all fresh. A holds a1,a2, meter 6 (linked with 7).
def law(x,word,pos,act):
    c=collections.Counter()
    for d in itertools.product(range(4),repeat=5):
        w=Coarse([(0,2,(1,0)),(1,3,I),(4,5,(2,0)),(6,7,I)]); val=[0,0]+list(d)+[0]; fr=[True]*8; out=[]
        for k in range(len(word)+1):
            if k==pos and act: J(w,val,fr,x,act[0],act[1],6)
            if k<len(word): out.append(J(w,val,fr,x,*word[k]))
        out.append(tuple(None if fr[i] else val[i] for i in (2,3,4,5)))      # free look at every used value
        c[tuple(out)]+=1
    return c
tr=list(itertools.permutations((2,3,4,5),3)); random.seed(1); n=bad=0
words=[(t,) for t in tr]+random.sample([(s,t) for s in tr for t in tr],60)+[tuple(random.choice(tr) for _ in range(4)) for _ in range(25)]
for x in (3,4):
    for wd in words:
        ref=law(x,wd,0,None)
        for act in ((0,1),(1,0)):
            for pos in sorted({0,len(wd)//2,len(wd)}): n+=1; bad+=law(x,wd,pos,act)!=ref
print('L*: comparisons of B\'s complete results and used values with and without A\'s act',n,', different',bad)
