# contact with one unknown digit h and one memory f, as a law of second order (mod 2). Cells: S1,S2,H,F,G and per question j: W_j,V_j (pulses), M_j,N_j (fresh 0)
# next: S1 = W(1+F)H - before ; S2 = - before ; H = - before ; F = W(1+G)+V M - before ; G = W(1+F)+V M - before ; M = W(1+F) - before ; N = W(S1+S2) - before
# (V, W: a pulse on a conveyor obeying the wave law; here only its value at the contact is used: W_j=1 at tick t_j, V_j=1 at t_j+1)
import itertools as I
def run(s,h,ticks,share=None):
    x1,p1,x2,p2=s; now=dict(S1=x1,S2=x2,H=h,F=0,G=0); bef=dict(S1=p1,S2=p2,H=h,F=0,G=0); J=range(len(ticks)); mm=share or list(J)
    for j in J: now['N%d'%j]=bef['N%d'%j]=0; now['M%d'%mm[j]]=bef['M%d'%mm[j]]=0
    for t in range(max(ticks)+3):
        W=[j for j in J if ticks[j]==t]; V=[j for j in J if ticks[j]+1==t]; n={k:bef[k] for k in now}
        for j in W:
            n['S1']^=(1^now['F'])&now['H']; n['F']^=1^now['G']; n['G']^=1^now['F']
            n['M%d'%mm[j]]^=1^now['F']; n['N%d'%j]^=now['S1']^now['S2']
        for j in V:
            m=now['M%d'%mm[j]]; n['F']^=m; n['G']^=m
        bef,now=now,n
    T=max(ticks)+3; e,o=(now,bef) if T%2==0 else (bef,now)
    notes=[now['N%d'%j]|bef['N%d'%j] for j in J]
    return notes,(e['S1']^e['S2'],o['S1']^o['S2']),[now['M%d'%j]|bef['M%d'%j] for j in set(mm)]
St=list(I.product((0,1),repeat=4)); par=lambda s:(s[0]^s[2],s[1]^s[3])
def ck(ts):
    a=b=c=True; tr=set(); both=set()
    for s in St:
        for h in(0,1):
            n,fin,_=run(s,h,ts); u=par(s)
            a&=n[0]==u[ts[0]%2]; k=[None,None]
            for j,t in enumerate(ts):
                if k[t%2] is None:k[t%2]=n[j]
                b&=k[t%2]==n[j]
            c&=all(k[i]is None or k[i]==fin[i] for i in(0,1)); both.add((h,all(k[i]==u[i] for i in(0,1))))
    return a,b,c,sorted(both)
allok=True;cnt=0
for L in range(1,5):
    for ts in I.combinations(range(7),L):
        a,b,c,bo=ck(ts); cnt+=1; two=len({t%2 for t in ts})==2
        allok&=a and b and c and (not two or bo==[(0,True),(1,False)])
print('law:',cnt,'timetables of up to 4 questions, 32 starts each: (a) first note true, (b) repeats, (c) agrees with later separate digits, both notes true exactly when h=0:',allok)
# can the notes AND the used M cells together determine both u and v (h unknown)?  first with fresh M, then with M used again
def knows(ts,share,withM):
    seen={}
    for s in St:
        for h in(0,1):
            n,_,m=run(s,h,ts,share); seen.setdefault((tuple(n),tuple(m) if withM else ()),set()).add(par(s))
    return all(len(v)==1 for v in seen.values())
bad=[];tot=0
for L in range(2,6):
    for ts in I.combinations(range(9),L):
        tot+=1
        if knows(ts,None,True): bad.append(ts)
print('fresh M each time: timetables where the group (notes + M cells) knows both:',len(bad),'of',tot)
hit=[(ts,sh) for L in(2,3,4) for ts in I.combinations(range(9),L) for sh in I.product(range(2),repeat=L) if knows(ts,sh,False)]
print('M cell used twice: timetables where the notes alone give both:',len(hit),'first',hit[:2], run((1,0,0,1),1,hit[0][0],hit[0][1]) if hit else '')
