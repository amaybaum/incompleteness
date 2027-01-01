from selector import *
from hybrid import hybrid
for case in ['full','omit0','omit1','omit2','front','bare','noSender','hybrid0','hybrid1']:
    total=[0,0]
    for T,m in L:
        if case.startswith('hybrid'): R=hybrid(T,m,int(case[-1]))
        else:
            R=run(T,m,1 if case=='front' else 4,2,end=1800,source=case!='noSender',load=case!='bare',omit=int(case[-1]) if case.startswith('omit') else None)
        hits=[0,0]
        valid_count=0
        for x,y,j in bits:
            trace,act,g=drive(R,T,m,x,y,j,1,1)
            if trace[1] in (3,4):valid_count+=1
            hits[j]+=int(trace[1]==3+[x,y][j])
        total=[a+b for a,b in zip(total,hits)]
        print(case,T,m,'action',act,'scores',hits,'valid',valid_count)
    print('sum',case,total)
