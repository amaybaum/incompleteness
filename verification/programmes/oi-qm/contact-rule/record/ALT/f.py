# card 2: (1) sign patterns with few starts / few questions, (2) halves law and phases against the steps, (3) step 6 without reverse act
import itertools, sympy as sp
from fractions import Fraction as F
I='1xpy'
pi=dict(zip('11 x1 1p xp 1x xx p1 pp y1 yp 1y xy yx py px yy'.split(),'11 x1 1p xp xx 1x pp p1 yp y1 xy 1y py yx yy px'.split()))
def law(e,e2,m,s):
    g={k:1 for k in pi}
    for k in('y1','yp'): g[k]=e
    for k in('1y','xy'): g[k]=e2
    for k in('yx','py'): g[k]=m
    for k in('px','yy'): g[k]=s
    return g
def run(n,g,q,pairs,starts,quest):
    keys=[''.join(t) for t in itertools.product(I,repeat=n)]; pos={k:i for i,k in enumerate(keys)}
    acts=[]
    for u,v in pairs:
        r=[]
        for k in keys:
            c=pi[k[u]+k[v]]; l=list(k); l[u],l[v]=c; r.append((pos[''.join(l)],g[k[u]+k[v]]))
        acts.append(r)
    for u in range(n): acts.append([(pos[k[:u]+{'x':'p','p':'x'}.get(k[u],k[u])+k[u+1:]],q if k[u]=='y' else 1) for k in keys])
    T=[[(pos[''.join(o[i] if m>>i&1 else '1' for i in range(n))],m) for m in range(1<<n)] for o in itertools.product(quest,repeat=n)]
    W=[[(-1)**bin(m&f).count('1') for m in range(1<<n)] for f in range(1<<n)]
    st=[]
    for o in itertools.product(starts,repeat=n):
        for f in range(1<<n):
            s=[0]*len(keys)
            for m in range(1<<n): s[pos[''.join(o[i] if m>>i&1 else '1' for i in range(n))]]=W[f][m]
            st.append(tuple(s))
    seen=set(st)
    for s in st:
        for A in acts:
            t=tuple(c*s[i] for i,c in A)
            if t in seen: continue
            for row in T:
                v=[t[i] for i,_ in row]
                if any(sum(a*b for a,b in zip(v,w))<0 for w in W): return False
            seen.add(t); st.append(t)
    return True
for n,pairs,name in ((2,[(0,1)],'two, one direction'),(2,[(0,1),(1,0)],'two alike'),(3,[(i,j) for i in range(3) for j in range(3) if i!=j],'three alike')):
    for starts,quest in (('xpy','xpy'),('xp','xpy'),('xp','xp')):
        L=[(q,)+c for q in(1,-1) for c in itertools.product((1,-1),repeat=4) if run(n,law(*c),q,pairs,starts,quest)]
        print(name,'| starts',starts,'questions',quest,'| laws',len(L),L if len(L)<=8 else '')
# (2) halves
fix='11 11 x1 x1 1x xx xx 1x 1p 1p p1 pp pp p1 xp xp'.split(); M={fix[i]:{fix[i+1]:F(1)} for i in range(0,16,2)}
M['1y']={'xy':F(-1)}; M['xy']={'1y':F(-1)}
for k,s in dict(y1='+px +py -y1 -yp',px='+y1 -yx -yp -yy',py='+y1 +yx -yp +yy',yx='-px +py +yx -yy',yp='-px -py -y1 -yp',yy='-px +py -yx +yy').items():
    M[k]={t[1:]:F(1 if t[0]=='+' else -1,2) for t in s.split()}
print('halves, y1 beside p2=+-1:',[M['y1'].get('y1',0)+b*M['y1'].get('yp',0) for b in(1,-1)],'; y2 beside x1=+-1:',[M['1y'].get('1y',0)+a*M['1y'].get('xy',0) for a in(1,-1)])
R=lambda st,c=M:{k:sum(g*st.get(j,0) for j,g in c[k].items()) for k in c}
w=R({'11':1,'p1':1,'1x':1,'px':1}); nz=lambda s:{k:str(v) for k,v in s.items() if v}
print('halves, w =',nz(w)); y1off={k:(0 if k[0]=='y' else v) for k,v in w.items()}; both={k:(0 if 'y' in k else v) for k,v in w.items()}
for nm,s in(('y1 erased',y1off),('both erased',both)):
    t=R(s); print('   ',nm,': x1x2,p1p2 definite, needed product',s['xx']*s['pp'],', h =',t['px'],', least chance',min(1+a*t['1x']+b*t['p1']+a*b*t['px'] for a in(1,-1) for b in(1,-1))/4)
# (3) C* C for halves: diagonal and boundedness of powers
ks=list(pi); C=sp.Matrix(16,16,lambda i,j:sp.Rational(str(M[ks[i]].get(ks[j],0)))); Cs=sp.Matrix(16,16,lambda i,j:C[i,j] if pi[ks[i]]==ks[j] else 0)
print('halves: parts on the pattern',{k:str(M[k].get(pi[k],0)) for k in pi if abs(M[k].get(pi[k],0))!=1},'(step 5 wants +-1)')
