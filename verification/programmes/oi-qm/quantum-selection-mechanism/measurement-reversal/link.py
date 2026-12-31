"""Local pulse simulation for LINK.md. Bit triples at each location."""
from itertools import product, permutations
from fractions import Fraction as F

def tick(tags, state, draw):
    # The enumerated inputs use one pointer, no possible second draw per tick.
    mem,seed,out,r,l = [list(seq) for seq in state]
    for i,tag in enumerate(tags):
        if tag == '#':
            r[i],l[i] = l[i],r[i]
            continue
        for lane in r,l:
            if lane[i] is None:
                continue
            b,c = lane[i]
            if tag=='S':
                mem[i],b = b,mem[i]
            elif tag=='F':
                mem[i] ^= c
            elif tag=='A' and lane is r:
                mem[i] ^= c
            elif tag in 'LITD':
                if lane is r:
                    mem[i] ^= b ^ (seed[i] if tag=='T' else draw)
                c ^= mem[i]
            lane[i] = b,c
    for i,tag in enumerate(tags):
        if tag not in 'LITD':
            continue
        j=(i+1)%len(tags)
        a=mem[j] if tags[j]=='A' else 0
        if r[i] and tags[j]=='A':
            out[j] ^= a
        if l[i]:
            b=l[i][0]
            if tag=='D':
                mem[i]=0
            else:
                mem[i] ^= {'L':a, 'I':b, 'T':b^seed[i]}[tag]
    return tuple(map(tuple,(mem,seed,out,r[-1:]+r[:-1],l[1:]+l[:1])))

def runs():
    counts = {}
    for D,tag in product(range(5,9),'LITD'):
        tags=('#S'+tag+'A'+'F'*(D-4)+'#').ljust(2*D)
        hits,total=0,0
        for bits in product(range(2),repeat=D):
            x,b,n,t,*f=bits
            seed=tuple((n if tag=='T' else t) if i==2 else 0 for i in range(2*D))
            m=(0,x,0,0,*f)+(0,)*D
            r=(None,(b,0))+(None,)*(2*D-2)
            s=(m,seed,(0,)*(2*D),r,(None,)*(2*D))
            start=s
            y=x^n
            for step in range(2*D):
                s=tick(tags,s,n)
                if step==1:
                    assert s[0][2]==y and s[0][3]==0 and s[3][3]==(x,y)
                if step==3:
                    assert s[0][2:4]==(y,y)
            target=list(m)
            target[3]=y
            hits+=(1 if n else 3)*(s==(tuple(target),*start[1:]))
            total+=1 if n else 3
            target[2]=n if tag=='I' else 0
            assert s==(tuple(target),*start[1:])
            s=tick(tags,tick(tags,s,1-n),1-n)
            assert s[2][3]==y and s[0][3]==y
        assert F(hits,total)==(F(3,4) if tag=='I' else 1)
        counts[tag]=counts.get(tag,0)+total//2
    print("Histories, including delayed read",counts)

def messages():
    # Four distinct pointer states, two transcript values, four-state lab.
    # For each of the two transcript values take a permutation decoder.
    weights=(1,2,3,4)
    cnt=best=0
    for inp in product(range(2),repeat=4):
        for wires in product(permutations(range(4)),repeat=2):
            hits=sum(w for i,w in enumerate(weights) if wires[inp[i]][i]==0)
            assert hits<=7
            best=max(best,hits)
            cnt+=1
    assert best==7
    print("Two-message controls",cnt,"best",F(best,sum(weights)))
if __name__=="__main__":
    runs()
    messages()
