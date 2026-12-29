from fake import *
q=2
for M in(1,2,3):
    out=[]
    for Tk in range(M+1,2*M+2):
        E=[5+i for i in range(M)]
        def pl(S):
            for t in range(Tk):
                cp(q,S,2,E[t%M])
                if t in(0,M): T(q,S,[2],0,1);cp(q,S,0,1)
            turn(q,S,2);cp(q,S,2,3);turn(q,S,0);cp(q,S,0,4)
        out.append((Tk,judge(q,5+M,{('x',1):0,('p',2):0,('x',3):0,('x',4):0},pl,[3,4])[:2]))
    print('belt',M,out)
# AND as fact: a0 (x unknown fact), b1 turned (p=0), c2 (x unknown), show 3, cover 4 totally unknown
def pl(S): cp(q,S,2,4);T(q,S,[2],0,1);turn(q,S,1);cp(q,S,1,3)
ok=all_=0
for v in itertools.product((0,1),repeat=8):
    xa,pa,xb,xc,pc,p3,x4,p4=v; S=([xa,xb,xc,0,x4],[pa,0,pc,p3,p4]); pl(S); all_+=1; ok+=S[0][3]==(xa&xc) and S[0][0]==xa and S[0][2]==xc
print('AND shown, inputs still readable',ok,'of',all_)
for full in(1,0):   # plain contacts with a helper (cell 1) known in both digits
    kn={('x',1):0,('x',2):0}
    if full: kn[('p',1)]=0
    def pl(S): cp(3,S,0,1);turn(3,S,0);cp(3,S,0,2)
    print('q=3 plain contacts, helper fully known' if full else 'half known',judge(3,3,kn,pl,[1,2]))
