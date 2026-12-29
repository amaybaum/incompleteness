"""Exact signed-digit joint processor for three logical wires, standard library."""
from itertools import product
from fractions import Fraction as F
from collections import Counter

strings=list(product(range(4),repeat=3))  # 0,I; 1,X; 2,Y; 3,Z
pos={k:n for n,k in enumerate(strings)}
DIRECTIONS=list(product((-1,1),repeat=3))


def need(p):
    if not p:
        raise AssertionError("packet check failed")


def turn(d,j,mode):
    out=d.copy()
    for key in strings:
        if key[j]:
            continue
        ix=[pos[key[:j]+(i,)+key[j+1:]] for i in (1,2,3)]
        x,y,z=[d[t] for t in ix]
        if mode=='mirror':
            out[pos[key]]*=5
            new=(3*x+4*z,5*y,4*x-3*z)
        elif mode=='A':
            new=(y,-x,z)
        else:
            need(mode=='inv')
            new=(-y,x,z)
        for t,u in zip(ix,new):
            out[t]=u
    return out


def flip(d,i,j):
    # Images of control,target Paulis in order I,X,Y,Z under a controlled flip.
    images=(('II','IX','ZY','ZZ'),('XX','XI','YZ','-YY'),
            ('YX','YI','-XZ','XY'),('ZI','ZX','IY','IZ'))
    out=[None]*64
    for idx,k in enumerate(strings):
        label=images[k[i]][k[j]]
        dest=list(k)
        dest[i],dest[j]=['IXYZ'.index(c) for c in label[-2:]]
        out[pos[tuple(dest)]]=(-1 if label.startswith('-') else 1)*d[idx]
    need(None not in out)
    return out


def process(gates):
    width=2*sum(g[0]=='B' for g in gates)+1
    digits=[[int(all(i in (0,3) for i in k)) for k in strings]]+[[0]*64 for _ in range(width-1)]
    for g in gates:
        if g[0]=='C':
            digits=[flip(v,*g[1:]) for v in digits]
        elif g[0]=='A':
            digits=[turn(v,g[1],'A') for v in digits]
        else:
            need(g[0]=='B')
            for mode in ('mirror','inv','mirror'):
                if mode=='inv':
                    digits=[turn(v,g[1],mode) for v in digits]
                    continue
                carry=[0]*64
                for k,digit in enumerate(digits):
                    raw=[x+y for x,y in zip(turn(digit,g[1],mode),carry)]
                    carry=[(x+2)//5 for x in raw]
                    need(max(map(abs,carry))<=4)
                    digits[k]=[x-5*y for x,y in zip(raw,carry)]
                need(not any(carry))
    return digits


def value(ds,key):
    return F(sum(5**k*v[pos[key]] for k,v in enumerate(ds)),5**(len(ds)-1))


def scores(ds,axes):
    rows=[]
    for d in ds:
        cumulative=0
        row=[]
        for signs in DIRECTIONS:
            for bits in product((0,1),repeat=3):
                sign=1
                for k,b in enumerate(bits):
                    if b:
                        sign*=signs[k]
                cumulative+=sign*d[pos[tuple(a*b for a,b in zip(axes,bits))]]
            row.append(cumulative)
        rows.append(row)
    return rows


def counts(ds,axes):
    counts={(-1,)*8:1}
    for k,row in enumerate(scores(ds,axes)):
        out=Counter()
        for state,count in counts.items():
            for u in range(8 if k==len(ds)-1 else 5):
                new=tuple((c+s-u)//5 for c,s in zip(state,row))
                need(max(map(abs,new))<=34)
                out[new]+=count
        counts=out
    result=Counter()
    for state,multiplicity in counts.items():
        flags=[c>=0 for c in state]
        need(flags==sorted(flags) and flags[-1])
        result[DIRECTIONS[flags.index(True)]]+=multiplicity
    return result


def run():
    a,b=('A',0),('B',0)
    u,v,w=('C',0,1),('C',1,2),('C',0,2)
    stage=[process([b]+list(prefix)) for prefix in ((),(u,),(u,v),(u,v,u),(u,v,u,w))]
    need(stage[0]==stage[-1])
    need(value(stage[3],(0,3,0))==value(stage[3],(3,0,3))==1)
    need([value(s,(2,0,0)) for s in stage]==[F(4,5),0,0,0,F(4,5)])
    need(counts(process([b,u,v,w]),(2,1,3))[-1,1,-1]==0)
    print("Pointer reuse and return: 64 coordinates restored. Untwisted triangle event: 0.")
    r,t=1,0
    for n in range(9):
        ds=process([a,a,b,b]*n+[u,w])
        # Processor budgets 2 B gates per H. Normalize the expected counts.
        hist=counts(ds,(1,1,1))
        for i,j,k in DIRECTIONS:
            need(hist[i,j,k]==(r-i*j*k*t)**2 * 25**n)
        r,t=3*r-4*t,4*r+3*t
    print("Three X readings after two records: all 72 joint probabilities through N = 8.")
    tested=0
    for i,j in product(range(3),repeat=2):
        if i==j:
            continue
        g=('C',i,j)
        before=process([('B',i),('A',j),('B',3-i-j)])
        after=process([('B',i),('A',j),('B',3-i-j),g,g])
        need(before==after)
        for k in range(64):
            e=[int(t==k) for t in range(64)]
            need(flip(flip(e,i,j),i,j)==e)
            tested+=1
    print("Controlled flip involutions on basis vectors:",tested)


if __name__=='__main__':
    run()
