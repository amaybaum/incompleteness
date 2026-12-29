import re,numpy as np,itertools as I
s=open('t.py').read(); k=s.index('# 3.'); m=s.index('def plans'); exec("import numpy as np\n"+s[k:m])
def eq(r,y): return pair({'xx':r,'xp':r,'px':r,'pp':-r},y)
h=2**-.5; XX,ZZ,XZ,ZX=kr(X,X),kr(Z,Z),kr(X,Z),kr(Z,X)
ctx=[(kr(Z,One),kr(One,Z)),(kr(Z,One),kr(One,X)),(kr(X,One),kr(One,Z)),(kr(X,One),kr(One,X)),(ZZ,XX),(ZX,XZ)]
proj=[(np.eye(4)+u*a) @ (np.eye(4)+v*b)/4 for a,b in ctx for u in(1,-1) for v in(1,-1)]
def sides(M1,M2): # A holds A1,A2; B holds B1,B2: all 36 pairs of contexts
    R=np.kron(M1,M2).reshape([2]*8).transpose(0,2,1,3,4,6,5,7).reshape(4,4,4,4)
    return min(np.einsum('abcd,ca,db->',R,p,q) for p in proj for q in proj)
best=lambda s1:pair(s1,1)
c=np.kron(np.eye(8),np.array([[1,0],[0,1]]))
def everything(M1,M2,n=4000,seed=1): # one owner of all four cells: random contact circuits (sample)
    rng=np.random.default_rng(seed); R=np.kron(M1,M2); lo=1; H=(X+Z)/2**.5
    G=[kr(*[H if i==j else One for i in range(4)]) for j in range(4)]
    P0,P1=np.diag([1,0]),np.diag([0,1])
    for a,b in I.permutations(range(4),2):
        G+=[kr(*[P0 if i==a else One for i in range(4)])+kr(*[P1 if i==a else X if i==b else One for i in range(4)])]*2
    for t in range(n):
        g=G[rng.integers(len(G))]; R=g @ R@g.T; lo=min(lo,R.diagonal().min())
    return lo
q=eq(h,1); four=eq(1,1); two=pair({'xx':1,'pp':-1},1); two2=pair({'xx':1,'pp':-1,},1)
cl=(pair({'xx':1,'pp':-1},1)+pair({'xp':1,'px':1},1))/2
for n,a,b in(('quantum,quantum',q,q),('4,4',four,four),('4,S=2 perfect pair',four,two),('4,S=2 all four .5,y=1',four,cl),('4,quantum',four,q),('4,unlinked blank',four,eq(0,0)),('4,unlinked sharp x',four,kr((One+Z)/2,(One+Z)/2))):
    print(n,'| sides apart, all contexts, min %.4f'%sides(a,b),'| one owner, sample, min %.4f'%everything(a,b))
co=(np.kron(four,cl)+np.kron(cl,four))/2
R=co.reshape([2]*8).transpose(0,2,1,3,4,6,5,7).reshape(4,4,4,4)
print('correlated source, each S=3: min %.4f'%min(np.einsum('abcd,ca,db->',R,p,q_) for p in proj for q_ in proj))
