# exact: integers / rank modulo a prime (rank mod p <= true rank, so "solution space 0" and upper bounds are rigorous)
from itertools import combinations, product
P=2147483629
def nullity(rows,n):
    piv={}
    for r in rows:
        r={k:v%P for k,v in r.items() if v%P}
        while r:
            k=min(r)
            if k in piv:
                c=r[k]
                for a,b in piv[k].items():
                    x=(r.get(a,0)-c*b)%P
                    if x: r[a]=x
                    else: r.pop(a,None)
            else:
                i=pow(r[k],-1,P); piv[k]={a:b*i%P for a,b in r.items()}; break
    return n-len(piv)
# 1 linear conserved assignment so(d)->V ; 1b equivariant maps so(d)->V
def E(d,i,j):
    M=[[0]*d for _ in range(d)]; M[i][j]=1; M[j][i]=-1; return M
print("1. dim{phi:so(d)->V linear, A phi(A)=0} ; dim Hom_SO(d)(L2,V)")
for d in range(2,8):
    B=list(combinations(range(d),2)); idx={b:n for n,b in enumerate(B)}
    var=lambda b,k: idx[b]*d+k
    rows=[]
    for a in B:
        for b in B:
            A,C=E(d,*a),E(d,*b)
            for r in range(d):
                q={}
                for k in range(d):
                    if A[r][k]: q[var(b,k)]=q.get(var(b,k),0)+A[r][k]
                    if C[r][k]: q[var(a,k)]=q.get(var(a,k),0)+C[r][k]
                rows.append(q)
    n1=nullity(rows,len(B)*d)
    rows=[]
    for a in B:
        for b in B:
            A,C=E(d,*a),E(d,*b)
            for r in range(d):
                q={}
                for k in range(d):
                    if A[r][k]: q[var(b,k)]=q.get(var(b,k),0)+A[r][k]
                for (i,j) in B:
                    c=sum(A[i][m]*C[m][j]-C[i][m]*A[m][j] for m in range(d))
                    if c: q[var((i,j),r)]=q.get(var((i,j),r),0)-c
                rows.append(q)
    print("  d=%d: %d ; %d"%(d,n1,nullity(rows,len(B)*d)))
# Pauli strings
mul={}
for a in 'IXYZ':
    mul['I',a]=(0,a); mul[a,'I']=(0,a); mul[a,a]=(0,'I')
for a,b,c in ('XYZ','YZX','ZXY'): mul[a,b]=(1,c); mul[b,a]=(3,c)
def com(p,q):   # -i[p,q]/2 = sign*string or None
    ph=0;s=''
    for a,b in zip(p,q):
        x,c=mul[a,b]; ph+=x; s+=c
    ph%=4
    return None if ph%2==0 else ((1 if ph==1 else -1),s)
def solve(g,T):  # phi:g->span T linear with [H,phi(H)]=0, polarised
    vi={(h,t):n for n,(h,t) in enumerate(product(g,T))}
    rows=[]
    for i,h in enumerate(g):
        for k in g[i:]:
            eq={}
            for (x,y) in ((h,k),(k,h)):
                for t in T:
                    c=com(x,t)
                    if c: eq.setdefault(c[1],{}); eq[c[1]][vi[y,t]]=eq[c[1]].get(vi[y,t],0)+c[0]
            rows+=eq.values()
    return nullity(rows,len(vi))
S='XYZ'
loc=[a+'I' for a in S]+['I'+a for a in S]; cor=[a+b for a in S for b in S]
print("2. pairs: dimension of the space of linear conserved assignments")
print("  complex pair, g=su(4) -> joint local readings:",solve(loc+cor,loc+cor))
g=['YI','IY','YX','YZ','XY','ZY']; M=['XI','ZI','IX','IZ','XX','XZ','ZX','ZZ']
print("  real pair, g=so(4) -> joint local:",solve(g,M),"; with the relation number YY:",solve(g,M+['YY']))
gl=[l+'I' for l in loc]+[c+'Z' for c in cor]     # third letter = sign bit z
Ml=[t+'I' for t in loc+cor]
print("  hidden-sign world (local, z*sigma sigma) -> joint local:",solve(gl,Ml),"; with further numbers:",solve(gl,Ml+[t+'Z' for t in loc+cor]))
g2=[t+z for t in loc+cor for z in 'IZ']
print("  both contacts, -> joint local:",solve(g2,Ml))
lo=[t for t in loc]
print("  no contact, g=turns only -> joint local:",solve(lo,loc+cor),"(2: each cell its own scale)")
# 3 first order action / reaction on products
def first(H,sideVis,m=1):
    """visible letters per cell sideVis; z-letter averages to m. returns (action on 1 depends on 2?, action on 2 depends on 1?)"""
    al=set();rh=set()
    for h in H:
        for v in sideVis:
            for t,st in (((v+'I'),al),(('I'+v),rh)):
                t=t+'I'*(len(h)-2); c=com(h,t)
                if not c: continue
                s=c[1]
                if any(x not in sideVis+'I' for x in s[:2]): continue
                if len(s)>2 and s[2]=='Z' and m==0: continue
                other=s[1] if st is al else s[0]
                if other!='I': st.add((t,s))
    return len(al),len(rh)
print("3. first order: (A driven by B, B driven by A)")
print("  complex X x X:",first(['XX'],'XYZ')," real Y x X:",first(['YX'],'XZ')," hidden sign X x X z, unbiased:",first(['XXZ'],'XYZ',0),"biased:",first(['XXZ'],'XYZ',1))
# d=5 gamma cells on two qubits: anticommuting set
G=['XI','YI','ZX','ZY','ZZ']
def pm(p,q):
    s='';ph=0
    for a,b in zip(p,q):
        x,c=mul[a,b]; ph+=x; s+=c
    return ph%4,s
bi=pm(G[0],G[1])[1]; H=bi+G[2]
vis=set(G)|{'II'}
act=[(x,com(H,x+'II')[1]) for x in G if com(H,x+'II') and com(H,x+'II')[1][:2] in vis and com(H,x+'II')[1][2:] in vis]
rea=[(x,com(H,'II'+x)[1]) for x in G if com(H,'II'+x) and com(H,'II'+x)[1][:2] in vis and com(H,'II'+x)[1][2:] in vis]
print("  d=5 gamma cells, contact g1g2 x g3: action terms",len(act),"visible reaction terms",len(rea))
# 4 three cells: closure of pair contacts
s3={a+b+c for a in 'IXYZ' for b in 'IXYZ' for c in 'IXYZ'}-{'III'}
cur={a+b+'I' for a in 'IXYZ' for b in 'IXYZ'}|{'I'+a+b for a in 'IXYZ' for b in 'IXYZ'}; cur-={'III'}
while True:
    new={c[1] for p in cur for q in cur for c in [com(p,q)] if c}-cur
    if not new: break
    cur|=new
print("4. three cells, laws of 12 and 23 generate",len(cur),"of",len(s3),"directions")
# 5 d=5 gamma cells: directions generated by single turns and the contact g1g2 x g3
bis={pm(p,q)[1] for p in G for q in G if p!=q}
cur={b+'II' for b in bis}|{'II'+b for b in bis}|{H}
new=set(cur)
while new:
    n={c[1] for p in new for q in cur for c in [com(p,q)] if c}-cur
    cur|=n; new=n
print("5. d=5 gamma pair: generated directions",len(cur),"of 255; joint local readings 35, contained in them:",all((a+b) in cur for a in vis for b in vis if a+b!='IIII'))
MM=[a+b for a in sorted(vis) for b in sorted(vis) if a+b!='IIII']
print("   one cell: linear conserved turns -> its 5 readings:",solve(sorted(bis),G)," -> all 15 numbers of C^4:",solve(sorted(bis),G+sorted(bis)))
two=lambda x:(x in bis)
types={'20':0,'02':0,'21':0,'12':0,'other':0}
for h in cur:
    a,b=h[:2],h[2:]
    k='20' if a in bis and b=='II' else '02' if b in bis and a=='II' else '21' if a in bis and b in G else '12' if a in G and b in bis else 'other'
    types[k]+=1
print("   types of the 120 directions:",types)
r=set(MM); n=set(MM)
while n:
    m={c[1] for p in cur for q in n for c in [com(p,q)] if c}-r; r|=m; n=m
print("   readings reached from the 35 joint local ones:",len(r),"; common with directions:",len(r&cur))
