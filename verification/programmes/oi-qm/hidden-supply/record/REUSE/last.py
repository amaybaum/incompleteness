import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): 
    from forget import *
# counting method against brute force: one core slice, 65536 values, several targets
bad=0;import random
rnd=random.Random(3)
for L,R in((0x4812,mir(0x4812)),(0x0420,0x6FF6)):
    m=rnd.getrandbits(16)|rnd.getrandbits(16)
    T=[F(L,m)^F(m,R)]; brute=sum(F(L,x)^F(x,R)==T[0] for x in range(65536)); bad+=count(L,R,T)[0]!=brute
print('targets',brute);print('count method against brute force, wrong:',bad,'of 2')
for b in(0,1):
    out=Counter()
    for k in range(-1,96):
        s=[0,0]+READY+[0,0]
        if k>=0:s[2+k//16]^=1<<(k%16)
        for m in M[b]: s[1],s[-2]=m,mir(m); s=step(s)
        out[tuple(s)]+=1
    print('bit',b,': 97 starts (ready + 96 flips) end in',len(out),'whole-space states; largest group',out.most_common(1)[0][1])
# silence after bit 0: is the centre blank for good?
s=[0,0]+READY+[0,0]
for m in M[0]: s[1],s[-2]=m,mir(m); s=step(s)
for w in range(1,4):
    s=step(s);c=s[2:-2];c1=c
    ok=[msg(c,b)[1][3] for b in(0,1)];print('silent',w,'ticks after a 0:',hx(c),'answers to 0,1',ok,'back to ready after',[msg(c,b)[0]==READY for b in(0,1)])
# spacing of healed flips: one random healed-site flip in front of every message
good=[k for k in range(96) if all((lambda r:r[0]==READY and r[1][3]==b)(msg([v^((1<<(k%16)) if i==k//16 else 0) for i,v in enumerate(READY)],b)) for b in(0,1))]
c=READY[:];bad=0
for _ in range(5000):
    k=rnd.choice(good);c=c[:];c[k//16]^=1<<(k%16);b=rnd.getrandbits(1);c,o=msg(c,b);bad+=o[3]!=b or c!=READY
print(len(good),'good sites; one such flip before each of 5000 messages: faults',bad)
print('good sites per slice:',[[k%16 for k in good if k//16==i] for i in range(6)])
