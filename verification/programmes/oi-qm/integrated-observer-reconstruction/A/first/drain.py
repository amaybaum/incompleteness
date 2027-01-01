"""Reproducible signed-plane station calculations. All indices t measured relative to request."""
from itertools import product
from scatter import pulse

D=tuple(product(range(2),repeat=3))
P=48
A=(-3,3)
def drive(word,t):
    """Each tuple of (w,amplitude) addresses a complete signed diagonal stripe."""
    x,y,j=word
    s=1-2*j
    if t==-2:return list(zip(A,(-x,-y)))
    if t in (0,4):return [(a+2*s,1 if t==0 else -1) for a in A]
    if t in (3,5):return [(a-s,1) for a in A]
    if t in (9,11):return [(-2,-1),(0,1),(2,-1)]
    return []

def expected(word,w,t):
    x,y,j=word
    s=1-2*j
    return -sum(d*pulse(s*(w-a),t,6) for a,d in zip(A,[x,y]))

def chosen(d):return d[d[2]]
def label(d):return ''.join(map(str,d))

def trial(seq,omit=(),strict=True,trace=False):
    """Compute all nonzero axial sites on Z, with exact signed differences and no boundary."""
    old={}
    cur={}
    answers=[]
    for t in range(-2,(len(seq)-1)*P+47):
        i,k=divmod(t+2,P)
        k-=2
        if k==-2 and strict:
            assert all(abs(w)>7 for w in old) and all(abs(w)>7 for w in cur)
        if k not in omit and i<len(seq):
            for w,v in drive(seq[i],k):
                cur[w]=cur.get(w,0)+v
        cur={w:v for w,v in cur.items() if v}
        if any(abs(v)>3 for v in cur.values()):
            if strict:raise AssertionError(('amplitude',seq,t,cur))
            return None
        if strict:assert all((w+t)%2==1 for w in cur)
        if trace and (t<=14 or t in [44,45,46]):print(t,sorted(cur.items()))
        if k==9:
            raw=cur.get(0,0)+3
            answers.append(raw)
            if strict:assert raw==4-2*chosen(seq[i]),(seq,raw)
        if strict and k in (12,13,44,45):
            wanted={}
            for j,d in enumerate(seq[:i+1]):
                age=t-j*P
                s=1-2*d[2]
                for a,bit in zip(A,d):
                    if bit:
                        for n in range(4):
                            if (age-4+2*n)%3==0:
                                w=a+s*((age-4+2*n)//3)
                                assert w not in wanted
                                wanted[w]=expected(d,w,age)
            assert cur==wanted,(seq,t,cur,wanted)
        sites=set(old)|{w+e for w in cur for e in [1,-1]}
        nxt={w:(cur.get(w+1,0)+cur.get(w-1,0)+1)//3-old.get(w,0) for w in sites}
        old,cur=cur,{w:v for w,v in nxt.items() if v}
    return answers

if __name__=='__main__':
    print('axial example both bits 1 request x')
    trial([(1,1,0)],trace=True)
    for k in [1,2,3]:
        totals=[0,0]
        for seq in product(D,repeat=k):
            answers=trial(seq)
            totals[seq[-1][2]]+=answers[-1]==4-2*chosen(seq[-1])
        print('exhaustive stages',k,'hits on last',totals,'per request out of',8**k//2)
