import random,sys
sys.argv=['x','6','1'];src=open('many.py').read().split('for mir in')[0];exec(src)
K={0,2};random.seed(3);S=set(Q)
for gap in (1,2):
    good=0
    for run in range(60):
        W=world((run%2,));D=set();worst=0
        for t in range(140):
            if t<80 and t%gap==0: D=D^{random.choice(Q)}
            c={p for d in D if (sum(d)+t)%2==1 for p in nbs(d)}
            D=D^{p for p in c if sum(W(x)^(x in D) for x in nbs(p)) in K}
        good+=not any(min(d)>-6 for d in D)
    print('80 ticks, one random store flip every',gap,'tick(s): right and clean at the end',good,'of 60')
