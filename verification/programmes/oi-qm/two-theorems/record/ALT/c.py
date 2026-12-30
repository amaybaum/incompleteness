# independent checks for Theorem B
import itertools
from fractions import Fraction as F
I='1xpy'
pi=dict(zip('11 x1 1p xp 1x xx p1 pp y1 yp 1y xy yx py px yy'.split(),'11 x1 1p xp xx 1x pp p1 yp y1 xy 1y py yx yy px'.split()))
def law(e,e2,u,v):
    M={k:[(pi[k],F(1))] for k in pi}
    for k,s in dict(y1=e,yp=e,**{'1y':e2,'xy':e2},px=u,yy=u,yx=v,py=v).items(): M[k]=[(pi[k],F(s))]
    return M
H=law(1,1,1,1); H['1y']=[('xy',F(-1))]; H['xy']=[('1y',F(-1))]
for k,s in dict(y1='+px +py -y1 -yp',px='+y1 -yx -yp -yy',yp='-px -py -y1 -yp',py='+y1 +yx -yp +yy',yx='-px +py +yx -yy',yy='-px +py -yx +yy').items():
    H[k]=[(t[1:],F(1 if t[0]=='+' else -1,2)) for t in s.split()]
def setup(n):
    keys=[''.join(t) for t in itertools.product(I,repeat=n)]; return keys,{k:i for i,k in enumerate(keys)}
def cmat(n,M,i,j):
    keys,pos=setup(n); R=[]
    for k in keys:
        r=[]
        for c,g in M[k[i]+k[j]]:
            l=list(k); l[i],l[j]=c; r.append((pos[''.join(l)],int(2*g)))
        R.append(r)
    return R
def tmat(n,i,eta):
    keys,pos=setup(n); return [[(pos[k[:i]+{'x':'p','p':'x'}.get(k[i],k[i])+k[i+1:]],2*(eta if k[i]=='y' else 1))] for k in keys]
def start(n,qs,signs):
    keys,pos=setup(n); return tuple(__import__('math').prod(1 if c=='1' else (s if c==q else 0) for c,q,s in zip(k,qs,signs))*1024 for k in keys)
def ap(A,s): return tuple(sum(g*s[c] for c,g in r)//2 for r in A)
def ok(n,s,quest='xpy',ka=1):
    keys,pos=setup(n)
    for o in itertools.product(quest,repeat=n):
        v=[(s[pos[''.join(o[i] if m>>i&1 else '1' for i in range(n))]]*ka**sum(o[i]=='y' for i in range(n) if m>>i&1),m) for m in range(2**n)]
        if any(sum(-x if bin(m&f).count('1')%2 else x for x,m in v)<-1e-9 for f in range(2**n)): return False
    return True
def close(n,acts,starts='xpy',quest='xpy',ka=1):
    st=[start(n,q,s) for q in itertools.product(starts,repeat=n) for s in itertools.product((1,-1),repeat=n)]; seen=set(st)
    for s in st:
        for A in acts:
            t=ap(A,s)
            if t not in seen:
                if not ok(n,t,quest,ka): return False
                seen.add(t); st.append(t)
    return len(seen)
print('(d) halves: contact only',close(2,[cmat(2,H,0,1)]),'; with turn',close(2,[cmat(2,H,0,1)]+[tmat(2,i,1) for i in(0,1)]))
S=list(itertools.product((1,-1),repeat=4))
r=[close(2,[cmat(2,law(*c),0,1),cmat(2,law(*c),1,0)]) for c in S]; print('(e) 16 rules, both directions:',r)
w=[(c,eta) for c in S for eta in(1,-1) if close(2,[cmat(2,law(*c),0,1),cmat(2,law(*c),1,0)]+[tmat(2,i,eta) for i in(0,1)])]
print('    with turn:',len(w),'all e=e2 and u=eta e v:',all(c[0]==c[1] and c[2]==eta*c[0]*c[3] for c,eta in w))
one=lambda c,n=3:[cmat(n,law(*c),i,j) for i in range(n) for j in range(i+1,n)]
print('three cells, contacts only i<j, (e,e2,u,v) left: starts XPY',[c for c in S if close(3,one(c))],
 '| starts X,P, questions X,P:',[c for c in S if close(3,one(c),'xp','xp')],'| starts X,P, dull Y 0.3:',[c for c in S if close(3,one(c),'xp','xpy',.3)])
# step 1 and 6 for both rules, and B.5
def ev(n,s,w): keys,pos=setup(n); return F(s[pos[w]],1024)
for u in(1,-1):
    C=cmat(2,law(1,1,u,1),0,1); s=ap(C,start(2,'px',(1,1))); fl=[(1,1),(1,-1),(-1,1),(-1,-1)]; keys,pos=setup(2); res=[]
    for i in range(4):
        for j in range(4):
            sg=lambda k,f:{'1':1,'x':f[0],'p':f[1],'y':f[0]*f[1]}[k]
            t=tuple(s[pos[k]]*sg(k[0],fl[i])*sg(k[1],fl[j]) for k in keys); res.append(ev(2,ap(C,t),'px')==fl[i][0]*fl[i][1]*fl[j][0]*fl[j][1])
    print('step 1, u',u,all(res))
M=law(1,1,1,1); seq=[cmat(3,M,0,1),cmat(3,M,1,2),tmat(3,0,1),cmat(3,M,0,1),tmat(3,0,1),cmat(3,M,0,2)]; keys,pos=setup(3)
for r in (F(3,5),F(1,2)):
    s=[__import__('math').prod({'1':F(1),'x':r,'p':r,'y':F(0)}[c] for c in k) for k in keys]
    for A in seq: s=[sum(F(g,2)*s[c] for c,g in row) for row in A]
    d=lambda q:sum(s[pos[q+a+b]] for a in'1x' for b in'1x')/4
    print('B.5: r',r,'chance',d('1'),'x,p,y after sorting',[str(d(q)/d('1')) for q in'xpy'],'4r^3 =',4*r**3)
