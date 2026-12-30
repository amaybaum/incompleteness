# clean notes and strong cells. cells: 0 far half, 1 own half, 2 note
from layer import *
T=lambda a:('t',a); C_=lambda a,b:('c',a,b)
def cell(n,a,x,p,y=0): return op(n,{})+x*op(n,{a:'Z'})+p*op(n,{a:'X'})+y*op(n,{a:'Y'})
def av(W,d): return np.trace(W @ op(3,d)).real
def go(W,pl):
    for o in pl: u=U(3,o); W=u @ W @ u.conj().T
    return W
def lk(r):   # link of strength S = 4r
    T4={'XX':r,'XZ':r,'ZX':r,'ZZ':-r}; return op(3,{})+sum(v*op(3,{0:k[0],1:k[1]}) for k,v in T4.items())
for r in(1,.5):
    W=lk(r) @ cell(3,2,1,1)/8; V=go(W,[C_(1,2)])
    keep=max(abs(av(V,{0:a,1:b})-av(W,{0:a,1:b})) for a in 'IXYZ' for b in 'IXYZ')
    E=[av(V,{0:a,2:'Z'}) for a in 'XZ'],[av(V,{0:a,1:'X'}) for a in 'XZ']
    m=min(np.diag(go(V,([T(0)] if f else [])+[T(1)])).real.min() for f in(0,1))
    print('link S =',4*r,'copied onto a strong note: far+own answers changed by',round(keep,9),'; note agrees with far',np.round(E[0],3),'own second digit',np.round(E[1],3),'; least chance of (far, second digit, note)',round(m,4))
W=lk(1) @ cell(3,2,1,0)/8; V=go(W,[C_(1,2)]); print('CONTROL blank note: far+own answers changed by',max(abs(av(V,{0:a,1:b})-av(W,{0:a,1:b})) for a in 'IXYZ' for b in 'IXYZ'))
# copying by a decision (flip the note if the digit is 1) instead of a contact, then turn the copied cell
fl=[('d',1,o) for o in(T(2),('f',2),('f',2),T(2))]
for nm,k in(('S=4 link','s4y'),('quantum pair','q')):
    for how,cp in(('decision',fl),('CONTROL contact',[C_(1,2)])):
        w=Layer(3,start(3,[link(3,0,1,k),blank(3,2)]),8)
        R=[marg(run(w,far+cp+[T(1)]),(1,2)) for far in([],[T(0)])]; print(nm,'copy by',how,': signal',tv(*R),dict(R[0]),dict(R[1]))
