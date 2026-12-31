# O3: the gate when one input comes late (set back by 2 cells = what one error in front does); all inputs, raw rule
from w import *
def gate(inp,late=None,s=2,T=40,ext=()):
    "inputs a (1,0) right, b (-1,0) right, c (0,1) left, d (0,-1) left; all at height 0 at tick 10"
    w=W(12,12,4,(6,6,100));m=10
    for i,((x,y),d) in enumerate([((1,0),1),((-1,0),1),((0,1),-1),((0,-1),-1)]):
        if inp[i]: w.mover((x,y),-d*m-(d*s if late==i else 0),d)
    w.run(T);return w
def free(w):
    m,o=w.marks(),w.marks(True);out=[]
    for x,y,z in sorted(m):
        if (x,y,z-1) in o and (x,y,z+1) not in o: out.append(((x,y),'R',z-w.t))
        elif (x,y,z+1) in o and (x,y,z-1) not in o: out.append(((x,y),'L',z+w.t))
        else: out.append(((x,y),'?',z))
    return out
if __name__=='__main__':
    print('vote: d helper on time; output = right mover in (0,-1) on ray -12')
    for late in range(4):
        for inp in itertools.product((0,1),repeat=4):
            if not inp[late] or sum(inp)<3: continue
            w=gate(inp,late);out=w.has((0,-1),-12);maj=sum(inp[:3])>=2 and inp[3]
            f=free(w);w2=gate(inp,late,T=100)
            print('late',"abcd"[late],inp,'majority',maj,'output on time',out,'marks',len(f),'at T=100',len(w2.marks()),f if len(f)<9 else '')
