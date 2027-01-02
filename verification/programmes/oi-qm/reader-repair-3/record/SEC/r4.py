# rest media, purely static necessary condition: A,B at rest within distance R of S and every q in S has an open edge in A and in B
import sys,time
sys.path.insert(0,'SEC');from r3 import *
def stat(S,R,contents=(0,1)):
    n=[0];cl=[];s={}
    def v(c):
        if c not in s: n[0]+=1;s[c]=n[0]
        return s[c]
    ball=set(S);fr=set(S)
    for _ in range(R): fr={add(c,e) for c in fr for e in N6}-ball;ball|=fr
    for sg in (0,1):
        val=lambda c:v(c)*(-1 if sg and c in S else 1)
        for c in ball:
            xs=[val(add(c,e)) for e in N6]
            for p,q in C4: cl.append([-xs[p[0]],-xs[p[1]],xs[q[0]],xs[q[1]]])
        if sg not in contents: continue
        for q in S:
            big=[]
            for e in N6:
                p=add(q,e);oth=[val(add(p,f)) for f in N6 if add(p,f)!=q]
                for z in (1,-1): # z=1: q=0, others exactly one 1 ; mirrored
                    n[0]+=1;o=n[0];big.append(o);cl.append([-o,-z*val(q)]);cl.append([-o]+[z*x for x in oth])
                    for a,b in itertools.combinations(oth,2): cl.append([-o,-z*a,-z*b])
            cl.append(big)
    return cl,s
if __name__=='__main__':
    for k in map(int,sys.argv[2:]):
        yes=[];no=0;t=time.time()
        for S in shapes(k):
            cl,s=stat(S,int(sys.argv[1]))
            with Cadical153(bootstrap_with=cl) as so:
                if so.solve(): yes.append(S)
                else: no+=1
        print('cells',k,'shapes with exits',len(yes),'without',no,round(time.time()-t,1),yes[:6],flush=True)
