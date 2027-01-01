"""A shorter supplied arrangement. Exhaust raw cubic pairs and signed axial triples."""
from scatter import pulse
from controls import torus
from drain import D,A,P,chosen
from itertools import product

def force(d,k):
    s=1-2*d[2]
    if k==-4:return [(a+i,1) for a in A for i in (-1,1)]
    if k==-3:return [(a,1-bit) for a,bit in zip(A,d)]
    if k==0:return [(a-i*s,i) for a in A for i in (1,-1)]
    return []

def amplitude(d,w,t):
    s=1-2*d[2]
    return sum((-1)**bit*pulse(s*(w-a),t,3+2*bit) for a,bit in zip(A,d))

def check(size,full,omit=(),q=8):
    if full:
        index,tick,blank=torus((4,4,128),q)
        def add(c,w,v):
            for y in range(4):
                i=index(-y,y,w)
                c[i]=(c[i]+(-1)**y*v)%q
        def raw(c):return c[0]
    else:
        assert q==8
        blank=[0]*128
        def add(c,w,v):c[w%128]+=v
        def tick(a,b):
            return [(l+r+1)//3-p for l,r,p in zip(b[-1:]+b[:-1],b[1:]+b[:1],a)]
        def raw(c):return c[0]+3
    scores=[[0,0] for _ in range(size)]
    def explore(a,b,prev):
        for d in D:
            seq=prev+(d,)
            u,v=a,b
            for t in range(-4,44 if len(seq)<size else 8):
                c=v.copy()
                if t not in omit:
                    for w,val in force(d,t):add(c,w,val)
                if t>=-1 and not omit and q==8 and t in [-1,0,1,4,6,7,42,43]:
                    ex=blank.copy()
                    for w in range(-64,64):
                        v0=sum(amplitude(qd,w,t+P*(len(seq)-j-1)) for j,qd in enumerate(seq))
                        if v0:
                            assert (w+t)%2==0 and abs(v0)<=2 and abs(w)<62
                            add(ex,w,v0)
                    assert c==ex,(seq,t)
                if t==4:
                    target=4-chosen(d) if q==8 else chosen(d)
                    scores[len(prev)][d[2]]+=raw(c)==target
                u,v=c,tick(u,c)
            if len(seq)<size:explore(u,v,seq)
    explore(blank,blank,())
    print('dense' if full else 'axial','q',q,'omit',omit,'scores /4,32,256',scores)
    if not omit and q==8:assert scores==[[4*8**k]*2 for k in range(size)]
if __name__=='__main__':
    check(3,False)
    check(2,True)
    for k in [-4,-3,0]:check(2,True,(k,))
    check(2,True,q=2)
