import sys; sys.argv=['x','0']
src=open('plans.py').read().replace('bfs(False,99); bfs(True,int(sys.argv[1]))',''); exec(src)
import math
from lots import *
sys.path.insert(0,'.')
# blocks with path length; one-sided bound for the tables xx=xp=px=-pp=r
seen=S0; new=S0; found={}
best=9
for l in range(1,9):
    X=uniq(step(new,True)); a=np.concatenate([seen,X]); v=np.ascontiguousarray(a.reshape(len(a),16)).view('V16').ravel()
    _,i=np.unique(v,return_index=True); i=np.sort(i); new=a[i[i>=len(seen)]]; seen=a[i]
    for u in dirs(new):
        x,y=u; m=(abs(x*x-y*y)+abs(2*x*y))/(x*x+y*y); best=min(best,4/m)
    print('length',l,'one side steers: S <=',round(best,6))
    K=new.astype(int)
    for o in range(4): # notes shown = o : half in, half out
        B=K[:,[o,4+o],:]
        for nm,c in (('d-',B[:,1,1]-B[:,0,0]),('d+',B[:,0,0]-B[:,1,1])):
            b=B[:,0,1]; ok=(b==B[:,1,0])&(c==2*b)&(b!=0)
            for M2 in B[ok]:
                d=M2[0,0] if nm=='d-' else M2[1,1]
                lam=sorted((abs(d+M2[0,1]*(1-2**.5)),abs(d+M2[0,1]*(1+2**.5))))
                q=lam[0]/lam[1]
                if q<.99 and (nm not in found or l<found[nm][0] or (l==found[nm][0] and q<found[nm][3])): found[nm]=(l,o,M2.tolist(),round(q,4))
print('shortest blocks',found)
for nm,(l,o,m,q) in found.items():
    P=np.array(m,dtype=object); R=P
    out=[]
    for n_ in range(1,6):
        x,y=R[0]; x,y=int(x),int(y); g=(abs(x*x-y*y)+abs(2*x*y))/(x*x+y*y); out.append(round(4/g,8)); R=R.dot(P)
    print(nm,'S bound after 1..5 blocks',out)
# question 3
acts={'nothing':[],'asks x':ask(0,0),'asks p':ask(0,1),'asks p, notes, undoes':ask(0,1)+[(1,2)]+ask(0,1)[::-1]}
for b in (0,1):
    q1=ask(3,b); q2=[(x if x!=4 else 5) for x in ()]; second=[tuple(5 if x==4 else x for x in c) for c in q1]
    for nm,first in (('ask, wait, ask on 2nd note',q1),('ask, note, undo, ask again',q1+[(4,5)]+q1[::-1])):
        last=second if nm.startswith('ask, wait') else q1
        for an,act in acts.items():
            o=run(P5,M,first+act+last); c={}
            for w,_ in o: c[w.z[4:]]=c.get(w.z[4:],0)+1
            print('B question','xp'[b],nm,'| A',an,sorted(c.items()))
    base=[w.z[4] for w,_ in run(P5,M,q1)]
    for an,act in acts.items():
        if act:
            before=sum(x!=w.z[4] for x,(w,_) in zip(base,run(P5,M,act+q1)))
            r0=[w.z[5] for w,_ in run(P5,M,q1+second)]
            after=sum(x!=w.z[5] for x,(w,_) in zip(r0,run(P5,M,q1+act+second)))
            print('   A',an,': lots where this changes B answer before copying',before,', after copying',after,'of',M)
