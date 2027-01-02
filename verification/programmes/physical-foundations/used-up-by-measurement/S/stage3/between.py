"""Law M: both joint questions on two halves, S = 14/5, no message. All chances exact (whole numbers of hundredths)."""
import itertools,collections
from fractions import Fraction as F
P=itertools.product
# hidden content of a carrier: ('d',(z,x)) = settled, direction with z*z+x*x=25 ; or ('l',partner,(sz,sx)) = linked by two signs
DIR=[(5,0),(-5,0),(0,5),(0,-5),(4,3),(4,-3),(-4,3),(-4,-3)]; V=list(P((1,-1),repeat=2)); AX=[(5,0),(0,5),(4,3),(4,-3)]
g=lambda s,d:(s[0]*d[0],s[1]*d[1])
def ask(w,i,a): # single question along axis a: list of (hundredths, result, new world)
    out=[]
    for r in (1,-1):
        n=dict(w); m=(r*a[0],r*a[1])
        if w[i][0]=='d': c=50+2*r*(w[i][1][0]*a[0]+w[i][1][1]*a[1])
        else: c=50; n[w[i][1]]=('d',g(w[i][2],m))          # far act: the partner is settled
        n[i]=('d',m); assert c>=0
        if c: out.append((c,r,n))
    return out
def joint(w,i,j,relink=True): # both joint questions at once: result s=(sz,sx) = signs of z1z2 and x1x2
    out=[]
    for s in V:
        n=dict(w); a,b=w[i],w[j]
        if a[0]=='d' and b[0]=='d': c=25+s[0]*a[1][0]*b[1][0]+s[1]*a[1][1]*b[1][1]
        elif a[0]=='l' and a[1]==j: c=100 if a[2]==s else 0
        else:
            c=25
            if a[0]=='l' and b[0]=='l': t=g(g(a[2],s),b[2]); n[a[1]]=('l',b[1],t); n[b[1]]=('l',a[1],t)   # far partners linked
            elif a[0]=='l': n[a[1]]=('d',g(a[2],g(s,b[1])))
            else: n[b[1]]=('d',g(b[2],g(s,a[1])))
        if not relink: n=dict(w)                            # control: far partners not touched
        n[i]=('l',j,s); n[j]=('l',i,s); assert c>=0
        if c: out.append((c,s,n))
    return out
act=lambda w,c: ask(w,c[1],c[2]) if c[0]=='ask' else joint(w,c[1],c[2],c[0]=='joint')
key=lambda w:frozenset(w.items())
def configs(T): # every content of the touched carriers T: settled, linked outside, linked among themselves
    def rec(rest,w):
        if not rest: yield w; return
        i,r=rest[0],rest[1:]
        for d in DIR: yield from rec(r,{**w,i:('d',d)})
        for s in V: yield from rec(r,{**w,i:('l','o%d'%i,s),'o%d'%i:('l',i,s)})
        for k in r:
            for s in V: yield from rec(tuple(z for z in r if z!=k),{**w,i:('l',k,s),k:('l',i,s)})
    return rec(T,{})
def both(w,c1,c2,swap):
    t=collections.Counter()
    for p,r,n in act(w,c1):
        for q,u,m in act(n,c2): t[(u,r) if swap else (r,u),key(m)]+=p*q
    return t
if __name__=='__main__':
    # 1. complete: two contacts without a common carrier may be exchanged: same joint chances of results and of all hidden contents
    n=bad=tot=0
    for T,A,Bs in [((1,2,3,4),[('joint',1,2)],[('joint',3,4)]),((1,3,4),[('ask',1,a) for a in AX],[('joint',3,4)]),((1,3),[('ask',1,a) for a in AX],[('ask',3,a) for a in AX])]:
        for w in configs(T):
            for c1 in A:
                for c2 in Bs:
                    n+=1; x,y=both(w,c1,c2,False),both(w,c2,c1,True); bad+=x!=y; tot+=sum(x.values())!=10000
    print('exchange of contacts: cases',n,', different',bad,', chances not adding to 1:',tot)
    pair=lambda a,b:{a:('l',b,(1,1)),b:('l',a,(1,1))}
    def mean(w,plan,f):
        t=F(0); todo=[(F(1),w,tuple(plan),())]
        while todo:
            p,v,pl,res=todo.pop()
            if not pl: t+=p*f(res); continue
            todo+=[(p*F(c,100),m,pl[1:],res+(r,)) for c,r,m in act(v,pl[0])]
        return t
    Z,X,b0,b1=AX
    c={(a,b):mean(pair(1,2),[('ask',1,a),('ask',2,b)],lambda r:r[0]*r[1]) for a in (Z,X) for b in (b0,b1)}
    print('S =',c[Z,b0]+c[Z,b1]+c[X,b0]-c[X,b1],'; means',*c.values())
    # 2. the hypotheses of QX 2(e): near carriers 1,3, far 2,4, both orders
    w={**pair(1,2),**pair(3,4)}; ok=True
    for b,d in P((b0,b1),repeat=2):
        for order in (0,1):
            J,f1,f2=('joint',1,3),('ask',2,b),('ask',4,d); pl=[J,f1,f2] if order==0 else [f1,f2,J]
            js=(lambda r:r[0]) if order==0 else (lambda r:r[2]); ff=(lambda r:r[1]*r[2]) if order==0 else (lambda r:r[0]*r[1])
            ok&= mean(w,pl,lambda r:js(r)[0]*ff(r))==c[Z,b]*c[Z,d] and mean(w,pl,lambda r:js(r)[1]*ff(r))==c[X,b]*c[X,d]
            ok&= all(mean(w,pl,lambda r:int(js(r)==s))==F(1,4) for s in V)
    print('both joint answers together have the means c(Z,b)c(Z,d), c(X,b)c(X,d); their own law never depends on the far questions:',ok)
    print('asked twice, same joint answers:',mean(w,[('ask',2,b0),('joint',1,3),('joint',3,1)],lambda r:int(r[1]==r[2]))==1)
    # the other two hidden signs of the far partners: after the joint contact comes first, far partners sorted by s are linked like a fresh pair
    def sortedS(kind):
        e=lambda a,b:mean(w,[(kind,1,3),('ask',2,a),('ask',4,b)],lambda r:r[0][0 if a==Z else 1]*r[1]*r[2])
        return e(Z,b0)+e(Z,b1)+e(X,b0)-e(X,b1)
    print('S of the two FAR carriers sorted by the joint answers:',sortedS('joint'),'; control, joint contact leaves far partners alone:',sortedS('stale'))
    bd=0
    for v in configs((1,3,4)):
        for a in AX: bd+=both(v,('ask',1,a),('stale',3,4),False)!=both(v,('stale',3,4),('ask',1,a),True)
    print('control, exchange test when the joint contact leaves far partners alone: different cases',bd)
    # 3. control: if a settled direction could be read, B would see A's question
    see=lambda a:{m[2][1] for _,_,m in ask(pair(1,2),1,a)}
    print('hidden direction of the far half after A asks Z or X:',see(Z),see(X))
    # 4. why not more: the same law with a far direction (z,x) outside the circle has a negative joint chance
    for z,x in ((4,3),(4,4),(5,5)): print('direction',(z,x),': S =',F(2*(z+x),5),', smallest joint chance',F(25-z*z-x*x,100))
