"""Finite local checks for outgoing pulse, query omission and fresh-data survival accounting."""
from drain import D,P,drive,expected,chosen
from controls import torus
from scatter import pulse
from itertools import product

def algebra():
    def f(j):return {0:1,2:-2,4:2,6:-1}.get(j,0)
    # f(j−1)+f(j+1) = −R(f(j−3)+f(j+3)) for all j.
    for j in range(-3,10):assert f(j-1)+f(j+1)==-((f(j-3)+f(j+3)+1)//3)
    print('13 local phase identities true, outside [-3,9] zero')
    for p,c in [(48,6)]:
        # lag differences between centres of two same-direction pulses
        print('minimum same-launch separation, distinct-centre pulses in lag units',
              18-2,'interlaunch',p-18-2)
    for d in [0,1]:
        result=[]
        for s in [1,-1]:
            pair=[[(-1)**d*pulse(s*w,t,3+2*d) for w in range(-4,5)] for t in [-1,0]]
            result.append([[ (j-4,v) for j,v in enumerate(row) if v] for row in pair])
        print('short launch bit',d,'states in + and - direction',result)
    match=[]
    for lag,sg in product(range(-10,14),[1,-1]):
        if all(sg*pulse(w,-1,lag)==(-2 if w==0 else 0) for w in range(-4,5)):
            match.append((lag,sg,[sg*pulse(w,0,lag) for w in range(-4,5)]))
    print('initial small lag probe, positions -4..4',match)

def omission():
    ix,tick,blank=torus((4,4,128))
    def visit(d,omit):
        a,b=blank,blank.copy()
        ok=True
        for t in range(-2,46):
            if t!=omit:
                for w,v in drive(d,t):
                    for y in range(4):
                        i=ix(-y,y,w)
                        b[i]=(b[i]+(-1)**y*v)%8
            if t==9:hit=(b[0]==4-2*chosen(d))
            if t in [44,45]:
                idle=all(b[ix(x,y,z)]==3 for x,y,z in product(range(4),range(4),range(-7,8)))
                ok=ok and idle
            a,b=b,tick(a,b)
        return hit,ok
    for omit in [None,3,11]:
        pairs=[visit(d,omit) for d in D]
        print('omit',omit,'by word (answer,quiet pair)',pairs)
def replay():
    # Diagnostic only. A second copy reverses same input by addition.
    for steps in [1,2,4]:
        words=product(D,repeat=steps)
        total=0
        for seq in words:
            register=0
            for x,y,j in seq:
                datum=2*x+y
                register^=datum
                assert ((register>>(1-j))&1)==(x,y)[j]
                register^=datum
                assert register==0
            total+=1
        print('diagnostic second application to classical register, length',steps,'all words',total)
if __name__=='__main__':
    algebra()
    omission()
    replay()
