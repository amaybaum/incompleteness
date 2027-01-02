"""The ledger law with a walking pointer.  Each carrier keeps one letter per ledger entry (its own column) and the place keeps one answer digit per entry.
The pointer carries one dial (0..3) per entry and walks past the carriers; at a carrier two unlike letters move the dial by one quarter, sense X->Z->Y->X = -1.
ODD world: one quarter.  EVEN world: nothing.  No joint question is named in the law."""
import itertools, random
TH={(1,2):3,(2,1):3,(1,3):2,(3,1):2,(2,3):1,(3,2):1}
mul=lambda a,b: b if a==0 else a if b==0 else 0 if a==b else TH[a,b]
SENSE={(1,2):-1,(2,3):-1,(3,1):-1,(2,1):1,(3,2):1,(1,3):1}
def walk(p,q,unit=1):
    """one walk along the carriers: letters of the combined entry, dial, and number of unlike places"""
    dial=0; un=0; out=[]
    for a,b in zip(p,q):
        if a and b and a!=b: dial=(dial+unit*SENSE[a,b])%4; un+=1
        out.append(mul(a,b))
    return tuple(out),dial,un
class Ledger:
    def __init__(s,n,unit=1): s.n=n; s.unit=unit; s.E=[]            # entries (word, digit)
    def copy(s): t=Ledger(s.n,s.unit); t.E=list(s.E); return t
    def join(s,e,f):
        w,d,un=walk(e[0],f[0],s.unit); assert un%2==0 and d%2==0; return (w,e[1]^f[1]^(d//2))
    def follows(s,p):
        """digit of p if it follows from the ledger, else None (elimination by joining entries)"""
        cur=(p,0); rows=list(s.E); red=[]
        for j in range(s.n):
            for L in (1,2):                          # letter pattern bits: X-part (1,3), Z-part (2,3)
                bit=lambda w:(w[j] in ((1,3) if L==1 else (2,3)))
                i=next((i for i,r in enumerate(rows) if bit(r[0])),None)
                if i is None: continue
                r=rows.pop(i); rows=[s.join(x,r) if bit(x[0]) else x for x in rows]
                if bit(cur[0]):
                    if walk(cur[0],r[0])[2]%2: return None
                    cur=s.join(cur,r)
        return cur[1] if not any(cur[0]) else None
    def ask(s,p,h):
        """h = the unknown push digit.  Returns (answer, was it open)"""
        if not any(p): return 0,False
        bad=[e for e in s.E if walk(e[0],p)[2]%2]
        if bad:
            keep=[e for e in s.E if not walk(e[0],p)[2]%2]+[s.join(e,bad[0]) for e in bad[1:]]
            s.E=[e for e in keep if any(e[0])]; s.E.append((p,h)); return h,True
        a=s.follows(p)
        if a is not None: return a,False
        s.E.append((p,h)); return h,True
    def turn(s,p,sense=1):
        """half-step about the word p: every entry that excludes p is combined with p; the act itself adds ONE quarter to the dial"""
        new=[]
        for e in s.E:
            w,d,un=walk(e[0],p,s.unit)
            if un%2==0: new.append(e); continue
            d=(d+sense)%4
            if d%2: raise ValueError("dial stops between two answers")
            new.append((w,e[1]^(d//2)))
        s.E=new
# exact state vectors with whole complex numbers
import numpy as np
M={0:((1,0),(0,1)),1:((0,1),(1,0)),2:((1,0),(0,-1)),3:((0,-1j),(1j,0))}
def op(p):
    m=np.ones((1,1),complex)
    for a in p: m=np.kron(m,np.array(M[a],complex))
    return m
def compare(n,progs,length,rng,unit=1,turns=True):
    """random programs: ledger against state vector; returns number of questions compared and mismatches"""
    N=bad=sure=0
    for _ in range(progs):
        # start: pure state with letter Z certain, answers 0
        L=Ledger(n,unit); psi=np.zeros(2**n,complex); psi[0]=1
        for j in range(n): L.ask(tuple(2 if i==j else 0 for i in range(n)),0)
        for _ in range(length):
            p=tuple(rng.randrange(4) for _ in range(n))
            if not any(p): continue
            P=op(p)
            if turns and rng.random()<.5:
                se=rng.choice((1,-1)); L.turn(p,se); psi=psi+1j*se*QS*(P@psi)
            else:
                h=rng.randrange(2); a,o=L.ask(p,h); N+=1
                v=[psi+(-1)**b*(P@psi) for b in (0,1)]; w=[round(float((x.conj()@x).real)) for x in v]
                if o:
                    if w[0]!=w[1]: bad+=1; break
                else:
                    sure+=1
                    if w[1-a]!=0: bad+=1; break
                psi=v[a]
            # keep the numbers whole and small
            g=max(1,int(np.gcd.reduce(np.concatenate([np.abs(np.round(psi.real)).astype(np.int64),np.abs(np.round(psi.imag)).astype(np.int64)]))))
            psi=np.round(psi)/g
    return N,sure,bad
QS=1
