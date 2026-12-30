# Layer world: hidden state = (label, number). Label = table of chances for all simple questions (a matrix W); each layer has N points.
import numpy as np
from tester import *
class Layer:
    def __init__(s,n,W,N): s.n,s.W0,s.N=n,W,N; s.L={}; s.k0=s.lab(W); s.M={}
    def lab(s,W):
        k=(np.round(W*64).astype(np.complex64)+0).tobytes()
        if k not in s.L:
            d=np.diag(W).real*s.N; c=np.round(d).astype(int)
            assert abs(d-c).max()<1e-6 and c.min()>=0 and c.sum()==s.N,('layer impossible',d)
            s.L[k]=(W,[digs(s.n,i) for i in range(1<<s.n) for _ in range(c[i])])
        return k
    def start(s): return [(s.k0,i) for i in range(s.N)]
    def shown(s,h): return s.L[h[0]][1][h[1]]
    def act(s,h,o):
        if o[0]=='d': return s.act(h,o[2]) if s.shown(h)[o[1]] else h
        k,i=h
        if (k,o) not in s.M:
            u=U(s.n,o); q=s.lab(u @ s.L[k][0] @ u.conj().T); A,B=s.L[k][1],s.L[q][1]
            if o[0]=='t': f=g=lambda x:x[:o[1]]+x[o[1]+1:]
            elif o[0]=='c': f=lambda x:tuple(x[c]^(x[o[1]] if c==o[2] else 0) for c in range(s.n)); g=lambda x:x
            else: f=g=lambda x:x
            pool={}
            for j,b in enumerate(B): pool.setdefault(g(b),[]).append(j)
            m=[pool[f(a)].pop(0) for a in A]; assert sorted(m)==list(range(s.N)); s.M[k,o]=(q,m)
        q,m=s.M[k,o]; return (q,m[i])
P1=dict(I=np.eye(2),X=np.array([[0,1],[1,0]]),Z=np.diag([1,-1]),Y=np.array([[0,-1j],[1j,0]]))
def op(n,d):
    M=np.eye(1)
    for c in range(n): M=np.kron(M,P1[d.get(c,'I')])
    return M
def link(n,a,b,kind):
    T={'q':{'XX':1,'ZZ':1,'YY':-1},'s4':{'XX':1,'XZ':1,'ZX':1,'ZZ':-1},'s4y':{'XX':1,'XZ':1,'ZX':1,'ZZ':-1,'YY':1}}[kind]
    return op(n,{})+sum(v*op(n,{a:k[0],b:k[1]}) for k,v in T.items())
def blank(n,a): return op(n,{})+op(n,{a:'Z'})
def start(n,parts):
    W=np.eye(1<<n)
    for p in parts: W=W @ p
    return W/np.trace(W).real
class Ordinary:   # definite digits x,p in every cell; pairs (a,b) share both digits
    def __init__(s,n,pairs): s.n,s.pairs=n,pairs
    def start(s):
        import itertools
        lone=[c for c in range(s.n) if all(c not in q for q in s.pairs)]; R=[]
        for b in itertools.product((0,1),repeat=2*len(s.pairs)+len(lone)):
            x=[0]*s.n;p=[0]*s.n
            for i,(a,c) in enumerate(s.pairs): x[a]=x[c]=b[2*i]; p[a]=p[c]=b[2*i+1]
            for i,c in enumerate(lone): p[c]=b[2*len(s.pairs)+i]
            R.append((tuple(x),tuple(p)))
        return R
    def shown(s,h): return h[0]
    def act(s,h,o):
        x,p=map(list,h)
        if o[0]=='d': return s.act(h,o[2]) if x[o[1]] else h
        if o[0]=='t': x[o[1]],p[o[1]]=p[o[1]],x[o[1]]
        elif o[0]=='f': p[o[1]]^=x[o[1]]
        else: x[o[2]]^=x[o[1]]; p[o[1]]^=p[o[2]]
        return tuple(x),tuple(p)
class Bad(Layer):  # control: digit of the turned cell matched without regard to the other cells
    def act(s,h,o):
        k,i=h
        if o[0]=='d': return Layer.act(s,h,o)
        q,_=Layer.act(s,h,o); return (q,(i*3+1)%s.N if o[0]=='t' else _)
