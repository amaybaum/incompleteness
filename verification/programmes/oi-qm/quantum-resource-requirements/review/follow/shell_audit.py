"""Exact small checks of fixed-width shell coding with a first-entry fallback.
A sign is encoded by 0 for positive, 1 for negative. By XOR equivariance it
suffices to enumerate public lists at X=0. This covers the noisy relative word.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import comb
from time import process_time, monotonic
from collections import Counter

start, cpu=monotonic(),process_time()


def tv(p,q):
    assert sum(p)==1 and sum(q)==1
    return sum(abs(x-y) for x,y in zip(p,q))/2


def trial(d,bits):
    length=1<<bits
    nwords=1<<d
    words=range(nwords)
    shells=range(d+1)
    k_of=[d-u.bit_count() for u in words]
    use=[[0]*nwords for k in shells]
    first=[[0]*length for k in shells]
    misses=[0]*(d+1)
    for public in product(words,repeat=length):
        indices={}
        for j in reversed(range(length)):
            indices[k_of[public[j]]]=j
        for k in shells:
            # Receiver always gets an ordinary index, including on misses.
            j=indices.get(k,0)
            assert j.bit_length()<=bits
            use[k][public[j]]+=1
            if k in indices:
                first[k][j]+=1
            else:
                misses[k]+=1
    count=nwords**length
    unique_hits=[]
    empirical=[]
    ideal=[]
    for k in shells:
        shell_size=comb(d,k)
        prob=Q(shell_size,nwords)
        miss=(1-prob)**length
        assert misses[k]==miss*count
        assert all(first[k][j]==count*prob*(1-prob)**j for j in range(length))
        # The fallback law is uniform on the shell complement, not the full cube.
        empirical.append([Q(z,count) for z in use[k]])
        ideal.append([Q(int(k_of[u]==k),shell_size) for u in words])
        for u in words:
            pred=(1-miss)/shell_size if k_of[u]==k else miss/(nwords-shell_size)
            assert empirical[k][u]==pred
        assert tv(empirical[k],ideal[k])==miss
        unique_hits.append(1-miss)
    print('dimension / bits / iid public lists exhausted enumeratively', d,bits,count)
    print('conditional miss by shell', *(str(1-p) for p in unique_hits))

    # Synthetic rational decoder weights w=1/2 and cap=2.
    # all possible relative labels Y*X and Walsh output rows tested.
    rows=[sum(((i & z).bit_count()%2)<<i for i in range(d)) for z in range(d)]
    @lru_cache(None)
    def kernel(relative):
        wt=[min(2*nwords,3**k_of[relative^r]) for r in rows]
        return [Q(w,sum(wt)) for w in wt]

    def decode(dist,y):
        return [sum(dist[u]*kernel(y^u)[z] for u in words) for z in range(d)]

    laws=[]
    for q in [Q(1,4),Q(3,4)]:
        masses=[comb(d,k)*q**k*(1-q)**(d-k) for k in shells]
        def mix(matrix):
            return [sum(masses[k]*matrix[k][u] for k in shells) for u in words]
        raw=mix(ideal)
        cap=mix(empirical)
        assert raw==[q**k_of[u]*(1-q)**(d-k_of[u]) for u in words]
        overflow=sum(masses[k]*misses[k]/count for k in shells)
        assert tv(raw,cap)<=overflow
        decoded=max(tv(decode(raw,y),decode(cap,y)) for y in words)
        assert decoded<=tv(raw,cap)
        laws.append((raw,cap,overflow))
        print('q / overflow / relative-word TV / worst conditional decoded TV', q,overflow,tv(raw,cap),decoded)
    # Public sign coin, averaged in the conditional law of the output.
    raw=[(x+y)/2 for x,y in zip(laws[0][0],laws[1][0])]
    cap=[(x+y)/2 for x,y in zip(laws[0][1],laws[1][1])]
    overflow=(laws[0][2]+laws[1][2])/2
    assert max(tv(decode(raw,y),decode(cap,y)) for y in words)<=tv(raw,cap)<=overflow


for dimension,width in [(2,1),(4,1),(4,2),(8,1)]:
    trial(dimension,width)

# Equivalent integer form of the bound using the mode of Bin(d,k/d).
for d in (1,2,4,8,16,32,64,128,256,512,1024):
    for k in range(d+1):
        assert (d+1)*comb(d,k)*k**k*(d-k)**(d-k)>=d**d
print('binomial shell-size bound checked at every k for d=1,2,...,1024 by doubling')
print('elapsed and CPU seconds',monotonic()-start,process_time()-cpu)
