"""CX: L4 and M6 rebuilt from the words of JT's report, pushing hidden differences forward; direct looks; the stock; the seven mixed counts."""
from fractions import Fraction as F
from itertools import product
def run(name,con,ask,dirs,n,acts):
    "every basic hidden difference (direction h on one body, sharp contents on the others), moved by every act, must give 0 in every product of answers"
    bad=c=0
    for a in acts:
        for s in range(n):
            for h in dirs:
                for o in product(con,repeat=n-1):
                    im=[(w,a(list(o[:s]+(x,)+o[s:]))) for x,w in h.items()]
                    for fs in product(ask,repeat=n):
                        t=0
                        for w,z in im:
                            for f,y in zip(fs,z): w*=f(y)
                            t+=w
                        c+=1; bad+=t!=0
    print(f"{name}: {c} counts of moved hidden differences, not zero: {bad}; single contents alike:",sum(all(f(x)==f(y) for f in ask) for x in con for y in con if x!=y))
pr=[(i,j) for i in range(3) for j in range(3) if i!=j]; sg=lambda b:-1 if b else 1
# L4: (q,p); contact: q of the read body and p of the reader go into both
B=list(product((0,1),repeat=2))
def con4(i,j): 
    def f(s): s[i]=s[j]=(s[i][0],s[j][1]); return s
    return f
def turn(i):
    def f(s): s[i]=s[i][::-1]; return s
    return f
def dec4(c,i,k):      # body c decides by its q whether i is read by k; it loses its p
    def f(s):
        if s[c][0]: con4(i,k)(s)
        s[c]=(s[c][0],0); return s
    return f
ask4=[lambda x:1,lambda x:sg(x[0]),lambda x:sg(x[1])]; h4=[{(0,0):1,(1,1):1,(0,1):-1,(1,0):-1}]
run("L4, 3 bodies, contacts, turns, decisions about a contact",B,ask4,h4,3,[con4(*p) for p in pr]+[turn(i) for i in range(3)]+[dec4(0,1,2),dec4(1,2,0),dec4(2,0,1)])
# M6
side=lambda t,m:(m-t+1)%6<=2
def con6(t,i,j):
    def f(s): y=side(t,s[i]); s[i],s[j]=(s[j]+(0 if y else 3))%6,(t+(0 if y else 3))%6; return s
    return f
ask6=[lambda x:1]+[lambda x,t=t:1 if side(t,x) else -1 for t in range(3)]; h6=[{0:1,1:-1,3:1,4:-1},{1:1,2:-1,4:1,5:-1}]
run("M6, 3 balls, contacts",range(6),ask6,h6,3,[con6(t,*p) for t in range(3) for p in pr])
def dec6(c,t,u): 
    def f(s): y=side(t,s[c]); s=con6(t if y else u,1,2)(s) ; s[c]=(t+(0 if y else 3))%6; return s
    return f
run("M6, decision by ball 0 which 1-2 contact is made",range(6),ask6,h6,3,[dec6(0,t,u) for t in range(3) for u in range(3)])
# a direct look that leaves the body as it is
look=lambda S:sum(w for (q,p),w in S.items() if q==p)
print("L4 with direct looks at a body still in use (q, turn, q): chance of equal answers for {q=p}, {q!=p}:",look({(0,0):F(1,2),(1,1):F(1,2)}),look({(0,1):F(1,2),(1,0):F(1,2)}))
mk=lambda t:{t%6:F(1,2),(t+1)%6:F(1,4),(t-1)%6:F(1,4)}
ev=lambda t:{m:(mk(t).get(m,0)+mk(t+3).get(m,0))/2 for m in range(6)}
tri=lambda S:[str(sum(w for m,w in S.items() if side(a,m)!=side(b,m))) for a,b in ((0,1),(1,2),(0,2))]
print("M6 with two direct looks at one ball (0 and 60, 60 and 120, 0 and 120), share of changes: after unused 0",tri(ev(0)),"after unused 60",tri(ev(1)))
# the stock: the one combination of looks, 1 + a s0 + b s1 + c s2, with the averages 1, 1/2, -1/2 of a ball supplied as "yes along 0"
s_=[[ask6[t+1](m) for m in range(6)] for t in range(3)]; M=[[F(sum(x*y for x,y in zip(u,v)),6) for v in s_]+[F(r)] for u,r in zip(s_,(1,F(1,2),F(-1,2)))]
for c in range(3):
    p=next(r for r in range(c,3) if M[r][c]); M[c],M[p]=M[p],M[c]; M[c]=[x/M[c][c] for x in M[c]]
    for r in range(3):
        if r!=c: M[r]=[x-M[r][c]*y for x,y in zip(M[r],M[c])]
print("the only combination of looks with the chances of the stock (1 = even share):",[str(1+sum(M[t][3]*s_[t][m] for t in range(3))) for m in range(6)])
# the mixed counts use two letters only
def avg(plan,x,z):
    "average 1 or 0 of a product of letters X on the bodies x, Z on the bodies z, body 0 sure in X, devices blank in Z. Pulled back; the rule is the same for reciprocal matter and quantum theory"
    x,z=set(x),set(z)
    for L,i,j in reversed(plan):
        zi,zj,xi=i in z,j in z,i in x
        if L=='B':
            if zj: z^={i}
            if xi: x^={j}
        else:
            if zj: x^={i}
            if zi: x^={j}
    return str(F(1+(x<={0} and z<={1,2}),2))
rb,rk,cp,ra=('B',0,1),('B',0,2),('B',1,2),('A',0,2)
print("JT's counts by one common rule:",[avg(*a) for a in (([rb,rb],{0},()),([rb,cp,rb],{0},()),([rb,cp,cp,rb],{0},()),([rb,rk,rb],(),{1}),([rb,rk,rb,rk],{0},()),([rb,ra,rb],(),{1}))])
