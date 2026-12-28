# One uniform one-to-one law on a line. Every bit is an integer mask over GF(2): bit 0 = constant 1, higher bits = independent fair coins.
# Pulse: [q,p,g,word]; moves right one site per tick. Rest site: [q,p,tag]. At a meeting the pulse's letter word[tag] acts.
import random
from itertools import product
TAG={'X':0,'K':1,'M':2,'S':3,'O':4}          # sites 1..5 ; tag None elsewhere: nothing happens
def act(l,c,z):
    q,p,g,w=c; Q,P,t=z
    if l=='w': q,p,Q,P=Q,P,q,p               # swap
    elif l=='a': Q^=q; p^=P                  # pulse -> rest
    elif l=='b' or l=='u' and g==1: q^=Q; P^=p   # rest -> pulse ; u = b only if g=1
    elif l=='P': q^=P; Q^=p                  # question P of the rest cell
    elif l=='c': g^=Q                        # consult (no back-action)
    if l=='u': assert g in(0,1)
    return [q,p,g,w],[Q,P,t]
class World:
    def __init__(s): s.n=0; s.pul={}; s.rest={}; s.t=0
    def coin(s): s.n+=1; return 1<<s.n
    def tick(s):
        for x in list(s.pul):
            if x in s.rest:
                c=s.pul[x]; z=s.rest[x]; s.pul[x],s.rest[x]=act(c[3][z[2]],c,z)
        s.pul={x+1:c for x,c in s.pul.items()}; s.t+=1
    def back(s):
        s.pul={x-1:c for x,c in s.pul.items()}; s.t-=1
        for x in list(s.pul):
            if x in s.rest:
                c=s.pul[x]; z=s.rest[x]; s.pul[x],s.rest[x]=act(c[3][z[2]],c,z)  # every letter is its own inverse
W=lambda **k:''.join(k.get(n,'-') for n in 'XKMSO')
def supply(w,h,j):
    f=w.coin
    return {'load S':[f(),h,0,W(S='w')],'R in':[f(),0,0,W(X='w')],"R'":[0,f(),0,W(X='b',S='b')],'data j':[j,f(),0,W(K='a')],
      'reader':[0,f(),0,W(K='b',M='a')],'R out, decide':[f(),f(),0,W(X='w',M='c',S='u')],'output':[0,f(),0,W(S='P',O='w')],
      'fresh K':[0,f(),0,W(K='w')],'fresh M':[0,f(),0,W(M='w')]}
def build(data,edit=None):
    w=World(); w.rest={1:[w.coin(),w.coin(),0],2:[0,w.coin(),1],3:[0,w.coin(),2],4:[w.coin(),w.coin(),3],5:[w.coin(),w.coin(),4]}
    x=0; w.log=[]
    for h,j in data:
        P=list(supply(w,h,j).items())
        if edit: P=edit(w,P)
        for n,c in P: w.pul[x]=c; x-=1
    w.period=len(P); return w
def outputs(data,edit=None):
    w=build(data,edit); out=[]
    for r in range(len(data)):
        while w.t<(r+1)*w.period+5: w.tick()
        out.append(w.rest[5][0])
    return out,w
def good(data,edit=None):
    out,w=outputs(data,edit)
    # j=1: output is exactly h; j=0: output contains an unknown coin, and the coins of different runs are different
    ok=all((o==h) if j else o>1 for o,(h,j) in zip(out,data))
    un=[o&~1 for o,(h,j) in zip(out,data) if not j]
    return ok and len(set(un))==len(un)
if __name__=='__main__':
    D=list(product((0,1),repeat=2))
    for n in(1,2,3): print(n,'runs, data sequences right:',sum(good(d) for d in product(D,repeat=n)),'of',4**n)
    print('12 runs, 50 random sequences:',all(good([random.choice(D) for _ in range(12)]) for _ in range(50)))
    out,w=outputs([(1,1)]); print('after one run, rest sites (q,p):',[tuple(bin(v) for v in z[:2]) for z in w.rest.values()])
    w=build([(1,0),(0,1),(1,1)]); import copy; s=copy.deepcopy((w.pul,w.rest)); 
    for _ in range(45): w.tick()
    for _ in range(45): w.back()
    print('runs backwards to the start:',(w.pul,w.rest)==s)
    names=list(supply(World(),0,0))
    alld=list(product(D,repeat=2))
    for k in names:   # empty pulse instead of supply
        def ed(w,P,k=k): return [(n,[c[0],c[1],0,'-----'] if n==k else c) for n,c in P]
        print('without',k,':',sum(good(d,ed) for d in alld),'of 16')
    def nolink(w,P): return [(n,[c[0],c[1],0,W(S='b')] if n=="R'" else c) for n,c in P]
    def noconsult(w,P): return [(n,[c[0],c[1],0,W(X='w',S='u')] if n[:5]=='R out' else c) for n,c in P]
    def always(w,P): return [(n,[c[0],c[1],0,W(X='w',S='b')] if n[:5]=='R out' else c) for n,c in P]
    def selfrec(w,P): # the decision-maker's reader looks at the record R' itself (kicked reading of S as well)
        Q=[]
        for n,c in P:
            Q.append((n,c))
            if n=="R'": Q.append(('look',[0,w.coin(),0,W(S='b')]))
        return Q
    for n,e in(('unlinked pair',nolink),('no consulting',noconsult),('undo always',always),('somebody records q_S',selfrec)): print(n,sum(good(d,e) for d in alld),'of 16')
    def flip(w,P):
        w.rest[3][0]^=1; return P
    out,_=outputs([(0,0)],flip); out1,_=outputs([(1,0)],flip); o2,_=outputs([(1,1)],flip); print('reader memory flipped at start: j=0 outputs',out,out1,' j=1 output unknown:',o2[0]>1)
