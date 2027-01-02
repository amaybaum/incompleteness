# World Z rebuilt from section 2 of ASSESSMENT.md; own code. Gaps in the text are switches.
import itertools as I, collections as C
def act(st,m,rec,reader):
    c,l=st                       # c: list [q,p]; l: dict half->[far half, turned?]
    if m[0]=='T': c[m[1]].reverse(); 
    if m[0]=='T' and m[1] in l: l[m[1]][1]^=1
    if m[0]=='K':
        for i,keep in((m[1],0),(m[2],1)):       # first keeps q (place 0), second keeps p (place 1)
            if i in l:
                b,o=l.pop(i); ob=l.pop(b)[1]
                if keep^o: c[b][1^ob]^=1        # surviving bit is the original p
        i,j=m[1:]; v=[c[i][0],c[j][1]]; c[i][:]=v; c[j][:]=v
        rec.append(v[0] if reader=='q' else tuple(v))
    if m[0]=='L': rec.append(c[m[1]][0])        # look without contact
def start(r,k,pair='alike'):
    c=[[r,r],[r,r] if pair=='alike' else [r,r]]+[list(x) for x in k]
    return c,{0:[1,0],1:[0,0]}
def S(unk=(0,1)):
    out=[]
    for order in(0,1):
        s=0
        for x,y in I.product((0,1),repeat=2):
            e=n=0
            for r,u,v in I.product(unk,(0,1),(0,1)):
                st=start(r,[(0,u),(0,v)]);A=[];B=[]
                a=[('T',0)]*x+[('K',0,2)];b=[('T',1)]*y+[('K',1,3)]
                for m,w in ([(m,A) for m in a]+[(m,B) for m in b] if order==0 else [(m,B) for m in b]+[(m,A) for m in a]): act(st,m,w,'q')
                e+=(-1)**(A[0]^B[0]);n+=1
            s+=(-1)**(x&y)*e/n
        out.append(s)
    return out
def silent(L,reader='q',unk=(0,1),looks=False,init=False):
    mv=[('T',i) for i in(1,3)]+[('K',i,j) for i in(1,3,4) for j in(1,3,4) if i!=j]
    if looks: mv+=[('L',1)]
    Ap=[[],[('K',0,2)],[('T',0),('K',0,2)],[('K',2,0)],[('T',0),('K',2,0)]]
    worst=0;n=0;w0=None
    for k in range(1,L+1):
        for w in I.product(mv,repeat=k):
            for pos in range(k+1):
                laws=[]
                for a in Ap:
                    d=C.Counter()
                    for r in unk:
                        for u,t in I.product((0,1),repeat=2):
                            st=start(r,[(0,0),(0,u),(1,t)]);R=[]
                            for q,m in enumerate(w+(None,)):
                                if q==pos:
                                    for z in a: act(st,z,[],'q')
                                if m: act(st,m,R,reader)
                            d[tuple(R)]+=1/len(unk)/4
                    laws.append(d)
                for d in laws[1:]:
                    n+=1;t=sum(abs(d[z]-laws[0][z]) for z in set(d)|set(laws[0]))/2
                    if t>worst: worst,w0=t,(w,pos)
    return n,worst,w0
print('S (A first, B first)',S(),' known start',S((0,)))
print('silence, only q seen, at contact  ',silent(4))
print('p also seen at contact            ',silent(3,reader='qp'))
print('q may be looked at without contact',silent(3,looks=True))
print('starting bit known                ',silent(2,unk=(0,)))
