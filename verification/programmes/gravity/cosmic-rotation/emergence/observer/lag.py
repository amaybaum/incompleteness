"""lag arithmetic (soliton rules) for prepared trains; compared with the exact replay, then closed over residues mod 12"""
import itertools,random
GE,GO,GQ,D30=360,366,500,30
def cross(C,D):
    r=(C-D)%6
    assert (C-D)%2==0
    return (C+26,D+26) if r==0 else (C-4,D) if r==2 else (C,D-4)
def device(I,D=D30):
    """I: arriving lags (device record class + iff lag=2 mod 4). returns echo lags in order of leaving, record flag at read time"""
    I=list(I); echoes=[]; rec=[]
    out=[]
    for j in range(3):
        C=I[j]
        # crosses all echoes that left O before C arrives, latest emitted is met last
        for k in sorted(range(len(out)),key=lambda k:out[k]):
            if out[k]<C: C,out[k]=cross(C,out[k])
        inside=any(k>=C for k in out)         # another pulse is beyond the record cell, which then sits at -4
        if inside and C%4!=0: raise ValueError
        rec.append(C%4)
        out.append(C-8-24*inside if C%4==0 else C+48+6*D)
    return out,rec[1]==2,rec[2]==0
def pairs(I,E):
    """input triple meets echo triple (all E ahead)"""
    I=list(I);E=list(E); order=sorted(range(3),key=lambda k:E[k])
    for j in range(3):
        for k in order: I[j],E[k]=cross(I[j],E[k])
    return I,E
def train(word,P,T=0):
    ech=[];ok=True;arr=[]
    for n,o in enumerate(word):
        I=[2*T+n*P+x for x in (0,GO if o else GE,GQ)]
        for m in range(n): I,ech[m]=pairs(I,ech[m])
        try: out,ans,q=device(I)
        except ValueError: return False,ech,arr
        ok&=(ans==bool(o))&q; ech.append(out); arr.append([I[1]-I[0],I[2]-I[0],I[0]-n*P])
    return ok,ech,arr
if __name__=="__main__":
    print(train((1,),908)[1],train((0,),908)[1],train((1,),908,1)[1],train((0,),908,1)[1])
    for P in (901*2,908,914,904,900): print(P,sum(train(w,P,T)[0] for w in itertools.product((0,1),repeat=8) for T in (0,1)),'/512')
    random.seed(2)
    for n in (20,100,300):
        w=[random.randint(0,1) for _ in range(n)]; ok,e,a=train(w,908); print(n,ok,a[-3:], max(abs(x[0]-363) for x in a),max(abs(x[1]-500) for x in a),min(x[2] for x in a),max(x[2] for x in a))
