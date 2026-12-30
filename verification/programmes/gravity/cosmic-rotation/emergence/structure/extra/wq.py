# one-cell wire in the flat medium b of any q>=3: displacements -1,0,1 only. all z-periods pz
import itertools,sys
R=lambda m:(m+1)//3
def st(A,B):
    n=len(A);return tuple(R(A[i-1]+A[(i+1)%n])-B[i] for i in range(n)),A
for pz in(1,2,3,4,5):
    seen=set();cnt={};ex=[]
    good=0
    for s in itertools.product((-1,0,1),repeat=2*pz):
        s=(s[:pz],s[pz:])
        if s in seen: continue
        o=[];c=s;bad=False
        while True:
            o.append(c);seen.add(c);c=st(*c)
            if max(map(abs,c[0]))>1:bad=True;break
            if c==s:break
        if bad: continue
        good+=1
        for (A,B) in o:
            for z0 in range(pz):
                for e in(1,-1):
                    if abs(A[z0]+e)>1:continue
                    T=40;L=2*T+8;L+=-L%pz;m=(L//2//pz)*pz
                    P=(tuple(A)*(L//pz),tuple(B)*(L//pz));Q=(P[0][:m+z0]+(P[0][m+z0]+e,)+P[0][m+z0+1:],P[1]);leak=False
                    for t in range(T):
                        P=st(*P);Q=st(*Q)
                        if max(map(abs,Q[0]))>1:leak=True;break
                    if leak:k='leaves -1..1'
                    else:
                        d=[i-m-z0 for i in range(L) if P[0][i]!=Q[0][i] or P[1][i]!=Q[1][i]]
                        k='static' if max(map(abs,d))<=6 else 'GLIDER' if max(d)-min(d)<=8 else 'pair' if len(d)<=8 else 'growing'
                    cnt[k]=cnt.get(k,0)+1
                    if k in('GLIDER','pair') and len(ex)<3:ex.append((k,A,B,z0,e,min(d),max(d),len(d)))
    print('pz',pz,'closed orbits',good,cnt,ex,flush=True)
